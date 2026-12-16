/// What this device remembers about the alerts it has shown: which it has
/// dismissed (or shown in full, for a banner) and which it has sounded, by
/// id and revision, so a relaunch never takes over the screen again or
/// sounds the signal twice for the same alert. A new revision (an Update)
/// is a new key, so an updated alert is shown again. A snoozed full-screen
/// alert is remembered with the time it comes back. An alert taken off the
/// strip (Dismiss in its details, the owner 2026-11-18) is remembered as hidden
/// until it is updated. An alert that slid off the strip by itself (the owner
/// 2026-11-22: "non consequential alerts should slide away over time if not
/// acknowledged") is remembered with how severe it was then, so it never
/// comes back unless it is updated or grows more severe; when each alert
/// came onto the strip is remembered too, so a relaunch does not restart its
/// time.
///
/// BOUNDED (the owner 11-14, "nothing grows without bound"; spec section 6): only
/// keys of alerts still active are kept, and at most [maxKeys] of each.
library;

import 'dart:convert';

class EmergencyAlertMemory {
  EmergencyAlertMemory({
    Iterable<String>? dismissed,
    Iterable<String>? sounded,
    Map<String, DateTime>? snoozed,
    Iterable<String>? hidden,
    Map<String, DateTime>? onStrip,
    Map<String, String>? slid,
  })  : _dismissed = <String>{...?dismissed},
        _hidden = <String>{...?hidden},
        _sounded = <String>{...?sounded},
        _snoozed = <String, DateTime>{...?snoozed},
        _onStrip = <String, DateTime>{...?onStrip},
        _slid = <String, String>{...?slid};

  static const int maxKeys = 200;

  final Set<String> _dismissed;
  final Set<String> _sounded;
  final Map<String, DateTime> _snoozed;
  final Set<String> _hidden;
  final Map<String, DateTime> _onStrip;
  final Map<String, String> _slid;

  bool isDismissed(String key) => _dismissed.contains(key);
  bool wasSounded(String key) => _sounded.contains(key);

  /// Taken off the strip on this device until the alert is updated.
  bool isHidden(String key) => _hidden.contains(key);

  /// True when it was not already hidden.
  bool hide(String key) => _add(_hidden, key);
  int get hiddenCount => _hidden.length;

  /// True when it was not already remembered.
  bool dismiss(String key) => _add(_dismissed, key);
  bool markSounded(String key) => _add(_sounded, key);

  /// When a snoozed alert comes back, or null when it is not snoozed.
  DateTime? snoozedUntil(String key) => _snoozed[key];

  /// Snoozed until [until] (replacing an earlier snooze).
  void snooze(String key, DateTime until) {
    _snoozed.remove(key);
    _snoozed[key] = until.toUtc();
    while (_snoozed.length > maxKeys) {
      _snoozed.remove(_snoozed.keys.first);
    }
  }

  /// The soonest snooze that ends after [now], or null.
  DateTime? nextSnoozeEnd(DateTime now) {
    DateTime? soonest;
    for (final t in _snoozed.values) {
      if (!t.isAfter(now)) continue;
      if (soonest == null || t.isBefore(soonest)) soonest = t;
    }
    return soonest;
  }

  int get snoozedCount => _snoozed.length;

  /// When [key] came onto the strip (its slide-away time runs from then),
  /// or null.
  DateTime? onStripSince(String key) => _onStrip[key];

  /// [key] came onto the strip at [at]; an earlier time is kept.
  bool markOnStrip(String key, DateTime at) {
    if (_onStrip.containsKey(key)) return false;
    _onStrip[key] = at.toUtc();
    _trim(_onStrip);
    return true;
  }

  /// Its time starts again the next time it is on the strip (a snooze).
  bool clearOnStrip(String key) => _onStrip.remove(key) != null;

  /// How severe [key] was when it slid away ([AlertCatalog.severityMarkOf]),
  /// or null when it has not slid away.
  String? slidAway(String key) => _slid[key];

  /// [key] slid off the strip by itself, as severe as [mark].
  void slide(String key, String mark) {
    _slid.remove(key);
    _slid[key] = mark;
    _trim(_slid);
  }

  /// Back on the strip (it grew more severe): as new, its time from now.
  bool unslide(String key) {
    final was = _slid.remove(key) != null;
    _onStrip.remove(key);
    return was;
  }

  /// No longer read: a banner shown again is held while it is read.
  bool undismiss(String key) => _dismissed.remove(key);

  int get onStripCount => _onStrip.length;
  int get slidCount => _slid.length;

  void _trim(Map<String, Object> map) {
    while (map.length > maxKeys) {
      map.remove(map.keys.first);
    }
  }

  int get dismissedCount => _dismissed.length;
  int get soundedCount => _sounded.length;

  bool _add(Set<String> set, String key) {
    if (!set.add(key)) return false;
    // Oldest first out (a LinkedHashSet keeps insertion order).
    while (set.length > maxKeys) {
      set.remove(set.first);
    }
    return true;
  }

  /// Forgets every key that is not in [activeKeys]. True when anything went.
  bool keepOnly(Set<String> activeKeys) {
    int total() =>
        _dismissed.length +
        _sounded.length +
        _snoozed.length +
        _hidden.length +
        _onStrip.length +
        _slid.length;
    final before = total();
    _dismissed.removeWhere((k) => !activeKeys.contains(k));
    _sounded.removeWhere((k) => !activeKeys.contains(k));
    _snoozed.removeWhere((k, _) => !activeKeys.contains(k));
    _hidden.removeWhere((k) => !activeKeys.contains(k));
    _onStrip.removeWhere((k, _) => !activeKeys.contains(k));
    _slid.removeWhere((k, _) => !activeKeys.contains(k));
    return before != total();
  }

  String encode() => jsonEncode(<String, Object>{
        'dismissed': _dismissed.toList(),
        'sounded': _sounded.toList(),
        if (_hidden.isNotEmpty) 'hidden': _hidden.toList(),
        if (_snoozed.isNotEmpty)
          'snoozed': <String, String>{
            for (final e in _snoozed.entries) e.key: e.value.toIso8601String(),
          },
        if (_onStrip.isNotEmpty)
          'onStrip': <String, String>{
            for (final e in _onStrip.entries) e.key: e.value.toIso8601String(),
          },
        if (_slid.isNotEmpty) 'slid': Map<String, String>.of(_slid),
      });

  static EmergencyAlertMemory decode(String raw) {
    if (raw.trim().isEmpty) return EmergencyAlertMemory();
    try {
      final json = jsonDecode(raw);
      if (json is! Map) return EmergencyAlertMemory();
      List<String> list(Object? v) => v is List
          ? v.whereType<String>().take(maxKeys).toList()
          : const <String>[];
      Map<String, DateTime> times(Object? raw) {
        final out = <String, DateTime>{};
        if (raw is Map) {
          for (final e in raw.entries.take(maxKeys)) {
            final v = e.value;
            final t = v is String ? DateTime.tryParse(v) : null;
            if (e.key is String && t != null) out[e.key as String] = t.toUtc();
          }
        }
        return out;
      }

      final snoozed = times(json['snoozed']);
      final slid = <String, String>{};
      final rawSlid = json['slid'];
      if (rawSlid is Map) {
        for (final e in rawSlid.entries.take(maxKeys)) {
          if (e.key is String && e.value is String) {
            slid[e.key as String] = e.value as String;
          }
        }
      }
      return EmergencyAlertMemory(
        dismissed: list(json['dismissed']),
        sounded: list(json['sounded']),
        snoozed: snoozed,
        hidden: list(json['hidden']),
        onStrip: times(json['onStrip']),
        slid: slid,
      );
    } catch (_) {
      return EmergencyAlertMemory();
    }
  }
}
