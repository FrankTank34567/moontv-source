import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/idiom/app_ui_idiom.dart';

const String kCleanSettingsFontFamily = 'NotoSans';

/// The face settings pages are set in: the active theme's own font where the
/// theme has one (8-Bit Hero, Neon Pulse), and NotoSans otherwise.
///
/// The viewer's theme is a setting like any other, and a theme's font is
/// part of the theme. Settings used to force NotoSans on every page, so a
/// household on the 8-bit theme saw its own lettering everywhere except on
/// the screens where it chose that lettering.
String settingsFontFamily() =>
    ThemeRegistry.active.fontFamily ?? kCleanSettingsFontFamily;

Widget withCleanSettingsTypography(BuildContext context, Widget child) {
  final theme = Theme.of(context);
  final apple = AppUiIdiomResolver.isApple;
  final family = settingsFontFamily();
  final cleanTextTheme = theme.textTheme.apply(fontFamily: family);
  final cleanPrimaryTextTheme = theme.primaryTextTheme.apply(
    fontFamily: family,
  );

  TextStyle? cleanStyle(TextStyle? style, TextStyle? fallback) {
    final base = style ?? fallback;
    if (base == null) return null;
    return base.copyWith(fontFamily: family);
  }

  return Theme(
    data: theme.copyWith(
      scaffoldBackgroundColor: apple
          ? Color.alphaBlend(
              Colors.white.withValues(alpha: 0.05),
              theme.scaffoldBackgroundColor,
            )
          : null,
      textTheme: cleanTextTheme,
      primaryTextTheme: cleanPrimaryTextTheme,
      listTileTheme: theme.listTileTheme.copyWith(
        titleTextStyle: cleanStyle(
          theme.listTileTheme.titleTextStyle,
          cleanTextTheme.bodyLarge,
        ),
        subtitleTextStyle: cleanStyle(
          theme.listTileTheme.subtitleTextStyle,
          cleanTextTheme.bodyMedium,
        ),
      ),
      dialogTheme: theme.dialogTheme.copyWith(
        titleTextStyle: cleanStyle(
          theme.dialogTheme.titleTextStyle,
          cleanTextTheme.titleLarge,
        ),
        contentTextStyle: cleanStyle(
          theme.dialogTheme.contentTextStyle,
          cleanTextTheme.bodyMedium,
        ),
      ),
    ),
    child: DefaultTextStyle.merge(
      style: TextStyle(fontFamily: family),
      child: child,
    ),
  );
}