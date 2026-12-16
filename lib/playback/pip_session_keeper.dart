/// Apple's Picture in Picture, Stage 2 of
/// `.spec/TVOS-CAPABILITIES-AND-PIP-2026-09-24.md` section 1.7, as far as this
/// app still needs it after the owner's 2026-09-26 rule that every menu opens over
/// the paused picture (so the player screen is never left inside the app,
/// and the in-app corner window of that plan is not built; spec
/// `.spec/PICTURE-IN-PICTURE-UX-2026-09-26.md` question 8).
///
/// WHAT STAGE 1 ALREADY DID. With the window up the game keeps playing after
/// the viewer leaves the app for the Home Screen or another app: the engine
/// keeps its picture alive (`pictureInPictureActive`), the app does not
/// pause itself (`PlaybackArbiter.pipActive`, lib/app.dart), the stop that
/// normally goes to the server on the way out is held back
/// (`PlaybackBackgroundStop.finalStop`), and the channel's hold is one the
/// lease never gives back on backgrounding (`LiveStreamLease.adopt`).
///
/// WHAT WAS MISSING, and is this class: letting go of the channel when the
/// window closes while the app is in the background (Close from Apple's
/// menu, or the viewer ending it from another app). Nothing sent the stop
/// then. The server kept the session "playing" and the channel held until
/// the app next came to the front, which for a household that went on to
/// something else is hours (the 2026-09-24 measurement that produced
/// `PlaybackBackgroundStop`: a stream held for five hours).
///
/// So: the window closes while the app is not in the front, and the viewer
/// did not choose Full Screen, then this does exactly what a plain trip to
/// the Home Screen would have done at the moment of leaving: the stop goes
/// to the server (which lets the channel go) and the picture is paused. A
/// Full Screen (restore) or a close from inside the app changes nothing.
///
/// Only on the routes tvOS allows: the window exists only where Apple's
/// player draws the picture (internet channels, CALM!, HEVC and H.264
/// recordings and films), so on an antenna channel none of this is reached.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:playback_core/playback_core.dart';

import '../platform/pip_service.dart';
import '../util/mtv_probe.dart';

class PipSessionKeeper with WidgetsBindingObserver {
  PipSessionKeeper({
    required PipService pip,
    required PlaybackArbiter arbiter,
    required Future<bool> Function() finalStop,
    DateTime Function()? now,
    this.restoreWindow = const Duration(seconds: 5),
  })  : _pip = pip,
        _arbiter = arbiter,
        _finalStop = finalStop,
        _now = now ?? DateTime.now;

  final PipService _pip;
  final PlaybackArbiter _arbiter;
  final Future<bool> Function() _finalStop;
  final DateTime Function() _now;

  /// A Full Screen from Apple's menu arrives as a restore action just before
  /// the window closes. A close within this long of one is the viewer coming
  /// back, never a close to act on.
  final Duration restoreWindow;

  StreamSubscription<bool>? _changedSub;
  StreamSubscription<String>? _actionSub;
  AppLifecycleState _lifecycle = AppLifecycleState.resumed;
  DateTime? _lastRestoreAt;
  bool _attached = false;

  /// Test and diagnosis: how many closes in the background were acted on.
  int releasedAfterClose = 0;

  void attach({bool observeLifecycle = true}) {
    if (_attached) return;
    _attached = true;
    _changedSub = _pip.onPiPChanged.listen(_onChanged);
    _actionSub = _pip.onPiPAction.listen(_onAction);
    if (observeLifecycle) {
      try {
        WidgetsBinding.instance.addObserver(this);
        _lifecycle =
            WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed;
      } catch (_) {}
    }
  }

  void detach() {
    if (!_attached) return;
    _attached = false;
    _changedSub?.cancel();
    _actionSub?.cancel();
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {}
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycle = state;
  }

  /// For tests without a binding.
  @visibleForTesting
  void debugSetLifecycle(AppLifecycleState state) => _lifecycle = state;

  bool get _inBackground =>
      _lifecycle == AppLifecycleState.paused ||
      _lifecycle == AppLifecycleState.hidden ||
      _lifecycle == AppLifecycleState.detached;

  void _onAction(String action) {
    if (action == AppleTvPipWire.restore) {
      _lastRestoreAt = _now();
      mtvProbe('MTV-PIP keeper restore (Full Screen) pic=big');
    }
  }

  Future<void> _onChanged(bool active) async {
    if (active) {
      mtvProbe('MTV-PIP keeper window up lifecycle=${_lifecycle.name} pic=big');
      return;
    }
    final restore = _lastRestoreAt;
    final restoring =
        restore != null && _now().difference(restore) < restoreWindow;
    mtvProbe('MTV-PIP keeper window closed lifecycle=${_lifecycle.name} '
        'restoring=$restoring pic=big');
    if (restoring || !_inBackground) return;
    // The flag the stop reads. The module's own listener sets it too; this
    // does not depend on which of the two runs first.
    _arbiter.pipActive = false;
    releasedAfterClose++;
    bool sent = false;
    try {
      sent = await _finalStop();
    } catch (_) {}
    mtvProbe('MTV-PIP keeper closed in the background: stop sent=$sent pic=big');
    unawaited(_arbiter.pauseForBackground());
  }
}
