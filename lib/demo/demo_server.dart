import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;

import 'demo_catalogue.dart';
import 'demo_words.dart';

/// The demo's stand-in for a household's media server: a dart:io HttpServer
/// bound to 127.0.0.1 only, on a port the system picks, answering the part
/// of the Jellyfin REST API Moon TV calls, from the bundled catalogue.
///
/// Design (the release notes, `.spec/DEMO-MODE.md`):
/// - Only [DemoMode] starts it, and only after "Try the demo" was chosen on a
///   device with no household stored. A test scans lib/ to keep it that way.
/// - Two secrets per launch, both from [Random.secure]. The path token is the
///   first segment of the base URL (`http://127.0.0.1:PORT/<token>`), so every
///   request the app makes carries it, images and streams included, and any
///   request without it gets a bare 404. The access token, handed out at
///   sign-in, is then asked of every API call the way Jellyfin asks it.
/// - Media is never bundled, and a film is never proxied. A film's
///   PlaybackInfo hands the player its public HTTPS URL (Protocol Http,
///   IsRemote, direct play), which `isRemoteDirectPlayEligible` sends
///   straight to the player. The live-style channels are what is served
///   here: for each, a short HLS playlist text worked out from the clock, and
///   its segments relayed from their public host with none of the app's
///   headers (two channels since design proposal P2, 2026-11-09).
/// - The sample recordings, bookings and the one standing rule (design
///   proposal P3) are read-only: every write to them is refused.
/// - Nothing persists: favourites, progress and display preferences live in
///   this object and go with it.
/// - Plugin namespaces (/Moonfin, /UnifiedSearch and the others in
///   [_absentPrefixes]) answer 404, the way a server without those plugins
///   does, so requests, games, synced settings and pairing stay off. Any
///   other path nobody wrote a handler for gets an empty, well formed answer
///   and is reported once through [onUnhandled] and [unhandled].
class DemoServer {
  DemoServer._(
    this._http,
    this.catalogue,
    this._pathToken,
    this.accessToken,
    this._clock,
    this.onUnhandled,
  ) {
    _library = _DemoLibrary(this);
  }

  /// How many times a server has been started in this process. Tests read it
  /// to prove that nothing outside the demo entry point starts one.
  @visibleForTesting
  static int debugStartCount = 0;

  /// Starts the server on 127.0.0.1 at a port of the system's choosing.
  ///
  /// Call only from [DemoMode.start]; `test/demo/demo_entry_gate_test.dart`
  /// fails if anything else in lib/ calls this.
  static Future<DemoServer> start({
    required DemoCatalogue catalogue,
    DateTime Function()? clock,
    void Function(String what)? onUnhandled,
  }) async {
    final http = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    debugStartCount++;
    final server = DemoServer._(
      http,
      catalogue,
      _randomHex(16),
      _randomHex(16),
      clock ?? DateTime.now,
      onUnhandled,
    );
    server._subscription = http.listen(
      (request) => unawaited(server._handleSafely(request)),
      onError: (_) {},
    );
    return server;
  }

  /// What the server says it is. A current Jellyfin release, so version gates
  /// in the client take their ordinary path.
  static const serverVersion = '10.10.7';
  static const serverName = 'Moon TV demo';
  static const userName = 'Demo';

  final HttpServer _http;
  final DemoCatalogue catalogue;
  final String _pathToken;

  /// Handed to the app at sign-in; every API call must carry it.
  final String accessToken;
  final DateTime Function() _clock;
  final void Function(String what)? onUnhandled;
  late final _DemoLibrary _library;
  StreamSubscription<HttpRequest>? _subscription;
  final Set<WebSocket> _sockets = <WebSocket>{};
  bool _stopped = false;

  /// Each path with no handler, once, as `GET /Some/Path/{id}`.
  final Set<String> unhandled = <String>{};

  /// Requests turned away for a missing or wrong path token.
  int refusedRequests = 0;

  /// Requests turned away for a missing or wrong access token.
  int unauthorizedRequests = 0;

  /// What CarPlay and HomeView play for [itemId]: the item's public HTTPS
  /// address, never this loopback server's. Another screen (a car, a
  /// HomeView) may fetch a video itself, and none can reach this phone's
  /// 127.0.0.1 (Moon TV's Apple TV AirPlay found that, 2026-11-07). A film,
  /// an episode or a recording is its film's public file; a channel is its
  /// publisher's playlist, joined where the clock says the channel is
  /// ([start]). Null for anything Apple's player cannot open (an MKV) or
  /// that is not the demo's.
  ({String url, Duration start, bool live})? carPlayStreamFor(String itemId) =>
      _library.carPlayStream(itemId, _clock());

  /// The public address the live channel's segment [name] is relayed from.
  @visibleForTesting
  String? liveSegmentUrlForTest(String name, {String? liveStreamId}) =>
      _library.liveSegmentUrl(name, liveStreamId);

  /// Every request answered, as `METHOD /path` with the token stripped, for
  /// tests that check what the app asked for.
  final List<String> requestLog = <String>[];

  InternetAddress get address => _http.address;
  int get port => _http.port;
  bool get isRunning => !_stopped;

  /// The address the app's server entry uses, path token included.
  String get baseUrl => 'http://127.0.0.1:$port/$_pathToken';

  /// The server's id, which Jellyfin reports in System/Info and on items.
  String get serverId => DemoCatalogue.idFor('server', 'demo');

  /// The demo profile's user id.
  String get userId => DemoCatalogue.idFor('user', 'demo');

  /// Stops listening, drops every open socket and forgets all state.
  Future<void> stop() async {
    if (_stopped) return;
    _stopped = true;
    for (final socket in _sockets.toList()) {
      try {
        await socket.close();
      } catch (_) {}
    }
    _sockets.clear();
    await _subscription?.cancel();
    await _http.close(force: true);
    _library.clear();
  }

  static String _randomHex(int bytes) {
    final random = Random.secure();
    return [
      for (var i = 0; i < bytes; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
  }

  Future<void> _handleSafely(HttpRequest request) async {
    try {
      await _handle(request);
    } catch (e) {
      try {
        request.response.statusCode = HttpStatus.internalServerError;
        await request.response.close();
      } catch (_) {}
    }
  }

  /// Paths a server without the household's plugins does not have. 404 is
  /// how the app learns a feature is absent, so these are answered, not
  /// reported as unhandled.
  static const _absentPrefixes = <String>[
    '/moonfin/',
    '/unifiedsearch/',
    '/quickconnect/',
    '/syncplay/',
    '/plugins',
    '/packages',
    '/repositories',
    '/scheduledtasks',
    '/library/',
    '/startup/',
    '/environment/',
    '/devices',
    '/auth/',
    '/backup',
    '/notifications/',
    '/system/configuration',
    '/system/logs',
    '/system/restart',
    '/system/shutdown',
    '/livetv/tunerhosts',
    '/livetv/listingproviders',
    '/livetv/channelmappingoptions',
    '/livetv/timers/defaults',
  ];

  /// Answered without an access token, as Jellyfin answers them.
  ///
  /// The live channel's playlist and segments are among them since the
  /// second simulator run (2026-11-09): the player reloads a live playlist
  /// every few seconds with requests of its own, which carry neither the
  /// app's header nor the ApiKey the first request had (the refusal lines
  /// read "(authorization)" once, then "(no credential)"), so after the
  /// three segments it held the channel starved at twenty seconds in, was
  /// declared down, and was re-tuned over and over with the failure card
  /// between. Every request still carries the launch's path token, the
  /// 128-bit secret that a request without gets a bare 404, so nothing is
  /// opened by this.
  static bool _isPublic(String lower) =>
      lower == '/system/info/public' ||
      lower == '/system/ping' ||
      lower.startsWith('/branding/') ||
      lower == '/users/public' ||
      lower == '/users/authenticatebyname' ||
      lower.contains('/images/') ||
      lower.startsWith('/livetv/livestreamfiles/');

  Future<void> _handle(HttpRequest request) async {
    final segments = request.uri.pathSegments;
    if (_stopped || segments.isEmpty || segments.first != _pathToken) {
      refusedRequests++;
      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
      return;
    }
    final path = '/${segments.skip(1).join('/')}';
    final lower = path.toLowerCase();
    final method = request.method.toUpperCase();
    final query = <String, String>{
      for (final e in request.uri.queryParameters.entries)
        e.key.toLowerCase(): e.value,
    };
    requestLog.add('$method $path');

    if (!_isPublic(lower) && !_presentsToken(request, query)) {
      unauthorizedRequests++;
      debugPrint('Demo: refused $method $path (${_presentedKinds(request, query)})');
      request.response.statusCode = HttpStatus.unauthorized;
      await request.response.close();
      return;
    }

    if ((lower == '/socket' || lower == '/embywebsocket') &&
        WebSocketTransformer.isUpgradeRequest(request)) {
      final socket = await WebSocketTransformer.upgrade(request);
      _sockets.add(socket);
      socket.listen(
        (_) {},
        onDone: () => _sockets.remove(socket),
        onError: (_) => _sockets.remove(socket),
      );
      return;
    }

    for (final prefix in _absentPrefixes) {
      if (lower.startsWith(prefix)) {
        request.response.statusCode = HttpStatus.notFound;
        await request.response.close();
        return;
      }
    }

    final body = await _readBody(request);
    final answer = _route(method, path, lower, query, body);
    if (answer == null) {
      _noteUnhandled(method, path);
      if (method == 'GET') {
        await _sendJson(request, _DemoLibrary.emptyResult());
      } else {
        request.response.statusCode = HttpStatus.noContent;
        await request.response.close();
      }
      return;
    }
    await answer.send(request);
  }

  /// Whether any credential the request carries is this launch's token. A
  /// player may send a header of its own beside the ApiKey in the URL, so
  /// one stale or foreign credential must not hide a right one.
  bool _presentsToken(HttpRequest request, Map<String, String> query) =>
      _presentedTokens(request, query).contains(accessToken);

  /// Which kinds of credential came, for the refusal line (never the values).
  String _presentedKinds(HttpRequest request, Map<String, String> query) {
    final kinds = <String>[
      for (final name in const [
        'authorization',
        'x-emby-authorization',
        'x-emby-token',
        'x-mediabrowser-token',
      ])
        if (request.headers.value(name) != null) name,
      for (final name in const ['apikey', 'api_key'])
        if (query.containsKey(name)) name,
    ];
    return kinds.isEmpty ? 'no credential' : kinds.join(', ');
  }

  Iterable<String> _presentedTokens(
    HttpRequest request,
    Map<String, String> query,
  ) sync* {
    for (final name in const ['authorization', 'x-emby-authorization']) {
      final header = request.headers.value(name);
      if (header == null) continue;
      // Quoted as the app's client writes it, or bare as a player's own
      // header may write it.
      final match =
          RegExp(r'Token=(?:"([^"]*)"|([^",\s]+))').firstMatch(header);
      if (match != null) yield match.group(1) ?? match.group(2)!;
    }
    for (final name in const ['x-emby-token', 'x-mediabrowser-token']) {
      final value = request.headers.value(name);
      if (value != null) yield value;
    }
    for (final name in const ['apikey', 'api_key']) {
      final value = query[name];
      if (value != null) yield value;
    }
  }

  Future<Object?> _readBody(HttpRequest request) async {
    if (request.method == 'GET' || request.method == 'HEAD') return null;
    final text = await utf8.decoder.bind(request).join();
    if (text.trim().isEmpty) return null;
    try {
      return jsonDecode(text);
    } catch (_) {
      return null;
    }
  }

  void _noteUnhandled(String method, String path) {
    final shape = path
        .split('/')
        .map((s) => RegExp(r'^[0-9a-fA-F-]{16,}$').hasMatch(s) ? '{id}' : s)
        .join('/');
    final what = '$method $shape';
    if (unhandled.add(what)) onUnhandled?.call(what);
  }

  static Future<void> _sendJson(HttpRequest request, Object? json) async {
    final bytes = utf8.encode(jsonEncode(json));
    request.response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = ContentType.json
      ..headers.contentLength = bytes.length
      ..add(bytes);
    await request.response.close();
  }

  // The routing table. Jellyfin's paths are case-insensitive, and the app
  // uses both /Videos and /videos, so matching is done on [lower] while ids
  // are read from [path].
  _Answer? _route(
    String method,
    String path,
    String lower,
    Map<String, String> query,
    Object? body,
  ) {
    final parts = path.split('/').where((s) => s.isNotEmpty).toList();
    final lp = [for (final p in parts) p.toLowerCase()];
    final lib = _library;
    bool isPath(List<String> shape) {
      if (shape.length != lp.length) return false;
      for (var i = 0; i < shape.length; i++) {
        if (shape[i] != '*' && shape[i] != lp[i]) return false;
      }
      return true;
    }

    // Sign-in and the server's own details.
    if (method == 'GET' && lower == '/system/info/public') {
      return _Answer.json(lib.publicInfo());
    }
    if (method == 'GET' && lower == '/system/info') {
      return _Answer.json(lib.systemInfo());
    }
    if ((method == 'GET' || method == 'POST') && lower == '/system/ping') {
      return _Answer.text('Jellyfin Server');
    }
    if (method == 'GET' && lower == '/system/endpoint') {
      return _Answer.json({'IsLocal': true, 'IsInNetwork': true});
    }
    if (method == 'GET' && lower == '/branding/configuration') {
      return _Answer.json({
        'LoginDisclaimer': '',
        'CustomCss': '',
        'SplashscreenEnabled': false,
      });
    }
    if (method == 'GET' && lower == '/branding/css') return _Answer.text('');
    if (method == 'GET' && lower == '/users/public') return _Answer.json([]);
    if (method == 'POST' &&
        (lower == '/users/authenticatebyname' ||
            lower == '/users/authenticatewithquickconnect')) {
      return _Answer.json(lib.authenticationResult());
    }
    if (method == 'POST' && lower == '/sessions/logout') {
      return _Answer.empty();
    }
    if (method == 'GET' &&
        (lower == '/users/me' || isPath(['users', '*']) && lp[1] != 'public')) {
      return _Answer.json(lib.user());
    }
    if (method == 'POST' &&
        (lower == '/users/configuration' ||
            isPath(['users', '*', 'configuration']))) {
      return _Answer.empty();
    }
    if (method == 'GET' && lower == '/getutctime') {
      final now = _clock().toUtc().toIso8601String();
      return _Answer.json({
        'RequestReceptionTime': now,
        'ResponseTransmissionTime': now,
      });
    }

    // Libraries.
    if (method == 'GET' &&
        (lower == '/userviews' || isPath(['users', '*', 'views']))) {
      return _Answer.json(lib.views());
    }
    if (method == 'GET' &&
        (lower == '/userviews/groupingoptions' ||
            isPath(['users', '*', 'groupingoptions']))) {
      return _Answer.json([]);
    }
    if (method == 'GET' &&
        (lower == '/items/latest' || isPath(['users', '*', 'items', 'latest']))) {
      return _Answer.json(lib.latest(query));
    }
    if (method == 'GET' &&
        (lower == '/useritems/resume' ||
            isPath(['users', '*', 'items', 'resume']))) {
      return _Answer.json(lib.resume(query));
    }
    if (method == 'GET' && lower == '/shows/nextup') {
      return _Answer.json(lib.nextUp(query));
    }
    if (method == 'GET' && lower == '/shows/upcoming') {
      return _Answer.json(_DemoLibrary.emptyResult());
    }
    if (method == 'GET' && isPath(['shows', '*', 'seasons'])) {
      return _Answer.json(lib.seasons(parts[1]));
    }
    if (method == 'GET' && isPath(['shows', '*', 'episodes'])) {
      return _Answer.json(lib.episodes(parts[1], query['seasonid']));
    }
    if (method == 'GET' &&
        (lower == '/items/filters' || lower == '/items/filters2')) {
      return _Answer.json(lib.filters(lower.endsWith('2')));
    }
    if (method == 'GET' && (lower == '/items' || isPath(['users', '*', 'items']))) {
      return _Answer.json(lib.query(query));
    }
    if (method == 'GET' && lower == '/genres') {
      return _Answer.json(lib.genres());
    }
    if (method == 'GET' && isPath(['genres', '*'])) {
      return _Answer.json(lib.genre(Uri.decodeComponent(parts[1])));
    }
    if (method == 'GET' && lower == '/studios') {
      return _Answer.json(lib.studios());
    }
    if (method == 'GET' &&
        (lower == '/persons' ||
            lower == '/artists' ||
            lower == '/artists/albumartists' ||
            lower == '/musicgenres' ||
            lower == '/playlists')) {
      return _Answer.json(_DemoLibrary.emptyResult());
    }
    if (method == 'GET' && lower == '/search/hints') {
      return _Answer.json(lib.searchHints(query));
    }
    if (method == 'GET' &&
        (lower == '/localization/cultures' ||
            lower == '/localization/countries' ||
            lower == '/localization/parentalratings' ||
            lower == '/localization/options')) {
      return _Answer.json([]);
    }

    // One item and what hangs off it.
    if (parts.length >= 2 && (lp[0] == 'items' || lp[0] == 'users')) {
      final itemAnswer = _routeItem(method, parts, lp, query, body);
      if (itemAnswer != null) return itemAnswer;
    }
    if (method == 'GET' && isPath(['mediasegments', '*'])) {
      return _Answer.json(_DemoLibrary.emptyResult());
    }
    if (method == 'GET' && isPath(['audio', '*', 'lyrics'])) {
      return _Answer.status(HttpStatus.notFound);
    }

    // The profile's own marks on an item: favourites, played, ratings.
    if (lp.length == 2 &&
        (lp[0] == 'userfavoriteitems' || lp[0] == 'userplayeditems') ||
        lp.length == 4 &&
            lp[0] == 'users' &&
            (lp[2] == 'favoriteitems' || lp[2] == 'playeditems')) {
      final id = parts.last;
      final favourite = lp.contains('userfavoriteitems') ||
          lp.contains('favoriteitems');
      if (method != 'POST' && method != 'DELETE') return null;
      final on = method == 'POST';
      final data = favourite
          ? lib.setFavourite(id, on)
          : lib.setPlayed(id, on, at: _clock());
      return data == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(data);
    }
    if (isPath(['useritems', '*', 'userdata']) ||
        isPath(['users', '*', 'items', '*', 'userdata'])) {
      final id = parts[lp.length == 3 ? 1 : 3];
      if (method == 'POST' && body is Map) {
        final data = lib.updateUserData(id, body.cast<String, dynamic>());
        return data == null
            ? _Answer.status(HttpStatus.notFound)
            : _Answer.json(data);
      }
      if (method == 'GET') {
        final data = lib.userData(id);
        return data == null
            ? _Answer.status(HttpStatus.notFound)
            : _Answer.json(data);
      }
    }
    if (isPath(['useritems', '*', 'rating']) ||
        isPath(['users', '*', 'items', '*', 'rating'])) {
      final id = parts[lp.length == 3 ? 1 : 3];
      final data = lib.userData(id);
      return data == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(data);
    }

    // Playback.
    if (lower == '/sessions/playing' ||
        lower == '/sessions/playing/progress' ||
        lower == '/sessions/playing/stopped' ||
        lower == '/sessions/playing/ping') {
      if (method != 'POST') return null;
      if (body is Map) {
        lib.notePlayback(
          lower.split('/').last,
          body.cast<String, dynamic>(),
          at: _clock(),
        );
      }
      return _Answer.empty();
    }
    if (method == 'POST' &&
        (lower == '/sessions/capabilities' ||
            lower == '/sessions/capabilities/full')) {
      return _Answer.empty();
    }
    if (method == 'GET' && lower == '/sessions') {
      return _Answer.json([]);
    }
    if (method == 'POST' && isPath(['sessions', '*', 'message'])) {
      return _Answer.empty();
    }
    if (method == 'POST' && lower == '/livestreams/close') {
      return _Answer.empty();
    }
    if (method == 'POST' && lower == '/livestreams/open') {
      return _Answer.json(lib.openLiveStream(query['itemid'] ?? ''));
    }
    if (method == 'DELETE' && lower == '/videos/activeencodings') {
      return _Answer.empty();
    }
    if (method == 'POST' && lower == '/clientlog/document') {
      return _Answer.json({'FileName': 'demo.log'});
    }
    if ((method == 'GET' || method == 'HEAD') &&
        lp.length >= 3 &&
        (lp[0] == 'videos' || lp[0] == 'audio')) {
      return _routeStream(parts, lp);
    }
    if ((method == 'GET' || method == 'HEAD') &&
        isPath(['livetv', 'livestreamfiles', '*', '*'])) {
      return _Answer.playlist(
        lib.livePlaylist(_clock(), liveStreamId: parts[2]),
      );
    }
    // The live channel's segments, relayed from their public host. The
    // player sends the app's own credentials with every request of a stream
    // whose playlist is on the app's server, segments included; Mux's
    // storage answers any request carrying an Authorization header with 401
    // once its cache misses (first device run, 2026-11-09: the channel went
    // black at random). Relayed from here, nothing of the app's leaves the
    // device and the player only ever talks to this server.
    if ((method == 'GET' || method == 'HEAD') &&
        isPath(['livetv', 'livestreamfiles', '*', 'seg', '*'])) {
      final url = lib.liveSegmentUrl(lp[4], parts[2]);
      if (url == null) return _Answer.status(HttpStatus.notFound);
      return _Answer.relay(url);
    }

    // Display preferences: kept here for the session, forgotten with it.
    if (isPath(['displaypreferences', '*'])) {
      if (method == 'GET') {
        return _Answer.json(lib.displayPreferences(parts[1], query['client']));
      }
      if (method == 'POST') {
        if (body is Map) {
          lib.saveDisplayPreferences(parts[1], body.cast<String, dynamic>());
        }
        return _Answer.empty();
      }
    }

    // Live TV.
    if (method == 'GET' && lower == '/livetv/info') {
      return _Answer.json(lib.liveTvInfo());
    }
    if (method == 'GET' && lower == '/livetv/guideinfo') {
      final now = _clock().toUtc();
      return _Answer.json({
        'StartDate': now.subtract(const Duration(days: 1)).toIso8601String(),
        'EndDate': now.add(const Duration(days: 14)).toIso8601String(),
      });
    }
    if (method == 'GET' && lower == '/livetv/channels') {
      return _Answer.json(lib.channels(_clock()));
    }
    if (method == 'GET' && isPath(['livetv', 'channels', '*'])) {
      final channel = lib.channel(parts[2], _clock());
      return channel == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(channel);
    }
    if (lower == '/livetv/programs' && (method == 'GET' || method == 'POST')) {
      final params = <String, String>{...query};
      if (body is Map) {
        for (final e in body.entries) {
          params[e.key.toString().toLowerCase()] = e.value is List
              ? (e.value as List).join(',')
              : '${e.value}';
        }
      }
      return _Answer.json(lib.programmes(params, _clock()));
    }
    if (method == 'GET' && lower == '/livetv/programs/recommended') {
      return _Answer.json(lib.recommended(query, _clock()));
    }
    if (method == 'GET' && isPath(['livetv', 'programs', '*'])) {
      final programme = lib.programmeById(parts[2]);
      return programme == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(programme);
    }
    // The sample household's recordings, bookings and one standing rule
    // (design proposal P3, 2026-11-09): read-only, like everything here.
    if (method == 'GET' && lower == '/livetv/recordings') {
      return _Answer.json(lib.recordings(query));
    }
    if (method == 'GET' &&
        (lower == '/livetv/recordings/folders' ||
            lower == '/livetv/recordings/series' ||
            lower == '/livetv/recordings/groups')) {
      return _Answer.json(_DemoLibrary.emptyResult());
    }
    if (method == 'GET' && isPath(['livetv', 'recordings', '*'])) {
      final recording = lib.isRecording(parts[2])
          ? lib.item(parts[2], _clock())
          : null;
      return recording == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(recording);
    }
    if (method == 'GET' && lower == '/livetv/timers') {
      return _Answer.json(lib.timers(_clock()));
    }
    if (method == 'GET' && isPath(['livetv', 'timers', '*'])) {
      final timer = lib.timer(parts[2], _clock());
      return timer == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(timer);
    }
    if (method == 'GET' && lower == '/livetv/seriestimers') {
      return _Answer.json(lib.seriesTimers(_clock()));
    }
    if (method == 'GET' && isPath(['livetv', 'seriestimers', '*'])) {
      final rule = lib.seriesTimer(parts[2], _clock());
      return rule == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(rule);
    }
    if (lp.length >= 2 &&
        lp[0] == 'livetv' &&
        (lp[1] == 'timers' || lp[1] == 'seriestimers')) {
      // The demo profile may not record (its policy says so); a write that
      // gets here anyway is refused the way the household server refuses it.
      return _Answer.status(HttpStatus.forbidden);
    }

    return null;
  }

  _Answer? _routeItem(
    String method,
    List<String> parts,
    List<String> lp,
    Map<String, String> query,
    Object? body,
  ) {
    final lib = _library;
    // /Items/{id}/... and /Users/{uid}/Items/{id}/...
    final int idIndex;
    if (lp[0] == 'items') {
      idIndex = 1;
    } else if (lp.length >= 4 && lp[2] == 'items') {
      idIndex = 3;
    } else if (lp.length >= 3 && lp[2] == 'images') {
      // /Users/{id}/Images/Primary: the profile has no picture.
      return method == 'GET' || method == 'HEAD'
          ? _Answer.status(HttpStatus.notFound)
          : null;
    } else {
      return null;
    }
    if (lp.length <= idIndex) return null;
    final id = parts[idIndex];
    final rest = lp.sublist(idIndex + 1);

    if (rest.isEmpty) {
      if (method == 'GET') {
        final item = lib.item(id, _clock());
        return item == null
            ? _Answer.status(HttpStatus.notFound)
            : _Answer.json(item);
      }
      if (method == 'DELETE') return _Answer.status(HttpStatus.forbidden);
      return null;
    }
    if (rest.first == 'images' && (method == 'GET' || method == 'HEAD')) {
      final type = rest.length > 1 ? rest[1] : 'primary';
      final bytes = lib.image(id, type);
      return bytes == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.jpeg(bytes);
    }
    if (rest.first == 'playbackinfo' && (method == 'POST' || method == 'GET')) {
      final info = lib.playbackInfo(id);
      return info == null
          ? _Answer.status(HttpStatus.notFound)
          : _Answer.json(info);
    }
    if (method != 'GET') return null;
    switch (rest.join('/')) {
      case 'ancestors':
        return _Answer.json(lib.ancestors(id));
      case 'similar':
        return _Answer.json(lib.similar(id, query));
      case 'specialfeatures':
        return _Answer.json([]);
      case 'localtrailers':
        return _Answer.json([]);
      case 'intros':
        return _Answer.json(_DemoLibrary.emptyResult());
      case 'thememedia':
        return _Answer.json(_DemoLibrary.themeMedia(id));
      case 'themesongs':
      case 'themevideos':
        return _Answer.json({..._DemoLibrary.emptyResult(), 'OwnerId': id});
      case 'instantmix':
      case 'criticreviews':
      case 'externalidinfos':
        return _Answer.json(_DemoLibrary.emptyResult());
      case 'download':
        return _Answer.status(HttpStatus.forbidden);
      case 'file':
        final url = lib.publicStreamUrl(id);
        return url == null
            ? _Answer.status(HttpStatus.notFound)
            : _Answer.redirect(url);
    }
    if (rest.first == 'remotesearch') return _Answer.json([]);
    return null;
  }

  /// /Videos/{id}/stream and its kin, which the player only asks for when
  /// direct play of the public URL was turned off: sent on to that URL.
  /// Anything else under /Videos (trickplay tiles, subtitles) is not in the
  /// fixtures and is a 404: a redirect there would send an image loader to a
  /// whole film.
  _Answer? _routeStream(List<String> parts, List<String> lp) {
    final last = lp.length == 3 ? lp[2] : '';
    final isStream = last == 'stream' ||
        last.startsWith('stream.') ||
        last == 'master.m3u8' ||
        last == 'main.m3u8' ||
        last == 'universal';
    if (!isStream) return _Answer.status(HttpStatus.notFound);
    final id = parts[1];
    final url = _library.publicStreamUrl(id);
    if (url == null) {
      final channel = _library.channelIndexOf(id);
      if (channel != null) {
        return _Answer.playlist(
          _library.livePlaylist(_clock(), channel: channel),
        );
      }
      return _Answer.status(HttpStatus.notFound);
    }
    return _Answer.redirect(url);
  }
}

/// One answer, written to the response by [send].
class _Answer {
  _Answer._(this._write);

  final Future<void> Function(HttpRequest request) _write;

  Future<void> send(HttpRequest request) => _write(request);

  factory _Answer.json(Object? json) =>
      _Answer._((r) => DemoServer._sendJson(r, json));

  factory _Answer.empty() => _Answer._((r) async {
        r.response.statusCode = HttpStatus.noContent;
        await r.response.close();
      });

  factory _Answer.status(int code) => _Answer._((r) async {
        r.response.statusCode = code;
        await r.response.close();
      });

  factory _Answer.text(String text) => _Answer._((r) async {
        r.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.text
          ..write(text);
        await r.response.close();
      });

  factory _Answer.jpeg(List<int> bytes) => _Answer._((r) async {
        r.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType('image', 'jpeg')
          ..headers.contentLength = bytes.length
          ..headers.set(HttpHeaders.cacheControlHeader, 'max-age=86400');
        if (r.method != 'HEAD') r.response.add(bytes);
        await r.response.close();
      });

  factory _Answer.playlist(String text) => _Answer._((r) async {
        final bytes = utf8.encode(text);
        r.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType =
              ContentType('application', 'vnd.apple.mpegurl')
          ..headers.contentLength = bytes.length
          ..headers.set(HttpHeaders.cacheControlHeader, 'no-cache');
        if (r.method != 'HEAD') r.response.add(bytes);
        await r.response.close();
      });

  /// [url]'s bytes, fetched without any of the request's own headers but a
  /// byte range, and passed through as they arrive.
  factory _Answer.relay(String url) => _Answer._((r) async {
        final client = HttpClient()
          ..connectionTimeout = const Duration(seconds: 10);
        try {
          final upstream = r.method == 'HEAD'
              ? await client.headUrl(Uri.parse(url))
              : await client.getUrl(Uri.parse(url));
          final range = r.headers.value(HttpHeaders.rangeHeader);
          if (range != null) upstream.headers.set(HttpHeaders.rangeHeader, range);
          final answer = await upstream.close();
          r.response.statusCode = answer.statusCode;
          r.response.headers.contentType =
              answer.headers.contentType ?? ContentType('video', 'mp2t');
          if (answer.contentLength >= 0) {
            r.response.headers.contentLength = answer.contentLength;
          }
          final contentRange =
              answer.headers.value(HttpHeaders.contentRangeHeader);
          if (contentRange != null) {
            r.response.headers.set(HttpHeaders.contentRangeHeader, contentRange);
          }
          await r.response.addStream(answer);
        } catch (_) {
          try {
            r.response.statusCode = HttpStatus.badGateway;
          } catch (_) {}
        } finally {
          client.close();
          await r.response.close();
        }
      });

  factory _Answer.redirect(String url) => _Answer._((r) async {
        r.response
          ..statusCode = HttpStatus.found
          ..headers.set(HttpHeaders.locationHeader, url);
        await r.response.close();
      });
}

/// The kind of thing an id names.
enum _Kind { view, film, series, season, episode, channel, recording }

class _Entry {
  _Entry(this.kind, this.id, {this.film, this.index});
  final _Kind kind;
  final String id;

  /// The film a film, an episode or a recording plays.
  final DemoFilm? film;

  /// An episode's number, from 1; a channel's or a recording's place in its
  /// list, from 0.
  final int? index;
}

/// What the profile has done to one item this session.
class _Mark {
  Duration position = Duration.zero;
  bool played = false;
  bool favourite = false;
  int playCount = 0;
  DateTime? lastPlayed;
}

/// The sample household as Jellyfin JSON, and the session's own marks on it.
class _DemoLibrary {
  _DemoLibrary(this._server) {
    _build();
  }

  final DemoServer _server;
  DemoCatalogue get _c => _server.catalogue;

  /// Every 32 hex id the library hands out, by id.
  final Map<String, _Entry> _entries = {};
  final List<String> _filmIds = [];
  final List<String> _episodeIds = [];
  late final String _seriesId;
  late final String _seasonId;

  /// The channels' ids, in the catalogue's order.
  final List<String> _channelIds = [];

  /// The sample recordings, in the order they were made.
  final List<_Recording> _recordings = [];
  late final String _filmsViewId;
  late final String _seriesViewId;
  late final String _liveViewId;
  final Map<String, _Mark> _marks = {};
  final Map<String, Map<String, dynamic>> _displayPrefs = {};

  /// Programme ids handed out by the guide, to the channel (its index) and
  /// the airing they name.
  final Map<String, (int, int)> _airings = {};

  /// Timer ids handed out by the Schedule, to the airing they book.
  final Map<String, (int, int)> _timerIds = {};

  /// When the library was "added": so Recently Added reads as recent.
  late final DateTime _addedAt;

  /// Every live channel's schedule starts here and repeats its film back to
  /// back, so every launch agrees on what is on.
  static final DateTime liveEpoch = DateTime.utc(2026, 1, 1);

  static const _ticksPerMicrosecond = 10;

  static Map<String, dynamic> emptyResult() =>
      {'Items': <Object>[], 'TotalRecordCount': 0, 'StartIndex': 0};

  static Map<String, dynamic> themeMedia(String id) => {
        'ThemeVideosResult': {...emptyResult(), 'OwnerId': id},
        'ThemeSongsResult': {...emptyResult(), 'OwnerId': id},
        'SoundtrackSongsResult': {...emptyResult(), 'OwnerId': id},
      };

  void _build() {
    _addedAt = _server._clock().toUtc();
    _filmsViewId = DemoCatalogue.idFor('view', 'films');
    _seriesViewId = DemoCatalogue.idFor('view', 'series');
    _liveViewId = DemoCatalogue.idFor('view', 'livetv');
    for (final id in [_filmsViewId, _seriesViewId, _liveViewId]) {
      _entries[id] = _Entry(_Kind.view, id);
    }
    for (final film in _c.films) {
      final id = DemoCatalogue.idFor('film', film.key);
      _entries[id] = _Entry(_Kind.film, id, film: film);
      _filmIds.add(id);
    }
    _seriesId = DemoCatalogue.idFor('series', _c.series.key);
    _entries[_seriesId] = _Entry(_Kind.series, _seriesId);
    _seasonId = DemoCatalogue.idFor('season', '${_c.series.key}:1');
    _entries[_seasonId] = _Entry(_Kind.season, _seasonId);
    var n = 0;
    for (final key in _c.series.episodeFilmKeys) {
      n++;
      final id = DemoCatalogue.idFor('episode', '${_c.series.key}:$n');
      _entries[id] = _Entry(_Kind.episode, id, film: _c.film(key), index: n);
      _episodeIds.add(id);
    }
    for (final (i, channel) in _c.channels.indexed) {
      final id = DemoCatalogue.idFor('channel', channel.key);
      _entries[id] = _Entry(_Kind.channel, id, index: i);
      _channelIds.add(id);
    }
    _buildRecordings();
    _seedMarks();
  }

  void _seedMarks() {
    for (final MapEntry(:key, :value) in _c.inProgress.entries) {
      final id = DemoCatalogue.idFor('film', key);
      _mark(id)
        ..position = value
        ..lastPlayed = _addedAt.subtract(const Duration(hours: 20));
    }
    for (var i = 0; i < _episodeIds.length; i++) {
      final entry = _entries[_episodeIds[i]]!;
      if (_c.playedEpisodeFilmKeys.contains(entry.film!.key)) {
        _mark(entry.id)
          ..played = true
          ..playCount = 1
          ..lastPlayed = _addedAt.subtract(const Duration(days: 1));
      }
    }
  }

  void clear() {
    _marks.clear();
    _displayPrefs.clear();
    _airings.clear();
    _timerIds.clear();
  }

  _Mark _mark(String id) => _marks.putIfAbsent(id, _Mark.new);

  bool isChannel(String id) => _entries[id]?.kind == _Kind.channel;

  bool isRecording(String id) => _entries[id]?.kind == _Kind.recording;

  /// The index of the channel [id] names, or null for anything else.
  int? channelIndexOf(String id) {
    final entry = _entries[id];
    return entry?.kind == _Kind.channel ? entry!.index : null;
  }

  static String _tag(String path) =>
      md5.convert(utf8.encode(path)).toString().substring(0, 16);

  static int _ticks(Duration d) => d.inMicroseconds * _ticksPerMicrosecond;

  String _iso(DateTime t) => t.toUtc().toIso8601String();

  /// A film's credit as its overviews end: the film, its publisher's own
  /// credit, its licence, and where the artwork came from.
  static String _creditOf(DemoFilm film) =>
      '${film.name} (${film.year}) ${film.credit}, licensed '
      '${film.licence} (${film.licenceUrl}).\n${DemoWords.artworkCredit}';

  String _withCredit(DemoFilm film) =>
      '${film.overview}\n\n${_creditOf(film)}';

  // ---------------------------------------------------------------- server

  Map<String, dynamic> publicInfo() => {
        'LocalAddress': _server.baseUrl,
        'ServerName': DemoServer.serverName,
        'Version': DemoServer.serverVersion,
        'ProductName': 'Jellyfin Server',
        'OperatingSystem': '',
        'Id': _server.serverId,
        'StartupWizardCompleted': true,
      };

  Map<String, dynamic> systemInfo() => {
        ...publicInfo(),
        'OperatingSystemDisplayName': '',
        'HasPendingRestart': false,
        'IsShuttingDown': false,
        'SupportsLibraryMonitor': false,
        'WebSocketPortNumber': _server.port,
        'CanSelfRestart': false,
        'CanLaunchWebBrowser': false,
        'HasUpdateAvailable': false,
        'TranscodingTempPath': '',
        'LogPath': '',
        'InternalMetadataPath': '',
        'CachePath': '',
        'ProgramDataPath': '',
        'ItemsByNamePath': '',
        'EncoderLocation': 'System',
        'SystemArchitecture': 'Arm64',
      };

  Map<String, dynamic> user() => {
        'Name': DemoServer.userName,
        'ServerId': _server.serverId,
        'Id': _server.userId,
        'HasPassword': false,
        'HasConfiguredPassword': false,
        'HasConfiguredEasyPassword': false,
        'EnableAutoLogin': false,
        'LastLoginDate': _iso(_addedAt),
        'LastActivityDate': _iso(_addedAt),
        'Configuration': {
          'AudioLanguagePreference': '',
          'PlayDefaultAudioTrack': true,
          'SubtitleLanguagePreference': '',
          'DisplayMissingEpisodes': false,
          'GroupedFolders': <String>[],
          'SubtitleMode': 'Default',
          'DisplayCollectionsView': false,
          'EnableLocalPassword': false,
          'OrderedViews': <String>[],
          'LatestItemsExcludes': <String>[],
          'MyMediaExcludes': <String>[],
          'HidePlayedInLatest': true,
          'RememberAudioSelections': true,
          'RememberSubtitleSelections': true,
          'EnableNextEpisodeAutoPlay': true,
        },
        'Policy': {
          'IsAdministrator': false,
          'IsHidden': false,
          'IsDisabled': false,
          'EnableUserPreferenceAccess': true,
          'EnableRemoteControlOfOtherUsers': false,
          'EnableSharedDeviceControl': false,
          'EnableRemoteAccess': true,
          'EnableLiveTvManagement': false,
          'EnableLiveTvAccess': true,
          'EnableMediaPlayback': true,
          'EnableAudioPlaybackTranscoding': false,
          'EnableVideoPlaybackTranscoding': false,
          'EnablePlaybackRemuxing': false,
          'EnableContentDeletion': false,
          'EnableContentDownloading': false,
          'EnableSyncTranscoding': false,
          'EnableMediaConversion': false,
          'EnableAllDevices': true,
          'EnableAllChannels': true,
          'EnableAllFolders': true,
          'EnablePublicSharing': false,
          'EnableCollectionManagement': false,
          'EnableSubtitleManagement': false,
          'EnableLyricManagement': false,
          'BlockedTags': <String>[],
          'AllowedTags': <String>[],
          'EnabledFolders': <String>[],
          'EnabledChannels': <String>[],
          'EnabledDevices': <String>[],
          'BlockUnratedItems': <String>[],
        },
      };

  Map<String, dynamic> authenticationResult() => {
        'User': user(),
        'SessionInfo': {
          'Id': DemoCatalogue.idFor('session', 'demo'),
          'UserId': _server.userId,
          'UserName': DemoServer.userName,
          'ServerId': _server.serverId,
          'IsActive': true,
          'SupportsMediaControl': false,
          'SupportsRemoteControl': false,
          'PlayableMediaTypes': ['Video', 'Audio'],
        },
        'AccessToken': _server.accessToken,
        'ServerId': _server.serverId,
      };

  Map<String, dynamic> liveTvInfo() => {
        'Services': <Object>[],
        'IsEnabled': true,
        'EnabledUsers': [_server.userId],
      };

  // ----------------------------------------------------------------- items

  Map<String, dynamic> _userData(String id, {bool folder = false}) {
    final mark = _marks[id];
    final entry = _entries[id];
    final runtime = entry?.film?.runtime;
    final data = <String, dynamic>{
      'PlaybackPositionTicks': _ticks(mark?.position ?? Duration.zero),
      'PlayCount': mark?.playCount ?? 0,
      'IsFavorite': mark?.favourite ?? false,
      'Played': mark?.played ?? false,
      'Key': id,
      'ItemId': id,
    };
    if (mark?.lastPlayed != null) data['LastPlayedDate'] = _iso(mark!.lastPlayed!);
    if (runtime != null &&
        mark != null &&
        mark.position > Duration.zero &&
        runtime.inMicroseconds > 0) {
      data['PlayedPercentage'] =
          100 * mark.position.inMicroseconds / runtime.inMicroseconds;
    }
    if (folder) {
      final unplayed =
          _episodeIds.where((e) => !(_marks[e]?.played ?? false)).length;
      data['UnplayedItemCount'] = unplayed;
      data['Played'] = unplayed == 0;
    }
    return data;
  }

  Map<String, dynamic>? userData(String id) {
    final entry = _entries[id];
    if (entry == null) return null;
    return _userData(id,
        folder: entry.kind == _Kind.series || entry.kind == _Kind.season);
  }

  Map<String, dynamic>? setFavourite(String id, bool on) {
    if (!_entries.containsKey(id)) return null;
    _mark(id).favourite = on;
    return userData(id);
  }

  Map<String, dynamic>? setPlayed(String id, bool on, {required DateTime at}) {
    final entry = _entries[id];
    if (entry == null) return null;
    final ids = switch (entry.kind) {
      _Kind.series || _Kind.season => _episodeIds,
      _ => [id],
    };
    for (final target in ids) {
      final mark = _mark(target)
        ..played = on
        ..position = Duration.zero;
      if (on) {
        mark
          ..playCount += 1
          ..lastPlayed = at.toUtc();
      }
    }
    return userData(id);
  }

  Map<String, dynamic>? updateUserData(String id, Map<String, dynamic> body) {
    if (!_entries.containsKey(id)) return null;
    final mark = _mark(id);
    if (body['IsFavorite'] is bool) mark.favourite = body['IsFavorite'] as bool;
    if (body['Played'] is bool) mark.played = body['Played'] as bool;
    if (body['PlaybackPositionTicks'] is num) {
      mark.position = Duration(
        microseconds:
            (body['PlaybackPositionTicks'] as num).toInt() ~/ _ticksPerMicrosecond,
      );
    }
    return userData(id);
  }

  /// Start, progress and stop reports: where the profile got to, so Continue
  /// Watching and Next Up follow what was watched in the demo.
  void notePlayback(String kind, Map<String, dynamic> body,
      {required DateTime at}) {
    final id = body['ItemId']?.toString();
    if (id == null) return;
    final entry = _entries[id];
    if (entry == null || entry.film == null) return;
    final ticks = body['PositionTicks'];
    if (ticks is! num) return;
    final position =
        Duration(microseconds: ticks.toInt() ~/ _ticksPerMicrosecond);
    final mark = _mark(id)..lastPlayed = at.toUtc();
    final runtime = entry.film!.runtime;
    if (kind == 'stopped' &&
        position.inMicroseconds >= runtime.inMicroseconds * 0.9) {
      mark
        ..played = true
        ..playCount += 1
        ..position = Duration.zero;
      return;
    }
    if (position > Duration.zero) mark.position = position;
  }

  Map<String, dynamic> _base(String id, String name, String type) => {
        'Name': name,
        'ServerId': _server.serverId,
        'Id': id,
        'Etag': _tag(id),
        'SortName': name.toLowerCase(),
        'Type': type,
        'CanDelete': false,
        'CanDownload': false,
        'ProviderIds': <String, String>{},
        'ExternalUrls': <Object>[],
        'Taglines': <String>[],
        'Tags': <String>[],
        'People': <Object>[],
        'LockedFields': <String>[],
        'LockData': false,
      };

  List<Map<String, dynamic>> _studios() => [
        {'Name': 'Blender Foundation', 'Id': DemoCatalogue.idFor('studio', 'bf')},
      ];

  List<Map<String, dynamic>> _genreItems(List<String> genres) => [
        for (final g in genres)
          {'Name': g, 'Id': DemoCatalogue.idFor('genre', g)},
      ];

  DateTime _createdAt(int order) =>
      _addedAt.subtract(Duration(days: 2 + order * 3));

  Map<String, dynamic> _filmJson(String id) {
    final entry = _entries[id]!;
    final film = entry.film!;
    final order = _c.films.length - _c.films.indexOf(film);
    return {
      ..._base(id, film.name, 'Movie'),
      'DateCreated': _iso(_createdAt(order)),
      'PremiereDate': '${film.premiereDate}T00:00:00.0000000Z',
      'ProductionYear': film.year,
      'Overview': _withCredit(film),
      'Genres': film.genres,
      'GenreItems': _genreItems(film.genres),
      'Studios': _studios(),
      'RunTimeTicks': _ticks(film.runtime),
      'IsFolder': false,
      'MediaType': 'Video',
      'VideoType': 'VideoFile',
      'LocationType': 'Remote',
      'Container': film.container,
      'HasSubtitles': false,
      'ParentId': _filmsViewId,
      'PrimaryImageAspectRatio': 2 / 3,
      'ImageTags': {
        'Primary': _tag(film.poster),
        'Thumb': _tag(film.backdrop),
      },
      'BackdropImageTags': [_tag(film.backdrop)],
      'Chapters': <Object>[],
      'MediaSources': [_mediaSource(id, film)],
      'MediaStreams': _mediaStreams(film),
      'UserData': _userData(id),
    };
  }

  Map<String, dynamic> _seriesJson() {
    final s = _c.series;
    return {
      ..._base(_seriesId, s.name, 'Series'),
      'DateCreated': _iso(_createdAt(0)),
      'DateLastMediaAdded': _iso(_createdAt(0)),
      'PremiereDate': '${s.year}-01-01T00:00:00.0000000Z',
      'ProductionYear': s.year,
      'Overview': '${s.overview}\n\n'
          '${[for (final f in _c.films) '${f.name} (${f.year}) ${f.credit}, '
              'licensed ${f.licence}.'].join('\n')}\n${DemoWords.artworkCredit}',
      'Genres': const ['Animation'],
      'GenreItems': _genreItems(const ['Animation']),
      'Studios': _studios(),
      'Status': 'Ended',
      'AirDays': <String>[],
      'IsFolder': true,
      'ChildCount': 1,
      'RecursiveItemCount': _episodeIds.length,
      'ParentId': _seriesViewId,
      'LocationType': 'FileSystem',
      'DisplayOrder': '',
      'PrimaryImageAspectRatio': 2 / 3,
      'ImageTags': {
        'Primary': _tag(s.poster),
        'Thumb': _tag(s.backdrop),
      },
      'BackdropImageTags': [_tag(s.backdrop)],
      'UserData': _userData(_seriesId, folder: true),
    };
  }

  Map<String, dynamic> _seasonJson() {
    final s = _c.series;
    return {
      ..._base(_seasonId, s.seasonName, 'Season'),
      'SortName': 'season 001',
      'DateCreated': _iso(_createdAt(0)),
      'IndexNumber': 1,
      'ProductionYear': s.year,
      'IsFolder': true,
      'ChildCount': _episodeIds.length,
      'RecursiveItemCount': _episodeIds.length,
      'ParentId': _seriesId,
      'SeriesId': _seriesId,
      'SeriesName': s.name,
      'SeriesPrimaryImageTag': _tag(s.poster),
      'LocationType': 'FileSystem',
      'ImageTags': {'Primary': _tag(s.poster)},
      'BackdropImageTags': <String>[],
      'ParentBackdropItemId': _seriesId,
      'ParentBackdropImageTags': [_tag(s.backdrop)],
      'PrimaryImageAspectRatio': 2 / 3,
      'UserData': _userData(_seasonId, folder: true),
    };
  }

  Map<String, dynamic> _episodeJson(String id) {
    final entry = _entries[id]!;
    final film = entry.film!;
    final s = _c.series;
    return {
      ..._base(id, film.name, 'Episode'),
      'SortName': 'episode ${entry.index.toString().padLeft(3, '0')}',
      'DateCreated': _iso(_createdAt(0)),
      'PremiereDate': '${film.premiereDate}T00:00:00.0000000Z',
      'ProductionYear': film.year,
      'Overview': _withCredit(film),
      'Genres': film.genres,
      'GenreItems': _genreItems(film.genres),
      'Studios': _studios(),
      'RunTimeTicks': _ticks(film.runtime),
      'IndexNumber': entry.index,
      'ParentIndexNumber': 1,
      'IsFolder': false,
      'MediaType': 'Video',
      'VideoType': 'VideoFile',
      'LocationType': 'Remote',
      'Container': film.container,
      'HasSubtitles': false,
      'ParentId': _seasonId,
      'SeasonId': _seasonId,
      'SeasonName': s.seasonName,
      'SeriesId': _seriesId,
      'SeriesName': s.name,
      'SeriesPrimaryImageTag': _tag(s.poster),
      'ParentBackdropItemId': _seriesId,
      'ParentBackdropImageTags': [_tag(s.backdrop)],
      'ParentThumbItemId': _seriesId,
      'ParentThumbImageTag': _tag(s.backdrop),
      'PrimaryImageAspectRatio': 16 / 9,
      'ImageTags': {'Primary': _tag(film.backdrop)},
      'BackdropImageTags': <String>[],
      'Chapters': <Object>[],
      'MediaSources': [_mediaSource(id, film)],
      'MediaStreams': _mediaStreams(film),
      'UserData': _userData(id),
    };
  }

  Map<String, dynamic> _viewJson(String id) {
    final (name, collection, type, image) = id == _filmsViewId
        ? ('Films', 'movies', 'CollectionFolder', _c.films.first.backdrop)
        : id == _seriesViewId
            ? ('Series', 'tvshows', 'CollectionFolder', _c.series.backdrop)
            : ('Live TV', 'livetv', 'UserView', _c.channel.logo);
    return {
      ..._base(id, name, type),
      'CollectionType': collection,
      'DateCreated': _iso(_createdAt(0)),
      'IsFolder': true,
      'ChildCount': id == _filmsViewId
          ? _filmIds.length
          : id == _seriesViewId
              ? 1
              : _channelIds.length,
      'LocationType': 'FileSystem',
      'PrimaryImageAspectRatio': 16 / 9,
      'ImageTags': {'Primary': _tag(image)},
      'BackdropImageTags': <String>[],
      'UserData': _userData(id),
    };
  }

  /// The film's public URL, handed to the player as a remote direct play
  /// source: `Protocol: Http`, `IsRemote: true`, `SupportsDirectPlay: true` is
  /// what `MediaStreamResolver.isRemoteDirectPlayEligible` plays as it is.
  /// No remux or transcode is offered, because there is no server to do it.
  Map<String, dynamic> _mediaSource(String id, DemoFilm film) => {
        'Protocol': 'Http',
        'Id': id,
        'Path': film.streamUrl,
        'Type': 'Default',
        'Container': film.container,
        'Size': ?film.size,
        'Name': film.name,
        'IsRemote': true,
        'ETag': _tag(film.streamUrl),
        'RunTimeTicks': _ticks(film.runtime),
        'ReadAtNativeFramerate': false,
        'IgnoreDts': false,
        'IgnoreIndex': false,
        'GenPtsInput': false,
        'SupportsTranscoding': false,
        'SupportsDirectStream': false,
        'SupportsDirectPlay': true,
        'IsInfiniteStream': false,
        'UseMostCompatibleTranscodingProfile': false,
        'RequiresOpening': false,
        'RequiresClosing': false,
        'RequiresLooping': false,
        'SupportsProbing': false,
        'VideoType': 'VideoFile',
        'MediaStreams': _mediaStreams(film),
        'MediaAttachments': <Object>[],
        'Formats': <String>[],
        'RequiredHttpHeaders': <String, String>{},
        'TranscodingSubProtocol': 'http',
        'HasSegments': false,
        if (film.audioCodec != null) 'DefaultAudioStreamIndex': 1,
      };

  /// Only what is known about each file: the codecs its publisher names in
  /// the file name (or, for the Mux stream, in its playlist). A stream the
  /// catalogue says nothing about is left out rather than guessed.
  List<Map<String, dynamic>> _mediaStreams(DemoFilm film) => [
        if (film.videoCodec != null)
          {
            'Codec': film.videoCodec,
            'Type': 'Video',
            'Index': 0,
            'IsDefault': true,
            'IsForced': false,
            'IsExternal': false,
            'IsInterlaced': false,
            'VideoRange': 'SDR',
            'VideoRangeType': 'SDR',
            'Width': ?film.width,
            'Height': ?film.height,
            'DisplayTitle': [
              if (film.height != null) '${film.height}p',
              film.videoCodec!.toUpperCase(),
              'SDR',
            ].join(' '),
          },
        if (film.audioCodec != null)
          {
            'Codec': film.audioCodec,
            'Type': 'Audio',
            'Index': 1,
            'Language': 'eng',
            'IsDefault': true,
            'IsForced': false,
            'IsExternal': false,
            'Channels': ?film.audioChannels,
            'ChannelLayout': film.audioChannels == 2 ? 'stereo' : null,
            'DisplayTitle': 'English - ${film.audioCodec!.toUpperCase()}'
                '${film.audioChannels == 2 ? ' - Stereo' : ''}',
          },
      ];

  Map<String, dynamic>? item(String id, DateTime now) {
    final entry = _entries[id];
    if (entry == null) {
      return programmeById(id);
    }
    return switch (entry.kind) {
      _Kind.view => _viewJson(id),
      _Kind.film => _filmJson(id),
      _Kind.series => _seriesJson(),
      _Kind.season => _seasonJson(),
      _Kind.episode => _episodeJson(id),
      _Kind.channel => _channelJson(entry.index!, now),
      _Kind.recording => _recordingJson(id),
    };
  }

  Map<String, dynamic> views() {
    final items = [
      _viewJson(_filmsViewId),
      _viewJson(_seriesViewId),
      _viewJson(_liveViewId),
    ];
    return {'Items': items, 'TotalRecordCount': items.length, 'StartIndex': 0};
  }

  List<Map<String, dynamic>> ancestors(String id) {
    final entry = _entries[id];
    if (entry == null) return const [];
    return switch (entry.kind) {
      _Kind.film => [_viewJson(_filmsViewId)],
      _Kind.series => [_viewJson(_seriesViewId)],
      _Kind.season => [_seriesJson(), _viewJson(_seriesViewId)],
      _Kind.episode => [
          _seasonJson(),
          _seriesJson(),
          _viewJson(_seriesViewId),
        ],
      _ => const [],
    };
  }

  /// Every item a library search can return.
  Iterable<Map<String, dynamic>> _all() sync* {
    for (final id in _filmIds) {
      yield _filmJson(id);
    }
    yield _seriesJson();
    yield _seasonJson();
    for (final id in _episodeIds) {
      yield _episodeJson(id);
    }
  }

  List<Map<String, dynamic>> _childrenOf(String parentId, {required bool recursive}) {
    if (parentId == _filmsViewId) return [for (final id in _filmIds) _filmJson(id)];
    if (parentId == _seriesViewId) {
      return recursive
          ? [_seriesJson(), _seasonJson(), for (final id in _episodeIds) _episodeJson(id)]
          : [_seriesJson()];
    }
    if (parentId == _seriesId) {
      return recursive
          ? [_seasonJson(), for (final id in _episodeIds) _episodeJson(id)]
          : [_seasonJson()];
    }
    if (parentId == _seasonId) {
      return [for (final id in _episodeIds) _episodeJson(id)];
    }
    if (parentId == _liveViewId) {
      final now = _server._clock();
      return [for (var i = 0; i < _channelIds.length; i++) _channelJson(i, now)];
    }
    return const [];
  }

  static List<String> _list(String? value, {String separator = ','}) =>
      value == null || value.trim().isEmpty
          ? const []
          : value
              .split(separator)
              .map((s) => s.trim())
              .where((s) => s.isNotEmpty)
              .toList();

  Map<String, dynamic> query(Map<String, String> q) {
    final now = _server._clock();
    final ids = _list(q['ids']);
    final recursive = q['recursive']?.toLowerCase() == 'true';
    List<Map<String, dynamic>> items;
    if (ids.isNotEmpty) {
      items = [
        for (final id in ids) ?item(id, now),
      ];
    } else if ((q['parentid'] ?? '').isNotEmpty) {
      items = _childrenOf(q['parentid']!, recursive: recursive);
    } else if (recursive || (q['searchterm'] ?? '').isNotEmpty) {
      items = _all().toList();
    } else {
      items = views()['Items'] as List<Map<String, dynamic>>;
    }

    final include = _list(q['includeitemtypes']).map((s) => s.toLowerCase()).toSet();
    final exclude = _list(q['excludeitemtypes']).map((s) => s.toLowerCase()).toSet();
    final mediaTypes = _list(q['mediatypes']).map((s) => s.toLowerCase()).toSet();
    final filters = _list(q['filters']).map((s) => s.toLowerCase()).toSet();
    final genres = {
      ..._list(q['genres'], separator: '|').map((s) => s.toLowerCase()),
      // GenreIds name the same genres by the ids [genres] hands out.
      for (final id in _list(q['genreids']))
        for (final g in _allGenres)
          if (DemoCatalogue.idFor('genre', g) == id) g.toLowerCase(),
    };
    if ((q['genreids'] ?? '').isNotEmpty && genres.isEmpty) items = [];
    final years = _list(q['years']).map(int.tryParse).whereType<int>().toSet();
    final term = (q['searchterm'] ?? '').trim().toLowerCase();
    final startsWith = (q['namestartswith'] ?? '').toLowerCase();
    final favouriteOnly =
        q['isfavorite']?.toLowerCase() == 'true' || filters.contains('isfavorite');
    // Fixtures hold no people, studios other than the Foundation, tags,
    // trailers or theme media, so a query that asks for any of them finds
    // nothing, as it would on a library without them.
    final askedForAbsent = (q['personids'] ?? '').isNotEmpty ||
        (q['artistids'] ?? '').isNotEmpty ||
        (q['tags'] ?? '').isNotEmpty ||
        (q['anyprovideridequals'] ?? '').isNotEmpty ||
        q['hastrailer']?.toLowerCase() == 'true' ||
        q['hasspecialfeature']?.toLowerCase() == 'true' ||
        q['hasthemesong']?.toLowerCase() == 'true' ||
        q['hasthemevideo']?.toLowerCase() == 'true' ||
        q['hassubtitles']?.toLowerCase() == 'true' ||
        q['is4k']?.toLowerCase() == 'true' ||
        q['is3d']?.toLowerCase() == 'true';
    if (askedForAbsent) items = [];

    items = items.where((item) {
      final type = (item['Type'] as String).toLowerCase();
      final data = item['UserData'] as Map<String, dynamic>;
      if (include.isNotEmpty && !include.contains(type)) return false;
      if (exclude.contains(type)) return false;
      if (mediaTypes.isNotEmpty &&
          !mediaTypes.contains((item['MediaType'] as String?)?.toLowerCase())) {
        return false;
      }
      if (favouriteOnly && data['IsFavorite'] != true) return false;
      if (filters.contains('isplayed') && data['Played'] != true) return false;
      if (filters.contains('isunplayed') && data['Played'] == true) return false;
      if (filters.contains('isresumable') &&
          ((data['PlaybackPositionTicks'] as int?) ?? 0) <= 0) {
        return false;
      }
      if (filters.contains('isfolder') && item['IsFolder'] != true) return false;
      if (filters.contains('isnotfolder') && item['IsFolder'] == true) return false;
      if (genres.isNotEmpty &&
          !((item['Genres'] as List?) ?? const [])
              .any((g) => genres.contains('$g'.toLowerCase()))) {
        return false;
      }
      if (years.isNotEmpty && !years.contains(item['ProductionYear'])) {
        return false;
      }
      final name = (item['Name'] as String).toLowerCase();
      if (term.isNotEmpty && !name.contains(term)) return false;
      if (startsWith.isNotEmpty && !name.startsWith(startsWith)) return false;
      return true;
    }).toList();

    _sort(items, q['sortby'], q['sortorder']);
    return _page(items, q);
  }

  void _sort(List<Map<String, dynamic>> items, String? sortBy, String? order) {
    final keys = _list(sortBy).map((s) => s.toLowerCase()).toList();
    if (keys.isEmpty) return;
    if (keys.first == 'random') {
      items.shuffle();
      return;
    }
    final descending = order?.toLowerCase().startsWith('desc') ?? false;
    int compareBy(String key, Map<String, dynamic> a, Map<String, dynamic> b) {
      Object? value(Map<String, dynamic> m) => switch (key) {
            'sortname' || 'name' => '${m['SortName'] ?? m['Name']}',
            'datecreated' || 'datelastcontentadded' => '${m['DateCreated']}',
            'premieredate' => '${m['PremiereDate'] ?? ''}',
            'productionyear' => (m['ProductionYear'] as int?) ?? 0,
            'runtime' => (m['RunTimeTicks'] as int?) ?? 0,
            'playcount' => ((m['UserData'] as Map?)?['PlayCount'] as int?) ?? 0,
            'dateplayed' =>
              '${(m['UserData'] as Map?)?['LastPlayedDate'] ?? ''}',
            'indexnumber' => (m['IndexNumber'] as int?) ?? 0,
            'parentindexnumber' => (m['ParentIndexNumber'] as int?) ?? 0,
            _ => null,
          };
      final va = value(a);
      final vb = value(b);
      if (va is num && vb is num) return va.compareTo(vb);
      if (va is String && vb is String) return va.compareTo(vb);
      return 0;
    }

    items.sort((a, b) {
      for (final key in keys) {
        final c = compareBy(key, a, b);
        if (c != 0) return descending ? -c : c;
      }
      return 0;
    });
  }

  Map<String, dynamic> _page(List<Map<String, dynamic>> items, Map<String, String> q) {
    final start = int.tryParse(q['startindex'] ?? '') ?? 0;
    final limit = int.tryParse(q['limit'] ?? '');
    final paged = items.skip(start).take(limit ?? items.length).toList();
    return {'Items': paged, 'TotalRecordCount': items.length, 'StartIndex': start};
  }

  /// Newest first, a show standing for its episodes, as Jellyfin groups them.
  List<Map<String, dynamic>> latest(Map<String, String> q) {
    final parent = q['parentid'];
    List<Map<String, dynamic>> items;
    if (parent == _filmsViewId) {
      items = [for (final id in _filmIds) _filmJson(id)];
    } else if (parent == _seriesViewId) {
      items = [_seriesJson()];
    } else if (parent == null || parent.isEmpty) {
      items = [_seriesJson(), for (final id in _filmIds) _filmJson(id)];
    } else {
      items = const [];
    }
    final include = _list(q['includeitemtypes']).map((s) => s.toLowerCase()).toSet();
    if (include.isNotEmpty) {
      items = items
          .where((i) =>
              include.contains((i['Type'] as String).toLowerCase()) ||
              include.contains('episode') && i['Type'] == 'Series')
          .toList();
    }
    items.sort((a, b) => '${b['DateCreated']}'.compareTo('${a['DateCreated']}'));
    final limit = int.tryParse(q['limit'] ?? '');
    return items.take(limit ?? items.length).toList();
  }

  Map<String, dynamic> resume(Map<String, String> q) {
    final items = [
      for (final id in [..._filmIds, ..._episodeIds])
        if ((_marks[id]?.position ?? Duration.zero) > Duration.zero &&
            !(_marks[id]?.played ?? false))
          _entries[id]!.kind == _Kind.film ? _filmJson(id) : _episodeJson(id),
    ];
    final include = _list(q['includeitemtypes']).map((s) => s.toLowerCase()).toSet();
    final kept = include.isEmpty
        ? items
        : items
            .where((i) => include.contains((i['Type'] as String).toLowerCase()))
            .toList();
    kept.sort((a, b) => '${(b['UserData'] as Map)['LastPlayedDate'] ?? ''}'
        .compareTo('${(a['UserData'] as Map)['LastPlayedDate'] ?? ''}'));
    return _page(kept, q);
  }

  /// The episode after the last one finished, if it is not finished itself.
  Map<String, dynamic> nextUp(Map<String, String> q) {
    final seriesId = q['seriesid'];
    if (seriesId != null && seriesId.isNotEmpty && seriesId != _seriesId) {
      return emptyResult();
    }
    var lastPlayed = -1;
    for (var i = 0; i < _episodeIds.length; i++) {
      if (_marks[_episodeIds[i]]?.played ?? false) lastPlayed = i;
    }
    final next = lastPlayed + 1;
    if (lastPlayed < 0 || next >= _episodeIds.length) return emptyResult();
    final nextId = _episodeIds[next];
    if (_marks[nextId]?.played ?? false) return emptyResult();
    return _page([_episodeJson(nextId)], q);
  }

  Map<String, dynamic> seasons(String seriesId) {
    if (seriesId != _seriesId) return emptyResult();
    return {'Items': [_seasonJson()], 'TotalRecordCount': 1, 'StartIndex': 0};
  }

  Map<String, dynamic> episodes(String seriesId, String? seasonId) {
    if (seriesId != _seriesId ||
        (seasonId != null && seasonId.isNotEmpty && seasonId != _seasonId)) {
      return emptyResult();
    }
    final items = [for (final id in _episodeIds) _episodeJson(id)];
    return {'Items': items, 'TotalRecordCount': items.length, 'StartIndex': 0};
  }

  Map<String, dynamic> similar(String id, Map<String, String> q) {
    final entry = _entries[id];
    if (entry == null) return emptyResult();
    final items = [
      for (final other in _filmIds)
        if (other != id) _filmJson(other),
    ];
    return _page(items, q);
  }

  Set<String> get _allGenres => {for (final f in _c.films) ...f.genres};

  Map<String, dynamic> genres() {
    final names = _allGenres.toList()..sort();
    const seriesGenres = ['Animation'];
    final items = [
      for (final g in names)
        {
          ..._base(DemoCatalogue.idFor('genre', g), g, 'Genre'),
          'IsFolder': true,
          'ImageTags': <String, String>{},
          'BackdropImageTags': <String>[],
          // The counts Home's genre row checks before it offers a genre.
          'MovieCount': _c.films.where((f) => f.genres.contains(g)).length,
          'SeriesCount': seriesGenres.contains(g) ? 1 : 0,
          'UserData': _userData(DemoCatalogue.idFor('genre', g)),
        },
    ];
    return {'Items': items, 'TotalRecordCount': items.length, 'StartIndex': 0};
  }

  Map<String, dynamic> genre(String name) {
    final match = _allGenres.firstWhere(
      (g) => g.toLowerCase() == name.toLowerCase(),
      orElse: () => name,
    );
    return {
      ..._base(DemoCatalogue.idFor('genre', match), match, 'Genre'),
      'IsFolder': true,
      'ImageTags': <String, String>{},
      'BackdropImageTags': <String>[],
    };
  }

  Map<String, dynamic> studios() {
    final items = [
      for (final s in _studios())
        {
          ..._base(s['Id'] as String, s['Name'] as String, 'Studio'),
          'IsFolder': true,
          'ImageTags': <String, String>{},
          'BackdropImageTags': <String>[],
        },
    ];
    return {'Items': items, 'TotalRecordCount': items.length, 'StartIndex': 0};
  }

  Map<String, dynamic> filters(bool second) {
    final names = _allGenres.toList()..sort();
    if (second) {
      return {
        'Genres': [
          for (final g in names) {'Name': g, 'Id': DemoCatalogue.idFor('genre', g)},
        ],
        'Tags': <String>[],
      };
    }
    return {
      'Genres': names,
      'Tags': <String>[],
      'OfficialRatings': <String>[],
      'Years': ([for (final f in _c.films) f.year]..sort()),
    };
  }

  Map<String, dynamic> searchHints(Map<String, String> q) {
    final term = (q['searchterm'] ?? '').toLowerCase();
    final hints = [
      for (final item in _all())
        if (term.isNotEmpty && '${item['Name']}'.toLowerCase().contains(term))
          {
            'ItemId': item['Id'],
            'Id': item['Id'],
            'Name': item['Name'],
            'Type': item['Type'],
            'ProductionYear': item['ProductionYear'],
            'PrimaryImageTag': (item['ImageTags'] as Map?)?['Primary'],
            'MediaType': item['MediaType'],
            'RunTimeTicks': item['RunTimeTicks'],
            'Series': item['SeriesName'],
          },
    ];
    return {'SearchHints': hints, 'TotalRecordCount': hints.length};
  }

  Map<String, dynamic> displayPreferences(String id, String? client) =>
      _displayPrefs[id] ??
      {
        'Id': id,
        'SortBy': 'SortName',
        'RememberIndexing': false,
        'PrimaryImageHeight': 250,
        'PrimaryImageWidth': 250,
        'CustomPrefs': <String, String>{},
        'ScrollDirection': 'Horizontal',
        'ShowBackdrop': true,
        'RememberSorting': false,
        'SortOrder': 'Ascending',
        'ShowSidebar': false,
        'Client': client ?? 'emby',
      };

  void saveDisplayPreferences(String id, Map<String, dynamic> body) {
    _displayPrefs[id] = {...body, 'Id': id};
  }

  // ---------------------------------------------------------------- images

  List<int>? image(String id, String type) {
    final entry = _entries[id];
    String? path;
    final t = type.toLowerCase();
    if (entry == null) {
      final airing = _airings[id];
      if (airing != null) {
        final film = _c.film(_c.channels[airing.$1].filmKey);
        path = t == 'primary' ? film.poster : film.backdrop;
      }
    } else {
      path = switch (entry.kind) {
        _Kind.film => switch (t) {
            'primary' => entry.film!.poster,
            'backdrop' || 'thumb' => entry.film!.backdrop,
            _ => null,
          },
        _Kind.episode => switch (t) {
            'primary' || 'thumb' => entry.film!.backdrop,
            _ => null,
          },
        _Kind.series || _Kind.season => switch (t) {
            'primary' => _c.series.poster,
            'backdrop' || 'thumb' => _c.series.backdrop,
            _ => null,
          },
        _Kind.channel =>
          t == 'primary' ? _c.channels[entry.index!].logo : null,
        _Kind.recording => switch (t) {
            'primary' => entry.film!.poster,
            'backdrop' || 'thumb' => entry.film!.backdrop,
            _ => null,
          },
        _Kind.view => t == 'primary'
            ? (id == _filmsViewId
                ? _c.films.first.backdrop
                : id == _seriesViewId
                    ? _c.series.backdrop
                    : _c.channel.logo)
            : null,
      };
    }
    return path == null ? null : _c.images[path];
  }

  // ------------------------------------------------------------- playback

  String? publicStreamUrl(String id) {
    final entry = _entries[id];
    return entry?.film?.streamUrl;
  }

  /// Containers Apple's own player (AVPlayer) opens, which is the only
  /// player CarPlay and HomeView have. An MKV is not one of them: it plays
  /// on the phone, which has its own engine, and is left out there. (The
  /// demo's one MKV, Sintel, left the catalogue on 2026-11-15.)
  static const Set<String> _avPlayerContainers = {'mov', 'mp4', 'm4v', 'hls'};

  /// See [DemoServer.carPlayStreamFor].
  ({String url, Duration start, bool live})? carPlayStream(
    String id,
    DateTime now,
  ) {
    final entry = _entries[id];
    if (entry == null) return null;
    if (entry.kind == _Kind.channel) {
      final ch = _c.channels[entry.index!];
      final url = ch.publicPlaylistUrl;
      if (url == null || ch.filmSeconds <= 0) return null;
      // The publisher's playlist is one showing of the film; joining it at
      // the clock's place in the film keeps the "channel" on the same
      // moment the phone's guide says is on.
      final filmMicros = (ch.filmSeconds * Duration.microsecondsPerSecond).round();
      final into = now.toUtc().difference(liveEpoch).inMicroseconds % filmMicros;
      return (url: url, start: Duration(microseconds: into), live: true);
    }
    final film = entry.film;
    if (film == null) return null;
    if (!_avPlayerContainers.contains(film.container.toLowerCase())) return null;
    return (url: film.streamUrl, start: Duration.zero, live: false);
  }

  Map<String, dynamic>? playbackInfo(String id) {
    final entry = _entries[id];
    if (entry == null) {
      // A programme plays as its channel.
      final airing = _airings[id];
      if (airing != null) return _livePlaybackInfo(airing.$1);
      return null;
    }
    final playSessionId = DemoServer._randomHex(16);
    if (entry.kind == _Kind.channel) return _livePlaybackInfo(entry.index!);
    final film = entry.film;
    if (film == null) return null;
    return {
      'MediaSources': [_mediaSource(id, film)],
      'PlaySessionId': playSessionId,
    };
  }

  /// A channel's source looks like a live stream Jellyfin has opened: a
  /// LiveStreamId, and a Path under /LiveTv/LiveStreamFiles/ on the server's
  /// own address, which the resolver rebases onto the app's base URL (path
  /// token included) and plays as the server's live stream. The same path is
  /// the TranscodingUrl, for a tune that turned direct play off.
  ///
  /// The live stream id ends in `_<channel index>`, so the playlist and its
  /// segments know whose they are without the server keeping a table of
  /// every tune.
  Map<String, dynamic> _livePlaybackInfo(int channelIndex) {
    final channel = _c.channels[channelIndex];
    final liveStreamId = '${DemoServer._randomHex(16)}_$channelIndex';
    final film = _c.film(channel.filmKey);
    final path = '/LiveTv/LiveStreamFiles/$liveStreamId/stream.m3u8';
    return {
      'MediaSources': [
        {
          'Protocol': 'Http',
          'Id': liveStreamId,
          'LiveStreamId': liveStreamId,
          'Path': 'http://127.0.0.1:${_server.port}$path',
          'Type': 'Default',
          'Container': 'hls',
          'Name': channel.name,
          'IsRemote': false,
          'ReadAtNativeFramerate': false,
          'IgnoreDts': false,
          'IgnoreIndex': false,
          'GenPtsInput': false,
          'SupportsTranscoding': true,
          'SupportsDirectStream': true,
          'SupportsDirectPlay': true,
          'IsInfiniteStream': true,
          'UseMostCompatibleTranscodingProfile': false,
          'RequiresOpening': false,
          'RequiresClosing': true,
          'RequiresLooping': false,
          'SupportsProbing': false,
          'MediaStreams': [
            {
              'Codec': 'h264',
              'Type': 'Video',
              'Index': 0,
              'IsDefault': true,
              'IsInterlaced': false,
              'Width': channel.width,
              'Height': channel.height,
              'VideoRange': 'SDR',
              'VideoRangeType': 'SDR',
              'DisplayTitle': '${channel.height}p H264 SDR',
            },
            {
              'Codec': film.audioCodec ?? 'aac',
              'Type': 'Audio',
              'Index': 1,
              'IsDefault': true,
              'Channels': 2,
              'ChannelLayout': 'stereo',
              'DisplayTitle': 'AAC - Stereo',
            },
          ],
          'MediaAttachments': <Object>[],
          'Formats': <String>[],
          'RequiredHttpHeaders': <String, String>{},
          'TranscodingUrl': path,
          'TranscodingSubProtocol': 'hls',
          'TranscodingContainer': 'ts',
          'DefaultAudioStreamIndex': 1,
          'HasSegments': false,
        },
      ],
      'PlaySessionId': DemoServer._randomHex(16),
    };
  }

  /// The channel a live stream id names (see [_livePlaybackInfo]); the first
  /// channel for an id this server did not hand out.
  int _channelOfLiveStream(String? liveStreamId) {
    final suffix = liveStreamId?.split('_').last;
    final index = int.tryParse(suffix ?? '');
    return index != null && index >= 0 && index < _c.channels.length
        ? index
        : 0;
  }

  Map<String, dynamic> openLiveStream(String itemId) {
    final channel =
        channelIndexOf(itemId) ?? _airings[itemId]?.$1 ?? 0;
    final info = _livePlaybackInfo(channel);
    return {'MediaSource': (info['MediaSources'] as List).first};
  }

  // --------------------------------------------------------------- live TV

  int _loopMicros(int channel) =>
      (_c.channels[channel].loopSeconds * Duration.microsecondsPerSecond)
          .round();

  /// Which airing of [channel] [t] falls in, counted from [liveEpoch].
  int _airingAt(int channel, DateTime t) =>
      (t.toUtc().difference(liveEpoch).inMicroseconds / _loopMicros(channel))
          .floor();

  DateTime _airingStart(int channel, int n) =>
      liveEpoch.add(Duration(microseconds: n * _loopMicros(channel)));

  /// The first channel keeps the ids it has always handed out.
  String _airingId(int channel, int n) {
    final id = channel == 0
        ? DemoCatalogue.idFor('airing', '$n')
        : DemoCatalogue.idFor('airing', '${_c.channels[channel].key}:$n');
    if (_airings.length > 5000) _airings.clear();
    _airings[id] = (channel, n);
    return id;
  }

  Map<String, dynamic> _programmeJson(int channel, int n, {DateTime? now}) {
    final ch = _c.channels[channel];
    final film = _c.film(ch.filmKey);
    final id = _airingId(channel, n);
    final start = _airingStart(channel, n);
    final end = _airingStart(channel, n + 1);
    final booking = _bookingFor(channel, n, now ?? _server._clock());
    return {
      ..._base(id, film.name, 'Program'),
      'ChannelId': _channelIds[channel],
      'ChannelName': ch.name,
      'ChannelNumber': ch.number,
      'ChannelPrimaryImageTag': _tag(ch.logo),
      'StartDate': _iso(start),
      'EndDate': _iso(end),
      'Overview': _airingOverview(film, ch.showings),
      'ProductionYear': film.year,
      'Genres': film.genres,
      'GenreItems': _genreItems(film.genres),
      'RunTimeTicks': _ticks(end.difference(start)),
      'IsMovie': true,
      'IsSeries': false,
      'IsSports': false,
      'IsKids': false,
      'IsNews': false,
      'IsLive': false,
      'IsPremiere': false,
      'IsRepeat': true,
      'IsFolder': false,
      'MediaType': 'Video',
      'LocationType': 'Remote',
      'PrimaryImageAspectRatio': 2 / 3,
      'ImageTags': {'Primary': _tag(film.poster)},
      'BackdropImageTags': [_tag(film.backdrop)],
      // The guide marks a booked airing the way Jellyfin does.
      if (booking != null) 'TimerId': _timerId(channel, n),
      'SeriesTimerId': ?booking?.ruleId,
      'UserData': {
        'PlaybackPositionTicks': 0,
        'PlayCount': 0,
        'IsFavorite': false,
        'Played': false,
        'Key': id,
        'ItemId': id,
      },
    };
  }

  /// The film's own words, then how the airing shows it, then its credit.
  String _airingOverview(DemoFilm film, int showings) {
    final twice = showings == 2
        ? ' Shown twice, back to back.'
        : showings > 2
            ? ' Shown $showings times, back to back.'
            : '';
    return '${film.overview}$twice\n\n${_creditOf(film)}';
  }

  Map<String, dynamic>? programmeById(String id) {
    final airing = _airings[id];
    return airing == null ? null : _programmeJson(airing.$1, airing.$2);
  }

  Map<String, dynamic> _channelJson(int channel, DateTime now) {
    final ch = _c.channels[channel];
    final id = _channelIds[channel];
    return {
      ..._base(id, ch.name, 'TvChannel'),
      'ChannelType': 'TV',
      'Number': ch.number,
      'ChannelNumber': ch.number,
      'IsFolder': false,
      'MediaType': 'Video',
      'LocationType': 'Remote',
      'PrimaryImageAspectRatio': 1.0,
      'ImageTags': {'Primary': _tag(ch.logo)},
      'BackdropImageTags': <String>[],
      'CurrentProgram':
          _programmeJson(channel, _airingAt(channel, now), now: now),
      'UserData': _userData(id),
    };
  }

  Map<String, dynamic> channels(DateTime now) {
    final items = [
      for (var i = 0; i < _channelIds.length; i++) _channelJson(i, now),
    ];
    return {'Items': items, 'TotalRecordCount': items.length, 'StartIndex': 0};
  }

  Map<String, dynamic>? channel(String id, DateTime now) {
    final index = channelIndexOf(id);
    return index == null ? null : _channelJson(index, now);
  }

  /// The airings that overlap the window asked for (MinEndDate to
  /// MaxStartDate, Jellyfin's own names), at most a week of them, every
  /// channel asked for, in time order.
  Map<String, dynamic> programmes(Map<String, String> q, DateTime now) {
    final channelIds = _list(q['channelids']);
    final wanted = [
      for (var i = 0; i < _channelIds.length; i++)
        if (channelIds.isEmpty || channelIds.contains(_channelIds[i])) i,
    ];
    if (wanted.isEmpty) return emptyResult();
    if (q['issports']?.toLowerCase() == 'true' ||
        q['iskids']?.toLowerCase() == 'true' ||
        q['isnews']?.toLowerCase() == 'true' ||
        q['isseries']?.toLowerCase() == 'true') {
      return emptyResult();
    }
    final from = DateTime.tryParse(q['minenddate'] ?? '') ??
        DateTime.tryParse(q['minstartdate'] ?? '') ??
        now.subtract(const Duration(hours: 1));
    var to = DateTime.tryParse(q['maxstartdate'] ?? '') ??
        DateTime.tryParse(q['maxenddate'] ?? '') ??
        now.add(const Duration(hours: 12));
    if (to.difference(from) > const Duration(days: 7)) {
      to = from.add(const Duration(days: 7));
    }
    final airingNow = q['isairing']?.toLowerCase() == 'true';
    final found = <(DateTime, int, int)>[];
    for (final channel in wanted) {
      final first =
          airingNow ? _airingAt(channel, now) : _airingAt(channel, from);
      final last = airingNow ? _airingAt(channel, now) : _airingAt(channel, to);
      for (var n = first; n <= last; n++) {
        if (!_airingStart(channel, n + 1).isBefore(from.toUtc()) || airingNow) {
          found.add((_airingStart(channel, n), channel, n));
        }
      }
    }
    found.sort((a, b) {
      final byTime = a.$1.compareTo(b.$1);
      return byTime != 0 ? byTime : a.$2.compareTo(b.$2);
    });
    return _page(
      [for (final (_, channel, n) in found) _programmeJson(channel, n, now: now)],
      q,
    );
  }

  /// What is on now on each channel (and, unless only what is airing was
  /// asked for, what is on next), in channel order.
  Map<String, dynamic> recommended(Map<String, String> q, DateTime now) {
    final airingOnly = q['isairing']?.toLowerCase() == 'true';
    final items = [
      for (var channel = 0; channel < _channelIds.length; channel++) ...[
        _programmeJson(channel, _airingAt(channel, now), now: now),
        if (!airingOnly)
          _programmeJson(channel, _airingAt(channel, now) + 1, now: now),
      ],
    ];
    return _page(items, q);
  }

  /// A live HLS media playlist for a channel at [now]: the last six segments
  /// up to and including the one playing now, with the media sequence
  /// counted from [liveEpoch] so it only ever moves forward, and a
  /// discontinuity wherever the film starts again (each showing, and so each
  /// airing). A player joins at the live edge, which is (now minus the
  /// airing's start), give or take the three segments a player holds back
  /// from the edge.
  ///
  /// The channel is the one [liveStreamId] was handed out for, or [channel].
  String livePlaylist(DateTime now, {String? liveStreamId, int? channel}) {
    final c = channel ?? _channelOfLiveStream(liveStreamId);
    final ch = _c.channels[c];
    final segments = ch.segments;
    final perLoop = segments.length;
    final perAiring = ch.segmentsPerAiring;
    final n = _airingAt(c, now);
    final into = now.toUtc().difference(_airingStart(c, n)).inMicroseconds /
        Duration.microsecondsPerSecond;
    var index = 0;
    var elapsed = 0.0;
    while (index < perAiring - 1 &&
        elapsed + segments[index % perLoop].duration <= into) {
      elapsed += segments[index % perLoop].duration;
      index++;
    }
    final current = n * perAiring + index;
    const window = 6;
    final first = max(0, current - window + 1);
    final buffer = StringBuffer()
      ..writeln('#EXTM3U')
      ..writeln('#EXT-X-VERSION:3')
      ..writeln('#EXT-X-TARGETDURATION:${ch.targetDuration}')
      ..writeln('#EXT-X-MEDIA-SEQUENCE:$first')
      ..writeln('#EXT-X-DISCONTINUITY-SEQUENCE:${first ~/ perLoop}');
    for (var g = first; g <= current; g++) {
      final segment = segments[g % perLoop];
      if (g % perLoop == 0 && g != first) {
        buffer.writeln('#EXT-X-DISCONTINUITY');
      }
      // Relative to the playlist, so on this server (see the seg route):
      // never the public host's address with the app's credentials.
      buffer
        ..writeln('#EXTINF:${segment.duration.toStringAsFixed(3)},')
        ..writeln('seg/${g % perLoop}.ts?ApiKey=${_server.accessToken}');
    }
    return buffer.toString();
  }

  /// The public address of segment [name] ("12.ts") of the channel
  /// [liveStreamId] was handed out for, or null for anything that is not
  /// one.
  String? liveSegmentUrl(String name, [String? liveStreamId]) {
    final match = RegExp(r'^(\d+)\.ts$').firstMatch(name);
    if (match == null) return null;
    final index = int.parse(match.group(1)!);
    final segments = _c.channels[_channelOfLiveStream(liveStreamId)].segments;
    if (index >= segments.length) return null;
    return segments[index].url;
  }

  // ------------------------------------------------------------ recordings

  /// Two recordings of airings that went out the day before the demo was
  /// opened: the first showing of each channel's film, recorded off that
  /// channel. They play the film from its publisher, like the film itself.
  void _buildRecordings() {
    final day = _addedAt.subtract(const Duration(days: 1));
    for (var channel = 0; channel < _c.channels.length; channel++) {
      final ch = _c.channels[channel];
      // An evening airing: 19:30 the day before, less an hour a channel, so
      // the two are not side by side.
      final at = DateTime.utc(day.year, day.month, day.day, 19, 30)
          .subtract(Duration(hours: channel));
      final n = _airingAt(channel, at);
      final id = DemoCatalogue.idFor('recording', '${ch.key}:$n');
      final film = _c.film(ch.filmKey);
      _entries[id] = _Entry(_Kind.recording, id, film: film, index: channel);
      _recordings.add(_Recording(id, channel, n));
    }
  }

  Map<String, dynamic> _recordingJson(String id) {
    final recording = _recordings.firstWhere((r) => r.id == id);
    final ch = _c.channels[recording.channel];
    final film = _c.film(ch.filmKey);
    final start = _airingStart(recording.channel, recording.airing);
    final end = start.add(film.runtime);
    return {
      ..._base(id, film.name, 'Movie'),
      'ChannelId': _channelIds[recording.channel],
      'ChannelName': ch.name,
      'ChannelNumber': ch.number,
      'ChannelPrimaryImageTag': _tag(ch.logo),
      'StartDate': _iso(start),
      'EndDate': _iso(end),
      'DateCreated': _iso(end),
      'PremiereDate': '${film.premiereDate}T00:00:00.0000000Z',
      'ProductionYear': film.year,
      'Overview': '${film.overview} Recorded from ${ch.name}.\n\n'
          '${_creditOf(film)}',
      'Genres': film.genres,
      'GenreItems': _genreItems(film.genres),
      'RunTimeTicks': _ticks(film.runtime),
      'IsMovie': true,
      'IsSeries': false,
      'IsSports': false,
      'IsKids': false,
      'IsNews': false,
      'IsFolder': false,
      'MediaType': 'Video',
      'LocationType': 'Remote',
      'PrimaryImageAspectRatio': 2 / 3,
      'ImageTags': {'Primary': _tag(film.poster)},
      'BackdropImageTags': [_tag(film.backdrop)],
      'MediaSources': [_mediaSource(id, film)],
      'MediaStreams': _mediaStreams(film),
      'UserData': _userData(id),
    };
  }

  /// LiveTv/Recordings: every sample recording is a film, so a question for
  /// series, sport or children's recordings is answered with none.
  Map<String, dynamic> recordings(Map<String, String> q) {
    bool asked(String name, bool value) =>
        q[name] == null || q[name]!.toLowerCase() == '$value';
    final all = asked('ismovie', true) &&
        asked('isseries', false) &&
        asked('issports', false) &&
        asked('iskids', false) &&
        asked('isnews', false) &&
        q['isinprogress']?.toLowerCase() != 'true';
    final items = all
        ? [for (final r in _recordings.reversed) _recordingJson(r.id)]
        : <Map<String, dynamic>>[];
    return _page(items, q);
  }

  // ------------------------------------------------------- schedule, rules

  /// The one standing rule: the second channel's film, on that channel.
  String get _ruleId => DemoCatalogue.idFor('seriestimer', 'tears-of-steel');

  int get _ruleChannel => _c.channels.length > 1 ? 1 : 0;

  /// The two bookings, worked out from the clock so they are always ahead:
  /// the rule's airing after next on its channel, and a single airing three
  /// on from now on the first channel.
  List<_Booking> _bookings(DateTime now) => [
        _Booking(_ruleChannel, _airingAt(_ruleChannel, now) + 2, _ruleId),
        if (_ruleChannel != 0) _Booking(0, _airingAt(0, now) + 3, null),
      ];

  _Booking? _bookingFor(int channel, int n, DateTime now) {
    for (final b in _bookings(now)) {
      if (b.channel == channel && b.airing == n) return b;
    }
    return null;
  }

  String _timerId(int channel, int n) {
    final id = DemoCatalogue.idFor('timer', '${_c.channels[channel].key}:$n');
    if (_timerIds.length > 500) _timerIds.clear();
    _timerIds[id] = (channel, n);
    return id;
  }

  Map<String, dynamic> _timerJson(_Booking b, DateTime now) {
    final ch = _c.channels[b.channel];
    final film = _c.film(ch.filmKey);
    final start = _airingStart(b.channel, b.airing);
    final end = _airingStart(b.channel, b.airing + 1);
    final id = _timerId(b.channel, b.airing);
    return {
      'Id': id,
      'Type': 'Timer',
      'ServerId': _server.serverId,
      'Name': film.name,
      'Overview': _airingOverview(film, ch.showings),
      'ChannelId': _channelIds[b.channel],
      'ChannelName': ch.name,
      'ChannelPrimaryImageTag': _tag(ch.logo),
      'ProgramId': _airingId(b.channel, b.airing),
      'ExternalProgramId': _airingId(b.channel, b.airing),
      'StartDate': _iso(start),
      'EndDate': _iso(end),
      'Status': 'New',
      'SeriesTimerId': ?b.ruleId,
      'PrePaddingSeconds': 0,
      'PostPaddingSeconds': 0,
      'IsPrePaddingRequired': false,
      'IsPostPaddingRequired': false,
      'KeepUntil': 'UntilDeleted',
      'Priority': 0,
      'ProgramInfo': _programmeJson(b.channel, b.airing, now: now),
    };
  }

  Map<String, dynamic> timers(DateTime now) {
    final items = [for (final b in _bookings(now)) _timerJson(b, now)]
      ..sort((a, b) =>
          (a['StartDate'] as String).compareTo(b['StartDate'] as String));
    return {'Items': items, 'TotalRecordCount': items.length, 'StartIndex': 0};
  }

  Map<String, dynamic>? timer(String id, DateTime now) {
    final known = _timerIds[id];
    if (known == null) return null;
    final booking = _bookingFor(known.$1, known.$2, now);
    return booking == null ? null : _timerJson(booking, now);
  }

  Map<String, dynamic> _seriesTimerJson(DateTime now) {
    final channel = _ruleChannel;
    final ch = _c.channels[channel];
    final film = _c.film(ch.filmKey);
    final next = _bookings(now).first;
    final start = _airingStart(channel, next.airing);
    return {
      'Id': _ruleId,
      'Type': 'SeriesTimer',
      'ServerId': _server.serverId,
      'Name': film.name,
      'Overview': _airingOverview(film, ch.showings),
      'ChannelId': _channelIds[channel],
      'ChannelName': ch.name,
      'ProgramId': _airingId(channel, next.airing),
      'StartDate': _iso(start),
      'EndDate': _iso(_airingStart(channel, next.airing + 1)),
      'RecordAnyTime': false,
      'RecordAnyChannel': false,
      'RecordNewOnly': false,
      'SkipEpisodesInLibrary': false,
      'KeepUpTo': 0,
      'KeepUntil': 'UntilDeleted',
      'Days': const [
        'Sunday',
        'Monday',
        'Tuesday',
        'Wednesday',
        'Thursday',
        'Friday',
        'Saturday',
      ],
      'DayPattern': 'Daily',
      'Priority': 0,
      'PrePaddingSeconds': 0,
      'PostPaddingSeconds': 0,
      'IsPrePaddingRequired': false,
      'IsPostPaddingRequired': false,
      'ImageTags': {'Primary': _tag(film.poster)},
    };
  }

  Map<String, dynamic> seriesTimers(DateTime now) {
    final items = [_seriesTimerJson(now)];
    return {'Items': items, 'TotalRecordCount': items.length, 'StartIndex': 0};
  }

  Map<String, dynamic>? seriesTimer(String id, DateTime now) =>
      id == _ruleId ? _seriesTimerJson(now) : null;
}

/// One sample recording: its id and the airing it was made from.
class _Recording {
  const _Recording(this.id, this.channel, this.airing);
  final String id;
  final int channel;
  final int airing;
}

/// One booked airing, and the standing rule that booked it (null for a
/// single booking).
class _Booking {
  const _Booking(this.channel, this.airing, this.ruleId);
  final int channel;
  final int airing;
  final String? ruleId;
}
