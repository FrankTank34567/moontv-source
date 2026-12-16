import 'dart:convert';

import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps [PendingStop] records in the device's preferences, so a play
/// session the server was never told stopped (the app was killed, or the
/// stop did not land) is still told on the next launch.
///
/// Small on purpose: one record per play session that is still open or was
/// left unanswered, at most [maxEntries], oldest dropped first. Records past
/// `PlaySessionService.pendingStopMaxAge` are dropped by the flush that reads
/// them.
class SharedPreferencesPendingStopStore implements PendingStopStore {
  SharedPreferencesPendingStopStore({
    Future<SharedPreferences> Function()? prefs,
  }) : _prefs = prefs ?? SharedPreferences.getInstance;

  final Future<SharedPreferences> Function() _prefs;

  static const String storageKey = 'moontv_pending_playback_stops';
  static const int maxEntries = 8;

  /// Every operation goes through this chain, so a progress write still in
  /// flight when the stop's removal arrives cannot land after it and bring
  /// the record back.
  Future<void> _chain = Future<void>.value();

  Future<T> _serialised<T>(Future<T> Function() op) {
    final next = _chain.then((_) => op());
    _chain = next.then((_) {}, onError: (_) {});
    return next;
  }

  @override
  Future<List<PendingStop>> load() =>
      _serialised(() async => (await _read()).values.toList());

  @override
  Future<void> save(PendingStop stop) => _serialised(() async {
    final records = await _read();
    records.remove(stop.key);
    records[stop.key] = stop;
    while (records.length > maxEntries) {
      final oldest = records.values.reduce(
        (a, b) => a.updatedAt.isBefore(b.updatedAt) ? a : b,
      );
      records.remove(oldest.key);
    }
    await _write(records);
  });

  @override
  Future<void> remove(String key) => _serialised(() async {
    final records = await _read();
    if (records.remove(key) != null) await _write(records);
  });

  Future<Map<String, PendingStop>> _read() async {
    final prefs = await _prefs();
    final text = prefs.getString(storageKey);
    final records = <String, PendingStop>{};
    if (text == null || text.isEmpty) return records;
    Object? decoded;
    try {
      decoded = jsonDecode(text);
    } catch (_) {
      return records;
    }
    if (decoded is! List) return records;
    for (final entry in decoded) {
      final record = PendingStop.fromJson(entry);
      if (record != null) records[record.key] = record;
    }
    return records;
  }

  Future<void> _write(Map<String, PendingStop> records) async {
    final prefs = await _prefs();
    if (records.isEmpty) {
      await prefs.remove(storageKey);
      return;
    }
    await prefs.setString(
      storageKey,
      jsonEncode(records.values.map((r) => r.toJson()).toList()),
    );
  }
}
