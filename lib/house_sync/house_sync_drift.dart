/// How a synced screen keeps itself on the group's line without hurting the
/// picture (the server scripts the design notes section 6).
///
/// Pure: given how far this screen is from the line, the policy says what to
/// do, and it keeps the little it must remember (when it last corrected, what
/// a skip costs this screen, whether the screen keeps up).
///
/// err = place - line, ms: positive is AHEAD of the group.
///
/// | err | Apple TV engine (no smooth rate) | phone, iPad (smooth rate) |
/// |---|---|---|
/// | within the dead band | nothing | nothing |
/// | ahead up to 3 s | hold: pause for err, then play | rate 0.9..1.0 |
/// | behind up to 3 s | skip forward to the line plus the skip's cost | rate 1.0..1.1 |
/// | beyond 3 s | skip to the line plus the cost | skip |
///
/// The Apple TV engine's rate writes reconfigure its audio (and passthrough
/// cannot play at anything but 1x: `AppleTvBackend.supportsSmoothRateChange`
/// is false), so it is never nudged; a hold leaves the frame standing still
/// and opens nothing. A box under 4 GB (the A12) corrects later and less
/// often (a 150 ms dead band, 12 s apart): its ring and reopen are the slow
/// part, and stillness is safer than seeking.
library;

enum HouseDriftAction { none, hold, skip, rate }

class HouseDriftDecision {
  const HouseDriftDecision._(
    this.action, {
    this.errMs = 0,
    this.holdMs = 0,
    this.targetMs = 0,
    this.rate = 1.0,
    this.rateForMs = 0,
  });

  const HouseDriftDecision.none([int errMs = 0])
      : this._(HouseDriftAction.none, errMs: errMs);

  final HouseDriftAction action;
  final int errMs;

  /// [HouseDriftAction.hold]: pause this long, then play.
  final int holdMs;

  /// [HouseDriftAction.skip]: where to go (the line plus the skip's cost).
  final int targetMs;

  /// [HouseDriftAction.rate]: play at this rate for [rateForMs], then 1.0.
  final double rate;
  final int rateForMs;

  @override
  String toString() => switch (action) {
        HouseDriftAction.none => 'none(err=$errMs)',
        HouseDriftAction.hold => 'hold($holdMs ms, err=$errMs)',
        HouseDriftAction.skip => 'skip(to $targetMs, err=$errMs)',
        HouseDriftAction.rate =>
          'rate(${rate.toStringAsFixed(3)} for $rateForMs ms, err=$errMs)',
      };
}

class HouseDriftPolicy {
  HouseDriftPolicy({required this.smoothRate, required this.slowBox})
      : _seekCostMs = slowBox ? 800 : 400;

  /// The player's sound survives a rate change (phones, iPads).
  final bool smoothRate;

  /// A box under 4 GB (the A12).
  final bool slowBox;

  /// Start correcting beyond this; in step within [inStepMs].
  int get deadBandMs => slowBox ? 150 : 100;
  static const int inStepMs = 80;

  /// Within this a hold or a rate nudge does it; beyond it, a skip.
  static const int smallMs = 3000;

  /// The least time between two corrections.
  int get spacingMs => slowBox ? 12000 : 6000;

  /// After a group command, a reopen or a CALM! return: no correction.
  static const int settleMs = 2000;

  /// How long a rate nudge takes to close the gap, and its bounds.
  static const int rateWindowMs = 4000;
  static const double maxRateDeviation = 0.1;

  /// Can't keep up: this many corrections inside [cantKeepUpWindowMs] that
  /// each faced more than [cantKeepUpErrMs] means the screen cannot keep up;
  /// it rests for [restMs].
  static const int cantKeepUpCount = 4;
  static const int cantKeepUpWindowMs = 60000;
  static const int cantKeepUpErrMs = 500;
  static const int restMs = 120000;

  int _seekCostMs;
  int? _lastCorrectionAt;
  int _settleUntil = 0;
  int? _skipMeasureAfter;
  int? _restUntil;
  final List<int> _bigCorrections = <int>[];

  /// What a skip costs this screen (it lands this much behind where it
  /// aimed, so it aims this much ahead), as measured so far.
  int get seekCostMs => _seekCostMs;

  /// Resting after being unable to keep up.
  bool restingAt(int nowMs) => _restUntil != null && nowMs < _restUntil!;

  /// True once each time the screen is found unable to keep up.
  bool _justGaveUp = false;
  bool takeGaveUp() {
    final v = _justGaveUp;
    _justGaveUp = false;
    return v;
  }

  /// A command, a reopen or a return is landing: wait [ms] before judging.
  void settle(int nowMs, {int ms = settleMs}) {
    final until = nowMs + ms;
    if (until > _settleUntil) _settleUntil = until;
  }

  bool settlingAt(int nowMs) => nowMs < _settleUntil;

  /// [slackMs] is how far the place itself can be off through no move of
  /// the player (`HousePlace.slackMs`: a live edge that moves a delivery at
  /// a time). An error inside it is the measure's, not the screen's, and is
  /// left alone: on the remote site, 2026-11-28, an internet channel whose edge
  /// stood 6 to 22 s between deliveries read as 3 to 14 s off every few
  /// seconds, and the leader was skipped 30 times in two minutes.
  HouseDriftDecision decide({
    required int nowMs,
    required int errMs,
    required int lineMs,
    int slackMs = 0,
  }) {
    if (nowMs < _settleUntil) return HouseDriftDecision.none(errMs);
    if (slackMs > 0 && errMs.abs() <= slackMs) {
      // Not a skip to measure either: the reading after one says nothing.
      _skipMeasureAfter = null;
      return HouseDriftDecision.none(errMs);
    }
    // The first reading after a skip has settled is how the skip landed:
    // landed behind (err < 0) means skips cost more than thought.
    final measure = _skipMeasureAfter;
    if (measure != null && nowMs >= measure) {
      _skipMeasureAfter = null;
      final learned = _seekCostMs - errMs ~/ 2;
      _seekCostMs = learned.clamp(0, 4000);
    }
    final abs = errMs.abs();
    if (abs <= deadBandMs) return HouseDriftDecision.none(errMs);
    if (restingAt(nowMs) && abs <= smallMs) {
      return HouseDriftDecision.none(errMs);
    }
    final last = _lastCorrectionAt;
    if (last != null && nowMs - last < spacingMs && abs <= smallMs) {
      return HouseDriftDecision.none(errMs);
    }

    final HouseDriftDecision d;
    if (abs > smallMs) {
      d = _skip(nowMs, errMs, lineMs);
    } else if (smoothRate) {
      var rate = 1.0 - errMs / rateWindowMs;
      if (rate < 1 - maxRateDeviation) rate = 1 - maxRateDeviation;
      if (rate > 1 + maxRateDeviation) rate = 1 + maxRateDeviation;
      final forMs = (abs / (rate - 1.0).abs()).round();
      d = HouseDriftDecision._(
        HouseDriftAction.rate,
        errMs: errMs,
        rate: rate,
        rateForMs: forMs,
      );
      settle(nowMs, ms: forMs + 500);
    } else if (errMs > 0) {
      d = HouseDriftDecision._(HouseDriftAction.hold, errMs: errMs, holdMs: errMs);
      settle(nowMs, ms: errMs + 1000);
    } else {
      d = _skip(nowMs, errMs, lineMs);
    }
    _noteCorrection(nowMs, abs);
    return d;
  }

  HouseDriftDecision _skip(int nowMs, int errMs, int lineMs) {
    final target = lineMs + _seekCostMs;
    _skipMeasureAfter = nowMs + settleMs;
    settle(nowMs, ms: settleMs);
    return HouseDriftDecision._(
      HouseDriftAction.skip,
      errMs: errMs,
      targetMs: target < 0 ? 0 : target,
    );
  }

  void _noteCorrection(int nowMs, int abs) {
    _lastCorrectionAt = nowMs;
    if (abs <= cantKeepUpErrMs) return;
    _bigCorrections
      ..add(nowMs)
      ..removeWhere((t) => nowMs - t > cantKeepUpWindowMs);
    if (_bigCorrections.length >= cantKeepUpCount) {
      _bigCorrections.clear();
      _restUntil = nowMs + restMs;
      _justGaveUp = true;
    }
  }

  /// A new line (a pause, a seek, a break's end): the spacing starts again.
  void noteNewLine(int nowMs) {
    _lastCorrectionAt = null;
    settle(nowMs);
  }
}
