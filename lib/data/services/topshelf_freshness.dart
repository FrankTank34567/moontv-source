/// Which Top Shelf entries are still worth showing at a given moment.
///
/// the owner, 2026-11-30: "the top shelf recommendations have been recommending
/// stale sports games for a while now. Sports games should only be
/// recommended until the day of their broadcast." And: keep the shelf fresh
/// "while still suggesting at least one thing the user has been watching".
///
/// WHY THE GAMES WENT STALE. Every shelf entry that was not a live airing
/// carried only a time to live measured from the snapshot's `generatedAt`
/// (24 h for Continue Watching, Up next and the recordings, 72 h for the
/// library rows). The app rewrites the snapshot every time it runs, so that
/// clock restarted with every write, and nothing ever asked how old the
/// entry ITSELF was. A recorded game sits in Up next (each game is an
/// "episode" of "NFL Football"), in Continue Watching, in the Recordings row,
/// in "New for you" and in New Recordings (unseen = new, forever) for as long
/// as the server lists it there, which is weeks. The live sports row itself
/// was never the problem: the extension drops a game at its broadcast end.
///
/// THE RULES, the same here (applied when the app writes the snapshot) and
/// in the extension (`tvos/MoonfinTopShelf/TopShelfFreshness.swift`, applied
/// every time tvOS asks, because the app may not run for days). Both are
/// pinned to the same cases in test/fixtures/topshelf_freshness_cases.json.
///
///  1. Each id once, first section wins; an id the extension already put up
///     top (a live game) is not repeated.
///  2. An entry past its `expiresAt`, or past `generatedAt + ttlSeconds`, is
///     gone (as before).
///  3. A SPORTS entry (`sport: true`) is shown only through the end of the
///     local day its broadcast started (`broadcastStart`), or until its
///     broadcast ends if that is later (a game running past midnight is not
///     cut off while it is on). One with no broadcast start is never shown:
///     a game that cannot be dated cannot be shown to be fresh.
///  4. An entry with `since` (when it was added, or last played) and
///     `maxAgeSeconds` is gone once it is older than that
///     ([TopShelfFreshnessRules]).
///  5. KEEP ONE WATCHING: in the `watching` section (Continue Watching and Up
///     next), when rule 4 alone would empty it, its first entry that passed
///     rules 1 to 3 stays. Never one a hard rule removed: a game past its day
///     or a snapshot past its date is not brought back by this.
///  6. Each section is capped, empty sections are dropped, and when there are
///     more sections than room the watching section is never the one cut.
library;

/// The ages the shelf allows. Configurable: [TopShelfService
/// .buildCachePayload] takes one, and the values travel in the snapshot
/// (`maxAgeSeconds` on each entry), so the extension needs no change to
/// follow a new choice.
class TopShelfFreshnessRules {
  const TopShelfFreshnessRules({
    this.watchingMaxAge = const Duration(days: 30),
    this.freshMaxAge = const Duration(days: 14),
  });

  /// The rules the app ships with.
  static const TopShelfFreshnessRules standard = TopShelfFreshnessRules();

  /// Continue Watching / Up next: since it was last played. A month: a show
  /// somebody is part way through is still theirs after a fortnight away,
  /// one untouched for a season is not (and rule 5 keeps one anyway).
  final Duration watchingMaxAge;

  /// "New for you" (new recordings, arrivals, the recordings and the library
  /// rows): since it was added. Two weeks: past that it is not new.
  final Duration freshMaxAge;
}

/// Seconds since the epoch of the midnight that ends the day [startSeconds]
/// falls on: the device's local day, or the day at [utcOffset] when a test
/// names one.
int topShelfBroadcastDayEnd(int startSeconds, {Duration? utcOffset}) {
  if (utcOffset == null) {
    final local = DateTime.fromMillisecondsSinceEpoch(startSeconds * 1000);
    // DateTime normalises day + 1 across a month end; a local constructor
    // lands on the real midnight across a daylight saving change.
    return DateTime(local.year, local.month, local.day + 1)
            .millisecondsSinceEpoch ~/
        1000;
  }
  final shifted = DateTime.fromMillisecondsSinceEpoch(
    startSeconds * 1000,
    isUtc: true,
  ).add(utcOffset);
  final midnight = DateTime.utc(shifted.year, shifted.month, shifted.day + 1);
  return midnight.subtract(utcOffset).millisecondsSinceEpoch ~/ 1000;
}

/// When a sports entry leaves the shelf (rule 3), or null when it has no
/// broadcast start and so may not be shown at all.
int? topShelfSportsExpiry({
  int? broadcastStart,
  int? broadcastEnd,
  Duration? utcOffset,
}) {
  if (broadcastStart == null) return null;
  final dayEnd = topShelfBroadcastDayEnd(broadcastStart, utcOffset: utcOffset);
  return (broadcastEnd != null && broadcastEnd > dayEnd)
      ? broadcastEnd
      : dayEnd;
}

int? _int(Object? v) => switch (v) {
  final int i => i,
  final num n => n.toInt(),
  _ => null,
};

/// Rules 2 and 3: whether [entry] is still allowed at [now], before age.
bool _passesHardRules(
  Map<String, dynamic> entry, {
  required int generatedAt,
  required int now,
  Duration? utcOffset,
}) {
  final expiresAt = _int(entry['expiresAt']);
  if (expiresAt != null && expiresAt <= now) return false;
  final ttl = _int(entry['ttlSeconds']);
  if (ttl != null && generatedAt + ttl <= now) return false;
  if (entry['sport'] == true) {
    final until = topShelfSportsExpiry(
      broadcastStart: _int(entry['broadcastStart']),
      broadcastEnd: _int(entry['broadcastEnd']),
      utcOffset: utcOffset,
    );
    if (until == null || until <= now) return false;
  }
  return true;
}

/// Rule 4: whether [entry] has outlived its own age limit at [now].
bool _isAged(Map<String, dynamic> entry, int now) {
  final since = _int(entry['since']);
  final maxAge = _int(entry['maxAgeSeconds']);
  if (since == null || maxAge == null) return false;
  return now - since > maxAge;
}

/// The snapshot's [sections] as the shelf shows them at [now] (seconds since
/// the epoch): rules 1 to 6 above. Each section is a copy carrying only the
/// entries kept, in their order. [shownFirst] are ids already on the shelf
/// above these sections (the live sports row). Pure.
List<Map<String, dynamic>> topShelfSectionsAt(
  List<Map<String, dynamic>> sections, {
  required int generatedAt,
  required int now,
  Set<String> shownFirst = const {},
  int maxSections = 5,
  int maxItemsPerSection = 12,
  Duration? utcOffset,
}) {
  if (maxSections <= 0) return const [];
  final seen = <String>{...shownFirst};
  final kept = <Map<String, dynamic>>[];
  for (final section in sections) {
    final raw = section['items'];
    if (raw is! List) continue;
    final watching = section['watching'] == true;
    final items = <Map<String, dynamic>>[];
    Map<String, dynamic>? firstAged;
    for (final entry in raw.whereType<Map<String, dynamic>>()) {
      final id = entry['id'];
      if (id is! String || id.isEmpty || seen.contains(id)) continue;
      if (!_passesHardRules(
        entry,
        generatedAt: generatedAt,
        now: now,
        utcOffset: utcOffset,
      )) {
        continue;
      }
      if (_isAged(entry, now)) {
        firstAged ??= entry;
        continue;
      }
      if (items.length >= maxItemsPerSection) continue;
      items.add(entry);
      seen.add(id);
    }
    if (items.isEmpty && watching && firstAged != null) {
      items.add(firstAged);
      seen.add(firstAged['id'] as String);
    }
    if (items.isEmpty) continue;
    kept.add({...section, 'items': items});
  }
  // Rule 6: too many sections, and the watching section is never cut.
  while (kept.length > maxSections) {
    final cut = kept.lastIndexWhere((s) => s['watching'] != true);
    kept.removeAt(cut < 0 ? kept.length - 1 : cut);
  }
  return kept;
}
