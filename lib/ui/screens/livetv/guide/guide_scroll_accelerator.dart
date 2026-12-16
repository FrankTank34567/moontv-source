import 'dart:async';

import '../overlay/live_overlay_constants.dart';

enum GuideScrollDirection { up, down, left, right }

extension GuideScrollDirectionAxis on GuideScrollDirection {
  bool get isVertical =>
      this == GuideScrollDirection.up || this == GuideScrollDirection.down;

  /// +1 moves down / later, -1 moves up / earlier.
  int get sign => switch (this) {
        GuideScrollDirection.up => -1,
        GuideScrollDirection.down => 1,
        GuideScrollDirection.left => -1,
        GuideScrollDirection.right => 1,
      };

  GuideScrollDirection get opposite => switch (this) {
        GuideScrollDirection.up => GuideScrollDirection.down,
        GuideScrollDirection.down => GuideScrollDirection.up,
        GuideScrollDirection.left => GuideScrollDirection.right,
        GuideScrollDirection.right => GuideScrollDirection.left,
      };
}

/// One step the accelerator asks the grid to make.
class GuideScrollStep {
  final GuideScrollDirection direction;

  /// Rows (vertical) or 30-minute columns (horizontal) to move.
  final int units;

  /// 0 = single press, 1-3 = held tiers (spec §7.2 table).
  final int tier;

  /// How long the focus/offset tween should take: 120 ms ease-out at tier 0-1,
  /// a straight linear 33-60 ms at tier 2-3 so animation never lags input
  /// (rule 6). Always <= the repeat interval, so steps never queue.
  final Duration tween;

  const GuideScrollStep({
    required this.direction,
    required this.units,
    required this.tier,
    required this.tween,
  });

  /// Ease curves only at tier 0-1 (rule 6).
  bool get useEaseCurve => tier <= 1;

  /// At tier 2-3 focus is pinned to the centre row and the list moves (rule 7).
  bool get pinFocusToCenter => tier >= 2;

  /// At tier 3 the list is moved with a jump, never a tween.
  ///
  /// The tier-3 interval is 33 ms and so is its tween, and a 33 ms animateTo
  /// re-issued every 33 ms only makes progress when two frames land between
  /// steps: an animation's first tick is always at elapsed zero, so with one
  /// frame per step each animation is replaced after a single zero-progress
  /// tick and the list stands still while the readout races ahead, then leaps
  /// to wherever the readout got to on release. Measured on the device probe
  /// 2026-09-18: 1287 px on screen against 12899 px owed at release. Nothing
  /// is lost by jumping: at that speed no frame of the list is readable, and
  /// the channel-number readout is what the viewer steers by (spec §7.2).
  bool get jumpsToTarget => tier >= 3;
}

typedef GuideScrollTimerFactory = Timer Function(Duration, void Function());
typedef GuideScrollClock = DateTime Function();

Timer _realTimer(Duration d, void Function() cb) => Timer(d, cb);
DateTime _realNow() => DateTime.now();

/// Press-and-hold guide scrolling with discrete acceleration tiers (spec §7.2),
/// owned by the app rather than relying on OS key auto-repeat -- it is unknown
/// whether flutter-tvos surfaces repeat for a held clickpad-ring press, and
/// owning the timer is what makes the curve controllable and the runaway bug
/// impossible.
///
/// Feed it `KeyDownEvent` / `KeyUpEvent` for the four arrows via [keyDown] /
/// [keyUp]; every other key goes to [cancel]. `KeyRepeatEvent`s must be
/// ignored by the caller (§11 #3: if the OS does repeat, our timer must not
/// double up with it).
///
/// The seven rules, each enforced here:
///  1. key-up stops everything at once -- no queued moves are flushed. The one
///     amendment: releasing out of the proportional tier hands off to a short
///     bounded settle glide (see [GuideScrollConstants.settleRows]), because
///     a list moving a screenful every third of a second should come to rest
///     rather than cease. Nothing is queued; the glide is generated fresh,
///     always covers the same distance, and any key stops it dead;
///  2. any other key cancels the hold, and the settle glide with it;
///  3. hard cap: 8 s of continuous auto-repeat, then a fresh press is needed;
///  4. tier resets on release -- every press starts at tier 0;
///  5. boundary clamp: when [onStep] reports a boundary the hold ends and the
///     caller pulses the focus cell -- no wrap-around;
///  6. tween never lags input (see [GuideScrollStep.tween]);
///  7. focus centring is the grid's job, signalled via
///     [GuideScrollStep.pinFocusToCenter].
class GuideScrollAccelerator {
  GuideScrollAccelerator({
    required this.onStep,
    this.onHoldEnded,
    this.onTierChanged,
    this.rowCount,
    GuideScrollTimerFactory timerFactory = _realTimer,
    GuideScrollClock clock = _realNow,
  })  : _timerFactory = timerFactory,
        _clock = clock;

  /// How many rows the vertical list has right now. Supplying it turns on the
  /// proportional tier: above the reading tiers the speed becomes a fraction
  /// of the list per second, so a 60-channel lineup and an 851-channel one
  /// both cross in [GuideScrollConstants.proportionalSweepSeconds]. Without
  /// it the accelerator behaves exactly as the spec's tier table says.
  final int Function()? rowCount;

  /// Perform one step. Return false when the move hit the first/last channel
  /// or the guide horizon (rule 5); the hold then ends immediately.
  final bool Function(GuideScrollStep step) onStep;

  /// Called whenever a hold stops, with the tier it reached and why.
  final void Function(int tierReached, GuideScrollStopReason reason)?
      onHoldEnded;

  /// Called when the tier changes during a hold (the grid uses tier 3 to dim
  /// the body and show the 72 px channel-number readout).
  final void Function(int tier)? onTierChanged;

  final GuideScrollTimerFactory _timerFactory;
  final GuideScrollClock _clock;

  GuideScrollDirection? _held;
  DateTime? _pressedAt;
  Timer? _timer;
  int _tier = 0;

  /// Fractional rows owed from the last proportional step, carried forward so
  /// the average rate is the one asked for rather than the one that survives
  /// rounding. Without it a 200-row list would fly at 60 rows/s instead of
  /// 40, because 1.32 rows a step rounds up to 2.
  double _rowCredit = 0;

  /// The settle glide after release (see [GuideScrollConstants.settleRows]).
  Timer? _settleTimer;
  int _settleStep = 0;
  int _settleTier = 0;
  GuideScrollDirection? _settleDirection;
  double _settleCredit = 0;

  bool get isHolding => _held != null;
  GuideScrollDirection? get heldDirection => _held;
  int get currentTier => _tier;

  /// True while the release glide is still running. The readout stays up and
  /// real focus is not landed until it finishes.
  bool get isSettling => _settleTimer != null;

  /// A key went down. A repeat of the direction already held is ignored (rule
  /// 2 only applies to *other* keys; a duplicate down for the same arrow is
  /// most likely the OS repeating). A different direction cancels the hold and
  /// starts a new one from tier 0.
  void keyDown(GuideScrollDirection direction) {
    if (_held == direction) return;
    if (_held != null) _stop(GuideScrollStopReason.cancelled);
    // A fresh press always wins over a glide that is still running.
    _abandonSettle();

    _held = direction;
    _pressedAt = _clock();
    _tier = 0;
    _rowCredit = 0;

    // The single press moves one unit at once (tier 0, 120 ms tween).
    final ok = onStep(_stepFor(direction, 0));
    if (!ok) {
      _stop(GuideScrollStopReason.boundary);
      return;
    }
    _schedule(GuideScrollConstants.holdOnset);
  }

  /// The key came up. Only the held direction's release matters; a stray
  /// key-up for something else is ignored.
  void keyUp(GuideScrollDirection direction) {
    if (_held != direction) return;
    _stop(GuideScrollStopReason.released);
  }

  /// Any other key (Select, Menu, Play/Pause, ...) cancels the hold (rule 2),
  /// and stops a settle glide dead. The glide is a courtesy, never something
  /// the viewer has to wait out.
  void cancel() {
    if (_settleTimer != null) {
      _abandonSettle();
      onHoldEnded?.call(_settleTier, GuideScrollStopReason.cancelled);
      return;
    }
    if (_held == null) return;
    _stop(GuideScrollStopReason.cancelled);
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _abandonSettle();
    _held = null;
  }

  void _schedule(Duration delay) {
    _timer?.cancel();
    _timer = _timerFactory(delay, _tick);
  }

  void _tick() {
    _timer = null;
    final held = _held;
    final pressedAt = _pressedAt;
    if (held == null || pressedAt == null) return;

    final heldFor = _clock().difference(pressedAt);
    if (heldFor >= GuideScrollConstants.hardCap) {
      _stop(GuideScrollStopReason.hardCap);
      return;
    }

    final tier = tierFor(held, heldFor);
    if (tier != _tier) {
      _tier = tier;
      onTierChanged?.call(tier);
    }

    final ok = onStep(_stepFor(held, tier));
    if (!ok) {
      _stop(GuideScrollStopReason.boundary);
      return;
    }
    _schedule(intervalFor(held, tier));
  }

  void _stop(GuideScrollStopReason reason) {
    _timer?.cancel();
    _timer = null;
    final tierReached = _tier;
    final direction = _held;
    _held = null;
    _pressedAt = null;
    _tier = 0;
    _rowCredit = 0;

    // Releasing out of flight glides to a stop instead of ceasing mid-screen.
    // Only a release does: a boundary has nowhere left to glide to, the hard
    // cap is a safety stop, and a cancel is the viewer asking for it to end.
    if (reason == GuideScrollStopReason.released &&
        direction != null &&
        direction.isVertical &&
        tierReached >= GuideScrollConstants.proportionalTier &&
        GuideScrollConstants.settleRows > 0 &&
        GuideScrollConstants.settleSteps > 0 &&
        _proportionalEngaged()) {
      _beginSettle(direction, tierReached);
      return;
    }

    onHoldEnded?.call(tierReached, reason);
  }

  // ------------------------------------------------------------------
  // The settle glide
  // ------------------------------------------------------------------

  void _beginSettle(GuideScrollDirection direction, int tierReached) {
    _settleDirection = direction;
    _settleTier = tierReached;
    _settleStep = 0;
    _settleCredit = 0;
    _settleTimer = _timerFactory(
      GuideScrollConstants.settleStepInterval,
      _settleTick,
    );
  }

  void _abandonSettle() {
    _settleTimer?.cancel();
    _settleTimer = null;
    _settleDirection = null;
    _settleStep = 0;
    _settleCredit = 0;
  }

  void _settleTick() {
    _settleTimer = null;
    final direction = _settleDirection;
    if (direction == null) return;

    final units = _settleUnitsForStep(_settleStep);
    _settleStep++;
    final tier = _settleTier;

    var ok = true;
    if (units > 0) {
      ok = onStep(
        GuideScrollStep(
          direction: direction,
          units: units,
          tier: tier,
          tween: GuideScrollConstants.settleStepInterval,
        ),
      );
    }

    if (!ok || _settleStep >= GuideScrollConstants.settleSteps) {
      _abandonSettle();
      onHoldEnded?.call(
        tier,
        ok ? GuideScrollStopReason.released : GuideScrollStopReason.boundary,
      );
      return;
    }
    _settleTimer = _timerFactory(
      GuideScrollConstants.settleStepInterval,
      _settleTick,
    );
  }

  /// Step sizes fall linearly to one row, summing to
  /// [GuideScrollConstants.settleRows]: with 12 rows over 6 steps that is
  /// 3, 3, 2, 2, 1, 1. The weights are (steps - index), so the last step is
  /// always the smallest and the stop is soft rather than abrupt.
  int _settleUnitsForStep(int index) {
    final steps = GuideScrollConstants.settleSteps;
    final total = steps * (steps + 1) / 2;
    final weight = (steps - index).toDouble();
    _settleCredit += GuideScrollConstants.settleRows * weight / total;
    // The last step flushes whatever rounding has left over, so the glide is
    // exactly [GuideScrollConstants.settleRows] every time rather than one
    // row short of it.
    final units = index == steps - 1
        ? _settleCredit.round()
        : _settleCredit.floor();
    _settleCredit -= units;
    return units;
  }

  // ------------------------------------------------------------------
  // Step sizing
  // ------------------------------------------------------------------

  GuideScrollStep _stepFor(GuideScrollDirection direction, int tier) {
    return GuideScrollStep(
      direction: direction,
      units: direction.isVertical
          ? _verticalUnitsFor(tier)
          : unitsFor(direction, tier),
      tier: tier,
      tween: tweenFor(direction, tier),
    );
  }

  /// Whether the list is long enough for the proportional rate to be faster
  /// than the tier-3 rate the spec already specifies. Short lineups never see
  /// any of this.
  bool _proportionalEngaged() {
    final count = rowCount?.call() ?? 0;
    return count > GuideScrollConstants.proportionalFloorRows;
  }

  /// One row per step at every tier below [GuideScrollConstants.
  /// proportionalTier]; at and above it, whatever fraction of the list this
  /// step is worth.
  int _verticalUnitsFor(int tier) {
    if (tier < GuideScrollConstants.proportionalTier) return 1;
    final count = rowCount?.call() ?? 0;
    if (count <= GuideScrollConstants.proportionalFloorRows) return 1;

    final intervalSeconds =
        intervalFor(GuideScrollDirection.down, tier).inMicroseconds /
            Duration.microsecondsPerSecond;
    final rowsPerSecond = count / GuideScrollConstants.proportionalSweepSeconds;
    _rowCredit += rowsPerSecond * intervalSeconds;
    final units = _rowCredit.floor();
    _rowCredit -= units;
    return units < 1 ? 1 : units;
  }

  /// Rows a list of [rowCount] moves per second once flight speed is reached.
  /// Exposed so a test can assert the bound without driving a whole hold.
  static double flightRowsPerSecond(int rowCount) {
    final floor = GuideScrollConstants.proportionalFloorRows;
    if (rowCount <= floor) {
      return Duration.millisecondsPerSecond /
          GuideScrollConstants.verticalTier3Interval.inMilliseconds;
    }
    return rowCount / GuideScrollConstants.proportionalSweepSeconds;
  }

  /// Seconds one unbroken hold takes to cross a list of [rowCount] rows end to
  /// end, the ramp through tiers 0-2 included. This is the number the owner
  /// asked to be bounded, and it is a straight simulation of the same loop
  /// [_tick] runs, so it cannot drift away from the real behaviour.
  static double secondsToCrossList(int rowCount) {
    if (rowCount <= 1) return 0;
    const down = GuideScrollDirection.down;
    var remaining = rowCount - 1;

    // The key-down step happens immediately, then nothing until the onset.
    remaining -= 1;
    if (remaining <= 0) return 0;

    var elapsed = GuideScrollConstants.holdOnset.inMicroseconds /
        Duration.microsecondsPerSecond;
    var credit = 0.0;
    final proportional = rowCount > GuideScrollConstants.proportionalFloorRows;

    while (remaining > 0) {
      final heldFor = Duration(
        microseconds: (elapsed * Duration.microsecondsPerSecond).round(),
      );
      if (heldFor >= GuideScrollConstants.hardCap) return elapsed;
      final tier = tierFor(down, heldFor);
      final interval = intervalFor(down, tier).inMicroseconds /
          Duration.microsecondsPerSecond;

      var units = 1;
      if (proportional && tier >= GuideScrollConstants.proportionalTier) {
        credit += rowCount /
            GuideScrollConstants.proportionalSweepSeconds *
            interval;
        units = credit.floor();
        credit -= units;
        if (units < 1) units = 1;
      }
      remaining -= units;
      elapsed += interval;
    }
    return elapsed;
  }

  /// Which tier a press held for [heldFor] is in (spec §7.2 tables). Tier 0 is
  /// the single press before [GuideScrollConstants.holdOnset]; a tick never
  /// fires before that, so this only returns 0 when called early.
  static int tierFor(GuideScrollDirection direction, Duration heldFor) {
    if (heldFor < GuideScrollConstants.holdOnset) return 0;
    if (direction.isVertical) {
      if (heldFor >= GuideScrollConstants.verticalTier3At) return 3;
      if (heldFor >= GuideScrollConstants.verticalTier2At) return 2;
      return 1;
    }
    if (heldFor >= GuideScrollConstants.horizontalTier2At) return 2;
    return 1;
  }

  static Duration intervalFor(GuideScrollDirection direction, int tier) {
    if (direction.isVertical) {
      return switch (tier) {
        3 => GuideScrollConstants.verticalTier3Interval,
        2 => GuideScrollConstants.verticalTier2Interval,
        _ => GuideScrollConstants.verticalTier1Interval,
      };
    }
    return tier >= 2
        ? GuideScrollConstants.horizontalTier2Interval
        : GuideScrollConstants.horizontalTier1Interval;
  }

  static int unitsFor(GuideScrollDirection direction, int tier) {
    if (direction.isVertical) return 1;
    return tier >= 2
        ? GuideScrollConstants.horizontalTier2Units
        : GuideScrollConstants.horizontalTier1Units;
  }

  /// `min(120 ms, repeat interval)` at held tiers; 120 ms for the single press.
  static Duration tweenFor(GuideScrollDirection direction, int tier) {
    if (tier == 0) return GuideScrollConstants.baseStepTween;
    final interval = intervalFor(direction, tier);
    return interval < GuideScrollConstants.baseStepTween
        ? interval
        : GuideScrollConstants.baseStepTween;
  }
}

enum GuideScrollStopReason { released, cancelled, boundary, hardCap }
