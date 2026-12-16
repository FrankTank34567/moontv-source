import '../../../../widgets/offline_aware_image.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../widgets/focus/focusable_wrapper.dart';
import '../../../../widgets/seerr/seerr_status_dot.dart';

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV).
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// The shade under a season card's words, in the theme's scrim colour (it
/// was a fixed black), deepened under Increase Contrast so the words stand
/// off the artwork. It stays a shade under Reduce Transparency: the artwork
/// is the card, not a surface behind one.
@visibleForTesting
List<Color> seasonCardShade() {
  final scrim = AppColorScheme.scrim;
  final bottom = GlassSettings.highContrast ? 0.95 : 0.85;
  final middle = GlassSettings.highContrast ? 0.45 : 0.2;
  return [
    scrim.withValues(alpha: 0),
    scrim.withValues(alpha: middle),
    scrim.withValues(alpha: bottom),
  ];
}

/// Glassy season card with a subtle background image, title, episode count and a
/// chevron. Purely presentational and theme-tokenized; the host resolves the
/// image URL and strings.
class SeasonCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? imageUrl;
  final bool isFallbackImage;
  final bool landscape;
  final bool isNextUp;
  final VoidCallback onTap;
  final FocusNode? focusNode;

  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateRight;

  /// Optional explicit size; when null the card falls back to fixed
  /// landscape/portrait defaults.
  final double? width;
  final double? height;

  /// Scroll the card into view when it gains focus (used in the grid layout so
  /// d-pad can reach rows below the fold).
  final bool autoScroll;

  /// Seerr's status for this season, when Seerr has one.
  final int? seerrStatus;

  const SeasonCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.isFallbackImage,
    required this.landscape,
    required this.onTap,
    this.isNextUp = false,
    this.focusNode,
    this.onNavigateUp,
    this.onNavigateRight,
    this.width,
    this.height,
    this.autoScroll = false,
    this.seerrStatus,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final radius = JellyfinTokens.shapes.mediumRadius;
    final cardWidth = width ?? (landscape ? 130.0 : 90.0);
    final cardHeight = height ?? (landscape ? 195.0 : 135.0);
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;

    return FocusableWrapper(
      focusNode: focusNode,
      onSelect: onTap,
      borderRadius: radius.topLeft.x,
      autoScroll: autoScroll,
      scrollAlignment: 0.5,
      onNavigateUp: onNavigateUp,
      onNavigateRight: onNavigateRight,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(
            borderRadius: radius,
            color: AppColorScheme.surface.withValues(alpha: 0.35),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Under the artwork on purpose. A poster painted with
              // BoxFit.cover fills the card and hides this, so a card whose
              // artwork arrives looks exactly as it did. Anything that stops
              // one arriving -- a slow link, an image the server will not
              // serve, the frames before the first byte -- used to leave the
              // card empty: the title below is drawn only in the fallback
              // case, the error widget draws nothing, and the season name in
              // the grid sits outside the card. What the viewer got was a
              // card-shaped hole. Now the season is named inside its own card
              // whatever the artwork does.
              if (imageUrl != null && imageUrl!.isNotEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              if (imageUrl != null && imageUrl!.isNotEmpty)
                OfflineAwareImage(
                  imageUrl: imageUrl!,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) =>
                      const SizedBox.shrink(),
                ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: seasonCardShade(),
                      stops: const [0.0, 0.4, 1.0],
                    ),
                  ),
                ),
              ),
              if (SeerrMediaStatus.hasDot(seerrStatus))
                Positioned(
                  top: 6,
                  left: 6,
                  child: SeerrStatusDot(status: seerrStatus, size: 18),
                ),
              Positioned(
                left: 8,
                right: 8,
                bottom: 8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isFallbackImage) ...[
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelLarge?.copyWith(
                          color: AppColorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: _typeAtFloor(11),
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    // Empty when the host has no count to state. An empty
                    // string here used to be impossible, because the host
                    // always had a number; it now withholds one rather than
                    // claim zero, and a blank line in the corner of the card
                    // is not a thing to paint.
                    if (subtitle.isNotEmpty)
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.85,
                            ),
                            fontWeight: FontWeight.w500,
                            fontSize: _typeAtFloor(9),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      // Marks the season the viewer is up to, not focus;
                      // focus is the wrapper's lift, light and gated ring.
                      border: isNextUp
                          ? Border.fromBorderSide(
                              ThemeRegistry.active.borders.focusBorder.copyWith(
                                // The theme's own cyan under Neon Pulse (it
                                // was a literal beside it).
                                color: isNeon
                                    ? AppColorScheme.onSurface
                                    : AppColorScheme.accent.withValues(
                                        alpha: 0.7,
                                      ),
                                width: 1.5,
                              ),
                            )
                          : Border.all(
                              color: AppColorScheme.onSurface.withValues(alpha: 0.12),
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
