import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import 'in_progress_recording.dart';
import 'live_recording_source.dart';

/// Tuning to a channel whose programme is being recorded plays the recording
/// instead of the channel's own stream (timeshift Design R, joined from the
/// lineup).
///
/// the owner, 2026-09-24 21:20 local time: *"Night desk is recording right now, I just
/// tried joining it from the guide and it wouldn't let me rewind into what
/// was recorded."* The plain live tune gives a ring that starts when the
/// viewer tuned in; the recording already holds everything from the start of
/// the programme. So a tune to a channel whose programme is being recorded
/// opens the recording's growing file as the live host's source, lands the
/// viewer at the live point, and lets Rewind go back into the recording.
///
/// WHAT THE ENGINE CAN AND CANNOT DO, read from its source (2026-09-25): a
/// growing source is read by ONE sequential reader from the byte it is
/// opened at, and the ring can only grow forwards. So there is no single
/// open that is both "at the live point now" and "holding the start": opened
/// at the start, the picture reaches live only once the reader has read the
/// whole file, which the engine paces at 8x (`IngestPacer`) and so takes a
/// seventh of the recording's age (measured on the TV 2026-09-24: edge
/// 102 s to 1605 s over 181 s). Twenty minutes into Night Desk that is
/// three minutes of tuning card on every channel change.
///
/// So the join opens [joinLead] before the live point (read in one burst,
/// because the pacer never engages inside a minute of the viewer) and lands
/// at live. Going back further than the ring holds reopens the same file at
/// the place asked for (`RecordingReach` on the backend), which costs the
/// same second or two a channel change does.
///
/// The whole recording is reachable, from its start to live, whatever room
/// the TV has (the owner, 2026-09-24: "Why 30m only? Can we safely do more given
/// the hardware?"). Until then a reopen could only land as far back as the
/// ring's byte budget could hold from there to live (about 31 minutes on the
/// household's TV), because after a reopen the reader ran on to the file's
/// end and the ring had to hold all of it. Now the reader is held [readAhead]
/// ahead of the viewer (`LoadOptions.growingReadAheadSeconds`), so the ring
/// holds what they watched since the landing plus [readAhead], and a seek
/// past the ring's edge reopens forwards the same way (`RecordingReach
/// .reachForward`).
abstract final class LiveRecordingJoin {
  /// How far before the place asked for the reader opens, for a join at
  /// live and for every reopen of a joined recording. Under the engine's one
  /// minute pacing threshold on purpose; see
  /// `LiveRecordingSource.resumeLeadCap`.
  static const Duration joinLead = Duration(seconds: 30);

  /// How far the engine's reader may run ahead of the viewer on a joined
  /// recording. Three minutes, because:
  ///
  ///  * it is well past [joinLead] (the landing needs the reader to reach
  ///    the place aimed at, half a minute past where it opened) and past the
  ///    engine's one minute pacing threshold, so the first minute after a
  ///    reopen is still read in one burst;
  ///  * it absorbs a server or network stall of up to three minutes with
  ///    no picture lost (the engine gives up on a silent source after 90 s,
  ///    `growingSourceDeadlineSeconds`), and six Forward 30 presses in a row
  ///    are served from the ring without a reopen;
  ///  * it is small next to the ring: at the top measured bitrate
  ///    (19.4 Mbps) three minutes are 437 MB, under half of the smallest
  ///    budget the recording route opens with (1 GiB,
  ///    `LiveRecordingSource.kMinimumByteBudget`), and the engine also holds
  ///    the reader to half the ring's byte budget whatever the bitrate, so
  ///    head eviction always leaves the other half behind the viewer.
  ///
  /// Longer buys little (a forward jump past it costs one reopen, a second or
  /// two) and costs a longer 8x read in the background after every reopen.
  static const Duration readAhead = Duration(minutes: 3);

  /// How close to live the ring's edge has to be to count as live, for
  /// every "go to live" decision on a recording that is still being written.
  ///
  /// the owner, 2026-10-16: "During partial recordings playback while a show is
  /// still airing, the recording gets into a loop when time shifting." The
  /// live point the controls aimed at was the recording's clock, and the
  /// ring a reopen gives back is never exactly there: the byte the file is
  /// opened at comes from the file's average rate, so the ring's edge lands
  /// a few seconds either side of the clock's live point. Judged with no
  /// tolerance, a Live press, a Forward press or a scrub to the end found
  /// the fresh ring "short of live" again and reopened again
  /// (DIAG-TIMESHIFT-LOOP-2026-10-16, 69 sessions in one watch). So within
  /// this of live, the ring's edge is live and the engine's own jump to its
  /// edge is the answer, never another reopen. The same half minute as
  /// [joinLead]: a reopen at live opens that far before the live point, so
  /// a ring it gave back is always within this of it.
  static const Duration edgeTolerance = joinLead;

  /// After a reopen of a recording lands, how long the reach stays quiet:
  /// every seek in that time is the engine's, inside the ring just opened,
  /// and no second reopen is started for the same place (see
  /// [ReachSettle]). Long enough to cover a run of Forward or Back presses
  /// (the 0 to 10 s sessions of the 2026-10-13 storm came about ten seconds
  /// apart), short next to a programme.
  static const Duration reopenSettle = Duration(seconds: 10);

  /// Whether a ring whose edge is [ringEnd] reaches [live] (both on the
  /// session axis): within [edgeTolerance] of it, or past it.
  static bool ringReachesLive({
    required Duration ringEnd,
    required Duration live,
  }) =>
      live - ringEnd <= edgeTolerance;

  /// The clock [ReachSettle] is read against in the live host. The default
  /// is the wall clock; a test puts a fake here (to step past
  /// [reopenSettle] without waiting) and puts the default back afterwards.
  /// Nothing in the app assigns it.
  static DateTime Function() settleClock = DateTime.now;

  /// The most a channel tune waits to learn whether it should join a
  /// recording. Past this it plays the channel live, as it always did.
  static const Duration resolveBudget = Duration(seconds: 4);

  /// The range probe the host's join uses. The default is the real HTTP
  /// call; a test puts a fake here and puts the default back afterwards.
  /// Nothing in the app assigns it.
  static RecordingRangeProbe rangeProbe = LiveRecordingSource.httpRangeProbe;

  /// The raw recording item for what is airing now on [channelId], when it
  /// is being recorded and its file is listed, else null with the reason in
  /// plain words.
  ///
  /// Two small requests, measured against the household's server on
  /// 2026-09-25: what is airing on one channel (`/LiveTv/Programs` with the
  /// window pinned to now, 12 ms), and only when that programme carries a
  /// `TimerId`, the recordings still being written (`/LiveTv/Recordings
  /// ?IsInProgress=true`, 154 ms). A recording row carries no `ChannelId`
  /// and the server ignores a `ChannelId` filter on that endpoint, so the
  /// row is matched by the programme's `TimerId`.
  ///
  /// [excludeItemIds] are recordings this host has already seen end, so a
  /// server that still lists one as in progress for a few seconds cannot
  /// send the viewer straight back into it.
  static Future<({Map<String, dynamic>? item, String why})> find({
    required MediaServerClient client,
    required String channelId,
    DateTime? now,
    Set<String> excludeItemIds = const <String>{},
  }) async {
    final clock = now ?? DateTime.now();
    final guide = await client.liveTvApi.getGuide(
      startDate: clock,
      endDate: clock,
      channelIds: [channelId],
      enableImages: false,
      enableTotalRecordCount: false,
      enableUserData: false,
      userId: client.userId,
    );
    final airing = airingNow(guide['Items'], clock);
    if (airing == null) {
      return (item: null, why: 'nothing airing in the guide');
    }
    final timerId = _text(airing['TimerId']);
    if (timerId == null) {
      return (item: null, why: 'what is airing is not being recorded');
    }
    final recordings = await client.liveTvApi.getRecordings(
      isInProgress: true,
      // ProviderIds so the house's hidden buffers (CALM! over live TV) are
      // known by their stamp and never joined as a recording.
      fields: 'Path,ProviderIds',
      enableImages: false,
    );
    final item = matchRecording(
      recordings['Items'],
      timerId: timerId,
      now: clock,
      excludeItemIds: excludeItemIds,
    );
    if (item == null) {
      return (
        item: null,
        why: 'it is being recorded but the recording is not listed yet',
      );
    }
    return (item: item, why: 'recording ${item['Id']} of timer $timerId');
  }

  /// The programme in [items] airing at [now]: started at or before it and
  /// not yet ended. On overlapping guide data the one that started last, an
  /// equal start going to the one that ends first: the one rule the bar names
  /// a programme by (`programmeOnAt`, live_tv_guide_view_model.dart), so the
  /// join asks about the programme on screen.
  @visibleForTesting
  static Map<String, dynamic>? airingNow(Object? items, DateTime now) {
    if (items is! List) return null;
    final at = now.toUtc();
    Map<String, dynamic>? best;
    DateTime? bestStart;
    DateTime? bestEnd;
    for (final raw in items.whereType<Map>()) {
      final map = raw.cast<String, dynamic>();
      final start = _parseUtc(map['StartDate']);
      final end = _parseUtc(map['EndDate']);
      if (start == null || end == null) continue;
      if (at.isBefore(start) || !at.isBefore(end)) continue;
      if (best == null ||
          start.isAfter(bestStart!) ||
          (start.isAtSameMomentAs(bestStart) && end.isBefore(bestEnd!))) {
        best = map;
        bestStart = start;
        bestEnd = end;
      }
    }
    return best;
  }

  /// The row of [items] that is the recording of [timerId] and is still
  /// being written, or null.
  @visibleForTesting
  static Map<String, dynamic>? matchRecording(
    Object? items, {
    required String timerId,
    required DateTime now,
    Set<String> excludeItemIds = const <String>{},
  }) {
    if (items is! List) return null;
    for (final raw in items.whereType<Map>()) {
      final map = raw.cast<String, dynamic>();
      if (_text(map['TimerId']) != timerId) continue;
      final id = _text(map['Id']);
      if (id == null || excludeItemIds.contains(id)) continue;
      if (!InProgressRecording.isRecordingNow(map, now: now)) continue;
      return map;
    }
    return null;
  }

  static String? _text(Object? value) {
    final text = value?.toString();
    return text == null || text.isEmpty ? null : text;
  }

  static DateTime? _parseUtc(Object? value) {
    if (value is DateTime) return value.toUtc();
    final text = value?.toString();
    if (text == null || text.isEmpty) return null;
    return DateTime.tryParse(text)?.toUtc();
  }
}

/// Whether the reader of a joined recording has caught up with the file,
/// read from how fast the ring's edge moves and how far it is ahead of the
/// viewer.
///
/// At the file's end the edge moves with the clock, one second a second.
/// While the reader is still catching up it moves at the engine's pace (8x,
/// or faster in a burst). Unlike the byte estimate, this cannot be off by the
/// file's changes of bitrate: a viewer the estimate put a minute behind live
/// is at live when the edge moves at 1x.
///
/// But a reader held at [readAhead] past the viewer (`LiveRecordingJoin
/// .readAhead`) moves the edge at 1x too, with the viewer, while being as far
/// from live as they are: so an edge that is the bound ahead of the viewer
/// (within [heldMargin]) is a held reader, not one at the file's end, and
/// the viewer's position is part of every reading.
///
/// A HELD READER AT THE FILE'S END IS CAUGHT UP (2026-10-16). A viewer
/// about [readAhead] behind live has a reader that is both: held at the
/// bound and at the file's end, because the bound and the end are the same
/// place. Read as "held" alone it was never caught up, so the Live control
/// reopened the file at live, and a viewer who drifted back to that lag
/// (a pause, a few Back presses) was offered the reopen again
/// (DIAG-TIMESHIFT-LOOP-2026-10-16, fault 1, fix step 3). So each reading
/// also carries the recording's live point on the same axis (`frontier`):
/// an edge within [LiveRecordingJoin.edgeTolerance] of it is at the file's
/// end, held or not.
///
/// Used for two things: the Live control means "reopen at live" only while
/// the reader is behind (a seek to the ring's edge would stop short of
/// live), and once it has caught up the host re-anchors the recording's
/// axis on the edge, where the true time is known.
class RingCatchUpMeter {
  RingCatchUpMeter({
    this.window = const Duration(seconds: 3),
    this.readAhead = LiveRecordingJoin.readAhead,
  });

  /// How much clock the rate is read over.
  final Duration window;

  /// The engine's read-ahead bound for this recording, or null for a reader
  /// that runs to the file's end.
  final Duration? readAhead;

  /// An edge at least `readAhead - heldMargin` ahead of the viewer is a held
  /// reader: the engine holds at the bound plus the few seconds its feed
  /// cursor runs ahead of the picture, and the viewer's position is read a
  /// tick late.
  static const Duration heldMargin = Duration(seconds: 20);

  /// At or under this many seconds of programme per second of clock, the
  /// reader is at the file's end.
  static const double caughtUpRate = 1.5;

  final List<({DateTime at, Duration edge})> _samples = [];
  bool _caughtUp = false;
  bool _measured = false;

  bool get caughtUp => _caughtUp;

  /// True once [caughtUp] comes from readings rather than from what
  /// [reset] assumed.
  bool get measured => _measured;

  /// Forget the samples; [assumeCaughtUp] is what is believed until the
  /// next reading.
  void reset({bool assumeCaughtUp = false}) {
    _samples.clear();
    _caughtUp = assumeCaughtUp;
    _measured = false;
  }

  /// One reading of the ring's edge, with the viewer's [position] and the
  /// recording's live point ([frontier]) on the same axis when known.
  /// Returns true when this reading changed the verdict.
  bool add(
    DateTime at,
    Duration? edge, {
    Duration? position,
    Duration? frontier,
  }) {
    if (edge == null) return false;
    _samples.add((at: at, edge: edge));
    // Keep the newest sample at least [window] old and everything after it.
    while (_samples.length > 2 &&
        !at.difference(_samples[1].at).isNegative &&
        at.difference(_samples[1].at) >= window) {
      _samples.removeAt(0);
    }
    final first = _samples.first;
    final span = at.difference(first.at);
    if (span < window) return false;
    final rate = (edge - first.edge).inMilliseconds / span.inMilliseconds;
    final bound = readAhead;
    // Held at the bound, and the bound short of the file's end: a reader at
    // the end is caught up whatever its distance from the viewer.
    final atFileEnd =
        frontier != null &&
        LiveRecordingJoin.ringReachesLive(ringEnd: edge, live: frontier);
    final held =
        bound != null &&
        position != null &&
        edge - position >= bound - heldMargin &&
        !atFileEnd;
    final next = rate <= caughtUpRate && !held;
    _measured = true;
    if (next == _caughtUp) return false;
    _caughtUp = next;
    return true;
  }
}

/// The reach's quiet time after a reopen of a recording that is still being
/// written (DIAG-TIMESHIFT-LOOP-2026-10-16, fault 1, fix step 4).
///
/// A reopen gives back a small ring: half a minute before the place asked
/// for, growing from there. Until its first window arrives the engine can
/// still be publishing the last session's, and for a few seconds after the
/// landing a Forward or Back press, a scrub or a scan aimed by the
/// recording's clock can fall just outside the new ring. Each of those used
/// to reopen the file again, and the next landing was again at the edge of
/// a small ring: the reopen storm of 2026-10-13 (69 sessions, most of them
/// 0 to 10 s, in one watch of an in-progress recording).
///
/// So while a reopen lands, every seek is the engine's, inside the ring it
/// has, and the controls aim inside that ring; and until [LiveRecordingJoin
/// .reopenSettle] after it lands, a press that falls just before the new
/// ring (within [LiveRecordingJoin.joinLead] of its start) is clamped to the
/// ring by the engine (just past its edge is the engine's at any time,
/// `AppleTvBackend._afterRing`). A jump further than that is meant (the
/// start of the recording, minutes away) and reopens. A Live press after a
/// reopen at some other place reopens at live, once; a Live press while a
/// reopen AT live lands or settles is the engine's jump to its edge.
///
/// Pure: the clock is the caller's, so the rule is pinned without waiting.
class ReachSettle {
  /// The most a reopen that never reports its landing (it failed, or was
  /// replaced) keeps the reach quiet: a tune's whole budget and then some.
  /// Past it the reach works again, so a lost landing can never leave the
  /// viewer without Rewind and Live.
  static const Duration pendingCap = Duration(seconds: 30);

  bool _pending = false;
  DateTime? _until;
  bool _atLive = false;

  /// A reopen has been started at [now]; [atLive] when it aims at the live
  /// point.
  void reopening({required bool atLive, required DateTime now}) {
    _pending = true;
    _until = now.add(pendingCap);
    _atLive = atLive;
  }

  /// The reopen just started has landed at [now]: quiet until
  /// [LiveRecordingJoin.reopenSettle] after it.
  void landed(DateTime now) {
    if (!_pending) return;
    _pending = false;
    _until = now.add(LiveRecordingJoin.reopenSettle);
  }

  /// Another source, or a reopen that never opened: nothing to settle.
  void clear() {
    _pending = false;
    _until = null;
    _atLive = false;
  }

  /// True while a reopen is under way (up to [pendingCap]) or settling at
  /// [now].
  bool settling(DateTime now) {
    final until = _until;
    return until != null && now.isBefore(until);
  }

  /// Whether a Live press at [now] may reopen the file at live: not while a
  /// reopen at live is under way or settling.
  bool liveMayReopen(DateTime now) => !(settling(now) && _atLive);
}

/// WHERE A JOIN LANDS, on whatever axis the engine's session uses (run 7,
/// 2026-11-22). A join opens the file at the ring's start and aims
/// [ringTarget] past it (the recording target less the ring's start). The
/// engine's session axis is not always ring-relative: on a Pluto buffer it
/// is the stream's own timeline (the A12, run 7: the ring opened at 573 s of
/// the recording, aimed 30 s in, and the first real window was 640..838 s),
/// and a seek to 30 s there landed about 50 s late, 131 s behind live
/// instead of 180. So the landing is measured from the first real window of
/// the new session: its start is the ring's first frame, whatever the axis
/// says it is. Clamped inside the window. Works the same on a ring-relative
/// axis, whose window starts at 0.
abstract final class LiveJoinLanding {
  /// The place to seek to on the session's axis.
  static Duration at({
    required Duration ringTarget,
    required Duration seekableStart,
    required Duration seekableEnd,
  }) {
    var at = seekableStart + ringTarget;
    if (at > seekableEnd) at = seekableEnd;
    if (at < seekableStart) at = seekableStart;
    return at;
  }

  /// True once the ring holds the place aimed at (a second past it).
  static bool ready({
    required Duration ringTarget,
    required Duration seekableStart,
    required Duration seekableEnd,
  }) =>
      seekableEnd >= seekableStart + ringTarget + const Duration(seconds: 1);

  /// A window that can be landed on: both ends known and the ring holding
  /// something.
  static bool real(Duration? seekableStart, Duration? seekableEnd) =>
      seekableStart != null &&
      seekableEnd != null &&
      seekableEnd > seekableStart;
}
