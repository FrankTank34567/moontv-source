// TODO(l10n): plain English until the About screen strings are revisited, the
// way support_dialog.dart keeps kSourceCodeNotice. The TMDB sentence must stay
// word for word in every language: it is TMDB's own required notice.

/// Settings > About > Data sources: who the information on screen comes from,
/// as their terms ask (the owner, 2026-11-16).
///
/// * TMDB: its logo, smaller than Moon TV's own mark, and the exact sentence
///   from TMDB's API terms (themoviedb.org/api-terms-of-use, "Attribution").
/// * Open Library: a courtesy line and a link. The book Discover tab reads
///   its lists, covers and descriptions (Google Books was dropped the same
///   day, so Open Library is the only book catalogue asked).
abstract final class DataSourcesWords {
  static const String title = 'Data sources';
  static const String subtitle = 'Where film, series and book details come from';

  static const String tmdbName = 'TMDB';

  /// TMDB's required notice, verbatim. Do not reword.
  static const String tmdbNotice =
      'This application uses TMDB and the TMDB APIs but is not endorsed, '
      'certified, or otherwise approved by TMDB.';
  static const String tmdbUrl = 'https://www.themoviedb.org';

  static const String openLibraryName = 'Open Library';
  static const String openLibraryCourtesy =
      'Book lists, covers and descriptions courtesy of Open Library.';
  static const String openLibraryUrl = 'https://openlibrary.org';
}

/// The TMDB logo shown beside [DataSourcesWords.tmdbNotice]. Kept at TMDB's
/// own art, never recoloured or cropped.
const String kTmdbLogoAsset = 'assets/icons/tmdb.png';

/// How tall the TMDB logo is drawn: well under the About screen's Moon TV
/// mark (72), as TMDB's terms ask that it be less prominent than the app's.
const double kTmdbLogoHeight = 36;
