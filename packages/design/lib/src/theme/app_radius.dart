import 'package:flutter/widgets.dart';

import 'app_color_scheme.dart';

/// Corner-radius helper. Collapses to square corners under the retro pixel
/// theme (`AppColorScheme.isPixel`) and returns the given rounded radius for
/// every other theme. Drop-in replacement for `BorderRadius.circular`.
///
/// THREE NAMED CORNERS. The Apple TV screens had sixteen radii between them
/// (0, 4, 6, 7, 8, 10, 11, 12, 14, 16, 20, 22, 24, 36, height/2, 999), several
/// written as raw `BorderRadius.circular` that ignored the Pixel theme (UI
/// consistency audit 2026-09-26, P2 item 17). New and touched code names the
/// role instead of a number:
///
///  * [control]: anything the viewer focuses and presses: a button, an answer,
///    a row in a sheet.
///  * [panel]: a surface that holds controls: a dialog, a sheet, a panel over
///    the picture.
///  * [pill]: fully round ends at any height.
///
/// A control sits inside a panel with about 10 of padding, so 10 inside 20 is
/// concentric, the way Apple draws nested shapes.
abstract final class AppRadius {
  /// A focusable control: button, answer, sheet row.
  static const double control = 10;

  /// A surface that holds controls: dialog, sheet, panel.
  static const double panel = 20;

  /// Round ends at any height: a stadium.
  static const double pill = 999;

  static BorderRadius circular(double radius) => AppColorScheme.isPixel
      ? BorderRadius.zero
      : BorderRadius.circular(radius);

  /// Rounded top corners only, square bottom: a drawer's edge. Square under
  /// the pixel theme like [circular].
  static BorderRadius top(double radius) => AppColorScheme.isPixel
      ? BorderRadius.zero
      : BorderRadius.vertical(top: Radius.circular(radius));
}
