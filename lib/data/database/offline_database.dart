import 'dart:convert';

import 'package:drift/drift.dart';

part 'offline_database.g.dart';

extension DownloadedItemMetadata on DownloadedItem {
  Map<String, dynamic> get parsedMetadata {
    try {
      final raw = jsonDecode(metadataJson);
      if (raw is Map<String, dynamic>) return raw;
    } catch (_) {}
    return const {};
  }
}

class DownloadedItems extends Table {
  TextColumn get itemId => text()();
  TextColumn get serverId => text()();
  TextColumn get type => text()();
  TextColumn get name => text()();
  TextColumn get localFilePath => text().nullable()();
  TextColumn get metadataJson => text()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get backdropPath => text().nullable()();
  TextColumn get logoPath => text().nullable()();
  TextColumn get thumbPath => text().nullable()();
  IntColumn get downloadStatus => integer()();
  RealColumn get downloadProgress => real().withDefault(const Constant(0.0))();
  TextColumn get errorMessage => text().nullable()();
  IntColumn get fileSizeBytes => integer().withDefault(const Constant(0))();
  IntColumn get playbackPositionTicks => integer().withDefault(const Constant(0))();
  BoolColumn get progressSynced => boolean().withDefault(const Constant(true))();
  DateTimeColumn get downloadedAt => dateTime().nullable()();
  TextColumn get qualityPreset => text().withDefault(const Constant('original'))();
  TextColumn get seriesId => text().nullable()();
  TextColumn get seasonId => text().nullable()();
  TextColumn get seriesName => text().nullable()();
  TextColumn get seasonName => text().nullable()();
  IntColumn get indexNumber => integer().nullable()();
  IntColumn get parentIndexNumber => integer().nullable()();

  /// The profile (Jellyfin user id) that made the download (schema 2). The
  /// server had already scoped the item to that profile, so it may always see
  /// it; other profiles see it only within their own age limit
  /// (download_visibility.dart). Null on rows from before schema 2.
  TextColumn get ownerUserId => text().nullable()();

  /// When the owner finished watching it, for "Remove watched downloads"
  /// (schema 2). Null while unwatched.
  DateTimeColumn get watchedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {itemId, serverId};
}

/// Watch progress made on a downloaded copy, waiting to be sent to the server
/// as the profile that made it (schema 2, DOWNLOADS-2026-10-10 section 4).
/// One row per server, profile and item: the latest report wins.
@DataClassName('PendingProgressEntry')
class PendingProgress extends Table {
  TextColumn get serverId => text()();
  TextColumn get userId => text()();
  TextColumn get itemId => text()();
  IntColumn get positionTicks => integer().withDefault(const Constant(0))();
  BoolColumn get played => boolean().withDefault(const Constant(false))();

  /// Marked unwatched on purpose (offline "Mark Unwatched"): sent as such
  /// whatever the server holds.
  BoolColumn get cleared => boolean().withDefault(const Constant(false))();
  IntColumn get runtimeTicks => integer().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {serverId, userId, itemId};
}

@DriftDatabase(tables: [DownloadedItems, PendingProgress])
class OfflineDatabase extends _$OfflineDatabase {
  OfflineDatabase(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(downloadedItems, downloadedItems.ownerUserId);
        await m.addColumn(downloadedItems, downloadedItems.watchedAt);
        await m.createTable(pendingProgress);
      }
    },
  );
}
