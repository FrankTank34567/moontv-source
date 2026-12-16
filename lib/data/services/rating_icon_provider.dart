import '../../l10n/current_app_localizations.dart';

/// How each rating source reads in a ratings row: a neutral glyph and the
/// source's name in plain text, never the source's logo.
///
/// Until 2026-11-16 the row drew each source's own logo (Rotten Tomatoes,
/// IMDb, Metacritic, Letterboxd, Trakt, MyAnimeList, AniList, RogerEbert.com)
/// from `assets/icons/ratings/`, and picked "Certified Fresh", "Verified Hot"
/// and "Must-See" badges by score. Those are the sites' trademarks, and the
/// badges are awards the sites give, not something an app may award from a
/// number. So the logos are gone from the bundle and the badges with them:
/// the row says "Critics 92%", "Audience 88%", "IMDb 7.8".
class RatingIconProvider {
  const RatingIconProvider._();

  /// Whether [source] is an audience score rather than a critics' one, which
  /// decides the row's glyph.
  static bool isAudienceSource(String source) => switch (source) {
    'tomatoes_audience' || 'popcorn' || 'metacriticuser' => true,
    _ => false,
  };

  static String formatRating(String source, double value) {
    return switch (source) {
      'tomatoes' || 'popcorn' || 'tomatoes_audience' ||
      'tmdb' || 'metacritic' || 'metacriticuser' || 'trakt' =>
        '${value.toInt()}%',
      'letterboxd' => '${value.toStringAsFixed(1)}/5',
      'rogerebert' => '${value.toStringAsFixed(1)}/4',
      _ => value.toStringAsFixed(1),
    };
  }

  /// The source's name as a ratings row prints it beside or under the score:
  /// short, plain text. Rotten Tomatoes' two scores read as what they are,
  /// "Critics" and "Audience".
  static String rowLabel(String source) => switch (source) {
    'tomatoes' => 'Critics',
    'tomatoes_audience' || 'popcorn' => 'Audience',
    'metacriticuser' => 'Metacritic users',
    _ => sourceDisplayName(source),
  };

  static String sourceDisplayName(String source) {
    final l10n = currentAppLocalizations();
    return switch (source) {
      'tomatoes' => 'Rotten Tomatoes',
      'tomatoes_audience' || 'popcorn' => 'RT Audience',
      'imdb' => 'IMDb',
      'tmdb' || 'tmdb_episode' => 'TMDB',
      'metacritic' => 'Metacritic',
      'metacriticuser' => 'Metacritic User',
      'trakt' => 'Trakt',
      'letterboxd' => 'Letterboxd',
      'rogerebert' => 'Roger Ebert',
      'myanimelist' => 'MyAnimeList',
      'anilist' => 'AniList',
      'stars' => l10n.communityRating,
      'personal' => l10n.personalRatingMine,
      _ => source,
    };
  }
}
