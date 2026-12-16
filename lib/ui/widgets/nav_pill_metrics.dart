import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../preference/user_preferences.dart';
import '../../util/overlay_color_palette.dart';
import 'adaptive/adaptive_glass.dart';

/// The shape of the app's main-menu pill, in one place, because there are now
/// two of them and they must be the same object.
///
/// the owner, 2026-09-19: *"The top drawer is also the wrong shape, on the Home
/// Screen it's an elongated pill that expands when adding buttons with
/// settings, on the other screens it takes up the entire top. It should match
/// the [home] screen everywhere it can be invoked"*.
///
/// The home screen's toolbar was here first and it is the one he is calling
/// RIGHT, so these are its numbers, lifted out of `top_toolbar.dart` unchanged
/// rather than re-derived: the toolbar now reads them from here and so does
/// [TopMenuDrawer]'s pull-down. Neither restates a number of its own, so the
/// two cannot drift, and nudging the toolbar moves the drawer with it.
///
/// **Every value is in the PRE-multiply design space.** `lib/app.dart` wraps
/// the router in `_TvUiScale`, a 1.45x `FittedBox`, so Apple TV lays out in
/// 1324 x 744.5 logical px and the television shows these numbers 1.45x
/// larger. See `test/settings_matrix/harness/tv_harness.dart`.
abstract final class NavPillMetrics {
  /// The corner radius the pill is drawn with. Larger than half the band on
  /// purpose: Skia clamps an over-large RRect radius to half the shorter
  /// side, so this is a stadium at any band height rather than a rounded
  /// rectangle that has to be re-tuned whenever the band changes.
  static const double pillRadius = 36;

  /// The full height of the toolbar's box on a television, of which the pill
  /// is the middle band.
  static const double toolbarHeightTv = 95;
  static const double toolbarHeightDesktop = 80;
  static const double toolbarHeightMobile = 60;

  /// Title-safe insets. [overscanV] is also the gap between the top of the
  /// screen and the top of the pill, which is where the pull-down comes to
  /// rest so that it lands exactly where the home screen's pill sits.
  ///
  /// [overscanV] WAS 27 (39 pt on the television) until 2026-09-25. Apple,
  /// HIG Layout: "Inset primary content 60 points from the top and bottom of
  /// the screen, and 80 points from the sides", so a set that overscans does
  /// not crop it; and HIG Tab bars, of the system's own bar: "its top edge is
  /// 46 points from the top of the screen". The pill is this app's tab bar,
  /// so it now sits where tvOS puts that bar: 32 px is 46.4 pt at the 1.45x
  /// of `_TvUiScale` (audit B2). The toolbar's box keeps its height
  /// ([toolbarHeightTv]) and the band keeps its own ([bandHeightTv]), so the
  /// gap under the pill ([bandGapBelowTv]) is what gave the 5 px back and
  /// nothing below the home screen's toolbar moved.
  ///
  /// [overscanH] is the toolbar's own side inset; on a television
  /// [toolbarSideInsetTv] raises it to [safeSideTv] wherever the platform's
  /// safe area has not already done so.
  static const double overscanH = 48;
  static const double overscanV = 32;

  /// Apple's 80 pt side inset in the design space: 56 px is 81.2 pt, the
  /// first whole px at or over 80 at 1.45x (55 is 79.75 pt).
  static const double safeSideTv = 56;

  /// The toolbar's inset at one side on a television, given what the
  /// platform's safe area already takes at that side ([platformInset], the
  /// `MediaQuery` padding the toolbar's own `SafeArea` applies). The two
  /// together always reach [safeSideTv], so the avatar at one end and the
  /// clock at the other clear 80 pt whether or not the platform reports a
  /// safe area, and nothing moves where it already did.
  static double toolbarSideInsetTv(double platformInset) =>
      math.max(overscanH, safeSideTv - platformInset);

  /// The gap between two buttons inside the pill.
  static const double buttonSpacing = 12;
  static const double buttonSpacingMobile = 8;
  static const double buttonSpacingTv = 2;

  /// The pill's own height on a television. It was derived as the box less
  /// the old 27 px top and bottom, which is 41; it is stated now, because
  /// the gap above the pill ([overscanV]) and the gap under it
  /// ([bandGapBelowTv]) are no longer the same.
  static const double bandHeightTv = 41;

  /// The gap between the bottom of the pill and the bottom of the toolbar's
  /// box on a television: what the box has left under [overscanV] and the
  /// band.
  static const double bandGapBelowTv =
      toolbarHeightTv - overscanV - bandHeightTv;

  /// How much of the screen the pill may never reach into, each side, on a
  /// television.
  ///
  /// [safeSideTv] is title safety: the toolbar's side inset when the
  /// platform reports no safe area of its own ([toolbarSideInsetTv]; it was
  /// [overscanH] until 2026-09-25). The rest is the toolbar's own
  /// `centerSidePadding` on the home screen: `max(startReservedWidth,
  /// endReservedWidth) + 14` = `max(96, 96) + 14`
  /// (`top_toolbar.dart:605-612`), the room it keeps clear for the avatar at
  /// one end and the clock at the other.
  ///
  /// **The pull-down has neither an avatar nor a clock, and takes the budget
  /// anyway.** the owner asked for the home screen's shape, and the visible half of
  /// that is where the pill stops: on a 1324 px canvas both pills may grow to
  /// 992 px (1008 before the 80 pt side inset) and no further, so a long row
  /// reads as the same object in the same band rather than as a wider panel
  /// that happens to have round ends. Past that the row scrolls inside the
  /// pill, exactly as the toolbar's does.
  static const double pillEndReserveTv = 110;
  static const double pillSideInsetTv = safeSideTv + pillEndReserveTv;

  /// The widest a nav entry grows when it expands to show its label.
  static const double entryMaxWidth = 200;

  /// Room kept clear inside the pill so a focused entry's lift is not cut
  /// off by the pill's own edge.
  ///
  /// The pill clips its contents to the stadium, and the row inside it
  /// scrolls, which clips too. An entry lifted by [FocusElevation.liftScale]
  /// grows by that fraction around its centre: [liftInsetV] is what a band's
  /// worth of entry grows top and bottom, so the row is laid out that much
  /// short of the band, and [liftInsetH] is what the widest entry grows at
  /// each end of the row.
  static const double liftInsetV =
      bandHeightTv * (1 - 1 / FocusElevation.liftScale) / 2;
  static const double liftInsetH =
      entryMaxWidth * (FocusElevation.liftScale - 1) / 2;
}

/// The pill's glass, once, for both pills: the home screen toolbar's and the
/// pull-down main menu's.
///
/// Before this the toolbar's pill was glass only under the Glass theme and a
/// flat fill in the viewer's navbar colour everywhere else, and the pull-down
/// copy was a black slab under every theme. Now both are drawn through
/// [adaptiveGlass], so on Apple TV they are glass under every theme, follow
/// the Glass Quality setting and the system's Reduce Transparency and
/// Increase Contrast, and fall back to a flat fill only where the glass look
/// is off (Interface Style set to Material under a non-glass theme).
///
/// The viewer's Navbar Color and Navbar Opacity still apply. They are the
/// flat fill, the base of the zero-blur sheen, and a tint over a real blur at
/// the same strength the sheen uses, so changing the setting changes the pill
/// on every tier. A theme that asks for a transparent navbar (Glass, Neon
/// Pulse) gets untinted glass.
class NavPillGlass extends StatelessWidget {
  const NavPillGlass({
    super.key,
    required this.child,
    this.overVideo = false,
    this.neon = false,
    this.radius = NavPillMetrics.pillRadius,
    this.reinforced = false,
  });

  /// The dark scrim for a pill that holds text over a busy picture. Always
  /// on over the video.
  final bool reinforced;

  final Widget child;

  /// The pill's corner radius. The nav pill's own by default; the music bar
  /// under the toolbar draws a smaller one.
  final double radius;

  /// The pull-down, which comes down over the playing picture. Pinned to the
  /// zero-blur sheen until frost over the video is verified on a television
  /// (see [kFrostOverVideoVerified]), darkened for the moving picture behind
  /// it, and never lighter than the black 55% it replaced.
  final bool overVideo;

  /// Neon Pulse's accent edge and glow, which the toolbar has always drawn.
  final bool neon;

  /// The least opacity a pill over the video may have: the figure the
  /// pull-down shipped with.
  static const double overVideoMinAlpha = 0.55;

  /// The fill where the glass look is off, and the base the sheen is built
  /// from: the viewer's navbar colour at the viewer's navbar opacity, or
  /// nothing under a theme with a transparent navbar.
  ///
  /// Reduce Transparency makes it opaque, Increase Contrast raises it to at
  /// least 90%, so the solid tier obeys both settings the way `glassPane`
  /// makes the glass tiers obey them.
  static Color fallbackColor({bool overVideo = false}) {
    var base = _viewerNavbarColor();
    if (overVideo && base.a < overVideoMinAlpha) {
      base = (base.a == 0 ? Colors.black : base).withValues(
        alpha: overVideoMinAlpha,
      );
    }
    if (GlassSettings.reduceTransparency) {
      return base.a == 0
          ? AppColorScheme.surface.withValues(alpha: 1)
          : base.withValues(alpha: 1);
    }
    if (GlassSettings.highContrast && base.a < 0.9) {
      return base.a == 0
          ? AppColorScheme.surface.withValues(alpha: 0.9)
          : base.withValues(alpha: 0.9);
    }
    return base;
  }

  static Color _viewerNavbarColor() {
    if (ThemeRegistry.active.transparentNavbarSurface) {
      return Colors.transparent;
    }
    try {
      final prefs = GetIt.instance<UserPreferences>();
      return OverlayColorPalette.resolveColor(
        prefs.get(UserPreferences.navbarColor),
      ).withValues(alpha: prefs.get(UserPreferences.navbarOpacity) / 100.0);
    } catch (_) {
      // No preferences registered: widget tests and very early startup. The
      // shipped defaults, gray at 50%.
      return OverlayColorPalette.resolveColor(
        UserPreferences.navbarColor.defaultValue,
      ).withValues(alpha: UserPreferences.navbarOpacity.defaultValue / 100.0);
    }
  }

  /// The hairline a flat pill over the video keeps, so the stadium still
  /// separates from a bright frame when there is no glass edge to do it.
  static final Color flatHairline = Colors.white.withValues(alpha: 0.14);

  @override
  Widget build(BuildContext context) {
    // glassPane rounds with a raw radius, so the Pixel theme's square
    // corners are asked for here.
    final radius = AppColorScheme.isPixel ? 0.0 : this.radius;
    final tier = adaptiveGlassTier(overVideo: overVideo);
    final fallback = fallbackColor(overVideo: overVideo);
    final blurs = tier == GlassTier.frost || tier == GlassTier.liquid;
    Widget pane = adaptiveGlass(
      context: context,
      fallbackColor: fallback,
      cornerRadius: radius,
      tint: blurs && fallback.a > 0
          ? fallback.withValues(
              alpha: fallback.a * GlassRecipe.sheenBaseOpacity,
            )
          : null,
      reinforced: overVideo || reinforced,
      shadow: true,
      overVideo: overVideo,
      child: child,
    );
    final Border? edge = neon
        ? Border.fromBorderSide(
            ThemeRegistry.active.borders.chipBorder.copyWith(
              color: AppColorScheme.accent,
              width: 1.0,
            ),
          )
        : (overVideo && tier == GlassTier.solid)
        ? Border.all(color: flatHairline)
        : null;
    if (edge != null) {
      pane = DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: AppRadius.circular(radius),
          border: edge,
          boxShadow: neon
              ? [
                  BoxShadow(
                    color: AppColorScheme.accent.withValues(alpha: 0.2),
                    blurRadius: 6,
                  ),
                ]
              : null,
        ),
        child: pane,
      );
    }
    return pane;
  }
}
