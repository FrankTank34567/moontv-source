import 'package:flutter/widgets.dart';

import '../app_on_screen.dart';
import 'playback_failure_controller.dart';

/// Tells a [PlaybackFailureController] when the app itself stops being the
/// thing on the television.
///
/// WHY A HOST NEEDS THIS. Pressing the television button (or anything else
/// that puts this app behind another) runs app.dart's
/// `_maybePausePlaybackForBackground`, which pauses playback through the
/// audio arbiter and tells no host at all. To a player host that looks
/// exactly like a stream that stopped by itself: not playing, not buffering,
/// no pause the viewer asked for, position still. Five seconds later the
/// card said "Signal lost" over a perfectly good programme and the loop
/// re-tuned it, which on a live channel means taking the tuner down and
/// putting it back up while nobody is watching.
///
/// The lifecycle is the honest signal, and it is the only one the app has:
/// every deliberate pause the app makes on the way out arrives here first.
/// Anything other than [AppLifecycleState.resumed] counts as away, so the
/// hold is on before the arbiter's pause lands.
class PlaybackBackgroundWatcher with WidgetsBindingObserver {
  PlaybackBackgroundWatcher(this._controller, {this.onReturn});

  final PlaybackFailureController _controller;

  /// Called when the app is back in front (resumed) after being away. A live
  /// host refuses to tune while the app is away (`appOnScreen`, the A12's
  /// weather radio 2026-12-01) and redeems that tune here, when the
  /// viewer is looking again.
  final VoidCallback? onReturn;
  bool _attached = false;
  bool _wasAway = false;

  /// Starts watching. Nothing is read from the binding's current state on
  /// the way in: a host built while the app is already away has seen no
  /// picture yet, and until it has, no sensor can fire anyway.
  void attach() {
    if (_attached) return;
    _attached = true;
    WidgetsBinding.instance.addObserver(this);
  }

  void detach() {
    if (!_attached) return;
    _attached = false;
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _controller.noteAppBackgrounded(state != AppLifecycleState.resumed);
    if (isAwayState(state)) {
      _wasAway = true;
    } else if (state == AppLifecycleState.resumed && _wasAway) {
      _wasAway = false;
      onReturn?.call();
    }
  }
}
