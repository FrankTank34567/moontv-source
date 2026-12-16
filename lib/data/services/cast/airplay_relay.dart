import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import '../../../util/scoped_redirects.dart';
import 'airplay_relay_rules.dart';

/// The phone's relay for one AirPlay hand-off away from home (round 19,
/// airplay_relay_rules.dart has the why and the rules).
///
/// It listens on ONE address, the phone's Wi-Fi address, never loopback and
/// never every interface, on a port the system picks, and answers only
/// `GET /r/<token>/<path>` where the token is this session's secret and the
/// path lies in this session's one directory on the server. Each answer is
/// fetched from the server through the app's own connection layer (the
/// loopback forwarder, which carries it over the home Wi-Fi or the tunnel)
/// and streamed back piece by piece: a segment is never held whole in
/// memory, and a slow receiver slows the fetch (dart:io's addStream waits
/// for the socket). A playlist is small; it is read whole (bounded) and
/// rewritten so every URI in it comes back through the relay. The server's
/// token is never in anything the receiver sees: it is taken off every URL
/// handed out and put back on the upstream request here.
///
/// It closes when told (playback ended, the route changed), when the app
/// dies (the socket goes with the process) and after [idleTimeout] with no
/// request.
class AirPlayRelay {
  AirPlayRelay._({
    required HttpServer server,
    required HttpClient client,
    required this.token,
    required Uri upstreamBase,
    required Map<String, String> upstreamHeaders,
    required String? serverTokenKey,
    required String? serverToken,
    required this.sessionPrefix,
    required this.idleTimeout,
    required int maxConcurrent,
    required void Function(String message, {bool warning}) diag,
  })  : _server = server,
        _client = client,
        host = server.address.address,
        port = server.port,
        _upstreamBase = upstreamBase,
        _upstreamHeaders = upstreamHeaders,
        _serverTokenKey = serverTokenKey,
        _serverToken = serverToken,
        _maxConcurrent = maxConcurrent,
        _diag = diag;

  /// DLNA's request headers the relay passes upstream, and the answers it
  /// passes back, so a renderer streams through the relay as it did from the
  /// server (security review 2026-11-17, M5). Names are case-insensitive.
  static const dlnaRequestHeaders = [
    'getcontentfeatures.dlna.org',
    'timeseekrange.dlna.org',
    'transfermode.dlna.org',
  ];
  static const dlnaResponseHeaders = [
    'contentfeatures.dlna.org',
    'timeseekrange.dlna.org',
    'transfermode.dlna.org',
  ];

  /// A playlist larger than this is not a playlist.
  static const int maxPlaylistBytes = 4 << 20;

  /// Seconds the upstream may take to answer a request's headers.
  static const Duration upstreamConnectTimeout = Duration(seconds: 20);

  final HttpServer _server;
  final HttpClient _client;
  final Uri _upstreamBase;
  final Map<String, String> _upstreamHeaders;
  final String? _serverTokenKey;
  final String? _serverToken;
  final int _maxConcurrent;
  final void Function(String message, {bool warning}) _diag;

  /// This session's secret, in the path of every URL the receiver is given.
  final String token;

  /// The one directory served, lower case with a trailing slash.
  final String sessionPrefix;

  /// With no request for this long the relay closes itself.
  final Duration idleTimeout;

  Timer? _idle;
  String? _peer;
  int _inFlight = 0;
  int _requests = 0;
  int _bytes = 0;
  bool _closed = false;
  String? _closedReason;
  final Completer<void> _done = Completer<void>();

  /// Requests answered so far, refused ones included.
  int get requests => _requests;

  /// Body bytes sent to the receiver so far.
  int get bytesServed => _bytes;

  bool get isClosed => _closed;
  String? get closedReason => _closedReason;

  /// Completes when the relay has closed, for whatever reason.
  Future<void> get done => _done.future;

  /// The bound address and port, kept past the close for the probes.
  final String host;
  final int port;

  /// The relay's address as the receiver sees it, token included.
  Uri get publicBase => relayPublicBase(host: host, port: port, token: token);

  /// The URL the receiver is handed for the session's stream at [upstream].
  Uri publicUrlFor(Uri upstream) => relayPublicUrl(upstream, publicBase: publicBase);

  /// A new unguessable session token: 128 bits from the system generator.
  static String newToken({Random? random}) {
    final r = random ?? Random.secure();
    final bytes = List<int>.generate(16, (_) => r.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Binds the relay on [bindAddress] alone and starts serving.
  ///
  /// [bindAddress] must be an address another device can reach
  /// ([isUnbindableRelayAddress] is false); loopback and "every interface"
  /// are refused with an [ArgumentError], except for a test that says
  /// [debugAllowLoopback].
  ///
  /// [upstreamBase] is the server's address in the app (the loopback
  /// forwarder); [upstreamHeaders] what every request to it must carry (the
  /// forwarder's per-launch token); [serverTokenKey] and [serverToken] the
  /// server's own token and the query key it goes under, put back upstream
  /// and never handed out.
  static Future<AirPlayRelay> start({
    required String bindAddress,
    required Uri upstreamBase,
    required String sessionPrefix,
    Map<String, String> upstreamHeaders = const {},
    String? serverTokenKey,
    String? serverToken,
    Duration idleTimeout = const Duration(minutes: 10),
    int maxConcurrent = 8,
    String? token,
    void Function(String message, {bool warning})? diag,
    bool debugAllowLoopback = false,
  }) async {
    if (isUnbindableRelayAddress(bindAddress) &&
        !(debugAllowLoopback && bindAddress.startsWith('127.'))) {
      throw ArgumentError.value(
        bindAddress,
        'bindAddress',
        'not an address a receiver can reach',
      );
    }
    final address = InternetAddress(bindAddress);
    if (address.type != InternetAddressType.IPv4) {
      throw ArgumentError.value(bindAddress, 'bindAddress', 'IPv4 only');
    }
    final server = await HttpServer.bind(address, 0, shared: false);
    final client = HttpClient()
      ..autoUncompress = false
      ..connectionTimeout = upstreamConnectTimeout
      ..idleTimeout = const Duration(seconds: 30);
    final relay = AirPlayRelay._(
      server: server,
      client: client,
      token: token ?? newToken(),
      upstreamBase: upstreamBase,
      upstreamHeaders: upstreamHeaders,
      serverTokenKey: serverTokenKey,
      serverToken: serverToken,
      sessionPrefix: sessionPrefix.toLowerCase(),
      idleTimeout: idleTimeout,
      maxConcurrent: maxConcurrent,
      diag: diag ?? (_, {warning = false}) {},
    );
    relay._serve();
    // The host and port, never the token.
    relay._diag(
      'relay bound host=${relay.host} port=${relay.port} '
      'serves=${relay.sessionPrefix} upstream=${upstreamBase.host}:${upstreamBase.port}',
    );
    return relay;
  }

  void _serve() {
    _armIdle();
    _server.listen(
      (request) => unawaited(_handle(request)),
      onError: (Object e) => _diag('relay listen error: $e', warning: true),
      onDone: () => unawaited(close('listener ended')),
      cancelOnError: false,
    );
  }

  void _armIdle() {
    _idle?.cancel();
    _idle = Timer(idleTimeout, () {
      if (_inFlight > 0) {
        _armIdle();
        return;
      }
      unawaited(close('idle ${idleTimeout.inSeconds}s'));
    });
  }

  /// Closes the relay: no more requests are answered, the receiver's open
  /// fetches are cut, the upstream client is closed. Idempotent.
  Future<void> close(String reason) async {
    if (_closed) return;
    _closed = true;
    _closedReason = reason;
    _idle?.cancel();
    _idle = null;
    _diag('relay closed reason=$reason requests=$_requests bytes=$_bytes');
    try {
      await _server.close(force: true);
    } catch (_) {}
    try {
      _client.close(force: true);
    } catch (_) {}
    if (!_done.isCompleted) _done.complete();
  }

  static bool _sameToken(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  Future<void> _refuse(HttpRequest request, int status, String reason) async {
    _requests++;
    _diag('relay refused reason=$reason status=$status', warning: true);
    try {
      request.response
        ..statusCode = status
        ..headers.contentLength = 0
        ..headers.set(HttpHeaders.connectionHeader, 'close');
      await request.response.close();
    } catch (_) {}
  }

  Future<void> _handle(HttpRequest request) async {
    if (_closed) {
      await _refuse(request, HttpStatus.serviceUnavailable, 'closed');
      return;
    }
    _armIdle();
    final method = request.method.toUpperCase();
    if (method != 'GET' && method != 'HEAD') {
      await _refuse(request, HttpStatus.methodNotAllowed, 'method');
      return;
    }
    final split = splitRelayPath(request.uri.path);
    if (split == null || !_sameToken(split.token, token)) {
      // Nothing about why: a wrong or missing token looks like no server.
      await _refuse(request, HttpStatus.notFound, 'token');
      return;
    }
    if (!relayPathAllowed(
      requestPath: split.path,
      sessionPrefix: sessionPrefix,
    )) {
      await _refuse(request, HttpStatus.notFound, 'path');
      return;
    }
    // One receiver per session (security review 2026-11-17, L9): the first
    // address that presents the token is the receiver, and the same token
    // from anywhere else (someone who read the URL off a hotel Wi-Fi) is
    // refused, looking like no server.
    final peer = request.connectionInfo?.remoteAddress.address;
    if (!relayPeerAllowed(first: _peer, peer: peer)) {
      await _refuse(request, HttpStatus.notFound, 'peer');
      return;
    }
    _peer ??= peer;
    if (_inFlight >= _maxConcurrent) {
      await _refuse(request, HttpStatus.serviceUnavailable, 'busy');
      return;
    }
    _inFlight++;
    _requests++;
    final started = DateTime.now();
    final kind = relayRequestKind(split.path);
    var status = 0;
    var sent = 0;
    try {
      final upstreamUri = _upstreamUriFor(split.path, request.uri);
      final range = request.headers.value(HttpHeaders.rangeHeader);
      // Redirects by hand, so the upstream headers (the tunnel token) stay
      // on the server's origin (privacy audit 2026-11-15).
      final answer = await openWithScopedRedirects(
        _client,
        method,
        upstreamUri,
        headers: _upstreamHeaders,
        prepare: (upstream) {
          if (range != null) {
            upstream.headers.set(HttpHeaders.rangeHeader, range);
          }
          upstream.headers.set(HttpHeaders.acceptHeader, '*/*');
          // A DLNA renderer's streaming questions, passed on as they were
          // when it fetched from the server itself (M5).
          for (final name in dlnaRequestHeaders) {
            final v = request.headers.value(name);
            if (v != null) upstream.headers.set(name, v);
          }
        },
      ).timeout(upstreamConnectTimeout);
      status = answer.statusCode;
      final response = request.response;
      response.statusCode = status;
      response.headers.set(HttpHeaders.cacheControlHeader, 'no-store');
      for (final name in const [
        HttpHeaders.contentTypeHeader,
        HttpHeaders.contentRangeHeader,
        HttpHeaders.acceptRangesHeader,
        HttpHeaders.lastModifiedHeader,
        HttpHeaders.etagHeader,
        ...dlnaResponseHeaders,
      ]) {
        final v = answer.headers.value(name);
        if (v != null) response.headers.set(name, v);
      }
      if (isPlaylistPath(split.path) && status == HttpStatus.ok) {
        final body = await _readBounded(answer, maxPlaylistBytes);
        if (body == null) {
          await answer.detachSocket().then((s) => s.destroy()).catchError((_) {});
          response.statusCode = HttpStatus.badGateway;
          response.headers.contentLength = 0;
          status = HttpStatus.badGateway;
          _diag('relay playlist over ${maxPlaylistBytes >> 20} MiB', warning: true);
        } else {
          final text = rewritePlaylist(
            utf8.decode(body, allowMalformed: true),
            playlistUpstream: upstreamUri,
            publicBase: publicBase,
            sessionPrefix: sessionPrefix,
          );
          final bytes = utf8.encode(text);
          response.headers.contentType =
              ContentType('application', 'vnd.apple.mpegurl', charset: 'utf-8');
          response.headers.contentLength = bytes.length;
          if (method == 'GET') {
            response.add(bytes);
            sent = bytes.length;
          }
        }
      } else {
        final length = answer.contentLength;
        if (length >= 0) response.headers.contentLength = length;
        if (method == 'GET') {
          // Streamed: each piece goes to the receiver as it arrives (no
          // output buffer), and addStream waits for the receiver's socket
          // to drain before it reads more from the server, so nothing piles
          // up here.
          response.bufferOutput = false;
          await response.addStream(answer.map((chunk) {
            sent += chunk.length;
            return chunk;
          }));
        } else {
          await answer.drain<void>();
        }
      }
      await response.close();
    } on TimeoutException {
      status = HttpStatus.gatewayTimeout;
      await _answerFailure(request, status);
    } catch (e) {
      if (status == 0) status = HttpStatus.badGateway;
      _diag('relay upstream failed kind=${kind.name}: $e', warning: true);
      await _answerFailure(request, status);
    } finally {
      _inFlight--;
      _bytes += sent;
      final ms = DateTime.now().difference(started).inMilliseconds;
      _diag(
        'relay request kind=${kind.name} status=$status bytes=$sent ms=$ms'
        '${request.headers.value(HttpHeaders.rangeHeader) != null ? ' range' : ''}',
      );
      _armIdle();
    }
  }

  Future<void> _answerFailure(HttpRequest request, int status) async {
    try {
      final response = request.response;
      response.statusCode = status;
      response.headers.contentLength = 0;
      await response.close();
    } catch (_) {
      // Headers already sent, or the receiver went: the close is the answer.
      try {
        await request.response.detachSocket().then((s) => s.destroy());
      } catch (_) {}
    }
  }

  /// The server URL for [path] with the receiver's query and the server's
  /// token back on it.
  Uri _upstreamUriFor(String path, Uri asked) {
    final params = <String, List<String>>{};
    asked.queryParametersAll.forEach((k, v) {
      if (!serverTokenQueryKeys.contains(k.toLowerCase())) params[k] = v;
    });
    final key = _serverTokenKey;
    final value = _serverToken;
    if (key != null && key.isNotEmpty && value != null && value.isNotEmpty) {
      params[key] = [value];
    }
    return _upstreamBase.replace(
      path: path,
      queryParameters: params.isEmpty ? null : params,
    );
  }

  static Future<Uint8List?> _readBounded(
    Stream<List<int>> source,
    int limit,
  ) async {
    final builder = BytesBuilder(copy: false);
    await for (final chunk in source) {
      builder.add(chunk);
      if (builder.length > limit) return null;
    }
    return builder.takeBytes();
  }
}
