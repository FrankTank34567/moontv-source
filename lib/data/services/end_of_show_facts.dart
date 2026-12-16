import 'package:server_core/server_core.dart';

import '../../playback/end_of_show.dart';
import '../../playback/in_progress_recording.dart';
import '../repositories/unified_search_repository.dart';
import 'recently_deleted_availability.dart';
import 'season_finale_check.dart';

/// The end-of-show facts for one item, asked of the server, for a player that
/// does not already hold them (the phone's; the TV host reads its own).
///
/// Three questions, each the server's own answer:
///  * is it a recording file at all: the keep-mark route can see and change
///    its file (`KeepMark.isOffered`), which a library film and a channel are
///    not, and which a profile with no rights over recordings is refused;
///  * may this viewer delete it, and is it still being recorded: the item's
///    own `CanDelete` and `Status`/`Type`;
///  * can a delete be undone here ([RecentlyDeletedAvailability]).
///
/// Never throws. Anything unanswered is [EndOfShowFacts.none], which asks
/// nothing, so a player leaves exactly as before.
Future<EndOfShowFacts> loadEndOfShowFacts({
  required MediaServerClient client,
  required String itemId,
}) async {
  if (itemId.isEmpty) return EndOfShowFacts.none;
  try {
    final mark = await UnifiedSearchRepository(client).keepMark(itemId);
    if (mark == null || !mark.isOffered) {
      // Awaited here: a future returned from inside a try is not the try's
      // to catch, and this function never throws.
      return await _libraryEpisodeFacts(client: client, itemId: itemId);
    }
    final item = await client.itemsApi.getItem(itemId);
    if (item.isEmpty) return EndOfShowFacts.none;
    final recentlyDeleted = await RecentlyDeletedAvailability.check(client);
    final series = item['SeriesName']?.toString().trim() ?? '';
    return EndOfShowFacts(
      isRecording: true,
      inProgress: InProgressRecording.isRecordingNow(item),
      canDelete: item['CanDelete'] == true,
      kept: mark.kept,
      recentlyDeleted: recentlyDeleted,
      title: series.isNotEmpty ? series : (item['Name']?.toString() ?? ''),
    );
  } catch (_) {
    return EndOfShowFacts.none;
  }
}

/// An episode of a show from the library or delivered here (2026-12-06; the owner:
/// "For non recordings, ask after seasons"): asked about only at the last
/// episode of its season this house holds ([isSeasonFinaleAtHouse]).
Future<EndOfShowFacts> _libraryEpisodeFacts({
  required MediaServerClient client,
  required String itemId,
}) async {
  final item = await client.itemsApi.getItem(itemId);
  if (item.isEmpty || item['Type']?.toString() != 'Episode') {
    return EndOfShowFacts.none;
  }
  final finale = await isSeasonFinaleAtHouse(client: client, item: item);
  if (!finale) return EndOfShowFacts.none;
  final recentlyDeleted = await RecentlyDeletedAvailability.check(client);
  final series = item['SeriesName']?.toString().trim() ?? '';
  final season = item['ParentIndexNumber'];
  final seasonNumber = season is num ? season.toInt() : null;
  String server;
  try {
    server = client.baseUrl;
  } catch (_) {
    server = '';
  }
  return EndOfShowFacts(
    isLibraryEpisode: true,
    seasonFinale: true,
    seasonNumber: seasonNumber,
    seasonKey: SeasonEndMemory.keyFor(
      server: server,
      userId: client.userId,
      seriesId: item['SeriesId']?.toString(),
      season: seasonNumber,
    ),
    canDelete: item['CanDelete'] == true,
    recentlyDeleted: recentlyDeleted,
    title: series.isNotEmpty ? series : (item['Name']?.toString() ?? ''),
  );
}
