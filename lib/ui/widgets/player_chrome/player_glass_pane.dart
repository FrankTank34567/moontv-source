import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../theme/app_theme.dart' as app_theme;
import '../adaptive/adaptive_glass.dart';

/// A pane over the picture on the films and recordings player: the pause
/// card, the volume and brightness readouts, the double-tap skip readout, the
/// lock notice, the zoom toast and the programme detail tray.
///
/// Each was its own flat box (black at 45 to 85%, `0xCC111111`, or a fixed
/// blue-grey `0xD91A2230`), and none read Reduce Transparency or Increase
/// Contrast (Glass audit part 1, section 8). This is the one pane they share
/// (glass batch W1-M):
///
///  * the zero-blur sheen pane, `adaptiveGlass(overVideo: true)`, because it
///    sits over the video and a real blur over the video waits for the on-TV
///    check (decision R3, `.spec/GLASS-AUDIT-PART2-2026-09-24.md`);
///  * reinforced, because it holds words over a moving picture;
///  * near-opaque under Reduce Transparency, the high contrast scrim under
///    Increase Contrast, both from `glassPane`;
///  * the theme's surface at [fallbackOpacity] where the glass look is off,
///    and solid under Reduce Transparency, so the flat tier obeys the setting
///    too;
///  * square under the Pixel theme, which `glassPane`'s own corner does not
///    know about.
class PlayerGlassPane extends StatelessWidget {
  const PlayerGlassPane({
    super.key,
    required this.child,
    this.cornerRadius = 14,
    this.shadow = false,
  });

  /// How opaque the flat fallback is: the old pause card's 80%.
  static const double fallbackOpacity = 0.8;

  /// Test hooks for the panes a test has to tell apart.
  static const pauseCardKey = ValueKey<String>('player-glass-pause-card');
  static const zoomToastKey = ValueKey<String>('player-glass-zoom-toast');
  static const infoPanelKey = ValueKey<String>('player-glass-info-panel');

  final Widget child;
  final double cornerRadius;

  /// The panel shadow, for a pane that floats free of the chrome (a toast).
  final bool shadow;

  /// The fallback colour, and the base the sheen tier is built from.
  static Color fallbackColor() => AppColorScheme.surface.withValues(
    alpha: GlassSettings.reduceTransparency ? 1 : fallbackOpacity,
  );

  @override
  Widget build(BuildContext context) => adaptiveGlass(
    context: context,
    overVideo: true,
    reinforced: true,
    shadow: shadow,
    cornerRadius: AppColorScheme.isPixel ? 0 : cornerRadius,
    fallbackColor: fallbackColor(),
    child: child,
  );
}

/// A veil over the whole picture (the bring-up veil, the pause card's dim):
/// the theme's scrim at [alpha], through the scrim recipe
/// (`AppTheme.modalBarrierColor`, shorthand S), so it is solid under Reduce
/// Transparency and at least 90% under Increase Contrast. It was a fixed
/// black at the same depth.
Color playerVeil(double alpha) => app_theme.AppTheme.modalBarrierColor(
  scrim: AppColorScheme.scrim.withValues(alpha: alpha),
);
