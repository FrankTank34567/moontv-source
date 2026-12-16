import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/focus/dpad_keys.dart';
import '../adaptive/adaptive_layout.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/focus/live_render_box.dart';
import 'focus_glide.dart';
import 'focus_theme.dart';
import '../../../util/focus/named_focus_node.dart';

class FocusableWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback? onSelect;
  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onFocusChange;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onNavigateRight;
  final VoidCallback? onBack;
  final bool autofocus;
  final FocusNode? focusNode;
  final double borderRadius;
  final bool autoScroll;
  final double scrollAlignment;
  final ScrollPositionAlignmentPolicy alignmentPolicy;
  final bool useComfortableZone;
  final bool descendantsAreFocusable;
  final bool disableScale;
  final bool useBackgroundFocus;
  final Color? focusColor;
  final bool enableLongPress;
  final Duration longPressDuration;
  final FocusOnKeyEventCallback? onKeyEvent;
  final String? semanticLabel;

  /// Toggle state for VoiceOver, on a wrapper that is a toggle.
  ///
  /// Null on anything that is not one, so a plain button is never announced
  /// as "not selected".
  final bool? semanticSelected;
  final bool suppressFocusGlow;

  /// What the node this wrapper makes for itself is called in a focus line
  /// of the diagnostic report. Unused when [focusNode] is given.
  final String? debugLabel;

  const FocusableWrapper({
    super.key,
    required this.child,
    this.onSelect,
    this.onLongPress,
    this.onFocusChange,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onNavigateLeft,
    this.onNavigateRight,
    this.onBack,
    this.autofocus = false,
    this.focusNode,
    this.borderRadius = FocusTheme.defaultBorderRadius,
    this.autoScroll = false,
    this.scrollAlignment = 0.5,
    this.alignmentPolicy = ScrollPositionAlignmentPolicy.explicit,
    this.useComfortableZone = false,
    this.descendantsAreFocusable = true,
    this.disableScale = false,
    this.useBackgroundFocus = false,
    this.focusColor,
    this.enableLongPress = false,
    this.longPressDuration = const Duration(milliseconds: 500),
    this.onKeyEvent,
    this.semanticLabel,
    this.semanticSelected,
    this.suppressFocusGlow = false,
    this.debugLabel,
  });

  @override
  State<FocusableWrapper> createState() => _FocusableWrapperState();
}

class _FocusableWrapperState extends State<FocusableWrapper>
    with SingleTickerProviderStateMixin {
  FocusNode? _ownedNode;
  late AnimationController _scaleController;
  late Animation<double> _liftCurve;
  bool _focused = false;

  /// A pointer (an iPad trackpad or mouse) is over the control. Lights it the
  /// way focus does, without the lift; iPhone and iPad only.
  bool _hovered = false;
  Timer? _longPressTimer;
  bool _longPressFired = false;

  FocusNode get _node => widget.focusNode ??
      (_ownedNode ??= NamedFocusNode(
        debugLabel: widget.debugLabel ??
            'FocusableWrapper(${widget.semanticLabel ?? widget.child.runtimeType})',
      ));

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: FocusTheme.animationDuration,
    );
    _liftCurve = CurvedAnimation(parent: _scaleController, curve: Curves.easeOut);
  }

  /// Whether this wrapper ever lifts. Fixed by its configuration, so the
  /// [ScaleTransition] is either always in the tree or never, and a settings
  /// change never hands the child a fresh element.
  bool get _mayLift => !widget.disableScale || widget.useBackgroundFocus;

  /// How far the focused control rises.
  ///
  /// A background-focus control that turned the lift off (filter chips,
  /// artwork tiles, the Seerr controls) used to show focus by its tint and
  /// the illumination veil alone whenever no outline was drawn: colour and
  /// brightness only. Apple, HIG Color (tvOS): "Avoid using only color to
  /// indicate focus. Subtle scaling and responsive animation are the primary
  /// ways to denote interactivity when an element is in focus."
  /// https://developer.apple.com/design/human-interface-guidelines/color
  /// So when the outline is off (the household chose Automatic with no
  /// accessibility switch on, or Never), such a control takes the small
  /// compact-card lift instead (audit finding D1, 2026-09-25). With the
  /// outline on, which is the default since the owner's "Focus Outline default =
  /// Always" (2026-09-24), the ring is the second carrier and the control
  /// keeps its flat layout.
  double get _liftEnd {
    if (!widget.disableScale) return FocusTheme.scale;
    if (widget.useBackgroundFocus && !FocusTheme.outlineRequestedByViewer) {
      return FocusTheme.backgroundFocusFallbackScale;
    }
    return 1.0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduce Motion keeps the lift and drops the animation, so the controller
    // simply runs in zero time and the focused item is already up.
    _scaleController.duration = FocusTheme.durationFor(context);
  }

  @override
  void dispose() {
    _longPressTimer?.cancel();
    _scaleController.dispose();
    _ownedNode?.dispose();
    super.dispose();
  }

  void _handleFocusChange(bool hasFocus) {
    if (_focused == hasFocus) return;
    setState(() => _focused = hasFocus);
    if (hasFocus && _mayLift) {
      _scaleController.forward();
    } else {
      _scaleController.reverse();
    }
    if (hasFocus && widget.autoScroll) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollIntoView());
    }
    widget.onFocusChange?.call(hasFocus);
  }

  void _scrollIntoView() {
    if (!mounted) return;
    final ctx = context;
    final renderObject = ctx.findRenderObject();
    if (renderObject == null) return;
    final scrollable = Scrollable.maybeOf(ctx);
    if (scrollable == null) return;

    if (widget.useComfortableZone) {
      // A deferred read (a post-frame callback): either box may have left
      // the render tree since (live_render_box.dart, the A12's Home crash).
      final viewport = liveRenderBoxOf(scrollable.context);
      final item = liveRenderBox(renderObject);
      final itemOrigin = viewport == null
          ? null
          : liveLocalToGlobal(item, ancestor: viewport);
      if (viewport != null && item != null && itemOrigin != null) {
        final viewportSize = viewport.size.height;
        final itemTop = itemOrigin.dy;
        final itemBottom = itemTop + item.size.height;
        final lower = viewportSize * 0.2;
        final upper = viewportSize * 0.8;
        if (itemTop >= lower && itemBottom <= upper) return;
      }
    }

    // ONE GLIDE, RE-AIMED, NOT A FRESH ANIMATION PER PRESS. This used to be
    // Scrollable.ensureVisible with the lift's duration: a new 150 ms
    // ease-out on every focus change, thrown away and restarted by the next.
    // Holding Down on the remote repeats faster than that, so the list went
    // fast, slow, fast, slow (the owner, 2026-09-25: "the scrolling of focus on all
    // glass panels is jerky"). FocusGlide runs one spring per scrollable and
    // re-aims it from its current position and speed when focus moves again,
    // so a repeat bends the motion instead of breaking it. Reduce Motion is
    // still a jump: the row arrives instead of gliding, as before.
    FocusGlide.reveal(
      ctx,
      alignment: widget.scrollAlignment,
      alignmentPolicy: widget.alignmentPolicy,
    );
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    final override = widget.onKeyEvent?.call(node, event);
    if (override != null && override != KeyEventResult.ignored) return override;

    if (widget.enableLongPress && widget.onSelect != null) {
      if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
        _longPressFired = false;
        _longPressTimer?.cancel();
        _longPressTimer = Timer(widget.longPressDuration, () {
          // The ring left this widget inside the press (a dialog arrived, a
          // panel opened): the hold is no longer its own (F-L10).
          if (!mounted || !_node.hasFocus) return;
          _longPressFired = true;
          widget.onLongPress?.call();
        });
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent && event.logicalKey.isSelectKey) {
        _longPressTimer?.cancel();
        _longPressTimer = null;
        if (!_longPressFired) {
          widget.onSelect!();
        }
        _longPressFired = false;
        return KeyEventResult.handled;
      }
    }

    if (widget.onBack != null) {
      final r = handleBackKeyAction(event, widget.onBack!);
      if (r != KeyEventResult.ignored) return r;
    }

    final dpad = dpadKeyHandler(
      onUp: widget.onNavigateUp,
      onDown: widget.onNavigateDown,
      onLeft: widget.onNavigateLeft,
      onRight: widget.onNavigateRight,
      onSelect: (!widget.enableLongPress) ? widget.onSelect : null,
    );
    return dpad(node, event);
  }

  void _handleTap() {
    if (widget.onSelect == null) return;
    widget.onSelect!();
  }

  void _handleLongPress() {
    if (widget.onLongPress == null) return;
    widget.onLongPress!();
  }

  @override
  Widget build(BuildContext context) {
    final color = FocusTheme.resolveColor(context, widget.focusColor);
    // iPad pointer hover (.spec/the design notes section
    // 4.6): lit like focus. Only where an AdaptiveLayout governs, so never on
    // a television, where nothing below changes.
    final hoverable = AdaptiveLayout.governing(context) != null;
    // On a phone or tablet, focus shows only while a keyboard is in use
    // (FocusTheme.visible); a television always shows it.
    final lit =
        FocusTheme.visible(context, _focused) || (hoverable && _hovered);
    final decoration = widget.useBackgroundFocus
        ? FocusTheme.focusDecoration(
            isFocused: lit,
            radius: widget.borderRadius,
            backgroundColor: lit
                ? color.withValues(alpha: 0.18)
                : null,
            suppressFocusGlow: widget.suppressFocusGlow,
          )
        : FocusTheme.focusDecoration(
            isFocused: lit,
            radius: widget.borderRadius,
            color: null,
            suppressFocusGlow: widget.suppressFocusGlow,
          );

    // Keep the child inside a stable Stack whether or not it is focused, and
    // only add or remove the border overlay. Rebuilding the Stack around the
    // child on every focus change would give the child a fresh element and
    // restart things like image fade-ins each time it gains or loses focus.
    final borders = ThemeRegistry.active.borders;
    final effectiveRadius = AppColorScheme.isPixel ? 0.0 : widget.borderRadius;
    final borderWidth = FocusTheme.borderWidth;
    // No ring by default: on tvOS the lift is the focus indicator. The ring
    // comes back when the viewer or the household asks for it.
    //
    // A background-focus control used to be excluded from the ring outright,
    // which meant every FocusableButton, every EPG filter chip and the Seerr
    // controls stayed ringless even for a viewer who had turned Differentiate
    // Without Colour or Button Shapes on. An accessibility request wins over
    // the background-focus style; a theme's decorative ring still does not
    // reach these, so the default look is unchanged.
    final showOverlayBorder = lit &&
        (widget.useBackgroundFocus
            ? FocusTheme.outlineRequestedByViewer
            : FocusTheme.showOutline);
    final childWithOverlay = Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        widget.child,
        // Illumination first, under any ring. A shadow does nothing on the
        // app's black grounds; a surface that lightens is what the viewer
        // actually sees.
        ?FocusTheme.illuminationOverlay(
          isFocused: lit,
          radius: widget.borderRadius,
        ),
        if (showOverlayBorder)
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: AppRadius.circular(effectiveRadius),
                  border: Border.fromBorderSide(
                    borders.focusBorder.copyWith(
                      color: color,
                      width: borderWidth,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    Widget content = AnimatedContainer(
      duration: FocusTheme.durationFor(context),
      curve: Curves.easeOut,
      decoration: decoration,
      child: childWithOverlay,
    );

    if (_mayLift) {
      // The controller runs on focus; the lift it drives is drawn only while
      // the focus is meant to show (a phone with no keyboard in use keeps
      // the control at rest).
      final liftEnd = FocusTheme.visible(context, _focused) ? _liftEnd : 1.0;
      content = ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: liftEnd).animate(_liftCurve),
        child: content,
      );
    }

    // The wrapper is a bare [Focus] + [GestureDetector], so whatever an
    // [IconButton] or a [TextButton] would have told VoiceOver for free has to
    // be stated here. Same shape as
    // `lib/ui/widgets/player_chrome/player_control_button.dart`.
    if (widget.semanticLabel != null ||
        widget.semanticSelected != null ||
        widget.onSelect != null) {
      content = Semantics(
        button: widget.onSelect != null,
        enabled: widget.onSelect != null,
        label: widget.semanticLabel,
        selected: widget.semanticSelected,
        child: content,
      );
    }

    Widget gestures = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onSelect != null ? _handleTap : null,
      onLongPress: widget.onLongPress != null ? _handleLongPress : null,
      onSecondaryTap: widget.onLongPress != null ? _handleLongPress : null,
      child: content,
    );
    if (hoverable) {
      gestures = MouseRegion(
        cursor: widget.onSelect != null
            ? SystemMouseCursors.click
            : MouseCursor.defer,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: gestures,
      );
    }

    return Focus(
      focusNode: _node,
      autofocus: widget.autofocus,
      descendantsAreFocusable: widget.descendantsAreFocusable,
      onKeyEvent: _onKeyEvent,
      onFocusChange: _handleFocusChange,
      child: gestures,
    );
  }
}
