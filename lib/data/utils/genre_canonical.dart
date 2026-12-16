/// One name per genre, across the three vocabularies this household's server
/// actually reports.
///
/// WHY THIS EXISTS. Measured on the household's Jellyfin 12.1 on 2026-09-19,
/// over all 1858 rows the Recordings screen fetches, the genre strings come
/// from three different places and they do not agree with each other:
///
///   /media/tv       1756 items  Sci-Fi, Sport, Western, Mystery, Animation
///                               (TheMovieDb / OMDb, episode and series)
///   /media/movies     52 items  Science Fiction, Animation, Family
///                               (TheMovieDb, movie)
///   /dvr/recordings   50 items  series, sitcom, Sports, Animated, Children
///                               (raw XMLTV `<category>` off the guide)
///
/// Grouped as they arrive, a genre row arrangement draws "Sci-Fi" and "Science
/// Fiction" as two rows side by side, with the same posters in both.
///
/// THE DVR HALF IS FIXED ON THE SERVER, NOT HERE. /root/server-scripts/
/// server-jellyfin-recording-genres.sh normalises the recording .nfo files and the
/// item rows on a ten minute timer, so "series" and "sitcom" no longer reach
/// the app at all. What that sweep CANNOT fix is the last pair: TheMovieDb
/// calls it "Science Fiction" for a film and "Sci-Fi" for a programme, and a
/// metadata refresh puts its own spelling straight back. That pair is why this
/// fold exists, and why it lives in the client.
///
/// "Sci-Fi" wins over "Science Fiction" because 148 items already carry it
/// against 18, and because it is what the server sweep writes onto recordings,
/// so all three sources land on the same row.
///
/// THIS FOLD NEVER DROPS A GENRE. Deciding that "series" is not a genre at all
/// is the server sweep's job, where the evidence about where the string came
/// from still exists. Here, an unrecognised name is kept and only its casing is
/// settled, so two spellings of one word cannot draw two rows.
library;

/// Raw genre names, folded to lower case, and the one name to show for each.
///
/// Only pairs actually observed on this household's server, or the obvious
/// spelling of one of them, are listed. A guess that merges two genres a
/// viewer thinks of as different is worse than an extra row.
const Map<String, String> _canonicalByFoldedName = <String, String>{
  'sci-fi': 'Sci-Fi',
  'sci fi': 'Sci-Fi',
  'scifi': 'Sci-Fi',
  'science fiction': 'Sci-Fi',
  'science-fiction': 'Sci-Fi',
  'sport': 'Sport',
  'sports': 'Sport',
  'animation': 'Animation',
  'animated': 'Animation',
  'documentary': 'Documentary',
  'documentaries': 'Documentary',
  'reality': 'Reality',
  'reality tv': 'Reality',
  'competition reality': 'Reality',
  'thriller': 'Thriller',
  'suspense': 'Thriller',
  'music': 'Music',
  'musical': 'Music',
  'family': 'Family',
  'kids': 'Family',
  'children': 'Family',
  'game show': 'Game Show',
  'gameshow': 'Game Show',
  // The server sweep writes this one with a lower-case "and"; without the
  // entry the title caser would draw it as "Home And Garden" instead.
  'home and garden': 'Home and Garden',
};

/// The one name to show for [raw].
///
/// An empty or blank name folds to the empty string, which callers treat as
/// "this item told us nothing" rather than as a genre called "".
String canonicalGenreName(String raw) {
  // No separate empty-string guard: a blank name misses the table and the
  // title caser returns it unchanged, so it already comes back empty. A guard
  // here would be a line no test could ever turn red.
  final trimmed = raw.trim();
  final folded = trimmed.toLowerCase();
  final known = _canonicalByFoldedName[folded];
  if (known != null) return known;
  return _titleCase(trimmed);
}

/// Capitalises the first letter of every space- and hyphen-separated part and
/// leaves every other character exactly as it was.
///
/// Leaving the rest alone is deliberate: lower-casing the tail would turn the
/// server's own "Sci-Fi" into "Sci-fi" and reintroduce the duplicate this file
/// exists to remove. Hyphen parts are capitalised too, so a provider's
/// "film-noir" and "Film-Noir" cannot draw two rows.
String _titleCase(String value) {
  String capitalise(String part) => part.isEmpty
      ? part
      : '${part[0].toUpperCase()}${part.substring(1)}';
  return value
      .split(' ')
      .map((word) => word.split('-').map(capitalise).join('-'))
      .join(' ');
}

/// One row's worth of genre: the name to draw, and every spelling the server
/// used for it.
///
/// [sourceNames] is the part that matters at the call site. A genre-scoped
/// browse asks the server for one Genre entity's id, and folding "Science
/// Fiction" into the "Sci-Fi" row without carrying both source names would
/// draw one row and then show only half of what is in it. Look every source
/// name up, and query them all.
class CanonicalGenre {
  const CanonicalGenre(this.name, this.sourceNames);

  /// The name to put on the row.
  final String name;

  /// Every raw spelling that folded into [name], in the order first seen.
  final List<String> sourceNames;

  @override
  String toString() => 'CanonicalGenre($name, $sourceNames)';
}

/// Folds [rawNames] onto one entry per genre, keeping the order in which each
/// canonical name was first seen so an already-sorted list stays sorted.
List<CanonicalGenre> foldGenres(Iterable<String> rawNames) {
  final order = <String>[];
  final sources = <String, List<String>>{};
  for (final raw in rawNames) {
    final name = canonicalGenreName(raw);
    if (name.isEmpty) continue;
    final bucket = sources.putIfAbsent(name, () {
      order.add(name);
      return <String>[];
    });
    final trimmed = raw.trim();
    if (!bucket.contains(trimmed)) bucket.add(trimmed);
  }
  return <CanonicalGenre>[
    for (final name in order) CanonicalGenre(name, sources[name]!),
  ];
}

/// Sums [countsByRawName] onto one total per canonical genre.
///
/// A row that says "Sci-Fi 166" after folding 148 and 18 is the point: two
/// rows saying 148 and 18 is the defect.
Map<String, int> foldGenreCounts(Map<String, int> countsByRawName) {
  final totals = <String, int>{};
  countsByRawName.forEach((raw, count) {
    final name = canonicalGenreName(raw);
    if (name.isEmpty) return;
    totals[name] = (totals[name] ?? 0) + count;
  });
  return totals;
}

/// [entities] grouped onto one entry per canonical genre, in the order each
/// canonical name was first seen, so an already-sorted list stays sorted.
///
/// The genre TILES are built from the server's Genre entities rather than from
/// the strings on the items, and the server has one entity per spelling: the
/// household's box reports a "Sci-Fi" entity and a "Science Fiction" entity,
/// with their own ids and their own counts. Folding the names alone would draw
/// one tile and open only one of the two ids, so the caller is handed every
/// entity behind the name and decides what a tile made of several of them
/// looks like. The fold itself, which has to agree on every surface, is here.
///
/// An entity whose name folds to nothing is dropped: a genre with no name is
/// not a row a viewer can be offered.
List<({String name, List<T> entities})> groupByCanonicalGenre<T>(
  Iterable<T> entities,
  String Function(T entity) nameOf,
) {
  final order = <String>[];
  final grouped = <String, List<T>>{};
  for (final entity in entities) {
    final name = canonicalGenreName(nameOf(entity));
    if (name.isEmpty) continue;
    grouped.putIfAbsent(name, () {
      order.add(name);
      return <T>[];
    }).add(entity);
  }
  return <({String name, List<T> entities})>[
    for (final name in order) (name: name, entities: grouped[name]!),
  ];
}
