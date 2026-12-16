/// Home's row spacing levels for Modern rows (the "Home Row Padding" slider,
/// `UserPreferences.modernHomeRowsPadding`).
///
/// the owner, 2026-10-23: "Even with spacing turned all the way down, I'd like more
/// room with more condensed spacing between rows, so that we can fit more on
/// the Home Screen like suggestions and discovery." His Apple TV already had
/// the slider at its old minimum (360, read from the server 2026-10-24), and
/// that still showed two rows: every row kept room for the focused card's
/// ratings and three lines of description (about 200 px under the posters),
/// though only one card on the screen ever draws them.
///
/// So below the old minimum there is now a Compact level ([compact], the new
/// minimum of the slider): the room under every row is the card's own title
/// and subtitle, the focused card shows its title and subtitle like the
/// others (its ratings and description stay on its page), the headings sit
/// tighter, and the posters are drawn at [compactPosterScale] of their size,
/// a little smaller but still large across the room. On the Apple TV canvas a
/// third row comes into view (test/ui/screens/home/home_density_test.dart).
abstract final class HomeRowDensity {
  /// The slider's ends and step.
  static const int modernMax = 560;
  static const int oldModernMin = 360;
  static const int compact = 300;
  static const int step = 20;

  /// The slider's divisions from [compact] to [modernMax].
  static const int modernDivisions = (modernMax - compact) ~/ step;

  /// Whether this setting is the Compact level.
  static bool isCompact(int padding) => padding < oldModernMin;

  /// The posters' size at the Compact level, against the usual.
  static const double compactPosterScale = 0.85;

  /// The heading's padding above and below its title.
  static const double headingTop = 6;
  static const double headingBottom = 1;
  static const double compactHeadingTop = 2;
  static const double compactHeadingBottom = 0;

  /// What the setting adds to (or takes from) a Modern row's height: the
  /// usual `(padding - 400)` between -40 and +200, and at the Compact level
  /// nothing, since the row is then exactly its content and anything less
  /// would draw one row over the next.
  static double modernOffset(int padding) =>
      isCompact(padding) ? 0.0 : (padding - 400.0).clamp(-40.0, 200.0);
}
