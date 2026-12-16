import 'package:flutter/widgets.dart';

import '../../util/platform_detection.dart';

/// The text scale the whole app draws at: the system's Text Size times the
/// app's own UI size setting, never more than [ceiling].
///
/// the owner, 2026-09-24: Larger Text capped at 1.6x. tvOS 27's Text Size reaches
/// the app through the engine (Large is 1.0, the accessibility sizes run to
/// about 3.1, `.spec/TVOS27-NEW-FEATURES-2026-09-24.md` section 3.1), and the
/// app used to multiply it straight into every string with its own UI size
/// setting (up to 1.3) on top. A household that turned Text Size up for the
/// tvOS menus got about four times the design size, in layouts measured to
/// overflow at 1.3.
///
/// This is the one place that decides it. `lib/app.dart` puts one
/// [AppTextScaleScope] at the root, above the router, so every screen, sheet
/// and dialog reads the capped scaler, and every per-widget measurement that
/// asks `MediaQuery.textScalerOf(context)` (the card line heights, the guide
/// cell, the row reservations) measures with the same capped number the text
/// is drawn at.
abstract final class AppTextScale {
  /// The most the system and the app together may scale text by.
  static const double ceiling = 1.6;

  /// The ceiling on this platform, or null for none.
  ///
  /// iPhone and iPad have no cap (`.spec/the design notes`
  /// section 3, rule 1, and the plan's decision 8.10): Dynamic Type is the
  /// household's own tool there, the screens stack their rows at the
  /// accessibility sizes instead of being protected from them, and HIG asks
  /// that the app "remains comfortably readable" at the largest. The 1.6 cap
  /// is a television layout decision and stays everywhere else.
  static double? get ceilingForThisPlatform =>
      PlatformDetection.isIOS ? null : ceiling;

  /// The app's own UI size setting as applied on this platform: [stored]
  /// everywhere but iPhone and iPad, where Dynamic Type alone sizes the text
  /// and the setting is not offered (HIG audit H11; HIG Settings, "avoid
  /// including redundant versions" of systemwide settings). A value synced
  /// from before it was hidden is not applied on top of AX5 there.
  static double appScaleForThisPlatform(double stored) =>
      PlatformDetection.isIOS ? 1.0 : stored;

  /// The scale factor for [appScale] (the app's UI size setting) and
  /// [systemScale] (what the system asked for), capped at [ceiling]. The
  /// pixel theme's shrink ([pixelScale]) is a correction for its font, not a
  /// size the viewer chose, so it applies after the cap: a pixel theme at the
  /// ceiling draws at the ceiling's size in its own face.
  ///
  /// [cap] replaces [ceiling]; null means no cap at all (iOS, see
  /// [ceilingForThisPlatform]).
  static double factor({
    required double appScale,
    required double systemScale,
    double pixelScale = 1.0,
    double? cap = ceiling,
  }) {
    final combined = appScale * systemScale;
    final capped = cap != null && combined > cap ? cap : combined;
    return capped * pixelScale;
  }
}

/// Replaces the ambient text scaler with the capped one for everything below.
///
/// Reads the system's scaler from the [MediaQuery] above it (the one the
/// engine fills in from the platform), so it has to sit below the app's
/// `MaterialApp` and above everything that draws text.
class AppTextScaleScope extends StatelessWidget {
  const AppTextScaleScope({
    super.key,
    required this.appScale,
    this.pixelScale = 1.0,
    this.cap = AppTextScale.ceiling,
    required this.child,
  });

  /// The app's own UI size setting (`DesktopUiScale.scaleFactor`).
  final double appScale;

  /// The pixel theme's font correction, 1.0 otherwise.
  final double pixelScale;

  /// The ceiling, or null for none ([AppTextScale.ceilingForThisPlatform]).
  final double? cap;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final systemScale = MediaQuery.textScalerOf(context).scale(1.0);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(
          AppTextScale.factor(
            appScale: appScale,
            systemScale: systemScale,
            pixelScale: pixelScale,
            cap: cap,
          ),
        ),
      ),
      child: child,
    );
  }
}
