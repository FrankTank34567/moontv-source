import 'package:flutter/widgets.dart';

import 'live_focus_context.dart';

/// Whether the focus ring standing on [node] is a dead ring: one the remote
/// cannot move from, so every arrow is answered (directional traversal
/// consumes it) and nothing on screen changes.
///
/// the owner, 2026-10-23 23:2x local time (Apple TV, build 6abdda05a): "i cant move the
/// cursor at all". The test remote's report showed the ring on an unlabelled
/// wrapper `Focus` deep in the plain Home route, under two skip-traversal
/// wrappers, after the launch's channel and Home's panel had been taken off
/// the stack before Home ever placed a ring of its own. The route's scope gave
/// that node back, it was "a real widget", and nothing stepped in.
///
/// Dead, in order:
///  * nothing, or a scope (no ring is drawn and an arrow is spent choosing a
///    start: the focus watchdog's own rule);
///  * a node whose element is gone ([liveFocusContextOf]);
///  * a node that cannot take focus or that traversal skips: the ring stands
///    where the d-pad never goes, so no arrow has a neighbour to reach;
///  * a wrapper: a node with no key handler of its own over focusable nodes
///    of its own. Its rectangle covers them, so directional traversal from it
///    finds nothing in any direction, and it handles no key itself.
///
/// A row that keeps one node and moves an index (LockedFocusRow) has a key
/// handler; a button has nothing focusable under it. Neither is dead.
bool isDeadRing(FocusNode? node) {
  if (node == null || node is FocusScopeNode) return true;
  if (liveFocusContextOf(node) == null) return true;
  if (!node.canRequestFocus || node.skipTraversal) return true;
  // ignore: deprecated_member_use
  if (node.onKeyEvent != null || node.onKey != null) return false;
  for (final d in node.traversalDescendants) {
    if (d is FocusScopeNode) continue;
    if (d.canRequestFocus && liveFocusContextOf(d) != null) return true;
  }
  return false;
}

/// The node a screen's first focus lands on inside [scope]: the scope's
/// traversal policy's first choice, else the first live node that can take
/// focus, never a scope and never a dead ring.
FocusNode? firstLiveFocusIn(FocusScopeNode scope, {int depth = 0}) {
  if (depth > 8) return null;
  final context = liveFocusContextOf(scope);
  if (context == null) return null;
  final policy =
      FocusTraversalGroup.maybeOf(context) ?? ReadingOrderTraversalPolicy();
  final first = policy.findFirstFocus(scope, ignoreCurrentFocus: true);
  if (first != null && !identical(first, scope)) {
    if (first is FocusScopeNode) {
      final inner = firstLiveFocusIn(first, depth: depth + 1);
      if (inner != null) return inner;
    } else if (!isDeadRing(first)) {
      return first;
    }
  }
  for (final node in scope.traversalDescendants) {
    if (node is FocusScopeNode) continue;
    if (!isDeadRing(node)) return node;
  }
  return null;
}
