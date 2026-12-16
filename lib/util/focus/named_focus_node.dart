import 'package:flutter/widgets.dart';

/// Focus nodes whose names survive a profile or release build (D28, the owner
/// 2026-10-24: "Clearer names in the TV's problem reports").
///
/// `FocusNode.debugLabel`'s setter is an assert, so on the Apple TV, which
/// only ever runs profile and release builds, every label the app gave a
/// focus node was dropped and each MTV-FOCUS / MTV-REMOTE / MTV-KEY line
/// named the focused control by its widget type ("focus=Focus"). These
/// subclasses keep the name in a field of their own and answer it from
/// `debugLabel`, so every report line that reads a node's label reads it on
/// the television too.
///
/// A NAME IS FOR REPORTS ONLY. Nothing may decide anything by it (see
/// test/util/focus/no_debug_label_decisions_test.dart): the same rule as
/// before, now because a label can be renamed without a test noticing.
///
/// Every focus node the app makes is one of these (the sweep is held by
/// test/util/focus/named_focus_nodes_test.dart); a bare `FocusNode(` or
/// `FocusScopeNode(` in lib/ fails that test.
class NamedFocusNode extends FocusNode {
  // Not a super parameter: the name is kept here first, whatever
  // FocusNode's own constructor does with its label.
  // ignore: use_super_parameters
  NamedFocusNode({
    String? debugLabel,
    super.onKeyEvent,
    super.skipTraversal,
    super.canRequestFocus,
    super.descendantsAreFocusable,
    super.descendantsAreTraversable,
  }) : _name = debugLabel,
       super(debugLabel: debugLabel);

  String? _name;

  @override
  String? get debugLabel => _name;

  @override
  set debugLabel(String? value) {
    _name = value;
    super.debugLabel = value;
  }
}

/// [NamedFocusNode] for a scope.
class NamedFocusScopeNode extends FocusScopeNode {
  // ignore: use_super_parameters
  NamedFocusScopeNode({
    String? debugLabel,
    super.onKeyEvent,
    super.skipTraversal,
    super.canRequestFocus,
    super.traversalEdgeBehavior,
    super.directionalTraversalEdgeBehavior,
  }) : _name = debugLabel,
       super(debugLabel: debugLabel);

  String? _name;

  @override
  String? get debugLabel => _name;

  @override
  set debugLabel(String? value) {
    _name = value;
    super.debugLabel = value;
  }
}
