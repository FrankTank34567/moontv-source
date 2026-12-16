import 'dart:async';

import 'package:flutter/widgets.dart';

import '../left_sidebar.dart';
import '../top_toolbar.dart';
import '../../../util/focus/named_focus_node.dart';

/// Wraps a screen subtree and grants focus to the first focusable descendant
/// after the first frame so dpad navigation works on a freshly pushed route.
/// Retries briefly if focusable widgets are not yet registered (e.g. while
/// the screen is loading async data).
///
/// If [targetNode] is provided, focus is granted to that specific node once it
/// attaches to the tree. This is useful when async-loaded content provides the
/// preferred initial focus target.
class RequestInitialFocus extends StatefulWidget {
  final Widget child;
  final FocusNode? targetNode;

  const RequestInitialFocus({super.key, required this.child, this.targetNode});

  @override
  State<RequestInitialFocus> createState() => _RequestInitialFocusState();
}

class _RequestInitialFocusState extends State<RequestInitialFocus> {
  static const _maxAttemptsScope = 60;
  static const _maxAttemptsTarget = 60;
  static const _retryDelay = Duration(milliseconds: 50);
  Timer? _retryTimer;
  bool _settled = false;
  bool _frameCheckQueued = false;

  @override
  void initState() {
    super.initState();
    _scheduleFrameFocusCheck(0);
  }

  @override
  void didUpdateWidget(RequestInitialFocus oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.targetNode, widget.targetNode) &&
        widget.targetNode != null) {
      // A target arriving late, usually once async content loads, is the
      // screen's preferred landing spot. By then the generic route focus
      // grab may have parked focus in the sidebar or toolbar, so the target
      // still wins over chrome, just never over focused content.
      final isCurrent = ModalRoute.of(context)?.isCurrent ?? true;
      final chromeHasFocus = LeftSidebar.isFocusedNotifier.value ||
          TopToolbar.isFocusedNotifier.value;
      if (isCurrent && (!FocusScope.of(context).hasFocus || chromeHasFocus)) {
        _retryTimer?.cancel();
        _settled = false;
        _scheduleFrameFocusCheck(0);
      }
    }
  }

  @override
  void dispose() {
    _retryTimer?.cancel();
    super.dispose();
  }

  void _tryFocus(int attempt) {
    if (!mounted || _settled) return;
    // AT FIRE TIME, FOR EVERY BRANCH BELOW, and the chain ends here when the
    // route is covered (`deferred_focus_guard.dart` has the rule; the long
    // note further down has the reasons a covered chain must not tick on).
    // Until 2026-09-25 only the last branch asked, so the two branches that
    // actually request a node kept asking from underneath: measured in the
    // film host's harness, the target branch took the ring back from the
    // film every 50 ms for three seconds after autoPlay pushed it, and on
    // the television a film opened by a deep link (go + autoPlay) answered
    // Left with nothing because a node under it held the ring.
    //
    // REFINED THE SAME DAY. A flat "covered means stop" broke Recordings
    // (`recordings_poster_traversal_test.dart`, "a press that arrives before
    // the screen is laid out"): Recordings is pushed and, in the same frame,
    // an opaque cover with NOTHING focusable in it; when the cover pops the
    // ring must already be on the first tab, before any frame, and the only
    // thing that gives that is the route scope remembering a focused child,
    // which this chain wrote while covered. Taking the ring from a cover that
    // has nothing to lose is harmless and load bearing; taking it from a film
    // is the defect. So the covered test is: does somebody ABOVE hold a ring
    // a viewer can use? A node with a widget, not a bare scope, outside this
    // scope. Then and only then the covered chain ends.
    final scope = FocusScope.of(context);
    if (ModalRoute.of(context)?.isCurrent == false &&
        _usableRingHeldOutside(scope)) {
      return;
    }
    final target = widget.targetNode;

    if (target != null) {
      final attached = target.context != null;
      final canReq = target.canRequestFocus;
      if (target.hasFocus) {
        _settled = true;
        return;
      }
      if (attached && canReq) {
        scope.requestFocus(target);
        if (target.hasFocus) {
          _settled = true;
          return;
        }
      }
      if (attempt + 1 >= _maxAttemptsTarget) {
        return;
      }
      _retryTimer = Timer(_retryDelay, () {
        _retryTimer = null;
        _tryFocus(attempt + 1);
      });
      return;
    }

    if (_scopeHasFocus(scope)) {
      _settled = true;
      return;
    }
    if (_requestFirstDescendantFocus(scope)) {
      // The request applies at the end of the frame; the next pass sees it
      // through _scopeHasFocus and settles, or asks again if it was refused.
      if (attempt + 1 < _maxAttemptsScope) {
        _retryTimer = Timer(_retryDelay, () {
          _retryTimer = null;
          _tryFocus(attempt + 1);
        });
      }
      return;
    }
    // Asking for the SCOPE, not a node, and that has to be gated on the route
    // still being on top - read here, when the pass fires, not when the timer
    // was scheduled. This pass is reached from a post-frame callback and from a
    // 50 ms timer, and a player route can be pushed on top in between.
    //
    // Nothing shuts a covered route's focus any more (RouteFocusIsolator, which
    // did, was reverted and deleted; see the tombstone in app_router.dart), and
    // even when it existed it blocked only the DESCENDANTS of the scope, never
    // the scope node itself. So without this line a covered page would take the
    // ring off the player and park it on a FocusScopeNode. A scope draws no
    // ring and handles no key, which is a dead remote and worse than the
    // wrong-screen bug. It is also what FocusWatchdog.focusIsStranded
    // (focus_watchdog.dart) is there to catch. Measured at didPop: the revealed route already reports
    // isCurrent == true while the popped route animates out, so this does not
    // suppress the return-from-player grab.
    //
    // THIS RETURN ENDS THE CHAIN. Every other branch here arms another 50 ms
    // timer; this one does not, so a route that is covered at this point stops
    // asking for focus altogether rather than skipping a single pass. It can
    // only start again if something rebuilds this widget, because build()
    // re-arms attempt 0 whenever _retryTimer is null and it has not settled;
    // nothing rebuilds a covered page on its own. Treat the chain as dead for
    // as long as the route is covered. That is deliberate, and it is the safe
    // side of the trade for two reasons.
    //
    // It is the shape of the original defect. An unbounded 50 ms requestFocus
    // chain running on a covered screen is precisely what put the remote on the
    // item detail screen underneath the player; keeping this one ticking would
    // reintroduce a covered-screen timer loop whose only protection is a
    // condition read at fire time.
    //
    // And nothing depends on it surviving. When the route is uncovered again by
    // a pop, two other things run: FocusRouteObserver's didPop pass grants
    // initial focus to the revealed route, and FocusWatchdog catches the case
    // where that somehow misses. A revealed route is
    // never left without a holder because this chain stopped.
    if (ModalRoute.of(context)?.isCurrent == false) return;
    scope.requestFocus();
    if (_scopeHasFocus(scope)) {
      _settled = true;
      return;
    }
    if (attempt + 1 >= _maxAttemptsScope) {
      return;
    }
    _retryTimer = Timer(_retryDelay, () {
      _retryTimer = null;
      _tryFocus(attempt + 1);
    });
  }

  void _scheduleFrameFocusCheck(int attempt) {
    if (!mounted || _settled || _frameCheckQueued) return;
    _frameCheckQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _frameCheckQueued = false;
      _tryFocus(attempt);
    });
  }

  bool _requestFirstDescendantFocus(FocusScopeNode scope) {
    final candidates = scope.traversalDescendants
        .where(
          (node) =>
              !identical(node, scope) &&
              node.context != null &&
              node.canRequestFocus &&
              !node.skipTraversal &&
              !InitialFocusBoundary.excludes(node),
        )
        .toList(growable: false);
    if (candidates.isEmpty) return false;
    // traversalDescendants lists nodes in the order they attached, which on
    // a rebuilt list is not the order they appear. Sorting by the scope's
    // traversal policy gives the top-left item, which is where a viewer
    // expects to land; measured on the theme list, the unsorted first node
    // was the fourth card, below the fold, with the list unscrolled.
    final scopeContext = scope.context;
    final policy = scopeContext == null
        ? null
        : FocusTraversalGroup.maybeOf(scopeContext);
    FocusNode node = candidates.first;
    try {
      final first = policy?.findFirstFocus(scope, ignoreCurrentFocus: true);
      if (first != null && candidates.contains(first)) {
        node = first;
      } else if (policy != null) {
        // The policy's first pick sits inside an [InitialFocusBoundary] (the
        // home bar at the top of a browse screen is the shipped case), so
        // the top-left of what is LEFT is taken instead, rather than falling
        // back to attach order. The policy's own sort is protected, so this
        // is the reading order it would give for a single band of controls:
        // by row, then by column.
        node = _topLeft(candidates);
      }
    } catch (_) {
      // `FocusNode.rect` throws on a box that has not been laid out; attach
      // order is a worse landing than the top-left, and a far better one
      // than a dead remote.
      node = candidates.first;
    }
    // One request, for one node. requestFocus applies at the end of the
    // frame, so `node.hasFocus` is false right after the call; the previous
    // loop read that as a refusal, asked every candidate in turn, and the
    // last one built won. On any list that was an item past the fold
    // (measured: the fourth theme card, the ninth navbar row). Whether the
    // request took is checked by the next _tryFocus pass through
    // _scopeHasFocus.
    scope.requestFocus(node);
    final ctx = node.context;
    if (ctx != null && Scrollable.maybeOf(ctx) != null) {
      // Only moves the list when the node is off screen on that side; a
      // node already in view stays where it is.
      for (final policy in const [
        ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      ]) {
        Scrollable.ensureVisible(
          ctx,
          alignmentPolicy: policy,
          duration: const Duration(milliseconds: 150),
        );
      }
    }
    return true;
  }

  /// The top-left of [nodes]: the highest row first, and within a row (tops
  /// within half a height of each other) the leftmost. Throws where
  /// [FocusNode.rect] throws; the caller catches.
  static FocusNode _topLeft(List<FocusNode> nodes) {
    final rects = <FocusNode, Rect>{for (final n in nodes) n: n.rect};
    final sorted = [...nodes]..sort((a, b) {
      final ra = rects[a]!;
      final rb = rects[b]!;
      final band = (ra.height < rb.height ? ra.height : rb.height) / 2;
      if ((ra.top - rb.top).abs() < band) {
        return ra.left.compareTo(rb.left);
      }
      return ra.top.compareTo(rb.top);
    });
    return sorted.first;
  }

  /// True when the primary focus is a node a viewer can use and it is not
  /// under [scope]: not null, not a bare [FocusScopeNode] (a ring parked on a
  /// scope draws nothing and answers nothing, the focus watchdog's own
  /// definition of stranded) and still attached to a widget. This is what a
  /// covered route must never take the ring from. See [_tryFocus].
  bool _usableRingHeldOutside(FocusScopeNode scope) {
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null || primary is FocusScopeNode) return false;
    if (primary.context == null) return false;
    FocusNode? node = primary;
    while (node != null) {
      if (identical(node, scope)) return false;
      node = node.parent;
    }
    return true;
  }

  bool _scopeHasFocus(FocusScopeNode scope) {
    if (scope.focusedChild != null) return true;
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null) return false;
    FocusNode? node = primary;
    while (node != null) {
      if (identical(node, scope)) return true;
      node = node.parent;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (!_settled && _retryTimer == null) {
      _scheduleFrameFocusCheck(0);
    }
    return widget.child;
  }
}

/// A subtree a screen's initial focus never lands in.
///
/// [RequestInitialFocus] with no [RequestInitialFocus.targetNode] asks the
/// traversal policy for the top-left control on the screen. The home bar
/// (`TopMenuBar`) is the top-left control on every screen that draws it, and a
/// viewer arriving on Recordings or a library should land on the recordings
/// or the library, not on Home: the bar is where Up goes, not where the ring
/// starts. The nodes inside stay fully traversable; they are only left out of
/// the one question this widget answers.
class InitialFocusBoundary extends StatefulWidget {
  const InitialFocusBoundary({super.key, required this.child});

  final Widget child;

  /// Every mounted boundary's own node. A candidate under any of them is not
  /// a candidate.
  static final Set<FocusNode> _boundaries = <FocusNode>{};

  /// True when [node] sits under a mounted [InitialFocusBoundary].
  static bool excludes(FocusNode node) {
    if (_boundaries.isEmpty) return false;
    for (final ancestor in node.ancestors) {
      if (_boundaries.contains(ancestor)) return true;
    }
    return false;
  }

  @override
  State<InitialFocusBoundary> createState() => _InitialFocusBoundaryState();
}

class _InitialFocusBoundaryState extends State<InitialFocusBoundary> {
  // Never a focus target itself and never in the traversal order: it exists
  // to be an ancestor.
  final _node = NamedFocusNode(
    debugLabel: 'InitialFocusBoundary',
    canRequestFocus: false,
    skipTraversal: true,
  );

  @override
  void initState() {
    super.initState();
    InitialFocusBoundary._boundaries.add(_node);
  }

  @override
  void dispose() {
    InitialFocusBoundary._boundaries.remove(_node);
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: _node,
    canRequestFocus: false,
    skipTraversal: true,
    child: widget.child,
  );
}
