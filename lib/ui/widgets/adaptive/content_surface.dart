import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'adaptive_glass.dart';

/// Content-layer surfaces on the Liquid Glass look (decisions D2 and D3,
/// the owner, 2026-09-26; `.spec/LIQUID-GLASS-2026-09-26.md` section 8).
///
/// Apple: Liquid Glass "forms a distinct functional layer for controls and
/// navigation elements ... that floats above the content layer", and "Don't
/// use Liquid Glass in the content layer." A search result, an episode
/// card, a programme card or a request card is content: what the viewer is
/// looking at, not a control that floats over it. So on the Liquid Glass
/// look these surfaces are plain themed surfaces with the app's card
/// treatment (the theme's surface colour, its card border, the card corner
/// the call site already uses), and the glass stays on the controls and the
/// navigation above them. That also keeps them off the A12's backdrop budget:
/// a scrolling list of plain cards costs no backdrop pass per row.
///
/// On every other look nothing changes: [contentSurface] is the same
/// `adaptiveGlass` the call site drew before, so Moonfin, Neon Pulse and
/// 8-Bit Hero keep the surfaces they had (decision D6).
class ContentSurface extends StatelessWidget {
  const ContentSurface({
    super.key,
    required this.child,
    this.cornerRadius = 16,
    this.fill,
    this.border = true,
  });

  final Widget child;
  final double cornerRadius;

  /// The fill; the theme surface when null.
  final Color? fill;

  /// Whether to draw the theme's card border. Off where the call site
  /// already draws its own resting border around the surface.
  final bool border;

  /// The fill, obeying the two accessibility switches the glass obeys:
  /// opaque under Reduce Transparency, at least 90% under Increase Contrast.
  static Color fillColor([Color? fill]) {
    final base = fill ?? AppColorScheme.surface;
    if (GlassSettings.reduceTransparency) return base.withValues(alpha: 1);
    if (GlassSettings.highContrast && base.a < 0.9) {
      return base.withValues(alpha: 0.9);
    }
    return base;
  }

  /// The theme's card border, the solid 2 px contrasting border under
  /// Increase Contrast (as a glass pane's hairline becomes).
  static BorderSide borderSide() {
    if (GlassSettings.highContrast) {
      return const BorderSide(
        color: GlassRecipe.hairlineHighContrast,
        width: GlassRecipe.hairlineWidthHighContrast,
      );
    }
    return ThemeRegistry.active.borders.cardBorder;
  }

  @override
  Widget build(BuildContext context) {
    final radius = AppColorScheme.isPixel ? 0.0 : cornerRadius;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fillColor(fill),
        borderRadius: AppRadius.circular(radius),
        border: border ? Border.fromBorderSide(borderSide()) : null,
      ),
      child: child,
    );
  }
}

/// A content surface: [ContentSurface] on the Liquid Glass look, and on
/// every other look exactly the `adaptiveGlass` pane the call site drew
/// before, with the same arguments.
Widget contentSurface({
  required Widget child,
  required Color fallbackColor,
  BuildContext? context,
  double cornerRadius = 16,
  double blur = 16,
  Color? tint,
  bool border = true,
}) {
  if (GlassSettings.liquidLook) {
    return ContentSurface(
      cornerRadius: cornerRadius,
      border: border,
      child: child,
    );
  }
  return adaptiveGlass(
    context: context,
    cornerRadius: cornerRadius,
    blur: blur,
    tint: tint,
    fallbackColor: fallbackColor,
    child: child,
  );
}
