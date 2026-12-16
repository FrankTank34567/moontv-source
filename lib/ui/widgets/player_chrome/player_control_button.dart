import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../adaptive/adaptive_glass.dart';
import '../adaptive/sf_symbol.dart';
import '../focus/focus_lift.dart';
import 'player_chrome_constants.dart';
import 'player_touch_button.dart';
import '../../../util/focus/named_focus_node.dart';

/// One control in a player's control row, drawn identically wherever it
/// appears: the live player and the recordings/movies player.
///
/// This widget owns **presentation only** -- size, the resting container, the
/// single focus state, the animation, and how a label reaches a viewer who
/// has no mouse. It never decides which controls a row contains or what
/// pressing one does; each screen passes its own set and its own callbacks.
///
/// A control is visible against the video whether or not it has focus
/// (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.4 draws every control as a filled
/// chip). The chip is glass (glass batch W1-M): the zero-blur sheen pane,
/// `adaptiveGlass(overVideo: true)`, because it sits over the picture and a
/// real blur over the video waits for the on-TV check (decision R3). That
/// pane is near-opaque under Reduce Transparency and carries the high
/// contrast scrim under Increase Contrast; where the glass look is off it is
/// the flat chip it always was, in the theme's text colour, and solid theme
/// surface under Reduce Transparency.
///
/// Focus is the app's one focus language ([FocusLift]): the chip lifts and
/// lights, and the ring appears only when the viewer asked for one (Increase
/// Contrast, Button Shapes, Differentiate Without Colour, the outline
/// setting, or a theme whose ring is its identity), in the viewer's Focus
/// Border Color. It used to be an accent fill and a double-width ring in the
/// theme's colour on every focus, over a fixed 140 ms. Lift and light are two
/// carriers, so focus is never colour alone (TIVO-DESIGN-PRINCIPLES.md §5).
/// Under Reduce Motion the lift arrives in one frame, and so does the scroll
/// that brings a control into view.
///
/// ### Focus traversal
/// The two player screens drive D-pad focus in completely different ways and
/// this widget must not impose either:
///  - the live player keeps an explicit `_osdFocusOrder` list and moves along
///    it from its own root key handler, so it leaves [traverseWithArrows]
///    false and Left/Right fall through untouched;
///  - the recordings player relies on the enclosing [FocusScope] plus a
///    reading-order traversal policy, so it sets [traverseWithArrows] true
///    and stops the end of a row with [onRightBoundary].
///
/// Select/Enter is the one key handled here, because it means the same thing
/// on both screens.
class PlayerControlButton extends StatefulWidget {
  /// Supplied when the host screen needs to move focus here by name.
  final FocusNode? focusNode;

  final VoidCallback? onPressed;

  /// Shown as a Material tooltip where there is a pointer, and drawn above
  /// the button while it has focus where there is not -- a remote never
  /// hovers, so a tooltip alone would never appear on a TV.
  final String? tooltip;

  /// The icon or short text the button carries.
  final Widget child;

  /// Width and height of the circular target.
  final double extent;

  /// Let Left/Right walk the enclosing focus scope. False for screens that
  /// own their own focus order.
  final bool traverseWithArrows;

  /// Called instead of moving focus when Right is pressed on the last
  /// control of a row, so focus cannot walk out of the row into the overlay
  /// above it. Only consulted when [traverseWithArrows] is true.
  final VoidCallback? onRightBoundary;

  /// Keep the button on screen when it takes focus inside a scroller.
  /// Harmless when there is no [Scrollable] ancestor.
  final bool ensureVisibleOnFocus;

  const PlayerControlButton({
    super.key,
    required this.child,
    this.focusNode,
    this.onPressed,
    this.tooltip,
    this.extent = PlayerChromeConstants.controlExtentCompact,
    this.traverseWithArrows = false,
    this.onRightBoundary,
    this.ensureVisibleOnFocus = true,
  });

  /// The chip's fill where the glass look is off, and the base the sheen is
  /// built from where it is on: the theme's text colour at the resting
  /// depth, or the theme's surface, solid, under Reduce Transparency.
  static Color restingFill() => GlassSettings.reduceTransparency
      ? AppColorScheme.surface
      : AppColorScheme.onSurface.withValues(
          alpha: PlayerChromeConstants.controlRestingFillAlpha,
        );

  @override
  State<PlayerControlButton> createState() => _PlayerControlButtonState();
}

class _PlayerControlButtonState extends State<PlayerControlButton> {
  late FocusNode _node;
  bool _ownsNode = false;
  bool _focused = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _attach(widget.focusNode);
  }

  @override
  void didUpdateWidget(covariant PlayerControlButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == widget.focusNode) return;
    _detach();
    _attach(widget.focusNode);
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  void _attach(FocusNode? node) {
    if (node != null) {
      _node = node;
      _ownsNode = false;
    } else {
      _node = NamedFocusNode(debugLabel: 'PlayerControlButton');
      _ownsNode = true;
    }
    _node.addListener(_onFocusChanged);
  }

  void _detach() {
    _node.removeListener(_onFocusChanged);
    if (_ownsNode) _node.dispose();
    _ownsNode = false;
  }

  void _onFocusChanged() {
    if (!mounted) return;
    final hasFocus = _node.hasFocus;
    if (_focused != hasFocus) setState(() => _focused = hasFocus);
    if (!hasFocus || !widget.ensureVisibleOnFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_node.hasFocus) return;
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        // Read at use: tvOS does not put Reduce Motion in MediaQuery.
        duration: systemReduceMotion(context)
            ? Duration.zero
            : const Duration(milliseconds: 120),
        curve: Curves.easeOut,
      );
    });
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    final isPress = event is KeyDownEvent || event is KeyRepeatEvent;
    if (widget.traverseWithArrows && isPress) {
      if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        final moved = FocusScope.of(context).previousFocus();
        return moved ? KeyEventResult.handled : KeyEventResult.ignored;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
        final onBoundary = widget.onRightBoundary;
        if (onBoundary != null) {
          onBoundary();
          return KeyEventResult.handled;
        }
        final moved = FocusScope.of(context).nextFocus();
        return moved ? KeyEventResult.handled : KeyEventResult.ignored;
      }
    }
    final onPressed = widget.onPressed;
    if (onPressed != null &&
        event is KeyDownEvent &&
        (event.logicalKey == LogicalKeyboardKey.select ||
            event.logicalKey == LogicalKeyboardKey.enter)) {
      onPressed();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// The chip's corner: round, or square under the Pixel theme, whose look
  /// is square corners everywhere.
  double get _radius => AppColorScheme.isPixel ? 0 : widget.extent / 2;

  @override
  Widget build(BuildContext context) {
    final highlighted = _focused || _hovered;
    final radius = _radius;

    Widget button = Focus(
      focusNode: _node,
      onKeyEvent: _onKeyEvent,
      child: FocusLift(
        focused: highlighted,
        radius: radius,
        child: SizedBox(
          width: widget.extent,
          height: widget.extent,
          child: adaptiveGlass(
            context: context,
            overVideo: true,
            cornerRadius: radius,
            fallbackColor: PlayerControlButton.restingFill(),
            child: Center(child: widget.child),
          ),
        ),
      ),
    );

    // The button is a bare [Focus] + [GestureDetector] rather than an
    // [IconButton], so the semantics an icon button would have given it for
    // free have to be stated.
    button = Semantics(
      button: widget.onPressed != null,
      enabled: widget.onPressed != null,
      label: widget.tooltip,
      child: button,
    );

    if (widget.onPressed != null) {
      button = MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (mounted && !_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (mounted && _hovered) setState(() => _hovered = false);
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: button,
        ),
      );
    }

    final tooltip = widget.tooltip;
    if (tooltip == null || tooltip.isEmpty) return button;

    // Where there is a pointer, the platform tooltip is the right answer.
    if (!PlatformDetection.isTV) {
      return Tooltip(message: tooltip, child: button);
    }
    if (!_focused) return button;

    // Where there is not, the label has to come with focus or never at all.
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        button,
        Positioned(
          bottom: widget.extent + 8,
          child: IgnorePointer(
            // A small reinforced sheen pane over the picture, in the
            // theme's words, instead of a fixed 78% black box.
            child: adaptiveGlass(
              context: context,
              overVideo: true,
              reinforced: true,
              cornerRadius: AppColorScheme.isPixel ? 0 : 8,
              fallbackColor: GlassSettings.reduceTransparency
                  ? AppColorScheme.surface
                  : AppColorScheme.surface.withValues(alpha: 0.9),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Text(
                  tooltip,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSizeXs,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A bare icon button over the picture (the players' Back and Lock) that
/// VoiceOver names whether or not a tooltip is shown.
///
/// HIG audit 2026-10-05, H7: on the iPhone and iPad the players' Back and
/// Lock were `IconButton`s whose tooltip is left out off desktop (a long
/// press tooltip is not how a phone names things) and whose icon had no
/// label, so VoiceOver read "button" and nothing else. HIG VoiceOver:
/// "Provide alternative labels for all key interface elements".
///
/// Where [tooltip] is given it is the name, as an `IconButton` would make it;
/// where it is not, [label] is, merged into the button's own node so the
/// name, the button trait and the tap are one element.
class PlayerChromeIconButton extends StatelessWidget {
  const PlayerChromeIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.tooltip,
  });

  final Widget icon;
  final String label;
  final VoidCallback onPressed;
  final String? tooltip;

  /// On iPhone and iPad the bar's buttons are the player's one button
  /// ([PlayerTouchButton], round 12: "make sure the design style is the same
  /// for all controls"), the glass circle the transport and toolbar use.
  /// Android and the desktops keep the bare icon button.
  static bool get usesTouchStyle =>
      PlatformDetection.isIOS && !PlatformDetection.isTV;

  @override
  Widget build(BuildContext context) {
    if (usesTouchStyle) {
      final data = switch (icon) {
        AdaptiveIcon(icon: final d) => d,
        Icon(icon: final d?) => d,
        _ => null,
      };
      return PlayerTouchButton(
        label: tooltip == null || tooltip!.isEmpty ? label : tooltip!,
        icon: data,
        glyph: data == null ? icon : null,
        onPressed: onPressed,
      );
    }
    final button = IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: icon,
    );
    if (tooltip != null && tooltip!.isNotEmpty) return button;
    return MergeSemantics(
      child: Semantics(label: label, child: button),
    );
  }
}

/// The words on the speed control ("1x", "1.25x"), whole at every text size.
///
/// HIG audit 2026-10-05, H4: at AX5 the round 48 pt chip cut "1.0x" to "1.".
/// The chip does not grow, like the icon chips beside it, so at the
/// accessibility sizes the words shrink to fit it instead of being cut; the
/// spoken name is the control's tooltip ("Playback speed"), not these.
class PlayerSpeedLabel extends StatelessWidget {
  const PlayerSpeedLabel({
    super.key,
    required this.label,
    required this.fontSize,
  });

  final String label;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceXs),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          label,
          maxLines: 1,
          softWrap: false,
          style: TextStyle(color: AppColorScheme.onSurface, fontSize: fontSize),
        ),
      ),
    );
  }
}
