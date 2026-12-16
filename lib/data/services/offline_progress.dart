/// Watch progress made on downloaded copies, kept per profile and sent to the
/// server as that profile when it can be reached (DOWNLOADS-2026-10-10
/// section 4).
///
/// Before this the downloads table held one position per item with no owner,
/// and the reconnect sync sent it as whoever was signed in then. It also read
/// a position of 0 as "watched", so a film started and stopped at the start
/// offline came back marked played. Here watched is its own flag, set at 90%
/// of the runtime (Jellyfin's MaxResumePct), and nothing is sent for 0.
library;

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../database/offline_database.dart';
import '../repositories/offline_repository.dart';

/// The fraction of the runtime at which a report counts as watched.
const double kPlayedFraction = 0.9;

/// [positionTicks] as a report: a position, or watched (position 0).
({int positionTicks, bool played}) progressReport(
  int positionTicks,
  int? runtimeTicks,
) {
  final ticks = positionTicks < 0 ? 0 : positionTicks;
  if (runtimeTicks != null &&
      runtimeTicks > 0 &&
      ticks >= runtimeTicks * kPlayedFraction) {
    return (positionTicks: 0, played: true);
  }
  return (positionTicks: ticks, played: false);
}

int? runtimeTicksOf(Map<String, dynamic> metadata) {
  final direct = (metadata['RunTimeTicks'] as num?)?.toInt();
  if (direct != null && direct > 0) return direct;
  final sources = metadata['MediaSources'];
  if (sources is List && sources.isNotEmpty && sources.first is Map) {
    return ((sources.first as Map)['RunTimeTicks'] as num?)?.toInt();
  }
  return null;
}

/// Writes local playback of a downloaded copy into the per-profile queue, and
/// moves the copy's own position and watched date when the player is the
/// profile that made it.
class OfflineProgressRecorder {
  OfflineProgressRecorder(
    this._repo, {
    required String? Function() userId,
    DateTime Function()? clock,
  }) : _userId = userId,
       _clock = clock ?? DateTime.now;

  final OfflineRepository _repo;

  /// The signed-in profile; the server is the download's own.
  final String? Function() _userId;
  final DateTime Function() _clock;

  Future<void> record(String itemId, int positionTicks) async {
    final row = await _repo.getItem(itemId);
    if (row == null) return;
    final report = progressReport(
      positionTicks,
      runtimeTicksOf(row.parsedMetadata),
    );
    final who = _userId();
    final now = _clock();
    if (who != null && who.isNotEmpty) {
      await _repo.putPendingProgress(
        PendingProgressCompanion.insert(
          serverId: row.serverId,
          userId: who,
          itemId: itemId,
          positionTicks: Value(report.positionTicks),
          played: Value(report.played),
          cleared: const Value(false),
          runtimeTicks: Value(runtimeTicksOf(row.parsedMetadata)),
          updatedAt: now,
        ),
      );
    }
    final isOwner =
        row.ownerUserId == null || (who != null && row.ownerUserId == who);
    if (isOwner) {
      await _repo.updateOwnerPosition(itemId, positionTicks);
      if (report.played && row.watchedAt == null) {
        await _repo.setWatchedAt(itemId, now);
      }
    }
  }

  /// An offline "Mark Watched" / "Mark Unwatched" by the signed-in profile.
  /// Returns false when there is no profile or no such download.
  Future<bool> mark(String itemId, {required bool played}) async {
    final who = _userId();
    if (who == null || who.isEmpty) return false;
    final row = await _repo.getItem(itemId);
    if (row == null) return false;
    final now = _clock();
    await _repo.putPendingProgress(
      PendingProgressCompanion.insert(
        serverId: row.serverId,
        userId: who,
        itemId: itemId,
        positionTicks: const Value(0),
        played: Value(played),
        cleared: Value(!played),
        runtimeTicks: Value(runtimeTicksOf(row.parsedMetadata)),
        updatedAt: now,
      ),
    );
    if (row.ownerUserId == null || row.ownerUserId == who) {
      await _repo.updateOwnerPosition(itemId, 0);
      await _repo.setWatchedAt(itemId, played ? (row.watchedAt ?? now) : null);
    }
    return true;
  }

  /// The server took the report directly, so the queued copy is not needed.
  Future<void> forwarded(String itemId) async {
    final who = _userId();
    if (who == null || who.isEmpty) return;
    final row = await _repo.getItem(itemId);
    if (row == null) return;
    await _repo.deletePendingProgress(row.serverId, who, itemId);
  }
}

/// The calls the sync needs, as one profile.
abstract class UserDataTransport {
  /// The profile's UserData for the item, or null when it cannot be read.
  Future<Map<String, dynamic>?> fetchUserData({
    required String userId,
    required String token,
    required String itemId,
  });

  /// `POST /UserItems/{id}/UserData`: the resume position.
  Future<void> pushPosition({
    required String userId,
    required String token,
    required String itemId,
    required int positionTicks,
    required DateTime lastPlayed,
  });

  /// `DELETE /UserPlayedItems/{id}`: unwatched.
  Future<void> markUnplayed({
    required String userId,
    required String token,
    required String itemId,
  });

  /// `POST /UserPlayedItems/{id}`: watched.
  Future<void> markPlayed({
    required String userId,
    required String token,
    required String itemId,
    required DateTime datePlayed,
  });
}

class ProgressSyncResult {
  const ProgressSyncResult({
    this.sent = 0,
    this.adopted = 0,
    this.failed = 0,
    this.waiting = 0,
  });

  /// Entries the server took.
  final int sent;

  /// Entries the server's own state outranked (dropped, nothing sent).
  final int adopted;
  final int failed;

  /// Entries of profiles with no stored sign-in on this device.
  final int waiting;

  @override
  String toString() =>
      'sent=$sent adopted=$adopted failed=$failed waiting=$waiting';
}

/// Sends the queue for [serverIds] (the app's id for the server, and its
/// address, which older series downloads stored instead), each entry as its
/// own profile.
///
/// The rules are the ones the old sync used: a watched mark on the server wins
/// over a partial offline position; between partial positions the furthest
/// wins; an offline watched mark is always sent. A position of 0 that is not
/// watched is dropped without a call.
Future<ProgressSyncResult> syncPendingProgress({
  required OfflineRepository repo,
  required Set<String> serverIds,
  required UserDataTransport transport,
  required String? Function(String serverId, String userId) tokenFor,
}) async {
  var sent = 0, adopted = 0, failed = 0, waiting = 0;
  final entries = [
    for (final e in await repo.getPendingProgress())
      if (serverIds.contains(e.serverId)) e,
  ];
  for (final entry in entries) {
    final token = tokenFor(entry.serverId, entry.userId);
    if (token == null || token.isEmpty) {
      waiting++;
      continue;
    }
    try {
      if (entry.cleared) {
        await transport.markUnplayed(
          userId: entry.userId,
          token: token,
          itemId: entry.itemId,
        );
        await repo.deletePendingProgress(
          entry.serverId,
          entry.userId,
          entry.itemId,
        );
        sent++;
        continue;
      }
      if (!entry.played && entry.positionTicks <= 0) {
        await repo.deletePendingProgress(
          entry.serverId,
          entry.userId,
          entry.itemId,
        );
        adopted++;
        continue;
      }
      Map<String, dynamic>? server;
      try {
        server = await transport.fetchUserData(
          userId: entry.userId,
          token: token,
          itemId: entry.itemId,
        );
      } catch (_) {
        server = null;
      }
      final serverPlayed = server?['Played'] == true;
      final serverTicks =
          (server?['PlaybackPositionTicks'] as num?)?.toInt() ?? 0;
      if (!entry.played &&
          (serverPlayed || serverTicks > entry.positionTicks)) {
        await repo.deletePendingProgress(
          entry.serverId,
          entry.userId,
          entry.itemId,
        );
        adopted++;
        continue;
      }
      if (entry.played) {
        await transport.markPlayed(
          userId: entry.userId,
          token: token,
          itemId: entry.itemId,
          datePlayed: entry.updatedAt,
        );
      } else {
        await transport.pushPosition(
          userId: entry.userId,
          token: token,
          itemId: entry.itemId,
          positionTicks: entry.positionTicks,
          lastPlayed: entry.updatedAt,
        );
      }
      await repo.deletePendingProgress(
        entry.serverId,
        entry.userId,
        entry.itemId,
      );
      sent++;
    } catch (e) {
      debugPrint('[Sync] progress for ${entry.itemId} as ${entry.userId}: $e');
      failed++;
    }
  }
  return ProgressSyncResult(
    sent: sent,
    adopted: adopted,
    failed: failed,
    waiting: waiting,
  );
}

/// [UserDataTransport] over HTTP with each profile's own token in the
/// `Authorization` header (the form this Jellyfin accepts).
class HttpUserDataTransport implements UserDataTransport {
  HttpUserDataTransport({required String Function() baseUrl, Dio? dio})
    : _baseUrl = baseUrl,
      _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 15),
            ),
          );

  final String Function() _baseUrl;
  final Dio _dio;

  Options _auth(String token) => Options(
    headers: {'Authorization': 'MediaBrowser Token="$token"'},
    responseType: ResponseType.json,
  );

  static String _date(DateTime at) => at.toUtc().toIso8601String();

  @override
  Future<Map<String, dynamic>?> fetchUserData({
    required String userId,
    required String token,
    required String itemId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${_baseUrl()}/UserItems/$itemId/UserData',
      queryParameters: {'userId': userId},
      options: _auth(token),
    );
    return response.data;
  }

  @override
  Future<void> pushPosition({
    required String userId,
    required String token,
    required String itemId,
    required int positionTicks,
    required DateTime lastPlayed,
  }) async {
    await _dio.post<void>(
      '${_baseUrl()}/UserItems/$itemId/UserData',
      queryParameters: {'userId': userId},
      data: {
        'PlaybackPositionTicks': positionTicks,
        'LastPlayedDate': _date(lastPlayed),
      },
      options: _auth(token),
    );
  }

  @override
  Future<void> markUnplayed({
    required String userId,
    required String token,
    required String itemId,
  }) async {
    await _dio.delete<void>(
      '${_baseUrl()}/UserPlayedItems/$itemId',
      queryParameters: {'userId': userId},
      options: _auth(token),
    );
  }

  @override
  Future<void> markPlayed({
    required String userId,
    required String token,
    required String itemId,
    required DateTime datePlayed,
  }) async {
    await _dio.post<void>(
      '${_baseUrl()}/UserPlayedItems/$itemId',
      queryParameters: {'userId': userId, 'datePlayed': _date(datePlayed)},
      options: _auth(token),
    );
  }
}
