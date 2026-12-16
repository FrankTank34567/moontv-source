import 'dart:io';

import 'package:server_core/server_core.dart' show serverCertificateLeniency;

import 'insecure_certificates.dart';
import 'server_certificate_trust.dart';

/// The one decision every dart:io client in the process asks on a failed
/// handshake (security review 2026-11-17, M2): only with the switch on, only
/// for a saved server's own host and port, and only the certificate that
/// server showed first ([ServerCertificateTrust]).
bool acceptServerCertificate(List<int> der, String host, int port) =>
    ServerCertificateTrust.instance.accept(
      enabled: gAllowSelfSignedCertificates,
      der: der,
      host: host,
      port: port,
    );

/// [extraHeaders], when given, is asked for every request any dart:io
/// HttpClient in the process opens (NetworkImage, cached images, Dio, the
/// WebSocket upgrade all build one through HttpOverrides): the in-app tunnel's
/// per-launch token on requests to its own loopback address, and nothing on
/// any other (audit 2026-10-11; `AppTunnelService.headersFor`).
void configureHttpOverrides({
  Map<String, String> Function(Uri uri)? extraHeaders,
}) {
  // Every server API client (configureServerDio) asks this on a failed
  // handshake; the same switch the global override below honours (audit S-5).
  serverCertificateLeniency = acceptServerCertificate;
  // Legacy TLS renegotiation stays OFF (security review 2026-11-17, L7). The
  // upstream client switched it on for every connection, for older reverse
  // proxies that insist on it, which weakens every connection against the
  // CVE-2009-3555 renegotiation attack. None of this household's servers needs
  // it (they answer on plain http at home and through the in-app tunnel), and a
  // proxy that does should have its TLS configuration fixed instead.
  HttpOverrides.global = _MoonfinHttpOverrides(extraHeaders);
}

class _MoonfinHttpOverrides extends HttpOverrides {
  _MoonfinHttpOverrides(this._extraHeaders);

  final Map<String, String> Function(Uri uri)? _extraHeaders;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.maxConnectionsPerHost = 12;
    // Only bypass certificate validation when the user has explicitly opted in
    // (self-signed / private-CA servers). The flag is read on every failed
    // handshake, so the toggle applies live without reinstalling the override.
    client.badCertificateCallback = (cert, host, port) =>
        acceptServerCertificate(cert.der, host, port);
    final extra = _extraHeaders;
    return extra == null ? client : HeaderStampingHttpClient(client, extra);
  }
}

/// An [HttpClient] that adds [_extra]'s headers to every request it opens.
///
/// dart:io has no per-client default headers, and the one place every
/// in-process HTTP connection passes through is the client HttpOverrides
/// hands out, so this is where a header owed to an address is put on.
class HeaderStampingHttpClient implements HttpClient {
  HeaderStampingHttpClient(this._inner, this._extra);

  final HttpClient _inner;
  final Map<String, String> Function(Uri uri) _extra;

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async {
    final request = await _inner.openUrl(method, url);
    _extra(url).forEach((name, value) => request.headers.set(name, value));
    return request;
  }

  @override
  Future<HttpClientRequest> open(
    String method,
    String host,
    int port,
    String path,
  ) {
    // As dart:io's own open() does: a plain-http URL from the parts.
    final split = path.indexOf('?');
    final uri = Uri(
      scheme: 'http',
      host: host,
      port: port,
      path: split < 0 ? path : path.substring(0, split),
      query: split < 0 ? null : path.substring(split + 1),
    );
    return openUrl(method, uri);
  }

  @override
  Future<HttpClientRequest> get(String host, int port, String path) =>
      open('get', host, port, path);
  @override
  Future<HttpClientRequest> getUrl(Uri url) => openUrl('get', url);
  @override
  Future<HttpClientRequest> post(String host, int port, String path) =>
      open('post', host, port, path);
  @override
  Future<HttpClientRequest> postUrl(Uri url) => openUrl('post', url);
  @override
  Future<HttpClientRequest> put(String host, int port, String path) =>
      open('put', host, port, path);
  @override
  Future<HttpClientRequest> putUrl(Uri url) => openUrl('put', url);
  @override
  Future<HttpClientRequest> delete(String host, int port, String path) =>
      open('delete', host, port, path);
  @override
  Future<HttpClientRequest> deleteUrl(Uri url) => openUrl('delete', url);
  @override
  Future<HttpClientRequest> patch(String host, int port, String path) =>
      open('patch', host, port, path);
  @override
  Future<HttpClientRequest> patchUrl(Uri url) => openUrl('patch', url);
  @override
  Future<HttpClientRequest> head(String host, int port, String path) =>
      open('head', host, port, path);
  @override
  Future<HttpClientRequest> headUrl(Uri url) => openUrl('head', url);

  @override
  Duration get idleTimeout => _inner.idleTimeout;
  @override
  set idleTimeout(Duration value) => _inner.idleTimeout = value;
  @override
  Duration? get connectionTimeout => _inner.connectionTimeout;
  @override
  set connectionTimeout(Duration? value) => _inner.connectionTimeout = value;
  @override
  int? get maxConnectionsPerHost => _inner.maxConnectionsPerHost;
  @override
  set maxConnectionsPerHost(int? value) => _inner.maxConnectionsPerHost = value;
  @override
  bool get autoUncompress => _inner.autoUncompress;
  @override
  set autoUncompress(bool value) => _inner.autoUncompress = value;
  @override
  String? get userAgent => _inner.userAgent;
  @override
  set userAgent(String? value) => _inner.userAgent = value;

  @override
  set authenticate(
    Future<bool> Function(Uri url, String scheme, String? realm)? f,
  ) => _inner.authenticate = f;
  @override
  void addCredentials(
    Uri url,
    String realm,
    HttpClientCredentials credentials,
  ) => _inner.addCredentials(url, realm, credentials);
  @override
  set connectionFactory(
    Future<ConnectionTask<Socket>> Function(
      Uri url,
      String? proxyHost,
      int? proxyPort,
    )?
    f,
  ) => _inner.connectionFactory = f;
  @override
  set findProxy(String Function(Uri url)? f) => _inner.findProxy = f;
  @override
  set authenticateProxy(
    Future<bool> Function(String host, int port, String scheme, String? realm)?
    f,
  ) => _inner.authenticateProxy = f;
  @override
  void addProxyCredentials(
    String host,
    int port,
    String realm,
    HttpClientCredentials credentials,
  ) => _inner.addProxyCredentials(host, port, realm, credentials);
  @override
  set badCertificateCallback(
    bool Function(X509Certificate cert, String host, int port)? callback,
  ) => _inner.badCertificateCallback = callback;
  @override
  set keyLog(Function(String line)? callback) => _inner.keyLog = callback;
  @override
  void close({bool force = false}) => _inner.close(force: force);
}
