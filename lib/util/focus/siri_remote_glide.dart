import 'dart:async' show unawaited;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart' show MethodChannel;
import 'package:flutter/widgets.dart'
    show AppLifecycleState, WidgetsBinding, WidgetsBindingObserver;
import 'package:flutter_tvos/flutter_tvos.dart'
    show TvRemoteController, TvRemoteTouchEvent, TvRemoteTouchPhase;

import '../platform_detection.dart';
import 'gamepad/gamepad_key_synthesizer.dart';

/// Turns Siri Remote touchpad gestures into focus navigation. Focus steps one
/// item at a time as the finger travels and stops when the finger does, so a
/// drag moves the same number of items however fast it was made.
///
/// The arrow presses tvOS makes out of swipes are held back natively by
/// SiriRemotePressGate, which is told from here when the pad is touched so it
/// can tell a swipe apart from a remote that only sends arrows. The engine's
/// own swipe detectors are switched off by config, since one emits a single
/// arrow per gesture and the other latches while the finger rests and runs
/// focus away. Clicks and buttons stay native. Steps go out as real arrow key
/// events through [GamepadKeySynthesizer], so every existing key handler and
/// focus widget behaves exactly as it does for a click.
///
/// While a native view controller covers Flutter the engine stops forwarding
/// touches, so this layer goes quiet on its own.
class SiriRemoteGlide with WidgetsBindingObserver {
  SiriRemoteGlide._();

  static final SiriRemoteGlide instance = SiriRemoteGlide._();

  // -------------------------------------------------------------------
  // Handing one gesture to somebody else
  // -------------------------------------------------------------------

  /// A surface that wants the raw pad for HORIZONTAL drags while it is on
  /// screen: the playback timeline, so a finger can drag the playhead the way
  /// it does in every other Apple TV player.
  ///
  /// THE ARBITRATION IS PER GESTURE, NOT PER SCREEN, and that is the whole
  /// design. This layer drives focus on every screen in the app; a claimant
  /// that silenced it outright would take the ladder with it, so a viewer on
  /// the timeline could no longer swipe down to the buttons. Instead the
  /// decision is made once per gesture, at the moment this layer would have
  /// taken its FIRST focus step, using the dominance test it already makes:
  ///
  ///  * dominantly vertical -> nothing changes, the gesture walks focus;
  ///  * dominantly horizontal, and a claimant wants it -> the claimant gets
  ///    that gesture and every later move in it, and no focus steps go out.
  ///
  /// It follows that the claim threshold is [_firstStepTravel], 0.28 of the
  /// pad's 2.0 width, which is not a number invented for scrubbing: it is the
  /// travel this layer already requires before it will move focus, measured
  /// on the owner's hardware. A drag long enough to have moved the ring is
  /// long enough to be a deliberate scrub, and a resting or drifting thumb
  /// reaches neither.
  ///
  /// The claim lasts one gesture. It is cleared on ended, on cancelled, and
  /// whenever the claimant's node stops holding the focus, so there is no
  /// state here that can strand the app's navigation: focus always ends up
  /// somewhere, and the claim dies with it.
  TouchGestureClaimant? _claimant;

  /// True while the current gesture belongs to [_claimant].
  bool _gestureClaimed = false;

  /// Register (or, with null, clear) the surface that may take horizontal
  /// drags. At most one exists: exactly one timeline is ever on screen.
  void setClaimant(TouchGestureClaimant? claimant) {
    if (identical(_claimant, claimant)) return;
    if (_gestureClaimed) {
      _claimant?.onTouchCancelled();
      _gestureClaimed = false;
    }
    _claimant = claimant;
  }

  /// The claimant, if it is still entitled to the pad. A claimant whose node
  /// has lost the focus is stale -- a route pushed over it, a card took the
  /// ring, the overlay auto-hid -- and is dropped here rather than waiting
  /// for someone to remember to unregister it.
  TouchGestureClaimant? get _liveClaimant {
    final c = _claimant;
    if (c == null) return null;
    if (c.isTouchClaimActive) return c;
    _claimant = null;
    return null;
  }

  /// Finger travel in normalized pad units before the first focus step. The
  /// pad is 2.0 units across, so a full slow drag moves about five items.
  static const double _firstStepTravel = 0.28;

  /// Travel between steps after the first.
  static const double _stepTravel = 0.36;

  static const MethodChannel _gate = MethodChannel('moonfin/siri_remote_gate');

  final GamepadKeySynthesizer _synthesizer = GamepadKeySynthesizer();

  bool _attached = false;
  bool _touching = false;
  double _lastX = 0;
  double _lastY = 0;
  double _accX = 0;
  double _accY = 0;
  bool _steppedThisGesture = false;

  void attach() {
    if (_attached) return;
    _attached = true;
    TvRemoteController.instance.addRawListener(_onTouch);
    WidgetsBinding.instance.addObserver(this);
  }

  /// Losing the foreground can swallow the touch ended event, and a finger
  /// cannot be on the pad while another app has the screen.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      if (_gestureClaimed) {
        _gestureClaimed = false;
        _liveClaimant?.onTouchCancelled();
      }
      _setTouching(false);
    }
  }

  @visibleForTesting
  void debugReset() {
    _synthesizer.releaseAll();
    _touching = false;
    _gestureClaimed = false;
    _claimant = null;
  }

  @visibleForTesting
  bool get debugGestureClaimed => _gestureClaimed;

  @visibleForTesting
  void debugHandleTouch(TvRemoteTouchEvent event) => _onTouch(event);

  void _onTouch(TvRemoteTouchEvent event) {
    switch (event.phase) {
      case TvRemoteTouchPhase.started:
        _beginGesture(event.x, event.y);
      case TvRemoteTouchPhase.move:
        if (!_touching) {
          _beginGesture(event.x, event.y);
          return;
        }
        if (_gestureClaimed) {
          // Already somebody else's gesture. Keep the accumulators current so
          // the next gesture starts clean, but step nothing.
          final dx = event.x - _lastX;
          _lastX = event.x;
          _lastY = event.y;
          _liveClaimant?.onTouchMove(dx);
          return;
        }
        _onMove(event.x, event.y);
      case TvRemoteTouchPhase.ended:
      case TvRemoteTouchPhase.cancelled:
        if (_gestureClaimed) {
          _gestureClaimed = false;
          final claimant = _liveClaimant;
          if (event.phase == TvRemoteTouchPhase.ended) {
            claimant?.onTouchEnded();
          } else {
            claimant?.onTouchCancelled();
          }
        }
        _setTouching(false);
      case TvRemoteTouchPhase.loc:
      case TvRemoteTouchPhase.clickStart:
      case TvRemoteTouchPhase.clickEnd:
        break;
    }
  }

  void _beginGesture(double x, double y) {
    _setTouching(true);
    _lastX = x;
    _lastY = y;
    _accX = 0;
    _accY = 0;
    _steppedThisGesture = false;
  }

  /// Tells the native press gate whether a finger is on the pad. A repeated
  /// value still goes out, since the gate clears itself when the app loses the
  /// foreground or a controller drops and the next gesture has to re-arm it.
  /// The gate is absent if the engine ever stops putting recognizers on its
  /// presses, and a report nobody listens for is no reason to break the
  /// gesture.
  void _setTouching(bool touching) {
    _touching = touching;
    if (!PlatformDetection.isAppleTV) return;
    unawaited(
      _gate
          .invokeMethod<void>('setPadTouched', touching)
          .catchError((Object _) {}),
    );
  }

  void _onMove(double x, double y) {
    final dx = x - _lastX;
    final dy = y - _lastY;
    _lastX = x;
    _lastY = y;

    // A reversal replaces the accumulator instead of unwinding it, so
    // changing direction mid drag responds immediately.
    _accX = dx.sign != 0 && dx.sign != _accX.sign ? dx : _accX + dx;
    _accY = dy.sign != 0 && dy.sign != _accY.sign ? dy : _accY + dy;

    final threshold = _steppedThisGesture ? _stepTravel : _firstStepTravel;
    final horizontal = _accX.abs() >= _accY.abs();
    final travel = horizontal ? _accX : _accY;
    if (travel.abs() < threshold) return;

    if (horizontal && !_steppedThisGesture) {
      // The one decision point. Asked only on the FIRST step of a gesture, so
      // a drag that began by walking the ring never turns into a scrub
      // halfway through.
      final claimant = _liveClaimant;
      if (claimant != null && claimant.onTouchClaim(travel)) {
        _gestureClaimed = true;
        _steppedThisGesture = true;
        _accX = 0;
        _accY = 0;
        return;
      }
    }

    final direction = horizontal
        ? (travel > 0 ? GamepadNavKey.right : GamepadNavKey.left)
        // The pad reports up as negative y, so travelling positive is a
        // finger moving down the surface.
        : (travel > 0 ? GamepadNavKey.down : GamepadNavKey.up);
    _step(direction);
    _steppedThisGesture = true;
    if (horizontal) {
      _accX -= travel.sign * threshold;
      _accY = 0;
    } else {
      _accY -= travel.sign * threshold;
      _accX = 0;
    }
  }

  void _step(GamepadNavKey direction) {
    _synthesizer.press(direction);
    _synthesizer.release(direction);
  }
}

/// What a surface must answer to be handed a horizontal pad gesture by
/// [SiriRemoteGlide]. Implemented by the playback timeline's scrubber.
abstract class TouchGestureClaimant {
  /// Whether this claimant is still the thing on screen holding the ring. The
  /// glide asks before every delivery and drops a claimant that says no, so a
  /// stale registration can never swallow the app's focus navigation.
  bool get isTouchClaimActive;

  /// A horizontal drag has travelled far enough to be deliberate. Return true
  /// to take this gesture. [travel] is the signed travel so far in normalized
  /// pad units (the pad is 2.0 across), so nothing is lost by claiming late.
  bool onTouchClaim(double travel);

  /// Further travel in the claimed gesture, normalized pad units per event.
  void onTouchMove(double dx);

  /// The finger lifted normally.
  void onTouchEnded();

  /// The system took the gesture away, the app went to the background, or the
  /// claim was replaced. Nothing is committed.
  void onTouchCancelled();
}
