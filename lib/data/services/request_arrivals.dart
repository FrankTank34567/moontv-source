import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../utils/request_progress.dart';
import 'items_by_ids.dart';

/// Which of the Recording Manager's groups a request belongs in.
enum RequestPlace {
  /// Still to come: the "Requested" group, with its progress.
  waiting,

  /// Here, recently: the short "Arrived" group, with Play.
  arrived,

  /// Here, and either started or here for a day: not in the Recording
  /// Manager any more. Nothing is deleted; the request stays on the server
  /// and the title is in the library (and on Home's "Just arrived" row).
  gone,
}

/// THE RULE for clearing arrived requests (the owner, 2026-10-17: "Shouldn't these
/// clear out when done?"). Written here, once, and pinned by
/// `test/livetv/request_arrivals_test.dart`:
///
///  1. A request that is not here (on its way, waiting, paused, refused, or
///     only partly here) stays in **Requested**.
///  2. A request that is here moves to **Arrived**, with a Play button, at
///     the moment it is first seen here.
///  3. It leaves the Recording Manager at the FIRST of:
///     * it has been played: this person started it (Jellyfin has a resume
///       point, a played mark, or for a series any part played), or pressed
///       Play on it from the Arrived row; or
///     * [window] (24 hours) has passed since it arrived.
///  4. "Arrived" is the EARLIER of the server's own arrival time
///     (`ArrivedUtc`, the moment the request was marked complete) and the
///     first time this app saw it here for this person. A television that
///     was off for two days does not show a two-day-old arrival as new; a
///     server too old to send the time still clears it a day after the app
///     first saw it.
///  5. Per person: one person playing it does not clear it for another.
///
/// The list is only ever filtered: no request is cancelled or deleted.
abstract final class RequestArrivalRule {
  static const Duration window = Duration(hours: 24);

  static RequestPlace placeOf({
    required RequestProgress progress,
    required DateTime now,
    DateTime? serverArrivedAt,
    DateTime? firstSeenHere,
    required bool started,
  }) {
    if (!progress.isHere) return RequestPlace.waiting;
    if (started) return RequestPlace.gone;
    final arrivedAt = earliest(serverArrivedAt, firstSeenHere);
    if (arrivedAt != null && !now.isBefore(arrivedAt.add(window))) {
      return RequestPlace.gone;
    }
    return RequestPlace.arrived;
  }

  static DateTime? earliest(DateTime? a, DateTime? b) {
    if (a == null) return b;
    if (b == null) return a;
    return a.isBefore(b) ? a : b;
  }
}

/// Which of [itemIds] this person has started, by Jellyfin's own record.
typedef StartedItemsLookup = Future<Set<String>> Function(List<String> itemIds);

/// Whether a Jellyfin item's user data says it has been started.
bool userDataSaysStarted(Map<String, dynamic>? userData) {
  if (userData == null) return false;
  if (userData['Played'] == true) return true;
  final position = userData['PlaybackPositionTicks'];
  if (position is num && position > 0) return true;
  // A series part-watched carries the share watched (Jellyfin's own).
  final percent = userData['PlayedPercentage'];
  if (percent is num && percent > 0) return true;
  return false;
}

/// [StartedItemsLookup] through the signed-in person's own item reads.
StartedItemsLookup startedItemsFrom(ItemsApi api) => (ids) async {
      final response = await getItemsByIds(api, ids);
      final started = <String>{};
      for (final raw in (response['Items'] as List?) ?? const <dynamic>[]) {
        if (raw is! Map) continue;
        final id = raw['Id']?.toString();
        if (id == null) continue;
        final userData = (raw['UserData'] as Map?)?.cast<String, dynamic>();
        if (userDataSaysStarted(userData)) started.add(_norm(id));
      }
      return started;
    };

String _norm(String id) => id.replaceAll('-', '').toLowerCase();

/// The per-person memory behind [RequestArrivalRule]: when this app first saw
/// each request here, and which ones were played from the Arrived row.
/// Kept on the device under the person's id, pruned after a week.
class RequestArrivals {
  RequestArrivals({
    required PreferenceStore store,
    required String userId,
    StartedItemsLookup? startedItems,
    DateTime Function()? clock,
  })  : _store = store,
        _userId = userId,
        _startedItems = startedItems,
        _clock = clock ?? DateTime.now;

  final PreferenceStore _store;
  final String _userId;
  final StartedItemsLookup? _startedItems;
  final DateTime Function() _clock;

  static const Duration _keepFor = Duration(days: 7);

  String get _seenKey => 'request_arrivals_seen_v1_$_userId';
  String get _playedKey => 'request_arrivals_played_v1_$_userId';

  /// requestId -> when first seen here (ms since epoch, UTC).
  Map<String, int> _readSeen() {
    final out = <String, int>{};
    for (final entry in _store.getStringList(_seenKey) ?? const <String>[]) {
      final at = entry.lastIndexOf('@');
      if (at <= 0) continue;
      final ms = int.tryParse(entry.substring(at + 1));
      if (ms != null) out[entry.substring(0, at)] = ms;
    }
    return out;
  }

  Future<void> _writeSeen(Map<String, int> seen) => _store.setStringList(
        _seenKey,
        [for (final e in seen.entries) '${e.key}@${e.value}'],
      );

  Set<String> _readPlayed() =>
      (_store.getStringList(_playedKey) ?? const <String>[]).toSet();

  /// Played from the Arrived row: gone from the manager at once, before
  /// Jellyfin's own record of it comes back.
  Future<void> markPlayed(String requestId) async {
    final played = _readPlayed()..add(requestId);
    await _store.setStringList(_playedKey, played.toList(growable: false));
  }

  /// Every request's place, by id. A failed started-lookup counts as "not
  /// started": the row then clears on the clock, never early.
  Future<Map<String, RequestPlace>> sort(
    List<UnifiedRuleOrRequest> requests,
  ) async {
    final now = _clock().toUtc();
    final seen = _readSeen();
    final played = _readPlayed();
    var changed = false;
    final here = <UnifiedRuleOrRequest>[];
    for (final r in requests) {
      if (!requestProgressOf(r).isHere) continue;
      here.add(r);
      if (!seen.containsKey(r.id)) {
        seen[r.id] = now.millisecondsSinceEpoch;
        changed = true;
      }
    }

    var started = const <String>{};
    final lookup = _startedItems;
    final ids = [
      for (final r in here)
        if (r.itemId != null && !played.contains(r.id)) r.itemId!,
    ];
    if (lookup != null && ids.isNotEmpty) {
      try {
        started = await lookup(ids);
      } catch (_) {
        started = const <String>{};
      }
    }

    final places = <String, RequestPlace>{};
    for (final r in requests) {
      final seenMs = seen[r.id];
      places[r.id] = RequestArrivalRule.placeOf(
        progress: requestProgressOf(r),
        now: now,
        serverArrivedAt: r.arrivedAtUtc?.toUtc(),
        firstSeenHere: seenMs == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(seenMs, isUtc: true),
        started: played.contains(r.id) ||
            (r.itemId != null && started.contains(_norm(r.itemId!))),
      );
    }

    // Prune what no longer matters: a week after first sight, or a request
    // the server no longer lists.
    final listed = {for (final r in requests) r.id};
    final cutoff = now.subtract(_keepFor).millisecondsSinceEpoch;
    final before = seen.length;
    seen.removeWhere((id, ms) => ms < cutoff || !listed.contains(id));
    if (changed || seen.length != before) await _writeSeen(seen);
    final playedBefore = played.length;
    played.removeWhere((id) => !listed.contains(id));
    if (played.length != playedBefore) {
      await _store.setStringList(_playedKey, played.toList(growable: false));
    }
    return places;
  }
}
