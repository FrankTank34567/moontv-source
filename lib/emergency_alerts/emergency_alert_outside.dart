/// Emergency alerts OUTSIDE Moon TV: the number on the app icon, the row on
/// the Apple TV Top Shelf, and notifications on an iPhone or iPad. The rules
/// and the choices, as pure Dart (no platform, no network), so every rule is
/// testable and stays identical to the server's.
///
/// the owner, 2026-11-18: "yes, but there needs to be a plan for how those go away
/// as well"; then "with selectability at the core"; then, about phones: "may
/// be duplicative on iphone, alerts already happen on phones and ipads via
/// alternate means". The contract is the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7; the lifecycle and Apple's facts
/// behind it are docs/EMERGENCY-ALERTS-SPEC.md section 10.
///
/// THE CHOICES ARE THE CATALOG'S. Which places exist ("surfaces"), what they
/// are called on each platform, the push levels, the "skip what my phone
/// already gets" switch and every type's defaults come from the catalog's
/// `outside` block and each type's `outside` (section 7.2). A missing or
/// unknown value falls back to `fallback.outside`, then to OFF (badge
/// false, shelf false, push off): an alert the catalog says nothing about
/// never reaches a place outside the app by guesswork.
///
/// THE RULES (section 7.3), for alert `a` and place `s` on this device:
///  0. `a` did not come from the home's own NOAA Weather Radio receiver
///     (`source` "radio"): a radio alert is never on a phone, the badge or
///     the Top Shelf, whatever its type or a choice (the owner, 2026-11-27; the
///     home's alerts API v1.6 applies the same rule first);
///  1. the master switch ("Show emergency alerts") is on;
///  2. this device's switch for `s` is on (default the surface's
///     `default`), and `s` is one of this platform's places;
///  3. `a` is active (`expires` in the future, checked at the moment of
///     drawing);
///  4. `a` was not dismissed on this device ("Dismiss" in its details, the
///     memory's `hidden` set); an Update is a new revision, so it comes back;
///  5. the type's choice for `s` is on (the stored choice, else the type's
///     default, else the fallback). A FORCED type ignores its per-type
///     choice (always on, push time sensitive), but 1 and 2 still apply:
///     the owner's rule, individual forced types cannot be turned off, the master
///     switches can;
///  6. push only: the level is not off, and NOT (`a.wea` AND this device is
///     WEA capable AND "Skip alerts my phone already gets" is on). Capable:
///     the registration's `weaCapable`; when that is unknown (null), an
///     iPhone counts as capable and an iPad as not.
///
/// STORED PER DEVICE, never synced (the places differ per device: a TV has
/// no notifications, a phone no Top Shelf), and only what differs from the
/// catalog's default, so a catalog edit moves every device that did not
/// choose (UserPreferences.emergencyAlertOutside).
library;

import 'dart:convert';

import 'emergency_alert.dart';
import 'emergency_alert_catalog.dart';

/// The device families the catalog names (`platforms`).
enum OutsidePlatform {
  /// Apple TV.
  tvos,

  /// iPhone and iPad.
  ios;

  static OutsidePlatform? tryParse(Object? raw) {
    final s = raw?.toString().trim();
    for (final v in values) {
      if (v.name == s) return v;
    }
    return null;
  }
}

/// What kind of device this is (`deviceKind`).
enum OutsideDeviceKind {
  appletv,
  iphone,
  ipad;

  static OutsideDeviceKind? tryParse(Object? raw) {
    final s = raw?.toString().trim();
    for (final v in values) {
      if (v.name == s) return v;
    }
    return null;
  }
}

/// The places outside the app (`surfaces[].id`). A surface this build does
/// not know is never shown.
enum OutsideSurface {
  badge,
  shelf,
  push;

  static OutsideSurface? tryParse(Object? raw) {
    final s = raw?.toString().trim();
    for (final v in values) {
      if (v.name == s) return v;
    }
    return null;
  }
}

/// How a notification arrives on an iPhone or iPad (`pushLevels`), mapped by
/// the server to iOS's interruption levels.
enum PushLevel {
  off,

  /// "Quiet": goes to the list without lighting the screen or a sound.
  passive,

  /// "Normal".
  active,

  /// "Time sensitive": can break through a Focus that allows it.
  timeSensitive;

  static PushLevel? tryParse(Object? raw) {
    final s = raw?.toString().trim();
    for (final v in values) {
      if (v.name == s) return v;
    }
    return null;
  }
}

String _str(Object? v, int max) {
  if (v is! String) return '';
  final t = v.trim();
  return t.length > max ? t.substring(0, max) : t;
}

/// One place outside the app, as the catalog describes it.
class OutsideSurfaceInfo {
  const OutsideSurfaceInfo({
    required this.surface,
    required this.platforms,
    required this.name,
    this.names = const <OutsidePlatform, String>{},
    this.description = '',
    this.defaultOn = true,
  });

  final OutsideSurface surface;
  final Set<OutsidePlatform> platforms;
  final String name;
  final Map<OutsidePlatform, String> names;
  final String description;
  final bool defaultOn;

  /// `names[platform]` when the catalog has one, else `name`.
  String nameFor(OutsidePlatform p) => names[p] ?? name;

  static OutsideSurfaceInfo? fromJson(Object? json) {
    if (json is! Map) return null;
    final surface = OutsideSurface.tryParse(json['id']);
    if (surface == null) return null;
    final builtIn = OutsideCatalog.builtInSurfaces
        .firstWhere((s) => s.surface == surface);
    final platforms = <OutsidePlatform>{};
    final raw = json['platforms'];
    if (raw is List) {
      for (final p in raw) {
        final v = OutsidePlatform.tryParse(p);
        if (v != null) platforms.add(v);
      }
    }
    final names = <OutsidePlatform, String>{};
    final rawNames = json['names'];
    if (rawNames is Map) {
      for (final e in rawNames.entries) {
        final p = OutsidePlatform.tryParse(e.key);
        final n = _str(e.value, 120);
        if (p != null && n.isNotEmpty) names[p] = n;
      }
    }
    final name = _str(json['name'], 120);
    return OutsideSurfaceInfo(
      surface: surface,
      platforms: raw is List ? platforms : builtIn.platforms,
      name: name.isNotEmpty ? name : builtIn.name,
      names: names,
      description: _str(json['description'], 400),
      defaultOn:
          json['default'] is bool ? json['default'] as bool : builtIn.defaultOn,
    );
  }
}

/// One push level's words.
class OutsidePushLevelInfo {
  const OutsidePushLevelInfo(this.level, this.name, [this.description = '']);
  final PushLevel level;
  final String name;
  final String description;
}

/// One type's outside defaults (or the fallback's).
class OutsideTypeDefaults {
  const OutsideTypeDefaults({
    this.badge = false,
    this.shelf = false,
    this.push = PushLevel.off,
  });

  /// Badge false, shelf false, push off: what nothing said means.
  static const OutsideTypeDefaults off = OutsideTypeDefaults();

  final bool badge;
  final bool shelf;
  final PushLevel push;

  /// True when [s] is on (push: any level but off).
  bool isOn(OutsideSurface s) => switch (s) {
        OutsideSurface.badge => badge,
        OutsideSurface.shelf => shelf,
        OutsideSurface.push => push != PushLevel.off,
      };

  /// Each field from [json] when it is a value this build reads, else from
  /// [base].
  static OutsideTypeDefaults fromJson(Object? json, OutsideTypeDefaults base) {
    if (json is! Map) return base;
    return OutsideTypeDefaults(
      badge: json['badge'] is bool ? json['badge'] as bool : base.badge,
      shelf: json['shelf'] is bool ? json['shelf'] as bool : base.shelf,
      push: PushLevel.tryParse(json['push']) ?? base.push,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is OutsideTypeDefaults &&
      other.badge == badge &&
      other.shelf == shelf &&
      other.push == push;

  @override
  int get hashCode => Object.hash(badge, shelf, push);
}

/// The catalog's `outside` block and each type's `outside` defaults.
class OutsideCatalog {
  const OutsideCatalog({
    this.title = defaultTitle,
    this.intro = '',
    this.forcedNote = defaultForcedNote,
    this.masterOffNote = defaultMasterOffNote,
    this.surfaces = builtInSurfaces,
    this.pushLevels = builtInPushLevels,
    this.skipWeaDefault = true,
    this.skipWeaName = defaultSkipWeaName,
    this.skipWeaDescription = '',
    this.typeDefaults = const <String, OutsideTypeDefaults>{},
    this.fallback = OutsideTypeDefaults.off,
  });

  static const String defaultTitle = 'On other screens';
  static const String defaultForcedNote =
      "Always shown while this device's switch for that place is on.";
  static const String defaultMasterOffNote =
      'Emergency alerts are off, so nothing shows outside Moon TV either.';
  static const String defaultSkipWeaName = 'Skip alerts my phone already gets';

  /// The places this build knows, as the contract describes them, for a
  /// catalog that has no `outside` block (an older home). Every type then
  /// takes the fallback, which is off, so nothing shows anyway.
  static const List<OutsideSurfaceInfo> builtInSurfaces = <OutsideSurfaceInfo>[
    OutsideSurfaceInfo(
      surface: OutsideSurface.badge,
      platforms: {OutsidePlatform.tvos, OutsidePlatform.ios},
      name: 'Badge on the app icon',
      names: {OutsidePlatform.tvos: 'Badge on this TV'},
    ),
    OutsideSurfaceInfo(
      surface: OutsideSurface.shelf,
      platforms: {OutsidePlatform.tvos},
      name: 'Show on Top Shelf',
    ),
    OutsideSurfaceInfo(
      surface: OutsideSurface.push,
      platforms: {OutsidePlatform.ios},
      name: 'Notifications on this phone or iPad',
    ),
  ];

  static const List<OutsidePushLevelInfo> builtInPushLevels =
      <OutsidePushLevelInfo>[
    OutsidePushLevelInfo(PushLevel.off, 'Off'),
    OutsidePushLevelInfo(PushLevel.passive, 'Quiet'),
    OutsidePushLevelInfo(PushLevel.active, 'Normal'),
    OutsidePushLevelInfo(PushLevel.timeSensitive, 'Time sensitive'),
  ];

  final String title;
  final String intro;
  final String forcedNote;
  final String masterOffNote;

  /// In the catalog's order, one per surface this build knows.
  final List<OutsideSurfaceInfo> surfaces;

  /// Every level, in the catalog's order where it lists them.
  final List<OutsidePushLevelInfo> pushLevels;
  final bool skipWeaDefault;
  final String skipWeaName;
  final String skipWeaDescription;

  /// By catalog type id: the types that carry an `outside`.
  final Map<String, OutsideTypeDefaults> typeDefaults;

  /// `fallback.outside`, else off.
  final OutsideTypeDefaults fallback;

  /// A type's defaults: its own `outside`, field by field over the
  /// fallback's; a type with none (or one this build has never seen) gets
  /// the fallback.
  OutsideTypeDefaults defaultsOf(String typeId) =>
      typeDefaults[typeId] ?? fallback;

  /// The places [p] has, in the catalog's order.
  List<OutsideSurfaceInfo> surfacesFor(OutsidePlatform p) =>
      [for (final s in surfaces) if (s.platforms.contains(p)) s];

  OutsideSurfaceInfo? surface(OutsideSurface s) {
    for (final info in surfaces) {
      if (info.surface == s) return info;
    }
    return null;
  }

  String pushLevelName(PushLevel l) {
    for (final p in pushLevels) {
      if (p.level == l) return p.name;
    }
    return builtInPushLevels.firstWhere((p) => p.level == l).name;
  }

  static final Expando<OutsideCatalog> _cache = Expando<OutsideCatalog>();

  /// The outside part of [catalog], read once per catalog object from the
  /// JSON it was read from ([AlertCatalog.raw]).
  static OutsideCatalog of(AlertCatalog catalog) =>
      _cache[catalog] ??= _decode(catalog.raw);

  static OutsideCatalog _decode(String raw) {
    if (raw.trim().isEmpty) return const OutsideCatalog();
    try {
      return fromJson(jsonDecode(raw));
    } catch (_) {
      return const OutsideCatalog();
    }
  }

  /// The whole catalog's JSON (the `outside` block, `types[].outside` and
  /// `fallback.outside`). Never throws; anything unreadable is the
  /// built-in default.
  static OutsideCatalog fromJson(Object? json) {
    if (json is! Map) return const OutsideCatalog();
    final fb = json['fallback'];
    final fallback = OutsideTypeDefaults.fromJson(
        fb is Map ? fb['outside'] : null, OutsideTypeDefaults.off);
    final types = <String, OutsideTypeDefaults>{};
    final rawTypes = json['types'];
    if (rawTypes is List) {
      for (final t in rawTypes.take(500)) {
        if (t is! Map) continue;
        final id = _str(t['id'], 64);
        if (id.isEmpty || !t.containsKey('outside')) continue;
        types.putIfAbsent(
            id, () => OutsideTypeDefaults.fromJson(t['outside'], fallback));
      }
    }
    final block = json['outside'];
    if (block is! Map) {
      return OutsideCatalog(typeDefaults: types, fallback: fallback);
    }
    final surfaces = <OutsideSurfaceInfo>[];
    final rawSurfaces = block['surfaces'];
    if (rawSurfaces is List) {
      final seen = <OutsideSurface>{};
      for (final s in rawSurfaces.take(16)) {
        final info = OutsideSurfaceInfo.fromJson(s);
        if (info != null && seen.add(info.surface)) surfaces.add(info);
      }
    }
    final levels = <OutsidePushLevelInfo>[];
    final rawLevels = block['pushLevels'];
    if (rawLevels is List) {
      final seen = <PushLevel>{};
      for (final l in rawLevels.take(16)) {
        if (l is! Map) continue;
        final level = PushLevel.tryParse(l['id']);
        if (level == null || !seen.add(level)) continue;
        final name = _str(l['name'], 60);
        levels.add(OutsidePushLevelInfo(
          level,
          name.isNotEmpty
              ? name
              : builtInPushLevels.firstWhere((p) => p.level == level).name,
          _str(l['description'], 300),
        ));
      }
    }
    // Every level is offered, the ones the catalog did not list at the end.
    for (final p in builtInPushLevels) {
      if (!levels.any((l) => l.level == p.level)) levels.add(p);
    }
    final skip = block['skipWea'];
    String text(String key, String otherwise, [int max = 400]) {
      final v = _str(block[key], max);
      return v.isNotEmpty ? v : otherwise;
    }

    return OutsideCatalog(
      title: text('title', defaultTitle, 80),
      intro: text('intro', ''),
      forcedNote: text('forcedNote', defaultForcedNote),
      masterOffNote: text('masterOffNote', defaultMasterOffNote),
      surfaces: rawSurfaces is List ? surfaces : builtInSurfaces,
      pushLevels: levels,
      skipWeaDefault: skip is Map && skip['default'] is bool
          ? skip['default'] as bool
          : true,
      skipWeaName: skip is Map && _str(skip['name'], 120).isNotEmpty
          ? _str(skip['name'], 120)
          : defaultSkipWeaName,
      skipWeaDescription: skip is Map ? _str(skip['description'], 400) : '',
      typeDefaults: types,
      fallback: fallback,
    );
  }
}

/// What the person changed for one type, field by field (null: the
/// catalog's default).
class OutsideTypeChoice {
  const OutsideTypeChoice({this.badge, this.shelf, this.push});

  final bool? badge;
  final bool? shelf;
  final PushLevel? push;

  bool get isEmpty => badge == null && shelf == null && push == null;

  /// The effective values over [d].
  OutsideTypeDefaults over(OutsideTypeDefaults d) => OutsideTypeDefaults(
        badge: badge ?? d.badge,
        shelf: shelf ?? d.shelf,
        push: push ?? d.push,
      );

  Map<String, Object> toJson() => <String, Object>{
        'badge': ?badge,
        'shelf': ?shelf,
        if (push != null) 'push': push!.name,
      };

  static OutsideTypeChoice fromJson(Object? json) {
    if (json is! Map) return const OutsideTypeChoice();
    return OutsideTypeChoice(
      badge: json['badge'] is bool ? json['badge'] as bool : null,
      shelf: json['shelf'] is bool ? json['shelf'] as bool : null,
      push: PushLevel.tryParse(json['push']),
    );
  }
}

/// This device's outside choices: only what differs from the catalog.
class OutsideChoices {
  const OutsideChoices({
    this.surfaces = const <OutsideSurface, bool>{},
    this.skipWea,
    this.types = const <String, OutsideTypeChoice>{},
  });

  static const OutsideChoices none = OutsideChoices();

  /// The most types kept (the owner 11-14: nothing grows without bound).
  static const int maxTypes = 200;

  final Map<OutsideSurface, bool> surfaces;
  final bool? skipWea;
  final Map<String, OutsideTypeChoice> types;

  bool surfaceOn(OutsideSurfaceInfo info) =>
      surfaces[info.surface] ?? info.defaultOn;

  bool skipWeaOn(OutsideCatalog c) => skipWea ?? c.skipWeaDefault;

  /// The effective per-type values (the stored choice over the defaults).
  OutsideTypeDefaults typeValues(OutsideCatalog c, String typeId) =>
      (types[typeId] ?? const OutsideTypeChoice()).over(c.defaultsOf(typeId));

  /// Surface [s] switched to [on]; stored only when it differs from the
  /// catalog's default.
  OutsideChoices withSurface(OutsideCatalog c, OutsideSurface s, bool on) {
    final d = c.surface(s)?.defaultOn ?? true;
    final next = Map<OutsideSurface, bool>.of(surfaces);
    if (on == d) {
      next.remove(s);
    } else {
      next[s] = on;
    }
    return OutsideChoices(surfaces: next, skipWea: skipWea, types: types);
  }

  OutsideChoices withSkipWea(OutsideCatalog c, bool on) => OutsideChoices(
        surfaces: surfaces,
        skipWea: on == c.skipWeaDefault ? null : on,
        types: types,
      );

  /// [typeId]'s [s] set to [value] (a bool for badge and shelf, a
  /// [PushLevel] for push). A field equal to the type's default is not
  /// stored; a type with nothing left is dropped.
  OutsideChoices withType(
    OutsideCatalog c,
    String typeId,
    OutsideSurface s,
    Object value,
  ) {
    final d = c.defaultsOf(typeId);
    final cur = types[typeId] ?? const OutsideTypeChoice();
    bool? flag(bool def) => value is bool && value != def ? value : null;
    final next = switch (s) {
      OutsideSurface.badge => OutsideTypeChoice(
          badge: flag(d.badge), shelf: cur.shelf, push: cur.push),
      OutsideSurface.shelf => OutsideTypeChoice(
          badge: cur.badge, shelf: flag(d.shelf), push: cur.push),
      OutsideSurface.push => OutsideTypeChoice(
          badge: cur.badge,
          shelf: cur.shelf,
          push: value is PushLevel && value != d.push ? value : null),
    };
    final map = Map<String, OutsideTypeChoice>.of(types);
    if (next.isEmpty) {
      map.remove(typeId);
    } else {
      map[typeId] = next;
    }
    return OutsideChoices(surfaces: surfaces, skipWea: skipWea, types: map);
  }

  /// Only what still differs from [c]'s defaults (a catalog edit may have
  /// made a stored choice the default).
  OutsideChoices normalised(OutsideCatalog c) {
    var out = OutsideChoices(
      surfaces: {
        for (final e in surfaces.entries)
          if (e.value != (c.surface(e.key)?.defaultOn ?? true)) e.key: e.value,
      },
      skipWea: skipWea == null || skipWea == c.skipWeaDefault ? null : skipWea,
    );
    for (final e in types.entries) {
      final ch = e.value;
      if (ch.badge != null) {
        out = out.withType(c, e.key, OutsideSurface.badge, ch.badge!);
      }
      if (ch.shelf != null) {
        out = out.withType(c, e.key, OutsideSurface.shelf, ch.shelf!);
      }
      if (ch.push != null) {
        out = out.withType(c, e.key, OutsideSurface.push, ch.push!);
      }
    }
    return out;
  }

  /// The registration's `settings` fields other than `master` (section
  /// 7.4): only the choices made, so the home applies the catalog's
  /// defaults to everything else, as this device does.
  Map<String, Object> toWire() => <String, Object>{
        'surfaces': <String, bool>{
          for (final e in surfaces.entries) e.key.name: e.value,
        },
        'skipWea': ?skipWea,
        'types': <String, Object>{
          for (final e in types.entries)
            if (!e.value.isEmpty) e.key: e.value.toJson(),
        },
      };

  String encode() {
    final w = toWire();
    if ((w['surfaces'] as Map).isEmpty &&
        !w.containsKey('skipWea') &&
        (w['types'] as Map).isEmpty) {
      return '';
    }
    return jsonEncode(<String, Object>{'v': 1, ...w});
  }

  static OutsideChoices decode(String raw) {
    if (raw.trim().isEmpty) return none;
    try {
      final json = jsonDecode(raw);
      if (json is! Map) return none;
      final surfaces = <OutsideSurface, bool>{};
      final s = json['surfaces'];
      if (s is Map) {
        for (final e in s.entries) {
          final k = OutsideSurface.tryParse(e.key);
          if (k != null && e.value is bool) surfaces[k] = e.value as bool;
        }
      }
      final types = <String, OutsideTypeChoice>{};
      final t = json['types'];
      if (t is Map) {
        for (final e in t.entries.take(maxTypes)) {
          final k = e.key;
          if (k is! String || k.isEmpty || k.length > 64) continue;
          final c = OutsideTypeChoice.fromJson(e.value);
          if (!c.isEmpty) types[k] = c;
        }
      }
      return OutsideChoices(
        surfaces: surfaces,
        skipWea: json['skipWea'] is bool ? json['skipWea'] as bool : null,
        types: types,
      );
    } catch (_) {
      return none;
    }
  }
}

/// What this device is, for the rules and the registration.
class OutsideDevice {
  const OutsideDevice({
    required this.platform,
    required this.kind,
    this.weaCapable,
  });

  final OutsidePlatform platform;
  final OutsideDeviceKind kind;

  /// Whether this device gets Wireless Emergency Alerts: true or false when
  /// the phone could tell, null when it could not (iOS,
  /// AlertsOutsideChannel.swift). Always false on Apple TV.
  final bool? weaCapable;

  /// Rule 6: null counts as capable on an iPhone, not on an iPad.
  bool get countsAsWeaCapable =>
      weaCapable ?? (kind == OutsideDeviceKind.iphone);
}

/// Section 7.3, applied on this device. The server applies the same rules
/// to the same registration; the two must agree.
class OutsideRules {
  const OutsideRules({
    required this.catalog,
    required this.outside,
    required this.choices,
    required this.masterOn,
    required this.device,
    required this.hidden,
  });

  final AlertCatalog catalog;
  final OutsideCatalog outside;
  final OutsideChoices choices;
  final bool masterOn;
  final OutsideDevice device;

  /// The memory's `hidden` keys (`id|revision`, or `lineage|revision`).
  final Set<String> hidden;

  /// Rules 1 and 2: the master switch and this device's switch for [s],
  /// and [s] is a place this platform has.
  bool surfaceOn(OutsideSurface s) {
    if (!masterOn) return false;
    final info = outside.surface(s);
    if (info == null || !info.platforms.contains(device.platform)) return false;
    return choices.surfaceOn(info);
  }

  bool isForced(EmergencyAlert a) => catalog.isForced(a);

  /// Rule 5 for [s] (push: any level but off).
  bool typeOn(EmergencyAlert a, OutsideSurface s) {
    if (isForced(a)) return true;
    return choices.typeValues(outside, a.typeId).isOn(s);
  }

  /// The push level for [a] (forced: time sensitive).
  PushLevel pushLevelOf(EmergencyAlert a) => isForced(a)
      ? PushLevel.timeSensitive
      : choices.typeValues(outside, a.typeId).push;

  /// Rule 4.
  bool isHidden(EmergencyAlert a) =>
      hidden.contains(a.memoryKey) || hidden.contains(a.lineageKey);

  /// Rule 6's second half: an alert this device already gets as a WEA.
  bool skippedAsWea(EmergencyAlert a) =>
      a.wea && device.countsAsWeaCapable && choices.skipWeaOn(outside);

  /// All of section 7.3 for [a] on [s] at [now].
  bool isOn(EmergencyAlert a, OutsideSurface s, DateTime now) {
    if (a.sample) return false;
    if (a.source == 'radio') return false; // rule 0: never outside the app

    if (!surfaceOn(s)) return false;
    if (!a.isActiveAt(now)) return false;
    if (isHidden(a)) return false;
    if (!typeOn(a, s)) return false;
    if (s == OutsideSurface.push) {
      if (pushLevelOf(a) == PushLevel.off) return false;
      if (skippedAsWea(a)) return false;
    }
    return true;
  }

  List<EmergencyAlert> on(
    Iterable<EmergencyAlert> alerts,
    OutsideSurface s,
    DateTime now,
  ) {
    final seen = <String>{};
    return [
      for (final a in alerts)
        // One per lineage: an Update replaces, it never adds.
        if (isOn(a, s, now) && seen.add(a.lineageId)) a,
    ]..sort(catalog.compareBySeverity);
  }

  /// The alert part of the icon's number.
  int badgeCount(Iterable<EmergencyAlert> alerts, DateTime now) =>
      on(alerts, OutsideSurface.badge, now).length;

  /// The `hidden` list for the registration: the dismissed alerts still
  /// active, by `lineage|revision` (at most 200).
  List<String> hiddenForServer(Iterable<EmergencyAlert> alerts) {
    final out = <String>{};
    for (final a in alerts) {
      if (isHidden(a)) out.add(a.lineageKey);
      if (out.length >= 200) break;
    }
    return out.toList();
  }
}

/// [degrees] to 0.01 degree (about 1 km): the only precision of the
/// device's own point that leaves the app.
double coarseDegree(double degrees) => (degrees * 100).roundToDouble() / 100;

/// The registration body (section 7.4), at most 16 KB.
Map<String, Object?> outsideRegistrationBody({
  required String installId,
  required OutsideDevice device,
  required String token,
  required String environment,
  required String bundleId,
  required String county,
  required bool masterOn,
  required OutsideChoices choices,
  required List<String> hidden,
  required String appVersion,
  String? notificationsAllowed,
  String place = '',
  double? lat,
  double? lon,
}) {
  return <String, Object?>{
    'v': 1,
    'installId': installId,
    'platform': device.platform.name,
    'deviceKind': device.kind.name,
    'token': token,
    'environment': environment,
    'bundleId': bundleId,
    'weaCapable': device.platform == OutsidePlatform.tvos ? false : device.weaCapable,
    'county': county,
    // One of the home's places (v1.4): the badge and pushes are matched at
    // the same place as the alerts on screen.
    if (place.isNotEmpty) 'place': place,
    // The device's own point (v1.5), rounded to 0.01 degree once more here,
    // at the wire: whatever handed it over, nothing finer than coarse
    // location (Apple: two decimal places) is ever sent (the App Privacy
    // label, the owner 2026-11-30).
    if (lat != null && lon != null) 'lat': coarseDegree(lat),
    if (lat != null && lon != null) 'lon': coarseDegree(lon),
    'settings': <String, Object?>{'master': masterOn, ...choices.toWire()},
    'hidden': hidden.take(200).toList(),
    // No baseBadge: the icon counts alerts only (the owner 2026-11-19).
    'appVersion': appVersion,
    // Not in the contract: the server ignores unknown fields. Whether this
    // device has allowed notifications at all (`authorized`, `denied`,
    // `notDetermined`, `provisional`), so the home can tell a device that
    // will never show its pushes.
    'notificationsAllowed': ?notificationsAllowed,
  };
}
