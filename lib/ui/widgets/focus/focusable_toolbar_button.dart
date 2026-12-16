import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'focus_lift.dart';
import 'focus_theme.dart';
import 'viewer_focus_color.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../mixins/focus_state_mixin.dart';

enum ToolbarButtonVariant {
  /// Bare at rest, the glyph a little dimmed ([FocusableToolbarButton
  /// .unfocusedIconAlpha]). Focus lifts and lights it and brings the glyph
  /// to full strength in its own colour.
  ///
  /// The name is historical: this used to fill the button solid white and
  /// turn the glyph black, the inverted slab rule R4 replaced app wide with
  /// lift and illumination. Kept so call sites do not change.
  invert,

  /// A faint translucent fill at rest that strengthens on focus, glyph at
  /// full strength throughout. Focus lifts and lights it as well.
  translucent,
}

/// Square icon button that participates in dpad focus traversal and
/// activates on select/enter key events. Replaces several near-identical
/// screen-private toolbar buttons: the back button on every screen and the
/// browse headers (library, favourites, all genres, library genres).
///
/// Focus is the app's one focus language ([FocusLift]): the button lifts by
/// [FocusTheme.scale] and lights, with the ring only when
/// [FocusTheme.showOutline] asks for it (Increase Contrast, Button Shapes,
/// Differentiate Without Colour, the Focus Outline setting, or a theme whose
/// ring is its identity), in the viewer's Focus Border Color. Under Reduce
/// Motion the lift arrives in one frame; that is read at use through
/// [FocusTheme.durationFor], which reads the tvOS reduceMotion bit.
class FocusableToolbarButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  final double size;
  final double iconSize;
  final ToolbarButtonVariant variant;
  /// Ring colour when the outline is showing. Null is the viewer's Focus
  /// Border Color ([viewerFocusColor]).
  final Color? accentColor;
  /// Alpha applied to the unfocused icon color in the [invert] variant.
  final int unfocusedIconAlpha;

  /// No longer changes anything; kept so call sites do not change.
  ///
  /// It was a private scale for the music header's translucent buttons. Every
  /// focused button now lifts by [FocusTheme.scale] through [FocusLift], the
  /// same as every other control, and a second scale on top would lift these
  /// twice.
  final double scaleOnFocus;
  final FocusNode? focusNode;

  /// Where Up goes from this button, and WHETHER IT WENT.
  ///
  /// Return false when there was nowhere to send the ring. The press is then
  /// left for whatever sits above this widget to answer, and on a TV screen
  /// that is [TopMenuSurface], which brings the main menu down on exactly the
  /// Up that has run out of road.
  ///
  /// A handler that claimed the press either way is half of how the owner's *"when
  /// in a library view, there's no way to get at the top menu pill"* happened:
  /// the toolbar swallowed Up whether or not the row it aims at was there to
  /// take it.
  final ValueGetter<bool>? onUpKey;

  const FocusableToolbarButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.size = 42,
    this.iconSize = 24,
    this.variant = ToolbarButtonVariant.invert,
    this.accentColor,
    this.unfocusedIconAlpha = 179,
    this.scaleOnFocus = 1.0,
    this.focusNode,
    this.onUpKey,
  });

  @override
  State<FocusableToolbarButton> createState() => _FocusableToolbarButtonState();
}

class _FocusableToolbarButtonState extends State<FocusableToolbarButton>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final active = showFocusBorder;
    // The shared lift timing, which Reduce Motion collapses to zero. These
    // were a fixed 150 ms and 120 ms, so the back button on every screen
    // still animated for a viewer who had asked it not to.
    final duration = FocusTheme.durationFor(context);

    // Lift and light, with the ring only when it is wanted and in the
    // viewer's colour. This used to be a solid white fill with a black glyph
    // and a lift shadow, and the ring (when shown) in the theme's colour
    // under Neon Pulse.
    final Widget content = FocusLift(
      focused: active,
      radius: _radius,
      ringColor: widget.accentColor,
      child: AnimatedContainer(
        duration: duration,
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: _backgroundColor(),
          borderRadius: AppRadius.circular(_radius),
        ),
        child: Icon(
          widget.icon,
          size: widget.iconSize,
          color: _iconColor(),
        ),
      ),
    );

    Widget core = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (f) => setFocused(f),
        onKeyEvent: (_, event) {
          if (event.isActionable && event.logicalKey.isUpKey) {
            final onUpKey = widget.onUpKey;
            // Ignored, not handled, when the callback had nowhere to go: a
            // press that moves nothing and stops nothing else from happening
            // is the dead remote.
            if (onUpKey != null && onUpKey()) return KeyEventResult.handled;
            return KeyEventResult.ignored;
          }
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(onTap: widget.onTap, child: content),
      ),
    );

    if (widget.tooltip != null) {
      core = Tooltip(message: widget.tooltip!, child: core);
    }
    return core;
  }

  static const double _radius = 6;

  Color _backgroundColor() {
    switch (widget.variant) {
      case ToolbarButtonVariant.invert:
        return Colors.transparent;
      case ToolbarButtonVariant.translucent:
        return AppColorScheme.onSurface.withAlpha(showFocusBorder ? 36 : 20);
    }
  }

  Color _iconColor() {
    switch (widget.variant) {
      case ToolbarButtonVariant.invert:
        return showFocusBorder
            ? AppColorScheme.onSurface
            : AppColorScheme.onSurface.withAlpha(widget.unfocusedIconAlpha);
      case ToolbarButtonVariant.translucent:
        return AppColorScheme.onSurface;
    }
  }
}
