import 'package:intl/intl.dart';

import '../data/models/aggregated_item.dart';

/// "First aired June 9, 2026" for an episode, or null when there is nothing
/// honest to say.
///
/// WHY THIS EXISTS. The detail screen showed only `productionYear`, so a
/// rerun recorded months after it went out read as the year it was made and
/// nothing more. A household watching a recording wants to know when the
/// programme first went out, which is not the day the box caught it. Jellyfin
/// already carries both and they genuinely differ: measured on this server,
/// "Pip in the Park S01E39" has PremiereDate 2026-06-09 against DateCreated
/// 2026-09-20.
///
/// DO NOT CALL `toLocal()` ON THIS VALUE, and the reason is not obvious.
/// `DateTime.tryParse` keeps the trailing Z, so [AggregatedItem.premiereDate]
/// is a UTC instant and `DateFormat` reads its UTC fields. Jellyfin stores
/// these inconsistently: some are a date at midnight UTC, some are midnight
/// local expressed as UTC, some are a real timestamp. Measured on three real
/// items here, the UTC calendar date is right for all three and a local
/// conversion is wrong for two of them:
///
///   Night Desk S28E37   2026-09-20T00:00:00Z  UTC Sep 20 correct, local Sep 19 wrong
///   Pip in the Park     2026-06-09T04:00:00Z  UTC Jun  9 correct, local Jun  9 correct
///   Winter Candles   2025-11-30T01:55:18Z  UTC Nov 30 correct, local Nov 29 wrong
///
/// So the field is read as a plain calendar date, never as an instant. A
/// future reader who "fixes" the missing toLocal() will move two dates in
/// three back by a day.
///
/// EPISODES ONLY. "First aired" is the wrong words for a film, and for a
/// series the useful date is the year it began, which the row already shows.
String? firstAiredLabel(AggregatedItem item, {String? locale}) {
  if (item.type != 'Episode') return null;
  final date = item.premiereDate;
  if (date == null) return null;
  // A year of 1 or 1970 is Jellyfin's way of saying it does not know, and
  // telling a household a programme first aired in 1970 is worse than saying
  // nothing at all.
  if (date.year <= 1970) return null;
  return DateFormat.yMMMMd(locale).format(date);
}
