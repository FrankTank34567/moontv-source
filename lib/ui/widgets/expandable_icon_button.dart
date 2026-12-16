import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'unread_badge.dart';

import '../../preference/user_preferences.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/focus/input_mode_tracker.dart';
import '../../util/platform_detection.dart';
import '../../util/system_motion.dart';
import 'focus/focus_lift.dart';
import 'focus/focus_theme.dart';
import 'nav_pill_metrics.dart';
import '../../util/focus/named_focus_node.dart';

const _kExpandDuration = Duration(milliseconds: 150);
const _kEnsureVisibleDuration = Duration(milliseconds: 200);
const _kHoverDelay = Duration(milliseconds: 150);
const _kSpacing = 10.0;

class ExpandableIconButton extends StatefulWidget {
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final String label;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;
  final ValueChanged<bool>? onFocusChanged;
  final Color? baseColor;

  /// Unread count drawn as a small red circle on the icon. Zero draws nothing.
  final int badgeCount;

  /// When true, the label stays visible even when unfocused/unhovered instead
  /// of collapsing to an icon-only button. Drives the "always expand navbar
  /// labels" preference.
  final bool forceExpanded;

  /// Handed straight to the button's own [Focus], so the ring lands on the
  /// node that draws it and that runs the Select handler. A caller that wraps
  /// this button in a Focus of its own with `autofocus: true` instead gets a
  /// button that draws unfocused and whose Select goes to whatever is behind
  /// it (measured on the top menu, 2026-09-19).
  final bool autofocus;

  /// Whether this entry is the screen on show, said to VoiceOver as
  /// "selected". Null for an entry that is an action rather than a place
  /// (Shuffle, the avatar), which is never selected.
  final bool? selected;

  const ExpandableIconButton({
    super.key,
    this.icon,
    this.iconBuilder,
    required this.label,
    required this.onPressed,
    this.onLongPress,
    this.focusNode,
    this.onKeyEvent,
    this.onFocusChanged,
    this.baseColor,
    this.badgeCount = 0,
    this.forceExpanded = false,
    this.autofocus = false,
    this.selected,
  });

  @override
  State<ExpandableIconButton> createState() => _ExpandableIconButtonState();
}

class _ExpandableIconButtonState extends State<ExpandableIconButton> {
  final _prefs = GetIt.instance<UserPreferences>();
  late final FocusNode _focusNode;
  bool _isFocused = false;
  bool _isHovered = false;
  Timer? _hoverTimer;
  Timer? _longPressTimer;
  bool _longPressTriggered = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ??
        NamedFocusNode(debugLabel: 'ExpandableIconButton(${widget.label})');
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _hoverTimer?.cancel();
    _longPressTimer?.cancel();
    _focusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!mounted) return;
    final hasFocus = _focusNode.hasFocus;
    final hoverChanged = !hasFocus && _isHovered;
    if (hasFocus == _isFocused && !hoverChanged) return;
    setState(() {
      _isFocused = hasFocus;
      if (hoverChanged) _isHovered = false;
    });
    if (hasFocus) _ensureVisible();
    widget.onFocusChanged?.call(hasFocus);
  }

  // Keep the focused item on screen inside a horizontally-scrolling navbar.
  // Runs after the frame so the expand animation's new width is measured first.
  // A no-op when there is no enclosing Scrollable.
  void _ensureVisible() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_focusNode.hasFocus) return;
      // Scrolling a box into view needs it laid out first, and focus can land
      // here a frame before that happens.
      final renderObject = context.findRenderObject();
      if (renderObject is! RenderBox ||
          !renderObject.attached ||
          !renderObject.hasSize) {
        return;
      }
      // Under Reduce Motion the row arrives in one frame rather than
      // gliding.
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: systemReduceMotion(context)
            ? Duration.zero
            : _kEnsureVisibleDuration,
        curve: Curves.easeOut,
      );
    });
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    final delegated = widget.onKeyEvent?.call(node, event);
    if (delegated != null && delegated != KeyEventResult.ignored) {
      return delegated;
    }

    if (widget.onLongPress != null &&
        event is KeyDownEvent &&
        event.logicalKey.isContextMenuKey) {
      widget.onLongPress!();
      return KeyEventResult.handled;
    }

    if (widget.onLongPress != null && event.logicalKey.isSelectKey) {
      if (event is KeyDownEvent) {
        _longPressTriggered = false;
        _longPressTimer?.cancel();
        _longPressTimer = Timer(const Duration(milliseconds: 450), () {
          if (!mounted || !_focusNode.hasFocus) return;
          _longPressTriggered = true;
          widget.onLongPress?.call();
        });
        return KeyEventResult.handled;
      }

      if (event is KeyUpEvent) {
        _longPressTimer?.cancel();
        _longPressTimer = null;
        final triggered = _longPressTriggered;
        _longPressTriggered = false;
        if (!triggered) {
          widget.onPressed();
        }
        return KeyEventResult.handled;
      }
    }

    if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
      widget.onPressed();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = PlatformDetection.useMobileUi;
    final isTV = PlatformDetection.isTV;
    final desktopScale = _prefs.get(UserPreferences.desktopUiScale).scaleFactor;
    final btnSize = (isMobile ? 40.0 : (isTV ? 44.0 : 56.0)) * desktopScale;
    final iconSize = (isMobile ? 22.0 : (isTV ? 24.0 : 30.0)) * desktopScale;
    // The viewer's own Focus Border Color, the same value viewerFocusColor()
    // reads.
    final focusColor = Color(_prefs.get(UserPreferences.focusColor).colorValue);

    // Gate focus visuals to keyboard/D-pad input
    final focusVisible = InputModeTracker.showFocusVisuals(context, _isFocused);
    final hoverActive = _isHovered && !isTV;
    // A television or a desktop driven by keys: the tvOS treatment, lift and
    // illumination with the ring only when it is wanted. This used to fill
    // the button solid white and turn its glyph and label black, with no
    // lift, which is not how focus reads anywhere else in the app.
    final leanbackFocused = focusVisible && !isMobile;
    final isExpanded = widget.forceExpanded || focusVisible || hoverActive;
    final effectiveBorderRadius = !isMobile ? 36.0 : (btnSize / 2);
    final baseColor = widget.baseColor ?? AppColorScheme.onSurface.withValues(alpha: 0.6);
    final useBaseForFocus = widget.baseColor != null;
    final reduceMotion = systemReduceMotion(context);

    final Color bgColor;
    final Color fgColor;
    if (leanbackFocused) {
      // Lit, not inverted: the glyph and label come up to full strength in
      // their own colour and the illumination does the rest.
      bgColor = Colors.transparent;
      fgColor = useBaseForFocus
          ? baseColor.withValues(alpha: 1)
          : AppColorScheme.onSurface;
    } else if (focusVisible || hoverActive) {
      bgColor = focusColor.withValues(alpha: 0.18);
      fgColor = useBaseForFocus ? baseColor : focusColor;
    } else {
      bgColor = Colors.transparent;
      fgColor = baseColor;
    }

    Widget button = AnimatedContainer(
      duration: reduceMotion ? Duration.zero : _kExpandDuration,
      curve: Curves.easeOut,
      height: isMobile ? btnSize : null,
      constraints: BoxConstraints(
        minWidth: btnSize,
        maxWidth: isExpanded ? NavPillMetrics.entryMaxWidth : btnSize,
      ),
      decoration: isMobile
          ? FocusTheme.focusDecoration(
              isFocused: focusVisible,
              radius: effectiveBorderRadius,
              color: focusColor,
              backgroundColor: bgColor,
            )
          : BoxDecoration(
              color: bgColor,
              borderRadius: AppRadius.circular(effectiveBorderRadius),
            ),
      padding: EdgeInsets.symmetric(
        horizontal: isExpanded ? (isMobile ? 18 : 24) : 0,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          UnreadBadge(
            count: widget.badgeCount,
            child:
                widget.iconBuilder?.call(iconSize, fgColor) ??
                Icon(widget.icon, size: iconSize, color: fgColor),
          ),
          if (isExpanded) ...[
            const SizedBox(width: _kSpacing),
            Flexible(
              child: Text(
                widget.label,
                style: TextStyle(
                  color: fgColor,
                  // 16 on a television: the floor for anything read from
                  // the sofa (AppTypography.appleTvMinimum).
                  fontSize: isMobile
                      ? 14
                      : (isTV ? AppTypography.fontSizeMd : 16),
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ],
      ),
    );
    if (!isMobile) {
      button = FocusLift(
        focused: leanbackFocused,
        radius: effectiveBorderRadius,
        ringColor: focusColor,
        child: button,
      );
    }

    final hoverEnabled = !isTV;
    return MouseRegion(
      onEnter: hoverEnabled
          ? (_) {
              _hoverTimer?.cancel();
              _hoverTimer = Timer(_kHoverDelay, () {
                if (mounted) setState(() => _isHovered = true);
              });
            }
          : null,
      onExit: hoverEnabled
          ? (_) {
              _hoverTimer?.cancel();
              if (mounted && _isHovered) setState(() => _isHovered = false);
            }
          : null,
      child: Focus(
        focusNode: _focusNode,
        autofocus: widget.autofocus,
        onKeyEvent: _onKeyEvent,
        // The entry's name for VoiceOver and Voice Control, whether or not
        // the label is drawn. Collapsed, the pill draws only the glyph, so
        // the top menu was a row of unnamed buttons (HIG audit 2026-10-05
        // H2; HIG VoiceOver, "Provide alternative labels for all key
        // interface elements"). The glyph and the drawn label are left out
        // so the name is read once; the press is carried here because
        // leaving the children out leaves out the gesture's own action.
        child: Semantics(
          button: true,
          selected: widget.selected,
          label: widget.label,
          // The unread count the badge draws, which is left out with the
          // glyph it sits on.
          value: widget.badgeCount > 0 ? '${widget.badgeCount}' : null,
          onTap: widget.onPressed,
          onLongPress: widget.onLongPress,
          excludeSemantics: true,
          child: GestureDetector(
            onTap: widget.onPressed,
            onLongPress: widget.onLongPress,
            child: button,
          ),
        ),
      ),
    );
  }
}
