import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../theme/app_theme.dart' as app_theme;

/// Every number the *presentation furniture* of a player screen uses, in one
/// place, so the live player and the recordings/movies player cannot drift
/// apart again.
///
/// This is deliberately about chrome only -- gutters, scrims, button
/// geometry, focus treatment, the progress bar, timings. Nothing here decides
/// *which* controls a screen offers or what pressing one does: live TV and
/// recorded playback genuinely differ on seeking, duration, channel switching
/// and end-of-item behaviour, and pretending otherwise would be worse than
/// two screens.
///
/// Callers today:
///  - `lib/ui/screens/livetv/live_tv_player_screen.dart` (live, every
///    platform except the tvOS overlay host)
///  - `lib/ui/screens/playback/video_player_screen.dart` (recordings,
///    movies, episodes)
///
/// The tvOS live overlay (`LivePlaybackOverlay`, driven by
/// `AppleTvLiveTvOverlayHostScreen`) is a different canvas -- a fixed
/// 1920x1080 layout specified row by row in TVOS-PLAYBACK-AND-GUIDE-SPEC.md
/// §4 -- and keeps its own [LiveOverlayConstants]. Where the two agree, the
/// values here are the ones §4 asks for (a flat tinted ground, one
/// unmistakable focus state, type that never shrinks).
abstract final class PlayerChromeConstants {
  // --- Overlay gutters -------------------------------------------------
  // Both overlays are edge-anchored bands over the video; the safe-area
  // inset is added on top of the vertical values by the caller.

  /// Left and right gutter for both the top and the bottom overlay.
  static const double sideGutter = AppSpacing.spaceLg; // 16

  /// The left gutter given the window's safe area: [sideGutter], or the
  /// left inset where that is larger. H10 (HIG Layout, "Respecting the safe
  /// area is essential"): an iPhone held sideways has the sensor housing and
  /// the rounded corner in the first 59 to 62 pt, and the Back button and the
  /// elapsed time used to sit under them at a fixed 16. Portrait and every
  /// television report no side inset, so there it is 16 as before.
  static double leftGutter(EdgeInsets safeArea) =>
      safeArea.left > sideGutter ? safeArea.left : sideGutter;

  /// The right twin of [leftGutter].
  static double rightGutter(EdgeInsets safeArea) =>
      safeArea.right > sideGutter ? safeArea.right : sideGutter;

  /// Outer vertical gutter, added to the safe-area inset.
  static const double outerGutter = AppSpacing.spaceSm; // 8

  /// Inner vertical gutter, between the overlay band and the video.
  static const double innerGutter = AppSpacing.spaceMd; // 12

  // --- Scrim -----------------------------------------------------------

  /// Flat vertical fade from the screen edge. No blur: it is a measurable
  /// frame-time cost over moving video on the TV targets (spec §4.1).
  ///
  /// These three fixed-black constants are what the live pointer player
  /// (`live_tv_player_screen.dart`) still draws; that screen is not in glass
  /// batch W1-M. The films and recordings player draws [scrimColorsNow],
  /// [topScrimNow] and [bottomScrimNow] instead, which read the theme and the
  /// accessibility settings.
  static const List<Color> scrimColors = [Colors.black87, Colors.transparent];

  static const LinearGradient topScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: scrimColors,
  );

  static const LinearGradient bottomScrim = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: scrimColors,
  );

  /// How deep the fade is at the screen edge: the 87% `Colors.black87` drew.
  static const double scrimEdgeAlpha = 0.87;

  /// The fade's two stops, read now: the theme's own scrim at
  /// [scrimEdgeAlpha] at the edge, through the scrim recipe
  /// (`AppTheme.modalBarrierColor`, shorthand S in the Glass audit), then
  /// nothing.
  ///
  ///  * Reduce Transparency: the whole band is solid, edge to edge, so the
  ///    words and controls in it sit on a ground and not on the picture. A
  ///    fade that still ends in clear would leave half the band see-through,
  ///    which is the gap the audit found in the live overlay's top 96 px.
  ///  * Increase Contrast: the edge is raised to at least the recipe's high
  ///    contrast depth (90%).
  ///
  /// Still a flat gradient with no blur, for the frame-time reason above.
  static List<Color> scrimColorsNow() {
    final edge = app_theme.AppTheme.modalBarrierColor(
      scrim: AppColorScheme.scrim.withValues(alpha: scrimEdgeAlpha),
    );
    final far = GlassSettings.reduceTransparency
        ? edge
        : edge.withValues(alpha: 0);
    return [edge, far];
  }

  /// The top band's fade, read now. See [scrimColorsNow].
  static LinearGradient topScrimNow() => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: scrimColorsNow(),
  );

  /// The bottom band's fade, read now. See [scrimColorsNow].
  static LinearGradient bottomScrimNow() => LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: scrimColorsNow(),
  );

  // --- Control buttons -------------------------------------------------
  // One geometry for both screens. Landscape (a TV, or a phone turned
  // sideways) gets the larger touch/focus target; portrait gets the compact
  // one so a full row still fits across a phone.

  static const double controlExtentCompact = 48;
  static const double controlExtentWide = 56;
  static const double controlIconCompact = 24;
  static const double controlIconWide = 28;

  /// Gap between two adjacent controls.
  static const double controlGap = AppSpacing.spaceSm; // 8

  /// A control is always visible against the video, focused or not -- a
  /// button you cannot see until you land on it is not a control
  /// (TIVO-DESIGN-PRINCIPLES.md §5).
  ///
  /// [controlRestingFillAlpha] is also the resting chip of
  /// `PlayerControlButton`, in the theme's own text colour: the base of its
  /// glass where the glass look is on, the flat fill where it is off.
  static const double controlRestingFillAlpha = 0.14;

  /// The accent fill, double-width ring and fixed fade below are the live
  /// pointer player's own record button (`live_tv_player_screen.dart`, not in
  /// glass batch W1-M). `PlayerControlButton` no longer uses them: its focus
  /// is lift and light, with the ring only when the viewer asked for one, in
  /// the viewer's colour, and it arrives in one frame under Reduce Motion.
  static const double controlFocusedFillAlpha = 0.30;
  static const double controlRestingBorderAlpha = 0.10;
  static const double controlRestingBorderWidth = 1;
  static const double controlFocusedBorderWidth = 2;
  static const Duration controlFocusAnimation = Duration(milliseconds: 140);

  // --- Progress bar ----------------------------------------------------

  static const double progressTrackHeight = 4;
  static const double progressCornerRadius = 2;

  /// Gap between the bar and the labels beneath it.
  static const double progressLabelGap = AppSpacing.spaceXs; // 4

  static const double progressLabelFontSize = AppTypography.fontSizeXs; // 12

  // --- Title / metadata block ------------------------------------------

  /// The line that names what is on screen right now.
  static const double primaryLineFontSize = AppTypography.fontSizeLg; // 18
  static const FontWeight primaryLineWeight = FontWeight.w600;

  /// The line above it that says where it lives -- channel, or series.
  static const double secondaryLineFontSize = AppTypography.fontSizeSm; // 14

  // --- Timings ---------------------------------------------------------

  /// How long the chrome stays up after the last input. Longer on touch,
  /// where there is no remote to wake it again without hunting. Neither
  /// applies while VoiceOver or Switch Control runs: then the phone players
  /// keep the chrome up until the viewer hides it
  /// (`TouchPlayerChrome.autoHideDelay`, HIG audit H9).
  static const Duration autoHideTouch = Duration(seconds: 8);
  static const Duration autoHideDefault = Duration(seconds: 5);

  /// Volume / brightness / seek nudges: up and gone.
  static const Duration transientFade = Duration(milliseconds: 200);
}
