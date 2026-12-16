/// "Just arrived" (Unified Search, 2026-10-17; the server scripts
/// UnifiedSearchPlugin CHANGELOG "arrivals"): the titles this house
/// requested that are in the library now, with when each arrived.
///
/// A SEPARATE interface for the reason `PairingApi` is one: test fakes
/// `implements UnifiedSearchApi` directly. Callers ask `is ArrivalsApi`.
abstract class ArrivalsApi {
  /// `GET /UnifiedSearch/Arrivals?days=`. Null when the server has no such
  /// route (a plugin from before 2026-10-17) or did not answer; an empty
  /// list when it answered and nothing arrived.
  Future<List<Arrival>?> arrivals({int days = 14});
}

/// One requested title that has arrived, as the server says it for the
/// viewer who asked: never one above their age limit.
class Arrival {
  const Arrival({
    required this.itemId,
    required this.arrivedUtc,
    this.mediaType,
    this.tmdbId,
    this.requestedByYou = false,
  });

  /// The Jellyfin item: a film, or a series (a series counts once, when its
  /// first episodes are here).
  final String itemId;

  /// When it arrived. Not the item's DateCreated, which for a delivered file
  /// is the file's own time at the source.
  final DateTime arrivedUtc;

  /// "movie" or "tv".
  final String? mediaType;
  final int? tmdbId;

  /// The viewer asked for it.
  final bool requestedByYou;

  /// Null for a row without an item id or a readable time.
  static Arrival? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['ItemId'];
    final at = raw['ArrivedUtc'];
    if (id is! String || id.isEmpty || at is! String) return null;
    final when = DateTime.tryParse(at);
    if (when == null) return null;
    final tmdb = raw['TmdbId'];
    final type = raw['MediaType'];
    return Arrival(
      itemId: id,
      arrivedUtc: when.toUtc(),
      mediaType: type is String ? type : null,
      tmdbId: tmdb is int ? tmdb : null,
      requestedByYou: raw['RequestedByYou'] == true,
    );
  }
}
