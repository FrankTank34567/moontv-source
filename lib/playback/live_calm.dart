/// CALM! over the commercials of live television (TODO #67), the parts of
/// it that are decisions rather than plumbing, so each one is pinned in a
/// unit test.
///
/// the owner, 2026-09-28: "Also have something work the calm! During live TV as
/// well".
///
/// WHAT MAKES IT POSSIBLE AT ALL. A break can only be recognised once some
/// of it has been seen, so at the live point there is never anything to
/// replace. What there can be is a viewer a few minutes BEHIND live on a
/// channel that is being recorded: the live host then plays the recording's
/// growing file (`LiveRecordingJoin`, or an in-progress recording opened
/// from Home), and the server looks for the breaks in that same file while it
/// is written (`server-live-comskip` on the remote site, the server scripts). By the
/// time the viewer reaches a break it has been seen, and it is filled with
/// Calm exactly as a break in a finished recording is: the same clip choice,
/// the same mark on screen, the same loudness match, the same controls.
///
/// WHERE THE MARKS COME FROM. Not the media segments a finished recording
/// has (those are written about ten minutes after it ends). The server puts
/// the breaks found so far on the recording's own item as
/// `ProviderIds.MoonTvLiveEdl`, e.g. `1;124.66-411.61,1324.79-1500.12`
/// (version 1, start-end in seconds on the file's own axis, which is the
/// recording axis the live host already uses), rewritten every 30 s at most
/// while breaks are found and grow. A finished recording's own segments win
/// whenever it has any.
///
/// A BREAK'S END GROWS WHILE IT IS STILL BEING FOUND. The server's detector
/// names a break once it is 25 s long and moves its end later as more
/// commercials arrive (measured 2026-09-28 on a Night Desk recording grown
/// at 3x: the first break appeared at 124.66-202.17 and settled at
/// 124.66-411.61 against a finished analysis of 126.23-407.91). So a Calm
/// already running is EXTENDED when a later read says its break is longer
/// ([CalmInterludeController.extendTo]); see [LiveCalmBreaks.extensionFor].
library;

import 'package:dio/dio.dart' show DioException;
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../data/calm/calm_break_plan.dart';
import '../data/models/media_segment.dart';
import '../data/utils/media_segment_actions.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import 'calm_interlude.dart';
import 'live_recording_source.dart';
import 'commercial_marks.dart';

/// The provider id the server writes the marks under.
const String kLiveCalmMarksKey = 'MoonTvLiveEdl';

/// How far behind live "start behind" puts the viewer.
///
/// Three minutes, from the 2026-09-28 measurement: the server names a break
/// about 25 s into it and its end trails what has been written by about 45 s;
/// the server publishes every 30 s and the host reads every 30 s. So a
/// viewer three minutes back reaches a break a minute or more after it was
/// first published, and reaches its true end about a minute after the end
/// was last moved. Less than this and the start of a break is missed (Calm
/// then covers what is left of it); more costs the viewer more of the
/// present for nothing. the owner's own example used three.
const Duration kLiveCalmStartBehind = Duration(minutes: 3);

/// How often the host re-reads the recording's item for new marks.
const Duration kLiveCalmMarksPoll = Duration(seconds: 30);

/// Reads of one item's marks the server may answer "not found" in a row
/// before it is not read again ([LiveCalmHostMixin.liveCalmPollMarks],
/// [liveCalmItemNotFound]): with the backoff up to [kLiveCalmMarksPoll],
/// about five minutes of a server that does not know the item. A TV,
/// 2026-11-28: 3,037 reads of a deleted buffer.
const int kLiveCalmMarksGiveUpAfter = 10;

/// Whether a failed read of an item's marks was the server saying the item
/// is gone (404), the only failure that counts toward
/// [kLiveCalmMarksGiveUpAfter]: a network that is down, a timeout or a
/// server restarting says nothing about the item.
bool liveCalmItemNotFound(Object error) {
  if (error is DioException) return error.response?.statusCode == 404;
  return false;
}

/// The loudness assumed for a programme that has not been measured, which
/// is every recording still being written (the loudness sweep measures a
/// recording after it is finished and converted).
///
/// -24 LUFS is ATSC A/85's target for US broadcast, and the household's
/// measured over-the-air programmes sat at -24.2 and -22.6 (CALM-LOUDNESS
/// -MATCH-2026-09-26.md). Internet channels ranged -20.6 to -24.1: for those
/// this errs towards Calm being a little quieter than the programme, which
/// that spec already chose as the gentler mistake.
const double kLiveCalmAssumedProgrammeLufs = -24.0;

/// Whether Calm over live television is switched on at all: the Calm
/// setting says yes (either yes), and the live switch is on.
bool liveCalmEnabled(UserPreferences prefs) =>
    prefs.get(UserPreferences.calmAdvertReplacement) !=
        CalmAdvertReplacement.off &&
    prefs.get(UserPreferences.calmOverLiveTv);

/// Whether a channel that is being recorded should start
/// [kLiveCalmStartBehind] behind live. Only with Calm over live TV on.
bool liveCalmStartsBehind(UserPreferences prefs) =>
    liveCalmEnabled(prefs) && prefs.get(UserPreferences.calmLiveStartBehind);

/// What a break does on live television, from the same two settings a
/// recording reads ([resolveCalmBreakPlan]).
CalmBreakPlan liveCalmPlan(UserPreferences prefs, {required bool calmAvailable}) {
  final adverts = effectiveMediaSegmentActions(
        prefs.get(UserPreferences.mediaSegmentActions),
      )[MediaSegmentType.commercial] ??
      MediaSegmentAction.nothing;
  return resolveCalmBreakPlan(
    replacement: prefs.get(UserPreferences.calmAdvertReplacement),
    advertsAction: adverts,
    calmAvailable: calmAvailable,
  );
}

/// The place a "start behind" open aims at on the recording's axis: [behind]
/// before what has been [recorded], or the recording's start when less than
/// that has been recorded. Null when [recorded] is unknown (the open then
/// lands at live, as it always did).
Duration? liveCalmBehindTarget(
  Duration? recorded, {
  Duration behind = kLiveCalmStartBehind,
}) {
  if (recorded == null) return null;
  final at = recorded - behind;
  return at.isNegative ? Duration.zero : at;
}

/// The marks the server has published on a recording's [raw] item, or
/// [CommercialMarks.empty] when there are none or the value cannot be read.
/// An unknown version is read as none: a format this build does not know
/// must not put Calm in the wrong place.
CommercialMarks liveCalmMarksFromItem(Map<String, dynamic>? raw) {
  final ids = raw?['ProviderIds'];
  if (ids is! Map) return CommercialMarks.empty;
  Object? value;
  for (final entry in ids.entries) {
    if (entry.key.toString().toLowerCase() ==
        kLiveCalmMarksKey.toLowerCase()) {
      value = entry.value;
      break;
    }
  }
  return parseLiveCalmMarks(value?.toString());
}

/// The key of a buffer's snapped starts in the item's `ProviderIds`:
/// `1;a,c` (the published starts the remote site moved onto a black frame or
/// another confident boundary, on the marks' own axis; 2026-11-25). A
/// separate key on purpose: a flag inside the marks would break every older
/// app's parse of them.
const String kLiveCalmSnappedKey = 'MoonTvLiveEdlSnapped';

/// The snapped starts on [raw] ([kLiveCalmSnappedKey]); none when absent or
/// unreadable.
Set<Duration> liveCalmSnappedStartsFromItem(Map<String, dynamic>? raw) {
  final ids = raw?['ProviderIds'];
  if (ids is! Map) return const <Duration>{};
  Object? value;
  for (final e in ids.entries) {
    if ('${e.key}'.toLowerCase() == kLiveCalmSnappedKey.toLowerCase()) {
      value = e.value;
    }
  }
  final text = value?.toString();
  if (text == null) return const <Duration>{};
  final semi = text.indexOf(';');
  if (semi < 0 || text.substring(0, semi).trim() != '1') {
    return const <Duration>{};
  }
  final out = <Duration>{};
  for (final part in text.substring(semi + 1).split(',')) {
    final v = double.tryParse(part.trim());
    if (v == null || !v.isFinite || v < 0) continue;
    out.add(Duration(microseconds: (v * 1e6).round()));
  }
  return out;
}

/// Whether [start] is one of [snapped] (within half a second).
bool liveCalmStartSnapped(Duration start, Set<Duration> snapped) {
  for (final s in snapped) {
    if ((s - start).abs() <= const Duration(milliseconds: 500)) return true;
  }
  return false;
}

/// NEVER COVER PROGRAMME, EVEN WHEN THE ISLAND IS WRONG (the owner, 2026-11-26).
///
/// The A19 on KCCC during the football: the remote site published 155-365 s,
/// then 155-365 and 487-491, then MERGED them into 155-486 while CALM! was
/// on the first, and the app extended CALM! over the two minutes between
/// (programme the remote site itself had published as programme a moment
/// before). A stretch of more than [minGap] between two published breaks is
/// remembered, per item, and a later mark that spans it is split back into
/// two breaks; a piece shorter than a second is dropped. So a running break
/// is never extended across it, and nothing is ever started inside it.
class LiveCalmProgrammeGaps {
  /// Shorter gaps are a break's own joins (a black frame, a station ID).
  static const Duration minGap = Duration(seconds: 30);

  /// More than this many remembered gaps on one item: the oldest go
  /// (nothing grows without bound; a buffer's file rolls every few hours).
  static const int maxGaps = 256;

  String? _itemId;
  final List<CommercialBreak> _gaps = <CommercialBreak>[];

  /// The gaps remembered for the current item, for a test.
  @visibleForTesting
  List<CommercialBreak> get gaps => List.unmodifiable(_gaps);

  /// Whether [at] on [itemId] lies inside a stretch the remote site published as
  /// programme.
  bool covers(String itemId, Duration at) =>
      itemId == _itemId && _gaps.any((g) => at >= g.start && at < g.end);

  /// [marks] as read for [itemId], with every break that spans a remembered
  /// gap split around it; then the gaps of the result are remembered.
  CommercialMarks apply(String itemId, CommercialMarks marks) {
    if (itemId != _itemId) {
      _itemId = itemId;
      _gaps.clear();
    }
    final out = _gaps.isEmpty ? marks : _split(marks);
    for (var i = 0; i + 1 < out.breaks.length; i++) {
      final gap = CommercialBreak(out.breaks[i].end, out.breaks[i + 1].start);
      if (gap.end - gap.start <= minGap) continue;
      final known = _gaps.any((g) =>
          (g.start - gap.start).abs() <= CommercialMarks.tolerance &&
          (g.end - gap.end).abs() <= CommercialMarks.tolerance);
      if (known) continue;
      _gaps.add(gap);
      if (_gaps.length > maxGaps) _gaps.removeAt(0);
    }
    return out;
  }

  CommercialMarks _split(CommercialMarks marks) {
    var changed = false;
    final pieces = <MediaSegment>[];
    for (final b in marks.breaks) {
      var parts = <CommercialBreak>[b];
      for (final g in _gaps) {
        final next = <CommercialBreak>[];
        for (final p in parts) {
          if (p.start < g.start && p.end > g.end) {
            next
              ..add(CommercialBreak(p.start, g.start))
              ..add(CommercialBreak(g.end, p.end));
            changed = true;
          } else if (p.start < g.start && p.end > g.start && p.end <= g.end) {
            // Ends inside the gap: cut at the gap's start.
            next.add(CommercialBreak(p.start, g.start));
            changed = true;
          } else {
            next.add(p);
          }
        }
        parts = next;
      }
      for (final p in parts) {
        pieces.add(MediaSegment(
          id: 'live-${p.start.inMicroseconds}',
          itemId: '',
          type: MediaSegmentType.commercial,
          start: p.start,
          end: p.end,
        ));
      }
    }
    return changed ? CommercialMarks.fromSegments(pieces) : marks;
  }
}

/// Parses `1;a-b,c-d`. See [liveCalmMarksFromItem].
CommercialMarks parseLiveCalmMarks(String? value) {
  if (value == null) return CommercialMarks.empty;
  final semi = value.indexOf(';');
  if (semi < 0 || value.substring(0, semi).trim() != '1') {
    return CommercialMarks.empty;
  }
  final segments = <MediaSegment>[];
  for (final part in value.substring(semi + 1).split(',')) {
    final dash = part.indexOf('-');
    if (dash <= 0) continue;
    final start = double.tryParse(part.substring(0, dash).trim());
    final end = double.tryParse(part.substring(dash + 1).trim());
    if (start == null || end == null || start < 0 || end <= start) continue;
    if (!start.isFinite || !end.isFinite) continue;
    segments.add(
      MediaSegment(
        id: 'live-$start',
        itemId: '',
        type: MediaSegmentType.commercial,
        start: Duration(microseconds: (start * 1e6).round()),
        end: Duration(microseconds: (end * 1e6).round()),
      ),
    );
  }
  return CommercialMarks.fromSegments(segments);
}

/// The marks to use for a recording: its finished analysis whenever it has
/// one ([finished], the media segments), otherwise the live ones, and those
/// only while Calm over live TV is [enabled]. Switched off, nothing changes
/// from what shipped.
CommercialMarks liveCalmMarksToUse({
  required CommercialMarks finished,
  required CommercialMarks live,
  required bool enabled,
}) {
  if (!finished.isEmpty) return finished;
  return enabled ? live : CommercialMarks.empty;
}

/// Which breaks have already been answered, so one break is filled once and
/// a viewer who asked to leave it is not put straight back into it.
///
/// Two ways a break is answered, and they differ on purpose:
///  * Calm ran to the break's end as it was known then ([noteFilled]). If a
///    later read shows the break went on longer, what is left of it may be
///    filled too: the viewer is still in commercials and asked for Calm.
///  * The viewer pressed to leave ([noteLeft]). That break is never filled
///    again, however it grows. They said what they wanted.
///
/// Going back before an answered break (a Rewind) forgets it, so a viewer
/// who rewinds into a break gets Calm there again, as in a recording.
///
/// With [forgetAheadOnlyAfterViewerMove] (live TV, the owner 2026-11-24) only the
/// VIEWER's own move does that ([noteViewerMove], within [viewerMoveLasts]):
/// an automatic reopen that lands before an answered break (the A12 on
/// KAAA: Calm's return, then a restore to 110 s of the file) must not hand
/// the same break to Calm again, which is how one bad reopen became a loop.
class LiveCalmBreaks {
  LiveCalmBreaks({
    this.forgetAheadOnlyAfterViewerMove = false,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final bool forgetAheadOnlyAfterViewerMove;
  final DateTime Function() _clock;
  DateTime? _viewerMovedAt;

  /// How long after the viewer's input a landing before an answered break
  /// counts as their rewind (a seek's reopen takes a few seconds; a held
  /// scan longer).
  static const Duration viewerMoveLasts = Duration(seconds: 60);

  /// The viewer pressed something that may move the playhead.
  void noteViewerMove() => _viewerMovedAt = _clock();

  final Map<Duration, Duration> _filledUntil = <Duration, Duration>{};
  final Set<Duration> _left = <Duration>{};

  /// ONE POD, ONE ANSWER (the owner 2026-11-28 18:00 local time, the A19: "Calm over
  /// live ... is jumping all over the place ... and there's no pressing back
  /// to fix it"): where a break the viewer left ([noteLeft]) or whose
  /// programme came back ([noteReleased]) ended, by its key. A break that
  /// starts within [sameBreakWithin] after that end is the same pod going on
  /// (the remote site marks a pod spot by spot at live, and a pod's next spot can
  /// come as a mark of its own), and is answered too: never faded or
  /// covered again, so neither a release nor Back is undone by the next spot.
  final Map<Duration, Duration> _answeredEnd = <Duration, Duration>{};

  /// How close two starts must be to be the same break. The server may move
  /// a break's start by a few seconds between reads.
  static const Duration sameBreakWithin = Duration(seconds: 30);

  /// The break to fill with the viewer at [position] (the recording's axis),
  /// or null. At least [kCalmMinimumBreak] of it must be left.
  CommercialBreak? breakToFill(CommercialMarks marks, Duration position) {
    _forgetAhead(position);
    for (final b in marks.breaks) {
      if (position < b.start || position >= b.end) continue;
      if (b.end - position < kCalmMinimumBreak) return null;
      final key = _answered(b.start);
      if (key != null) {
        if (_left.contains(key)) {
          // The pod goes on: its end moves to this spot's, so the spot
          // after this one is still the same pod. Kept at the first
          // release's end, the answer ran out one spot later (a third spot
          // more than [sameBreakWithin] past it was covered again: Fable
          // review 2026-11-29, C-L2).
          _noteEnd(key, b.end);
          return null;
        }
        final until = _filledUntil[key]!;
        // Filled to where it was known to end. Only a stretch that has grown
        // past that, with the viewer in it, is new.
        if (position < until - const Duration(seconds: 2)) return null;
        if (b.end - until < kCalmMinimumBreak) return null;
      }
      return b;
    }
    return null;
  }

  /// Calm ran over [b] until [until].
  void noteFilled(CommercialBreak b, Duration until) {
    final key = _answered(b.start) ?? b.start;
    final was = _filledUntil[key];
    _filledUntil[key] = was != null && was > until ? was : until;
  }

  /// The viewer asked to leave Calm during [b].
  void noteLeft(CommercialBreak b) {
    final key = _answered(b.start) ?? b.start;
    _left.add(key);
    _filledUntil.putIfAbsent(key, () => b.end);
    _noteEnd(key, b.end);
  }

  /// PROGRAMME FIRST, ONCE (the owner 2026-11-28): the programme came back over
  /// [b] while its end could still grow (the remote site settles an end 3 s after
  /// its joint, so the end may be a spot's, not the pod's). The rest of that
  /// pod is not faded or covered again: the next spots are heard, as the owner
  /// chose ("I'd rather listen to the last couple of ads"), instead of the
  /// sound or Calm coming back for each one. Was [noteFilled], which let a
  /// stretch that grew past the end start over.
  void noteReleased(CommercialBreak b) => noteLeft(b);

  void _noteEnd(Duration key, Duration end) {
    final was = _answeredEnd[key];
    if (was == null || end > was) _answeredEnd[key] = end;
  }

  /// Whether a break starting at [start] has been answered (filled or
  /// left), whatever its end.
  bool answeredNear(Duration start) => _answered(start) != null;

  /// Whether [b] has been answered, like [answeredNear], and when it belongs
  /// to a pod the viewer left or whose programme came back, that pod's end
  /// moves on to [b]'s (see [breakToFill]).
  bool answeredBreak(CommercialBreak b) {
    final key = _answered(b.start);
    if (key == null) return false;
    if (_left.contains(key)) _noteEnd(key, b.end);
    return true;
  }

  /// Everything forgotten (another recording, another channel).
  void clear() {
    _filledUntil.clear();
    _left.clear();
    _answeredEnd.clear();
  }

  /// The later end for a running Calm that started over the break at
  /// [runningStart] and is due back at [returnTo], when [marks] now say that
  /// break goes on past it; otherwise null. Capped so a break never runs
  /// past [kCalmMaximumBreak] from its start.
  static Duration? extensionFor(
    CommercialMarks marks, {
    required Duration runningStart,
    required Duration returnTo,
  }) {
    for (final b in marks.breaks) {
      final same = (b.start - runningStart).abs() <= sameBreakWithin ||
          (runningStart >= b.start && runningStart < b.end);
      if (!same) continue;
      var end = b.end;
      final cap = b.start + kCalmMaximumBreak;
      if (end > cap) end = cap;
      if (end > returnTo + const Duration(seconds: 1)) return end;
      return null;
    }
    return null;
  }

  Duration? _answered(Duration start) {
    for (final k in <Duration>{..._filledUntil.keys, ..._left}) {
      if ((k - start).abs() <= sameBreakWithin) return k;
    }
    // The same pod going on: a break starting inside the pod the viewer
    // left (or whose programme came back), or just after where it ended.
    // The pod's end moves on with each spot ([breakToFill]), so the span is
    // from its start, not only the last [sameBreakWithin] of it.
    for (final e in _answeredEnd.entries) {
      if (start >= e.key && start <= e.value + sameBreakWithin) {
        return e.key;
      }
    }
    return null;
  }

  void _forgetAhead(Duration position) {
    if (forgetAheadOnlyAfterViewerMove) {
      final moved = _viewerMovedAt;
      if (moved == null || _clock().difference(moved) > viewerMoveLasts) {
        return;
      }
    }
    // A break whose start is well ahead of the viewer has been rewound out
    // of; forget it so it is filled again when they reach it.
    final ahead = <Duration>[
      for (final k in <Duration>{..._filledUntil.keys, ..._left})
        if (k > position + const Duration(seconds: 5)) k,
    ];
    for (final k in ahead) {
      _filledUntil.remove(k);
      _left.remove(k);
      _answeredEnd.remove(k);
    }
  }
}

// ---------------------------------------------------------------------------
// EVERY LIVE CHANNEL: the hidden buffer (TODO #67, packages A2 and A3 of
// the server scripts the design notes)
// ---------------------------------------------------------------------------

/// Whether the viewer is kept a few minutes behind live after a break
/// ("Stay a few minutes behind live", the second switch). Only with Calm
/// over live TV on.
bool liveCalmStaysBehind(UserPreferences prefs) => liveCalmStartsBehind(prefs);

/// How long after the write edge a buffer's break end has to lie before it
/// can no longer be growing: the break is SETTLED.
///
/// comskip names a break's end about 45 s behind what has been written and
/// moves it later in 15 s steps while commercials go on (measured
/// 2026-09-28); the server publishes at most every 30 s and the host reads
/// every 30 s. So an end that is still moving is never more than about
/// 105 s behind the edge as the app sees it; two minutes is past that with
/// room. A source that marks its own breaks publishes in seconds (10 s tick,
/// 10 s read): half a minute.
Duration liveCalmSettleLag(LiveBufferMode mode) => mode == LiveBufferMode.cues
    ? const Duration(seconds: 30)
    : const Duration(minutes: 2);

/// How often a buffer's marks are read: every 10 s where the source marks
/// its own breaks, every [kLiveCalmMarksPoll] where comskip finds them, and
/// every [kLiveCalmMarksPollAtLive] where comskip finds them and the viewer
/// is less than [kLiveCalmAtLiveTolerance] behind what has been written
/// ([behindLive]; null is not known, the ordinary cadence).
///
/// Why at live (2026-11-26): comskip v1.2.1 publishes a fresh buffer's first
/// break about 2 s after the follower names it, so the 30 s read became most
/// of the delay before Calm covers a break at live (the night of 11-25 the
/// first break at live was covered 60 to 90 s late, or not at all). Behind
/// live the marks are ahead of the viewer anyway, and 30 s costs nothing.
Duration liveCalmBufferPoll(LiveBufferMode mode, {Duration? behindLive}) {
  if (mode == LiveBufferMode.cues) return const Duration(seconds: 10);
  if (behindLive != null && behindLive < kLiveCalmAtLiveTolerance) {
    return kLiveCalmMarksPollAtLive;
  }
  return kLiveCalmMarksPoll;
}

/// The at-live read of a detect buffer's marks (see [liveCalmBufferPoll]).
const Duration kLiveCalmMarksPollAtLive = Duration(seconds: 5);

/// The wait before the next read of the marks after [failures] reads in a
/// row have failed: [every] doubled per failure, never past
/// [kLiveCalmMarksPoll] (or [every] when it is already longer), so a faster
/// read never hammers a server or a network that is away.
Duration liveCalmMarksPollAfterFailures(Duration every, int failures) {
  if (failures <= 0) return every;
  final ceiling = every > kLiveCalmMarksPoll ? every : kLiveCalmMarksPoll;
  var wait = every;
  for (var i = 0; i < failures && wait < ceiling; i++) {
    wait *= 2;
  }
  return wait > ceiling ? ceiling : wait;
}

/// The only item field the at-live read asks for: the marks, the snapped
/// starts, the analysed-through and loudness stamps all ride in ProviderIds.
/// StartDate and EndDate (what has been written) come with every item.
const String kLiveCalmLeanItemFields = 'ProviderIds';

/// The item the host keeps after a lean read: the last full read with the
/// lean read's ProviderIds, StartDate and EndDate laid over it, so what the
/// host opens the buffer from (its media sources, its path) is never lost to
/// a lean answer. With no full read yet, the lean answer itself.
Map<String, dynamic> liveCalmMergeLeanItem(
  Map<String, dynamic>? full,
  Map<String, dynamic> lean,
) {
  if (full == null) return lean;
  return <String, dynamic>{
    ...full,
    for (final key in const ['ProviderIds', 'StartDate', 'EndDate'])
      if (lean.containsKey(key)) key: lean[key],
  };
}

/// The longest a break with no settled end is covered before the programme
/// is put back whatever the marks say: the server's own cap on a break with
/// no end (`CALM_LIVE_BREAK_MAX_S`, 7 min) plus the behind target.
const Duration kLiveCalmOpenCeiling = Duration(minutes: 10);

/// How far past an open break's published end the viewer may be and still
/// have it covered. A source that marks its own breaks (Pluto's cue pods)
/// publishes the end the moment the pod ends, so the whole settle lag. Where
/// comskip finds them (detect), the end it has published is where the
/// commercials were seen to stop: [kLiveCalmDetectPastEnd] past it, never
/// more (the owner 2026-11-22: Calm over the football game must not happen again).
Duration liveCalmOpenPastEnd(LiveBufferMode mode) =>
    mode == LiveBufferMode.cues ? liveCalmSettleLag(mode) : kLiveCalmDetectPastEnd;

/// See [liveCalmOpenPastEnd].
const Duration kLiveCalmDetectPastEnd = Duration(seconds: 10);

/// Whether [b]'s end may still be growing, with [recorded] written so far on
/// the buffer's axis.
bool liveCalmBreakOpen(
  CommercialBreak b, {
  required Duration recorded,
  required LiveBufferMode mode,
}) =>
    recorded - b.end < liveCalmSettleLag(mode);

/// The break on a buffer to cover with the viewer at [position], or null.
///
/// Two kinds, and both are filled once ([LiveCalmBreaks] remembers):
///  * a KNOWN break: the viewer is inside it with at least
///    [kCalmMinimumBreak] of it left, exactly as on a recording;
///  * an OPEN break: its end may still be growing ([liveCalmBreakOpen]) and
///    the viewer is past its start. This is the viewer at live reaching a
///    break before its end exists: the first break of a channel visit, or
///    the next one after pressing Live. The viewer may be past the end as
///    published (it trails the edge), because the commercials are still on.
CommercialBreak? liveCalmBufferBreakToFill(
  LiveCalmBreaks answered,
  CommercialMarks marks, {
  required Duration position,
  required Duration recorded,
  required LiveBufferMode mode,
  Set<Duration> growing = const <Duration>{},
  Set<Duration> snapped = const <Duration>{},
  Duration? analysedThrough,
}) {
  final known = answered.breakToFill(marks, position);
  if (known != null) {
    return liveCalmBreakStarted(known,
                position: position, mode: mode, snapped: snapped) &&
            !liveCalmLoneJoint(known, mode)
        ? known
        : null;
  }
  for (final b in marks.breaks) {
    if (liveCalmLoneJoint(b, mode)) continue;
    if (!liveCalmBreakStarted(b,
        position: position, mode: mode, snapped: snapped)) {
      continue;
    }
    if (!liveCalmBreakOpen(b, recorded: recorded, mode: mode)) continue;
    // Past an open break's end by more than its end can trail the edge is
    // programme, not commercials: the break ended and has not aged yet.
    // Where comskip finds the breaks (detect), only [kLiveCalmDetectPastEnd]:
    // run 7, NFL on the A12, Calm covered the game twice (published ends 26 s
    // and 49 s behind the viewer) and the viewer ended it both times.
    if (position - b.end > liveCalmOpenPastEnd(mode) &&
        !liveCalmDetectGrowingAtLive(
          b,
          mode: mode,
          growing: growing,
          position: position,
          recorded: recorded,
          analysedThrough: analysedThrough,
        )) {
      continue;
    }
    if (answered.answeredBreak(b)) continue;
    return b;
  }
  return null;
}

/// A LONE JOINT STARTS NOTHING (the owner 2026-12-02, the A19 on KCCC N.1,
/// "Holiday Lights in Town Square": "It's getting covered with calm when
/// it shouldn't be"; "the user looses trust in it when it happens multiple
/// times"). A detect break of [kLiveCalmFirstWordMax] or less is the
/// remote site's "first word": one fade through black with silence, which a
/// concert's song ends, an applause break or a scene fade make as readily
/// as a pod's first spot. server-live-comskip v1.3.8 no longer publishes
/// one (it asks for a pod's shape: joints a spot's length apart). An older
/// remote site still may, so here too it covers nothing, in Calm or in the sound
/// rule: Calm comes up once the remote site names the pod (a pair or a grid,
/// 15 s or more).
bool liveCalmLoneJoint(CommercialBreak b, LiveBufferMode mode) =>
    mode == LiveBufferMode.detect && b.end - b.start <= kLiveCalmFirstWordMax;

/// WHEN IN DOUBT, NEVER COVER PROGRAMME (the owner 2026-11-24, the A19 on KAAA
/// N.1): comskip's published start of a break can come before the programme
/// has ended. Its 1562.66 s on buffer ca79d630-1795583718 was the show's
/// closing bumper (the black frame came at about 1566 s, the commercials at
/// 1570 s), and Calm, begun at 1562 s, covered the end of the segment. Where
/// comskip finds the breaks (detect), Calm and the sound rule begin this far
/// into a published break, never at its start; a few seconds of commercial
/// sound are the price.
const Duration kLiveCalmDetectStartPad = Duration(seconds: 5);

/// Whether the viewer at [position] is far enough into [b] for Calm to
/// begin: at its start where the house's own cues say where it starts
/// (cues mode), [kLiveCalmDetectStartPad] into it where comskip guessed.
///
/// A start the remote site snapped to a black frame ([snapped],
/// [kLiveCalmSnappedKey]) is confident: Calm begins there at once
/// (2026-11-25: the pad cost up to 5 s of commercials on every break).
bool liveCalmBreakStarted(
  CommercialBreak b, {
  required Duration position,
  required LiveBufferMode mode,
  Set<Duration> snapped = const <Duration>{},
}) =>
    position >=
    b.start +
        (mode == LiveBufferMode.detect && !liveCalmStartSnapped(b.start, snapped)
            ? kLiveCalmDetectStartPad
            : Duration.zero);

/// THE AXIS FIRST (the owner 2026-11-24): a file just opened places the viewer by
/// an estimate from its size until the reader has caught up and the axis is
/// anchored on the live point; on the A19 that estimate was 7 s and then
/// 14 s early (and 9 s on the A12), so a break reached in that window could
/// start Calm over programme. Joined to a file, no break is decided until
/// the axis is anchored; on the channel's own stream there is no estimate.
bool liveCalmPlaceKnown({required bool joined, required bool axisAnchored}) =>
    liveCalmAnchorGateOffForTests || !joined || axisAnchored;

/// Widget suites set this (test/flutter_test_config.dart): their fake files
/// are never anchored (no edge stamp, no reader readings over time). The
/// gate's own tests and one host test turn it back on.
bool liveCalmAnchorGateOffForTests = false;

/// NOTHING MISSED ON THE RETURN (the owner 2026-11-25, the A19 on KAAA): the
/// return lands by the file's size estimate, and the axis anchored 18 s
/// later put the ring's start 27 s after the estimate (1460 s, not 1433 s):
/// the viewer, put back "at 1523 s", was at about 1550 s, 27 s of programme
/// never seen. Once anchored, the session position to seek to so the
/// viewer is where the return meant ([intended], the return point moved on
/// by the time played since), or null when they already are (within
/// [tolerance]). Held to what the ring holds.
Duration? liveCalmReturnCorrection({
  required Duration intended,
  required Duration ringStart,
  required Duration sessionNow,
  Duration tolerance = const Duration(seconds: 2),
  Duration? seekableStart,
  Duration? seekableEnd,
}) {
  final at = ringStart + sessionNow;
  if ((at - intended).abs() <= tolerance) return null;
  var target = intended - ringStart;
  if (seekableStart != null && target < seekableStart) target = seekableStart;
  if (seekableEnd != null && target > seekableEnd) target = seekableEnd;
  return target;
}

/// THE EXACT OPEN (ByteAt, section 11b): the place to ask the house's index
/// for when reopening a buffer at [target]: the join's own lead before it
/// ([LiveRecordingJoin.joinLead], 30 s), not the 90 s the size estimate
/// needs ([LiveRecordingSource.kBufferRingLead]), never before the start.
Duration liveCalmByteAtAsk(Duration target, {required Duration lead}) {
  final at = target - lead;
  return at.isNegative ? Duration.zero : at;
}

/// When a Calm over a buffer's break puts the programme back, and where.
@immutable
class LiveCalmBufferReturn {
  const LiveCalmBufferReturn({
    required this.playFor,
    required this.returnTo,
    required this.endKnown,
  });

  /// How long after the Calm began the programme comes back.
  final Duration playFor;

  /// Where on the buffer's axis, or null for live.
  final Duration? returnTo;

  /// The break's end is settled, so the countdown may be shown.
  final bool endKnown;

  @override
  bool operator ==(Object other) =>
      other is LiveCalmBufferReturn &&
      other.playFor == playFor &&
      other.returnTo == returnTo &&
      other.endKnown == endKnown;

  @override
  int get hashCode => Object.hash(playFor, returnTo, endKnown);

  @override
  String toString() => 'return after ${playFor.inSeconds}s to '
      '${returnTo == null ? 'live' : '${returnTo!.inSeconds}s'}'
      '${endKnown ? '' : ' (end not settled)'}';
}

/// The return for a Calm that began [elapsed] ago with the viewer at
/// [calmFrom] and [recordedAtStart] written (both on the buffer's axis),
/// over a break now known to end at [breakEnd].
///
/// THE ONLY TIME TAKEN FROM THE VIEWER IS ADVERT TIME (design section 3).
/// The programme always comes back at the break's end, never later and
/// never earlier in the programme, so no second of it is skipped or seen
/// twice. What moves is WHEN: Calm stays on
///  * at least as long as the commercials the viewer would have watched
///    (`breakEnd - calmFrom`): a covered break never brings them closer to
///    live;
///  * with "stay behind" on, until the viewer is [behind] behind live
///    (the top-up). the owner 2026-11-21: three minutes on every channel, and
///    the move behind must go unnoticed: it happens only inside Calm;
///  * and in every case until the end is settled, so the programme is
///    never put back into commercials that are still running.
///
/// With "stay behind" off a break that was OPEN when Calm began (the viewer
/// was at live) returns to live once it is settled: the owner's "off means the app
/// returns to live after each break". A known break the viewer reached
/// while behind by their own choice returns at its end, with no top-up.
LiveCalmBufferReturn liveCalmBufferReturn({
  required Duration breakEnd,
  required Duration calmFrom,
  required Duration recordedAtStart,
  required Duration elapsed,
  required LiveBufferMode mode,
  required bool staysBehind,
  required bool startedOpen,
  Duration behind = kLiveBufferBehindTarget,
  Duration? breakStart,
}) {
  final settle = liveCalmSettleLag(mode);
  final recordedNow = recordedAtStart + elapsed;
  final endKnown = recordedNow - breakEnd >= settle;
  // When the write edge is far enough past the break's end.
  Duration whenGap(Duration gap) => breakEnd + gap - recordedAtStart;
  final coverAll = breakEnd - calmFrom;
  Duration playFor;
  Duration? returnTo = breakEnd;
  if (endKnown &&
      calmFrom - breakEnd > kLiveCalmDetectPastEnd &&
      (staysBehind || !startedOpen)) {
    // The break, now settled, ended well before Calm began (review I2: a
    // break at live seen to grow on a read that came after its commercials
    // had stopped; I3: one the server has since cut short). Nothing to
    // cover and nothing to top up over programme: back where the viewer
    // was, at once, never earlier in the programme than what they had seen.
    // (Within [kLiveCalmDetectPastEnd] the break's own end stands, as it
    // always has.) While the end can still grow nothing changes: a break
    // still running is followed by the reads.
    return LiveCalmBufferReturn(
      playFor: elapsed,
      returnTo: calmFrom,
      endKnown: true,
    );
  }
  if (staysBehind) {
    final gap = behind > settle ? behind : settle;
    final topUp = whenGap(gap);
    playFor = topUp > coverAll ? topUp : coverAll;
  } else if (startedOpen) {
    playFor = whenGap(settle);
    // Server review I-a (2026-11-25): an open break whose published length
    // is [kLiveCalmFirstWordMax] or less is the remote site's fast first word,
    // not yet confirmed; were it never taken back, going to live would cost
    // the viewer the two minutes they were behind. It returns where they
    // were instead; once it grows past that, it is a break and live it is.
    final firstWord = breakStart != null &&
        breakEnd - breakStart <= kLiveCalmFirstWordMax;
    returnTo = firstWord ? calmFrom : null;
  } else {
    final settled = whenGap(settle);
    playFor = settled > coverAll ? settled : coverAll;
  }
  if (playFor > kLiveCalmOpenCeiling) playFor = kLiveCalmOpenCeiling;
  if (playFor.isNegative) playFor = Duration.zero;
  return LiveCalmBufferReturn(
    playFor: playFor,
    returnTo: returnTo,
    endKnown: endKnown,
  );
}

/// The longest a published break can be and still be only the remote site's fast
/// "first word" (at most 8 s, server-live-comskip v1.1), not a confirmed
/// break ([liveCalmBufferReturn], [liveCalmSameRunningBreak]).
const Duration kLiveCalmFirstWordMax = Duration(seconds: 10);

/// The published mark that is the break Calm is filling ([running]), or null
/// when it is gone (taken back: the programme comes back where the viewer
/// was). Its start within the server's wobble of the running break's, or
/// the running break's start inside it. Server review M-1 (2026-11-25): a
/// mark that starts at or after the running break's END is a different
/// break, never this one: an 8 s first word taken back while real
/// commercials start a few seconds after it must not hand Calm the
/// neighbour (its return at the neighbour's end would hide the programme
/// between them).
CommercialBreak? liveCalmSameRunningBreak(
  Iterable<CommercialBreak> marks,
  CommercialBreak running,
) {
  for (final b in marks) {
    if (b.start >= running.end) continue;
    final same =
        (b.start - running.start).abs() <= LiveCalmBreaks.sameBreakWithin ||
            (running.start >= b.start && running.start < b.end);
    if (same) return b;
  }
  return null;
}

/// What a later read of a RECORDING's marks asks of the Calm running over
/// [running], which the viewer entered at [playFrom]; null when it asks
/// nothing (the break is as it was, or longer: [LiveCalmBreaks.extensionFor]).
///
///  * The break is gone from the marks (taken back): the programme comes back
///    at once, where the viewer was, so nothing the remote site now calls
///    programme is skipped.
///  * Its end moved earlier by more than a second: the programme comes back
///    at the new end, [playFor] after Calm began; at once, where the viewer
///    was, when the new end is not after that place.
///
/// the owner's rule (2026-11-28, "CALM: programme over ads"): leaking a few
/// seconds of advert beats covering the show. A buffer's break has heard
/// both since 2026-11-22 ([liveCalmSameRunningBreak], review I3); a
/// recording's had only ever been extended (Fable review 2026-12-12).
({Duration playFor, Duration returnTo, bool takenBack})?
    liveCalmRecordingBreakChange(
  Iterable<CommercialBreak> marks, {
  required CommercialBreak running,
  required Duration playFrom,
}) {
  final found = liveCalmSameRunningBreak(marks, running);
  if (found == null) {
    return (playFor: Duration.zero, returnTo: playFrom, takenBack: true);
  }
  if (found.end >= running.end - const Duration(seconds: 1)) return null;
  final returnTo =
      Duration(milliseconds: (found.end.inMicroseconds + 999) ~/ 1000);
  if (returnTo <= playFrom) {
    return (playFor: Duration.zero, returnTo: playFrom, takenBack: true);
  }
  return (
    playFor: returnTo - playFrom,
    returnTo: returnTo,
    takenBack: false,
  );
}

/// NO FLICKER WHILE THE ISLAND IS STILL DECIDING (the owner, 2026-11-27, KAAA
/// buffer d8f42e62 on both TVs, 09:54 to 09:57 local time): the remote site published a
/// first word at 378 s (378-386), took it back 65 s later when the advert
/// grid had found no partner joint, and comskip named the same break,
/// 378-452, 30 s after that. CALM! came up at the first word, went back to
/// the commercials at the take-back, and came up again 30 s later: the
/// flicker the owner hates.
///
/// A first word ([kLiveCalmFirstWordMax] or less of marks) is the remote site's
/// fast guess, so its take-back is "not confirmed yet", not "programme".
/// While the remote site has not analysed far enough past it to have named the
/// break ([kLiveCalmTakeBackThrough] past the word's end on its Through
/// stamp), and for at most [kLiveCalmTakeBackHold], Calm stays up with the
/// return set to where the viewer was, so whatever the remote site decides, no
/// second of programme is skipped or seen twice: the same mark coming back
/// (or growing into a break) carries Calm on, and nothing coming back puts
/// the programme back where Calm began.
///
/// Every never-cover-programme answer still ends Calm at once:
///  * a longer mark taken back (a grid, a pair or comskip's own): the
///    remote site's verdict (review I3);
///  * a break the viewer did not meet at live (not [startedOpen]), or a
///    source that marks its own breaks (cues): their marks are not guesses;
///  * the stretch inside a gap the remote site published as programme
///    ([LiveCalmProgrammeGaps], [insidePublishedProgramme]);
///  * a later break published past the word (the stretch between is
///    programme as published);
///  * the remote site's fresh Through stamp past the word by
///    [kLiveCalmTakeBackThrough].
bool liveCalmHoldTakenBack({
  required CommercialBreak takenBack,
  required LiveBufferMode mode,
  required bool startedOpen,
  required Duration heldFor,
  required Iterable<CommercialBreak> marks,
  Duration? analysedThrough,
  bool insidePublishedProgramme = false,
}) {
  if (mode != LiveBufferMode.detect || !startedOpen) return false;
  if (takenBack.end - takenBack.start > kLiveCalmFirstWordMax) return false;
  if (heldFor >= kLiveCalmTakeBackHold) return false;
  if (insidePublishedProgramme) return false;
  if (marks.any((b) => b.start >= takenBack.end)) return false;
  if (analysedThrough != null &&
      analysedThrough >= takenBack.end + kLiveCalmTakeBackThrough) {
    return false;
  }
  return true;
}

/// How far past a taken-back first word the remote site must have analysed
/// (its Through stamp) for its silence there to be its answer: comskip names
/// a break's end about 45 s behind what it has read (the remote site's
/// COMSKIP_LAG_S) plus one 15 s step of growth. On 11-27 comskip named
/// 378-452 with its point about 40 to 55 s past the word's end of 386 s.
const Duration kLiveCalmTakeBackThrough = Duration(seconds: 60);

/// The longest Calm waits over a taken-back first word: two of the remote site's
/// 30 s ticks (the 11-27 break came back on the first).
const Duration kLiveCalmTakeBackHold = Duration(seconds: 60);

/// The behind target in the units [liveCalmBufferReturn] reads.
const Duration kLiveBufferBehindTarget = Duration(seconds: 180);

/// How far before a marked break a backward skip that would land inside it
/// lands instead (design section 5).
const Duration kLiveCalmSkipBeforeBreak = Duration(seconds: 5);

/// A SKIP NEVER LANDS IN A MARKED BREAK (design section 5, rules behind the
/// table). Where a skip from [from] to [target] would land inside one of
/// [breaks] (all on one axis): forward lands at that break's end, backward
/// lands [kLiveCalmSkipBeforeBreak] before its start. A skip that crosses a
/// whole break lands where it was aimed. [earliest] and [latest] are the
/// reachable ends; nothing lands outside them.
///
/// Only on a buffer: a real recording's transport is untouched (design
/// section 5, last rule).
Duration liveCalmSnapSkip({
  required Duration from,
  required Duration target,
  required List<CommercialBreak> breaks,
  Duration? earliest,
  Duration? latest,
}) {
  final forward = target >= from;
  var at = target;
  for (final b in breaks) {
    if (at <= b.start || at >= b.end) continue;
    at = forward ? b.end : b.start - kLiveCalmSkipBeforeBreak;
    break;
  }
  if (latest != null && at > latest) at = latest;
  if (earliest != null && at < earliest) at = earliest;
  return at;
}

/// A scrub let go at [target]: inside a marked break it lands at that
/// break's end (design section 5, "Scrub on the bar").
Duration liveCalmSnapScrub({
  required Duration target,
  required List<CommercialBreak> breaks,
  Duration? latest,
}) {
  for (final b in breaks) {
    if (target > b.start && target < b.end) {
      final end = b.end;
      return latest != null && end > latest ? latest : end;
    }
  }
  return target;
}

/// KEEP THE DISTANCE (acceptance run 4, 2026-11-22). the owner: "ALWAYS 3 minutes
/// behind". On the A12 the first picture after a Calm return was late (a
/// Pluto pod's end changes the picture size twice in the first second), the
/// engine's first-frame watchdog re-anchored at the ring's edge, and the
/// delivery-interval reopen (LiveDeliveryOffset) then reopened the buffer AT
/// LIVE: the viewer lost the three minutes nobody asked to lose.
///
/// This remembers how far behind live the viewer has been keeping, and when
/// the playhead lands at live with no input from the viewer, hands that
/// distance back so the host reopens the buffer there. Any input (a key, a
/// remote command, a touch scrub) forgets it: Live pressed is live. Bounded:
/// at most one restore a minute and [maxRestores] in [restoreWindow], so a
/// stream that will not draw a picture behind live cannot loop.
class LiveCalmKeepBehind {
  LiveCalmKeepBehind({DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;

  /// Behind live by at least this is a distance being kept.
  static const Duration minKept = Duration(seconds: 60);

  /// Within this of live is "landed at live".
  static const Duration atLive = Duration(seconds: 30);

  /// A kept distance older than this is not acted on (the windows come every
  /// second or so while playing; a gap this long is a stall or a new tune).
  static const Duration memory = Duration(seconds: 20);

  /// No restore within this of the viewer's last input.
  static const Duration quietInput = Duration(seconds: 10);

  /// At most one restore in this long...
  static const Duration gap = Duration(seconds: 60);

  /// ...and at most [maxRestores] in [restoreWindow].
  static const int maxRestores = 3;
  static const Duration restoreWindow = Duration(minutes: 10);

  Duration? _kept;
  DateTime? _keptAt;
  DateTime? _inputAt;
  Duration? _lastGood;
  DateTime? _lastGoodAt;
  DateTime? _atLiveSince;

  /// SETTLE AFTER A REOPEN (the owner 2026-11-24, the A12 on KAAA): a reopen of
  /// the buffer the viewer did not ask for (Calm's return, a restore) opens
  /// the file and then lands at its target; a window read before it has
  /// landed puts the playhead near the file's start and "measured" 1,570 s
  /// behind live, which the next automatic reopen then "restored": the A12
  /// went back to about 110 s of a 26-minute buffer, replayed what had been
  /// watched, and Calm covered the same break again. Until a window shows
  /// the playhead within [settleTolerance] of where the reopen aimed (moving
  /// on at playing speed since), or [settleCeiling] passes, windows measure
  /// nothing.
  Duration? _settleTarget;
  DateTime? _settleAt;

  /// Where in the file the viewer last was, from a window that measured
  /// ([_place] at [_placeAt]), or where an automatic reopen put them. An
  /// automatic reopen never goes earlier than this has moved on to since
  /// ([maxBehind]); only the viewer's own input forgets it.
  Duration? _place;
  DateTime? _placeAt;

  /// How near the reopen's target a window must put the playhead to count.
  static const Duration settleTolerance = Duration(seconds: 10);

  /// Past this after a reopen its windows are trusted again, landed or not.
  static const Duration settleCeiling = Duration(seconds: 30);

  /// A landing at live counts once it has lasted this long: a single window
  /// at live while the engine's axis settles after a reopen is not a move.
  static const Duration confirmAtLive = Duration(seconds: 3);

  /// How long the last good distance stays usable for a failure reopen (a
  /// failure loop's attempts run about half a minute each).
  static const Duration lastGoodMemory = Duration(minutes: 2);

  /// The distance behind live of the last window in which the picture was
  /// moving, when it was a kept distance ([minKept] or more) and recent.
  /// The failure loop reopens there rather than at a place worked out from
  /// an axis that may not be anchored yet (run 4: an unanchored reopen put
  /// the A12 at 30 s of a 15-minute buffer).
  Duration? get lastGood {
    final d = _lastGood;
    final at = _lastGoodAt;
    if (d == null || at == null || d < minKept) return null;
    return _clock().difference(at) > lastGoodMemory ? null : d;
  }
  final List<DateTime> _restores = <DateTime>[];

  /// The distance being kept, for the log.
  Duration? get kept => _kept;

  /// True within [gap] of a restore: the restore is itself a reopen, so a
  /// second automatic reopen (at live) must stand aside for it.
  bool get justRestored =>
      _restores.isNotEmpty && _clock().difference(_restores.last) < gap;

  /// Slack for the window's own rounding and the engine's ticks.
  static const Duration windowSlack = Duration(seconds: 5);

  /// True when a window agrees with itself: the playhead inside the window
  /// it reports, and the distance behind live no longer than the window
  /// holds. Run 4b (the A12, a Pluto buffer): the
  /// engine's axis jumped, giving a position of 96262 s in an 1100 s window
  /// and 1150 s behind in a 2 s ring; such a window measures nothing.
  static bool windowAgrees({
    required Duration position,
    required Duration seekableStart,
    required Duration seekableEnd,
    required Duration behindLive,
  }) {
    if (seekableEnd < seekableStart) return false;
    if (position < seekableStart - windowSlack) return false;
    if (position > seekableEnd + windowSlack) return false;
    return behindLive <= seekableEnd - seekableStart + windowSlack;
  }

  /// The viewer did something: whatever they land on is their choice.
  void noteInput() {
    _inputAt = _clock();
    _kept = null;
    _settleTarget = null;
    _settleAt = null;
    _place = null;
    _placeAt = null;
  }

  /// A new tune, a channel change, Calm off: nothing to keep.
  void reset() {
    _atLiveSince = null;
    _kept = null;
    _keptAt = null;
    _lastGood = null;
    _lastGoodAt = null;
    _settleTarget = null;
    _settleAt = null;
    _place = null;
    _placeAt = null;
  }

  /// An automatic reopen of the buffer at [target] in the file (null: at
  /// live). Its windows measure nothing until it has landed
  /// ([settleTolerance], [settleCeiling]); the distance kept before it is
  /// forgotten (it was measured from a place the reopen has moved), and the
  /// target is the viewer's place from now on.
  void noteReopened(Duration? target) {
    final now = _clock();
    _kept = null;
    _keptAt = null;
    _lastGood = null;
    _lastGoodAt = null;
    _atLiveSince = null;
    _settleAt = now;
    _settleTarget = target;
    if (target != null) {
      _place = target;
      _placeAt = now;
    }
  }

  /// The most an automatic reopen may put the viewer behind live with
  /// [recorded] written: never earlier in the file than their last place
  /// has moved on to since (null when no place is known).
  Duration? maxBehind(Duration recorded) {
    final place = _place;
    final at = _placeAt;
    if (place == null || at == null) return null;
    final now = place + _clock().difference(at);
    final most = recorded - now;
    return most.isNegative ? Duration.zero : most;
  }

  /// [behind], held to [maxBehind]: what an automatic reopen may use.
  Duration capped(Duration behind, Duration recorded) {
    final most = maxBehind(recorded);
    return most != null && behind > most ? most : behind;
  }

  /// One window on the buffer while it plays (never during Calm or a
  /// landing). Returns the distance to reopen at when the playhead has just
  /// been moved to live without the viewer, else null.
  ///
  /// Only windows in which the picture is moving are passed: a playhead
  /// stuck on a failed open measures nothing.
  ///
  /// [recorded] (what the file holds now) lets a window be placed in the
  /// file: after an automatic reopen it is ignored until it shows the
  /// playhead where the reopen aimed ([noteReopened]).
  Duration? noteWindow(Duration behindLive, {Duration? recorded}) {
    final now = _clock();
    final settleAt = _settleAt;
    if (settleAt != null) {
      final target = _settleTarget;
      final waited = now.difference(settleAt);
      if (waited < settleCeiling) {
        if (target == null) {
          // A reopen at live: landed once the window says so.
          if (behindLive > atLive) return null;
        } else {
          if (recorded == null) return null;
          final at = recorded - behindLive;
          final aimed = target + waited;
          if ((at - aimed).abs() > settleTolerance) return null;
        }
      }
      _settleAt = null;
      _settleTarget = null;
    }
    if (recorded != null) {
      _place = recorded - behindLive;
      _placeAt = now;
    }
    _lastGood = behindLive;
    _lastGoodAt = _clock();
    if (behindLive > atLive) _atLiveSince = null;
    if (behindLive >= minKept) {
      _kept = behindLive;
      _keptAt = _clock();
      return null;
    }
    if (behindLive > atLive) return null;
    final since = _atLiveSince ??= _clock();
    if (_clock().difference(since) < confirmAtLive) return null;
    _atLiveSince = null;
    return claim();
  }

  /// The delivery-interval reopen asks before reopening at live: the
  /// distance to reopen at instead, or null for live.
  Duration? claim() {
    final kept = _kept;
    final at = _keptAt;
    if (kept == null || at == null) return null;
    final now = _clock();
    if (now.difference(at) > memory) {
      _kept = null;
      return null;
    }
    final input = _inputAt;
    if (input != null && now.difference(input) < quietInput) return null;
    _restores.removeWhere((t) => now.difference(t) > restoreWindow);
    if (_restores.length >= maxRestores) return null;
    if (_restores.isNotEmpty && now.difference(_restores.last) < gap) {
      return null;
    }
    _restores.add(now);
    _kept = null;
    return kept;
  }
}

/// How near the write edge Calm has to begin for its break to count as
/// reached AT live.
const Duration kLiveCalmAtLiveTolerance = Duration(seconds: 30);

/// THE MANUAL OVERRIDE's place (the owner 2026-11-21: Back during a covered break
/// plays the stream at the point that belongs to now, keeping the distance).
/// Null means live: only an open break whose Calm began within
/// [kLiveCalmAtLiveTolerance] of what was written then. Every other break
/// comes back at [calmFrom] + [elapsed] (run 6, 2026-11-22: an open break
/// reached 148 s behind live went to live).
Duration? liveCalmOverrideTarget({
  required Duration calmFrom,
  required Duration elapsed,
  required Duration? recordedAtStart,
  required bool startedOpen,
}) {
  final atLive = recordedAtStart != null &&
      recordedAtStart - calmFrom <= kLiveCalmAtLiveTolerance;
  if (startedOpen && atLive) return null;
  return calmFrom + elapsed;
}

/// THE STAMPED LIVE EDGE (server-live-buffer 1.0.7, runs 8 and 9,
/// 2026-11-22). The house reads a buffer file's newest video PTS at its tail
/// and stamps `ProviderIds.MoonTvLiveEdge = "<pts seconds>@<unix seconds>"`.
/// The engine plays these buffers on the stream's own PTS axis, so the live
/// point on the session axis is that PTS plus the time since it was read:
/// one source of truth for where live is, where the app's reader (held short
/// of the file's end) and its byte estimates (tens of seconds out on Pluto)
/// were not. Measured by ffprobe: a return planned 180 s behind was 166 s.
@immutable
class LiveEdgeStamp {
  const LiveEdgeStamp({required this.pts, required this.at, this.firstPts});

  /// The newest video PTS in the file when it was read.
  final Duration pts;

  /// When it was read (the remote site's clock).
  final DateTime at;

  /// The file's FIRST video PTS (`ProviderIds.MoonTvFirstPts`, seconds),
  /// when the house stamped it: a buffer started long after its stream's
  /// timeline began (a 4 h roll, a stall replacement, a second TV's later
  /// buffer on a Pluto session) has PTS minutes to hours from zero, and
  /// "how much is recorded" is then [pts] minus this, not [pts] (review m1,
  /// 2026-11-22). Null: measured from zero, as before.
  final Duration? firstPts;

  /// The stamp's newest PTS less the file's first (zero when that is not
  /// stamped).
  Duration get sinceFirst => pts - (firstPts ?? Duration.zero);

  /// The stamp on a buffer's item, or null when there is none or it cannot
  /// be read.
  static LiveEdgeStamp? fromItem(Map<String, dynamic>? raw) {
    final ids = raw?['ProviderIds'];
    if (ids is! Map) return null;
    Object? value;
    for (final e in ids.entries) {
      if (e.key.toString().toLowerCase() == 'moontvliveedge') value = e.value;
    }
    Duration? first;
    for (final e in ids.entries) {
      if (e.key.toString().toLowerCase() != 'moontvfirstpts') continue;
      final v = double.tryParse(e.value.toString());
      if (v != null && !v.isNaN && v >= 0) {
        first = Duration(microseconds: (v * 1e6).round());
      }
    }
    if (value is! String) return null;
    final parts = value.split('@');
    if (parts.length != 2) return null;
    final pts = double.tryParse(parts[0]);
    final unix = int.tryParse(parts[1]);
    if (pts == null || unix == null || pts.isNaN || pts < 0 || unix <= 0) {
      return null;
    }
    return LiveEdgeStamp(
      pts: Duration(microseconds: (pts * 1e6).round()),
      at: DateTime.fromMillisecondsSinceEpoch(unix * 1000, isUtc: true),
      firstPts: first,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is LiveEdgeStamp &&
      other.pts == pts &&
      other.at == at &&
      other.firstPts == firstPts;

  @override
  int get hashCode => Object.hash(pts, at, firstPts);
}

/// A stamp older than this is not used: the house re-stamps a held buffer at
/// least every 15 minutes, so an older one belongs to a buffer it no longer
/// reads (or a server before 1.0.7).
const Duration kLiveEdgeMaxAge = Duration(minutes: 20);

/// How far the TV's clock may run behind the remote site's before a stamp from
/// "the future" is refused rather than read as just taken.
const Duration kLiveEdgeMaxSkew = Duration(seconds: 60);

/// Where live is on the engine's session axis at [now], or null (no stamp,
/// a stale one, or one too far in the TV's future). [seekableEnd] is what
/// the engine has read: live is never before it, which also absorbs a TV
/// clock a little behind the remote site's.
Duration? liveEdgeSessionAt(
  LiveEdgeStamp? stamp, {
  required DateTime now,
  Duration? seekableEnd,
}) {
  if (stamp == null) return null;
  // The stamp's time is the server's; so is "now" (review I6).
  var age = ServerClock.toServer(now).difference(stamp.at);
  if (age > kLiveEdgeMaxAge) return null;
  if (age.isNegative) {
    if (-age > kLiveEdgeMaxSkew) return null;
    age = Duration.zero;
  }
  final live = stamp.pts + age;
  if (seekableEnd != null && live < seekableEnd) return seekableEnd;
  return live;
}

/// The session axis minus the recording axis (session = recording + this),
/// from the stamped edge and what the recording's own clock says has been
/// recorded at [now]; null without a usable stamp. The landing aims at
/// recordingTarget + this, and the true distance behind live is
/// recorded - (session position - this).
Duration? liveEdgeAxisOffset(
  LiveEdgeStamp? stamp, {
  required DateTime now,
  required Duration recordedNow,
  Duration? seekableEnd,
}) {
  final live = liveEdgeSessionAt(stamp, now: now, seekableEnd: seekableEnd);
  return live == null ? null : live - recordedNow;
}

/// The ring a CALM! buffer opens with before the place aimed at: 90 s, not a
/// join's 30, so a byte estimate that misses by up to a minute (Pluto's ads
/// and programme run at different rates) still has the place inside the
/// ring (run 9: the ring began about 44 s after the estimate).
const Duration kLiveBufferRingLead = LiveRecordingSource.kBufferRingLead;

/// Whether [offset] describes the engine's session axis: the ring's first
/// frame ([seekableStart], on the session axis) falls inside what has been
/// recorded once the offset is taken off (5 s either way). A ring-relative
/// session axis, which starts at 0, does not, and the stamp is not used.
///
/// And it agrees with where the ring was opened ([ringStartEstimate], the
/// byte estimate or a previous anchor) to within [kLiveEdgeEstimateSlack]:
/// the byte estimate misses by up to a minute, never by the whole file.
bool liveEdgeAxisFits({
  required Duration offset,
  required Duration seekableStart,
  required Duration recordedNow,
  Duration? ringStartEstimate,
}) {
  final first = seekableStart - offset;
  const slack = Duration(seconds: 5);
  if (first < -slack || first > recordedNow + slack) return false;
  if (ringStartEstimate == null) return true;
  return (first - ringStartEstimate).abs() <= kLiveEdgeEstimateSlack;
}

/// See [liveEdgeAxisFits].
const Duration kLiveEdgeEstimateSlack = Duration(seconds: 120);


/// DETECT MODE AT LIVE (the owner 2026-11-22, "Start 3 min behind" for antenna
/// channels). Comskip publishes a break's end 30 to 45 s behind the live
/// edge and pushes it later every half minute while the commercials go on,
/// so a viewer at live is always more than [kLiveCalmDetectPastEnd] past
/// the end published so far (run 9: a 250 s NFL break, 448-701 s, never
/// covered). A break whose end GREW on the latest read is still on the
/// screen at live: it is covered at live, the A2 way (Calm until three
/// minutes behind, the programme back from the break's end), which is how a
/// viewer on a brand-new buffer falls behind. A viewer already behind keeps
/// the 10 s rule.
///
/// AND ONLY WHILE ITS END IS FRESH (review I2, 2026-11-22): the end must be
/// within [kLiveCalmDetectFreshEnd] of what is written. Comskip's end trails
/// a break still running by its 30 s standoff plus up to one 15 s step; an
/// end further back than that last grew on a read that came after the
/// commercials had stopped, so the viewer at live is already watching the
/// programme again (run 13, the A19 at 16:17: Calm began at 201 s over a
/// break that had ended at 155 s, 49 s behind the edge).
///
/// WHERE THE ISLAND SAYS HOW FAR IT HAS ANALYSED ([analysedThrough],
/// [kLiveCalmThroughKey], 2026-11-25): that decides instead. An end within
/// [kLiveCalmThroughRunning] of what comskip has looked at is the break
/// still running at its frontier, however far behind the recording edge the
/// analysis is (KCCC on the A19: the ends trailed the edge by 49 to 78 s, so
/// the 45 s rule never let a viewer at live in, and the whole first break of
/// a new buffer played); an end further back than that has ended, even
/// within 45 s of the edge (I2's protection, kept).
bool liveCalmDetectGrowingAtLive(
  CommercialBreak b, {
  required LiveBufferMode mode,
  required Set<Duration> growing,
  required Duration position,
  required Duration recorded,
  Duration? analysedThrough,
}) =>
    mode == LiveBufferMode.detect &&
    recorded - position <= kLiveCalmAtLiveTolerance &&
    (analysedThrough != null
        ? analysedThrough - b.end <= kLiveCalmThroughRunning
        : recorded - b.end <= kLiveCalmDetectFreshEnd) &&
    growing.any(
      (s) => (s - b.start).abs() <= LiveCalmBreaks.sameBreakWithin,
    );

/// How near the analysed-through point a growing break's end must be for
/// the break to be running ([liveCalmDetectGrowingAtLive]): comskip's own
/// standoff and one step of growth.
const Duration kLiveCalmThroughRunning = Duration(seconds: 15);

/// The key of a buffer's analysed-through stamp in the item's
/// `ProviderIds`: `1;<analysed through, s on the marks' axis>;<unix>`
/// (server-live-comskip, 2026-11-25).
const String kLiveCalmThroughKey = 'MoonTvLiveEdlThrough';

/// A stamp older than this is not used (the remote site writes it with every
/// publish, every half minute while a break runs).
const Duration kLiveCalmThroughMaxAge = Duration(seconds: 90);

/// How far comskip has analysed [raw]'s buffer, or null: no stamp, one it
/// cannot read, or one older than [kLiveCalmThroughMaxAge] at [now].
Duration? liveCalmAnalysedThroughFromItem(
  Map<String, dynamic>? raw,
  DateTime now,
) {
  final ids = raw?['ProviderIds'];
  if (ids is! Map) return null;
  Object? value;
  for (final e in ids.entries) {
    if ('${e.key}'.toLowerCase() == kLiveCalmThroughKey.toLowerCase()) {
      value = e.value;
    }
  }
  final parts = value?.toString().split(';');
  if (parts == null || parts.length < 3 || parts[0].trim() != '1') return null;
  final t = double.tryParse(parts[1].trim());
  final unix = int.tryParse(parts[2].trim());
  if (t == null || !t.isFinite || t < 0 || unix == null) return null;
  final at = DateTime.fromMillisecondsSinceEpoch(unix * 1000, isUtc: true);
  if (now.toUtc().difference(at) > kLiveCalmThroughMaxAge) return null;
  return Duration(microseconds: (t * 1e6).round());
}

/// See [liveCalmDetectGrowingAtLive].
const Duration kLiveCalmDetectFreshEnd = Duration(seconds: 45);

/// The starts of the breaks in [now] whose end moved later than in
/// [before] (the same break: starts within [LiveCalmBreaks.sameBreakWithin]).
Set<Duration> liveCalmGrowingBreaks(
  CommercialMarks before,
  CommercialMarks now,
) => <Duration>{
      for (final b in now.breaks)
        if (before.breaks.any(
          (a) =>
              (a.start - b.start).abs() <= LiveCalmBreaks.sameBreakWithin &&
              b.end > a.end,
        ))
          b.start,
    };

/// Where a tune onto a detect-mode buffer that already holds three minutes
/// starts (the owner 2026-11-22): [kLiveBufferBehindTarget] behind what has been
/// written, quietly, so the breaks comskip finds are ahead of the viewer.
/// Null for any other buffer, one that does not hold three minutes and ten
/// seconds yet (it starts at live and falls behind at its first covered
/// break), a viewer not at live, or "stay behind" off.
Duration? liveCalmDetectStartBehind({
  required LiveBufferMode mode,
  required Duration recorded,
  required Duration channelBehind,
  required bool staysBehind,
}) {
  if (mode != LiveBufferMode.detect || !staysBehind) return null;
  if (channelBehind > kLiveCalmAtLiveTolerance) return null;
  if (recorded < kLiveBufferBehindTarget + const Duration(seconds: 10)) {
    return null;
  }
  return recorded - kLiveBufferBehindTarget;
}

/// How far a stream's own timeline may run from the recording's for the
/// engine to play it on that timeline (Pluto: tens of seconds). Beyond it
/// (an antenna stream's PTS is hours) the engine's axis is the ring's own.
const Duration kLiveEdgeAxisPlausible = Duration(minutes: 10);

/// The channels this TV played AT live a moment ago (review m9, 2026-11-22),
/// so a tune back onto one is never started three minutes behind into what
/// the viewer has just watched. Process-wide (a channel change makes a new
/// host), bounded, and forgotten after [window].
abstract final class LiveCalmRecentLive {
  static const Duration window = Duration(minutes: 5);
  static const int maxHeld = 16;
  static final Map<String, DateTime> _at = <String, DateTime>{};

  static void note(String channelId, {DateTime? now}) {
    if (channelId.isEmpty) return;
    _at.remove(channelId);
    _at[channelId] = now ?? DateTime.now();
    while (_at.length > maxHeld) {
      _at.remove(_at.keys.first);
    }
  }

  static bool seenWithin(String channelId, {DateTime? now}) {
    final at = _at[channelId];
    if (at == null) return false;
    return (now ?? DateTime.now()).difference(at) < window;
  }

  @visibleForTesting
  static void debugReset() => _at.clear();
}

/// Where a viewer who reached the end of a buffer's old file goes on in the
/// file that replaced it (the 4 h roll): the old file's last frame on the
/// wall clock, less the new file's start (review m3, 2026-11-22: the two
/// files share 8 to 17 s, and a hop to 0 replayed them). Zero when either
/// start is unknown or the overlap is not a plausible one (under 2 min).
Duration liveBufferRollHop({
  required DateTime? oldStart,
  required Duration? oldEndPosition,
  required DateTime? newStart,
}) {
  if (oldStart == null || oldEndPosition == null || newStart == null) {
    return Duration.zero;
  }
  final hop = oldStart.add(oldEndPosition).difference(newStart);
  if (hop <= Duration.zero || hop >= const Duration(minutes: 2)) {
    return Duration.zero;
  }
  return hop;
}

