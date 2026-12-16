import 'package:flutter/widgets.dart';

/// [node]'s context, or null when it has none or its element is gone.
///
/// A [FocusNode] keeps its `context` after its widget leaves the tree
/// (FocusNode.attach sets it and nothing clears it), so "has a context" is
/// not "is on screen". Any lookup on a defunct element (`widget`,
/// `findAncestorWidgetOfExactType`, `Actions.maybeFind`, a scroll reveal)
/// throws "Null check operator used on a null value" from Element.widget.
///
/// Seen on the Apple TV, 2026-10-22 18:58:41 local time (crash report
/// 20261023005846): the owner pressed Select on "Skip the credits", the film closed
/// and its route popped on the key-down, and on the key-up the primary focus
/// still named a control of the closed film. The app-wide remote guard asked
/// it whether a text field was being edited and threw inside Flutter's key
/// dispatch (app.dart `_isEditingText`). The Select latch's log line threw
/// the same way on 10-17, 10-18 and 10-19 (describe_focus.dart, delete-focus
/// 2026-10-17); describeFocusNode, the focus watchdog's stranded check and
/// Home's lost-ring checks read through this too since the 10-24 integration.
BuildContext? liveFocusContextOf(FocusNode? node) {
  final context = node?.context;
  if (context == null || !context.mounted) return null;
  return context;
}

/// The primary focus's context, or null when nothing holds focus or the
/// holder's element is gone. Every "what has focus" lookup goes through this
/// rather than `FocusManager.instance.primaryFocus?.context`.
BuildContext? livePrimaryFocusContext([FocusManager? manager]) =>
    liveFocusContextOf((manager ?? FocusManager.instance).primaryFocus);

/// Whether [node] sits inside an [EditableText] that is still on screen.
/// A defunct node is not editing anything.
bool focusIsInEditableText(FocusNode? node) =>
    liveFocusContextOf(node)?.findAncestorWidgetOfExactType<EditableText>() !=
    null;
