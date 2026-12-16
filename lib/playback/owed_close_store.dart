import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Where the lease keeps the live stream ids whose `/LiveStreams/Close` did
/// not land, so a close still owed when the app is killed is sent on the next
/// launch (audit 2026-10-11, A-1).
///
/// The server has no reaper for live streams: an unclosed one holds a tuner
/// until the server restarts. A close fails exactly when the server is
/// struggling, which is when the tuner matters most.
abstract class OwedLiveStreamCloseStore {
  /// The ids still owed, oldest first. Expired entries are dropped.
  Future<List<String>> load();

  /// Replaces the stored set with [ids] (an empty list clears it).
  Future<void> save(List<String> ids);
}

class SharedPreferencesOwedCloseStore implements OwedLiveStreamCloseStore {
  SharedPreferencesOwedCloseStore({
    Future<SharedPreferences> Function()? prefs,
    DateTime Function()? clock,
  }) : _prefs = prefs ?? SharedPreferences.getInstance,
       _clock = clock ?? DateTime.now;

  final Future<SharedPreferences> Function() _prefs;
  final DateTime Function() _clock;

  static const String storageKey = 'moontv_owed_live_stream_closes';
  static const int maxEntries = 8;

  /// A live stream id is meaningless after the server restarts, and a close
  /// that has not landed in half a day is not going to.
  static const Duration maxAge = Duration(hours: 12);

  @override
  Future<List<String>> load() async {
    final prefs = await _prefs();
    final text = prefs.getString(storageKey);
    if (text == null || text.isEmpty) return const [];
    Object? decoded;
    try {
      decoded = jsonDecode(text);
    } catch (_) {
      return const [];
    }
    if (decoded is! List) return const [];
    final now = _clock();
    final ids = <String>[];
    for (final entry in decoded) {
      if (entry is! Map) continue;
      final id = entry['id'];
      final at = DateTime.tryParse('${entry['at']}');
      if (id is! String || id.isEmpty || at == null) continue;
      if (now.difference(at) > maxAge) continue;
      ids.add(id);
    }
    return ids;
  }

  @override
  Future<void> save(List<String> ids) async {
    final prefs = await _prefs();
    if (ids.isEmpty) {
      await prefs.remove(storageKey);
      return;
    }
    // Keep the stored timestamp of an id that was already owed, so the
    // expiry counts from the first failure, not the latest retry.
    final previous = <String, String>{};
    final text = prefs.getString(storageKey);
    if (text != null && text.isNotEmpty) {
      try {
        final decoded = jsonDecode(text);
        if (decoded is List) {
          for (final entry in decoded) {
            if (entry is Map && entry['id'] is String) {
              previous[entry['id'] as String] = '${entry['at']}';
            }
          }
        }
      } catch (_) {}
    }
    final now = _clock().toIso8601String();
    final kept = ids.length > maxEntries
        ? ids.sublist(ids.length - maxEntries)
        : ids;
    await prefs.setString(
      storageKey,
      jsonEncode([
        for (final id in kept) {'id': id, 'at': previous[id] ?? now},
      ]),
    );
  }
}
