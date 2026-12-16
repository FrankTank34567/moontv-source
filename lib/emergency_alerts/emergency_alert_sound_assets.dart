/// The alert sounds the home sends as DATA (the catalog's `soundAssets`,
/// the server scripts docs/EMERGENCY-ALERTS-API.md section 3): fetched from the
/// home, checked, kept on this device, and checked again before they play.
///
/// TODAY ONE: `caAttention`, Canada's OFFICIAL Alerting Attention Signal
/// (2026-11-17: the official recording, never an approximation).
///
/// WHY IT IS FETCHED AND NOT SHIPPED (docs/EMERGENCY-ALERTS-SPEC.md section 3,
/// "Terms found (2026-11-17)"). The official recording is Pelmorex's mp3
/// (NPAS Common Look and Feel Guidance 2.0, 8.4.6.2 points to
/// alerts.pelmorex.com). Pelmorex's terms cover the NAAD data feeds and grant
/// no licence to copy, bundle or redistribute the file, so it is not in this
/// app or its repository: the home's alerts container fetched it from the
/// official address, checked its pinned SHA-256, and serves it only to the
/// household's own signed-in clients (`/UnifiedSearch/Alerts/Sound?key=`).
/// This app fetches it from the home, never from anyone else.
///
/// THE HASH PIN. The catalog names each sound's SHA-256 (and size). Bytes
/// are kept only when they match, and are checked again every time before
/// they play ([AlertSoundAssets.verified]); a copy that does not match is
/// deleted. Anything else (missing, wrong, too big) means the gate's tone is
/// played with the app's own chime instead (CLF 2.0, 8.4.2 allows "an
/// alternative alert signal or tone"), never the US signal.
///
/// BOUNDED (the owner 11-14: nothing grows without bound). Only the keys the
/// current catalog lists, and only those this build plays from data
/// ([AlertSoundAssets.usableKeys]); at most [AlertSoundAsset.maxBytes] (1 MB)
/// each; a key the catalog no longer lists is deleted. THIS DEVICE ONLY: a
/// file in the app's own storage, never a preference, so never synced.
///
/// Never in the demo (the service does not call it there).
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../util/platform_detection.dart';
import 'emergency_alert.dart';
import 'emergency_alert_catalog.dart';

/// Where the kept sounds live (tests use [MemoryAlertSoundStore]).
abstract class AlertSoundStore {
  Future<Uint8List?> read(String key);
  Future<void> write(String key, Uint8List data);
  Future<void> delete(String key);

  /// The keys kept now.
  Future<List<String>> keys();
}

/// One file per key in `emergency_alerts/sounds/` under the app's
/// Application Support folder, or its Caches folder on tvOS (which refuses
/// Application Support; a copy the system reclaims is fetched again the next
/// time the catalog loads, and the chime plays meanwhile).
class FileAlertSoundStore implements AlertSoundStore {
  FileAlertSoundStore();

  static const String _ext = '.sound';
  static final RegExp _key = RegExp(r'^[A-Za-z0-9_.\-]{1,64}$');

  Directory? _dir;

  Future<Directory> _folder() async {
    final d = _dir;
    if (d != null) return d;
    final root = PlatformDetection.isAppleTV
        ? await getApplicationCacheDirectory()
        : await getApplicationSupportDirectory();
    final dir = Directory('${root.path}/emergency_alerts/sounds');
    await dir.create(recursive: true);
    return _dir = dir;
  }

  Future<File?> _file(String key) async {
    if (!_key.hasMatch(key)) return null;
    return File('${(await _folder()).path}/$key$_ext');
  }

  @override
  Future<Uint8List?> read(String key) async {
    try {
      final f = await _file(key);
      if (f == null || !f.existsSync()) return null;
      // Never read more than the limit into memory.
      if (await f.length() > AlertSoundAsset.maxBytes) return null;
      return await f.readAsBytes();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(String key, Uint8List data) async {
    if (data.length > AlertSoundAsset.maxBytes) return;
    try {
      final f = await _file(key);
      if (f == null) return;
      // Written beside it, then moved over it: never a half-written sound.
      final tmp = File('${f.path}.part');
      await tmp.writeAsBytes(data, flush: true);
      await tmp.rename(f.path);
    } catch (_) {}
  }

  @override
  Future<void> delete(String key) async {
    try {
      final f = await _file(key);
      if (f != null && f.existsSync()) await f.delete();
    } catch (_) {}
  }

  @override
  Future<List<String>> keys() async {
    try {
      final dir = await _folder();
      final out = <String>[];
      for (final e in dir.listSync()) {
        if (e is! File) continue;
        final name = e.uri.pathSegments.last;
        if (name.endsWith('.part')) {
          // A write that never finished.
          try {
            e.deleteSync();
          } catch (_) {}
          continue;
        }
        if (!name.endsWith(_ext)) continue;
        out.add(name.substring(0, name.length - _ext.length));
      }
      return out;
    } catch (_) {
      return const <String>[];
    }
  }
}

/// In memory, for tests.
@visibleForTesting
class MemoryAlertSoundStore implements AlertSoundStore {
  final Map<String, Uint8List> files = <String, Uint8List>{};

  @override
  Future<Uint8List?> read(String key) async => files[key];

  @override
  Future<void> write(String key, Uint8List data) async => files[key] = data;

  @override
  Future<void> delete(String key) async => files.remove(key);

  @override
  Future<List<String>> keys() async => files.keys.toList();
}

/// Fetches, checks, keeps and hands out the catalog's sounds.
class AlertSoundAssets {
  AlertSoundAssets({AlertSoundStore? store})
      : _store = store ?? FileAlertSoundStore();

  final AlertSoundStore _store;

  /// The sound keys this build plays from data. A key the catalog lists
  /// that is not here is neither fetched nor kept.
  static final Set<String> usableKeys = <String>{AlertTone.caAttention.name};

  /// How long after a failed or refused fetch the same sound is not asked
  /// for again (the catalog is asked for on every launch and return).
  static const Duration retryAfter = Duration(minutes: 10);

  final Map<String, DateTime> _failedAt = <String, DateTime>{};

  /// Brings the kept sounds in line with [catalog]: deletes every kept key
  /// it does not list, and fetches (through [fetch]) each listed sound whose
  /// kept copy is missing or does not match. A null [fetch] (nobody signed
  /// in) only deletes: nothing is asked, and nothing counts as refused.
  /// Never throws.
  Future<void> sync(
    AlertCatalog catalog,
    Future<Uint8List?> Function(String key)? fetch, {
    DateTime? now,
  }) async {
    final at = now ?? DateTime.now();
    final wanted = <String, AlertSoundAsset>{
      for (final a in catalog.soundAssets)
        if (usableKeys.contains(a.key)) a.key: a,
    };
    try {
      for (final k in await _store.keys()) {
        if (!wanted.containsKey(k)) await _store.delete(k);
      }
    } catch (_) {}
    for (final a in wanted.values) {
      try {
        if (a.matches(await _store.read(a.key))) continue;
        // A copy that is there but wrong is never kept.
        await _store.delete(a.key);
        if (fetch == null) continue;
        final pin = '${a.key}|${a.sha256}';
        final failed = _failedAt[pin];
        if (failed != null && at.difference(failed) < retryAfter) continue;
        final data = await fetch(a.key);
        if (a.matches(data)) {
          await _store.write(a.key, data!);
          _failedAt.remove(pin);
        } else {
          _failedAt[pin] = at;
        }
      } catch (_) {
        _failedAt['${a.key}|${a.sha256}'] = at;
      }
    }
  }

  /// The kept bytes of sound [key], only when [catalog] lists it and they
  /// still hash to the catalog's SHA-256 (checked now, every time); else
  /// null, and the caller plays the chime.
  Future<Uint8List?> verified(AlertCatalog catalog, String key) async {
    if (!usableKeys.contains(key)) return null;
    final asset = catalog.soundAsset(key);
    if (asset == null) return null;
    try {
      final data = await _store.read(key);
      return asset.matches(data) ? data : null;
    } catch (_) {
      return null;
    }
  }
}
