// THE STANDARD FOR EVERY MENU, SHEET, DIALOG, OVERLAY AND POPOVER.
//
// the owner, 2026-10-24: "The whole app needs a focus and cursor movement review and
// fix. Many of the press and hold menus introduce focus bugs where the menu
// pops up and the cursor isn't on it and back won't make it go away."
//
// Every surface the remote can reach follows the same five rules, and this
// file is where they live, so no surface has to remember them:
//
//  1. When it opens, the ring moves onto its first actionable item
//     ([TvSurfaceScope]: the item's own autofocus if it has one, else the
//     first live item by the dead-ring rule, lib/util/focus/dead_ring.dart).
//     Never the surface's own scope, which draws no ring.
//  2. Arrows stay inside it ([TvSurfaceScope]: the arrow moves the ring
//     inside the surface or does nothing; nothing behind it sees the key, and
//     a screen behind that grabs the ring while the surface is up has it
//     taken back).
//  3. Back closes it, every time, and the ring goes back to the control that
//     opened it ([SurfaceOpener]). If that control is gone, the ring goes to
//     the screen's first live item, by the same dead-ring rule.
//  4. A second Back never leaks to the screen behind: the other half of the
//     press that closed it is swallowed (lib/util/focus/back_press_latch.dart).
//  5. The release of the Select hold that opened it never chooses its first
//     item (lib/util/focus/select_press_latch.dart: focus moved).
//
// The primitives in lib/ui/widgets/overlay_sheet.dart (OverlaySheetController
// .show, showFocusRestoringDialog, showFocusRestoringModalBottomSheet) and the
// settings panel use both classes, so every surface built on them meets the
// standard. A surface drawn inside a screen (a dropdown, the player's top
// menu) wraps itself in a [TvSurfaceScope] and captures a [SurfaceOpener].
// test/focus/surface_focus_standard_test.dart runs every surface through it.
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../util/focus/back_press_latch.dart';
import '../../../util/focus/dead_ring.dart';
import '../../../util/focus/describe_focus.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/live_focus_context.dart';
import '../../../util/mtv_probe.dart';
import '../../navigation/focus_watchdog.dart';
import '../../../util/focus/named_focus_node.dart';

/// The control a surface was opened from, and the screen it sat on.
///
/// Captured as the surface opens ([SurfaceOpener.capture]) and given back as it
/// closes ([restore]).
class SurfaceOpener {
  SurfaceOpener._(this.node, this._route);

  /// The ring as it stands now: the control about to open a surface.
  factory SurfaceOpener.capture([FocusNode? node]) {
    final opener = node ?? FocusManager.instance.primaryFocus;
    final context = liveFocusContextOf(opener);
    final route = context == null ? null : ModalRoute.of(context);
    return SurfaceOpener._(opener, route);
  }

  /// The control that opened the surface (may be gone by the time it closes).
  final FocusNode? node;

  /// The screen (route) the control sat on, for the fallback.
  final ModalRoute<dynamic>? _route;

  /// Whether [node] can still take the ring: on screen, focusable, and a real
  /// control rather than a scope.
  bool get openerIsLive {
    final n = node;
    return n != null &&
        n is! FocusScopeNode &&
        liveFocusContextOf(n) != null &&
        n.canRequestFocus;
  }

  /// Puts the ring back on the control that opened the surface, or, when it
  /// is gone, on the first live item of the screen it sat on. Returns the node
  /// that took the ring, or null when neither could (the focus watchdog is
  /// then asked to look, as before).
  FocusNode? restore() {
    FocusNode? target;
    try {
      final remembered = _rememberedBy(node);
      if (openerIsLive) {
        target = node;
      } else if (remembered != null) {
        // The surface was opened with the ring on a screen's scope (a touch,
        // a pointer): the item that scope remembers is where it goes back.
        target = remembered;
      } else if (node is FocusScopeNode && liveFocusContextOf(node) != null) {
        // Opened from no control at all (a touch, a pointer, a ring already
        // on the screen's scope): the scope gets it back as before, and the
        // focus watchdog asked below does what it always did with a bare
        // scope. Moving the ring here would scroll the screen to its top.
        target = node;
      } else {
        target = _firstLiveOnScreen();
        mtvProbe(
          'MTV-FOCUS surface closed and its opener is gone '
          '(${describeFocusNode(node)}): first live item '
          '${describeFocusNode(target)}',
        );
      }
      target?.requestFocus();
    } catch (_) {
      // A node disposed under us: the watchdog below finds the ring a home.
      target = null;
    }
    FocusWatchdog.instance?.scheduleCheck();
    return target;
  }

  /// The live item a scope [opener] remembers, followed down nested scopes.
  static FocusNode? _rememberedBy(FocusNode? opener) {
    if (opener is! FocusScopeNode) return null;
    if (liveFocusContextOf(opener) == null) return null;
    FocusNode? n = opener;
    var depth = 0;
    while (n is FocusScopeNode && depth++ < 8) {
      n = n.focusedChild;
    }
    if (n == null || n is FocusScopeNode) return null;
    if (liveFocusContextOf(n) == null || !n.canRequestFocus) return null;
    return isDeadRing(n) ? null : n;
  }

  FocusNode? _firstLiveOnScreen() {
    final context = _route?.subtreeContext;
    final scope = context != null && context.mounted
        ? FocusScope.of(context)
        : null;
    if (scope != null) {
      final first = firstLiveFocusIn(scope);
      if (first != null) return first;
    }
    return null;
  }
}

/// Wraps the content of a surface so it meets rules 1 and 2 above.
///
/// It is a [FocusScope] of its own: directional traversal never leaves it
/// (a scope stops at its edge, `TraversalEdgeBehavior.stop`), and the arrow
/// key itself is answered here, so a screen's own key handler above an
/// in-screen surface never sees it.
class TvSurfaceScope extends StatefulWidget {
  const TvSurfaceScope({
    super.key,
    required this.child,
    this.initialFocus,
    this.onBack,
    this.guardFocus = true,
    this.debugLabel = 'surface',
  });

  final Widget child;

  /// The item to land on first, when it is not the first one in reading
  /// order (the exit sheet's Cancel). Null: the content's own autofocus, else
  /// the first live item.
  final FocusNode? initialFocus;

  /// Back with the ring inside: close. Null when something else closes the
  /// surface on Back (a dialog route's own handler, the overlay sheet's).
  final VoidCallback? onBack;

  /// Take the ring back when the screen behind grabs it while the surface is
  /// up (rule 2). Off for a surface that hands the ring on by design.
  final bool guardFocus;

  final String debugLabel;

  /// The surfaces open right now, oldest first. Only the newest guards.
  static final List<TvSurfaceScopeState> _open = <TvSurfaceScopeState>[];

  /// Whether any surface is open.
  static bool get anyOpen => _open.isNotEmpty;

  /// The open surfaces' count, for the tests.
  @visibleForTesting
  static int get openCount => _open.length;

  @override
  State<TvSurfaceScope> createState() => TvSurfaceScopeState();
}

class TvSurfaceScopeState extends State<TvSurfaceScope> {
  late final FocusScopeNode _scope = NamedFocusScopeNode(
    debugLabel: 'TvSurfaceScope(${widget.debugLabel})',
  );

  /// The last node inside that held the ring: where a stolen ring goes back.
  FocusNode? _lastInside;
  bool _closing = false;
  int _attempts = 0;
  int _pullbacks = 0;
  DateTime _pullbackWindowStart = DateTime.now();
  ModalRoute<dynamic>? _route;
  bool _routeRead = false;

  static const int _maxFirstFocusFrames = 12;
  static const int _maxPullbacksPerSecond = 4;

  /// The scope that holds the surface's items.
  FocusScopeNode get scope => _scope;

  /// Stops guarding: the surface is on its way out and the ring is about to
  /// be put back where it came from.
  void markClosing() => _closing = true;

  @override
  void initState() {
    super.initState();
    TvSurfaceScope._open.add(this);
    FocusManager.instance.addListener(_onFocusChanged);
    // After the first frame AND after the focus changes it queued: the
    // content's own autofocus (the picker's current choice) is applied in a
    // microtask that runs after the post-frame callbacks, and a request made
    // before it would take the scope's place and cancel it.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => scheduleMicrotask(_placeFirstFocus),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_routeRead) {
      _routeRead = true;
      _route = ModalRoute.of(context);
    }
  }

  @override
  void dispose() {
    TvSurfaceScope._open.remove(this);
    FocusManager.instance.removeListener(_onFocusChanged);
    _scope.dispose();
    super.dispose();
  }

  bool _isInside(FocusNode? node) {
    var n = node;
    while (n != null) {
      if (identical(n, _scope)) return true;
      n = n.parent;
    }
    return false;
  }

  /// Whether the ring stands on a real, live control inside the surface.
  bool get ringIsOnAnItem {
    final primary = FocusManager.instance.primaryFocus;
    return primary != null &&
        primary is! FocusScopeNode &&
        _isInside(primary) &&
        liveFocusContextOf(primary) != null &&
        !isDeadRing(primary);
  }

  void _placeFirstFocus() {
    if (!mounted || _closing) return;
    if (!_isTopmost) return;
    if (ringIsOnAnItem) return;
    final initial = widget.initialFocus;
    FocusNode? target;
    if (initial != null &&
        liveFocusContextOf(initial) != null &&
        initial.canRequestFocus &&
        _isInside(initial)) {
      target = initial;
    } else if (_scope.focusedChild != null &&
        _scope.focusedChild is! FocusScopeNode &&
        !isDeadRing(_scope.focusedChild)) {
      // The content asked for one of its own (an autofocus row).
      target = _scope.focusedChild;
    } else {
      target = firstLiveFocusIn(_scope);
    }
    if (target != null) {
      target.requestFocus();
      return;
    }
    // Nothing focusable yet (the content is still loading): look again.
    if (++_attempts < _maxFirstFocusFrames) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _placeFirstFocus());
      WidgetsBinding.instance.scheduleFrame();
    }
  }

  bool get _isTopmost =>
      TvSurfaceScope._open.isNotEmpty &&
      identical(TvSurfaceScope._open.last, this);

  void _onFocusChanged() {
    if (!mounted || _closing) return;
    final primary = FocusManager.instance.primaryFocus;
    if (_isInside(primary)) {
      if (primary is! FocusScopeNode) _lastInside = primary;
      return;
    }
    if (!widget.guardFocus || !_isTopmost) return;
    final route = _route;
    // A route pushed over this one (a page opened from a row): the ring is
    // meant to be there.
    if (route != null && !route.isCurrent) return;
    if (!_isBehind(primary)) return;
    final now = DateTime.now();
    if (now.difference(_pullbackWindowStart) > const Duration(seconds: 1)) {
      _pullbackWindowStart = now;
      _pullbacks = 0;
    }
    // Never a tug of war: something that takes the ring every frame wins
    // after a few tries, and the log says what it was.
    if (++_pullbacks > _maxPullbacksPerSecond) return;
    final back =
        (_lastInside != null &&
            liveFocusContextOf(_lastInside) != null &&
            _lastInside!.canRequestFocus &&
            _isInside(_lastInside))
        ? _lastInside
        : firstLiveFocusIn(_scope);
    mtvProbe(
      'MTV-FOCUS ${widget.debugLabel} is open and the ring went '
      'behind it to ${describeFocusNode(primary)}: back to '
      '${describeFocusNode(back)}',
    );
    if (back != null) {
      // Not inside the listener's own notification.
      scheduleMicrotask(() {
        if (mounted && !_closing) back.requestFocus();
      });
    }
  }

  /// Whether [node] is on the screen behind the surface (or nowhere), rather
  /// than on something legitimately in front of it (an on-screen keyboard, a
  /// sheet in the root overlay, a dialog opened from inside).
  bool _isBehind(FocusNode? node) {
    if (node == null) return true;
    final context = liveFocusContextOf(node);
    if (context == null) return true;
    final nodeRoute = ModalRoute.of(context);
    final route = _route;
    if (route == null) {
      // A surface in the root overlay, in front of every route: a ring on
      // a page is behind it; a ring outside every route (another overlay
      // entry: a keyboard, a later sheet) is in front.
      return nodeRoute != null && nodeRoute is! PopupRoute;
    }
    if (nodeRoute == null) return false;
    // A surface on a route: the ring is behind when it is on another route
    // of the same stack while this one is the current one (checked above),
    // or elsewhere on this very screen (an in-screen surface).
    return true;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;
    if (key.isBackKey && widget.onBack != null) {
      if (event is KeyDownEvent) {
        BackPressLatch.instance.noteClosed(BackHalf.key, key: event);
        widget.onBack!();
      }
      return KeyEventResult.handled;
    }
    if (!key.isDirectional) return KeyEventResult.ignored;
    final primary = FocusManager.instance.primaryFocus;
    // A text field's arrows move its caret, through the app's text editing
    // shortcuts above; they are not the surface's to answer.
    if (focusIsInEditableText(primary)) return KeyEventResult.ignored;
    if (event is KeyUpEvent) return KeyEventResult.handled;
    if (primary == null || !_isInside(primary) || primary is FocusScopeNode) {
      // The ring on the surface's own scope: the arrow lands it.
      _placeFirstFocus();
      return KeyEventResult.handled;
    }
    // The arrow is answered HERE, so a screen's handler above an in-screen
    // surface never sees it, the same way the app's own shortcut would have
    // answered it: through the nearest DirectionalFocusIntent action (a
    // surface's own override first), else plain traversal, which stops at
    // this scope's edge.
    final intent = DirectionalFocusIntent(_directionOf(key));
    final context = liveFocusContextOf(primary);
    if (context != null &&
        Actions.maybeFind<DirectionalFocusIntent>(context, intent: intent) !=
            null) {
      Actions.maybeInvoke<DirectionalFocusIntent>(context, intent);
    } else {
      primary.focusInDirection(intent.direction);
    }
    return KeyEventResult.handled;
  }

  static TraversalDirection _directionOf(LogicalKeyboardKey key) {
    if (key.isUpKey) return TraversalDirection.up;
    if (key.isDownKey) return TraversalDirection.down;
    if (key.isLeftKey) return TraversalDirection.left;
    return TraversalDirection.right;
  }

  @override
  Widget build(BuildContext context) {
    return FocusScope(node: _scope, onKeyEvent: _onKey, child: widget.child);
  }
}
