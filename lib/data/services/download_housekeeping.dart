import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../platform/ios_storage.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../database/offline_database.dart';
import '../models/aggregated_item.dart';
import '../repositories/offline_repository.dart';
import 'download_service.dart';
import 'download_storage_rules.dart';
import 'storage_path_service.dart';

/// The automatic half of storage care (DOWNLOADS-2026-10-10 section 6): watched
/// downloads past their time are removed, and the whole downloads folder is
/// kept out of iCloud backup. Runs at launch, when the app comes back, after a
/// reconnect sync, and before a download is refused for space.
class DownloadHousekeeping {
  DownloadHousekeeping._();

  static bool _backupExcluded = false;
  static Future<int>? _running;

  /// Finished downloads whose owner watched them at least [removeAfterDays]
  /// ago. The item playing now ([playingItemId]) is never among them.
  static List<DownloadedItem> expiredWatched(
    List<DownloadedItem> rows, {
    required int removeAfterDays,
    required DateTime now,
    String? playingItemId,
  }) {
    if (removeAfterDays <= 0) return const [];
    return [
      for (final row in rows)
        if (row.downloadStatus == 2 &&
            row.itemId != playingItemId &&
            watchedDownloadExpired(
              watchedAt: row.watchedAt,
              removeAfterDays: removeAfterDays,
              now: now,
            ))
          row,
    ];
  }

  /// Runs once at a time; the number of downloads removed.
  static Future<int> runIfRegistered() =>
      _running ??= _run().whenComplete(() => _running = null);

  static Future<int> _run() async {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<OfflineRepository>() ||
        !getIt.isRegistered<UserPreferences>()) {
      return 0;
    }
    if (PlatformDetection.isIOS &&
        !_backupExcluded &&
        getIt.isRegistered<StoragePathService>()) {
      try {
        final storage = getIt<StoragePathService>();
        final root = await storage.getOfflineRoot();
        await IosStorage.excludeFromBackup(root.path);
        // The database, artwork and sidecars now live outside the media
        // root (ios_download_layout.dart), and stay out of iCloud backup too.
        await IosStorage.excludeFromBackup((await storage.iosDataRoot()).path);
        _backupExcluded = true;
      } catch (_) {}
    }
    if (!getIt.isRegistered<DownloadService>()) return 0;
    final days = getIt<UserPreferences>().get(
      UserPreferences.downloadRemoveWatchedDays,
    );
    if (days <= 0) return 0;
    String? playing;
    try {
      if (getIt.isRegistered<PlaybackManager>()) {
        final current = getIt<PlaybackManager>().queueService.currentItem;
        playing = current == null
            ? null
            : MediaStreamResolver.extractItemId(current);
      }
    } catch (_) {}
    final rows = await getIt<OfflineRepository>().getItems(onlyCompleted: true);
    final due = expiredWatched(
      rows,
      removeAfterDays: days,
      now: DateTime.now(),
      playingItemId: playing,
    );
    var removed = 0;
    for (final row in due) {
      try {
        final ok = await getIt<DownloadService>().deleteDownloadedFiles(
          AggregatedItem.fromOffline(row),
        );
        if (ok) removed++;
      } catch (e) {
        debugPrint('[Downloads] could not remove watched ${row.itemId}: $e');
      }
    }
    if (removed > 0) {
      debugPrint('[Downloads] removed $removed watched download(s)');
    }
    return removed;
  }
}
