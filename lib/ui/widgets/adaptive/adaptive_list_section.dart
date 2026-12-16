import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/platform_detection.dart';

/// The fill a settings section groups its rows on.
///
/// Settings live inside a glass panel on every theme, so a section drawn as a
/// glass pane of its own would be glass on glass, which Apple asks apps to
/// avoid ("always avoid glass on glass ... use fills, transparency, and
/// vibrancy for the top elements", WWDC25 session 219). A section is a flat,
/// faint fill instead. Under Increase Contrast it also takes an edge, so the
/// group still reads as one when the panel behind it is darkened.
///
/// A [Material] rather than a decorated box: a plain [ListTile] inside a
/// section paints its ink on the nearest Material, which a coloured box in
/// between would hide.
Widget settingsSectionFill({required Widget child, double radius = 12}) {
  final highContrast = GlassSettings.highContrast;
  return Material(
    key: settingsSectionFillKey,
    color: AppColorScheme.onSurface.withValues(
      alpha: highContrast ? sectionFillAlphaHighContrast : sectionFillAlpha,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.circular(radius),
      side: highContrast
          ? BorderSide(color: AppColorScheme.onSurface.withValues(alpha: 0.5))
          : BorderSide.none,
    ),
    child: child,
  );
}

/// Finds a section's fill in a test.
const settingsSectionFillKey = ValueKey<String>('settings_section_fill');

/// How strong a section's fill is.
const double sectionFillAlpha = 0.06;
const double sectionFillAlphaHighContrast = 0.10;

Widget adaptiveListSection({required List<Widget> children}) {
  if (AppUiIdiomResolver.isApple) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) {
        rows.add(
          Divider(
            height: 0.5,
            thickness: 0.5,
            indent: 16,
            color: AppColorScheme.onSurface.withValues(alpha: 0.12),
          ),
        );
      }
      rows.add(children[i]);
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: settingsSectionFill(
        child: ClipRRect(
          borderRadius: AppRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: rows,
          ),
        ),
      ),
    );
  }

  final column = Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: children,
  );
  // On a television the rows sit on the section's faint fill, inside the
  // panel's glass. Elsewhere the Material rows carry their own cards.
  if (!PlatformDetection.isTV) return column;
  return Padding(
    padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
    child: settingsSectionFill(
      radius: 24,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: column,
      ),
    ),
  );
}
