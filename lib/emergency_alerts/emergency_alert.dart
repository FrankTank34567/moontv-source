/// One emergency alert as the home answers it (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 4, schema 1), and the answer around
/// it. An alert is data: what kind it is (`type`, a catalog id), its colour
/// key (`level`), the issuer's own words, who issued it and through which
/// system, when, where, and what the home suggests doing with it
/// (`presentation`). How it looks and behaves is decided against the catalog
/// (emergency_alert_catalog.dart). Fields this build does not know are
/// ignored; the first build's field names (`category`, `sender`,
/// `areaDesc`, `effective`) are still read when the new ones are missing.
library;

import 'alert_conditions.dart';

/// Which sound the server chose for an alert (spec section 3). The app plays
/// it only when every rule in `emergency_alert_sound.dart` also holds.
enum AlertTone {
  /// The US EAS attention signal (853 + 960 Hz).
  usEas,

  /// Canada's official attention signal (the recording the home sends as
  /// data; the chime when it is missing or does not match).
  caAttention,

  /// The app's own two-note alert chime.
  chime,

  /// Silent.
  none;

  /// A tone this build does not know is silent: never a guess at a signal.
  static AlertTone parse(Object? raw) => tryParse(raw) ?? AlertTone.none;

  /// Null for a key this build does not know.
  static AlertTone? tryParse(Object? raw) {
    final s = raw?.toString().trim();
    for (final v in values) {
      if (v.name == s) return v;
    }
    return null;
  }
}

/// What the home suggests for one alert (`presentation`: the catalog's
/// defaults for its type, and the alert's own sound key). Each field is null
/// when the home did not send it; the display word is kept as sent, so an
/// unknown one can fall back (AlertCatalog.baseOf).
class AlertPresentationHint {
  const AlertPresentationHint({
    this.displayKey,
    this.pause,
    this.sound,
    this.soundKey,
    this.forced = false,
    this.slideAwaySent = false,
    this.slideAwayMinutes,
  });

  final String? displayKey;
  final bool? pause;
  final bool? sound;
  final String? soundKey;
  final bool forced;

  /// True when the home said how long this alert stays on the strip
  /// unacknowledged (`slideAwayMinutes`, server-alerts-api v1.3; the owner
  /// 2026-11-22), even to say never (null). False from an older home: the
  /// catalog type's own `slideAwayMinutes` is used then.
  final bool slideAwaySent;

  /// The minutes after which the strip slides this alert away by itself
  /// when nobody acknowledged it; null is never (and so is anything that is
  /// not a whole number from 1 to 240).
  final int? slideAwayMinutes;

  static AlertPresentationHint? fromJson(Object? json) {
    if (json is! Map) return null;
    String? word(Object? v) {
      if (v is! String) return null;
      final t = v.trim();
      return t.isEmpty ? null : (t.length > 64 ? t.substring(0, 64) : t);
    }

    return AlertPresentationHint(
      displayKey: word(json['display']),
      pause: json['pause'] is bool ? json['pause'] as bool : null,
      sound: json['sound'] is bool ? json['sound'] as bool : null,
      soundKey: word(json['soundKey']),
      forced: json['forced'] == true,
      slideAwaySent: json.containsKey('slideAwayMinutes'),
      slideAwayMinutes: slideAwayMinutesOf(json['slideAwayMinutes']),
    );
  }
}

/// A slide-away time as the home or the catalog sends it: a whole number of
/// minutes from 1 to 240, else null (never). A bad value only ever keeps an
/// alert on the strip; it never makes one slide away.
int? slideAwayMinutesOf(Object? raw) {
  if (raw is! num || raw is double && raw != raw.roundToDouble()) return null;
  final m = raw.toInt();
  return m >= 1 && m <= 240 ? m : null;
}

/// The text of an alert in one language.
class AlertText {
  const AlertText({
    required this.language,
    required this.event,
    required this.headline,
    required this.description,
    required this.instruction,
    required this.areaDesc,
  });

  final String language;
  final String event;
  final String headline;
  final String description;
  final String instruction;
  final String areaDesc;

  bool get isFrench => language.toLowerCase().startsWith('fr');

  static AlertText? fromJson(Object? json) {
    if (json is! Map) return null;
    final t = AlertText(
      language: _s(json['language']),
      event: _s(json['event']),
      headline: _s(json['headline']),
      description: _s(json['description']),
      instruction: _s(json['instruction']),
      areaDesc: _s(json['areaDesc']).isNotEmpty
          ? _s(json['areaDesc'])
          : _s(json['area']),
    );
    if (t.event.isEmpty && t.headline.isEmpty && t.description.isEmpty) {
      return null;
    }
    return t;
  }
}

/// An earthquake's facts, present only for earthquakes.
class AlertQuake {
  const AlertQuake({
    this.magnitude,
    this.depthKm,
    this.place = '',
    this.felt,
    this.distanceKm,
  });

  final double? magnitude;
  final double? depthKm;
  final String place;
  final int? felt;
  final double? distanceKm;

  static AlertQuake? fromJson(Object? json) {
    if (json is! Map) return null;
    return AlertQuake(
      magnitude: _d(json['magnitude']),
      depthKm: _d(json['depthKm']),
      place: _s(json['place']),
      felt: _d(json['felt'])?.round(),
      distanceKm: _d(json['distanceKm']),
    );
  }
}

class EmergencyAlert {
  const EmergencyAlert({
    required this.id,
    required this.revision,
    required this.source,
    required this.verified,
    required this.easCoded,
    required this.test,
    required this.exercise,
    required this.eventCode,
    required this.typeId,
    required this.levelKey,
    required this.issuer,
    required this.text,
    required this.expires,
    this.sourceLabel = '',
    this.sent,
    this.onset,
    this.ends,
    this.severity = '',
    this.country = 'US',
    this.kind = '',
    this.tone = AlertTone.none,
    this.presentation,
    this.localChannelId,
    this.translations = const <AlertText>[],
    this.quake,
    this.sample = false,
    String? lineage,
    this.wea = false,
  }) : lineage = lineage ?? '';

  final String id;
  final String revision;

  /// `fema`, `nws`, `radio`, `test`, ... (the gate silences `radio` and
  /// `test`).
  final String source;
  final bool verified;
  final bool easCoded;
  final bool test;
  final bool exercise;
  final String eventCode;

  /// The catalog type id (`type`, or the first build's `category`).
  final String typeId;

  /// The colour key as sent (`level`); an unknown one takes the fallback.
  final String levelKey;

  /// Who issued it ("NWS the town").
  final String issuer;

  /// The system it came through ("National Weather Service", "Alert
  /// Ready"), shown quietly under the issuer; may be empty.
  final String sourceLabel;

  /// The text shown first (English).
  final AlertText text;
  final DateTime expires;
  final DateTime? sent;
  final DateTime? onset;
  final DateTime? ends;
  final String severity;

  /// `US` or `CA`.
  final String country;

  /// A type id that picks the icon (for a Canadian alert the nearest US
  /// type), or empty.
  final String kind;

  /// The sound key the home allows for this alert (spec section 3).
  final AlertTone tone;

  /// What the home suggests doing with it, or null (an older home).
  final AlertPresentationHint? presentation;

  /// The channel "Watch local station" opens, when the home names one;
  /// otherwise the app picks its own antenna channel.
  final String? localChannelId;
  final List<AlertText> translations;
  final AlertQuake? quake;

  /// Made up by Settings to show what an alert looks like. Never sounds,
  /// never pauses anything, and says SAMPLE on it.
  final bool sample;

  /// The alert's stable id across Updates (docs/EMERGENCY-ALERTS-API.md
  /// section 7.1): what the home's pushes, the Top Shelf and the
  /// `moonfin://alert?id=` link name it by. Always the link-id shape
  /// (letters, digits and dashes, 1 to 64): the home's `lineage` when it
  /// sends one, else this alert's [id] in that shape (an older home), see
  /// [linkIdOf]. Read it through [lineageId], which is never empty.
  final String lineage;

  /// Never empty: [lineage], else [id] in the link-id shape.
  String get lineageId => lineage.isNotEmpty ? lineage : linkIdOf(id);

  /// True when this alert also went out to phones as a Wireless Emergency
  /// Alert (section 7.1). An iPhone that gets those may skip it
  /// (emergency_alert_outside.dart, rule 6). False when the home does not
  /// say (an older home).
  final bool wea;

  /// [raw] in the `moonfin://` link-id shape `[A-Za-z0-9-]{1,64}`
  /// (deep_link_service.dart): every other character becomes a dash, and it
  /// is cut at 64. Empty when nothing is left.
  static String linkIdOf(String raw) {
    final s = raw.trim().replaceAll(RegExp(r'[^A-Za-z0-9-]'), '-');
    return s.length > 64 ? s.substring(0, 64) : s;
  }

  /// What the remembered dismissals and sounds are keyed by.
  String get memoryKey => '$id|$revision';

  /// What the home's `hidden` list names a dismissed alert by (section 7.4).
  String get lineageKey => '$lineageId|$revision';

  bool get isCanadian => country.toUpperCase() == 'CA';

  /// TEST in big letters on it.
  bool get isTest => test || exercise;

  bool isActiveAt(DateTime now) => now.isBefore(expires);

  /// The French text, when the alert carries one.
  AlertText? get french {
    for (final t in translations) {
      if (t.isFrench) return t;
    }
    return null;
  }

  /// Null when the answer has no usable id or expiry (such an alert could
  /// never be dismissed or end, so it is not shown).
  static EmergencyAlert? fromJson(Object? json) {
    if (json is! Map) return null;
    String either(String a, String b) =>
        _s(json[a]).isNotEmpty ? _s(json[a]) : _s(json[b]);
    final id = _s(json['id']);
    final expires = _t(json['expires']);
    if (id.isEmpty || expires == null) return null;
    final text = AlertText(
      language: _s(json['language']).isEmpty ? 'en-US' : _s(json['language']),
      event: _s(json['event']),
      headline: _s(json['headline']),
      description: _s(json['description']),
      instruction: _s(json['instruction']),
      areaDesc: either('area', 'areaDesc'),
    );
    final translations = <AlertText>[];
    final raw = json['translations'];
    if (raw is List) {
      for (final t in raw.take(8)) {
        final parsed = AlertText.fromJson(t);
        if (parsed != null) translations.add(parsed);
      }
    }
    final channel = _s(json['localChannelId']);
    return EmergencyAlert(
      id: id,
      revision: _s(json['revision']),
      source: _s(json['source']).toLowerCase(),
      verified: json['verified'] == true,
      easCoded: json['easCoded'] == true,
      test: json['test'] == true,
      exercise: json['exercise'] == true,
      eventCode: _s(json['eventCode']).toUpperCase(),
      typeId: either('type', 'category'),
      levelKey: _s(json['level']).toLowerCase(),
      issuer: either('issuer', 'sender'),
      sourceLabel: _s(json['sourceLabel']),
      text: text,
      expires: expires,
      sent: _t(json['sent']),
      onset: _t(json['onset']) ?? _t(json['effective']),
      ends: _t(json['ends']),
      severity: _s(json['severity']),
      country: _s(json['country']).isEmpty ? 'US' : _s(json['country']).toUpperCase(),
      kind: _s(json['kind']),
      tone: AlertTone.parse(json['tone']),
      presentation: AlertPresentationHint.fromJson(json['presentation']),
      localChannelId: channel.isEmpty ? null : channel,
      translations: translations,
      quake: AlertQuake.fromJson(json['quake']),
      lineage: linkIdOf(_s(json['lineage'])).isNotEmpty
          ? linkIdOf(_s(json['lineage']))
          : linkIdOf(id),
      wea: json['wea'] == true,
    );
  }
}

/// One of the home's named places (alerts API v1.4, the server scripts
/// docs/EMERGENCY-ALERTS-SPEC.md section 4): a point the home matches alerts
/// at, with the county it is in. the owner, 2026-11-22: "Weather alerting should
/// only apply to the location of the viewer."
class AlertHomePlace {
  const AlertHomePlace({
    required this.id,
    required this.name,
    required this.county,
  });

  /// Lowercase letters, digits and dashes, at most 32.
  final String id;
  final String name;

  /// The 6-digit SAME county code (`0SSCCC`).
  final String county;

  static final RegExp _id = RegExp(r'^[a-z0-9][a-z0-9-]{0,31}$');

  static bool validId(String id) => _id.hasMatch(id);

  static AlertHomePlace? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = _s(json['id']);
    var county = _s(json['county']);
    if (RegExp(r'^\d{5}$').hasMatch(county)) county = '0$county';
    if (!validId(id) || !RegExp(r'^\d{6}$').hasMatch(county)) return null;
    final name = _s(json['name']);
    return AlertHomePlace(id: id, name: name.isEmpty ? county : name, county: county);
  }

  @override
  bool operator ==(Object other) =>
      other is AlertHomePlace &&
      other.id == id &&
      other.name == name &&
      other.county == county;

  @override
  int get hashCode => Object.hash(id, name, county);
}

/// NOAA Weather Radio to listen to (server-alerts-api v1.7, 2026-11-28; the owner:
/// "is there a button somewhere to listen in to the radio normally?"): the
/// home's own receiver as a Live TV channel (1.2, "NOAA Weather Radio"),
/// offered by the home only where its receiver is listening. The app shows
/// "Listen to weather radio" on an alert when [available], and finds the
/// channel in the guide by [channelNumber] and [channelName] (both must
/// match: the home names it, the app never guesses one).
class AlertRadioListen {
  const AlertRadioListen({
    required this.available,
    required this.listening,
    required this.channelNumber,
    required this.channelName,
    this.station = '',
  });

  /// The home offers the channel now (its receiver is listening, or was a
  /// moment ago).
  final bool available;

  /// The receiver is hearing the station right now.
  final bool listening;

  /// "1.2".
  final String channelNumber;

  /// "NOAA Weather Radio".
  final String channelName;

  /// "WXX00 the town", for VoiceOver's hint; may be empty.
  final String station;

  static final RegExp _number = RegExp(r'^\d{1,4}(\.\d{1,3})?$');

  /// Null when the home did not say (an older home), or said something that
  /// could not name a channel.
  static AlertRadioListen? fromJson(Object? json) {
    if (json is! Map) return null;
    final number = _s(json['channelNumber']);
    var name = _s(json['channelName']);
    if (name.length > 40) name = name.substring(0, 40);
    if (!_number.hasMatch(number) || name.isEmpty) return null;
    var station = _s(json['station']);
    if (station.length > 40) station = station.substring(0, 40);
    return AlertRadioListen(
      available: json['available'] == true,
      listening: json['listening'] == true,
      channelNumber: number,
      channelName: name,
      station: station,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AlertRadioListen &&
      other.available == available &&
      other.listening == listening &&
      other.channelNumber == channelNumber &&
      other.channelName == channelName &&
      other.station == station;

  @override
  int get hashCode =>
      Object.hash(available, listening, channelNumber, channelName, station);
}

/// The route's whole answer.
class EmergencyAlertsAnswer {
  const EmergencyAlertsAnswer({
    required this.alerts,
    this.county = '',
    this.countyName = '',
    this.siteCounty = '',
    this.siteCountyName = '',
    this.fresh = true,
    this.catalogVersion = '',
    this.sitePlace,
    this.homePlaces = const <AlertHomePlace>[],
    this.placeName = '',
    this.placeKind = '',
    this.alsoPlaceName = '',
    this.radioListen,
    this.conditions = AlertConditions.none,
  });

  static const EmergencyAlertsAnswer none =
      EmergencyAlertsAnswer(alerts: <EmergencyAlert>[]);

  final List<EmergencyAlert> alerts;
  final String county;
  final String countyName;
  final String siteCounty;
  final String siteCountyName;
  final bool fresh;

  /// The version of the catalog the home serves now; when it differs from
  /// the one this device holds, the catalog is asked for again.
  final String catalogVersion;

  /// The home's own place (v1.4; null from an older home). A television on
  /// "this home's area" adopts it and keeps it, so the server moving never
  /// moves the television.
  final AlertHomePlace? sitePlace;

  /// Every place the home names, its own first (at most 16).
  final List<AlertHomePlace> homePlaces;

  /// Where the home matched these alerts (v1.4: `place.name`, `place.kind`
  /// site, named, point or county), for Settings' "Alerts for:" row.
  final String placeName;
  final String placeKind;

  /// While the home's own box may have been moved (v1.5), the second place
  /// it also alerts for until a person confirms where it is.
  final String alsoPlaceName;

  /// NOAA Weather Radio to listen to (v1.7), or null from an older home.
  final AlertRadioListen? radioListen;

  /// The weather where the home is (v1.8): NWS online first, what the home's
  /// weather radio heard when that is old. [AlertConditions.none] from an
  /// older home. Never an alert, whatever it says.
  final AlertConditions conditions;

  static EmergencyAlertsAnswer fromJson(Object? json) {
    if (json is! Map) return none;
    final alerts = <EmergencyAlert>[];
    final raw = json['alerts'];
    if (raw is List) {
      // At most 100: nothing grows without bound, and no home has had more
      // than a handful at once.
      for (final a in raw.take(100)) {
        final parsed = EmergencyAlert.fromJson(a);
        if (parsed != null) alerts.add(parsed);
      }
    }
    return EmergencyAlertsAnswer(
      alerts: alerts,
      county: _s(json['county']),
      countyName: _s(json['countyName']),
      siteCounty: _s(json['siteCounty']),
      siteCountyName: _s(json['siteCountyName']),
      fresh: json['fresh'] != false,
      catalogVersion: _s(json['catalogVersion']),
      sitePlace: AlertHomePlace.fromJson(json['sitePlace']),
      placeName: json['place'] is Map ? _s((json['place'] as Map)['name']) : '',
      placeKind: json['place'] is Map ? _s((json['place'] as Map)['kind']) : '',
      alsoPlaceName: json['alsoPlace'] is Map ? _s((json['alsoPlace'] as Map)['name']) : '',
      radioListen: AlertRadioListen.fromJson(json['radioListen']),
      conditions: AlertConditions.fromJson(json['conditions']),
      homePlaces: <AlertHomePlace>[
        if (json['homePlaces'] is List)
          for (final p in (json['homePlaces'] as List).take(16))
            ?AlertHomePlace.fromJson(p),
      ],
    );
  }
}

String _s(Object? v) => v?.toString().trim() ?? '';

double? _d(Object? v) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v.trim());
  return null;
}

DateTime? _t(Object? v) {
  if (v is! String || v.trim().isEmpty) return null;
  return DateTime.tryParse(v.trim())?.toUtc();
}
