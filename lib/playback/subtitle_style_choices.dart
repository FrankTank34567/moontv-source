/// The subtitle looks Settings > Subtitles > Subtitle appearance offers on
/// every device, the Apple TV included, as plain values: the colour presets
/// and the size range. One list, read by that settings screen
/// (subtitle_customization_screen.dart) and by the Style part of the iPhone
/// and iPad players' Subtitles sheet, so the phone offers exactly the looks
/// the television does and the two cannot drift.
///
/// The colours are stored in the same preferences either way
/// (`UserPreferences.subtitlesTextColor`, `subtitlesBackgroundColor`,
/// `subtitleTextStrokeColor`, `subtitlesTextSize`), which are the viewer's
/// own per profile, so a look picked on the phone is the one the phone keeps.
library;

abstract final class SubtitleStyleChoices {
  /// The colour presets, by the name each is listed under. The names are the
  /// settings screen's own (TODO(l10n): they have never been translated).
  static const Map<String, int> colorPresets = {
    'White': 0xFFFFFFFF,
    'Black': 0xFF000000,
    'Yellow': 0xFFFFFF00,
    'Green': 0xFF00FF00,
    'Cyan': 0xFF00FFFF,
    'Red': 0xFFFF0000,
    'Transparent': 0x00000000,
    'Semi-transparent Black': 0x80000000,
  };

  /// The presets a text fill may take: the transparent ones would make the
  /// words disappear.
  static Iterable<MapEntry<String, int>> get textColors =>
      colorPresets.entries.where((e) => (e.value >> 24) & 0xFF != 0);

  /// Every preset, for the background and the outline.
  static Iterable<MapEntry<String, int>> get allColors => colorPresets.entries;

  /// The size slider's range and step (points of the app's own size, before
  /// the picture's height scales it).
  static const double minSize = 12;
  static const double maxSize = 48;
  static const double sizeStep = 2;

  /// One step smaller or larger than [size], held to the range.
  static double stepSize(double size, {required bool larger}) {
    final next = larger ? size + sizeStep : size - sizeStep;
    return next.clamp(minSize, maxSize).toDouble();
  }
}
