/// One card per show in the home rows that carry episodes.
///
/// the owner, 2026-09-25: "the continue watching and up next card shouldn't
/// recommend the same show a bunch of times. right now there's three handy
/// houses and three fixer lanes."
///
/// Measured the same day on the household's server: `/UserItems/Resume`
/// answered two in-progress episodes of Fixer Lane and two of Handy
/// House (each pair its own item, all four carrying the show's
/// SeriesId), and `/Shows/NextUp` added a third of each. Jellyfin keeps every
/// part-watched episode in its resume list; nothing in the app made the copies.
///
/// The rule: a row keeps ONE card per show, and it is the most relevant
/// episode. Inside a show, an episode with playback progress beats one without
/// (the merged row sorts Next Up's guess by the show's last-played date, which
/// can put a fresh recording above the half-watched episode; the half-watched
/// one is what "continue watching" means). Among equals the first in the row's
/// order wins, which for every row this is applied to is the most recent. The
/// kept card stays where the show first appeared, so the row's order by recency
/// is untouched. A film has no show and is never touched.
library;

import '../models/aggregated_item.dart';

/// The identity two cards are the same show under.
///
/// The server's SeriesId when the item has one. When it does not (a recording
/// the server filed without its series link), the series name, normalised, so
/// two recordings of the same show still meet. Null for anything that is not
/// an episode of something: a film, a programme, a channel.
String? seriesKeyOf(AggregatedItem item) {
  final id = item.seriesId?.trim();
  if (id != null && id.isNotEmpty) return 'id:$id';
  final name = normalizedSeriesName(item.seriesName);
  if (name.isEmpty) return null;
  return 'name:$name';
}

final RegExp _wordChar = RegExp(r'[\p{L}\p{N}]', unicode: true);

/// Lower case, one space between words, letters and digits only, so
/// "Fixer Lane", "fixer lane " and "Fixer Lane!" are one show.
String normalizedSeriesName(String? raw) {
  if (raw == null) return '';
  final buffer = StringBuffer();
  var pendingSpace = false;
  for (final rune in raw.toLowerCase().runes) {
    final ch = String.fromCharCode(rune);
    if (_wordChar.hasMatch(ch)) {
      if (pendingSpace && buffer.isNotEmpty) buffer.write(' ');
      pendingSpace = false;
      buffer.write(ch);
    } else {
      pendingSpace = true;
    }
  }
  return buffer.toString();
}

/// Whether the viewer has started this one: a played percentage or a playback
/// position above zero.
bool hasPlaybackProgress(AggregatedItem item) {
  final pct = item.playedPercentage;
  if (pct != null && pct > 0) return true;
  final userData = item.rawData['UserData'];
  if (userData is Map) {
    final ticks = userData['PlaybackPositionTicks'];
    if (ticks is num && ticks > 0) return true;
  }
  return false;
}

/// Collapses [items] to one card per show. See the library doc for the rule.
List<AggregatedItem> oneCardPerSeries(List<AggregatedItem> items) {
  // Slot in the output for each show, and the card currently holding it.
  final slotOf = <String, int>{};
  final out = <AggregatedItem?>[];
  for (final item in items) {
    final key = seriesKeyOf(item);
    if (key == null) {
      out.add(item);
      continue;
    }
    final slot = slotOf[key];
    if (slot == null) {
      slotOf[key] = out.length;
      out.add(item);
      continue;
    }
    final holder = out[slot]!;
    if (!hasPlaybackProgress(holder) && hasPlaybackProgress(item)) {
      out[slot] = item;
    }
  }
  return out.whereType<AggregatedItem>().toList(growable: false);
}
