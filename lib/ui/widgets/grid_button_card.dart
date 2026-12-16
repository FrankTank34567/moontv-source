import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';
import '../mixins/focus_state_mixin.dart';
import 'focus/focus_lift.dart';
import 'focus/focus_theme.dart';
import 'media_card.dart';

class GridButtonCard extends StatefulWidget {
  final IconData icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final String label;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onSecondaryTap;
  final double width;
  final double height;

  /// The ring's colour when the ring is drawn. Null is the viewer's Focus
  /// Border Color.
  final Color? focusColor;

  /// The viewer's Card Focus Expansion: off keeps the card at its size while
  /// it lights.
  final bool cardFocusExpansion;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;
  final ValueChanged<bool>? onFocusChanged;
  final bool? externalIsFocused;

  /// A picture filling the card behind its glyph and label (Home's Live TV
  /// Guide tile shows what is on now; `live_tv_tile_art.dart`). With one, the
  /// glyph and label sit in a small chip at the top left, so the picture's own
  /// bottom band (a matchup's words) stays readable. Null is the plain card.
  final Widget? artwork;

  /// One line along the bottom of [artwork] (the programme's name). Null
  /// draws none, for a picture that carries its own words.
  final String? artworkCaption;

  const GridButtonCard({
    super.key,
    required this.icon,
    this.iconBuilder,
    required this.label,
    required this.onTap,
    this.onLongPress,
    this.onSecondaryTap,
    this.width = 160,
    this.height = 120,
    this.focusColor,
    this.cardFocusExpansion = true,
    this.focusNode,
    this.onKeyEvent,
    this.onFocusChanged,
    this.externalIsFocused,
    this.artwork,
    this.artworkCaption,
  });

  /// The glyph-and-label chip drawn over [artwork], for tests.
  static const artworkChipKey = ValueKey('gridButtonCard.artworkChip');

  @override
  State<GridButtonCard> createState() => _GridButtonCardState();
}

class _GridButtonCardState extends State<GridButtonCard> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final borders = ThemeRegistry.active.borders;
    final externallyDriven = widget.externalIsFocused != null;
    final hasNodeFocus = widget.focusNode?.hasFocus ?? false;
    final effectiveFocused = externallyDriven
        ? (widget.externalIsFocused! || hovered)
        : (hovered || focused || hasNodeFocus);
    // Focus is the card lift and the card's light, with the ring only when
    // FocusTheme.showOutline wants one and then in [focusColor] (the
    // viewer's Focus Border Color, from every caller) or the viewer's colour
    // by default. The card used to fill itself with the focus colour or the
    // theme's focused-button white and turn its icon and label black, an
    // inverted slab, and lift by its own 1.05 in a fixed 150 ms.
    final color = AppColorScheme.buttonNormal;
    final foregroundColor = AppColorScheme.onButtonNormal;
    final sizeScale =
        (widget.width < widget.height ? widget.width : widget.height) / 160.0;
    final visualScale = sizeScale.clamp(0.8, 1.4);
    // The label at the card's own scale, never under the Apple TV floor
    // (AppTypography.fontSize2xs is 16 there and 10 elsewhere).
    final labelSize = 14 * visualScale < AppTypography.fontSize2xs
        ? AppTypography.fontSize2xs
        : 14 * visualScale;

    final inner = GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onSecondaryTap: widget.onSecondaryTap,
      child: FocusLift(
        focused: effectiveFocused,
        card: true,
        radius: borders.cardRadius.topLeft.x,
        ringColor: widget.focusColor,
        // It lifts exactly as far as the posters beside it in the same row
        // (MediaCard.focusScale), which is what the row's gaps are sized
        // for. Card Focus Expansion off keeps it at its size while it lights.
        maxGrowth: widget.cardFocusExpansion
            ? widget.width * (MediaCard.focusScale - 1) / 2
            : 0,
        child: AnimatedContainer(
          duration: FocusTheme.durationFor(context),
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: borders.cardRadius,
            // The card's own edge stays; the ring, when it is wanted, is
            // drawn over it by the lift.
            border: Border.fromBorderSide(borders.cardBorder),
            boxShadow: effectiveFocused
                ? FocusTheme.liftShadow(card: true)
                : null,
          ),
          // A hard-edged clip of the rounded card (no save layer): the
          // picture must not paint past the corners.
          clipBehavior: widget.artwork == null ? Clip.none : Clip.antiAlias,
          child: widget.artwork != null
              ? _withArtwork(
                  widget.artwork!,
                  visualScale: visualScale,
                  labelSize: labelSize,
                )
              : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              widget.iconBuilder?.call(36 * visualScale, foregroundColor) ??
                  Icon(
                    widget.icon,
                    size: 36 * visualScale,
                    color: foregroundColor,
                  ),
              const SizedBox(height: AppSpacing.spaceSm),
              // The card is a fixed square and the label is the only part of
              // it that grows with the OS text size, so it takes what is left
              // rather than pushing the column past the square. MEASURED
              // 2026-09-13: a two-line library name at text scale 1.3 ran
              // 2.8 px past the bottom without this.
              Flexible(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    color: foregroundColor,
                    fontSize: labelSize,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: externallyDriven
          ? inner
          : Focus(
              focusNode: widget.focusNode,
              onKeyEvent: (node, event) {
                if (event is KeyDownEvent &&
                    (event.logicalKey == LogicalKeyboardKey.select ||
                        event.logicalKey == LogicalKeyboardKey.enter)) {
                  widget.onTap();
                  return KeyEventResult.handled;
                }
                return widget.onKeyEvent?.call(node, event) ??
                    KeyEventResult.ignored;
              },
              onFocusChange: (f) {
                setFocused(f);
                widget.onFocusChanged?.call(f);
              },
              child: inner,
            ),
    );
  }

  Widget _withArtwork(
    Widget artwork, {
    required double visualScale,
    required double labelSize,
  }) {
    const ink = Colors.white;
    final caption = widget.artworkCaption?.trim() ?? '';
    final pad = 8 * visualScale;
    return Stack(
      fit: StackFit.expand,
      children: [
        artwork,
        if (caption.isNotEmpty)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(pad, pad * 2, pad, pad),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xD9000000)],
                ),
              ),
              child: Text(
                caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: ink,
                  fontSize: labelSize,
                  fontWeight: FontWeight.w600,
                  height: 1.15,
                ),
              ),
            ),
          ),
        Positioned(
          left: pad,
          top: pad,
          right: pad,
          child: Align(
            alignment: Alignment.topLeft,
            child: Container(
              key: GridButtonCard.artworkChipKey,
              padding: EdgeInsets.symmetric(
                horizontal: pad,
                vertical: 4 * visualScale,
              ),
              decoration: BoxDecoration(
                color: const Color(0xB8000000),
                borderRadius: BorderRadius.circular(6 * visualScale),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  widget.iconBuilder?.call(20 * visualScale, ink) ??
                      Icon(widget.icon, size: 20 * visualScale, color: ink),
                  SizedBox(width: 6 * visualScale),
                  Flexible(
                    child: Text(
                      widget.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: ink,
                        fontSize: labelSize,
                        fontWeight: FontWeight.w600,
                        height: 1.1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
