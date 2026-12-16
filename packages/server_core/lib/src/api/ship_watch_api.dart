import 'dart:async';
import 'dart:typed_data';

/// Ship Watch, Live TV channel N.1, in the viewer's own appearance (the owner,
/// 2026-11-27: "Make it have a light and dark mode depending on system
/// settings"). The server draws the channel (the server scripts
/// server-ships-channel.py) in two palettes; the guide keeps ONE channel N.1,
/// whose Live TV picture follows the sun (tvOS "Automatic") for every app.
/// Moon TV knows the system's appearance, so when it tunes 1.1 it asks the
/// household's Unified Search plugin for that palette instead:
/// `GET /UnifiedSearch/Ships/Stream?theme=dark|light`, an MPEG-TS the plugin
/// passes through from the Ship Watch container (which draws a palette only
/// while someone watches it).
///
/// A SEPARATE interface for the reason [EmergencyAlertsApi] is one: a new
/// member on `UnifiedSearchApi` stops every test fake that `implements` it
/// from compiling. Callers ask `is ShipWatchApi`.
abstract class ShipWatchApi {
  /// `GET /UnifiedSearch/Ships/Variants`: true when this server offers the
  /// two palettes (the plugin has the route and knows the container). False
  /// on a 404 or `"available": false`. Throws when the server could not be
  /// reached.
  Future<bool> shipWatchVariantsOffered();
}

/// The layouts a server draws Ship Watch in (v1.4, the owner 2026-11-27: "is there
/// a way to reformat channel N.1 when it's being watched on a phone? So it's
/// more visible?"). A separate interface: an older server, or a fake, answers
/// only [ShipWatchApi], and the phone then gets the TV's picture.
abstract class ShipWatchLayoutsApi {
  /// The `layouts` the Variants answer lists (`tv`, `phone-portrait`,
  /// `phone-landscape`); empty when it lists none.
  Future<List<String>> shipWatchLayoutsOffered();
}

/// What a server says of one of its drawn channels.
class DrawnChannelOffer {
  const DrawnChannelOffer({required this.available, this.layouts = const <String>[]});

  /// The plugin has the route and knows the container.
  final bool available;

  /// `tv`, `phone-portrait`, `phone-landscape`; empty when it lists none.
  final List<String> layouts;
}

/// The drawn channels after Ship Watch (2026-12-10: Plane Watch, channel
/// 1.3, and Space Watch, 1.4), all asked the same way: `GET /UnifiedSearch/<route>/Variants`. A
/// separate interface for [ShipWatchApi]'s reason.
abstract class DrawnChannelsApi {
  /// [route] is one of [ShipWatchVariant.drawnTags]' values. Not available on
  /// a 404; throws when the server could not be reached.
  Future<DrawnChannelOffer> drawnChannelOffered(String route);
}

/// Which picture of Ship Watch (and, since 2026-12-10, of the house's other
/// drawn channels: [drawnTags]) this device plays, and where from.
class ShipWatchVariant {
  ShipWatchVariant._();

  /// The server's tag on the ship channel (the owner, 2026-12-04: "Yes, make it a
  /// channel setting"). `100-tag-local-channels.py` v3 writes it on the
  /// channel(s) of the Ship Watch tuner, matched by the tuner and never by a
  /// name, beside `moontv:house` and `moontv:local`. Until then the app
  /// knew the channel by its NAME ("Ship Watch"): renamed, or at a second
  /// site that calls it something else, its own palette and layouts were
  /// gone. A server that has not tagged the channel plays it through Live TV
  /// as every other app does; nothing here guesses from a name.
  static const String channelTag = 'moontv:ships';

  /// Ship Watch's route under `/UnifiedSearch/`.
  static const String shipsRoute = 'Ships';

  /// Every channel the house draws in the viewer's own appearance: the
  /// server's tag on it, and the plugin's route for it. Each is matched by
  /// its tag alone, as [channelTag] is.
  static const Map<String, String> drawnTags = <String, String>{
    channelTag: shipsRoute,
    'moontv:planes': 'Planes',
    'moontv:space': 'Space',
  };

  /// The ids of the channels the last whole lineup read with `Fields=Tags`
  /// tagged ([noteLineup]), each with its route: a channel reached WITHOUT its tags
  /// (a resolve by id, a recording's channel) is still known. Replaced
  /// whole at every lineup read; a handful of ids at most.
  static Map<String, String> _taggedIds = const <String, String>{};

  static String? _routeOf(Object? tags) {
    if (tags is! Iterable) return null;
    for (final t in tags) {
      final route = drawnTags[t?.toString().trim().toLowerCase()];
      if (route != null) return route;
    }
    return null;
  }

  /// A whole lineup as the server sent it (each a map with `Id` and `Tags`).
  static void noteLineup(Iterable<Map<String, dynamic>> rawChannels) {
    final next = <String, String>{};
    for (final raw in rawChannels) {
      final id = raw['Id']?.toString() ?? '';
      final route = _routeOf(raw['Tags']);
      if (id.isNotEmpty && route != null) next[id] = route;
    }
    _taggedIds = Map.unmodifiable(next);
  }

  /// "dark" or "light": the system's appearance, set by the app from
  /// `MediaQuery.platformBrightness` (Moon TV draws itself dark whatever the
  /// system says, so the system's setting is the viewer's choice). Null until
  /// the app has said: the channel then plays through Live TV.
  static String? appearance;

  /// Each server's answers (whether it draws the variants, which layouts),
  /// with when they were read. Kept [answersKeptFor], not for the life of the
  /// process (review of cd903c5af, Low 4): a server that gains or loses the
  /// route is believed again within ten minutes.
  static final Map<String, (bool, DateTime)> _offered = {};
  static final Map<String, (List<String>, DateTime)> _layouts = {};

  /// How long a server's answer about the variants is kept.
  static const Duration answersKeptFor = Duration(minutes: 10);

  /// The clock the answers age by (tests set it).
  static DateTime Function() clock = DateTime.now;

  /// Servers (addresses without a trailing slash) whose variant stream just
  /// failed to play: the next resolve goes through Live TV, once.
  static final Set<String> _fallBackOnce = {};

  static T? _fresh<T>((T, DateTime)? kept) {
    if (kept == null) return null;
    if (clock().difference(kept.$2) > answersKeptFor) return null;
    return kept.$1;
  }

  static String _key(String baseUrl) => baseUrl.endsWith('/')
      ? baseUrl.substring(0, baseUrl.length - 1)
      : baseUrl;

  static String _streamPath(String route) => '/UnifiedSearch/$route/Stream';

  /// One drawn channel on one server: the key its answers are kept under.
  static String _slot(String baseUrl, String route) => '${_key(baseUrl)}|$route';

  /// The player could not play [streamUrl]. When it was a Ship Watch variant,
  /// the next resolve on that server plays the channel through Live TV (once:
  /// the one after asks the server afresh), so a picture the plugin cannot
  /// draw falls back to the channel as it always played.
  static void noteStreamFailed(String? streamUrl) {
    if (streamUrl == null) return;
    for (final route in drawnTags.values) {
      final at = streamUrl.indexOf(_streamPath(route));
      if (at <= 0) continue;
      final slot = _slot(streamUrl.substring(0, at), route);
      _fallBackOnce.add(slot);
      _offered.remove(slot);
      _layouts.remove(slot);
      return;
    }
  }

  /// "tv", "phone-portrait" or "phone-landscape": which picture suits this
  /// screen, set by the app root from the device and its orientation (an
  /// iPhone upright or sideways; an iPad, a Mac and a TV get the TV's).
  /// [layoutChanges] tells a playing Ship Watch to tune again on a turn.
  static String get layout => _layout;
  static set layout(String value) {
    if (value == _layout) return;
    _layout = value;
    _changes.add(value);
  }

  static String _layout = 'tv';

  /// The layout of the Ship Watch picture last asked for (the TV's when the
  /// server draws no phone layouts): the player fits that one.
  static String served = 'tv';
  static final StreamController<String> _changes =
      StreamController<String>.broadcast();

  /// Each new layout, as the screen turns.
  static Stream<String> get layoutChanges => _changes.stream;

  /// The layout for a screen: an iPhone-sized one ([shortestSide] under 600
  /// points) upright or sideways; anything bigger, the TV's.
  static String layoutFor({
    required bool phone,
    required double width,
    required double height,
  }) {
    if (!phone || (width < height ? width : height) >= 600) return 'tv';
    return height >= width ? 'phone-portrait' : 'phone-landscape';
  }

  /// True for the ship channel: its own [tags] carry [channelTag], or the
  /// last lineup read tagged the channel with this [id]. Never its name.
  static bool isShipWatchChannel({String? id, Object? tags}) =>
      drawnRoute(id: id, tags: tags) == shipsRoute;

  /// The route of the drawn channel this is ([drawnTags]), or null for every
  /// other channel: by its own [tags], else by its [id] in the last lineup
  /// read. Never its name.
  static String? drawnRoute({String? id, Object? tags}) =>
      _routeOf(tags) ?? (id == null || id.isEmpty ? null : _taggedIds[id]);

  /// The stream for [look] (and a phone's [layoutName]) on the server at
  /// [baseUrl].
  static String streamUrl(String baseUrl, String look,
      [String layoutName = 'tv', String route = shipsRoute]) {
    final base = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final lay = layoutName == 'tv' ? '' : '&layout=$layoutName';
    return '$base${_streamPath(route)}?theme=$look$lay';
  }

  /// The stream to play for Ship Watch on this server in this device's
  /// appearance, or null (appearance not known yet, the server has no such
  /// route, or it could not be asked, or its variant just failed to play
  /// ([noteStreamFailed])): the caller then plays the channel through Live
  /// TV. The server's answer is kept [answersKeptFor].
  static Future<String?> streamFor(
    String baseUrl,
    Object? api, {
    String route = shipsRoute,
  }) async {
    final url = await _streamFor(baseUrl, api, route);
    // Through Live TV it is the TV's picture, whatever the drawn channel
    // before it was served in (review of cf0fabd4d, Low).
    if (url == null) served = 'tv';
    return url;
  }

  static Future<String?> _streamFor(
      String baseUrl, Object? api, String route) async {
    final look = appearance;
    if (look == null || (look != 'dark' && look != 'light')) return null;
    final ships = route == shipsRoute;
    if (ships ? api is! ShipWatchApi : api is! DrawnChannelsApi) return null;
    final slot = _slot(baseUrl, route);
    if (_fallBackOnce.remove(slot)) return null;
    var offered = _fresh(_offered[slot]);
    if (offered == null) {
      try {
        if (ships) {
          offered = await (api as ShipWatchApi).shipWatchVariantsOffered();
        } else {
          final o = await (api as DrawnChannelsApi).drawnChannelOffered(route);
          offered = o.available;
          _layouts[slot] = (o.layouts, clock());
        }
        _offered[slot] = (offered, clock());
      } catch (_) {
        return null;
      }
    }
    if (!offered) return null;
    // v1.4: a phone's own layout, when this server draws it.
    var lay = layout;
    if (lay != 'tv') {
      var known = _fresh(_layouts[slot]);
      if (known == null && ships && api is ShipWatchLayoutsApi) {
        try {
          known = await api.shipWatchLayoutsOffered();
          _layouts[slot] = (known, clock());
        } catch (_) {
          known = const [];
        }
      }
      if (!(known ?? const []).contains(lay)) lay = 'tv';
    }
    served = lay;
    return streamUrl(baseUrl, look, lay, route);
  }

  /// The layout a resolve on [baseUrl] would serve now ([layout], or the
  /// TV's where the server draws no such layout), or null when that is not
  /// known without asking the server (no answer kept, or it aged out). Where
  /// the server draws no variants at all the channel plays through Live TV
  /// and a turn changes nothing: [served]. (Review of cd903c5af, Low 3: a
  /// phone's turn retuned Ship Watch every time, also when the picture would
  /// be the same.)
  static String? layoutToServe(String baseUrl, {String route = shipsRoute}) {
    final slot = _slot(baseUrl, route);
    final offered = _fresh(_offered[slot]);
    if (offered == null) return null;
    if (!offered) return served;
    final lay = layout;
    if (lay == 'tv') return 'tv';
    final known = _fresh(_layouts[slot]);
    if (known == null) return null;
    return known.contains(lay) ? lay : 'tv';
  }

  /// Tests only.
  static void resetForTest() {
    appearance = null;
    _offered.clear();
    _layouts.clear();
    _fallBackOnce.clear();
    clock = DateTime.now;
    _layout = 'tv';
    served = 'tv';
    _taggedIds = const <String, String>{};
  }
}

/// One of Ship Watch's places (the owner, 2026-11-27: "a configuration page in
/// settings that lets the user input lat long"; "the placement of home too,
/// and the renaming of any of the spots"): the house, a target point (with
/// [radiusMeters], how close counts as reached) or a car ferry landing.
class ShipWatchSpot {
  const ShipWatchSpot({
    required this.label,
    required this.lat,
    required this.lon,
    this.radiusMeters,
    this.custom = false,
  });

  final String label;
  final double lat;
  final double lon;

  /// Target points only.
  final int? radiusMeters;

  /// True when it was moved or renamed here (not the server's original).
  final bool custom;

  ShipWatchSpot copyWith({
    String? label,
    double? lat,
    double? lon,
    int? radiusMeters,
  }) => ShipWatchSpot(
    label: label ?? this.label,
    lat: lat ?? this.lat,
    lon: lon ?? this.lon,
    radiusMeters: radiusMeters ?? this.radiusMeters,
    custom: custom,
  );

  Map<String, Object?> toJson() => {
    'label': label,
    'lat': lat,
    'lon': lon,
    if (radiusMeters != null) 'radius': radiusMeters,
  };

  static ShipWatchSpot? fromJson(Object? raw, {bool custom = false}) {
    if (raw is! Map) return null;
    final label = raw['label'], lat = raw['lat'], lon = raw['lon'];
    if (label is! String || lat is! num || lon is! num) return null;
    final r = raw['radius'];
    return ShipWatchSpot(
      label: label,
      lat: lat.toDouble(),
      lon: lon.toDouble(),
      radiusMeters: r is num ? r.round() : null,
      custom: raw['custom'] == true || custom,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ShipWatchSpot &&
      other.label == label &&
      other.lat == lat &&
      other.lon == lon &&
      other.radiusMeters == radiusMeters;

  @override
  int get hashCode => Object.hash(label, lat, lon, radiusMeters);
}

/// The part of the world Ship Watch's map shows. Every place must be in it.
class ShipWatchArea {
  const ShipWatchArea({
    required this.south,
    required this.west,
    required this.north,
    required this.east,
  });

  final double south, west, north, east;

  bool contains(double lat, double lon) =>
      lat >= south && lat <= north && lon >= west && lon <= east;

  double get centerLat => (south + north) / 2;
  double get centerLon => (west + east) / 2;

  static ShipWatchArea? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final s = raw['south'], w = raw['west'], n = raw['north'], e = raw['east'];
    if (s is! num || w is! num || n is! num || e is! num) return null;
    return ShipWatchArea(
      south: s.toDouble(),
      west: w.toDouble(),
      north: n.toDouble(),
      east: e.toDouble(),
    );
  }
}

/// Ship Watch's places as the server keeps them.
class ShipWatchPlaces {
  const ShipWatchPlaces({
    required this.home,
    required this.targets,
    required this.landings,
    required this.area,
    this.ferryName,
    this.targetsCustom = false,
    this.maxTargets = 6,
    this.labelMax = 30,
    this.radiusMin = 20,
    this.radiusMax = 2000,
  });

  final ShipWatchSpot? home;
  final List<ShipWatchSpot> targets;

  /// The car ferry's two landings, or none at a site without one.
  final List<ShipWatchSpot> landings;
  final ShipWatchArea? area;
  final String? ferryName;
  final bool targetsCustom;
  final int maxTargets, labelMax, radiusMin, radiusMax;

  /// Every place's name, for the same-name check.
  Iterable<String> get labels => [
    ?home?.label,
    for (final t in targets) t.label,
    for (final l in landings) l.label,
  ];

  static ShipWatchPlaces fromJson(Map<String, dynamic> j) {
    final limits = j['limits'] is Map ? j['limits'] as Map : const {};
    int lim(String k, int d) => limits[k] is num ? (limits[k] as num).round() : d;
    return ShipWatchPlaces(
      home: ShipWatchSpot.fromJson(j['home']),
      targets: [
        for (final t in (j['targets'] is List ? j['targets'] as List : const []))
          ?ShipWatchSpot.fromJson(t, custom: j['targetsCustom'] == true),
      ],
      landings: [
        for (final l in (j['landings'] is List ? j['landings'] as List : const []))
          ?ShipWatchSpot.fromJson(l),
      ],
      area: ShipWatchArea.fromJson(j['area']),
      ferryName: j['ferryName'] is String ? j['ferryName'] as String : null,
      targetsCustom: j['targetsCustom'] == true,
      maxTargets: lim('maxTargets', 6),
      labelMax: lim('labelMax', 30),
      radiusMin: lim('radiusMin', 20),
      radiusMax: lim('radiusMax', 2000),
    );
  }
}

/// The server said no, in its own plain words (a place outside the map, a
/// name used twice). [message] is shown as it is.
class ShipWatchPlacesRefused implements Exception {
  const ShipWatchPlacesRefused(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Ship Watch's places, read and saved through the household's plugin
/// (`/UnifiedSearch/Ships/Settings`). Administrators only: anyone else, or a
/// server without the route or without the container set up, gets null from
/// [shipWatchPlaces] and the app draws no row. A separate interface, as
/// [ShipWatchApi] is.
abstract class ShipWatchPlacesApi {
  /// The places, or null when this server does not let this account change
  /// them (403, 404). Throws when the server could not be reached.
  Future<ShipWatchPlaces?> shipWatchPlaces();

  /// Saves any of the three (a null value in [changes] puts that one back to
  /// the server's original): `home` a spot, `targets` a list, `landings` two.
  /// The places as saved, or [ShipWatchPlacesRefused] with the reason.
  Future<ShipWatchPlaces> saveShipWatchPlaces(Map<String, Object?> changes);

  /// A small JPEG of the map round a place, drawn by the server from its own
  /// stored map (nothing is fetched from anywhere else). Null when it could
  /// not be drawn.
  Future<Uint8List?> shipWatchPreview({
    required double lat,
    required double lon,
    int? radiusMeters,
    String? label,
    String theme = 'dark',
  });
}
