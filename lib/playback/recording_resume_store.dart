import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// The viewer's place in a recording, kept under the recording's FILE NAME
/// rather than its item id (timeshift Stage 4, the design notes
/// section 2.7).
///
/// Why the id is not enough: a recording is written as `<name>.ts`, and
/// twenty to thirty minutes after it stops the server's sweep remuxes it to
/// `<name>.mkv` and removes the original (`dvr-remux-sweep`, measured
/// 2026-09-23). Jellyfin's item id is a hash of the path (LESSONS 13.7), so
/// the `.mkv` is a new item with no watched state and no resume point, and
/// a viewer who left a recording five minutes before its end and came back
/// after the remux was put back at the start. The base name is the one thing
/// the two files share, so that is the key.
///
/// The recording's own axis: 0 is the start of the recording, which is what
/// both the growing `.ts` (opened through `LiveRecordingSource`) and the
/// finished `.mkv` (a plain file) mean by a position. Not the live session's
/// axis, which begins wherever the reader opened the file.
///
/// Small on purpose: at most [maxEntries] names, each dropped after
/// [maxAge]. A household's recordings do not need more, and an old entry can
/// only be wrong (a re-recorded episode with the same name, say).
class RecordingResumeStore {
  RecordingResumeStore({Future<SharedPreferences> Function()? prefs})
      : _prefs = prefs ?? SharedPreferences.getInstance;

  final Future<SharedPreferences> Function() _prefs;

  /// Every operation on THIS instance goes through this chain, so a save
  /// still in flight when the recording is cleared cannot land after the
  /// clear and put the viewer back at a place they finished. The live host
  /// holds one instance for the whole of a recording for exactly this
  /// reason. Per instance, not static: a static chain would let an operation
  /// stranded by a torn-down zone (a widget test's) block every later one.
  Future<void> _chain = Future<void>.value();

  Future<T> _serialised<T>(Future<T> Function() op) {
    final next = _chain.then((_) => op());
    _chain = next.then((_) {}, onError: (_) {});
    return next;
  }

  static const String storageKey = 'moontv_recording_resume_by_name';
  static const int maxEntries = 50;
  static const Duration maxAge = Duration(days: 7);

  /// Positions under [nearEnd] of the booked length are not worth keeping:
  /// the viewer had barely started.
  static const Duration minimumWorthKeeping = Duration(seconds: 30);

  /// Files the position for [key] (a base name, see
  /// `LiveRecordingSource.resumeKeyFor`). A position under
  /// [minimumWorthKeeping] clears the entry instead.
  ///
  /// [folder] is the folder the recording's file sits in
  /// (`LiveRecordingSource.resumeFolderFor`). The remux writes the `.mkv`
  /// beside the `.ts`, and the server lists the finished file as an ordinary
  /// episode or film with nothing else to say it was recorded, so the folder
  /// and the name together are what let the finished file find this place
  /// (`RecordingResumePoint.resolve`).
  Future<void> save({
    required String key,
    required Duration position,
    String? itemId,
    String? folder,
    DateTime? now,
  }) {
    if (key.isEmpty) return Future<void>.value();
    return _serialised(() async {
      final clock = now ?? DateTime.now();
      final entries = await _load(clock);
      if (position < minimumWorthKeeping) {
        entries.remove(key);
      } else {
        entries[key] = <String, dynamic>{
          'positionMs': position.inMilliseconds,
          'savedAt': clock.toUtc().toIso8601String(),
          'itemId': ?itemId,
          'folder': ?folder,
        };
      }
      await _store(entries);
    });
  }

  /// The filed position for [key], or null when none is filed or the entry
  /// has aged out.
  Future<Duration?> lookup(String key, {DateTime? now}) {
    if (key.isEmpty) return Future<Duration?>.value();
    return _serialised(() async {
      final entries = await _load(now ?? DateTime.now());
      final entry = entries[key];
      if (entry == null) return null;
      final ms = (entry['positionMs'] as num?)?.toInt();
      if (ms == null || ms <= 0) return null;
      return Duration(milliseconds: ms);
    });
  }

  /// The folder [key] was filed from, or null when the entry is missing,
  /// aged out, or was filed before folders were kept.
  Future<String?> lookupFolder(String key, {DateTime? now}) {
    if (key.isEmpty) return Future<String?>.value();
    return _serialised(() async {
      final entries = await _load(now ?? DateTime.now());
      final folder = entries[key]?['folder']?.toString();
      return folder == null || folder.isEmpty ? null : folder;
    });
  }

  /// Forgets [key]: the viewer watched it to the end, or started it over.
  Future<void> clear(String key) {
    if (key.isEmpty) return Future<void>.value();
    return _serialised(() async {
      final entries = await _load(DateTime.now());
      if (entries.remove(key) != null) await _store(entries);
    });
  }

  /// True when anything at all is filed, so a caller can skip fetching a
  /// path it would only use to look here.
  Future<bool> get isEmpty =>
      _serialised(() async => (await _load(DateTime.now())).isEmpty);

  Future<Map<String, Map<String, dynamic>>> _load(DateTime now) async {
    final prefs = await _prefs();
    final text = prefs.getString(storageKey);
    if (text == null || text.isEmpty) return <String, Map<String, dynamic>>{};
    Object? decoded;
    try {
      decoded = jsonDecode(text);
    } catch (_) {
      return <String, Map<String, dynamic>>{};
    }
    if (decoded is! Map) return <String, Map<String, dynamic>>{};
    final entries = <String, Map<String, dynamic>>{};
    for (final entry in decoded.entries) {
      final value = entry.value;
      if (value is! Map) continue;
      final savedAt = DateTime.tryParse(value['savedAt']?.toString() ?? '');
      if (savedAt == null || now.toUtc().difference(savedAt) > maxAge) {
        continue;
      }
      entries[entry.key.toString()] = value.cast<String, dynamic>();
    }
    return entries;
  }

  Future<void> _store(Map<String, Map<String, dynamic>> entries) async {
    final prefs = await _prefs();
    if (entries.isEmpty) {
      await prefs.remove(storageKey);
      return;
    }
    if (entries.length > maxEntries) {
      // Oldest first out.
      final keys = entries.keys.toList()
        ..sort((a, b) {
          final ta = entries[a]!['savedAt']?.toString() ?? '';
          final tb = entries[b]!['savedAt']?.toString() ?? '';
          return ta.compareTo(tb);
        });
      for (final key in keys.take(entries.length - maxEntries)) {
        entries.remove(key);
      }
    }
    await prefs.setString(storageKey, jsonEncode(entries));
  }
}
