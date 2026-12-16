import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../database/offline_database.dart';
import '../repositories/offline_repository.dart';
import 'items_by_ids.dart';
import 'offline_progress.dart';
import 'pending_rating_store.dart';

enum SyncState { idle, syncing, done, error }

class SyncResult {
  final int synced;
  final int failed;
  const SyncResult({required this.synced, required this.failed});
}

class SyncService extends ChangeNotifier {
  final OfflineRepository _offlineRepo;
  final PendingRatingStore _pendingRatings;

  SyncState _state = SyncState.idle;
  SyncState get state => _state;

  Timer? _doneResetTimer;

  SyncService(this._offlineRepo, this._pendingRatings);

  /// Pushes ratings queued while offline through [client]. Item ids are only
  /// unique within one server, so [serverId] scopes the replay to the server
  /// the client talks to and everything else waits for its own reconnect.
  ///
  /// Runs before the metadata refresh on reconnect, so the refreshed items
  /// come back carrying the rating that was just pushed.
  Future<SyncResult> syncPendingRatings(
    MediaServerClient client, {
    required String? serverId,
  }) async {
    if (serverId == null) return const SyncResult(synced: 0, failed: 0);

    var synced = 0, failed = 0;
    for (final entry in _pendingRatings.all) {
      if (entry.serverId != serverId) continue;
      try {
        if (entry.clear) {
          await client.userLibraryApi.deleteUserRating(entry.itemId);
        } else if (entry.rating != null) {
          await client.userLibraryApi.updateNumericUserRating(
            entry.itemId,
            rating: entry.rating!,
          );
        } else if (entry.likes != null) {
          await client.userLibraryApi.updateUserRating(
            entry.itemId,
            likes: entry.likes!,
          );
        }
        await _pendingRatings.remove(entry.serverId, entry.itemId);
        synced++;
      } catch (e) {
        debugPrint('[Sync] Failed to push rating for ${entry.itemId}: $e');
        failed++;
      }
    }
    return SyncResult(synced: synced, failed: failed);
  }

  Future<SyncResult> syncPlaybackProgress(MediaServerClient client) async {
    if (_state == SyncState.syncing) {
      return const SyncResult(synced: 0, failed: 0);
    }

    _setState(SyncState.syncing);

    final unsynced = await _offlineRepo.getUnsyncedProgress();
    if (unsynced.isEmpty) {
      _setState(SyncState.done);
      _scheduleDoneReset();
      return const SyncResult(synced: 0, failed: 0);
    }

    int synced = 0, failed = 0;

    // Batch-fetch server progress for every unsynced item in one request
    // instead of a round-trip per item on reconnect.
    final serverUserData = await _fetchServerUserData(
      client,
      unsynced.map((i) => i.itemId).toList(),
    );

    for (final item in unsynced) {
      // Another profile's row is that profile's to report, through the
      // per-profile queue (OfflineProgress, schema 2); posting it as whoever
      // is signed in now would move their progress (audit 2026-10-11, D-7).
      // Rows from before schema 2 have no owner and are reported as before.
      final owner = item.ownerUserId;
      final me = client.userId;
      if (owner != null &&
          owner.isNotEmpty &&
          me != null &&
          me.isNotEmpty &&
          owner != me) {
        continue;
      }
      try {
        final userData = serverUserData[item.itemId];
        if (userData != null) {
          final serverPlayed = userData['Played'] as bool? ?? false;
          final serverTicks = userData['PlaybackPositionTicks'] as int? ?? 0;
          // Rows from before the per-profile queue (schema 2) wrote a plain
          // position; 0 there meant "stopped at the start", not watched, and
          // pushing it as watched marked unseen films played (2026-10-10).
          const localPlayed = false;

          if (serverPlayed) {
            // A played item is the furthest possible progress, so a server
            // completion wins even over a newer partial offline position.
            // Adopt the played state locally.
            await _offlineRepo.setSyncedPlaybackPosition(
              item.itemId,
              0,
              metadataJson: _mergeUserData(item.metadataJson, userData),
            );
            synced++;
            continue;
          }

          // Otherwise furthest progress wins, but a local completion outranks
          // any partial server position, so leave it to be pushed below.
          if (!localPlayed && serverTicks > item.playbackPositionTicks) {
            await _offlineRepo.setSyncedPlaybackPosition(
              item.itemId,
              serverTicks,
              metadataJson: _mergeUserData(item.metadataJson, userData),
            );
            synced++;
            continue;
          }
        }

        if (item.playbackPositionTicks <= 0) {
          // Nothing to say: a start-of-file position is not progress.
        } else {
          final report = PlaybackStopReport(
            itemId: item.itemId,
            mediaSourceId: item.itemId,
            positionTicks: item.playbackPositionTicks,
          );
          await client.playbackApi.reportPlaybackStopped(report.toJson());
        }
        await _offlineRepo.markProgressSynced(item.itemId);
        synced++;
      } catch (e) {
        debugPrint('[Sync] Failed to sync progress for ${item.itemId}: $e');
        failed++;
      }
    }

    _setState(failed > 0 && synced == 0 ? SyncState.error : SyncState.done);
    _scheduleDoneReset();
    return SyncResult(synced: synced, failed: failed);
  }

  /// Sends the per-profile queue (DOWNLOADS-2026-10-10 section 4) for
  /// [serverId], each entry with its own profile's stored token.
  Future<ProgressSyncResult> syncQueuedProgress({
    required String? serverId,
    required UserDataTransport transport,
    required String? Function(String serverId, String userId) tokenFor,
    String? serverAddress,
  }) async {
    final ids = {?serverId, ?serverAddress};
    if (ids.isEmpty) return const ProgressSyncResult();
    final result = await syncPendingProgress(
      repo: _offlineRepo,
      serverIds: ids,
      transport: transport,
      tokenFor: tokenFor,
    );
    if (result.sent + result.failed + result.waiting > 0) {
      debugPrint('[Sync] offline progress $result');
    }
    return result;
  }

  /// Returns [metadataJson] with its `UserData` replaced by the server's, so
  /// the offline UI (which reads played/position from metadata) reflects the
  /// adopted progress immediately rather than waiting for a metadata refresh.
  String _mergeUserData(String metadataJson, Map<String, dynamic> userData) {
    try {
      final decoded = jsonDecode(metadataJson) as Map<String, dynamic>;
      decoded['UserData'] = userData;
      return jsonEncode(decoded);
    } catch (_) {
      return metadataJson;
    }
  }

  /// Fetches the server's `UserData` for [itemIds] in bounded by-id queries,
  /// keyed by item id. Returns an empty map on failure so callers fall back to
  /// pushing local progress. Ids are stringified because Emby returns them
  /// numerically.
  Future<Map<String, Map<String, dynamic>>> _fetchServerUserData(
    MediaServerClient client,
    List<String> itemIds,
  ) async {
    final result = <String, Map<String, dynamic>>{};
    if (itemIds.isEmpty) return result;
    try {
      // Bounded requests: one URL per 50 ids (items_by_ids.dart).
      final response = await getItemsByIds(
        client.itemsApi,
        itemIds,
        fields: 'UserData',
      );
      final items = response['Items'] as List<dynamic>?;
      if (items != null) {
        for (final raw in items) {
          final map = raw as Map<String, dynamic>;
          final id = map['Id']?.toString();
          final userData = map['UserData'] as Map<String, dynamic>?;
          if (id != null && userData != null) {
            result[id] = userData;
          }
        }
      }
    } catch (_) {}
    return result;
  }

  Future<void> refreshMetadata(
    MediaServerClient client, {
    DateTime Function()? clock,
  }) async {
    final now = (clock ?? DateTime.now)();
    final viewerId = client.userId;
    final items = await _offlineRepo.getItems();
    // Entries still queued for the signed-in profile (not yet taken by the
    // server): the local position stands over the server's until they are.
    final queued = viewerId == null
        ? const <PendingProgressEntry>[]
        : await _offlineRepo.getPendingProgress(userId: viewerId);
    for (final item in items.where((i) => i.downloadStatus == 2)) {
      try {
        final serverData = await client.itemsApi.getItem(item.itemId);
        final userData = serverData['UserData'] as Map<String, dynamic>?;
        int? serverTicks;
        if (userData != null) {
          final serverPlayed = userData['Played'] as bool? ?? false;
          serverTicks = serverPlayed ? 0 : (userData['PlaybackPositionTicks'] as int? ?? 0);
        }

        final localItem = await _offlineRepo.getItem(item.itemId);
        if (localItem == null) continue;
        // The stored metadata and position are the owner's. Another profile's
        // server answer is that profile's, so it changes nothing here but the
        // item's own fields.
        final isOwner = localItem.ownerUserId == null ||
            localItem.ownerUserId == viewerId;
        final queuedHere = queued.where(
          (e) =>
              e.itemId == localItem.itemId && e.serverId == localItem.serverId,
        );
        final shouldUpdateTicks = isOwner &&
            localItem.progressSynced &&
            queuedHere.isEmpty &&
            serverTicks != null;
        final serverPlayed = userData?['Played'] == true;
        DateTime? watchedAt = localItem.watchedAt;
        if (isOwner && userData != null) {
          if (serverPlayed) {
            watchedAt ??= DateTime.tryParse(
                  userData['LastPlayedDate']?.toString() ?? '',
                )?.toLocal() ??
                now;
          } else if (!queuedHere.any((e) => e.played)) {
            watchedAt = null;
          }
        }
        final storedMetadata = isOwner
            ? jsonEncode(serverData)
            : _keepUserData(jsonEncode(serverData), localItem.metadataJson);

        await _offlineRepo.upsertItem(
          DownloadedItemsCompanion(
            itemId: Value(localItem.itemId),
            serverId: Value(localItem.serverId),
            type: Value(localItem.type),
            name: Value(localItem.name),
            metadataJson: Value(storedMetadata),
            downloadStatus: Value(localItem.downloadStatus),
            localFilePath: Value(localItem.localFilePath),
            posterPath: Value(localItem.posterPath),
            backdropPath: Value(localItem.backdropPath),
            logoPath: Value(localItem.logoPath),
            thumbPath: Value(localItem.thumbPath),
            downloadProgress: Value(localItem.downloadProgress),
            errorMessage: Value(localItem.errorMessage),
            fileSizeBytes: Value(localItem.fileSizeBytes),
            downloadedAt: Value(localItem.downloadedAt),
            qualityPreset: Value(localItem.qualityPreset),
            seriesId: Value(localItem.seriesId),
            seasonId: Value(localItem.seasonId),
            seriesName: Value(localItem.seriesName),
            seasonName: Value(localItem.seasonName),
            indexNumber: Value(localItem.indexNumber),
            parentIndexNumber: Value(localItem.parentIndexNumber),
            progressSynced: Value(localItem.progressSynced),
            playbackPositionTicks: shouldUpdateTicks ? Value(serverTicks) : Value(localItem.playbackPositionTicks),
            ownerUserId: Value(localItem.ownerUserId),
            watchedAt: Value(watchedAt),
          ),
        );
      } catch (e) {
        debugPrint('[Sync] Failed to refresh metadata for ${item.itemId}: $e');
      }
    }
  }

  /// [fresh] with the `UserData` of [stored]: the owner's play state stays.
  String _keepUserData(String fresh, String stored) {
    try {
      final next = jsonDecode(fresh) as Map<String, dynamic>;
      final old = jsonDecode(stored) as Map<String, dynamic>;
      if (old['UserData'] != null) next['UserData'] = old['UserData'];
      return jsonEncode(next);
    } catch (_) {
      return stored;
    }
  }

  void _setState(SyncState newState) {
    _state = newState;
    notifyListeners();
  }

  void _scheduleDoneReset() {
    _doneResetTimer?.cancel();
    _doneResetTimer = Timer(const Duration(seconds: 5), () {
      if (_state == SyncState.done) {
        _setState(SyncState.idle);
      }
    });
  }

  @override
  void dispose() {
    _doneResetTimer?.cancel();
    super.dispose();
  }
}
