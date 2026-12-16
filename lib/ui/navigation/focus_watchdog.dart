import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../util/focus/live_focus_context.dart';
import '../../util/mtv_probe.dart';
import '../../util/focus/describe_focus.dart';

/// Puts focus back when the app has lost it entirely.
///
/// On a television the focus ring is the pointer. If
/// [FocusManager.primaryFocus] ends up null, or parked on a scope with nothing
/// focusable under it, every arrow press is swallowed by the framework's
/// directional traversal shortcut (it reports the key as handled and then has
/// no origin to move from) and the remote is dead. Back still works, because
/// it is answered at the route level, so the viewer's only way out of the
/// screen is to leave it, and on the screen they land on the same thing can
/// happen again. For the households this app is for, a dead remote and a
/// broken television are the same event.
///
/// Any number of paths can drop focus: a dialog that restores focus through a
/// notifier that happens to be null, a node disposed while it held focus, a
/// route that pops while its focused child is being rebuilt. Rather than
/// chase each one, this watchdog notices the state itself and takes focus back
/// to the current route's first focusable node. It prints a line whenever it
/// fires, with the route it recovered on, so the paths that drop focus can
/// still be found and fixed.
///
/// It is deliberately quiet: it only acts when focus is genuinely nowhere, it
/// checks again on the frame after the one that looked wrong so a route
/// transition mid-flight is never interrupted, and it never moves focus that
/// is already on a real widget.
class FocusWatchdog {
  FocusWatchdog({
    required NavigatorState? Function() navigator,
    void Function(String message)? log,
  })  : _navigator = navigator,
        log = log ?? mtvProbe;

  /// The root navigator, read lazily because it does not exist yet when the
  /// watchdog is built.
  final NavigatorState? Function() _navigator;

  final void Function(String message) log;

  static FocusWatchdog? _instance;

  /// The watchdog installed by the app, if any. Null in tests that do not
  /// install one.
  static FocusWatchdog? get instance => _instance;

  bool _attached = false;
  bool _checkScheduled = false;
  int _recoveries = 0;
  int _failures = 0;
  bool _reportedThisEpisode = false;
  bool _keySwallowedWhileStranded = false;

  /// How many times the watchdog has had to put focus back. A rising count is
  /// a bug somewhere else, not a success.
  int get recoveryCount => _recoveries;

  /// How many times the watchdog found focus stranded and could NOT put it
  /// back. Any number above zero means the remote was dead and stayed dead.
  int get failureCount => _failures;

  void attach() {
    if (_attached) return;
    _attached = true;
    _instance = this;
    FocusManager.instance.addListener(_onFocusChanged);
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  void detach() {
    if (!_attached) return;
    _attached = false;
    if (identical(_instance, this)) _instance = null;
    FocusManager.instance.removeListener(_onFocusChanged);
    HardwareKeyboard.instance.removeHandler(_onKey);
  }

  void _onFocusChanged() => scheduleCheck();

  /// Never consumes the key. A press that lands while focus is nowhere is the
  /// one moment a viewer notices the remote is dead, so it is also the best
  /// moment to check: [FocusManager]'s own notification does not fire for a
  /// press that moved nothing.
  bool _onKey(KeyEvent event) {
    if (event is KeyDownEvent) {
      // A press that lands while focus is nowhere IS the dead remote. Startup
      // churn has no press behind it, so this is what separates the two.
      if (focusIsStranded()) _keySwallowedWhileStranded = true;
      scheduleCheck();
    }
    return false;
  }

  /// Queues a check for after the current frame, at most one at a time.
  void scheduleCheck() {
    if (_checkScheduled) return;
    _checkScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      checkNow();
    });
  }

  /// Returns true when it had to put focus back.
  ///
  /// Public so a test can drive it without waiting on frames.
  @visibleForTesting
  bool checkNow() {
    if (!focusIsStranded()) {
      // Focus is healthy again, so the next episode gets its own report.
      _reportedThisEpisode = false;
      _keySwallowedWhileStranded = false;
      return false;
    }

    final scope = _currentRouteScope();
    // The route scope is the right place to look, but it is not the only
    // place. Measured on the simulator 2026-09-13 14:40: the app reached
    // `focus=none`, every arrow reported handled=true and moved nothing, and
    // the watchdog gave up HERE without a word, so the only evidence anything
    // had gone wrong was a viewer with a dead remote. The app had to be
    // force quit, which is exactly what the owner had already reported once:
    // "forcequit and restart broght back my ability to control the app".
    //
    // So a failure to resolve the route now falls back to the root scope
    // rather than returning. Anything focusable is better than nothing: it
    // gives directional traversal an origin, which is the whole reason the
    // arrows were dead.
    final target = (scope == null ? null : _firstFocusIn(scope)) ??
        _firstFocusIn(FocusManager.instance.rootScope);
    if (target == null) {
      // Startup is not a dead remote. Measured on the simulator 2026-09-13:
      // during the cold start the primary focus is the route's own modal
      // scope, the home screen behind the gate has focusable nodes the
      // traversal policy will not pick from yet, and a moment later focus
      // lands on the home media bar and every key works. Reporting that would
      // put a false alarm in the log on every launch and bury the real one.
      //
      // The dead remote has a press behind it. Nobody is pressing anything
      // during the cold start, so that is the discriminator, not the shape of
      // the tree. Recovery below is still attempted every time regardless.
      if (!_keySwallowedWhileStranded || !_anythingFocusableExists()) {
        return false;
      }
      _failures++;
      // Once per episode, not once per key press: scheduleCheck runs on every
      // KeyDownEvent and a stranded app is one a viewer presses repeatedly.
      if (!_reportedThisEpisode) {
        _reportedThisEpisode = true;
        log(
          'MTV-FOCUS watchdog: focus is stranded and it could NOT be put back '
          '(primary=${_describe(FocusManager.instance.primaryFocus)}, '
          'routeScope=${scope?.debugLabel ?? (scope == null ? 'unresolved' : 'unlabelled')}, '
          'rootScope had nothing focusable). The remote is dead until this '
          'is recovered. failures=$_failures',
        );
      }
      return false;
    }

    _recoveries++;
    _reportedThisEpisode = false;
    _keySwallowedWhileStranded = false;
    log(
      'MTV-FOCUS watchdog: nothing held focus '
      '(was ${_describe(FocusManager.instance.primaryFocus)}), '
      'focusing ${_describe(target)} on '
      '${scope?.debugLabel ?? (scope == null ? 'the root scope' : 'the current route')}',
    );
    target.requestFocus();
    return true;
  }

  /// Whether any node in the tree could take focus at all.
  ///
  /// Distinguishes "the remote is dead" from "the app has not finished
  /// starting". Only the second is normal, and only the first is worth a line
  /// in the log.
  static bool _anythingFocusableExists() {
    var found = false;
    void visit(FocusNode node) {
      if (found) return;
      if (node is! FocusScopeNode &&
          node.canRequestFocus &&
          node.context != null) {
        found = true;
        return;
      }
      for (final child in node.children) {
        visit(child);
        if (found) return;
      }
    }

    visit(FocusManager.instance.rootScope);
    return found;
  }

  /// Whether the app currently has no usable focus owner.
  ///
  /// Three shapes count, and nothing else does:
  ///  * no primary focus at all, which is what the live measurement showed;
  ///  * a scope holding it. A scope is not a widget a viewer can see or
  ///    activate: no ring is drawn, Select finds no action, and the first
  ///    arrow press is spent choosing a starting node rather than moving. From
  ///    the sofa that is indistinguishable from a broken remote, so it counts
  ///    as stranded even though the framework could eventually recover from it;
  ///  * a node whose widget is gone, which can neither handle a key nor be
  ///    seen.
  @visibleForTesting
  static bool focusIsStranded() {
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null) return true;
    if (primary is FocusScopeNode) return true;
    // A node keeps its context after its widget is gone (attach sets it,
    // detach never clears it), so "has a context" is not "is on screen". The
    // home screen's delete path of 2026-10-17 tore the whole route stack down
    // under the focused node; a node whose element is defunct can neither
    // handle a key nor be seen, and is as stranded as no node at all
    // (live_focus_context.dart answers null for both).
    return liveFocusContextOf(primary) == null;
  }

  /// The focus scope that owns the screen the viewer is looking at.
  ///
  /// A route's own [FocusScopeNode] is private to the framework, but the
  /// navigator points at it: every time the top route changes, the navigator
  /// calls `setFirstFocus` on its enclosing scope with the arriving route's
  /// scope, so that scope's focused child is the current route even when
  /// nothing under it holds focus. The navigator's own scope is the fallback,
  /// which covers a single-route app with no modal on top.
  FocusScopeNode? _currentRouteScope() {
    // A scope holding the primary focus is already the right place to look:
    // it is the dialog or route the viewer is in, it simply has nothing inside
    // it focused.
    final primary = FocusManager.instance.primaryFocus;
    if (primary is FocusScopeNode &&
        primary.context != null &&
        !identical(primary, FocusManager.instance.rootScope)) {
      return primary;
    }

    final navigator = _navigator();
    if (navigator == null || !navigator.mounted) return null;
    final enclosing = navigator.focusNode.enclosingScope;
    if (enclosing == null) return null;
    var scope = enclosing;
    // Descend through nested scopes (a route inside a route's scope, a dialog
    // inside that) to the innermost one still pointed at.
    while (true) {
      final child = scope.focusedChild;
      if (child is FocusScopeNode && child.context != null) {
        scope = child;
        continue;
      }
      break;
    }
    return scope.context == null ? null : scope;
  }

  /// The node the watchdog should park the ring on inside [scope].
  ///
  /// Never a FocusScopeNode. Focusing a scope lands in exactly the state
  /// focusIsStranded() (:216) calls stranded, so handing one back would rescue
  /// the app into the condition the watchdog is watching for and fire again on
  /// the next pass.
  ///
  /// findFirstFocus can hand back a DIFFERENT FocusScopeNode, not just the one
  /// it was given: measured on the root scope, ReadingOrderTraversalPolicy
  /// returned 'View Scope'. This used to give up there and return null, which
  /// abandoned the recovery outright. Measured: with the ring parked on a
  /// route's modal scope and a real focusable button one nested FocusScope
  /// deep, checkNow() returned false and logged nothing at all. That matters
  /// more now than it did, because this is the net the isolator's rescue path
  /// delegates to. So descend into the scope instead of giving up.
  static FocusNode? _firstFocusIn(FocusScopeNode scope) =>
      _firstFocusInScope(scope, 0);

  /// [depth] bounds the descent. findFirstFocus walking from scope to scope in
  /// a cycle is not something I have seen, but this runs on a watchdog timer in
  /// three unattended households and a hang here is not recoverable from the
  /// sofa.
  static FocusNode? _firstFocusInScope(FocusScopeNode scope, int depth) {
    if (depth > 8) return null;
    final context = scope.context;
    if (context == null) return null;
    final policy =
        FocusTraversalGroup.maybeOf(context) ?? ReadingOrderTraversalPolicy();
    final first = policy.findFirstFocus(scope, ignoreCurrentFocus: true);
    if (first != null && !identical(first, scope)) {
      if (first is FocusScopeNode) {
        final inner = _firstFocusInScope(first, depth + 1);
        if (inner != null) return inner;
      } else if (first.canRequestFocus && first.context != null) {
        return first;
      }
    }
    // The policy declined, or it pointed at a scope that had nothing in it.
    // Sweep this scope's own traversal descendants before giving up: a nested
    // FocusScope whose policy answered badly still has its button in here.
    for (final node in scope.traversalDescendants) {
      if (node is FocusScopeNode) continue;
      if (node.context == null || !node.canRequestFocus) continue;
      return node;
    }
    return null;
  }

  static String _describe(FocusNode? node) {
    if (node == null) return 'nothing';
    return describeFocusNode(node);
  }
}
