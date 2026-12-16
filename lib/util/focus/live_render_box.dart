import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Where a focused thing is on screen, asked only of a box that is still in
/// the render tree.
///
/// WHY THIS EXISTS (A12, 2026-11-17 21:37:30 local time, uncaught on Home):
///
///     Null check operator used on a null value
///     #0 RenderObject.getTransformTo (object.dart:3687)
///     #1 RenderBox.localToGlobal (box.dart:3092)
///     #2 _ContentRowsState._shouldRepairInitialFocusAfterMediaBarSync
///        (home_screen.dart:2033)
///     #3 _ContentRowsState._ensureInitialHomeFocus
///     #4 _ContentRowsState.build
///
/// `getTransformTo` begins with `owner!.rootNode!`, and a render object that
/// is not attached has no owner. A `Focus` that is deactivated (its subtree
/// removed or moved in the same build pass, here the rows rebuilt as the app
/// came back to the front) parks its node on the root instead of unfocusing
/// it (`_FocusState.deactivate`), so `FocusManager.primaryFocus` can still
/// name a node whose element is inactive and whose box has been dropped from
/// the tree until the frame ends. Asking that box where it is throws in a
/// release build (the debug build's `assert(attached)` and its
/// "Cannot get renderObject of inactive element" catch it first).
///
/// So every focus-repair or position read from a context that may be stale
/// (the primary focus, a node from a scope's descendants, a key's current
/// context, a deferred callback) goes through here, and treats "not in the
/// tree" as "not there": no position.

/// [context]'s box when it is in the render tree and laid out; null when the
/// context is gone, inactive, not a box, detached or never laid out.
RenderBox? liveRenderBoxOf(BuildContext? context) {
  if (context == null || !context.mounted) return null;
  // Inactive (deactivated this frame, unmounted when it ends): a debug
  // build's findRenderObject throws on it, a release build's hands back a
  // detached box. `debugIsActive` is false in release, hence the guard.
  if (kDebugMode && context is Element && !context.debugIsActive) return null;
  return liveRenderBox(context.findRenderObject());
}

/// [object] as a box when it is attached to a render tree with a root and
/// has been laid out; null otherwise.
RenderBox? liveRenderBox(RenderObject? object) {
  if (object is! RenderBox) return null;
  if (!object.attached || object.owner?.rootNode == null) return null;
  if (!object.hasSize) return null;
  return object;
}

/// [point] in [object]'s coordinates, in global coordinates (or
/// [ancestor]'s); null when either is not in the same live render tree.
Offset? liveLocalToGlobal(
  RenderObject? object, {
  RenderObject? ancestor,
  Offset point = Offset.zero,
}) {
  final box = liveRenderBox(object);
  if (box == null) return null;
  if (ancestor != null &&
      (!ancestor.attached || !identical(ancestor.owner, box.owner))) {
    return null;
  }
  return box.localToGlobal(point, ancestor: ancestor);
}

/// [context]'s top-left corner in global coordinates (or [ancestor]'s);
/// null when its box is not in the live render tree ([liveRenderBoxOf]).
Offset? liveGlobalOriginOf(BuildContext? context, {RenderObject? ancestor}) =>
    liveLocalToGlobal(liveRenderBoxOf(context), ancestor: ancestor);
