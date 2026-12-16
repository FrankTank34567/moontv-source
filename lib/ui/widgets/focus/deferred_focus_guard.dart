import 'package:flutter/widgets.dart';

/// Whether [context]'s route is still the one the viewer is looking at.
///
/// WHY THIS EXISTS
///
/// Flutter's focus system has no concept of routes. `FocusNode.requestFocus`
/// checks only `canRequestFocus` and the parent chain (focus_manager.dart,
/// `_doRequestFocus`); there is no `isCurrent` test anywhere in it. A covered
/// `ModalRoute` keeps `canRequestFocus == true` on its scope: `routes.dart`
/// sets `skipTraversal = !isCurrent`, which affects traversal only and never a
/// direct request. So a focus grab from a screen that has since been covered
/// wins unconditionally.
///
/// On Apple TV that is the whole bug. autoPlay pushes the player over the item
/// detail screen; the detail screen's deferred grabs keep firing underneath,
/// take the ring, and the viewer's remote drives a screen they cannot see. The
/// player's only claim is a one-shot `autofocus: true`, which is spent in the
/// frame it is pushed and never repeated, so it loses every later contest.
///
/// WHERE TO USE IT
///
/// Every DEFERRED focus request must ask this at FIRE time, not at schedule
/// time: post-frame callbacks, timers, retry chains, and anything hanging off
/// an async completion. Those fire with no user input, which is exactly how a
/// covered screen steals the ring.
///
/// An immediate grab inside a key handler does NOT need this. If the route is
/// covered it is not receiving keys, so there is nothing to guard against, and
/// adding the check there only costs a tree walk.
///
/// A widget that is not inside a route at all returns true. That is deliberate:
/// an overlay sheet sits above the navigator, genuinely is on top, and must
/// keep its focus. Treating it as "covered" would move the ring off a control
/// the viewer is actually looking at, which is the same defect wearing a
/// different hat.
///
/// TERMINATING A RETRY CHAIN IS THE CORRECT BEHAVIOUR HERE. A covered screen
/// should not keep a timer alive waiting for its turn. When the route above is
/// popped, `FocusRouteObserver.didPop` puts the ring back; it does not depend
/// on the covered screen's chain still running.
bool routeIsStillOnTop(BuildContext context) {
  final route = ModalRoute.of(context);
  return route == null || route.isCurrent;
}
