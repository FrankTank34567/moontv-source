import 'package:server_core/server_core.dart';

import '../models/aggregated_item.dart';
import '../services/hidden_channels.dart';

class SearchRepository {
  final MediaServerClient _client;

  static const _searchFields =
      'Type,UserData,ProductionYear,SeriesName,ParentIndexNumber,IndexNumber,'
      'AlbumArtist,Album,ImageTags,BackdropImageTags,ParentBackdropItemId,'
      'ParentBackdropImageTags,SeriesId,SeriesPrimaryImageTag,ChannelInfo';
  // ChannelInfo (2026-09-13) is what makes Jellyfin fill in ChannelName on a
  // Recording item, which the search row needs so an existing recording can
  // say which channel it came from (owner instruction). Without the field
  // Jellyfin simply omits it and the line silently loses its channel.

  SearchRepository(this._client);

  Future<List<String>> suggest(
    String query, {
    String? parentId,
    int limit = 5,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const [];
    if (trimmed.toLowerCase().startsWith('studio:')) return const [];
    final normalizedQuery = trimmed.toLowerCase();

    final response = await _client.itemsApi.getItems(
      searchTerm: trimmed,
      parentId: parentId,
      includeItemTypes: const ['Movie', 'Series', 'Person'],
      limit: limit,
      recursive: true,
      fields: 'Type',
    );

    final items = response['Items'] as List? ?? const [];
    final seen = <String>{};
    final suggestions = <String>[];
    for (final item in items) {
      final data = item as Map<String, dynamic>;
      final name = (data['Name'] as String?)?.trim();
      if (name == null || name.isEmpty) continue;
      final key = name.toLowerCase();
      if (key == normalizedQuery) continue;
      if (seen.add(key)) {
        suggestions.add(name);
      }
      if (suggestions.length >= limit) break;
    }

    return suggestions;
  }

  /// Every film, series and video under [parentId] (the whole server when
  /// null), for the title matcher in [SearchViewModel] to read when Jellyfin's
  /// own search misses what was typed ("dans diner" for "Dan's Diner",
  /// "starman" for "Star-Man: Homecoming"; lib/util/title_match.dart).
  /// Asked as the viewer, so a title above their age limit is never here.
  /// Episodes are left out: Jellyfin's own search finds those, and a series
  /// library holds thousands of them.
  Future<List<AggregatedItem>> listTitles({
    String? parentId,
    int limit = 5000,
  }) async {
    final response = await _client.itemsApi.getItems(
      parentId: parentId,
      includeItemTypes: const ['Movie', 'Series', 'Video', 'MusicVideo'],
      limit: limit,
      recursive: true,
      fields: '$_searchFields,SortName,OriginalTitle',
      enableTotalRecordCount: false,
    );
    final items = response['Items'] as List? ?? const [];
    return [
      for (final item in items)
        if (item is Map)
          AggregatedItem(
            id: item['Id']?.toString() ?? '',
            serverId: item['ServerId']?.toString() ?? '',
            rawData: item.cast<String, dynamic>(),
          ),
    ];
  }

  /// People are not returned by the global `/Items` recursive query, so they
  /// need the dedicated `/Persons` endpoint. Results are tagged `Person` so the
  /// UI renders them as circular avatars and groups them correctly.
  Future<List<AggregatedItem>> searchPeople(
    String query, {
    int limit = 24,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty || trimmed.toLowerCase().startsWith('studio:')) {
      return const [];
    }

    final response = await _client.itemsApi.getPersons(
      searchTerm: trimmed,
      limit: limit,
      fields: 'PrimaryImageAspectRatio',
      enableImageTypes: 'Primary',
    );

    final items = response['Items'] as List? ?? const [];
    return items.map((item) {
      final data = Map<String, dynamic>.from(item as Map);
      data['Type'] ??= 'Person';
      return AggregatedItem(
        id: data['Id']?.toString() ?? '',
        serverId: data['ServerId']?.toString() ?? '',
        rawData: data,
      );
    }).toList();
  }

  /// Live TV channels never come back from the recursive items search, so
  /// channel search fetches the lineup and filters by name client-side.
  ///
  /// Channels the household hid (Settings > Live TV > Channels) are left out,
  /// so search never offers one. Tags are asked for to know which those are.
  Future<List<AggregatedItem>> fetchLiveTvChannels() async {
    final response = await _client.liveTvApi.getChannels(
      fields: 'ImageTags,Tags',
      enableTotalRecordCount: false,
      userId: _client.userId,
    );
    final items = [
      for (final item in response['Items'] as List? ?? const [])
        Map<String, dynamic>.from(item as Map),
    ];
    HiddenChannels.noteLineup(items, client: _client);
    return items.where((raw) => !HiddenChannels.isHiddenRaw(raw)).map((data) {
      data['Type'] ??= 'TvChannel';
      return AggregatedItem(
        id: data['Id']?.toString() ?? '',
        serverId: data['ServerId']?.toString() ?? '',
        rawData: data,
      );
    }).toList();
  }

  /// How many guide airings [searchProgrammes] reads to find its titles.
  static const programmeAiringsRead = 500;

  /// Guide programmes whose title holds [query], for a server without the
  /// household's search (Unified Search) to answer "when is it on".
  ///
  /// Jellyfin's `/Items` does answer a programme search, but only when asked
  /// for programmes alone (measured on a stock 12.1.0, 2026-11-15: "Cartoon"
  /// answers 33 airings with `IncludeItemTypes=LiveTvProgram`; a mixed type
  /// list, or none, answers one airing at most, sometimes from the past;
  /// `/LiveTv/Programs` ignores `SearchTerm` and `/Search/Hints` answers
  /// nothing). It answers every airing, past ones too, and no date filter on
  /// that route is honoured, so this reads them in start order and keeps,
  /// per title, the first one that has not ended: one result per title,
  /// soonest first. Asked as the viewer, so the server's own age limit has
  /// already been applied; channels the household hid are left out here.
  Future<List<AggregatedItem>> searchProgrammes(
    String query, {
    int limit = 24,
    DateTime? now,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty || trimmed.toLowerCase().startsWith('studio:')) {
      return const [];
    }
    final hiddenKnown = HiddenChannels.ensureLoaded(client: _client);
    final response = await _client.itemsApi.getItems(
      searchTerm: trimmed,
      includeItemTypes: const ['LiveTvProgram'],
      recursive: true,
      sortBy: 'StartDate',
      sortOrder: 'Ascending',
      limit: programmeAiringsRead,
      fields: '$_searchFields,Overview',
      enableTotalRecordCount: false,
    );
    await hiddenKnown;
    return nextAiringPerTitle(
      response['Items'] as List? ?? const [],
      now: now ?? DateTime.now(),
      limit: limit,
    );
  }

  /// The pure half of [searchProgrammes]: from guide airings in any order,
  /// per title the first that has not ended by [now], soonest first, none on
  /// a hidden channel, at most [limit].
  static List<AggregatedItem> nextAiringPerTitle(
    Iterable<Object?> airings, {
    required DateTime now,
    int limit = 24,
  }) {
    final next = <String, ({DateTime start, Map<String, dynamic> raw})>{};
    for (final entry in airings) {
      if (entry is! Map) continue;
      final raw = Map<String, dynamic>.from(entry);
      raw['Type'] ??= 'Program';
      final name = (raw['Name'] as String?)?.trim() ?? '';
      if (name.isEmpty) continue;
      final start = DateTime.tryParse(raw['StartDate']?.toString() ?? '');
      final end = DateTime.tryParse(raw['EndDate']?.toString() ?? '');
      if (start == null || end == null || !end.isAfter(now)) continue;
      if (HiddenChannels.contains(raw['ChannelId']?.toString())) continue;
      final key = name.toLowerCase();
      final held = next[key];
      if (held != null && !start.isBefore(held.start)) continue;
      next[key] = (start: start, raw: raw);
    }
    final sorted = next.values.toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    return [
      for (final airing in sorted.take(limit))
        AggregatedItem(
          id: airing.raw['Id']?.toString() ?? '',
          serverId: airing.raw['ServerId']?.toString() ?? '',
          rawData: airing.raw,
        ),
    ];
  }

  Future<List<AggregatedItem>> search(
    String query, {
    List<String>? includeItemTypes,
    String? parentId,
    int? limit,
  }) async {
    final isStudioQuery = query.toLowerCase().startsWith('studio:');
    final searchTerm = isStudioQuery ? null : query;
    final studios = isStudioQuery ? [query.substring('studio:'.length)] : null;

    final response = await _client.itemsApi.getItems(
      searchTerm: searchTerm,
      parentId: parentId,
      includeItemTypes: includeItemTypes,
      limit: limit ?? 24,
      recursive: true,
      fields: _searchFields,
      studios: studios,
    );

    final items = response['Items'] as List? ?? [];
    return items.map((item) {
      final data = item as Map<String, dynamic>;
      return AggregatedItem(
        id: data['Id']?.toString() ?? '',
        serverId: data['ServerId']?.toString() ?? '',
        rawData: data,
      );
    }).toList();
  }
}
