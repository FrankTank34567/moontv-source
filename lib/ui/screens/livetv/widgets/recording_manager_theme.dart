import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/screen_header.dart';

/// The Recording Manager's shared surface and the two bounds it still needs of
/// its own.
///
/// the owner, 2026-09-07: *"the interface goes from the user selected one on the main
/// screen, currently glass, to something completely different in the recording
/// mananger."* This file used to answer that with its own colour layer:
/// `recordingManagerBackground`, `recordingManagerOnSurface`,
/// `recordingManagerMutedText`, `recordingRowFill` and `recordingManagerPanel`.
/// Every one of those has been deleted. They were either one-line aliases for
/// [AppColorScheme] members the rest of the app reads directly, or a second
/// copy of something the app already had.
///
/// the owner, 2026-09-11: *"the UI in the recording manager still doesnt match the
/// rest of the app."* The three screens now read [AppColorScheme],
/// [AppTypography] and `FocusableWrapper` the way every other screen does, so
/// what a viewer chose in Settings reaches them by the same route as
/// everywhere else.

/// One card-like surface in the Recording Manager.
///
/// the owner, 2026-09-12: the screens were still drawing every panel and row as a
/// flat `DecoratedBox`, so on the glass theme the manager was the one place in
/// the app that stayed a plain slab while Settings, the guide and the detail
/// screens were all frosted. This routes those surfaces through the app's own
/// [adaptiveGlass], which is what Settings reaches through `adaptiveListSection`
/// and the admin forms reach through `adminGlassGroup`.
///
/// Where the glass look does not apply at all -- `GlassCapability.glassLookActive`
/// is false, meaning a non-glass theme on a non-Apple platform -- [adaptiveGlass]
/// resolves to `GlassTier.solid`, which is literally a `DecoratedBox` filled with
/// [fallbackColor]. Those platforms therefore render exactly what they rendered
/// before. Everywhere else (the glass theme on any platform, and every Apple
/// idiom whatever the theme) this now draws the same pane Settings draws, which
/// is the whole point.
///
/// [context] is passed on so a real blur joins the surrounding `BackdropGroup`
/// and shares one backdrop pass instead of adding a pass per row. Keep the
/// lists that use this bounded: a household's rule list and one editor's
/// options are small, and a long scrolling list should use a flat fill
/// instead (the same rule `adminListCard` documents).
Widget recordingSurface(
  BuildContext context, {
  required Widget child,
  double cornerRadius = 12,
}) {
  return adaptiveGlass(
    context: context,
    cornerRadius: cornerRadius,
    blur: 18,
    tint: AppColorScheme.onSurface.withValues(alpha: 0.04),
    // The exact fill these surfaces had before, so nothing moves on the
    // themes that do not draw glass.
    fallbackColor: AppColorScheme.surface.withValues(alpha: 0.55),
    child: child,
  );
}

/// Grows a length that genuinely has to stay a bound, such as a reserved line
/// of notice text or a glyph gutter the titles align against, by the viewer's
/// current text scale, so the box gets bigger instead of clipping the text
/// inside it.
///
/// the owner, 2026-09-07: *"the entries dont automatically resize like the rest of
/// the interface. ensure all fonts match what the setttings ask them to"* --
/// the screens pinned boxes around text that the app's global `TextScaler` was
/// already growing, so at a larger UI scale the content clipped instead of the
/// box growing.
///
/// This is the same primitive the card grid already sizes itself with
/// (`MediaQuery.textScalerOf(context).scale(...)`; see `MediaCard._lineHeight`
/// in `lib/ui/widgets/media_card.dart`). There is deliberately no second
/// arithmetic for text scaling in this app: prefer letting a row size to its
/// content, and reach for this only where a fixed box is really needed.
double scaledForText(BuildContext context, double base) =>
    MediaQuery.textScalerOf(context).scale(base);

/// The same, with a ceiling.
///
/// For a control whose size is about being hittable rather than about holding
/// text: it has to grow with the viewer's UI scale, but a press target that
/// keeps growing to 80pt square starts pushing the row's own content off a
/// narrow screen. [max] is where growing stops helping.
double scaledForTouch(BuildContext context, double base, {double max = 64}) {
  final scaled = scaledForText(context, base);
  return scaled > max ? max : scaled;
}

/// Width of one recording thumbnail. The height follows from 16:9, and the
/// label block under it is measured by `MediaCard.labelBlockHeight`, so there
/// is no second copy of the card's own arithmetic here.
const double recordingThumbWidth = 200;

/// 16:9, the shape a recorded programme's still really is.
const double recordingThumbAspect = 16 / 9;

/// Height of the artwork alone.
const double recordingThumbHeight = recordingThumbWidth / recordingThumbAspect;

/// The POSTER shape, for a strip whose cards stand for a show rather than for
/// one recording.
///
/// the owner, 2026-09-20: *"using the same pitcure cards as the main screen"*. The
/// home screen draws posters, so a Series or Movies card has to be a poster,
/// and a poster put inside the 16:9 box above is letterboxed into a thin strip
/// with grey either side, which is the exact thing the home rows refuse. The
/// card changes shape with the picture or it is not the same card.
///
/// 2:3 is the poster ratio the rest of the app uses. Width is held a little
/// under the landscape card's so a poster's greater height does not push the
/// row taller than the screen can hold.
const double recordingPosterWidth = 160;
const double recordingPosterAspect = 2 / 3;
const double recordingPosterHeight =
    recordingPosterWidth / recordingPosterAspect;

/// The horizontal gutter every Live TV section screen lays its rows and
/// headings against: Recordings, Schedule, Recording Manager, Suggestions.
/// It is the screen header's gutter ([ScreenHeader.gutter]), so the title
/// every screen draws lines up with the rows under it here.
const double recordingSectionGutter = ScreenHeader.gutter;
