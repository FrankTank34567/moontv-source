import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/focus/back_press_latch.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/focus/live_focus_context.dart';
import '../../util/idiom/app_ui_idiom.dart';
import '../../util/system_motion.dart';
import '../sound/app_sounds.dart';
import '../../util/mtv_probe.dart';
import '../../util/platform_detection.dart';
import '../theme/app_theme.dart';
import 'adaptive/tv_dialog_width.dart';
import 'focus/focus_theme.dart';
import 'focus/request_initial_focus.dart';
import 'focus/tv_surface.dart';
import '../../util/focus/named_focus_node.dart';
import 'oled/oled_shift.dart';

// Tracks dialogs closed by the back key. Android also sends a popRoute
// MethodChannel event after the key event fires, so we suppress that second
// event in didPopRoute() to prevent GoRouter from also popping the page.
//
// TIME-BOUNDED since 2026-10-24. A mark used to wait forever for its popRoute.
// On Apple TV the popRoute comes FIRST (the engine sends it before the escape
// key), so a mark made while handling a popRoute (the settings panel's root
// close) or by a key-only Back had no popRoute coming after it, and the NEXT
// Back press's popRoute was eaten: one Back that did nothing, which on live
// TV (popRoute only) is a Back that does not close the menu. A mark now
// lapses after [BackPressLatch.window]; the press that follows a close on
// every platform is lib/util/focus/back_press_latch.dart's job.
class DialogBackSuppressor {
  DialogBackSuppressor._();

  static final List<DateTime> _marks = <DateTime>[];

  static void markDismissed() => _marks.add(BackPressLatch.clock());

  static bool consume() {
    final now = BackPressLatch.clock();
    _marks.removeWhere(
        (at) => now.difference(at) >= BackPressLatch.window);
    if (_marks.isEmpty) return false;
    _marks.removeAt(0);
    return true;
  }

  @visibleForTesting
  static void debugReset() => _marks.clear();
}

class InlineBackInterceptor {
  InlineBackInterceptor._();

  static final List<VoidCallback> _handlers = <VoidCallback>[];

  /// Whether anything is currently claiming Back before the route does.
  static bool get hasHandler => _handlers.isNotEmpty;

  static void push(VoidCallback onBack) => _handlers.add(onBack);

  static void remove(VoidCallback onBack) => _handlers.remove(onBack);

  static bool handleBack() {
    if (_handlers.isEmpty) return false;
    _handlers.last();
    return true;
  }
}

/// Creates an idempotent back-dismiss action for a dialog route.
///
/// Use this in custom back-key handlers inside dialogs so the Android
/// follow-up popRoute event is suppressed consistently.
VoidCallback createDialogBackCloseHandler(BuildContext dialogContext) {
  var closed = false;
  return () {
    if (closed) return;
    closed = true;
    DialogBackSuppressor.markDismissed();
    Navigator.pop(dialogContext);
  };
}

/// Puts focus back after a sheet or dialog closes: on the control that opened
/// it, or, when that control is gone, on the first live item of the screen it
/// sat on (the standard, lib/ui/widgets/focus/tv_surface.dart). Leaving focus
/// nowhere is the worst outcome on a television, because every arrow press is
/// then swallowed by directional traversal with no origin and the remote goes
/// dead, so the watchdog is asked to look whatever happened here.
void _safeRestoreFocus(SurfaceOpener opener) => opener.restore();

/// Drop-in replacement for [showDialog] that captures the currently focused
/// node before opening and restores focus to it after the dialog closes.
/// Use this everywhere [showDialog] is called from a TV-facing screen so
/// keyboard/dpad focus returns to the originating widget instead of being
/// lost to the route's default focus traversal.
///
/// On Apple TV this is a Material dialog route, not a Cupertino one. tvOS
/// reports itself to the framework as [TargetPlatform.iOS], and the theme
/// leaves `platform` unset for the leanback idiom, so `showAdaptiveDialog`
/// took the `showCupertinoDialog` branch (dropping [barrierColor], and a
/// 250 ms fade that ignored Reduce Motion) and every `AlertDialog.adaptive`
/// inside built a `CupertinoAlertDialog`: fixed at 270 wide, 310 at large
/// text, its own grey blur, and blind to `dialogTheme`. On a television that
/// is a phone alert in the middle of the screen. The builder is wrapped in a
/// theme whose platform is Android so the adaptive widgets inside take their
/// Material form, which is the one the app's dialog theme styles. Only the
/// dialog subtree changes; setting `ThemeData.platform` app-wide would also
/// turn the 24 adaptive settings switches Material and change scroll physics
/// (decision R2, `.spec/GLASS-AUDIT-PART2-2026-09-24.md`). iPhone and Mac
/// keep the Cupertino dialog, which is right there.
///
/// The barrier is [AppTheme.modalBarrierColor] built on [barrierColor], or
/// on the theme scrim when none is passed, so Reduce Transparency and
/// Increase Contrast reach it. Under Reduce Motion the dialog appears and
/// goes without the fade.
Future<T?> showFocusRestoringDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor,
  bool useRootNavigator = true,
  bool useSafeArea = true,
  RouteSettings? routeSettings,
  String? barrierLabel,
}) {
  final previousFocus = SurfaceOpener.capture();
  final cupertinoIdiom = AppUiIdiomResolver.isApple;
  Widget content(BuildContext dialogContext) => Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (node, event) {
        if (!event.logicalKey.isBackKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) {
          // A focused text field owns backspace (it's editing, not "back");
          // don't pop the dialog out from under it.
          if (focusIsInEditableText(FocusManager.instance.primaryFocus)) {
            return KeyEventResult.ignored;
          }
          DialogBackSuppressor.markDismissed();
          BackPressLatch.instance.noteClosed(BackHalf.key, key: event);
          Navigator.of(dialogContext).pop();
          return KeyEventResult.handled;
        }
        if (event is KeyUpEvent) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      // Apple, Focus and selection: "tvOS users rely on using directional
      // gestures on a remote or game controller ... so you need to make sure
      // that people can bring focus to every element in your app." A dialog
      // that opened with focus still on the route's own scope left Select
      // doing nothing and spent the first arrow press picking a starting
      // node, which a viewer reads as a dead remote. This lands focus on the
      // dialog's first actionable thing instead, and settles immediately when
      // the dialog already autofocused something of its own.
      child: TvSurfaceScope(
        debugLabel: 'dialog',
        // OLED protection, as for a sheet: a dialog is no part of the page.
        child: OledShift(
          child: RequestInitialFocus(child: Builder(builder: builder)),
        ),
      ),
    );

  if (cupertinoIdiom) {
    return showAdaptiveDialog<T>(
      context: context,
      builder: content,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      useRootNavigator: useRootNavigator,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      barrierLabel: barrierLabel,
    ).whenComplete(() {
      _safeRestoreFocus(previousFocus);
    });
  }

  return showDialog<T>(
    context: context,
    builder: (dialogContext) => Theme(
      data: Theme.of(dialogContext).copyWith(platform: TargetPlatform.android),
      child: Builder(builder: content),
    ),
    barrierDismissible: barrierDismissible,
    barrierColor: AppTheme.modalBarrierColor(scrim: barrierColor),
    useRootNavigator: useRootNavigator,
    useSafeArea: useSafeArea,
    routeSettings: routeSettings,
    barrierLabel: barrierLabel,
    animationStyle:
        systemReduceMotion(context) ? AnimationStyle.noAnimation : null,
  ).whenComplete(() {
    _safeRestoreFocus(previousFocus);
  });
}

/// Drop-in replacement for [showModalBottomSheet] with focus restoration.
Future<T?> showFocusRestoringModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  Color? barrierColor,
  bool isScrollControlled = false,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  bool? showDragHandle,
  bool useSafeArea = false,
  RouteSettings? routeSettings,
  AnimationController? transitionAnimationController,
  Offset? anchorPoint,
}) {
  final previousFocus = SurfaceOpener.capture();
  return showModalBottomSheet<T>(
    context: context,
    builder: (sheetContext) => Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (node, event) {
        if (!event.logicalKey.isBackKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) {
          DialogBackSuppressor.markDismissed();
          BackPressLatch.instance.noteClosed(BackHalf.key, key: event);
          Navigator.of(sheetContext).pop();
          return KeyEventResult.handled;
        }
        if (event is KeyUpEvent) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: TvSurfaceScope(
        debugLabel: 'bottom sheet',
        // OLED protection, as for a sheet: a dialog is no part of the page.
        child: OledShift(
          child: RequestInitialFocus(child: Builder(builder: builder)),
        ),
      ),
    ),
    backgroundColor: backgroundColor,
    elevation: elevation,
    shape: shape,
    clipBehavior: clipBehavior,
    constraints: constraints,
    barrierColor: barrierColor,
    isScrollControlled: isScrollControlled,
    useRootNavigator: useRootNavigator,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    showDragHandle: showDragHandle,
    useSafeArea: useSafeArea,
    routeSettings: routeSettings,
    transitionAnimationController: transitionAnimationController,
    anchorPoint: anchorPoint,
  ).whenComplete(() {
    _safeRestoreFocus(previousFocus);
  });
}

class OverlaySheetController {
  static final List<VoidCallback> _openSheetCloseHandles = <VoidCallback>[];

  static bool get hasOpenSheet => _openSheetCloseHandles.isNotEmpty;

  /// Changes whenever a sheet opens or closes.
  ///
  /// A sheet is a layer Back has to peel off before the route underneath, so
  /// anything that has to know whether the app is really at its root has to
  /// know about this too. `RemoteButtonMap.menuBelongsToSystem` is the rule
  /// that consumes it; see `.spec/REMOTE-BUTTON-MAP.md` for why that answer
  /// has to be kept current rather than worked out when the press arrives.
  static final ValueNotifier<int> openSheetCount = ValueNotifier<int>(0);

  static void _noteSheetsChanged() =>
      openSheetCount.value = _openSheetCloseHandles.length;

  /// A layer that is not one of these sheets but, like them, sits above the
  /// router's Navigator in no route and holds the ring while it is up: the
  /// emergency alert's details, and its strip while the ring is on it
  /// (lib/ui/widgets/emergency_alerts/). Counted as an open sheet, so every
  /// screen that takes the ring back to its own route stands down for it
  /// ([hasOpenSheet]: the live player's reclaim, the guide's, Home's), Back
  /// peels it off first ([closeTopSheet] calls [close]), and Back at the root
  /// is not the system's while it is up.
  ///
  /// Measured 2026-12-08 on the A12 Apple TV: the live player's reclaim
  /// did not know the alert's details were up, took the ring back to the
  /// paused picture every frame, and the details took it back to Close the
  /// frame after: the ring pulsed on Close and no arrow could move it.
  static void openFrontLayer(VoidCallback close) {
    if (_openSheetCloseHandles.contains(close)) return;
    _openSheetCloseHandles.add(close);
    _noteSheetsChanged();
  }

  /// [close], given to [openFrontLayer], is no longer up.
  static void closeFrontLayer(VoidCallback close) {
    if (!_openSheetCloseHandles.remove(close)) return;
    _noteSheetsChanged();
  }

  /// Back's way out of the sheet on top. Only Back calls this, so it is
  /// where a sheet's falling tone is made (lib/ui/sound/app_sounds.dart).
  static bool closeTopSheet() {
    if (_openSheetCloseHandles.isEmpty) return false;
    _openSheetCloseHandles.last();
    AppSounds.closedByBack();
    return true;
  }

  /// The page's own guard for a popRoute that reached it while a sheet was
  /// still open in front: close the sheet, as the app's Back chain would
  /// have, and say so. Called first thing in a player's PopScope.
  ///
  /// The app's chain (`didPopRoute` in lib/app.dart) closes the top sheet
  /// before the router is asked, and on live TV, where Back is a popRoute
  /// alone, it is the only thing that can. The A12 Apple TV on
  /// 2026-11-15 had the router asked first (`keepBackChainAheadOfRouter`
  /// has why), and eight Back presses toggled the guide behind the guide's
  /// programme menu while the menu stayed up. If that ever happens again,
  /// Back still closes the sheet, and the report says it happened.
  static bool closeTopSheetFromPage(String page) {
    if (!closeTopSheet()) return false;
    BackPressLatch.instance.noteClosed(BackHalf.popRoute);
    mtvProbe('MTV-BACK popRoute reached the $page screen with a sheet open: '
        'closed the sheet');
    return true;
  }

  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    AlignmentGeometry alignment = Alignment.center,
    Offset? anchor,
    FocusNode? initialFocusNode,
    bool barrierDismissible = true,
    Color? barrierColor,
    Duration animationDuration = const Duration(milliseconds: 200),
  }) {
    final effectiveBarrierColor = AppTheme.modalBarrierColor(
      scrim: barrierColor ?? AppColorScheme.scrim.withValues(alpha: 0.7),
    );
    final overlay = Overlay.of(context, rootOverlay: true);
    final completer = Completer<T?>();
    final previousFocus = SurfaceOpener.capture();

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (entryContext) => _OverlaySheet<T>(
        completer: completer,
        builder: builder,
        alignment: alignment,
        anchor: anchor,
        initialFocusNode: initialFocusNode,
        barrierDismissible: barrierDismissible,
        barrierColor: effectiveBarrierColor,
        animationDuration: animationDuration,
        onClosed: (restoreFocus) {
          entry.remove();
          if (restoreFocus) {
            _safeRestoreFocus(previousFocus);
          }
        },
      ),
    );
    overlay.insert(entry);
    // A menu or panel opening makes the rising tone, once per press.
    AppSounds.opened();
    return completer.future;
  }

  static Future<void> closeAdaptive<T>(
    BuildContext context, {
    T? result,
    bool restoreFocus = true,
  }) {
    final scope =
        context
            .getElementForInheritedWidgetOfExactType<_OverlaySheetScope>()
            ?.widget as _OverlaySheetScope?;
    if (scope == null) return Future.value();
    return scope.close(result, restoreFocus: restoreFocus);
  }
}

/// Places the sheet at the point the pointer asked from, flipping it back over
/// that point when there is no room left after it.
class _AnchoredSheetLayout extends SingleChildLayoutDelegate {
  const _AnchoredSheetLayout(this.anchor);

  final Offset anchor;

  static const double _margin = 12.0;

  // Leaving a margin on both sides means the child can never be larger than the
  // space the clamps below measure against.
  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints.loose(constraints.biggest).deflate(
        const EdgeInsets.all(_margin),
      );

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    var dx = anchor.dx;
    var dy = anchor.dy;
    if (dx + childSize.width > size.width - _margin) {
      dx = anchor.dx - childSize.width;
    }
    if (dy + childSize.height > size.height - _margin) {
      dy = anchor.dy - childSize.height;
    }
    return Offset(
      dx.clamp(_margin, size.width - childSize.width - _margin),
      dy.clamp(_margin, size.height - childSize.height - _margin),
    );
  }

  @override
  bool shouldRelayout(_AnchoredSheetLayout oldDelegate) =>
      oldDelegate.anchor != anchor;
}

class _OverlaySheet<T> extends StatefulWidget {
  final Completer<T?> completer;
  final WidgetBuilder builder;
  final AlignmentGeometry alignment;
  final Offset? anchor;
  final FocusNode? initialFocusNode;
  final bool barrierDismissible;
  final Color barrierColor;
  final Duration animationDuration;
  final void Function(bool restoreFocus) onClosed;

  const _OverlaySheet({
    required this.completer,
    required this.builder,
    required this.alignment,
    required this.anchor,
    required this.initialFocusNode,
    required this.barrierDismissible,
    required this.barrierColor,
    required this.animationDuration,
    required this.onClosed,
  });

  @override
  State<_OverlaySheet<T>> createState() => _OverlaySheetState<T>();
}

class _OverlaySheetState<T> extends State<_OverlaySheet<T>>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;
  final FocusScopeNode _scopeNode = NamedFocusScopeNode(debugLabel: 'OverlaySheet');
  final GlobalKey<TvSurfaceScopeState> _surfaceKey =
      GlobalKey<TvSurfaceScopeState>();
  bool _closing = false;
  bool _restoreFocusOnClose = true;
  Future<void>? _closeFuture;
  late final VoidCallback _registryCloseHandle;

  @override
  void initState() {
    super.initState();
    _registryCloseHandle = () => _close();
    OverlaySheetController._openSheetCloseHandles.add(_registryCloseHandle);
    OverlaySheetController._noteSheetsChanged();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    // forward() is started from didChangeDependencies, the first place the
    // Reduce Motion flag can be read, so the sheet opens in zero time when
    // the viewer asked for no motion instead of fading and sliding in.
    // The ring goes onto the sheet's first item (or [initialFocusNode]) as it
    // opens: the sheet's TvSurfaceScope does it, the standard every surface
    // follows (lib/ui/widgets/focus/tv_surface.dart).
    //
    // HISTORY, 2026-10-24. With no initialFocusNode this used to park the
    // ring on the sheet's own FocusScopeNode two frames in, and left the
    // focus watchdog to move it onto a row a frame after that. A scope draws
    // no ring: for those frames the menu was up and "the cursor isn't on it"
    // (the owner, 2026-10-24), and a press in them was spent on choosing a start.
    // The sheet is in the root overlay, ABOVE the router's Navigator and in
    // no route, so nothing route-based looks after it; its own scope does.
  }

  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.duration = systemReduceMotion(context)
        ? Duration.zero
        : widget.animationDuration;
    if (!_started) {
      _started = true;
      _controller.forward();
    }
  }

  @override
  void dispose() {
    OverlaySheetController._openSheetCloseHandles.remove(_registryCloseHandle);
    OverlaySheetController._noteSheetsChanged();
    _controller.dispose();
    _scopeNode.dispose();
    super.dispose();
  }

  Future<void> _close([T? result, bool restoreFocus = true]) {
    if (_closing) return _closeFuture ?? Future.value();
    _restoreFocusOnClose = restoreFocus;
    _closing = true;
    // The ring stays on the fading sheet until it is gone, and the sheet
    // stops holding on to it.
    _surfaceKey.currentState?.markClosing();
    _closeFuture = _controller.reverse().whenComplete(() {
      if (!widget.completer.isCompleted) {
        widget.completer.complete(result);
      }
      widget.onClosed(_restoreFocusOnClose);
    });
    return _closeFuture!;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event.logicalKey.isBackKey) {
      if (event is KeyDownEvent) {
        if (PlatformDetection.isAndroid) {
          DialogBackSuppressor.markDismissed();
        }
        BackPressLatch.instance.noteClosed(BackHalf.key, key: event);
        _close();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent) return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    // On a television no sheet is wider than a dialog may be (the owner,
    // 2026-09-24, Q20; `tv_dialog_width.dart`). A sheet with a narrower
    // width of its own keeps it.
    Widget sheet = TvSurfaceScope(
      key: _surfaceKey,
      debugLabel: 'sheet',
      initialFocus: widget.initialFocusNode,
      child: Builder(builder: widget.builder),
    );
    if (PlatformDetection.isTV) {
      sheet = ConstrainedBox(
        constraints: BoxConstraints(maxWidth: TvDialogWidth.capOf(context)),
        child: sheet,
      );
    }
    // OLED protection: a menu left open over a film moves by itself; over a
    // page, with the page.
    sheet = OledShift(child: sheet);
    return _OverlaySheetScope(
      close: (result, {restoreFocus = true}) =>
          _close(result as T?, restoreFocus),
      child: FadeTransition(
        opacity: _fade,
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.barrierDismissible ? () => _close() : null,
                child: ColoredBox(color: widget.barrierColor),
              ),
            ),
            Positioned.fill(
              child: FocusScope(
                node: _scopeNode,
                autofocus: true,
                onKeyEvent: _onKey,
                child: SlideTransition(
                  position: _slide,
                  child: widget.anchor == null
                      ? Align(
                          alignment: widget.alignment,
                          child: AnimatedContainer(
                            duration: FocusTheme.durationFor(context),
                            child: sheet,
                          ),
                        )
                      : CustomSingleChildLayout(
                          delegate: _AnchoredSheetLayout(widget.anchor!),
                          child: sheet,
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverlaySheetScope extends InheritedWidget {
  final Future<void> Function(Object? result, {bool restoreFocus}) close;
  const _OverlaySheetScope({required this.close, required super.child});

  @override
  bool updateShouldNotify(covariant _OverlaySheetScope oldWidget) => false;
}
