import 'package:flutter/foundation.dart';

import 'transport_scan.dart';

/// What one key repeat of a held arrow means to the transport ladder.
@immutable
class ArrowHoldPress {
  const ArrowHoldPress({
    required this.direction,
    this.resumeAfter,
    this.startsHold = false,
  });

  final ScanDirection direction;

  /// The rung the previous hold ended on, when this press is continuing it.
  /// Null starts the ladder at the bottom. Passed straight to
  /// [TransportScanner.press].
  final double? resumeAfter;

  /// True on the first repeat of a hold, false on every later one.
  ///
  /// The caller needs this because a hold arrives as a key-DOWN followed by
  /// repeats, and since 2026-09-14 the key-down has its own job: with a scan
  /// latched, a tap of an arrow steps the ladder. Without this flag a hold
  /// would step twice in the first half second, once for the down and once
  /// for the repeat that follows it. The host suppresses the press when this
  /// is set and a scan in the same direction is already running.
  final bool startsHold;

  @override
  String toString() =>
      'ArrowHoldPress(${direction.name}, after=$resumeAfter, '
      'starts=$startsHold)';
}

/// Press-and-hold Left or Right is rewind and fast forward, and holding again
/// carries on up the ladder.
///
/// Two habits, one behaviour (owner, 2026-09-12, and the refinement agreed
/// the same day). Someone who keeps the arrow down expects the speed to climb
/// while they hold it. Someone who taps the arrow down, lets go and holds it
/// again expects the second hold to be faster than the first, the way a
/// tape deck's shuttle works. Both are honoured: a hold escalates every
/// [stepEvery], and a fresh hold within [ladderMemory] of the last one
/// resumes above the rung that one reached instead of dropping back to 2x.
///
/// Pure Dart with an injectable clock, so the whole of it is unit-testable
/// without a remote. The host owns the scanner; this owns only the decision.
class ArrowScanHold {
  ArrowScanHold({DateTime Function() clock = DateTime.now}) : _clock = clock;

  final DateTime Function() _clock;

  /// How long a continuous hold spends on each rung. Slow enough to notice
  /// the speed change and let go on the one you wanted, fast enough that the
  /// top of a five rung ladder is three and a bit seconds away.
  static const Duration stepEvery = Duration(milliseconds: 800);

  /// How long the ladder remembers the rung a hold ended on. Long enough to
  /// let go, see where the picture got to and take hold again; short enough
  /// that a hold a minute later is plainly a new one and starts at 2x.
  static const Duration ladderMemory = Duration(seconds: 3);

  ScanDirection? _direction;
  DateTime? _steppedAt;

  ScanDirection? _lastDirection;
  double _lastSpeed = 0;
  DateTime? _releasedAt;

  /// The direction being held, or null when nothing is.
  ScanDirection? get direction => _direction;
  bool get isHolding => _direction != null;

  /// One key repeat of [direction]. Returns the press to make, or null when
  /// this repeat falls between steps and nothing should happen.
  ArrowHoldPress? repeat(ScanDirection direction) {
    if (direction == ScanDirection.none) return null;
    final now = _clock();
    if (_direction != direction) {
      // The first repeat of a hold: the scan starts here. A hold that follows
      // straight on from the last one in the same direction picks the ladder
      // up where that one left it.
      final released = _releasedAt;
      final resume = _lastDirection == direction &&
              released != null &&
              now.difference(released) <= ladderMemory &&
              TransportScanner.ladder.contains(_lastSpeed)
          ? _lastSpeed
          : null;
      _direction = direction;
      _steppedAt = now;
      return ArrowHoldPress(
        direction: direction,
        resumeAfter: resume,
        startsHold: true,
      );
    }
    final last = _steppedAt;
    if (last != null && now.difference(last) < stepEvery) return null;
    _steppedAt = now;
    return ArrowHoldPress(direction: direction);
  }

  /// The arrow came up. [speed] is the rung the scan had reached, so the next
  /// hold can carry on from it; a speed that is not a rung (1x, because the
  /// hold never got as far as starting a scan) leaves nothing to carry on
  /// from. Returns true when a hold was running, which is the caller's cue to
  /// stop the scan.
  bool release({required double speed}) {
    if (_direction == null) return false;
    _lastDirection = _direction;
    _lastSpeed = speed;
    _releasedAt = _clock();
    _direction = null;
    _steppedAt = null;
    return true;
  }

  /// Forget everything, including the remembered rung: for a seek, a new
  /// item, or anything else that means the next hold is a fresh one.
  void reset() {
    _direction = null;
    _steppedAt = null;
    _lastDirection = null;
    _lastSpeed = 0;
    _releasedAt = null;
  }
}
