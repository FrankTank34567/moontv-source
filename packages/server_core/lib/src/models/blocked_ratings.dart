/// Settings > Account > Blocked Ratings, applied to everything the server
/// sends (the owner, 2026-11-21: "BLOCK EVERYWHERE, per profile").
///
/// The ratings come from the signed-in profile's own choice (the app sets
/// [provider] once; the value is kept per server and profile in the app's
/// preferences). Every list answer loses the titles carrying one of them
/// ([filterResponse]): the library, search, recordings, Home's rows. A
/// single title asked for by id ([blocksItem]) is answered as the server
/// answers a title a profile's age limit hides: not found. Programmes and
/// channels stay in lists, because the guide shows a blocked programme as
/// withheld, the way it covers one an age limit withholds (the app's
/// AgeScopeGuide); search still drops them.
library;

/// What the signed-in profile blocked, upper case.
abstract final class BlockedRatings {
  /// Reads the signed-in profile's blocked ratings (a comma separated list
  /// as stored), or null when nothing is set. Set once by the app.
  static String Function()? provider;

  /// The blocked ratings now, upper case and trimmed.
  static Set<String> get current => parse(provider?.call());

  /// A stored comma separated list as a set.
  static Set<String> parse(String? csv) {
    if (csv == null || csv.trim().isEmpty) return const <String>{};
    return {
      for (final r in csv.split(','))
        if (r.trim().isNotEmpty) r.trim().toUpperCase(),
    };
  }

  /// Whether [rating] is one of [blocked]. An unrated title never is.
  static bool blocks(Object? rating, Set<String> blocked) {
    if (blocked.isEmpty || rating is! String) return false;
    final r = rating.trim().toUpperCase();
    return r.isNotEmpty && blocked.contains(r);
  }

  /// Rows a list keeps whatever their rating: the guide's programmes and
  /// channels (shown as withheld instead), bookings, and things that are
  /// not titles.
  static const Set<String> _keptTypes = {
    'Program',
    'TvProgram',
    'LiveTvProgram',
    'TvChannel',
    'LiveTvChannel',
    'Channel',
    'Timer',
    'SeriesTimer',
    'Person',
    'Studio',
    'Genre',
    'MusicGenre',
    'MusicArtist',
    'UserView',
    'CollectionFolder',
    'Folder',
  };

  /// Whether a title row from a list is blocked for the profile.
  static bool isBlockedRow(Map<dynamic, dynamic> row, Set<String> blocked) {
    if (blocked.isEmpty) return false;
    final type = row['Type']?.toString();
    if (type != null && _keptTypes.contains(type)) return false;
    return blocks(row['OfficialRating'], blocked);
  }

  /// Takes the blocked titles out of a list answer, in place. [data] is the
  /// decoded body: an `Items` list (the library, recordings, Home's rows),
  /// a bare list, or the household search's `Results` and `Entities` (where
  /// a programme goes too: search is not the guide). Returns [data].
  static Object? filterResponse(Object? data, {Set<String>? blocked}) {
    final b = blocked ?? current;
    if (b.isEmpty) return data;
    if (data is Map) {
      final items = data['Items'];
      if (items is List) {
        final before = items.length;
        items.removeWhere((row) => row is Map && isBlockedRow(row, b));
        final removed = before - items.length;
        final total = data['TotalRecordCount'];
        if (removed > 0 && total is int && total >= removed) {
          data['TotalRecordCount'] = total - removed;
        }
      }
      for (final key in const ['Results', 'Entities']) {
        final list = data[key];
        if (list is List) {
          list.removeWhere(
            (row) => row is Map && blocks(row['OfficialRating'], b),
          );
        }
      }
    } else if (data is List) {
      data.removeWhere((row) => row is Map && isBlockedRow(row, b));
    }
    return data;
  }

  static final RegExp _singleItem = RegExp(r'/Items/[0-9A-Za-z-]{8,}$');

  /// Whether an answer to [path] is one title asked for by id whose rating
  /// is blocked: the app then treats it as not found.
  static bool blocksItem(String path, Object? data, {Set<String>? blocked}) {
    if (!_singleItem.hasMatch(path) || data is! Map) return false;
    if (data['Items'] is List) return false;
    final b = blocked ?? current;
    return isBlockedRow(data, b);
  }
}
