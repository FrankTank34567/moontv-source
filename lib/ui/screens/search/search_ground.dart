import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../preference/user_preferences.dart';
import '../../../util/system_motion.dart';
import '../../navigation/panel_over_picture.dart';
import '../livetv/widgets/live_tv_section_scaffold.dart';
import '../livetv/widgets/recording_manager_theme.dart';
import '../../widgets/adaptive/content_surface.dart';
import '../../widgets/ambient_backdrop.dart';

/// Re-exported so the search screen's own files have ONE import for the shared
/// treatment instead of each reaching into the Live TV section's folder for a
/// helper. [scaledForText] and [scaledForTouch] are the app's only text-scale
/// arithmetic; there is deliberately no second copy of it here.
export '../livetv/widgets/recording_manager_theme.dart'
    show recordingSectionGutter, scaledForText, scaledForTouch;

/// What sits behind the search screen.
///
/// the owner, 2026-09-13: *"also the search screen has the same UI issues that the
/// recording manager had, it just doesnt match the rest of the app."* The
/// Recording Manager, Suggestions, Recordings and Schedule were answered by
/// [LiveTvSectionScaffold]; read that file's header first, because the ruling
/// is written out there and this file does not restate it.
///
/// ### Search is never drawn over video, and why
///
/// 2026-09-13, second pass. The first version of this file reused the section
/// screens' ruling whole, including [LiveTvSectionGround.overVideo]. On the
/// device that produced a completely black screen, and the screenshot taken one
/// minute earlier says why: the viewer was watching live TV. Two things then
/// went wrong at once.
///
/// 1. A Live TV section screen is opened FROM the playback overlay, by someone
///    who is still watching and wants to stay watching. Search is a top-level
///    destination on the nav bar: pressing it means leaving what you were
///    doing. Home does not keep the picture behind it, and search is a sibling
///    of home, not of the Recording Manager.
/// 2. On Apple TV the picture is not a Flutter texture. It belongs to the
///    native player host (`appletv_livetv_player_host_screen.dart`), composited
///    under a transparent Flutter surface. Whether it survives a Flutter route
///    pushed from the nav bar is not something this widget can assert, and the
///    `overVideo` branch deliberately paints NO opaque floor -- that is the
///    whole point of it. So the one time the picture is not there, the screen
///    is not "a bit dark": it is a black hole with a scrim over nothing.
///
/// So [resolveSearchGround] chooses between the backdrop and the flat field
/// only, and the floor is painted on every ground without exception. There is
/// no state this screen can reach in which it paints nothing.
///
/// (The same missing-floor risk exists in [LiveTvSectionScaffold] itself for
/// its own `overVideo` branch. It is not touched here; it belongs to the file
/// that owns it.)
///
/// ### Why this is not [LiveTvSectionScaffold] itself
///
/// The ruling is reused verbatim -- [LiveTvSectionScaffold.resolveGround],
/// [LiveTvSectionScaffold.topAlpha], [LiveTvSectionScaffold.bottomAlpha] and
/// [LiveTvSectionScaffold.groundColor] are called here, not copied, so the two
/// grounds cannot drift to different opacities. What could not be reused is the
/// shell around them. That shell is an [AppBar] with a title and the one
/// [ScreenBackButton]; search is a top-level destination drawn inside
/// [NavigationLayout], which already supplies the sidebar or toolbar and its
/// own back control. Wrapping search in the section scaffold would have put a
/// second back button and a title bar on a screen that has neither today,
/// which is a change to the screen's behaviour and not to its looks.
///
/// So this is the ground and nothing else: the same three layers, in the same
/// order, at the same alphas, under whatever the screen builds on top. The
/// artwork layer itself is [AmbientBackdrop], the app's one backdrop, shared
/// with every other screen that has one.
///
/// ### Which appearance setting reaches the search screen, and how
///
/// * **Theme** -- every colour is [AppColorScheme] via the statics above, so a
///   theme change repaints the floor, the ground, the keys and the rows.
/// * **Interface style / Glass Quality** -- the keys, the query box (the
///   typed-so-far display on the Apple TV layout, the text field on every
///   other one) and the On TV rows are [searchSurface], which is
///   `recordingSurface`, which is `adaptiveGlass`: it reads
///   `GlassCapability.glassLookActive` and [GlassSettings.tier] exactly as
///   Settings and the Recording Manager do. The microphone, where one is
///   offered beside the text field, is the zero-blur sheen pane at rest.
/// * **Focus colour and focus outline** -- the focus ring is drawn only when
///   `FocusTheme.showOutline` asks for it, and then in the viewer's Focus
///   Border Color:
///   `FocusableWrapper` gets it from `FocusTheme.resolveColor`, which answers
///   with the viewer's colour on Apple TV, and the query box and microphone
///   draw theirs through `FocusLift`, and the result cards are handed the
///   same preference. Nothing on this screen picks a focus colour of its own.
/// * **UI scale** -- `_TvUiScale` / `DesktopUiScale` wrap the whole router in
///   `lib/app.dart`, above this widget, so it is inherited.
/// * **Text scale** -- nothing on the screen is a fixed box around text any
///   more; the key cells and the rows size to their content.
/// * **Backdrop on / off** -- [UserPreferences.backdropEnabled] chooses
///   between the blurred artwork and the theme's flat field, and
///   [UserPreferences.browsingBackgroundBlurAmount] sets its blur. The same two
///   preferences the home screen reads. The artwork itself is set by the search
///   screen as focus moves, exactly as `library_browse_screen` and
///   `favorites_screen` set it, rather than being whatever [BackgroundService]
///   happened to be holding when the viewer arrived.
/// * **Reduce Transparency** -- [GlassSettings.reduceTransparency] drives the
///   ground fully opaque, through [LiveTvSectionScaffold.topAlpha].
/// * **Reduce Motion** -- [systemReduceMotion] removes the backdrop crossfade
///   entirely (see [AmbientBackdrop]), beats the focus expansion preference
///   in [searchExpandOnFocus], and turns the results' scroll into view into
///   a cut.
/// * **Card focus expansion** -- [UserPreferences.cardFocusExpansion], read
///   through [searchExpandOnFocus], so an On TV row grows on focus exactly
///   when a home screen card does.
///
/// No [BackdropGroup] is added here. [NavigationLayout], which is built
/// immediately inside this widget on every path that shows search, already adds
/// one under the same `isGlass && blursBackdrop` guard; a second would be one
/// more backdrop pass for nothing.
class SearchGround extends StatelessWidget {
  /// The scrim under everything. Keyed so a test can measure it.
  static const Key groundKey = Key('search-ground');

  /// The blurred artwork layer, present only on
  /// [LiveTvSectionGround.backdrop].
  static const Key backdropKey = Key('search-backdrop');

  final Widget child;

  /// Overrides what the ground decides for itself. Tests pass this; the screen
  /// does not.
  @visibleForTesting
  final LiveTvSectionGround? ground;

  const SearchGround({super.key, required this.child, this.ground});

  /// The ruling, as one function, so it can be asserted without a navigator.
  ///
  /// Deliberately NOT [LiveTvSectionScaffold.resolveGround]: search never takes
  /// the over-video ground. See the class comment for why. The depths, once a
  /// ground is chosen, are still that file's, so the two screens cannot drift
  /// to different opacities.
  static LiveTvSectionGround resolveSearchGround({
    required bool backdropEnabled,
  }) => backdropEnabled
      ? LiveTvSectionGround.backdrop
      : LiveTvSectionGround.flat;

  static T? _maybe<T extends Object>() =>
      GetIt.instance.isRegistered<T>() ? GetIt.instance<T>() : null;

  @override
  Widget build(BuildContext context) {
    final prefs = _maybe<UserPreferences>();
    final backdropEnabled = prefs?.get(UserPreferences.backdropEnabled) ?? true;
    final blurAmount =
        (prefs?.get(UserPreferences.browsingBackgroundBlurAmount) ?? 10)
            .toDouble();
    final reduceMotion = systemReduceMotion(context);

    final resolved =
        ground ?? resolveSearchGround(backdropEnabled: backdropEnabled);

    // Opened as a panel over a paused picture (a player host's top menu):
    // the picture IS behind it this time, and the panel's page paints the
    // one scrim over it, so the floor, the artwork and this ground all stand
    // aside (panel_over_picture.dart).
    if (PanelOverPicture.isPanel(context)) return child;

    return Stack(
      fit: StackFit.expand,
      children: [
        // The opaque floor, on EVERY ground without exception. The first pass
        // omitted it on the over-video ground, which is how the screen managed
        // to be completely black on the television: a scrim over nothing.
        // Search never asks for the picture, so there is nothing this can hide.
        ColoredBox(color: AppColorScheme.background),
        // The app's one backdrop, not a copy of one. It reads
        // BackgroundService.ambientUrl, which is sticky: whatever was behind
        // the home screen is still behind this one, and the search screen
        // replaces it as focus moves. See ambient_backdrop.dart.
        if (resolved == LiveTvSectionGround.backdrop)
          KeyedSubtree(
            key: backdropKey,
            child: AmbientBackdrop(
              blurAmount: blurAmount,
              reduceMotion: reduceMotion,
            ),
          ),
        // The ground. A DecoratedBox WITH a child, in a Stack that constrains
        // it tightly. A childless DecoratedBox under loose width constraints
        // takes the smallest width it is allowed, which is zero, and paints
        // nothing at all with no overflow and nothing in the log: that is how
        // the live overlay's own ground was missing for months. The test
        // asserts this box's SIZE before it asserts its colour.
        DecoratedBox(
          key: groundKey,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                LiveTvSectionScaffold.groundColor(
                  resolved,
                ).withValues(alpha: LiveTvSectionScaffold.topAlpha(resolved)),
                LiveTvSectionScaffold.groundColor(
                  resolved,
                ).withValues(alpha: LiveTvSectionScaffold.bottomAlpha(resolved)),
              ],
            ),
          ),
          child: const SizedBox.expand(),
        ),
        child,
      ],
    );
  }
}

/// One card-like surface on the search screen: a keyboard key, the query box,
/// an On TV row.
///
/// Deliberately the Recording Manager's own `recordingSurface` rather than a
/// second recipe with the same numbers in it. That function is `adaptiveGlass`
/// with the app's tint and the exact flat fill these surfaces had before, so
/// a non-glass theme renders what it rendered before and a glass theme gets
/// the same pane Settings, the guide and the Recording Manager draw. The name
/// is the Live TV section's only because that is where the fix landed first.
/// [selected] is the "this is on" state a Watch For row, a chosen option and
/// the card's primary action all need: one tint laid inside the pane rather
/// than a second, flatter material swapped in for it, so the frosted look does
/// not disappear on exactly the rows that matter most. Under Reduce
/// Transparency the tint is opaque, because legibility outranks the glass.
Widget searchSurface(
  BuildContext context, {
  required Widget child,
  double cornerRadius = kSearchRowRadius,
  bool selected = false,
}) => recordingSurface(
  context,
  cornerRadius: cornerRadius,
  child: selected ? _selectedTint(cornerRadius, child) : child,
);

/// One result on the search screen: a result row, a show or film card, a
/// team's games and its Watch For row, the Options row, a recent-search chip.
///
/// Decision D2 (the owner, 2026-09-26): the search screen had glass on glass, the
/// keyboard's keys and the query box as glass and every result under them
/// as glass too. Apple: "Don't use Liquid Glass in the content layer" and
/// "always avoid glass on glass". So there is ONE glass layer, the controls
/// ([searchSurface]: the keys, the query box, the microphone), and on the
/// Liquid Glass look the results are plain themed surfaces with the card
/// treatment ([ContentSurface]) on the search ground. A focused result still
/// lifts and lights; [selected] still lays its tint inside. On every other
/// look this is [searchSurface], the glass the results had before.
Widget searchResultSurface(
  BuildContext context, {
  required Widget child,
  double cornerRadius = kSearchRowRadius,
  bool selected = false,
}) {
  if (!GlassSettings.liquidLook) {
    return searchSurface(
      context,
      cornerRadius: cornerRadius,
      selected: selected,
      child: child,
    );
  }
  return ContentSurface(
    cornerRadius: cornerRadius,
    child: selected ? _selectedTint(cornerRadius, child) : child,
  );
}

Widget _selectedTint(double cornerRadius, Widget child) => DecoratedBox(
  decoration: BoxDecoration(
    color: AppColorScheme.surfaceVariant.withValues(
      alpha: GlassSettings.reduceTransparency ? 1 : 0.6,
    ),
    borderRadius: AppRadius.circular(cornerRadius),
  ),
  child: child,
);

/// Whether a focused row on the search screen should grow.
///
/// [UserPreferences.cardFocusExpansion], with Reduce Motion beating it: a
/// viewer who asked for less movement gets less movement whatever Settings
/// says. Shared with the Recording Manager's rows so the two cannot answer the
/// same question differently.
bool searchExpandOnFocus(BuildContext context) =>
    LiveTvSectionStyle.expandOnFocusOf(context);

/// The corner radius of every rounded surface on this screen except the query
/// box. One number, so a key, a row and a card header cannot end up three
/// different shapes.
const double kSearchRowRadius = 12;

/// The query box's radius. It is a pill, and the same pill the full-width
/// search field on every non-Apple-TV layout already was, so the two layouts
/// do not read as two different controls.
const double kSearchPillRadius = 28;

/// The corner profile every card in this app has, as a scalar.
///
/// `MediaCard` draws itself with `ThemeRegistry.active.borders.cardRadius`.
/// A keyboard key that has to look like it belongs beside those cards takes
/// the same number from the same place rather than a radius of its own: that
/// is the difference between a key and a form field. It moves with the theme,
/// and on the pixel theme `AppRadius` collapses it to square anyway.
double get searchCardRadius =>
    ThemeRegistry.active.borders.cardRadius.topLeft.x;
