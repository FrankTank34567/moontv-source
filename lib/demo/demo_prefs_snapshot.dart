import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Everything the app keeps in preferences, written down when the demo
/// starts and put back when it ends, so "Leave the demo" leaves nothing the
/// demo wrote: settings, last-used ids, Home layout, player memory, all of it.
///
/// Every store in the app that persists a setting does it through the one
/// SharedPreferences instance (PreferenceStore, AuthenticationStore, the
/// playback stores), so one snapshot covers them all. The snapshot itself is
/// kept under [storageKey] until it has been put back, so a demo the app was
/// killed in is undone at the next launch ([restoreIfLeftBehind], called from
/// configureDependencies before anything reads a preference).
abstract final class DemoPrefsSnapshot {
  static const storageKey = 'moon_tv_demo_prefs_snapshot_v1';

  /// Writes down every key and value except a snapshot already there.
  static Future<void> take(SharedPreferences prefs) async {
    final values = <String, Object>{};
    for (final key in prefs.getKeys()) {
      if (key == storageKey) continue;
      final value = prefs.get(key);
      final encoded = _encode(value);
      if (encoded != null) values[key] = encoded;
    }
    await prefs.setString(storageKey, jsonEncode(values));
  }

  /// Whether a snapshot is waiting to be put back.
  static bool isPending(SharedPreferences prefs) =>
      prefs.containsKey(storageKey);

  /// Puts every key back as it was when [take] ran: keys added since are
  /// removed, keys changed are reset, keys removed are written again. Then
  /// the snapshot itself goes. Does nothing when there is no snapshot.
  static Future<void> restore(SharedPreferences prefs) async {
    final raw = prefs.getString(storageKey);
    if (raw == null) return;
    Map<String, dynamic> saved;
    try {
      saved = (jsonDecode(raw) as Map).cast<String, dynamic>();
    } catch (_) {
      // Unreadable: nothing can be put back, but the demo's own keys can
      // still be told from nothing, so leave the preferences as they are.
      await prefs.remove(storageKey);
      return;
    }
    for (final key in prefs.getKeys().toList()) {
      if (key == storageKey) continue;
      if (!saved.containsKey(key)) await prefs.remove(key);
    }
    for (final entry in saved.entries) {
      final before = entry.value;
      if (before is! Map) continue;
      final now = _encode(prefs.get(entry.key));
      if (now != null && jsonEncode(now) == jsonEncode(before)) continue;
      await _write(prefs, entry.key, before.cast<String, dynamic>());
    }
    await prefs.remove(storageKey);
  }

  /// At launch: a snapshot still here means the app stopped while the demo
  /// ran. Put the preferences back before anything else reads them.
  static Future<bool> restoreIfLeftBehind() async {
    final prefs = await SharedPreferences.getInstance();
    if (!isPending(prefs)) return false;
    await restore(prefs);
    return true;
  }

  static Map<String, Object>? _encode(Object? value) => switch (value) {
        bool v => {'t': 'b', 'v': v},
        int v => {'t': 'i', 'v': v},
        double v => {'t': 'd', 'v': v},
        String v => {'t': 's', 'v': v},
        List v => {'t': 'l', 'v': [for (final s in v) '$s']},
        _ => null,
      };

  static Future<void> _write(
    SharedPreferences prefs,
    String key,
    Map<String, dynamic> saved,
  ) async {
    final v = saved['v'];
    switch (saved['t']) {
      case 'b':
        await prefs.setBool(key, v as bool);
      case 'i':
        await prefs.setInt(key, (v as num).toInt());
      case 'd':
        await prefs.setDouble(key, (v as num).toDouble());
      case 's':
        await prefs.setString(key, v as String);
      case 'l':
        await prefs.setStringList(key, [for (final s in v as List) '$s']);
    }
  }
}
