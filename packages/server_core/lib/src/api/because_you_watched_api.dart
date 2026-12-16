/// "Because you watched" (Unified Search, 2026-10-24; the server scripts
/// the design notes "Because you watched"): each person's own
/// list of titles in this house's library that are like what they watch,
/// worked out overnight by the house's local AI and re-checked by the plugin
/// as it answers (the age limit, nothing started since, never CALM!).
///
/// A SEPARATE interface for the reason [ArrivalsApi] is one: test fakes
/// `implements UnifiedSearchApi` directly. Callers ask `is BecauseYouWatchedApi`.
abstract class BecauseYouWatchedApi {
  /// `GET /UnifiedSearch/BecauseYouWatched?userId=&limit=`. Null when the
  /// server has no such route (a plugin from before 2026-10-24) or did not
  /// answer; otherwise the list as the server sent it.
  Future<BecauseYouWatchedList?> becauseYouWatched({
    required String userId,
    int limit = 20,
  });
}

/// The answer: `{Ready, UserId, GeneratedUtc, Items: [...]}`. [ready] false
/// means the list has not been made for this person (the row is hidden); an
/// empty [items] means nothing yet for them.
class BecauseYouWatchedList {
  const BecauseYouWatchedList({
    required this.ready,
    this.userId,
    this.generatedUtc,
    this.items = const <BecauseYouWatchedItem>[],
  });

  final bool ready;
  final String? userId;
  final DateTime? generatedUtc;
  final List<BecauseYouWatchedItem> items;

  /// Whether Home shows the row at all.
  bool get showsRow => ready && items.isNotEmpty;

  factory BecauseYouWatchedList.fromJson(Object? raw) {
    if (raw is! Map) return const BecauseYouWatchedList(ready: false);
    final at = raw['GeneratedUtc'];
    final list = raw['Items'];
    final user = raw['UserId'];
    return BecauseYouWatchedList(
      ready: raw['Ready'] == true,
      userId: user is String && user.isNotEmpty ? user : null,
      generatedUtc: at is String ? DateTime.tryParse(at)?.toUtc() : null,
      items: [
        if (list is List)
          for (final item in list) ?BecauseYouWatchedItem.fromJson(item),
      ],
    );
  }
}

/// One suggestion: a library item and the server's own sentence for why
/// ("Because you watched Starport Harbor"), shown as it is.
class BecauseYouWatchedItem {
  const BecauseYouWatchedItem({
    required this.itemId,
    this.name,
    this.type,
    this.year,
    this.officialRating,
    this.reason,
    this.becauseOf,
    this.becauseKind,
    this.score,
  });

  final String itemId;
  final String? name;

  /// "Movie" or "Series".
  final String? type;
  final int? year;
  final String? officialRating;

  /// The reason line, verbatim.
  final String? reason;

  /// The title (or rule) the suggestion comes from, and what kind of seed
  /// it was (watched, favourite, watch-for, learned).
  final String? becauseOf;
  final String? becauseKind;
  final double? score;

  /// Null for an entry without an item id.
  static BecauseYouWatchedItem? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['ItemId'];
    if (id is! String || id.isEmpty) return null;
    String? str(String key) {
      final v = raw[key];
      if (v is! String) return null;
      final t = v.trim();
      return t.isEmpty ? null : t;
    }

    final year = raw['Year'];
    final score = raw['Score'];
    return BecauseYouWatchedItem(
      itemId: id,
      name: str('Name'),
      type: str('Type'),
      year: year is num ? year.toInt() : null,
      officialRating: str('OfficialRating'),
      reason: str('Reason'),
      becauseOf: str('BecauseOf'),
      becauseKind: str('BecauseKind'),
      score: score is num ? score.toDouble() : null,
    );
  }
}
