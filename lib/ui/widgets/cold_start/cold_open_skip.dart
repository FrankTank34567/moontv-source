// ignore_for_file: deprecated_member_use
//
// THE DEPRECATION IS WHY THIS FILE EXISTS, so it is confined to it.
//
// `KeyEventManager.keyMessageHandler`, `KeyMessage` and `KeyMessageHandler`
// are all deprecated after v3.18.0-2.0.pre, and the replacement the analyzer
// names -- "add a handler to HardwareKeyboard instead" -- does not do this
// job. MEASURED, not assumed: with a `HardwareKeyboard` handler installed and
// returning true for every event, a `Focus` mounted under the cold open still
// received both the key down and the key up. `KeyEventManager` keeps the
// hardware handlers' answer only as a flag and then calls `keyMessageHandler`
// regardless, and `keyMessageHandler` is where the focus system is hooked in
// (`FocusManager.registerGlobalHandlers`). Standing in front of it is
// currently the only way a press can be stopped before the focus tree sees
// it. When the RawKeyEvent system is finally removed this file has to be
// rewritten; the test that proves the swallow will say so by going red.

import 'dart:async';

import 'package:flutter/services.dart';

import '../../../util/focus/key_message_chain.dart';

/// Ends the cold open on the first remote press, and eats that press.
///
/// TWO HOOKS, DOING DIFFERENT JOBS, deliberately not one.
///
/// The [HardwareKeyboard] handler is the SKIP. It is the hook every embedder
/// takes: whatever else is true of a platform, a key that reaches Flutter
/// reaches there. A dead remote is the worst outcome this app has, so the
/// part that must work is not sharing a mechanism with the part that is a
/// nicety.
///
/// The `keyMessageHandler` is the SWALLOW, and it is a nicety with teeth.
/// During the cold open Home is already built and already has something
/// focused, because the screen is drawn over a mounted app rather than
/// instead of one. A Select that skipped the splash and then carried on into
/// the focus tree would open whatever card Home happened to have focused,
/// which from three metres away is the app starting something at random on
/// the first press of the evening.
class ColdOpenSkipListener {
  ColdOpenSkipListener({
    required bool Function() isColdOpenUp,
    required void Function() onSkip,
  }) : _isColdOpenUp = isColdOpenUp,
       _onSkip = onSkip;

  final bool Function() _isColdOpenUp;
  final void Function() _onSkip;

  /// How long a swallowed press has to report itself released before the
  /// remote is given back regardless. Longer than any real press and
  /// release, short enough that nobody loses a second press.
  static const Duration releaseSafety = Duration(milliseconds: 750);

  bool _attached = false;

  /// True between the press that skipped the cold open and its release.
  bool _swallowing = false;
  Timer? _releaseTimer;

  /// Stands in [KeyMessageChain], which takes it out wherever it stands
  /// (the 2026-10-23 dead remote: a handler that replaced
  /// `keyMessageHandler` itself could not be unhooked once another stood in
  /// front of it, and went on swallowing every press).
  late final KeyMessageFilter _messages = _onKeyMessage;

  void attach() {
    if (_attached) return;
    _attached = true;
    HardwareKeyboard.instance.addHandler(_onKey);
    KeyMessageChain.add(_messages);
  }

  void detach() {
    _releaseTimer?.cancel();
    _releaseTimer = null;
    _swallowing = false;
    if (!_attached) return;
    _attached = false;
    HardwareKeyboard.instance.removeHandler(_onKey);
    KeyMessageChain.remove(_messages);
  }

  /// True while this is still standing in front of the focus system.
  bool get isAttached => _attached;

  /// Steps aside, unless a press is still being swallowed.
  ///
  /// The cold open going away is normally the moment to stop intercepting,
  /// but when a press is what took it away the key up has not arrived yet
  /// and stepping aside here would hand that up straight to Home.
  void detachIfIdle() {
    if (_swallowing) return;
    detach();
  }

  /// ATTACHED MEANS SWALLOWING. There is no "is the cold open still up"
  /// test in either handler, and that is deliberate: [detach] is what stops
  /// the swallowing, and it runs the instant the cold open goes, whichever
  /// way it goes. A second question here would be a second thing to get
  /// wrong, and the two answers would have to agree forever.
  bool _onKey(KeyEvent event) {
    if (_isColdOpenUp() && (event is KeyDownEvent || event is KeyRepeatEvent)) {
      _swallowing = true;
      // Last resort. If the key up never arrives -- the app was backgrounded
      // mid-press, the embedder dropped it -- the remote must still come
      // back.
      _releaseTimer?.cancel();
      _releaseTimer = Timer(releaseSafety, detach);
      _onSkip();
    }
    return true;
  }

  bool _onKeyMessage(KeyMessage message, KeyMessageHandler next) {
    // Never reached detached ([KeyMessageChain.remove]); if it ever were, a
    // press goes on to the focus tree rather than nowhere.
    if (!_attached) return next(message);
    // The press that did the skipping is still in flight. [_onKey] runs
    // before this for every event in the message, so by the time the down
    // reaches here the cold open is ALREADY down and [detachIfIdle] has
    // already declined to step aside. Holding on until the key is back up is
    // what stops the release of the press that dismissed the splash landing
    // on Home by itself.
    if (_swallowing && HardwareKeyboard.instance.logicalKeysPressed.isEmpty) {
      detach();
    }
    return true;
  }
}
