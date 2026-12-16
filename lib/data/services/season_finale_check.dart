import 'package:server_core/server_core.dart';

import '../../playback/end_of_show.dart';

/// Whether [item] (a library or delivered episode, the server's own copy)
/// is the last episode of its season that this house holds (2026-12-06;
/// the owner: "For non recordings, ask after seasons"; the coordinator: the
/// highest-numbered episode of that season present at the house, so a
/// season that is not whole here still ends at its last episode here).
///
/// Asks the server for the season's episodes and leaves out the ones that
/// are only listed (Jellyfin's missing episodes: `LocationType` "Virtual").
/// Never throws; anything unanswered is false, which asks nothing.
Future<bool> isSeasonFinaleAtHouse({
  required MediaServerClient client,
  required Map<String, dynamic> item,
}) async {
  if (item['Type']?.toString() != 'Episode') return false;
  final seriesId = item['SeriesId']?.toString() ?? '';
  if (seriesId.isEmpty) return false;
  final season = _int(item['ParentIndexNumber']);
  final episode = _int(item['IndexNumber']);
  if (season == null || episode == null) return false;
  final seasonId = item['SeasonId']?.toString();
  try {
    final answer = await client.itemsApi.getEpisodes(
      seriesId,
      seasonId: (seasonId ?? '').isEmpty ? null : seasonId,
      fields: 'LocationType',
    );
    final rows = answer['Items'];
    if (rows is! List) return false;
    final present = <int>[];
    for (final r in rows) {
      if (r is! Map) continue;
      if (r['LocationType']?.toString() == 'Virtual') continue;
      if (r['IsMissing'] == true) continue;
      if (_int(r['ParentIndexNumber']) != season) continue;
      final n = _int(r['IndexNumberEnd']) ?? _int(r['IndexNumber']);
      if (n != null) present.add(n);
    }
    return SeasonFinale.isLastPresent(
      episode: episode,
      episodeEnd: _int(item['IndexNumberEnd']),
      present: present,
    );
  } catch (_) {
    return false;
  }
}

int? _int(Object? v) => v is num ? v.toInt() : int.tryParse('${v ?? ''}');
