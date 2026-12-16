import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../util/focus/dead_ring.dart';
import '../../util/mtv_probe.dart';
import '../../util/platform_detection.dart';
import '../../util/focus/describe_focus.dart';

/// Grants initial focus to the first focusable descendant of a freshly
/// pushed (or popped-back-to) route. Works around Flutter Navigator's
/// default of not auto-focusing any child of a new route's FocusScope.
///
/// Phones and tablets sit this out. There is nothing to steer with a d-pad
/// there, and landing on the first widget pops the keyboard open on any screen
/// that opens with a text field.
class FocusRouteObserver extends NavigatorObserver {
  static const _maxAttempts = 8;
  static const _retryDelay = Duration(milliseconds: 50);

  Timer? _retryTimer;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _scheduleFocus(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute != null) _scheduleFocus(previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (newRoute != null) _scheduleFocus(newRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // A route taken off from under the top one (go_router collapsing a stack:
    // the launch's channel under Home's panel, 2026-10-23) can leave the one
    // below current; it gets the same check as a pop.
    if (previousRoute != null) _scheduleFocus(previousRoute);
  }

  void _scheduleFocus(Route<dynamic> route) {
    if (PlatformDetection.isMobile) return;
    _retryTimer?.cancel();
    WidgetsBinding.instance.addPostFrameCallback((_) => _tryFocus(route, 0));
  }

  void _tryFocus(Route<dynamic> route, int attempt) {
    final modal = route is ModalRoute ? route : null;
    final ctx = modal?.subtreeContext;
    if (ctx == null || !ctx.mounted) return;

    // Read isCurrent WHEN THE PASS FIRES, not when it was scheduled. This pass
    // is reached from a post-frame callback and from a 50 ms timer, and a
    // player route can be pushed on top in between: _maybeTriggerAutoPlay
    // pushes /player/video roughly 200-290 ms after the detail route arrives
    // (measured 2026-09-15 across eight runs: 0.200 to 0.284 s).
    //
    // This one matters more than the node-level grabs, and it outlived the
    // thing it was written against.
    //
    // RouteFocusIsolator, a reverted design, closed a covered route by
    // clearing descendantsAreFocusable. That blocks descendants but NOT the
    // route's own FocusScopeNode, and `scope.requestFocus()` below asks for
    // the scope itself, so it still took the ring off the player and parked
    // it on a scope that draws no ring and handles no key: a dead remote.
    // THE ISOLATOR IS GONE (see the tombstone at app_router.dart:236-257),
    // but this guard is not about the isolator. It is about a covered route
    // asking for its own scope at all, which any design can do, so it stays.
    //
    // Citation corrected 2026-09-20: route_focus_isolation_test.dart was
    // deleted with the isolator. The case that pins this, "a covered route
    // asking for its own scope", was rescued into
    // test/focus/focus_route_observer_pins_test.dart.
    if (!modal!.isCurrent) return;

    final scope = FocusScope.of(ctx);
    final primary = FocusManager.instance.primaryFocus;
    final ringHere = _isInside(primary, scope);
    // A screen that is current again with the ring on a dead node (a wrapper,
    // a skipped node: lib/util/focus/dead_ring.dart) places its first focus.
    // The 2026-10-23 dead remote: the plain Home came back from under the
    // launch's channel and panel with the ring on a wrapper its scope
    // remembered, and no arrow moved it.
    if (ringHere && primary is! FocusScopeNode && isDeadRing(primary)) {
      final first = firstLiveFocusIn(scope);
      if (first != null) {
        mtvProbe('MTV-FOCUS route current with a dead ring '
            '(${describeFocusNode(primary)}): '
            'first focus ${describeFocusNode(first)}');
        first.requestFocus();
        return;
      }
    }
    if (_scopeHasFocusedDescendant(scope)) {
      // The ring may still be on the route that is leaving (its exit runs
      // before the scope gives its remembered node back): look again.
      if (!ringHere) _retry(route, attempt);
      return;
    }
    scope.requestFocus();
    scope.nextFocus();

    if (_scopeHasFocusedDescendant(scope)) return;
    _retry(route, attempt);
  }

  void _retry(Route<dynamic> route, int attempt) {
    if (attempt + 1 >= _maxAttempts) return;
    _retryTimer?.cancel();
    _retryTimer = Timer(
      _retryDelay,
      () => _tryFocus(route, attempt + 1),
    );
  }

  static bool _isInside(FocusNode? node, FocusScopeNode scope) {
    var n = node;
    while (n != null) {
      if (identical(n, scope)) return true;
      n = n.parent;
    }
    return false;
  }

  bool _scopeHasFocusedDescendant(FocusScopeNode scope) {
    if (scope.focusedChild != null) return true;
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null || identical(primary, scope)) return false;
    FocusNode? node = primary;
    while (node != null) {
      if (identical(node, scope)) return true;
      node = node.parent;
    }
    return false;
  }
}
