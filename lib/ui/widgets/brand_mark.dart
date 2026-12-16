import 'package:flutter/material.dart';

import 'brand_assets.dart';

/// The wordmark lockup shown on the sign in flow, the startup screen, the
/// About screen and the screensaver. One widget so the artwork path and the
/// way it is drawn stay the same everywhere the brand appears.
///
/// The artwork is the cold open's cartoon set on transparency with "Moon TV"
/// beside it, rendered by tools/make-brand-art.py at 1600x360 (about 4.4:1,
/// the shape the old lockup had, so nothing here moved). There are two of
/// it, lettered for a dark and for a light surface, and which one is drawn
/// follows the surface: [brightness] when the caller knows what it is
/// drawing on (the screensaver is always over a dark picture), otherwise the
/// current theme's brightness at build time. Theme is an inherited widget,
/// so a device that changes appearance, or a theme that changes under the
/// app, rebuilds this and the lockup switches without a restart. the owner,
/// 2026-11-08: "always adaptive to what theme the device is using."
///
/// Note that every theme the app ships today is dark
/// (`app_theme.dart` builds its ThemeData with `Brightness.dark`), so the
/// light lockup appears the day a light theme does, or wherever a host puts
/// this on a light surface. What varies per theme otherwise is the surface
/// and the text beside the mark, which the calling screen supplies from the
/// active theme rather than from a hardcoded colour.
class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.height,
    this.fit = BoxFit.contain,
    this.brightness,
  });

  /// The lockup for dark surfaces, the one this widget has always drawn.
  static const String assetPath = moonTvLockupAsset;

  /// The lockup for light surfaces.
  static const String lightAssetPath = moonTvLockupLightAsset;

  /// Drawn height. Null lets the parent box decide, which is what the
  /// screensaver wants.
  final double? height;
  final BoxFit fit;

  /// The surface this sits on, when the caller knows better than the theme:
  /// null follows `Theme.of(context).brightness`.
  final Brightness? brightness;

  /// Which lockup [context] gets: the caller's say, else the theme's.
  static String assetFor(BuildContext context, {Brightness? brightness}) =>
      moonTvLockupFor(brightness ?? Theme.of(context).brightness);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetFor(context, brightness: brightness),
      height: height,
      fit: fit,
      filterQuality: FilterQuality.medium,
    );
  }
}
