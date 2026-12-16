import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../preference/user_preferences.dart';
import 'bounded_network_image.dart';
import 'focus/focus_lift.dart';
import 'marquee_text.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/focus/key_event_utils.dart';
import '../mixins/focus_state_mixin.dart';

class GenreCardData {
  final String id;
  final String name;
  int itemCount;
  String? imageUrl;
  String? backdropUrl;
  bool isGenreFallback;

  GenreCardData({
    required this.id,
    required this.name,
    required this.itemCount,
    this.imageUrl,
    this.backdropUrl,
    this.isGenreFallback = false,
  });
}

class GenreGridCard extends StatefulWidget {
  final GenreCardData genre;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onHover;
  final bool centerTitle;

  /// The ring colour when the ring is drawn. Null, which is what every
  /// caller passes, is the viewer's Focus Border Color.
  final Color? focusColor;

  /// The viewer's Card Focus Expansion setting: off keeps the card at its
  /// own size while it lights up.
  final bool cardFocusExpansion;

  const GenreGridCard({
    super.key,
    required this.genre,
    required this.onTap,
    this.onLongPress,
    this.onHover,
    this.centerTitle = false,
    this.focusColor,
    this.cardFocusExpansion = true,
  });

  @override
  State<GenreGridCard> createState() => _GenreGridCardState();
}

class _GenreGridCardState extends State<GenreGridCard> with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  @override
  void dispose() {
    _selectKeyHandler.dispose();
    super.dispose();
  }

  /// A type size at the viewer's UI scale, never under the Apple TV floor
  /// (AppTypography.fontSize2xs is 16 there).
  static double _type(double size, double scale) {
    final scaled = size * scale;
    return scaled < AppTypography.fontSize2xs
        ? AppTypography.fontSize2xs
        : scaled;
  }

  @override
  Widget build(BuildContext context) {
    final borders = ThemeRegistry.active.borders;
    final cardRadius = borders.cardRadius.topLeft.x;
    final showMarquee = hovered || focused;
    final imageUrl = widget.genre.imageUrl ?? widget.genre.backdropUrl;
    final desktopScale = GetIt.instance<UserPreferences>()
        .get(UserPreferences.desktopUiScale)
        .scaleFactor;
    final titleStyle = TextStyle(
      fontSize: _type(widget.centerTitle ? 15 : AppTypography.fontSizeMd,
          desktopScale),
      fontWeight: FontWeight.w600,
      height: 1.08,
      color: AppColorScheme.onSurface,
    );
    final subtitleStyle = TextStyle(
      fontSize: _type(AppTypography.fontSizeXs, desktopScale),
      height: 1.0,
      color: AppColorScheme.onSurface.withAlpha(178),
    );
    final countLabel = AppLocalizations.of(
      context,
    ).itemCountLabel(widget.genre.itemCount);
    final titleMaxLines = widget.centerTitle ? 2 : 1;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setHovered(true);
        widget.onHover?.call(true);
      },
      onExit: (_) {
        setHovered(false);
        widget.onHover?.call(false);
      },
      child: Focus(
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          if (widget.onLongPress != null) {
            final handlerResult = _selectKeyHandler.handleKeyEvent(
              event,
              onTap: widget.onTap,
              onLongPress: () => widget.onLongPress?.call(),
            );
            if (handlerResult != KeyEventResult.ignored) {
              return handlerResult;
            }
          } else if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          onLongPressStart: widget.onLongPress != null
              ? (_) => widget.onLongPress?.call()
              : null,
          onSecondaryTap: widget.onLongPress,
          // Focus is the card lift and the card's gentler light, with the
          // ring only when it is wanted and in the viewer's Focus Border
          // Color. It used to be the card's own 1.05 at a fixed 150 ms, an
          // accent glow, and a ring in the theme's colour on every focus.
          // Card Focus Expansion off keeps the card at its own size.
          child: FocusLift(
            focused: showFocusBorder,
            card: true,
            radius: cardRadius,
            ringColor: widget.focusColor,
            maxGrowth: widget.cardFocusExpansion ? null : 0,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // A theme whose glow is its identity (Neon Pulse) keeps it.
                if (showFocusBorder && borders.focusGlow.isNotEmpty)
                  Positioned(
                    top: -1.0,
                    bottom: -1.0,
                    left: -1.0,
                    right: -1.0,
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: borders.cardRadius + AppRadius.circular(1.0),
                          boxShadow: borders.focusGlow,
                        ),
                      ),
                    ),
                  ),
                ClipRRect(
                  borderRadius: borders.cardRadius,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (imageUrl != null)
                        BoundedNetworkImage(
                          imageUrl: imageUrl,
                          fadeInDuration: const Duration(milliseconds: 200),
                          errorBuilder: (_, _, _) => Container(
                            color: AppColorScheme.surface.withValues(alpha: 0.35),
                          ),
                        )
                      else
                        Container(
                          color: AppColorScheme.surface.withValues(alpha: 0.35),
                        ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColorScheme.scrim.withAlpha(165),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 12 * desktopScale,
                        right: 12 * desktopScale,
                        bottom: 8 * desktopScale,
                        child: Column(
                          crossAxisAlignment: widget.centerTitle
                              ? CrossAxisAlignment.center
                              : CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            showMarquee
                                ? MarqueeText(
                                    text: widget.genre.name,
                                    style: titleStyle,
                                  )
                                : Text(
                                    widget.genre.name,
                                    maxLines: titleMaxLines,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: widget.centerTitle
                                        ? TextAlign.center
                                        : TextAlign.start,
                                    style: titleStyle,
                                  ),
                            if (widget.genre.itemCount > 0) ...[
                              const SizedBox(height: 2),
                              showMarquee
                                  ? MarqueeText(
                                      text: countLabel,
                                      style: subtitleStyle,
                                    )
                                  : Text(
                                      countLabel,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: subtitleStyle,
                                    ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
