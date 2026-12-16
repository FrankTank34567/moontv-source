import 'package:flutter/material.dart';

import '../../util/platform_detection.dart';

/// The app-wide scroll behaviour: Material's, except that on the Apple TV no
/// overscroll indicator is built.
///
/// Measured on the Apple TV 2026-09-24 (diagnostic upload, 07:14 device
/// time): "Uncaught: Exception: Asset 'shaders/stretch_effect.frag' does not
/// contain appropriate runtime stage data for current backend (Metal)".
/// [MaterialScrollBehavior] picks its indicator from `Theme.of(context)
/// .platform`, which is Android under the Material idiom
/// (`app_theme.dart`, `AppUiIdiom.material`) and inside the TV-sized dialogs
/// (`overlay_sheet.dart`). On Android with Material 3 that is a
/// [StretchingOverscrollIndicator], whose effect loads that fragment shader;
/// the tvOS build carries no Metal stage for it, so the load throws the
/// moment any list in those surfaces reaches its end.
///
/// Nothing is lost by building none on the television: a remote moves focus,
/// it does not drag a list past its end, and there is no touch to give
/// feedback to. Every other platform keeps Material's indicator unchanged.
class MoonScrollBehavior extends MaterialScrollBehavior {
  const MoonScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    if (PlatformDetection.isAppleTV) return child;
    return super.buildOverscrollIndicator(context, child, details);
  }
}
