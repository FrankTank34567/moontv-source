import '../../l10n/app_localizations.dart';
import '../../preference/preference_constants.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';

int latestMediaFetchLimitForCollection(
  String? collectionType, {
  required int defaultLimit,
  required int maxLimit,
}) {
  final normalizedType = collectionType?.toLowerCase();
  if (normalizedType == 'tvshows') {
    final expandedLimit = defaultLimit * 4;
    if (expandedLimit > maxLimit) {
      return maxLimit;
    }
    return expandedLimit;
  }

  return defaultLimit;
}

/// The item types a Recently Released row asks a library for.
///
/// Asking by type is what lets the query recurse and reach a title the server
/// left sitting inside a folder of its own. A library that reports no type, or
/// one nothing here covers, gets null, and the caller then leaves recursion off
/// so the row keeps to the titles sitting directly in the library.
///
/// [seriesType] is only called for a TV library, so nothing else has to have
/// the setting to hand.
List<String>? recentlyReleasedItemTypesFor(
  String? collectionType, {
  required RecentlyReleasedSeriesType Function() seriesType,
}) => switch (collectionType?.toLowerCase()) {
  'tvshows' || 'shows' => switch (seriesType()) {
    RecentlyReleasedSeriesType.series => const ['Series'],
    RecentlyReleasedSeriesType.season => const ['Season'],
    RecentlyReleasedSeriesType.episode => const ['Episode'],
  },
  'movies' => const ['Movie'],
  'music' => const ['MusicAlbum'],
  // A books library holds both kinds.
  'books' => const ['Book', 'AudioBook'],
  'audiobooks' => const ['AudioBook', 'Audio'],
  _ => null,
};

/// Marks a row stitched together from several libraries of one kind. Such a row
/// has no single parent library, so nothing can ask the server for more of it.
const mergedTypeRowIdPrefix = 'mergedtype_';

bool isMergedTypeRowId(String rowId) => rowId.startsWith(mergedTypeRowIdPrefix);

/// Names the kind of media a merged row holds, standing in for the library
/// names it replaced.
String genericDescriptorForCollectionType(
  AppLocalizations l10n,
  String? collectionType,
) {
  return switch (collectionType?.toLowerCase()) {
    'movies' => l10n.movies,
    'tvshows' || 'shows' => l10n.tvShows,
    'music' => l10n.music,
    'books' => l10n.books,
    'audiobooks' => l10n.audiobooks,
    'musicvideos' => l10n.musicVideos,
    'homevideos' || 'photos' => l10n.homeVideos,
    _ => l10n.library,
  };
}

/// The one Recently Added row for films and shows together (the owner, 2026-10-23:
/// "Recently arrived should combine movies and shows"). Stitched from several
/// libraries, so it takes the merged prefix and nothing asks the server for
/// more of it.
const combinedLatestRowId = '${mergedTypeRowIdPrefix}latest_movies_and_shows';

/// Whether a library of [collectionType] feeds the combined row.
bool feedsCombinedLatestRow(String? collectionType) =>
    switch (collectionType?.toLowerCase()) {
      'movies' || 'tvshows' || 'shows' => true,
      _ => false,
    };

/// When a card on a Recently Added row came: for a series card, when its newest
/// episode came (`DateLastMediaAdded`, or the episode's own date the card was
/// made from, [normalizeLatestMediaItems]); for anything else, when it was
/// added.
DateTime? latestArrivalOf(AggregatedItem item) {
  DateTime? parse(Object? v) => v is String ? DateTime.tryParse(v) : null;
  return parse(item.rawData['DateLastMediaAdded']) ??
      parse(item.rawData['DateCreated']);
}

/// [rows] (each with the collection type of the library or kind it came from)
/// with every film and show row folded into one [combinedLatestRowId] row,
/// newest first, at the place of the first of them. A title in two libraries
/// is kept once; a card with no date keeps its place after the dated ones, in
/// the order it came. Fewer than two film/show rows: nothing changes except
/// the single row keeps its own title and id.
List<HomeRow> combineLatestMoviesAndShows(
  List<(String? collectionType, HomeRow row)> rows, {
  required String title,
  required int limit,
}) {
  final feeding = [
    for (final (type, row) in rows)
      if (feedsCombinedLatestRow(type) && row.items.isNotEmpty) row,
  ];
  if (feeding.length < 2) {
    return [
      for (final (_, row) in rows)
        if (row.items.isNotEmpty) row,
    ];
  }
  final seen = <String>{};
  final cards = <(int, AggregatedItem)>[];
  for (final row in feeding) {
    for (final item in row.items) {
      if (seen.add(item.id)) cards.add((cards.length, item));
    }
  }
  cards.sort((a, b) {
    final da = latestArrivalOf(a.$2);
    final db = latestArrivalOf(b.$2);
    if (da != null && db != null) {
      final c = db.compareTo(da);
      if (c != 0) return c;
    } else if (da != null) {
      return -1;
    } else if (db != null) {
      return 1;
    }
    return a.$1.compareTo(b.$1);
  });
  final items = [for (final (_, item) in cards.take(limit)) item];
  final combined = HomeRow(
    id: combinedLatestRowId,
    title: title,
    items: items,
    rowType: HomeRowType.latestMedia,
    totalCount: items.length,
  );
  final out = <HomeRow>[];
  var placed = false;
  for (final (type, row) in rows) {
    if (row.items.isEmpty) continue;
    if (feedsCombinedLatestRow(type)) {
      if (!placed) {
        out.add(combined);
        placed = true;
      }
      continue;
    }
    out.add(row);
  }
  return out;
}

List<AggregatedItem> normalizeLatestMediaItems(
  List<AggregatedItem> items, {
  String? collectionType,
  required int limit,
}) {
  final normalizedType = collectionType?.toLowerCase();
  final normalized = switch (normalizedType) {
    'tvshows' => _collapseLatestTvItems(items),
    _ => items,
  };

  if (normalized.length <= limit) {
    return normalized;
  }

  return normalized.take(limit).toList();
}

List<AggregatedItem> _collapseLatestTvItems(List<AggregatedItem> items) {
  final collapsed = <AggregatedItem>[];
  final seenIds = <String>{};

  for (final item in items) {
    final normalized = _seriesCardForLatestTvItem(item) ?? item;
    if (seenIds.add(normalized.id)) {
      collapsed.add(normalized);
    }
  }

  return collapsed;
}

AggregatedItem? _seriesCardForLatestTvItem(AggregatedItem item) {
  if (item.type == 'Series') {
    return item;
  }

  if (item.type != 'Episode' && item.type != 'Season') {
    return null;
  }

  final seriesId = item.seriesId;
  final seriesName = item.seriesName?.trim();
  if (seriesId == null || seriesName == null || seriesName.isEmpty) {
    return null;
  }

  final rawData = Map<String, dynamic>.from(item.rawData);
  rawData['Id'] = seriesId;
  rawData['Type'] = 'Series';
  rawData['Name'] = seriesName;
  rawData.remove('IndexNumber');
  rawData.remove('ParentIndexNumber');

  if (item.type == 'Episode') {
    rawData['LatestEpisodeId'] = item.id;
    rawData['LatestEpisodePrimaryImageTag'] =
        item.primaryImageTag ?? item.primaryImageTagField;
  }

  final seriesPrimaryImageTag = item.seriesPrimaryImageTag;
  if (seriesPrimaryImageTag != null && seriesPrimaryImageTag.isNotEmpty) {
    final imageTags = Map<String, dynamic>.from(
      rawData['ImageTags'] as Map? ?? const {},
    );
    imageTags['Primary'] ??= seriesPrimaryImageTag;
    rawData['ImageTags'] = imageTags;
    rawData['PrimaryImageTag'] ??= seriesPrimaryImageTag;
    rawData['PrimaryImageItemId'] ??= seriesId;
  } else if (item.type == 'Episode') {
    // THE SERIES HAS NO POSTER. The copied ImageTags and BackdropImageTags are
    // the EPISODE's pictures; left on a card whose id is now the series',
    // every resolver asks /Items/<series>/Images/Primary?tag=<episode's tag>,
    // which is a 404 drawn as the fault placeholder (Home) or a blank tile
    // (Top Shelf). Measured 2026-09-26 on "Weekly Game Recaps", whose Lions
    // recordings each carry their own picture while the series has none.
    // So the card borrows the newest episode's pictures, at the episode's id,
    // through the fields every resolver already reads for "someone else's
    // picture": PrimaryImageItemId/Tag, ParentThumb*, ParentBackdrop*.
    final episodeTags = Map<String, dynamic>.from(
      item.rawData['ImageTags'] as Map? ?? const {},
    );
    final episodeBackdrops = item.backdropImageTags;
    rawData['ImageTags'] = <String, dynamic>{};
    rawData['BackdropImageTags'] = <String>[];
    rawData.remove('PrimaryImageAspectRatio');
    final primaryTag = episodeTags['Primary'];
    if (primaryTag is String && primaryTag.isNotEmpty) {
      rawData['PrimaryImageItemId'] = item.id;
      rawData['PrimaryImageTag'] = primaryTag;
    }
    final thumbTag = episodeTags['Thumb'];
    if (rawData['ParentThumbItemId'] == null &&
        thumbTag is String &&
        thumbTag.isNotEmpty) {
      rawData['ParentThumbItemId'] = item.id;
      rawData['ParentThumbImageTag'] = thumbTag;
    }
    if (rawData['ParentBackdropItemId'] == null &&
        episodeBackdrops.isNotEmpty) {
      rawData['ParentBackdropItemId'] = item.id;
      rawData['ParentBackdropImageTags'] = episodeBackdrops;
    }
  }

  return AggregatedItem(
    id: seriesId,
    serverId: item.serverId,
    rawData: rawData,
  );
}
