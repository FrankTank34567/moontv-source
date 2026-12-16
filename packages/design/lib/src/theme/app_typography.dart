import 'package:flutter/material.dart';

class AppTypography {
  const AppTypography();

  /// Apple TV builds are compiled with `--dart-define=MOONFIN_TVOS=true`
  /// (build-tvos.sh), the same constant `PlatformDetection.isAppleTV` reads.
  /// A compile-time constant keeps the ladder `const`, so every existing
  /// `const TextStyle(fontSize: AppTypography.x)` still compiles.
  static const bool _appleTv = bool.fromEnvironment('MOONFIN_TVOS');

  /// The smallest type this ladder will produce on Apple TV, in logical px.
  ///
  /// Apple's Human Interface Guidelines (Typography, "Ensuring legibility",
  /// fetched 2026-09-12): tvOS default size 29 pt, minimum 23 pt. The app
  /// lays out under a 1.45x FittedBox on Apple TV (`_TvUiScale` in
  /// lib/app.dart), so a logical 16 px renders at 23.2 pt: the floor. The
  /// three smallest rungs sat at 10, 12 and 14 px, which is 14.5, 17.4 and
  /// 20.3 pt on the television, all under Apple's minimum, and they were the
  /// sizes of the Recording Manager's notes, the Recordings tab pills and the
  /// guide's time header. Rungs at or above the floor are unchanged, so the
  /// hierarchy above body text is intact.
  static const double appleTvMinimum = 16;

  static const double fontSize2xs = _appleTv ? appleTvMinimum : 10;
  static const double fontSizeXs = _appleTv ? appleTvMinimum : 12;
  static const double fontSizeSm = _appleTv ? appleTvMinimum : 14;
  static const double fontSizeMd = 16;
  static const double fontSizeLg = 18;
  static const double fontSizeXl = 20;
  static const double fontSize2xl = 24;
  static const double fontSize3xl = 32;

  TextStyle get displayLarge => const TextStyle(
        fontSize: fontSize3xl,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      );

  TextStyle get displayMedium => const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      );

  TextStyle get headlineLarge => const TextStyle(
        fontSize: fontSize2xl,
        fontWeight: FontWeight.w600,
      );

  TextStyle get headlineMedium => const TextStyle(
        fontSize: fontSizeXl,
        fontWeight: FontWeight.w600,
      );

  TextStyle get titleLarge => const TextStyle(
        fontSize: fontSizeLg,
        fontWeight: FontWeight.w500,
      );

  TextStyle get titleMedium => const TextStyle(
        fontSize: fontSizeMd,
        fontWeight: FontWeight.w500,
      );

  TextStyle get bodyLarge => const TextStyle(
        fontSize: fontSizeMd,
        fontWeight: FontWeight.normal,
      );

  TextStyle get bodyMedium => const TextStyle(
        fontSize: fontSizeSm,
        fontWeight: FontWeight.normal,
      );

  TextStyle get bodySmall => const TextStyle(
        fontSize: fontSizeXs,
        fontWeight: FontWeight.normal,
      );

  TextStyle get labelLarge => const TextStyle(
        fontSize: fontSizeSm,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
      );

  TextStyle get labelMedium => const TextStyle(
        fontSize: fontSizeXs,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      );

  TextStyle get labelSmall => const TextStyle(
        fontSize: fontSize2xs,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      );
}
