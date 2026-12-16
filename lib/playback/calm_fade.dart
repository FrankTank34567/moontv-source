import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';

import 'package:flutter/foundation.dart';

import '../util/mtv_probe.dart';

/// THE CALM FADES (the owner 2026-11-22, "Add crossfade on new TV", the part every
/// TV gets): the sound eases out over about a second and the picture dims to
/// black in about half a second before Calm's clip takes the engine; Calm
/// then fades up and its sound eases in. The same on the way back. One
/// engine throughout, so the A12 costs nothing new: a black layer's opacity
/// and the engine's volume, stepped by a timer.
///
/// The true crossfade (the programme and Calm blended, two decoders at once)
/// is a separate step for boxes that can afford it and is not this class.
class CalmFade {
  CalmFade({
    required Future<void> Function(double volume) setVolume,
    required double Function() volume,
    double Function()? restoreLevel,
    this.sound = const Duration(seconds: 1),
    this.picture = const Duration(milliseconds: 500),
    this.tick = const Duration(milliseconds: 16),
  }) : _setVolume = setVolume,
       _volume = volume,
       _restoreLevel = restoreLevel;

  final Future<void> Function(double volume) _setVolume;
  final double Function() _volume;

  /// The level to ease back to, read when the fade back begins: the owner's
  /// own idea of the sound now, which may have moved while the fade was down
  /// (with several pictures up the sound can move to or from this picture
  /// during a break; the owner 2026-11-23). Null: what it was before the fade out.
  final double Function()? _restoreLevel;

  double get _backTo => _restoreLevel?.call() ?? _restoreTo;

  /// How long the sound eases, and how long the picture dims.
  final Duration sound;
  final Duration picture;
  final Duration tick;

  /// 0 is a clear picture, 1 is black. The host draws a black layer at this
  /// opacity over the picture (and under nothing the viewer needs to read).
  final ValueNotifier<double> dark = ValueNotifier<double>(0);

  /// The level the sound eases back up to: what it was before the fade out
  /// (0 when a mute hold had it at 0: the fades never lift a mute).
  double _restoreTo = 100;

  /// True from a fade out until the sound is back ([into] finished, or
  /// [clear]): a second fade out meanwhile keeps the level the first one
  /// found, and only a lowered sound is ever put back.
  bool _lowered = false;
  int _generation = 0;
  bool _disposed = false;

  bool get isDark => dark.value >= 1;

  /// Widget suites that time Calm to the second set this (test/
  /// flutter_test_config.dart): the fades then happen at once.
  static bool instantForTests = false;

  /// Ease the sound down and dim the picture; completes when both are done
  /// (the longer of the two). Safe to call when already dark.
  Future<void> out() async {
    final gen = ++_generation;
    final from = _volume();
    if (!_lowered) _restoreTo = from;
    _lowered = true;
    if (instantForTests) {
      dark.value = 1;
      await _setVolume(0);
      return;
    }
    await Future.wait([
      // Equal-power (the owner 2026-11-25, the A19: "the audio fade was
      // choppy"): a quarter cosine, stepped at 60 Hz.
      _ramp(gen, sound, (t) => _setVolume(from * calmFadeDown(t))),
      _rampDark(gen, picture, dark.value, 1),
    ]);
    if (gen == _generation) {
      mtvProbe(
        'MTV-CALM fade out done (sound ${sound.inMilliseconds} ms, '
        'picture ${picture.inMilliseconds} ms)',
      );
    }
  }

  /// Lift the dark and ease the sound back to where it was.
  Future<void> into() async {
    final gen = ++_generation;
    final to = _backTo;
    if (instantForTests) {
      if (!_disposed) dark.value = 0;
      _lowered = false;
      await _setVolume(to);
      return;
    }
    await Future.wait([
      _ramp(gen, sound, (t) => _setVolume(to * calmFadeUp(t))),
      _rampDark(gen, picture, dark.value, 0),
    ]);
    if (gen == _generation) _lowered = false;
  }

  /// [into] at the first frame the new source shows ([positions]' first
  /// event), or after [max] whatever happens, so nothing stays black for
  /// long. Returns the subscription's cancel.
  void intoAtFirstFrame(
    Stream<Object?> positions, {
    Duration max = const Duration(seconds: 2),
  }) {
    _cancelWait();
    if (instantForTests) {
      unawaited(into());
      return;
    }
    var done = false;
    void go(String why) {
      if (done) return;
      done = true;
      _cancelWait();
      mtvProbe('MTV-CALM fade in ($why)');
      unawaited(into());
    }

    _waitSub = positions.listen((_) => go('first frame'));
    _waitCap = Timer(max, () => go('ceiling'));
  }

  StreamSubscription<Object?>? _waitSub;
  Timer? _waitCap;

  void _cancelWait() {
    unawaited(_waitSub?.cancel());
    _waitSub = null;
    _waitCap?.cancel();
    _waitCap = null;
  }

  /// Back to a clear picture and the sound it had, at once (a tune that
  /// takes the engine away, the host going).
  Future<void> clear() async {
    ++_generation;
    _cancelWait();
    dark.value = 0;
    final lowered = _lowered;
    _lowered = false;
    final to = _backTo;
    if (lowered && _volume() != to) await _setVolume(to);
  }

  void dispose() {
    _disposed = true;
    ++_generation;
    _cancelWait();
    // The engine is one for every programme: a sound left eased down here
    // would be the next programme's (the 2026-11-10 silent recording).
    if (_lowered) {
      _lowered = false;
      unawaited(_setVolume(_backTo).catchError((Object _) {}));
    }
    dark.dispose();
  }

  Future<void> _rampDark(int gen, Duration over, double from, double to) =>
      _ramp(gen, over, (t) async {
        if (!_disposed) dark.value = from + (to - from) * t;
      });

  /// Calls [step] with t from 0 to 1 over [over], every [tick] (60 Hz) by
  /// the clock, not by a count: a slow tick catches up rather than
  /// stretching the fade. A step's platform call is not waited for before
  /// the next tick (a round trip each was what made the steps 60 to 80 ms
  /// apart); the last step, t = 1, is. Stops when a newer fade starts.
  Future<void> _ramp(
    int gen,
    Duration over,
    FutureOr<void> Function(double t) step,
  ) =>
      calmRamp(
        over: over,
        tick: tick,
        live: () => gen == _generation && !_disposed,
        step: step,
      );
}


/// The equal-power fade down: 1 at t = 0, 0 at t = 1 (a quarter cosine).
double calmFadeDown(double t) =>
    t <= 0 ? 1.0 : (t >= 1 ? 0.0 : math.cos(t * math.pi / 2));

/// The equal-power fade up: 0 at t = 0, 1 at t = 1 (a quarter sine). With
/// [calmFadeDown] the summed power of two uncorrelated sources stays level
/// through a crossfade.
double calmFadeUp(double t) =>
    t <= 0 ? 0.0 : (t >= 1 ? 1.0 : math.sin(t * math.pi / 2));

/// Steps t from 0 to 1 over [over], every [tick], by elapsed clock time;
/// each step's work is started, not waited for, except the last. Returns
/// when t = 1 has been applied or [live] says the fade was superseded.
Future<void> calmRamp({
  required Duration over,
  required Duration tick,
  required bool Function() live,
  required FutureOr<void> Function(double t) step,
}) async {
  final start = clock.now();
  final total = over.inMicroseconds;
  while (true) {
    if (!live()) return;
    final done = total <= 0
        ? 1.0
        : (clock.now().difference(start).inMicroseconds / total)
            .clamp(0.0, 1.0)
            .toDouble();
    if (done >= 1) {
      try {
        await step(1);
      } catch (_) {}
      return;
    }
    try {
      final r = step(done);
      if (r is Future) unawaited(r.catchError((Object _) {}));
    } catch (_) {}
    // The last wait is no longer than what is left, so t = 1 lands at
    // [over] exactly.
    final left = over - clock.now().difference(start);
    await Future<void>.delayed(left < tick ? left : tick);
  }
}
