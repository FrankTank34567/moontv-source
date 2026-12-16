/// CALM! over live TV's sound rule for a picture BESIDE the big one that has
/// the sound (the owner, 2026-11-23; the rules are live_calm_pictures.dart's): the
/// small picture of big and small after "Hear this one", the other half of
/// side by side, or a grid picture being heard.
///
/// Such a picture plays at live, not behind, and no CALM! clip ever plays in
/// it. Its breaks are found the one way the house finds any: a buffer of its
/// channel (live_buffer.dart), whose item carries the marks (the proxy's cue
/// marks for Pluto and cue channels, comskip's for antenna). So while it has
/// the sound, and only then, this asks for a buffer of its channel, under the
/// picture's own device id ([LiveBufferAsDevice]) so the house keeps it while
/// that picture plays it; reads its marks at the house's cadence; and, when
/// [LiveQuietTracker] says the picture is in a break, eases its sound away
/// and back through [LiveQuietHeard.setLevel]. The sound moving elsewhere,
/// the picture closing or changing channel lets the buffer go after the
/// house's own grace.
///
/// WEAKER AT LIVE THAN BEHIND, and said so (design doc, multi-picture
/// section): a break is known only once the house has seen some of it. Cue
/// channels: the sound goes about 10 to 20 s into a pod and comes back 10 to
/// 20 s after it ends. Antenna (comskip): 1 to 2 minutes into a break, and
/// back up to about a minute after the programme returns; a short break may
/// never be caught. Every doubt keeps the sound.
///
/// EVERY FAILURE IS SILENT, as the buffer's own: no route, a refusal, no
/// answer, an unreadable item: the picture plays its commercials as before.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../util/mtv_probe.dart';
import 'commercial_marks.dart';
import 'in_progress_recording.dart';
import 'live_buffer.dart';
import 'live_calm.dart';
import 'live_calm_pictures.dart';

/// The picture beside the big one that has the sound now.
@immutable
class LiveQuietHeard {
  const LiveQuietHeard({
    required this.picture,
    required this.channelId,
    required this.sessionDeviceId,
    required this.setLevel,
  });

  /// `small`, or `g1` to `g3`: which picture, for the card and the log.
  final String picture;
  final String channelId;

  /// That picture's own session device id
  /// (`<device>-small-picture`, `<device>-grid-<n>`).
  final String sessionDeviceId;

  /// Its sound, 0 to 1 of what the controller gave it.
  final Future<void> Function(double level) setLevel;

  bool sameAs(LiveQuietHeard? other) =>
      other != null &&
      other.picture == picture &&
      other.channelId == channelId &&
      other.sessionDeviceId == sessionDeviceId;

  @override
  String toString() => 'LiveQuietHeard($picture channel $channelId)';
}

class LiveQuietElsewhere {
  LiveQuietElsewhere({
    required LiveBufferApi? Function() api,
    required Future<Map<String, dynamic>> Function(
      String itemId, {
      bool lean,
    }) readItem,
    this.onChanged,
    this.dwell = kLiveBufferDwell,
    this.tick = const Duration(seconds: 1),
    DateTime Function()? clock,
    Duration fadeOut = const Duration(seconds: 3),
    Duration fadeBack = const Duration(milliseconds: 1500),
  })  : _api = api,
        _readItem = readItem,
        _clock = clock ?? DateTime.now {
    _fade = LiveQuietFade(
      out: fadeOut,
      back: fadeBack,
      apply: (level) {
        final heard = _levelFor;
        if (heard == null) return;
        unawaited(heard.setLevel(level).catchError((Object _) {}));
      },
    );
  }

  final LiveBufferApi? Function() _api;
  /// Reads the buffer's item; [lean] asks for ProviderIds only
  /// ([kLiveCalmLeanItemFields]), laid over the last full read.
  final Future<Map<String, dynamic>> Function(String itemId, {bool lean})
      _readItem;
  final DateTime Function() _clock;

  /// The card came or went.
  final VoidCallback? onChanged;
  final Duration dwell;
  final Duration tick;

  late final LiveQuietFade _fade;
  final LiveQuietTracker _tracker = LiveQuietTracker();

  /// Never across a gap the remote site published as programme.
  final LiveCalmProgrammeGaps _gaps = LiveCalmProgrammeGaps();

  LiveQuietHeard? _heard;

  /// The picture the fade writes to: the heard one while its sound is down
  /// or coming back.
  LiveQuietHeard? _levelFor;
  LiveBufferSession? _session;
  Timer? _timer;
  bool _disposed = false;

  CommercialMarks _marks = CommercialMarks.empty;

  /// The buffer's snapped starts, read with its marks: a confident start
  /// needs no 5 s pad ([liveCalmBreakStarted]).
  Set<Duration> _snapped = const <Duration>{};

  /// The buffer's item as last read, for its analysed-through stamp.
  Map<String, dynamic>? _throughRaw;
  String? _marksItemId;
  Map<String, dynamic>? _raw;
  Set<Duration> _growing = const <Duration>{};
  DateTime? _readAt;
  Duration? _recordedAtRead;
  bool _polling = false;
  int _ticksSincePoll = 0;
  int _misses = 0;

  /// Ticks since the last full read of the item; between full reads the
  /// at-live reads are lean (see [liveCalmBufferPoll]).
  int _ticksSinceFull = 0;

  /// Reads that failed in a row ([liveCalmMarksPollAfterFailures]).
  int _failures = 0;

  /// The picture whose card is up (its commercials' sound is down), or null.
  String? get quietPicture => _tracker.isQuiet ? _heard?.picture : null;

  /// When its sound went down.
  DateTime? get quietSince => _tracker.since;

  /// The picture this is following, for a test and the log.
  LiveQuietHeard? get heard => _heard;

  /// The buffer held for it, for a test.
  @visibleForTesting
  LiveBufferHandle? get buffer => _session?.current;

  /// The level its sound is held at now (1: as it was).
  double get level => _fade.level;

  /// The picture with the sound beside the big one is now [heard] (null: the
  /// big picture has it, or there is no other picture). With [enabled]
  /// false (CALM! over live TV off) nothing is followed.
  void noteHeard(LiveQuietHeard? heard, {required bool enabled}) {
    if (_disposed) return;
    final next = enabled ? heard : null;
    if (next != null && next.sameAs(_heard)) return;
    final had = _heard;
    if (had != null) {
      if (_tracker.isQuiet) {
        // It lost the sound (it is silent now) or is gone: nothing to ease
        // back, and its level goes back to whole at once, so it is never
        // heard silent later.
        _tracker.end(LiveQuietEnd.gone);
        mtvProbe('MTV-CALM quiet ${had.picture}: ended, the picture lost '
            'the sound or changed');
      }
      _fade.setNow(1);
      unawaited(had.setLevel(1).catchError((Object _) {}));
      _levelFor = null;
      _session?.dispose();
      _session = null;
      _timer?.cancel();
      _timer = null;
      _forgetMarks();
      _tracker.clear();
      onChanged?.call();
    }
    _heard = next;
    if (next == null) return;
    _levelFor = next;
    mtvProbe('MTV-CALM quiet following ${next.picture} channel=${next.channelId}');
    final session = LiveBufferSession(
      api: () {
        final api = _api();
        return api == null
            ? null
            : LiveBufferAsDevice(api, sessionDeviceId: next.sessionDeviceId);
      },
      onChanged: _onBufferChanged,
      dwell: dwell,
    );
    _session = session;
    session.noteTuned(next.channelId, enabled: true);
    _timer = Timer.periodic(tick, (_) => _onTick());
  }

  /// Back on the picture with the card: its commercials' sound comes back,
  /// and that break is not faded again. True when it was taken.
  bool back() {
    final heard = _heard;
    if (heard == null || !_tracker.isQuiet) return false;
    _tracker.end(LiveQuietEnd.back);
    mtvProbe('MTV-CALM quiet ${heard.picture}: Back, the commercials heard');
    _fade.fadeBack();
    onChanged?.call();
    return true;
  }

  void dispose() {
    if (_disposed) return;
    final had = _heard;
    _disposed = true;
    _timer?.cancel();
    _timer = null;
    _session?.dispose();
    _session = null;
    _fade.dispose();
    if (had != null) unawaited(had.setLevel(1).catchError((Object _) {}));
  }

  void _onBufferChanged() {
    if (_disposed) return;
    final buffer = _session?.current;
    if (buffer == null) {
      _forgetMarks();
      if (_tracker.isQuiet) _endQuiet(LiveQuietEnd.gone, ease: true);
      return;
    }
    // A buffer just granted: its marks are read on the next tick.
    _ticksSincePoll = 1 << 20;
  }

  void _forgetMarks() {
    _marks = CommercialMarks.empty;
    _marksItemId = null;
    _raw = null;
    _growing = const <Duration>{};
    _readAt = null;
    _recordedAtRead = null;
    _misses = 0;
    _failures = 0;
  }

  void _onTick() {
    if (_disposed) return;
    final buffer = _session?.current;
    if (buffer == null) return;
    _ticksSinceFull++;
    // This picture plays at live, always: the at-live cadence
    // ([kLiveCalmMarksPollAtLive] where comskip marks the breaks, 2026-11-26:
    // the remote site publishes a break's start and end within seconds now),
    // slower after failed reads.
    final every = liveCalmMarksPollAfterFailures(
      liveCalmBufferPoll(buffer.mode, behindLive: Duration.zero),
      _failures,
    );
    final ticks = every.inMicroseconds ~/ tick.inMicroseconds;
    if (++_ticksSincePoll >= (ticks < 1 ? 1 : ticks)) {
      unawaited(_poll(buffer));
    }
    _step(buffer);
  }

  Future<void> _poll(LiveBufferHandle buffer) async {
    if (_polling) return;
    _polling = true;
    _ticksSincePoll = 0;
    final full = _marksItemId != buffer.itemId ||
        _raw == null ||
        _ticksSinceFull * tick.inMicroseconds >=
            kLiveCalmMarksPoll.inMicroseconds;
    if (full) _ticksSinceFull = 0;
    try {
      final answer = await _readItem(buffer.itemId, lean: !full);
      if (_disposed || _session?.current?.itemId != buffer.itemId) return;
      final raw = full ? answer : liveCalmMergeLeanItem(_raw, answer);
      _misses = 0;
      _failures = 0;
      final marks = _gaps.apply(buffer.itemId, liveCalmMarksFromItem(raw));
      final now = _clock();
      _growing = _marksItemId == buffer.itemId
          ? liveCalmGrowingBreaks(_marks, marks)
          : const <Duration>{};
      if (_marksItemId != buffer.itemId) {
        // Another file (the house replaced the buffer): a break whose sound
        // is down on the old one is over, and the sound comes back. Before
        // 2026-11-26 the tracker was cleared with the level left at 0: no
        // card, no Back, and the picture silent until the sound moved.
        if (_tracker.isQuiet) _endQuiet(LiveQuietEnd.gone, ease: true);
        _tracker.clear();
      }
      _marks = marks;
      _snapped = liveCalmSnappedStartsFromItem(raw);
      _throughRaw = raw;
      _marksItemId = buffer.itemId;
      _raw = raw;
      _readAt = now;
      _recordedAtRead = InProgressRecording.recordedSoFar(raw, now: now);
      _step(buffer);
    } catch (e) {
      _failures++;
      mtvProbe('MTV-CALM quiet marks could not be read: ${e.runtimeType} '
          '(${full ? 'full' : 'lean'}, $_failures in a row)');
      // Every doubt keeps the sound: two failed reads in a row with the
      // sound down bring it back (the break is not faded again).
      if (_failures >= 2 && _tracker.isQuiet) {
        _endQuiet(LiveQuietEnd.gone, ease: true);
      }
      // Only full reads count toward a buffer that has gone (the faster
      // lean reads must not give it up sooner).
      if (full && ++_misses >= 2) {
        _misses = 0;
        _session?.noteGone('its item could not be read twice');
      }
    } finally {
      _polling = false;
    }
  }

  void _step(LiveBufferHandle buffer) {
    final heard = _heard;
    final raw = _raw;
    if (heard == null || raw == null || _marksItemId != buffer.itemId) return;
    final now = _clock();
    final recorded = InProgressRecording.recordedSoFar(raw, now: now);
    if (recorded == null) return;
    // At live: the picture plays the channel's own stream, the same live
    // stream the buffer records, so its place on the buffer's axis is what
    // has been written.
    final position = recorded;
    if (!_tracker.isQuiet) {
      final b = _tracker.toQuiet(
        marks: _marks,
        growing: _growing,
        snapped: _snapped,
        analysedThrough:
            liveCalmAnalysedThroughFromItem(_throughRaw, DateTime.now()),
        position: position,
        recorded: recorded,
        mode: buffer.mode,
      );
      if (b == null) return;
      final open = liveCalmBreakOpen(b, recorded: recorded, mode: buffer.mode);
      _tracker.begin(b, open: open, now: now);
      _levelFor = heard;
      mtvProbe('MTV-CALM quiet ${heard.picture}: sound away for break '
          '${b.start.inSeconds}-${b.end.inSeconds}s at ${position.inSeconds}s '
          'open=$open mode=${buffer.mode.name} item=${buffer.itemId}');
      _fade.fadeOut();
      onChanged?.call();
      return;
    }
    final end = _tracker.step(
      marks: _marks,
      growing: _growing,
      readAt: _readAt,
      position: position,
      recorded: recorded,
      recordedAtRead: _recordedAtRead ?? recorded,
      mode: buffer.mode,
      now: now,
      analysedThrough:
          liveCalmAnalysedThroughFromItem(_throughRaw, DateTime.now()),
    );
    if (end != null) _endQuiet(end, ease: true);
  }

  void _endQuiet(LiveQuietEnd why, {required bool ease}) {
    final heard = _heard;
    final b = _tracker.end(why);
    mtvProbe('MTV-CALM quiet ${heard?.picture ?? '-'}: sound back (${why.name})'
        '${b == null ? '' : ' break ${b.start.inSeconds}-${b.end.inSeconds}s'}');
    if (ease) {
      _fade.fadeBack();
    } else {
      _fade.setNow(1);
    }
    onChanged?.call();
  }
}
