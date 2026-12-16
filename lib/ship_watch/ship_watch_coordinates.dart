/// Reading a place typed or pasted into Settings > Live TV > Ship Watch (the owner,
/// 2026-11-27: "a configuration page in settings that lets the user input lat
/// long (and walks them through the correct format)").
///
/// Accepted, so people can paste what their maps app gives them:
///  * decimal degrees, latitude first: `40.6892, -74.0445` (a comma or a space
///    between);
///  * with hemispheres: `40.6892° N, 74.0445° W` (in either order; the letter
///    before or after the number);
///  * degrees, minutes and seconds: `40°41'21.1"N 74°2'40.2"W`, or degrees and
///    decimal minutes `40°41.352'N 74°2.670'W` (typographic quotes too);
///  * a Google Maps or Apple Maps link that carries the point (`@lat,lon`,
///    `!3dlat!4dlon`, `?q=`, `?ll=`, `?coordinate=` and the like). A short link
///    (`maps.app.goo.gl/...`, `maps.apple/p/...`) has no point in it; it is
///    named as such rather than guessed, and nothing is fetched to open it.
///
/// Then [adviseCoordinates] catches the usual slips against the map's area: a
/// west longitude without its minus ("Did you mean -74.04?"), latitude and
/// longitude the wrong way round, and a place off the map.
///
/// Pure Dart, no Flutter: tested in test/ship_watch/.
library;

import 'dart:math' as math;

import 'package:server_core/server_core.dart' show ShipWatchArea;

/// How a reading was written (the walk-through names it back).
enum CoordinateFormat { decimal, hemisphere, degreesMinutesSeconds, mapLink }

/// Why a text could not be read.
enum CoordinateProblem {
  /// Nothing typed.
  empty,

  /// Only one number (or more than two places' worth).
  needTwo,

  /// A short share link: it has no numbers in it.
  shortLink,

  /// Words or symbols that are not a place.
  notUnderstood,

  /// Minutes or seconds of 60 or more.
  badMinutes,

  /// Latitude past 90 or longitude past 180 (and swapping does not help).
  outOfRange,
}

/// What was read: [lat] and [lon] when it is a place, otherwise [problem].
/// [first] and [second] are the two numbers as written (signed), kept so the
/// advice can offer a swap when the latitude came out past 90.
class CoordinateReading {
  const CoordinateReading._({
    this.lat,
    this.lon,
    this.format,
    this.problem,
    this.first,
    this.second,
  });

  const CoordinateReading.problem(CoordinateProblem p)
    : this._(problem: p);

  final double? lat;
  final double? lon;
  final CoordinateFormat? format;
  final CoordinateProblem? problem;
  final double? first;
  final double? second;

  bool get ok => lat != null && lon != null;
}

/// What to tell the person about a place that was read.
enum CoordinateAdviceKind {
  /// On the map.
  ok,

  /// The longitude is missing its minus (west).
  missingMinus,

  /// The latitude is missing its minus (south).
  missingMinusLatitude,

  /// Latitude and longitude the wrong way round.
  swapped,

  /// The wrong way round AND a minus missing.
  swappedAndMinus,

  /// Not on the map, and no simple slip puts it there.
  outside,
}

class CoordinateAdvice {
  const CoordinateAdvice(this.kind, {this.lat, this.lon});

  final CoordinateAdviceKind kind;

  /// The suggested place (for every kind but ok and outside).
  final double? lat;
  final double? lon;
}

/// Five decimal places (about a meter): how a place is shown back.
String formatDegrees(double v) => v.toStringAsFixed(5);

/// "40.68920, -74.04450".
String formatPoint(double lat, double lon) =>
    '${formatDegrees(lat)}, ${formatDegrees(lon)}';

/// The far public landmark the page's examples use when the server sends no
/// map (the Statue of Liberty). Never a point of the owner's: the examples are
/// in the store apps and the public source (2026-12-12).
const ({double lat, double lon}) exampleLandmark = (lat: 40.6892, lon: -74.0445);

/// Where the page's examples are: the server's own map centre, else
/// [exampleLandmark].
({double lat, double lon}) examplePlace(ShipWatchArea? area) => area == null
    ? exampleLandmark
    : (lat: area.centerLat, lon: area.centerLon);

/// "40.6892, -74.0445": an example to type, four decimal places.
String formatExampleDecimal(double lat, double lon) =>
    '${lat.toStringAsFixed(4)}, ${lon.toStringAsFixed(4)}';

/// "40.6892° N, 74.0445° W".
String formatHemispherePoint(double lat, double lon) =>
    '${lat.abs().toStringAsFixed(4)}° ${lat < 0 ? 'S' : 'N'}, '
    '${lon.abs().toStringAsFixed(4)}° ${lon < 0 ? 'W' : 'E'}';

/// `40°41'21.1"N 74°2'40.2"W`: degrees, minutes and seconds to a tenth (a
/// rounded 60 seconds carries into the minute).
String formatDmsPoint(double lat, double lon) {
  String one(double v, String pos, String neg) {
    final tenths = (v.abs() * 36000).round();
    final d = tenths ~/ 36000;
    final m = (tenths % 36000) ~/ 600;
    final s = (tenths % 600) / 10;
    return '$d°$m\'${s.toStringAsFixed(1)}"${v < 0 ? neg : pos}';
  }

  return '${one(lat, 'N', 'S')} ${one(lon, 'E', 'W')}';
}

final RegExp _shortLink = RegExp(
  r'(maps\.app\.goo\.gl|goo\.gl/maps|maps\.apple/p/|g\.co/kgs)',
  caseSensitive: false,
);

final RegExp _pair = RegExp(
  r'^\s*(-?\d{1,3}(?:\.\d+)?)\s*[, ]\s*(-?\d{1,3}(?:\.\d+)?)\s*$',
);

/// Reads [text] as a place. Never throws.
CoordinateReading readCoordinates(String text) {
  final t = text.trim();
  if (t.isEmpty) return const CoordinateReading.problem(CoordinateProblem.empty);
  if (_looksLikeLink(t)) return _readLink(t);
  return _readText(t);
}

bool _looksLikeLink(String t) {
  final l = t.toLowerCase();
  return l.startsWith('http') ||
      l.contains('maps.') ||
      l.contains('goo.gl') ||
      l.contains('google.com/maps') ||
      l.contains('maps.apple');
}

CoordinateReading _readLink(String t) {
  if (_shortLink.hasMatch(t)) {
    return const CoordinateReading.problem(CoordinateProblem.shortLink);
  }
  final decoded = _decode(t);
  // Google's data block is the dropped pin itself; prefer it over the view.
  final data = RegExp(r'!3d(-?\d+(?:\.\d+)?)!4d(-?\d+(?:\.\d+)?)').firstMatch(decoded);
  if (data != null) {
    return _fromPair(data.group(1)!, data.group(2)!, CoordinateFormat.mapLink);
  }
  final uri = Uri.tryParse(t);
  if (uri != null) {
    for (final key in const [
      'coordinate',
      'll',
      'q',
      'query',
      'sll',
      'center',
      'destination',
      'daddr',
      'address',
    ]) {
      final v = uri.queryParameters[key];
      if (v == null) continue;
      final m = _pair.firstMatch(v.replaceAll('+', ' '));
      if (m != null) {
        return _fromPair(m.group(1)!, m.group(2)!, CoordinateFormat.mapLink);
      }
    }
  }
  final at = RegExp(r'@(-?\d+(?:\.\d+)?),(-?\d+(?:\.\d+)?)').firstMatch(decoded);
  if (at != null) {
    return _fromPair(at.group(1)!, at.group(2)!, CoordinateFormat.mapLink);
  }
  final place = RegExp(r'/(?:place|search|dir)/(-?\d+\.\d+),\s*\+?(-?\d+\.\d+)').firstMatch(decoded);
  if (place != null) {
    return _fromPair(place.group(1)!, place.group(2)!, CoordinateFormat.mapLink);
  }
  return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
}

String _decode(String s) {
  try {
    return Uri.decodeFull(s);
  } catch (_) {
    return s;
  }
}

CoordinateReading _fromPair(String a, String b, CoordinateFormat f) {
  final x = double.tryParse(a), y = double.tryParse(b);
  if (x == null || y == null) {
    return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
  }
  return _ranged(x, y, f);
}

CoordinateReading _ranged(double lat, double lon, CoordinateFormat f) {
  if (lat.abs() <= 90 && lon.abs() <= 180) {
    return CoordinateReading._(lat: lat, lon: lon, format: f, first: lat, second: lon);
  }
  return CoordinateReading._(
    problem: CoordinateProblem.outOfRange,
    first: lat,
    second: lon,
    format: f,
  );
}

class _Part {
  /// Each number with the mark after it (degrees, minutes, seconds) or null.
  final List<(double, String?)> nums = [];
  String? hemi;
  bool negative = false;

  bool get empty => nums.isEmpty;
  bool get marked => nums.any((n) => n.$2 != null);

  /// (degrees, minutes, seconds), or null when the marks contradict.
  (double, double?, double?)? resolve() {
    double? d, m, sec;
    for (final (v, unit) in nums) {
      switch (unit) {
        case '°':
          if (d != null) return null;
          d = v;
        case "'":
          if (m != null) return null;
          m = v;
        case '"':
          if (sec != null) return null;
          sec = v;
        default:
          if (d == null) {
            d = v;
          } else if (m == null) {
            m = v;
          } else if (sec == null) {
            sec = v;
          } else {
            return null;
          }
      }
    }
    if (d == null) return null;
    return (d, m, sec);
  }
}

final RegExp _token = RegExp(
  '(-?\\d+(?:\\.\\d+)?)|([°\'"])|([NSEW])|([,;])|(\\s+)|(.)',
);

CoordinateReading _readText(String raw) {
  final s = raw
      .toUpperCase()
      .replaceAll(RegExp('[′’‘`´]'), "'")
      .replaceAll(RegExp('[″“”]'), '"')
      .replaceAll("''", '"')
      .replaceAll(RegExp('[º˚]'), '°')
      .replaceAll('−', '-')
      .replaceAll(RegExp(r'\b(LATITUDE|LONGITUDE|LAT|LONG|LON|LNG)\b'), ' ')
      .replaceAll(RegExp(r'[:=()\[\]]'), ' ');
  if (RegExp(r'[A-Z]{2,}|[A-DF-MO-RT-VX-Z]').hasMatch(s)) {
    return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
  }
  final anyHemi = RegExp('[NSEW]').hasMatch(s);
  final parts = <_Part>[_Part()];
  void close() {
    if (!parts.last.empty) parts.add(_Part());
  }

  for (final m in _token.allMatches(s)) {
    if (m.group(1) != null) {
      final v = double.parse(m.group(1)!);
      final c = parts.last;
      if (!c.empty) {
        final lastUnit = c.nums.last.$2;
        // A new place starts: a minus sign, a pair of plain decimals ("40.7
        // -74.0" or "40.7 74.0"), after seconds, or with all three filled.
        if (v < 0 ||
            c.nums.length >= 3 ||
            lastUnit == '"' ||
            (!c.marked && !anyHemi)) {
          close();
        }
      }
      final p = parts.last;
      if (p.empty) {
        p.negative = v < 0;
        p.nums.add((v.abs(), null));
      } else {
        p.nums.add((v, null));
      }
    } else if (m.group(2) != null) {
      final p = parts.last;
      if (p.empty || p.nums.last.$2 != null) {
        return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
      }
      p.nums[p.nums.length - 1] = (p.nums.last.$1, m.group(2));
    } else if (m.group(3) != null) {
      final h = m.group(3)!;
      final p = parts.last;
      if (p.empty) {
        if (p.hemi != null) {
          return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
        }
        p.hemi = h;
      } else if (p.hemi == null) {
        p.hemi = h;
        close();
      } else {
        close();
        parts.last.hemi = h;
      }
    } else if (m.group(4) != null) {
      close();
    } else if (m.group(6) != null) {
      return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
    }
  }
  final got = parts.where((p) => !p.empty).toList();
  if (got.length != 2) {
    return const CoordinateReading.problem(CoordinateProblem.needTwo);
  }
  final values = <double>[];
  var sexagesimal = false;
  for (final p in got) {
    final r = p.resolve();
    if (r == null) {
      return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
    }
    final (d, mi, se) = r;
    if ((mi != null && mi >= 60) || (se != null && se >= 60)) {
      return const CoordinateReading.problem(CoordinateProblem.badMinutes);
    }
    if (mi != null || se != null) {
      sexagesimal = true;
      if (d != d.truncateToDouble() ||
          (se != null && mi != null && mi != mi.truncateToDouble())) {
        return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
      }
    }
    final v = d + (mi ?? 0) / 60 + (se ?? 0) / 3600;
    // "-74.0 W" means one minus, not two that cancel.
    final neg = p.negative || p.hemi == 'S' || p.hemi == 'W';
    values.add(neg ? -v : v);
  }
  bool isLat(_Part p) => p.hemi == 'N' || p.hemi == 'S';
  bool isLon(_Part p) => p.hemi == 'E' || p.hemi == 'W';
  if ((isLat(got[0]) && isLat(got[1])) || (isLon(got[0]) && isLon(got[1]))) {
    return const CoordinateReading.problem(CoordinateProblem.notUnderstood);
  }
  var lat = values[0], lon = values[1];
  if (isLon(got[0]) || isLat(got[1])) {
    lat = values[1];
    lon = values[0];
  }
  final format = sexagesimal
      ? CoordinateFormat.degreesMinutesSeconds
      : got.any((p) => p.hemi != null)
      ? CoordinateFormat.hemisphere
      : CoordinateFormat.decimal;
  return _ranged(lat, lon, format);
}

/// The advice for a place read as ([lat], [lon]) against the map's [area]:
/// ok, or the slip that most likely happened with the place it would be.
/// With no area known, anything in range is ok.
CoordinateAdvice adviseCoordinates(double lat, double lon, ShipWatchArea? area) {
  bool fits(double a, double b) =>
      a.abs() <= 90 && b.abs() <= 180 && (area == null || area.contains(a, b));
  if (fits(lat, lon)) return const CoordinateAdvice(CoordinateAdviceKind.ok);
  if (area == null) return const CoordinateAdvice(CoordinateAdviceKind.outside);
  if (fits(lat, -lon)) {
    return CoordinateAdvice(CoordinateAdviceKind.missingMinus, lat: lat, lon: -lon);
  }
  if (fits(-lat, lon)) {
    return CoordinateAdvice(
      CoordinateAdviceKind.missingMinusLatitude,
      lat: -lat,
      lon: lon,
    );
  }
  if (fits(lon, lat)) {
    return CoordinateAdvice(CoordinateAdviceKind.swapped, lat: lon, lon: lat);
  }
  for (final (a, b) in [(lon, -lat), (-lon, lat), (-lon, -lat)]) {
    if (fits(a, b)) {
      return CoordinateAdvice(CoordinateAdviceKind.swappedAndMinus, lat: a, lon: b);
    }
  }
  return const CoordinateAdvice(CoordinateAdviceKind.outside);
}

/// Meters between two places (for "about 40 m from where it was").
double metersBetween(double lat1, double lon1, double lat2, double lon2) {
  const r = 6371008.8;
  final p1 = lat1 * math.pi / 180, p2 = lat2 * math.pi / 180;
  final dp = p2 - p1, dl = (lon2 - lon1) * math.pi / 180;
  final h = math.sin(dp / 2) * math.sin(dp / 2) +
      math.cos(p1) * math.cos(p2) * math.sin(dl / 2) * math.sin(dl / 2);
  return 2 * r * math.asin(math.min(1, math.sqrt(h)));
}
