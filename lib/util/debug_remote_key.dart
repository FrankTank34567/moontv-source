// The one door a synthetic remote press goes through, shared by the test
// remote (`debug_remote_server.dart`) and its test. Kept free of app imports
// so the test of it compiles on its own.
//
// ignore_for_file: deprecated_member_use
//
// `KeyEventManager.keyMessageHandler` and `KeyMessage` are deprecated, and
// they are still the door the focus system is hooked in through
// (`FocusManager.registerGlobalHandlers`, flutter 3.44). The same note stands
// in `ui/widgets/cold_start/cold_open_skip.dart`, which stands in front of
// the same field.
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'focus/describe_focus.dart';

export 'focus/describe_focus.dart' show describeFocusNode;

/// What became of one synthetic key event: whether the focus tree took it,
/// whether a HardwareKeyboard handler did, where the focus ring stood when it
/// arrived and where it stood afterwards, and which message handler received
/// it (the focus manager's, or the cold open's swallow standing in front).
typedef SyntheticKeyOutcome = ({
  bool handled,
  bool hardwareHandled,
  String focusBefore,
  String focusAfter,
  String handler,
});

/// Delivers [event] the way a real press arrives, in the same two stages
/// `KeyEventManager` runs for one, and in the same order.
///
/// 1. [HardwareKeyboard.handleKeyEvent]: the pressed-key bookkeeping, then
///    every handler the app registered there. On Apple TV that is the
///    `MTV-CMD src=key` probe line, the screensaver wake, the focus watchdog
///    (which counts the press and puts a stranded ring back), and the cold
///    open's skip.
/// 2. `keyMessageHandler`: the focus tree, from the focused node up through
///    its ancestors to the app's shortcuts.
///
/// WHAT THIS REPLACES, and why. The test remote used to call
/// `KeyEventManager.handleKeyData` for stage 1. In the transit mode every
/// embedder with a raw key channel is in (`keyDataThenRawKeyData`), that call
/// runs no handler at all for a non-synthesized event: it QUEUES the event in
/// `_keyEventsSinceLastMessage` to be dispatched with the next raw key
/// message (hardware_keyboard.dart, `handleKeyData` and
/// `handleRawKeyMessage`). Two things followed. Stage 1 never ran for an
/// injected press, so nothing that lives there saw it: no probe line, no
/// watchdog, no pressed-key state. And the queue was never drained by the
/// remote, so every injected event was replayed, handlers and focus tree
/// both, on the household's next real press. Measured 2026-09-25 on the
/// television: injected Lefts answered `handled=true` with no seek and no
/// `MTV-CMD` line, while a Left on the Siri Remote seeked.
///
/// Never throws: a handler that throws is reported through [FlutterError]
/// and the outcome says the focus tree did not take the key.
SyntheticKeyOutcome deliverSyntheticKey(KeyEvent event) {
  final focusBefore = describeFocusNode(FocusManager.instance.primaryFocus);
  var hardwareHandled = false;
  try {
    hardwareHandled = HardwareKeyboard.instance.handleKeyEvent(event);
  } catch (e, s) {
    FlutterError.reportError(FlutterErrorDetails(
      exception: e,
      stack: s,
      library: 'debug remote',
      context: ErrorDescription('while running the hardware key handlers'),
    ));
  }
  final handler = ServicesBinding.instance.keyEventManager.keyMessageHandler;
  var handled = false;
  if (handler != null) {
    try {
      handled = handler(KeyMessage(<KeyEvent>[event], null));
    } catch (e, s) {
      FlutterError.reportError(FlutterErrorDetails(
        exception: e,
        stack: s,
        library: 'debug remote',
        context: ErrorDescription('while dispatching to the focus tree'),
      ));
    }
  }
  return (
    handled: handled,
    hardwareHandled: hardwareHandled,
    focusBefore: focusBefore,
    focusAfter: describeFocusNode(FocusManager.instance.primaryFocus),
    handler: describeKeyMessageHandler(handler),
  );
}

/// Names the function behind a key message handler, so a line in the report
/// says whether the press met the focus manager (`handleKeyMessage`) or the
/// cold open's swallow (`_onKeyMessage`). The framework's own handler is
/// private, so this reads the closure's description rather than comparing
/// identities.
String describeKeyMessageHandler(KeyMessageHandler? handler) {
  if (handler == null) return 'none';
  final text = handler.toString();
  final named = RegExp(r"Function '([^']+)'").firstMatch(text);
  // A private name carries the library's hash ('_onKeyMessage@1234'), which
  // says nothing a reader wants.
  return named?.group(1)?.replaceAll(RegExp(r'@\d+$'), '') ?? text;
}
