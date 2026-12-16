import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'adaptive_glass.dart';

/// The one glass shell for a dialog.
///
/// Eight dialogs each hand-built the same flat shell: a transparent [Dialog]
/// around a `Container` of `surface` at 90% with a 20 radius and a chip
/// border (track selector, user menu, add to collection, add to playlist,
/// track action, shuffle, poster size, change artwork; see
/// `.spec/GLASS-AUDIT-PART2-2026-09-24.md` section 7 item 2). None of them was
/// glass and none read Reduce Transparency or Increase Contrast. This is
/// that shell once, drawn through [adaptiveGlass] so it follows the app's
/// glass settings:
///
///  * frost on Apple TV under every theme, and wherever else the glass look
///    is on, at the device's Glass Quality tier;
///  * the near-opaque sheen under Reduce Transparency, with the fallback
///    itself made opaque so the solid tier obeys the setting too;
///  * the high contrast scrim under Increase Contrast, from `glassPane`;
///  * flat `surface` at 90% where the glass look is off, which is what the
///    eight copies drew before.
///
/// Converting those eight dialogs is batch W1-J; this widget is the
/// foundation they build on.
class GlassDialogFrame extends StatelessWidget {
  const GlassDialogFrame({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.cornerRadius = defaultCornerRadius,
    this.maxWidth,
    this.insetPadding,
    this.constraints,
    this.overVideo = false,
    this.reinforced = false,
  });

  /// The radius the eight hand-built shells used: a panel's
  /// ([AppRadius.panel]).
  static const double defaultCornerRadius = AppRadius.panel;

  /// How opaque the flat fallback is, matching those shells.
  static const double fallbackOpacity = 0.9;

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double cornerRadius;

  /// Caps the frame's width. Null leaves it to [Dialog]'s own constraints.
  final double? maxWidth;

  /// Passed to [Dialog.insetPadding]; null keeps the Material default.
  final EdgeInsets? insetPadding;

  /// Passed to [Dialog.constraints]. Null takes the dialog theme's, which on
  /// a television carries the readable width cap (`tv_dialog_width.dart`); a
  /// dialog sized for pictures rather than lines of words passes its own.
  final BoxConstraints? constraints;

  /// The width of a question box on the television: one sentence and its
  /// answers (`LiveTvConfirmDialog.maxWidth`, Still Watching). UI consistency
  /// audit 2026-09-26 item 16 and HIG audit 2026-10-05 H33: Still Watching
  /// was 360 wide beside every other question's 640.
  static const double questionMaxWidth = 640;

  /// The box sits over the moving picture: drawn at the zero-blur sheen tier
  /// until a real blur over video has been seen on the television
  /// ([kFrostOverVideoVerified], decision R3), as every other pane over the
  /// picture is.
  final bool overVideo;

  /// Adds the dark scrim for a box that has to hold text over a bright or
  /// moving picture.
  final bool reinforced;

  /// The fallback colour, and the base the sheen tier is built from.
  static Color fallbackColor() => AppColorScheme.surface.withValues(
        alpha: GlassSettings.reduceTransparency ? 1 : fallbackOpacity,
      );

  @override
  Widget build(BuildContext context) {
    // glassPane rounds with a raw BorderRadius, so the Pixel theme's square
    // corners have to be asked for here.
    final radius = AppColorScheme.isPixel ? 0.0 : cornerRadius;
    Widget pane = adaptiveGlass(
      context: context,
      fallbackColor: fallbackColor(),
      cornerRadius: radius,
      shadow: true,
      overVideo: overVideo,
      reinforced: reinforced,
      child: Padding(padding: padding, child: child),
    );
    // A question box usually opens over a panel (Settings, a Live TV
    // section, the guide). On the Liquid Glass look its glass condenses as
    // the dialog route arrives and dissolves as it leaves (decision D4), the
    // way Apple's glass appears "by gradually modulating the light bending
    // and lensing", instead of a finished pane fading in over the panel.
    // Under Reduce Motion, and on the other looks, it is simply there.
    final route = ModalRoute.of(context)?.animation;
    if (route != null) {
      pane = GlassPresenceTransition(animation: route, child: pane);
    }
    final cap = maxWidth;
    if (cap != null) {
      pane = ConstrainedBox(
        constraints: BoxConstraints(maxWidth: cap),
        child: pane,
      );
    }
    return Dialog(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      insetPadding: insetPadding,
      constraints: constraints,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.circular(radius)),
      child: pane,
    );
  }
}

/// A dialog's title, marked as a heading for VoiceOver.
///
/// HIG audit 2026-10-05 H37 (VoiceOver, "Use titles and headings"): only the
/// screen header and the search regions said they were headings, so the
/// rotor could not jump to a dialog's title and a VoiceOver user met it as
/// one more line of text. Drawn at the dialog title size every question box
/// uses ([AppTypography.fontSizeXl], UI consistency item 16) unless [style]
/// says otherwise.
class GlassDialogTitle extends StatelessWidget {
  const GlassDialogTitle(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;

  /// The title style when none is given.
  static TextStyle defaultStyle() => TextStyle(
        color: AppColorScheme.onSurface,
        fontSize: AppTypography.fontSizeXl,
        fontWeight: FontWeight.w600,
      );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        text,
        textAlign: textAlign,
        style: style ?? defaultStyle(),
      ),
    );
  }
}
