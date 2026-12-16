import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/idiom/app_ui_idiom.dart';
import '../../util/platform_detection.dart';
import 'oled_page_transitions.dart';

class AppTheme {
  const AppTheme._();

  /// Apple's published tvOS text minimum, expressed in this app's logical
  /// pixels.
  ///
  /// Apple, Human Interface Guidelines, Typography: tvOS default size 29 pt,
  /// minimum 23 pt, with "Follow the recommended default and minimum text
  /// sizes for each platform, for both custom and system fonts, to ensure your
  /// text is legible on all devices."
  /// https://developer.apple.com/design/human-interface-guidelines/typography
  ///
  /// The whole tvOS widget tree lays out under a 1.45x FittedBox
  /// (`_TvUiScale` in lib/app.dart) against a design width of 1920 / 1.45 =
  /// 1324, so a logical 16 px renders at 23.2 pt on the television. That is
  /// where [AppTypography.appleTvMinimum] comes from and this reuses it rather
  /// than restating the arithmetic.
  static const double _appleTvTextFloor = AppTypography.appleTvMinimum;

  /// Raises one style to [_appleTvTextFloor].
  ///
  /// [geometrySizes] are the sizes Material will give this slot when
  /// `Theme.of` localizes the theme, one per script category. A style that
  /// sets no size of its own is judged by the smallest of them, because that
  /// is the size it will actually draw at. Styles at or above the floor are
  /// returned untouched, size still unset, so the hierarchy above body text
  /// and each script's own geometry are unchanged.
  static TextStyle? _flooredForAppleTv(
    TextStyle? style,
    Iterable<double?> geometrySizes,
  ) {
    if (style == null) return null;
    double? size = style.fontSize;
    if (size == null) {
      for (final g in geometrySizes) {
        if (g != null && (size == null || g < size)) size = g;
      }
    }
    if (size == null || size >= _appleTvTextFloor) return style;
    return style.copyWith(fontSize: _appleTvTextFloor);
  }

  /// Applies the tvOS floor to every slot of a text theme.
  ///
  /// This exists because the floor in
  /// `packages/design/lib/src/theme/app_typography.dart` is compile-time and
  /// only reaches the roughly 198 call sites that name `AppTypography
  /// .fontSize*`. The theme's own styles were built from stock Material 3,
  /// which has no tvOS branch, so every widget reading
  /// `Theme.of(context).textTheme.*` stepped straight over that floor:
  /// Material's `bodySmall` is 12 and `labelSmall` is 11, which land at 17.4
  /// and 15.95 pt on a television. The most reused victim was the poster
  /// caption in `lib/ui/widgets/media_card.dart`, which reads `bodySmall` and
  /// draws the title one point larger, so every poster on the home rows, the
  /// library grids, Continue Watching and search captioned itself at 17.4 and
  /// 18.9 pt.
  ///
  /// The stock text theme carries colours and the font family but NO sizes:
  /// Material keeps the sizes in [Typography] geometry and merges them in
  /// later, in `ThemeData.localize`, which `Theme.of` calls, with the
  /// theme's own non-null fields winning. So the floor has to be judged
  /// against [typography], the geometry that merge will supply, and written
  /// as an explicit size that the merge then keeps. The first version looked
  /// only at the style's own size, found none on any slot, and floored
  /// nothing: on the television `bodySmall` stayed 12 and `labelLarge` 14.
  ///
  /// `MediaCard.labelBlockHeight` reads the same style the card draws with, so
  /// the taller caption and the reserved space stay in agreement.
  @visibleForTesting
  static TextTheme applyAppleTvTextFloor(
    TextTheme theme, {
    required Typography typography,
  }) {
    final geometries = [
      typography.englishLike,
      typography.dense,
      typography.tall,
    ];
    TextStyle? floor(TextStyle? style, TextStyle? Function(TextTheme) slot) =>
        _flooredForAppleTv(
          style,
          geometries.map((g) => slot(g)?.fontSize),
        );
    return theme.copyWith(
      displayLarge: floor(theme.displayLarge, (t) => t.displayLarge),
      displayMedium: floor(theme.displayMedium, (t) => t.displayMedium),
      displaySmall: floor(theme.displaySmall, (t) => t.displaySmall),
      headlineLarge: floor(theme.headlineLarge, (t) => t.headlineLarge),
      headlineMedium: floor(theme.headlineMedium, (t) => t.headlineMedium),
      headlineSmall: floor(theme.headlineSmall, (t) => t.headlineSmall),
      titleLarge: floor(theme.titleLarge, (t) => t.titleLarge),
      titleMedium: floor(theme.titleMedium, (t) => t.titleMedium),
      titleSmall: floor(theme.titleSmall, (t) => t.titleSmall),
      bodyLarge: floor(theme.bodyLarge, (t) => t.bodyLarge),
      bodyMedium: floor(theme.bodyMedium, (t) => t.bodyMedium),
      bodySmall: floor(theme.bodySmall, (t) => t.bodySmall),
      labelLarge: floor(theme.labelLarge, (t) => t.labelLarge),
      labelMedium: floor(theme.labelMedium, (t) => t.labelMedium),
      labelSmall: floor(theme.labelSmall, (t) => t.labelSmall),
    );
  }

  /// Alpha a modal barrier is raised to, at least, under Increase Contrast.
  @visibleForTesting
  static const double highContrastBarrierAlpha = 0.9;

  /// The scrim behind a dialog or sheet: shorthand **S** in the Glass audit.
  ///
  /// Built on the theme's own [AppColorScheme.scrim], or on [scrim] when a
  /// caller picked one (the shuffle sheet's 70%, the programme list's 55%),
  /// keeping that colour and its alpha. Under Reduce Transparency it goes
  /// fully opaque, because the setting asks for less of what is behind to
  /// show through. Under Increase Contrast it is raised to at least
  /// [highContrastBarrierAlpha] so the dialog stands off the screen behind
  /// it. Read at call time, so a flip of either switch reaches the next
  /// dialog opened.
  static Color modalBarrierColor({Color? scrim}) {
    final base = scrim ?? AppColorScheme.scrim;
    if (GlassSettings.reduceTransparency) return base.withValues(alpha: 1);
    if (GlassSettings.highContrast && base.a < highContrastBarrierAlpha) {
      return base.withValues(alpha: highContrastBarrierAlpha);
    }
    return base;
  }

  static TextTheme _buildTextTheme(ThemeSpec spec) {
    final c = spec.colors;
    // The same Material 3 typography buildTheme's ThemeData ends up with
    // (useMaterial3 and no typography passed, so Typography.material2021),
    // whose geometry supplies the sizes this text theme leaves unset.
    final stockTheme = ThemeData(
      brightness: Brightness.dark,
      fontFamily: spec.fontFamily,
    );
    final stock = stockTheme.textTheme;
    final base = PlatformDetection.isAppleTV
        ? applyAppleTvTextFloor(stock, typography: stockTheme.typography)
        : stock;
    if (spec.textGlow.isEmpty) {
      return base;
    }

    final themedShadows = spec.textGlow;

    TextStyle? neonDisplay(TextStyle? style) {
      if (style == null) return null;
      return style.copyWith(
        color: c.accent,
        shadows: themedShadows,
        letterSpacing: (style.letterSpacing ?? 0) + 0.4,
        fontWeight: FontWeight.bold,
      );
    }

    TextStyle? neonBody(TextStyle? style) {
      if (style == null) return null;
      return style.copyWith(
        fontFamily: 'NeonPulseBody',
        color: c.onSurface,
        letterSpacing: 0.6,
      );
    }

    return base.copyWith(
      displayLarge: neonDisplay(base.displayLarge),
      displayMedium: neonDisplay(base.displayMedium),
      displaySmall: neonDisplay(base.displaySmall),
      headlineLarge: neonDisplay(base.headlineLarge),
      headlineMedium: neonDisplay(base.headlineMedium),
      headlineSmall: neonDisplay(base.headlineSmall),
      titleLarge: neonDisplay(base.titleLarge),
      titleMedium: neonDisplay(base.titleMedium),
      titleSmall: neonDisplay(base.titleSmall),
      bodyLarge: neonBody(base.bodyLarge),
      bodyMedium: neonBody(base.bodyMedium),
      bodySmall: neonBody(base.bodySmall),
      labelLarge: neonBody(base.labelLarge)?.copyWith(color: c.accent),
      labelMedium: neonBody(base.labelMedium),
      labelSmall: neonBody(base.labelSmall),
    );
  }

  static ThemeData buildTheme(ThemeSpec spec) {
    final c = spec.colors;
    // Pixel themes use blocky zero-radius chrome; other themes stay rounded.
    // Apple idioms get continuous-corner squircles instead of round-rects.
    final pixel = spec.isPixel;
    final apple = AppUiIdiomResolver.current != AppUiIdiom.material;
    final OutlinedBorder buttonShape = pixel
        ? const RoundedRectangleBorder(borderRadius: BorderRadius.zero)
        : apple
            ? AppShapes.squircle(AppShapes.small)
            : JellyfinTokens.shapes.smallShape;
    final inputRadius =
        pixel ? BorderRadius.zero : JellyfinTokens.shapes.smallRadius;
    // Reduce Transparency and Increase Contrast are read here and not only in
    // glassPane, because a Material dialog, a SimpleDialog picker and a
    // SnackBar never pass through glassPane. The app shell rebuilds this
    // theme when either switch flips (`_syncSystemAccessibility` in
    // lib/app.dart), so the values below follow the switch live.
    final reduceTransparency = GlassSettings.reduceTransparency;
    final highContrast = GlassSettings.highContrast;
    final opaqueSurfaces = reduceTransparency || highContrast;
    final dialogSurface =
        spec.isGlass ? const Color(0xD90E1117) : c.surface;
    // Increase Contrast: Apple asks for a contrasting border as well as a
    // darker ground, so a dialog under it carries a plain light edge.
    final highContrastEdge =
        BorderSide(color: c.onSurface.withValues(alpha: 0.6), width: 2);
    return ThemeData(
      useMaterial3: true,
      platform: switch (AppUiIdiomResolver.current) {
        AppUiIdiom.iosMobile => TargetPlatform.iOS,
        AppUiIdiom.macDesktop => TargetPlatform.macOS,
        AppUiIdiom.material => TargetPlatform.android,
        AppUiIdiom.tvosLeanback => null,
      },
      brightness: Brightness.dark,
      fontFamily: spec.fontFamily,
      // The pixel font (Press Start 2P) is Latin-only; fall back to NotoSans so
      // CJK/Arabic/etc. glyphs still render.
      fontFamilyFallback: pixel ? const ['NotoSans'] : null,
      colorScheme: ColorScheme.dark(
        primary: c.accent,
        secondary: JellyfinTokens.colors.secondary,
        surface: c.surface,
        surfaceContainerHighest: c.surfaceVariant,
        error: c.error ?? JellyfinTokens.colors.error,
        errorContainer: (c.error ?? JellyfinTokens.colors.error).withValues(alpha: 0.2),
        onErrorContainer: c.error ?? JellyfinTokens.colors.error,
        onPrimary: c.onAccent,
        onSurface: c.onSurface,
        scrim: c.scrim,
      ),
      scaffoldBackgroundColor: c.background,
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: c.accent.withValues(alpha: 0.40),
        selectionHandleColor: c.accent,
        cursorColor: c.accent,
      ),
      cardTheme: CardThemeData(
        // From the spec so OLED Mode reaches Cards instead of leaving them as
        // grey slabs on a black scaffold.
        color: c.card,
        shape: buttonShape,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        elevation: 0,
      ),
      pageTransitionsTheme: AppUiIdiomResolver.current == AppUiIdiom.iosMobile
          ? _cupertinoTransitions
          : _fadeScaleTransitions,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: c.surface,
        selectedItemColor: c.accent,
        unselectedItemColor: JellyfinTokens.colors.textSecondary,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.buttonNormal,
          foregroundColor: c.onButtonNormal,
          disabledBackgroundColor: c.buttonDisabled,
          disabledForegroundColor: c.onButtonDisabled,
          shape: buttonShape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.onSurface,
          side: BorderSide(color: c.inputBorder),
          shape: buttonShape,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.inputBackground,
        border: OutlineInputBorder(
          borderRadius: inputRadius,
          borderSide: BorderSide(color: c.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: inputRadius,
          borderSide: BorderSide(color: c.inputBorderFocused, width: 2),
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: c.rangeProgress,
        inactiveTrackColor: c.rangeTrack,
        thumbColor: c.rangeThumb,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.rangeProgress,
        linearTrackColor: c.rangeTrack,
      ),
      textTheme: _buildTextTheme(spec),
      chipTheme: ChipThemeData(
        backgroundColor: c.buttonNormal,
        shape: pixel ? buttonShape : JellyfinTokens.shapes.extraLargeShape,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: opaqueSurfaces
            ? dialogSurface.withValues(alpha: 1)
            : dialogSurface,
        surfaceTintColor: spec.isGlass ? Colors.transparent : null,
        // Raw showDialog callers get the same barrier as
        // showFocusRestoringDialog instead of Material's black54.
        barrierColor: modalBarrierColor(scrim: c.scrim),
        // One title size for every question box: the dialog step of the type
        // ladder, the size the Live TV questions and the exit sheet use.
        // Material's default here is headlineSmall (24), so an AlertDialog
        // and a settings picker titled themselves larger than the glass
        // questions beside them (UI consistency audit 2026-09-26, P2 item
        // 16).
        titleTextStyle: TextStyle(
          color: c.onSurface,
          fontSize: AppTypography.fontSizeXl,
          fontWeight: FontWeight.w600,
          fontFamily: spec.fontFamily,
        ),
        shape: spec.isGlass
            ? RoundedRectangleBorder(
                borderRadius: AppRadius.circular(20),
                side: highContrast
                    ? highContrastEdge
                    : const BorderSide(color: Color(0x33FFFFFF), width: 1),
              )
            : pixel
                ? RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                    side: highContrast
                        ? highContrastEdge
                        : BorderSide(color: c.surfaceVariant, width: 2),
                  )
                : highContrast
                    ? JellyfinTokens.shapes.largeShape
                        .copyWith(side: highContrastEdge)
                    : JellyfinTokens.shapes.largeShape,
      ),
      // Material 3's default SnackBar is a light inverseSurface slab with
      // 14 pt text, which on a dark television reads as a white flash and
      // sits under the tvOS text floor. It takes the theme's own surface and
      // body size instead, opaque under Reduce Transparency and Increase
      // Contrast.
      snackBarTheme: SnackBarThemeData(
        backgroundColor:
            opaqueSurfaces ? c.surface.withValues(alpha: 1) : c.surface,
        contentTextStyle: TextStyle(
          color: c.onSurface,
          fontSize: AppTypography.fontSizeMd,
          fontFamily: spec.fontFamily,
        ),
        actionTextColor: c.accent,
        closeIconColor: c.onSurface,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return c.onAccent;
          }
          return null;
        }),
      ),
    );
  }

  static final darkTheme = buildTheme(ThemeRegistry.resolveById(ThemeRegistry.moonfinId));

  static const _fadeScaleTransitions = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.fuchsia: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.linux: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.macOS: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.windows: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.iOS: _FadeScalePageTransitionsBuilder(),
    },
  );

  static const _cupertinoTransitions = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: OledCupertinoPageTransitionsBuilder(),
      TargetPlatform.fuchsia: OledCupertinoPageTransitionsBuilder(),
      TargetPlatform.linux: OledCupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: OledCupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: OledCupertinoPageTransitionsBuilder(),
      TargetPlatform.iOS: OledCupertinoPageTransitionsBuilder(),
    },
  );
}

class _FadeScalePageTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeScalePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    return FadeTransition(
      opacity: curved,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.97, end: 1.0).animate(curved),
        child: oledPageFor(route.settings.name, child),
      ),
    );
  }
}
