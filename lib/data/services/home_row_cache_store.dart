import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../../util/platform_detection.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';

/// Persists the home rows to JSON so a cold start can paint cached content
/// immediately, then revalidate in the background.
///
/// One file per [slot] (a server and profile), the last [maxSlots] profiles
/// kept, so switching to another profile paints that profile's own Home
/// rather than placeholders (2026-11-13: the single file held only the last
/// profile, and every switch waited on the whole network load). Within a slot
/// only the last-written signature is kept, so changing the home layout or
/// the profile's limits invalidates it on the next read. A read or write
/// without a slot uses the original single file. All operations are
/// best-effort and never throw to the caller.
class HomeRowCacheStore {
  static const _fileName = 'home_rows_cache.json';
  static const _slotPrefix = 'home_rows_cache_';

  /// How many profiles' Homes are kept. A household has four profiles; a few
  /// hundred KB each.
  static const int maxSlots = 6;

  /// Rows whose titles come from outside the household's libraries
  /// (Discover, Seerr, IMDb, TMDb, the Radarr and Sonarr calendars). Jellyfin
  /// filters its own libraries for each profile; these the app checks against
  /// the profile's age limit as they load ([AgeScopeTitles]), so a profile
  /// with a limit never has them painted from a file.
  static bool isOutsideTitlesRow(HomeRow row) {
    final id = row.id;
    return id.startsWith('seerr_') ||
        id.startsWith('imdb_') ||
        id.startsWith('tmdb_') ||
        id == 'radarr_calendar' ||
        id == 'sonarr_calendar' ||
        id == 'merged_calendar';
  }

  /// The file name for [slot]: a stable hash, so a profile id never becomes
  /// part of a path.
  @visibleForTesting
  static String fileNameForSlot(String? slot) {
    if (slot == null) return _fileName;
    var hash = 0x811c9dc5;
    for (final unit in utf8.encode(slot)) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return '$_slotPrefix${hash.toRadixString(16).padLeft(8, '0')}.json';
  }

  /// The outside limit for anything at all. A library row (Latest, Favourites,
  /// Collections) changes slowly and is worth painting immediately on a cold
  /// start even when it is a couple of days old.
  static const _maxAge = Duration(days: 3);

  /// Continue Watching, Next Up and Recordings are the rows that go wrong.
  /// They are about what this household did and what the DVR holds, both of
  /// which move daily; a recording deleted on the server is gone the same day.
  /// Painting a day-old copy of those while the fetch runs is how a deleted
  /// recording keeps showing up in the first row.
  static const _volatileMaxAge = Duration(hours: 24);

  /// A cached Live TV row is worse than stale: it advertises a programme that
  /// finished. Half an hour is about as long as "On Now" means anything.
  static const _liveMaxAge = Duration(minutes: 30);

  /// The longest [type] may be painted from cache before the fetch replaces
  /// it.
  static Duration _maxAgeFor(HomeRowType type) => switch (type) {
    HomeRowType.liveTv ||
    HomeRowType.liveTvOnNow ||
    HomeRowType.liveTvFavorites ||
    // The merged row says "Recording now" and "On at 4:00". Both are lies
    // half an hour later, so it ages with the live rows and not with the
    // library ones.
    HomeRowType.startWatching ||
    // "LIVE" and "On at 7:30" age the same way.
    HomeRowType.liveSports => _liveMaxAge,
    HomeRowType.resume ||
    HomeRowType.resumeAudio ||
    HomeRowType.nextUp ||
    HomeRowType.activeRecordings ||
    // "New for you" holds the recordings too.
    HomeRowType.newForYou => _volatileMaxAge,
    _ => _maxAge,
  };

  /// Where tests keep the cache file instead of path_provider's directory.
  ///
  /// The test harness (MatrixEnv) answers path_provider with the system temp
  /// directory for the whole process, because cached_network_image needs a
  /// real one, so every HomeViewModel test on the machine shared one
  /// home_rows_cache.json. A test that loaded a layout left populated rows
  /// there and the next test with the same layout hydrated from them (the
  /// placeholder "flake", 0f3447006; TODO-LOG L26095). MatrixEnv now points
  /// this at a directory of its own per test and leaves path_provider alone.
  @visibleForTesting
  static String? debugDirectory;

  Future<String> _directory() async {
    final override = debugDirectory;
    if (override != null) return override;
    final dir = PlatformDetection.isAppleTV
        ? await getApplicationCacheDirectory()
        : await getApplicationSupportDirectory();
    return dir.path;
  }

  Future<File> _file([String? slot]) async =>
      File('${await _directory()}/${fileNameForSlot(slot)}');

  /// Returns the cached rows for [cacheKey], or null on any miss (no file,
  /// signature mismatch, too old, corrupt, or empty). [keepRow], when given,
  /// decides row by row what may be painted.
  Future<List<HomeRow>?> read(
    String cacheKey, {
    String? slot,
    bool Function(HomeRow row)? keepRow,
  }) async {
    try {
      final file = await _file(slot);
      if (!file.existsSync()) return null;
      final raw = await file.readAsString();
      // The cache file can be hundreds of KB; keep JSON off the UI isolate.
      final decoded = await Isolate.run(() => jsonDecode(raw));
      if (decoded is! Map<String, dynamic>) return null;
      if (decoded['key'] != cacheKey) return null;
      final savedAt = decoded['savedAt'];
      Duration? age;
      if (savedAt is int) {
        final millis = DateTime.now().millisecondsSinceEpoch - savedAt;
        if (millis < 0 || millis > _maxAge.inMilliseconds) return null;
        age = Duration(milliseconds: millis);
      }
      final rawRows = decoded['rows'];
      if (rawRows is! List) return null;
      final rows = <HomeRow>[];
      for (final raw in rawRows) {
        if (raw is! Map) continue;
        final row = _rowFromJson(raw.cast<String, dynamic>());
        if (row == null) continue;
        // Per row, not per file: the library rows are still worth painting
        // while the personal and Live TV ones have already gone off.
        if (age != null && age > _maxAgeFor(row.rowType)) continue;
        if (keepRow != null && !keepRow(row)) continue;
        rows.add(row);
      }
      return rows.isEmpty ? null : rows;
    } catch (_) {
      return null;
    }
  }

  /// Persists the populated, non-placeholder rows under [cacheKey], in
  /// [slot]'s file, and lets go of the profiles least recently written past
  /// [maxSlots].
  Future<void> write(
    String cacheKey,
    List<HomeRow> rows, {
    String? slot,
  }) async {
    try {
      final serializable = rows
          .where((r) => !r.isLoading && r.items.isNotEmpty)
          .map(_rowToJson)
          .toList(growable: false);
      if (serializable.isEmpty) return;
      final envelope = {
        'key': cacheKey,
        'savedAt': DateTime.now().millisecondsSinceEpoch,
        'rows': serializable,
      };
      // The file first: a load's write is unawaited, and resolving the path
      // after the encode let a write that outlived its test land wherever
      // the test seam pointed by then (the shared directory, once reset).
      final file = await _file(slot);
      final payload = await Isolate.run(() => jsonEncode(envelope));
      await file.writeAsString(payload, flush: true);
      if (slot != null) await _prune(file);
    } catch (_) {}
  }

  /// Keeps the [maxSlots] most recently written profile files, and drops the
  /// single file the store used before it had slots.
  Future<void> _prune(File written) async {
    try {
      final dir = written.parent;
      final slots = <File>[];
      await for (final entity in dir.list(followLinks: false)) {
        if (entity is! File) continue;
        final name = entity.uri.pathSegments.last;
        if (name == _fileName) {
          await entity.delete();
        } else if (name.startsWith(_slotPrefix) && name.endsWith('.json')) {
          slots.add(entity);
        }
      }
      if (slots.length <= maxSlots) return;
      final stamped = [
        for (final f in slots) (file: f, at: f.statSync().modified),
      ]..sort((a, b) => b.at.compareTo(a.at));
      for (final old in stamped.skip(maxSlots)) {
        if (old.file.path == written.path) continue;
        await old.file.delete();
      }
    } catch (_) {}
  }

  Map<String, dynamic> _rowToJson(HomeRow row) => {
    'id': row.id,
    'title': row.title,
    'rowType': row.rowType.name,
    'totalCount': row.totalCount,
    'items': row.items
        .map((i) => {'id': i.id, 'serverId': i.serverId, 'rawData': i.rawData})
        .toList(growable: false),
  };

  HomeRow? _rowFromJson(Map<String, dynamic> json) {
    final id = json['id']?.toString();
    final title = json['title'] as String?;
    final rowTypeName = json['rowType'] as String?;
    if (id == null || title == null || rowTypeName == null) return null;

    HomeRowType? rowType;
    for (final t in HomeRowType.values) {
      if (t.name == rowTypeName) {
        rowType = t;
        break;
      }
    }
    if (rowType == null) return null;

    final items = <AggregatedItem>[];
    final rawItems = json['items'];
    if (rawItems is List) {
      for (final raw in rawItems) {
        if (raw is! Map) continue;
        final m = raw.cast<String, dynamic>();
        final itemId = m['id']?.toString();
        final serverId = m['serverId']?.toString();
        final rawData = m['rawData'];
        if (itemId == null || serverId == null || rawData is! Map) continue;
        items.add(
          AggregatedItem(
            id: itemId,
            serverId: serverId,
            rawData: rawData.cast<String, dynamic>(),
          ),
        );
      }
    }

    return HomeRow(
      id: id,
      title: title,
      items: items,
      rowType: rowType,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? items.length,
      isLoading: false,
    );
  }
}
