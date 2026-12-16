import 'package:flutter/foundation.dart';

/// A long pause on a live channel: when the paused moment is about to fall
/// out of what the television is holding, playback starts again by itself,
/// so nothing is skipped (the owner, 2026-09-24, choosing "TiVo: resume by itself";
/// TODO-LOG "long pause on live TV").
///
/// WHAT HAPPENS WITHOUT THIS. While paused, the engine keeps filling its ring
/// and evicts the oldest (pause is timeshift, SoftwarePlaybackHost). On Play,
/// `AetherEngine.play()` calls `clampLiveResumeIfBehindWindow`
/// (AetherEngine+Live.swift:53), which seeks to the ring's oldest + 5 s when
/// the viewer is behind by more than the TIME window: the viewer silently
/// loses everything between the paused frame and there. And the clamp reads
/// the time window only, while the ring also evicts by BYTES (the antenna
/// ring is 3600 s and min(6 GB, free/2, free - 2 GB), engine 63910a64): on a
/// high-bitrate channel the byte cap binds first and the paused frame can go
/// with no clamp at all. The clamp stays, as the last resort.
///
/// HOW "WHEN" IS KNOWN: MEASURED, NOT ASSUMED. The engine publishes the ring's
/// seekable start on every state tick (0.25 s), while paused as well, and on
/// the software route that start is the ring's own oldest packet, moved by
/// whichever bound evicted it (SoftwarePlaybackHost `dvrRingStartSessionTime`
/// fed to `LiveWindow.noteSeekableStart`; the published range takes the
/// tighter of it and edge - window). So this watches the start move while
/// paused and measures how fast it moves, in programme seconds per second:
/// about 1 when the time window binds (the edge advances in real time), and
/// whatever the byte cap makes it when that binds (bytes arriving at the edge
/// evict bytes at the head, which are more or fewer seconds than the edge
/// gained, depending on the bitrate at each end). Nothing here knows the
/// window, the cap or the bitrate, and nothing needs to.
///
/// Before the ring is full the start does not move and there is nothing to
/// say: a pause can last as long as the ring has room. The first sign of
/// eviction is the start moving, and from then on:
///
///  * resume once the paused frame is [resumeMargin] from the start, whatever
///    the rate (a fixed distance, not a time, so it needs no measurement);
///  * warn once the measured time to that point is [warnAhead] or less, with
///    the time left, once the start has been seen moving for [minMeasure].
///
/// A joined recording never gets here from the live host: its reader is held
/// [ReadAheadBound] ahead of the viewer, so a pause stops it and nothing is
/// evicted (the host does not ask). If the start ever stopped moving for
/// [stallGap], eviction has stopped (the source stalled, or a reader was
/// held) and the measurement starts again when it next moves.
class LivePauseEviction {
  LivePauseEviction({
    this.warnAhead = defaultWarnAhead,
    this.resumeMargin = defaultResumeMargin,
  });

  /// How long before playback starts again by itself the screen says so.
  ///
  /// Three minutes: time for somebody who stepped away (the kitchen, the
  /// door) to see the line on coming back, read it, and reach the remote
  /// before it happens, which is what makes it a warning rather than a
  /// report. Much longer and the line sits on screen through most of a long
  /// pause on a small ring, saying something the viewer cannot act on yet;
  /// and the minutes it counts come from a rate measured over the last
  /// stretch of eviction, which is a better forecast at three minutes than
  /// at ten.
  static const Duration defaultWarnAhead = Duration(minutes: 3);

  /// How close to the ring's start the paused frame may come before playback
  /// starts again.
  ///
  /// Fifteen seconds, three times the engine's own resume clamp margin
  /// (5 s, AetherEngine+Live.swift) so that clamp can never fire on the
  /// resume this makes. It also covers what moves the start in steps rather
  /// than smoothly: one state tick (0.25 s on the software route, 1 s on
  /// the native one), eviction to a keyframe (a GOP at a time), a native
  /// live playlist dropping whole segments, and the byte cap evicting faster
  /// than real time while the head of the ring is lower bitrate than its
  /// edge. After the resume the viewer plays on at 1x, about this far ahead
  /// of the start.
  static const Duration defaultResumeMargin = Duration(seconds: 15);

  /// No movement of the start for this long means eviction has stopped.
  static const Duration stallGap = Duration(seconds: 10);

  /// How long the start has to have been seen moving before its rate is
  /// believed. A first step of one GOP inside one 0.25 s tick reads as
  /// several times real time.
  static const Duration minMeasure = Duration(seconds: 10);

  final Duration warnAhead;
  final Duration resumeMargin;

  DateTime? _lastSampleAt;
  Duration? _lastStart;
  DateTime? _lastMoveAt;
  DateTime? _runAt;
  Duration? _runStart;

  /// Forgets everything: the viewer played, sought, or changed channel.
  void reset() {
    _lastSampleAt = null;
    _lastStart = null;
    _lastMoveAt = null;
    _runAt = null;
    _runStart = null;
  }

  /// The rate last measured, in programme seconds per second, or null
  /// while nothing is being measured. For the log.
  double? rateAt(DateTime now) {
    final runAt = _runAt;
    final runStart = _runStart;
    final last = _lastStart;
    if (runAt == null || runStart == null || last == null) return null;
    final seconds = now.difference(runAt).inMicroseconds / 1e6;
    if (seconds <= 0) return null;
    return (last - runStart).inMicroseconds / 1e6 / seconds;
  }

  /// One state tick while paused. [pausedAt] is the paused frame and
  /// [seekableStart] the ring's start, both on the engine's session axis.
  LivePauseVerdict note({
    required DateTime now,
    required Duration pausedAt,
    required Duration? seekableStart,
  }) {
    if (seekableStart == null) {
      reset();
      return const LivePauseVerdict.keepPaused();
    }
    final last = _lastStart;
    if (last != null && seekableStart < last) {
      // Backwards: a new session axis (a tune, a reopen). Start again.
      reset();
    } else if (last != null && seekableStart > last) {
      final lastMove = _lastMoveAt;
      if (_runAt == null ||
          lastMove == null ||
          now.difference(lastMove) > stallGap) {
        // Eviction (re)starts. Measured from the last sample that still had
        // the old start, which is when it was last known not to have moved.
        _runAt = _lastSampleAt ?? now;
        _runStart = last;
      }
      _lastMoveAt = now;
    }
    _lastStart = seekableStart;
    _lastSampleAt = now;

    final lastMove = _lastMoveAt;
    if (_runAt == null ||
        lastMove == null ||
        now.difference(lastMove) > stallGap) {
      _runAt = null;
      _runStart = null;
      return const LivePauseVerdict.keepPaused();
    }

    final distance = pausedAt - seekableStart - resumeMargin;
    if (distance <= Duration.zero) return const LivePauseVerdict.resume();

    if (now.difference(_runAt!) < minMeasure) {
      return const LivePauseVerdict.keepPaused();
    }
    final rate = rateAt(now);
    if (rate == null || rate <= 0) return const LivePauseVerdict.keepPaused();
    final timeLeft = Duration(
      microseconds: (distance.inMicroseconds / rate).round(),
    );
    if (timeLeft > warnAhead) return const LivePauseVerdict.keepPaused();
    return LivePauseVerdict.warn(timeLeft: timeLeft, rate: rate);
  }

  /// The number of minutes the line on screen says: 0 for less than a
  /// minute, otherwise the nearest whole minute, never 0.
  static int minutesToShow(Duration timeLeft) {
    if (timeLeft < const Duration(minutes: 1)) return 0;
    final minutes = (timeLeft.inSeconds / 60).round();
    return minutes < 1 ? 1 : minutes;
  }
}

enum LivePauseAdvice {
  /// Nothing to do: the paused moment is not about to go.
  keepPaused,

  /// Say how long until playback starts again by itself.
  warn,

  /// Start playing now, or the paused moment goes.
  resume,
}

@immutable
class LivePauseVerdict {
  const LivePauseVerdict.keepPaused()
      : advice = LivePauseAdvice.keepPaused,
        timeLeft = null,
        rate = null;

  const LivePauseVerdict.resume()
      : advice = LivePauseAdvice.resume,
        timeLeft = null,
        rate = null;

  const LivePauseVerdict.warn({required Duration this.timeLeft, required double this.rate})
      : advice = LivePauseAdvice.warn;

  final LivePauseAdvice advice;

  /// Until playback starts again by itself; set only with [LivePauseAdvice.warn].
  final Duration? timeLeft;

  /// The measured rate the start moves at, programme seconds per second;
  /// set only with [LivePauseAdvice.warn].
  final double? rate;

  @override
  String toString() => 'LivePauseVerdict(${advice.name}'
      '${timeLeft == null ? '' : ' left=${timeLeft!.inSeconds}s'}'
      '${rate == null ? '' : ' rate=${rate!.toStringAsFixed(2)}'})';
}
