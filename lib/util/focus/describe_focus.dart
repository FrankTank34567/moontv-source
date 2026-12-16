import 'package:flutter/widgets.dart';

import 'live_focus_context.dart';
import 'named_focus_node.dart' show NamedFocusNode;

/// A focus node by its label, or by the widget that owns it, or by its type:
/// the order the focus watchdog names them in, so every focus line in the
/// diagnostic report (MTV-FOCUS, MTV-REMOTE) reads the same way.
///
/// A node with no label reads as its widget's type, which for a bare `Focus`
/// is the word "Focus" and nothing else. Measured 2026-09-25 on the
/// television: an injected Left landed on `focus=Focus` and the report could
/// not say which. Every focus node this app makes for a control should carry
/// a debugLabel, so that this never has to fall back to the widget type.
///
/// BUT ONLY IN DEBUG BUILDS (found 2026-09-28). `FocusNode.debugLabel`'s
/// setter is an assert, so a profile or release build keeps no label at all,
/// and on the Apple TV this always falls back to the widget type: that is why
/// the film host's labelled root still read "primary=Focus" in the 2026-09-25
/// report. Labels help the widget tests and a debug build only; nothing may
/// DECIDE anything by a label (test/util/focus/no_debug_label_decisions_test.dart).
///
/// NEVER THROWS (2026-10-17). A node keeps its `context` after its widget is
/// gone (FocusNode.attach sets it; detach does not clear it), and reading
/// `widget` on that defunct element is a null-check error. The Select latch
/// described exactly such a node on the Apple TV, 2026-10-17 14:23:35 local time:
/// the owner confirmed a delete, the dialog's button was unmounted by the time its
/// key-up arrived, and the latch's log line threw INSIDE the focus manager's
/// key dispatch ("Uncaught: Null check operator used on a null value",
/// describe_focus.dart:23, select_press_latch.dart:175). A description is a
/// log line; it can never be allowed to cost a key press.
///
/// NAMES ON THE TELEVISION TOO (D28, 2026-10-31). Every node the app makes is
/// a [NamedFocusNode] (named_focus_node.dart), whose label is kept in release
/// builds; a `Focus(debugLabel: ...)` widget's own label is a plain field and
/// is read from the widget; and a node with neither (one Flutter made inside
/// a Material button, a text field) reads as its widget type followed by the
/// first words drawn inside it, `InkWell "Record"`, so a report names the
/// control a viewer saw.
String describeFocusNode(FocusNode? node) {
  if (node == null) return 'none';
  try {
    final label = node.debugLabel;
    if (label != null && label.isNotEmpty) return label;
    if (node.context == null) return node.runtimeType.toString();
    final context = liveFocusContextOf(node);
    if (context == null) return '${node.runtimeType}(unmounted)';
    final widget = context.widget;
    if (widget is Focus) {
      final own = widget.debugLabel;
      if (own != null && own.isNotEmpty) return own;
    }
    final words = visibleWordsUnder(context);
    return words == null
        ? '${widget.runtimeType}'
        : '${widget.runtimeType} "$words"';
  } catch (_) {
    return '${node.runtimeType}(unreadable)';
  }
}

/// The first words drawn under [context]: a Text, a RichText or a Semantics
/// label, at most [maxElements] elements down and
/// [maxLength] characters long. Null when there are none, or when the tree
/// cannot be read (never throws: it is for a log line).
String? visibleWordsUnder(
  BuildContext context, {
  int maxElements = 120,
  int maxLength = 40,
}) {
  if (context is! Element) return null;
  String? found;
  var seen = 0;
  String? wordsOf(Widget w) {
    if (w is Text) return w.data ?? w.textSpan?.toPlainText();
    if (w is RichText) return w.text.toPlainText();
    if (w is Semantics) return w.properties.label;
    return null;
  }

  void visit(Element e) {
    if (found != null || seen >= maxElements) return;
    seen++;
    final words = wordsOf(e.widget)?.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (words != null && words.isNotEmpty) {
      found = words.length > maxLength
          ? '${words.substring(0, maxLength - 1)}…'
          : words;
      return;
    }
    e.visitChildren(visit);
  }

  try {
    context.visitChildren(visit);
  } catch (_) {
    return null;
  }
  return found;
}
