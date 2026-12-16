/// The kinds of emergency alert, as the home describes them, and what this
/// television does with each (the owner, 2026-11-17: "It should be selectable as to
/// what alerts take over or are displayed, most extreme not selectable"; and
/// "a server side plugin that makes it so major app modifications aren't
/// necessary and don't have to go through the App Store").
///
/// THE CONTRACT. the server scripts docs/EMERGENCY-ALERTS-API.md (schema 1).
/// The list of alert types is DATA the home sends (`GET
/// /UnifiedSearch/Alerts/Catalog`): their ids, names, descriptions, groups,
/// order, icon and colour keys, defaults, sound keys, and which are forced.
/// Nothing here names a type. Renaming a type, adding one, moving one to
/// another group or changing a default is a change to the home's
/// `alerts/catalog.json`, never an app release.
///
/// WHERE THE CATALOG COMES FROM (lib/emergency_alerts/emergency_alert_service.dart):
/// the home's answer, kept on the device as the last good one; with neither,
/// the copy shipped as an asset (`assets/emergency_alerts/catalog.json`,
/// data, not code); with none of those, [AlertCatalog.minimal] (no types,
/// only the fallback).
///
/// UNKNOWN MEANS SAFE. A type, icon, colour, display or sound key this build
/// does not know takes the catalog's `fallback` (a generic warning icon, the
/// warning colour, a banner, no sound). Unknown fields are ignored. Nothing
/// in here ever throws on what the home sends.
///
/// THE MASTER SWITCH TURNS OFF EVERYTHING (the owner, 2026-11-17: "while big
/// alerts should not be able to be disabled, the whole alerting system should
/// be able to be disabled"). A forced type cannot be turned off or changed on
/// its own, but with the switch off no alert at all is shown or sounded,
/// forced types included ([AlertCatalog.behaviourOf]). The catalog's
/// `masterSwitch.offText` is what Settings says then ([AlertCatalog.masterOffText]).
///
/// SOUNDS AS DATA ([AlertSoundAsset]): the catalog's `soundAssets` lists
/// recordings the app fetches from the home, keeps, and plays only when their
/// bytes hash to the catalog's `sha256` (today Canada's official attention
/// signal; emergency_alert_sound_assets.dart).
///
/// THE FIXED BUILDING BLOCKS (the only things that need an app release): the
/// displays ([AlertDisplay]), the colours ([AlertLevel], palette file), the
/// icons (emergency_alert_icons.dart), the sounds ([AlertTone] and the
/// six-rule gate), and the actions ([AlertAction]).
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter/widgets.dart' show IconData;

import 'emergency_alert.dart';
import 'emergency_alert_icons.dart';

/// How an alert is shown. [wire] is the catalog's word for it.
enum AlertDisplay {
  /// Not shown at all.
  off('off'),

  /// The strip at the top: full text once, then a one-line bar until it ends.
  banner('banner'),

  /// Over everything, until the person dismisses it; then the one-line bar.
  fullScreen('fullscreen');

  const AlertDisplay(this.wire);
  final String wire;

  /// Null for a word this build does not know.
  static AlertDisplay? tryParse(Object? raw) {
    final s = raw?.toString().trim().toLowerCase();
    if (s == null || s.isEmpty) return null;
    for (final v in values) {
      if (v.wire == s || v.name.toLowerCase() == s) return v;
    }
    return null;
  }
}

/// What happens to the programme when the alert appears.
enum AlertPlayback {
  keepPlaying,
  pause;

  static AlertPlayback of(bool pause) => pause ? AlertPlayback.pause : keepPlaying;
}

/// The colour an alert is drawn in (extreme red, warning orange, watch
/// yellow, advisory blue). The catalog's `color` and an alert's `level` are
/// keys into this fixed set.
enum AlertLevel {
  extreme,
  warning,
  watch,
  advisory;

  /// Null for a key this build does not know.
  static AlertLevel? tryParse(Object? raw) {
    final s = raw?.toString().trim().toLowerCase();
    for (final v in values) {
      if (v.name == s) return v;
    }
    return null;
  }

  /// Higher is more severe (for "the most severe first").
  int get rank => switch (this) {
        AlertLevel.extreme => 3,
        AlertLevel.warning => 2,
        AlertLevel.watch => 1,
        AlertLevel.advisory => 0,
      };
}

/// The buttons a full-screen alert can offer. The catalog's `actions` says
/// which; an action this build does not know is left out. Dismiss is always
/// offered, whatever the catalog says.
enum AlertAction {
  dismiss('dismiss'),
  watchLocal('watchLocal'),
  moreInfo('moreInfo'),
  snooze('snooze');

  const AlertAction(this.wire);
  final String wire;

  static AlertAction? tryParse(Object? raw) {
    final s = raw?.toString().trim();
    for (final v in values) {
      if (v.wire == s) return v;
    }
    return null;
  }
}

/// A display, a playback and a sound: a type's defaults, or what applies.
@immutable
class AlertChoice {
  const AlertChoice({
    required this.display,
    required this.playback,
    required this.sound,
  });

  final AlertDisplay display;
  final AlertPlayback playback;
  final bool sound;

  bool get pause => playback == AlertPlayback.pause;

  AlertChoice copyWith({
    AlertDisplay? display,
    AlertPlayback? playback,
    bool? sound,
  }) =>
      AlertChoice(
        display: display ?? this.display,
        playback: playback ?? this.playback,
        sound: sound ?? this.sound,
      );

  @override
  bool operator ==(Object other) =>
      other is AlertChoice &&
      other.display == display &&
      other.playback == playback &&
      other.sound == sound;

  @override
  int get hashCode => Object.hash(display, playback, sound);

  @override
  String toString() => 'AlertChoice(${display.name}, ${playback.name}, '
      'sound ${sound ? 'on' : 'off'})';
}

/// The catalog's `fallback`: what an unknown type, icon, colour, display or
/// sound key gets.
@immutable
class AlertFallback {
  const AlertFallback({
    this.iconKey = 'warning',
    this.colorKey = 'warning',
    this.display = AlertDisplay.banner,
    this.pause = false,
    this.sound = false,
  });

  final String iconKey;
  final String colorKey;
  final AlertDisplay display;
  final bool pause;
  final bool sound;

  AlertChoice get choice => AlertChoice(
        display: display,
        playback: AlertPlayback.of(pause),
        sound: sound,
      );

  /// Only its icon and colour keys are read; it is always a silent banner
  /// that keeps the programme playing: the safe answer, never hidden, never a
  /// takeover with sound.
  static AlertFallback fromJson(Object? json) {
    if (json is! Map) return const AlertFallback();
    final icon = _str(json['icon'], 64), color = _str(json['color'], 64);
    return AlertFallback(
      iconKey: icon.isEmpty ? 'warning' : icon,
      colorKey: color.isEmpty ? 'warning' : color,
    );
  }
}

/// One group of types in Settings.
@immutable
class AlertGroup {
  const AlertGroup({required this.id, required this.name, this.order = 0});
  final String id;
  final String name;
  final num order;
}

/// One kind of alert, as the catalog describes it.
@immutable
class AlertType {
  const AlertType({
    required this.id,
    required this.name,
    required this.defaults,
    this.description = '',
    this.groupId = '',
    this.order = 0,
    this.iconKey = '',
    this.colorKey = '',
    this.forced = false,
    this.soundKey = AlertTone.none,
    this.soundSelectable = true,
    this.slideAwayMinutes,
  });

  /// The id every alert of this kind carries in `type`, and the key the
  /// person's choices are stored under.
  final String id;
  final String name;
  final String description;
  final String groupId;
  final num order;
  final String iconKey;
  final String colorKey;

  /// Always shown with its defaults while the master switch is on; the
  /// person cannot turn it off or change it on its own (no controls in
  /// Settings). The master switch off hides it with everything else.
  final bool forced;
  final AlertChoice defaults;

  /// The sound this kind uses (an unknown key is silent).
  final AlertTone soundKey;

  /// False: the person cannot change the sound (the national test).
  final bool soundSelectable;

  /// How long an alert of this kind stays on the strip unacknowledged before
  /// it slides away by itself, in minutes; null is never (the owner, 2026-11-22).
  /// Used only when the alert itself does not say (an older home): the home
  /// sends each alert's own minutes in `presentation.slideAwayMinutes`.
  final int? slideAwayMinutes;

  static AlertType? fromJson(Object? json, AlertFallback fallback) {
    if (json is! Map) return null;
    final id = _str(json['id'], 64);
    if (!_validId(id)) return null;
    final d = json['defaults'];
    final display = d is Map
        ? (AlertDisplay.tryParse(d['display']) ?? fallback.display)
        : fallback.display;
    final pause = d is Map && d['pause'] is bool ? d['pause'] as bool : fallback.pause;
    final sound = d is Map && d['sound'] is bool ? d['sound'] as bool : fallback.sound;
    final name = _str(json['name'], 120);
    final order = json['order'];
    return AlertType(
      id: id,
      name: name.isEmpty ? id : name,
      description: _str(json['description'], 600),
      groupId: _str(json['group'], 64),
      order: order is num ? order : 0,
      iconKey: _str(json['icon'], 64),
      colorKey: _str(json['color'], 64),
      forced: json['forced'] == true,
      defaults: AlertChoice(
        display: display,
        playback: AlertPlayback.of(pause),
        sound: sound,
      ),
      soundKey: AlertTone.tryParse(json['soundKey']) ?? AlertTone.none,
      soundSelectable: json['soundSelectable'] != false,
      slideAwayMinutes: slideAwayMinutesOf(json['slideAwayMinutes']),
    );
  }
}

/// One recording the catalog lists under `soundAssets`
/// (docs/EMERGENCY-ALERTS-API.md section 3): a sound the app fetches from the
/// home as DATA, keeps on the device, and plays only when its bytes hash to
/// [sha256]. An entry without a usable key or a 64-digit hash, or bigger than
/// [maxBytes], is left out.
@immutable
class AlertSoundAsset {
  const AlertSoundAsset({
    required this.key,
    required this.sha256,
    this.contentType = '',
    this.bytes,
  });

  /// The most this build fetches or keeps for one sound (nothing grows
  /// without bound). Canada's signal is 133,791 bytes.
  static const int maxBytes = 1024 * 1024;

  /// The sound key ([AlertTone]'s name), e.g. `caAttention`.
  final String key;

  /// Lower-case hex SHA-256 of the exact bytes.
  final String sha256;
  final String contentType;

  /// The exact size, when the catalog gives it.
  final int? bytes;

  static final RegExp _hex64 = RegExp(r'^[0-9a-f]{64}$');

  static AlertSoundAsset? fromJson(Object? json) {
    if (json is! Map) return null;
    final key = _str(json['key'], 64);
    final hash = _str(json['sha256'], 64).toLowerCase();
    if (!_validId(key) || !_hex64.hasMatch(hash)) return null;
    final size = json['bytes'];
    final bytes = size is num ? size.toInt() : null;
    if (bytes != null && (bytes <= 0 || bytes > maxBytes)) return null;
    return AlertSoundAsset(
      key: key,
      sha256: hash,
      contentType: _str(json['contentType'], 64),
      bytes: bytes,
    );
  }

  /// True only when [data] is exactly this recording: within [maxBytes],
  /// the catalog's size (when given), and the catalog's SHA-256.
  bool matches(Uint8List? data) {
    if (data == null || data.isEmpty || data.length > maxBytes) return false;
    if (bytes != null && data.length != bytes) return false;
    return sha256Hex(data) == sha256;
  }

  static String sha256Hex(List<int> data) =>
      crypto.sha256.convert(data).toString();
}

/// How one alert looks: its icon, its colour and the name of its kind.
@immutable
class AlertLook {
  const AlertLook({required this.icon, required this.level, this.typeName = ''});
  final IconData icon;
  final AlertLevel level;

  /// The catalog's name for the alert's kind, or empty.
  final String typeName;
}

/// What this television does with one alert, after the master switch, the
/// forcing and the person's choice.
@immutable
class AlertBehaviour {
  const AlertBehaviour({
    required this.display,
    required this.playback,
    required this.sound,
    this.forced = false,
  });

  final AlertDisplay display;
  final AlertPlayback playback;

  /// The kind's sound is on (the gate in emergency_alert_sound.dart decides
  /// whether anything actually plays).
  final bool sound;
  final bool forced;

  static const AlertBehaviour hidden = AlertBehaviour(
    display: AlertDisplay.off,
    playback: AlertPlayback.keepPlaying,
    sound: false,
  );
}

/// The whole catalog.
@immutable
class AlertCatalog {
  AlertCatalog._({
    required this.schema,
    required this.version,
    required List<AlertGroup> groups,
    required List<AlertType> types,
    required this.fallback,
    required this.displays,
    required this.actions,
    required this.snoozeMinutes,
    List<AlertSoundAsset> soundAssets = const <AlertSoundAsset>[],
    this.masterOffText = '',
    this.raw = '',
  })  : groups = List.unmodifiable(groups),
        types = List.unmodifiable(types),
        soundAssets = List.unmodifiable(soundAssets),
        _byId = {for (final t in types) t.id: t};

  /// The newest schema this build reads (docs/EMERGENCY-ALERTS-API.md
  /// section 5). A higher one is not used: the home keeps serving schema 1
  /// at the same routes.
  static const int readableSchema = 1;

  /// The longest catalog kept on the device (the owner 11-14: nothing grows
  /// without bound). Today's is about 9 KB.
  static const int maxBytes = 256 * 1024;

  /// The minutes an alert is snoozed for when the catalog does not say.
  static const int defaultSnoozeMinutes = 10;

  final int schema;
  final String version;

  /// In the catalog's order.
  final List<AlertGroup> groups;

  /// In the catalog's order (by `order`, then as listed).
  final List<AlertType> types;
  final AlertFallback fallback;

  /// The displays Settings offers, in the catalog's order (the ones this
  /// build knows).
  final List<AlertDisplay> displays;

  /// The actions a full-screen alert offers (Dismiss always among them).
  final Set<AlertAction> actions;
  final int snoozeMinutes;

  /// The recordings the app fetches and keeps (`soundAssets`), at most
  /// [maxSoundAssets], one per key.
  final List<AlertSoundAsset> soundAssets;

  /// The most `soundAssets` entries read.
  static const int maxSoundAssets = 8;

  /// What Settings says when the master switch is off
  /// (`masterSwitch.offText`); empty when the catalog does not say (an older
  /// home), and Settings then uses its own copy of the same sentence.
  final String masterOffText;

  /// The asset for sound [key], or null when the catalog lists none.
  AlertSoundAsset? soundAsset(String key) {
    for (final a in soundAssets) {
      if (a.key == key) return a;
    }
    return null;
  }

  /// The JSON it was read from, for keeping on the device.
  final String raw;

  final Map<String, AlertType> _byId;

  /// No types, only the fallback: before anything else is loaded.
  static final AlertCatalog minimal = AlertCatalog._(
    schema: readableSchema,
    version: '',
    groups: const <AlertGroup>[],
    types: const <AlertType>[],
    fallback: const AlertFallback(),
    displays: AlertDisplay.values,
    actions: AlertAction.values.toSet(),
    snoozeMinutes: defaultSnoozeMinutes,
  );

  bool get isMinimal => types.isEmpty;

  AlertType? typeOf(String? id) {
    final k = id?.trim();
    if (k == null || k.isEmpty) return null;
    return _byId[k];
  }

  List<AlertType> get forcedTypes => [
        for (final t in types)
          if (t.forced) t,
      ];

  /// Settings' sections: each group in order with its types in order, then
  /// the types whose group the catalog does not list (group null), if any.
  /// Empty groups are left out.
  List<(AlertGroup?, List<AlertType>)> get sections {
    final out = <(AlertGroup?, List<AlertType>)>[];
    final known = {for (final g in groups) g.id};
    for (final g in groups) {
      final ts = [
        for (final t in types)
          if (t.groupId == g.id) t,
      ];
      if (ts.isNotEmpty) out.add((g, ts));
    }
    final orphans = [
      for (final t in types)
        if (!known.contains(t.groupId)) t,
    ];
    if (orphans.isNotEmpty) out.add((null, orphans));
    return out;
  }

  // ---- reading -------------------------------------------------------------

  /// The catalog in [raw], or null when it is not one this build can use
  /// (not JSON, a newer schema, no usable types, or too big to keep).
  static AlertCatalog? decode(String raw) {
    if (raw.trim().isEmpty || raw.length > maxBytes) return null;
    try {
      return fromJson(jsonDecode(raw), raw: raw);
    } catch (_) {
      return null;
    }
  }

  static AlertCatalog? fromJson(Object? json, {String? raw}) {
    try {
      return _fromJson(json, raw);
    } catch (_) {
      return null;
    }
  }

  static AlertCatalog? _fromJson(Object? json, String? raw) {
    if (json is! Map) return null;
    final schemaRaw = json['schema'];
    final schema = schemaRaw is num ? schemaRaw.toInt() : readableSchema;
    if (schema > readableSchema || schema < 1) return null;
    final fallback = AlertFallback.fromJson(json['fallback']);

    final groups = <(int, AlertGroup)>[];
    final rawGroups = json['groups'];
    if (rawGroups is List) {
      final seen = <String>{};
      for (final g in rawGroups.take(100)) {
        if (g is! Map) continue;
        final id = _str(g['id'], 64);
        if (!_validId(id) || !seen.add(id)) continue;
        final name = _str(g['name'], 120);
        final order = g['order'];
        groups.add((
          groups.length,
          AlertGroup(id: id, name: name.isEmpty ? id : name, order: order is num ? order : 0),
        ));
      }
    }
    groups.sort((a, b) {
      final c = a.$2.order.compareTo(b.$2.order);
      return c != 0 ? c : a.$1.compareTo(b.$1);
    });

    final types = <(int, AlertType)>[];
    final rawTypes = json['types'];
    if (rawTypes is List) {
      final seen = <String>{};
      for (final t in rawTypes.take(500)) {
        final parsed = AlertType.fromJson(t, fallback);
        if (parsed == null || !seen.add(parsed.id)) continue;
        types.add((types.length, parsed));
      }
    }
    if (types.isEmpty) return null;
    types.sort((a, b) {
      final c = a.$2.order.compareTo(b.$2.order);
      return c != 0 ? c : a.$1.compareTo(b.$1);
    });

    final displays = <AlertDisplay>[];
    final rawDisplays = json['displays'];
    if (rawDisplays is List) {
      for (final d in rawDisplays) {
        final v = AlertDisplay.tryParse(d);
        if (v != null && !displays.contains(v)) displays.add(v);
      }
    }
    // Off and a banner are always possible; a catalog cannot take away the
    // person's way to quieten or shrink an alert.
    if (!displays.contains(AlertDisplay.off)) displays.insert(0, AlertDisplay.off);
    if (!displays.contains(AlertDisplay.banner)) {
      displays.insert(displays.indexOf(AlertDisplay.off) + 1, AlertDisplay.banner);
    }

    final actions = <AlertAction>{AlertAction.dismiss};
    final rawActions = json['actions'];
    if (rawActions is List) {
      for (final a in rawActions) {
        final v = AlertAction.tryParse(a);
        if (v != null) actions.add(v);
      }
    } else {
      actions.addAll(AlertAction.values);
    }

    final snooze = json['snoozeMinutes'];
    final snoozeMinutes = snooze is num && snooze >= 1 && snooze <= 240
        ? snooze.round()
        : defaultSnoozeMinutes;

    final assets = <AlertSoundAsset>[];
    final rawAssets = json['soundAssets'];
    if (rawAssets is List) {
      final seen = <String>{};
      for (final a in rawAssets) {
        if (assets.length >= maxSoundAssets) break;
        final parsed = AlertSoundAsset.fromJson(a);
        if (parsed != null && seen.add(parsed.key)) assets.add(parsed);
      }
    }
    final master = json['masterSwitch'];
    final offText = master is Map ? _str(master['offText'], 300) : '';

    final version = _str(json['catalogVersion'], 64);
    return AlertCatalog._(
      schema: schema,
      version: version,
      groups: [for (final g in groups) g.$2],
      types: [for (final t in types) t.$2],
      fallback: fallback,
      displays: displays,
      actions: actions,
      snoozeMinutes: snoozeMinutes,
      soundAssets: assets,
      masterOffText: offText,
      raw: raw ?? jsonEncode(json),
    );
  }

  // ---- one alert -----------------------------------------------------------

  /// Its icon (the alert's `kind`, then its type's, then the fallback's),
  /// its colour (the alert's `level`, then its type's, then the fallback's)
  /// and its kind's name.
  AlertLook lookOf(EmergencyAlert a) {
    final type = typeOf(a.typeId);
    final kindType = a.kind.isEmpty || a.kind == a.typeId ? null : typeOf(a.kind);
    final icon = alertIconForKey(kindType?.iconKey) ??
        alertIconForKey(type?.iconKey) ??
        alertIconForKey(fallback.iconKey) ??
        kAlertFallbackIcon;
    final level = AlertLevel.tryParse(a.levelKey) ??
        AlertLevel.tryParse(type?.colorKey) ??
        AlertLevel.tryParse(fallback.colorKey) ??
        AlertLevel.warning;
    return AlertLook(icon: icon, level: level, typeName: type?.name ?? '');
  }

  /// The icon for a type in Settings.
  IconData iconOf(AlertType t) =>
      alertIconForKey(t.iconKey) ??
      alertIconForKey(fallback.iconKey) ??
      kAlertFallbackIcon;

  /// Forced by the catalog or by the alert itself.
  bool isForced(EmergencyAlert a) =>
      (typeOf(a.typeId)?.forced ?? false) || (a.presentation?.forced ?? false);

  /// How long [a] stays on the strip unacknowledged before it slides away by
  /// itself (the owner, 2026-11-22: "non consequential alerts should slide away
  /// over time if not acknowledged"), or null for never. The home's own
  /// minutes for this alert when it sent them (`presentation`, null being
  /// never), else its type's here, else never. Whatever either says, a
  /// forced alert, one at the extreme level and a sample never slide away.
  Duration? slideAwayAfter(EmergencyAlert a) {
    if (a.sample || isForced(a)) return null;
    if (lookOf(a).level == AlertLevel.extreme) return null;
    final p = a.presentation;
    final minutes = p != null && p.slideAwaySent
        ? p.slideAwayMinutes
        : typeOf(a.typeId)?.slideAwayMinutes;
    return minutes == null ? null : Duration(minutes: minutes);
  }

  /// How severe [a] is now, for "shown again when it grows more severe": its
  /// colour, then its CAP severity. Compared with [isMoreSevere].
  String severityMarkOf(EmergencyAlert a) =>
      '${lookOf(a).level.name}|${a.severity}';

  /// True when [a] is more severe now than [mark] ([severityMarkOf]) says it
  /// was: a higher colour, or the same colour and a higher CAP severity.
  bool isMoreSevere(EmergencyAlert a, String mark) {
    final bar = mark.indexOf('|');
    final was = AlertLevel.tryParse(bar < 0 ? mark : mark.substring(0, bar));
    final wasCap = bar < 0 ? '' : mark.substring(bar + 1);
    final now = lookOf(a).level;
    if (was == null) return false;
    if (now.rank != was.rank) return now.rank > was.rank;
    return capSeverityRank(a.severity) > capSeverityRank(wasCap);
  }

  /// CAP `severity`, higher is more severe; anything else is 0.
  static int capSeverityRank(String s) => switch (s.trim().toLowerCase()) {
        'minor' => 1,
        'moderate' => 2,
        'severe' => 3,
        'extreme' => 4,
        _ => 0,
      };

  /// What the home says to do with [a] before the person's choice: its own
  /// `presentation`, field by field, else its type's defaults, else the
  /// fallback. A display word this build does not know is the fallback's.
  AlertChoice baseOf(EmergencyAlert a) {
    final t = typeOf(a.typeId)?.defaults ?? fallback.choice;
    final p = a.presentation;
    if (p == null) return t;
    final display = p.displayKey == null
        ? t.display
        : (AlertDisplay.tryParse(p.displayKey) ?? fallback.display);
    return AlertChoice(
      display: display,
      playback: p.pause == null ? t.playback : AlertPlayback.of(p.pause!),
      sound: p.sound ?? t.sound,
    );
  }

  /// The sound key the gate is asked about: the alert's `tone`, silent when
  /// its own `presentation.soundKey` is unknown or none.
  AlertTone toneOf(EmergencyAlert a) {
    final key = a.presentation?.soundKey;
    if (key != null) {
      final k = AlertTone.tryParse(key);
      if (k == null || k == AlertTone.none) return AlertTone.none;
    }
    return a.tone;
  }

  /// The behaviour for [a]. The master switch off hides EVERY alert, forced
  /// ones included (the owner, 2026-11-17: "the whole alerting system should be
  /// able to be disabled"; `masterSwitch.offHidesEverything` in the catalog
  /// says the same, and this build hides everything whatever it says). With
  /// it on, a forced alert always shows as the home says, whatever is stored
  /// for its type; anything else follows the person's stored choice for its
  /// type, then what the home says.
  AlertBehaviour behaviourOf(
    EmergencyAlert a, {
    required bool masterOn,
    required AlertChoices choices,
  }) {
    if (!masterOn) return AlertBehaviour.hidden;
    final base = baseOf(a);
    if (isForced(a)) {
      // Never hidden: "off" for a forced alert is read as the fallback.
      return AlertBehaviour(
        display: base.display == AlertDisplay.off ? fallback.display : base.display,
        playback: base.playback,
        sound: base.sound,
        forced: true,
      );
    }
    final type = typeOf(a.typeId);
    final c = choices.changeFor(a.typeId).applyTo(
          base,
          soundSelectable: type?.soundSelectable ?? true,
        );
    if (c.display == AlertDisplay.off) return AlertBehaviour.hidden;
    return AlertBehaviour(display: c.display, playback: c.playback, sound: c.sound);
  }

  /// Most severe first: colour, then forced, then the newest.
  int compareBySeverity(EmergencyAlert a, EmergencyAlert b) {
    final byLevel = lookOf(b).level.rank.compareTo(lookOf(a).level.rank);
    if (byLevel != 0) return byLevel;
    final fa = isForced(a) ? 1 : 0, fb = isForced(b) ? 1 : 0;
    if (fa != fb) return fb.compareTo(fa);
    final sa = a.sent, sb = b.sent;
    if (sa != null && sb != null) {
      final c = sb.compareTo(sa);
      if (c != 0) return c;
    }
    return a.id.compareTo(b.id);
  }
}

/// What the person changed for one type: only the fields they changed, so
/// everything else follows the home's current default.
@immutable
class AlertChoiceChange {
  const AlertChoiceChange({this.display, this.pause, this.sound});

  static const AlertChoiceChange none = AlertChoiceChange();

  final AlertDisplay? display;
  final bool? pause;
  final bool? sound;

  bool get isEmpty => display == null && pause == null && sound == null;

  AlertChoice applyTo(AlertChoice base, {bool soundSelectable = true}) =>
      AlertChoice(
        display: display ?? base.display,
        playback: pause == null ? base.playback : AlertPlayback.of(pause!),
        sound: soundSelectable ? (sound ?? base.sound) : base.sound,
      );

  Map<String, Object> toJson() => <String, Object>{
        'display': ?display?.wire,
        'pause': ?pause,
        'sound': ?sound,
      };

  static AlertChoiceChange fromJson(Object? v) {
    if (v is Map) {
      return AlertChoiceChange(
        display: AlertDisplay.tryParse(v['display']),
        pause: v['pause'] is bool ? v['pause'] as bool : null,
        sound: v['sound'] is bool ? v['sound'] as bool : null,
      );
    }
    // The first build's shape: [display, playback, sound].
    if (v is List && v.length >= 3) {
      final p = v[1];
      return AlertChoiceChange(
        display: AlertDisplay.tryParse(v[0]),
        pause: p == 'pause' ? true : (p == 'keepPlaying' ? false : null),
        sound: v[2] is bool ? v[2] as bool : null,
      );
    }
    return none;
  }

  @override
  bool operator ==(Object other) =>
      other is AlertChoiceChange &&
      other.display == display &&
      other.pause == pause &&
      other.sound == sound;

  @override
  int get hashCode => Object.hash(display, pause, sound);
}

/// The person's choices, by type id, as stored (one JSON string:
/// `{"tornado":{"display":"banner","sound":false}}`, only what they
/// changed). Follows the person per device class through Moon TV's own
/// settings sync. Any type id is kept, so a type this device's catalog does
/// not list yet keeps its choice; junk is ignored on the way in.
@immutable
class AlertChoices {
  const AlertChoices([this._changed = const <String, AlertChoiceChange>{}]);

  /// At most this many types are kept (nothing grows without bound).
  static const int maxTypes = 200;

  final Map<String, AlertChoiceChange> _changed;

  static const AlertChoices defaults = AlertChoices();

  AlertChoiceChange changeFor(String? typeId) =>
      _changed[typeId?.trim() ?? ''] ?? AlertChoiceChange.none;

  /// What applies to [type] in Settings: its defaults with the person's
  /// changes (a forced type's own defaults always).
  AlertChoice of(AlertType type) {
    if (type.forced) return type.defaults;
    return changeFor(type.id)
        .applyTo(type.defaults, soundSelectable: type.soundSelectable);
  }

  /// The person chose [choice] for [type]: only the fields that differ from
  /// the type's current defaults are stored.
  AlertChoices withChoice(AlertType type, AlertChoice choice) {
    if (type.forced) return this;
    final d = type.defaults;
    final change = AlertChoiceChange(
      display: choice.display == d.display ? null : choice.display,
      pause: choice.playback == d.playback ? null : choice.pause,
      sound: !type.soundSelectable || choice.sound == d.sound ? null : choice.sound,
    );
    final next = Map<String, AlertChoiceChange>.of(_changed);
    if (change.isEmpty) {
      next.remove(type.id);
    } else {
      next[type.id] = change;
    }
    return AlertChoices(next);
  }

  /// The type ids with a stored change.
  Iterable<String> get changedIds => _changed.keys;

  String encode() {
    if (_changed.isEmpty) return '';
    final keys = _changed.keys.toList()..sort();
    return jsonEncode(<String, Object>{
      for (final k in keys) k: _changed[k]!.toJson(),
    });
  }

  static AlertChoices decode(String raw) {
    if (raw.trim().isEmpty || raw.length > 64 * 1024) return defaults;
    Object? json;
    try {
      json = jsonDecode(raw);
    } catch (_) {
      return defaults;
    }
    if (json is! Map) return defaults;
    final out = <String, AlertChoiceChange>{};
    for (final e in json.entries) {
      if (out.length >= maxTypes) break;
      final id = e.key.toString().trim();
      if (!_validId(id)) continue;
      final change = AlertChoiceChange.fromJson(e.value);
      if (change.isEmpty) continue;
      out[id] = change;
    }
    return AlertChoices(out);
  }

  @override
  bool operator ==(Object other) =>
      other is AlertChoices && other.encode() == encode();

  @override
  int get hashCode => encode().hashCode;
}

final RegExp _idPattern = RegExp(r'^[A-Za-z0-9_.\-]{1,64}$');

bool _validId(String id) => _idPattern.hasMatch(id);

String _str(Object? v, int max) {
  if (v is! String) return '';
  final s = v.trim();
  return s.length > max ? s.substring(0, max) : s;
}
