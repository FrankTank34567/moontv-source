/// The weather where the home is: the answer's `conditions` block
/// (server-alerts-api v1.8, 2026-11-28; the server scripts
/// the design notes). the owner: the weather radio "should
/// display and update conditions as it hears them, and warnings/watches if
/// it hears them too", "and forecasts".
///
/// Two sources, in the home's own order: the National Weather Service online
/// first, and what the home's NOAA Weather Radio receiver heard when that is
/// old or gone (`source` "nws" or "radio"), the same order as alerts.
///
/// NO DATA IS BETTER THAN BAD DATA. Every value is checked here again, and
/// every item is asked for at a moment ([currentAt], [forecastAt],
/// [saidAt]): a kept answer goes stale on this device's own clock, so
/// conditions over 90 minutes old, a forecast period that has ended and a
/// statement past its end are not shown, whatever the home last said. With
/// nothing fresh, every surface draws nothing.
///
/// WHAT THE RADIO'S VOICE SAID about watches and warnings ([AlertHeardStatement])
/// is words for the weather surfaces only. It is not an [EmergencyAlert]: it
/// has no type, no presentation and no sound, and nothing in the alert
/// engine, the badge, the Top Shelf or a notification ever reads it. Alerts
/// from the radio come only from its SAME header, through the home's gates.
library;

/// Conditions at one place.
class AlertWeatherNow {
  const AlertWeatherNow({
    required this.place,
    required this.tempF,
    required this.source,
    required this.at,
    this.sky = '',
    this.windDir = '',
    this.windMph,
    this.windCalm = false,
    this.gustMph,
    this.humidity,
  });

  final String place;
  final int tempF;

  /// "nws" or "radio".
  final String source;

  /// When NWS observed it, or when the radio was heard saying it.
  final DateTime at;
  final String sky;
  final String windDir;
  final int? windMph;
  final bool windCalm;
  final int? gustMph;
  final int? humidity;

  static final RegExp _sky = RegExp(r'^[A-Za-z][A-Za-z ,/-]{1,39}$');
  static final RegExp _dir = RegExp(r'^[NESW]{1,3}$');

  static AlertWeatherNow? fromJson(Object? json) {
    if (json is! Map) return null;
    final temp = _int(json['tempF'], -70, 135);
    final source = json['source'];
    if (temp == null || (source != 'nws' && source != 'radio')) return null;
    final at = _time(source == 'radio' ? json['heard'] : json['observed']);
    final place = _text(json['place'], 60);
    if (at == null || place.isEmpty) return null;
    final sky = _text(json['sky'], 40);
    final wind = json['wind'];
    int? mph;
    int? gust;
    var dir = '';
    var calm = false;
    if (wind is Map) {
      if (wind['calm'] == true) {
        calm = true;
      } else {
        mph = _int(wind['mph'], 1, 200);
        if (mph != null) {
          final d = wind['dir'];
          if (d is String && _dir.hasMatch(d)) dir = d;
          gust = _int(wind['gustMph'], mph + 1, 250);
        }
      }
    }
    return AlertWeatherNow(
      place: place,
      tempF: temp,
      source: source as String,
      at: at,
      sky: _sky.hasMatch(sky) ? sky : '',
      windDir: dir,
      windMph: mph,
      windCalm: calm,
      gustMph: gust,
      humidity: _int(json['humidity'], 1, 100),
    );
  }
}

/// One period of the forecast ("Tonight").
class AlertForecastPeriod {
  const AlertForecastPeriod({
    required this.name,
    required this.text,
    required this.ends,
  });

  final String name;
  final String text;
  final DateTime ends;

  static AlertForecastPeriod? fromJson(Object? json) {
    if (json is! Map) return null;
    final name = _text(json['name'], 24);
    final text = _text(json['text'], 260);
    final ends = _time(json['ends']);
    if (name.isEmpty || text.length < 4 || ends == null) return null;
    return AlertForecastPeriod(name: name, text: text, ends: ends);
  }
}

/// Something the weather radio's voice said: a product by name, when it was
/// heard, and its stated end. Words only: never an alert.
class AlertHeardStatement {
  const AlertHeardStatement({
    required this.product,
    required this.heard,
    this.until,
    this.text = '',
  });

  final String product;
  final DateTime heard;
  final DateTime? until;
  final String text;

  static final RegExp _product = RegExp(r'^[A-Za-z][A-Za-z ]{2,47}$');

  static AlertHeardStatement? fromJson(Object? json) {
    if (json is! Map) return null;
    final product = _text(json['product'], 48);
    final heard = _time(json['heard']);
    if (!_product.hasMatch(product) || heard == null) return null;
    return AlertHeardStatement(
      product: product,
      heard: heard,
      until: _time(json['until']),
      text: _text(json['text'], 260),
    );
  }
}

/// The whole block.
class AlertConditions {
  const AlertConditions({
    this.current,
    this.periods = const <AlertForecastPeriod>[],
    this.forecastSource = '',
    this.forecastAtTime,
    this.said = const <AlertHeardStatement>[],
  });

  /// Nothing known (an older home, or nothing fresh).
  static const AlertConditions none = AlertConditions();

  /// Conditions are shown this long after their own time.
  static const Duration currentFor = Duration(minutes: 90);

  /// A forecast this long after it was fetched or heard, each period until
  /// it ends.
  static const Duration forecastFor = Duration(hours: 6);

  /// A spoken statement this long after it was heard, and never past its end.
  static const Duration saidFor = Duration(hours: 6);

  /// A time this far ahead of this device's clock is still "now" (two clocks
  /// are never the same); further ahead is not believed.
  static const Duration _ahead = Duration(minutes: 10);

  final AlertWeatherNow? current;
  final List<AlertForecastPeriod> periods;
  final String forecastSource;
  final DateTime? forecastAtTime;
  final List<AlertHeardStatement> said;

  /// The conditions to show at [now], or null.
  AlertWeatherNow? currentAt(DateTime now) {
    final c = current;
    if (c == null) return null;
    final age = now.toUtc().difference(c.at);
    if (age > currentFor || age < -_ahead) return null;
    return c;
  }

  /// The forecast periods that have not ended at [now] (none when the
  /// forecast itself is old).
  List<AlertForecastPeriod> forecastAt(DateTime now) {
    final at = forecastAtTime;
    if (at == null) return const <AlertForecastPeriod>[];
    final n = now.toUtc();
    final age = n.difference(at);
    if (age > forecastFor || age < -_ahead) {
      return const <AlertForecastPeriod>[];
    }
    return <AlertForecastPeriod>[
      for (final p in periods)
        if (p.ends.isAfter(n)) p,
    ];
  }

  /// What the radio said that still stands at [now]. Words only.
  List<AlertHeardStatement> saidAt(DateTime now) {
    final n = now.toUtc();
    return <AlertHeardStatement>[
      for (final s in said)
        if (n.difference(s.heard) <= saidFor &&
            n.difference(s.heard) >= -_ahead &&
            (s.until == null || s.until!.isAfter(n)))
          s,
    ];
  }

  /// Null-safe parse: anything that is not the block is [none].
  static AlertConditions fromJson(Object? json) {
    if (json is! Map) return none;
    final fc = json['forecast'];
    final periods = <AlertForecastPeriod>[];
    var fcSource = '';
    DateTime? fcAt;
    if (fc is Map && fc['periods'] is List) {
      final src = fc['source'];
      if (src == 'nws' || src == 'radio') {
        fcSource = src as String;
        fcAt = _time(src == 'radio' ? fc['heard'] : fc['fetched']);
        for (final p in (fc['periods'] as List).take(8)) {
          final period = AlertForecastPeriod.fromJson(p);
          if (period != null) periods.add(period);
        }
      }
    }
    final said = <AlertHeardStatement>[];
    final heard = json['heard'];
    if (heard is Map && heard['statements'] is List) {
      for (final s in (heard['statements'] as List).take(8)) {
        final st = AlertHeardStatement.fromJson(s);
        if (st != null) said.add(st);
      }
    }
    final current = AlertWeatherNow.fromJson(json['current']);
    if (current == null && periods.isEmpty && said.isEmpty) return none;
    return AlertConditions(
      current: current,
      periods: periods,
      forecastSource: fcSource,
      forecastAtTime: fcAt,
      said: said,
    );
  }
}

/// The words every weather surface uses, so the chip, the card and the
/// screensaver say the same thing.
abstract final class AlertConditionsWords {
  /// "34° Partly cloudy": the chip.
  static String chip(AlertWeatherNow c) =>
      c.sky.isEmpty ? '${c.tempF}°' : '${c.tempF}° ${c.sky}';

  /// "Wind SW 12 mph, gusts 25" / "Wind calm" / "".
  static String wind(AlertWeatherNow c) {
    if (c.windCalm) return 'Wind calm';
    final mph = c.windMph;
    if (mph == null) return '';
    final dir = c.windDir.isEmpty ? '' : '${c.windDir} ';
    final gust = c.gustMph == null ? '' : ', gusts ${c.gustMph}';
    return 'Wind $dir$mph mph$gust';
  }

  /// Whose word it is and when: "National Weather Service, 11:53 AM" or
  /// "Heard on the weather radio, 11:30 AM" ([clock] is the time as this
  /// device writes it).
  static String sourceLine(AlertWeatherNow c, String clock) => c.source == 'nws'
      ? 'National Weather Service, $clock'
      : 'Heard on the weather radio, $clock';

  /// For VoiceOver: "Weather in the town: 34 degrees, Partly cloudy.
  /// Heard on the weather radio, 11:30 AM."
  static String spoken(AlertWeatherNow c, String clock) {
    final sky = c.sky.isEmpty ? '' : ', ${c.sky}';
    return 'Weather in ${c.place}: ${c.tempF} degrees$sky. '
        '${sourceLine(c, clock)}.';
  }

  /// "Winter Weather Advisory until 5:00 AM" with [untilClock] when its end
  /// is known. A statement's words: the radio said it, the app does not
  /// call it an alert.
  static String said(AlertHeardStatement s, String? untilClock) =>
      untilClock == null ? s.product : '${s.product} until $untilClock';

  /// "Said on the weather radio at 11:32 AM".
  static String saidWhen(String clock) => 'Said on the weather radio at $clock';

  /// "the town 34° Partly cloudy": the card, which has room for where.
  static String now(AlertWeatherNow c) => '${c.place} ${chip(c)}';

  /// "Tonight: Mostly cloudy, with a low around 20."
  static String forecast(AlertForecastPeriod p) => '${p.name}: ${p.text}';

  /// Whose forecast it is and when: "Forecast from the National Weather
  /// Service, 11:30 AM" or "Forecast heard on the weather radio, 11:33 AM".
  /// A clock time, never "12 min ago".
  static String forecastWhen(String source, String clock) => source == 'nws'
      ? 'Forecast from the National Weather Service, $clock'
      : 'Forecast heard on the weather radio, $clock';
}

int? _int(Object? v, int lo, int hi) {
  if (v is! num || v.isNaN || v.isInfinite) return null;
  final i = v.round();
  return i >= lo && i <= hi ? i : null;
}

final RegExp _hidden = RegExp(
  '[\\u0000-\\u001f\\u007f-\\u009f\\u2028\\u2029\\u200b-\\u200f\\u202a-\\u202e\\u2066-\\u2069]',
);

String _text(Object? v, int limit) {
  if (v is! String) return '';
  final s = v.replaceAll(_hidden, ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  return s.length > limit ? s.substring(0, limit) : s;
}

DateTime? _time(Object? v) {
  if (v is! String || v.isEmpty) return null;
  return DateTime.tryParse(v.trim())?.toUtc();
}
