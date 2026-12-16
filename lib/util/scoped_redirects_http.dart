/// Redirects followed by hand, so a credential never leaves its origin
/// (privacy audit 2026-11-15, the owner: "do your recommendations").
///
/// dart:io's HttpClient follows a redirect itself and copies every header the
/// request carried, except Authorization, WWW-Authenticate, Cookie and Cookie2
/// when the new host is not a subdomain of the old one
/// (`_HttpClient.shouldCopyHeaderOnRedirect`). So `X-Emby-Token`, `X-Api-Key`
/// and the tunnel token went to whatever host a `Location` named, and even
/// Authorization went to any subdomain. package:http's IOClient follows the
/// same code. Dio's server clients already follow redirects through
/// `redirectInterceptor`; these are the same rule for the plain clients:
///
///  * a same-origin hop keeps every header;
///  * once a hop leaves the first request's origin, the credential headers
///    (server_core `credentialHeaderNames`) are dropped for it and for every
///    later hop, even one that comes back;
///  * the request's own query is never sent again (the `Location` URL is used
///    as given, which is the redirecting server's choice, as in
///    `redirectInterceptor`);
///  * 303, and 301/302 after anything but GET or HEAD, continue as GET;
///  * at most [maxScopedRedirects] hops, after which the last redirect answer
///    is returned as it is.
library;

import 'package:http/http.dart' as http;
import 'package:server_core/server_core.dart'
    show isSameOrigin, withoutCredentialHeaders;

const int maxScopedRedirects = 5;

/// 301, 302, 303, 307 or 308.
bool isScopedRedirectStatus(int status) =>
    status == 301 ||
    status == 302 ||
    status == 303 ||
    status == 307 ||
    status == 308;

/// The method a redirect continues with.
String scopedRedirectMethod(int status, String method) {
  final upper = method.toUpperCase();
  if (upper == 'HEAD') return 'HEAD';
  if (status == 303) return 'GET';
  if ((status == 301 || status == 302) && upper != 'GET') return 'GET';
  return upper;
}

/// The package:http twin of [openWithScopedRedirects]: sends a bodiless
/// [method] request through [client] and returns the final streamed
/// response.
Future<http.StreamedResponse> sendWithScopedRedirects(
  http.Client client,
  String method,
  Uri uri, {
  Map<String, String> headers = const <String, String>{},
  int maxRedirects = maxScopedRedirects,
}) async {
  final origin = uri;
  var current = uri;
  var currentMethod = method;
  var left = false;
  for (var hop = 0;; hop++) {
    final request = http.Request(currentMethod, current)
      ..followRedirects = false
      ..headers.addAll(left ? withoutCredentialHeaders(headers) : headers);
    final response = await client.send(request);
    final location = response.headers['location'];
    if (!isScopedRedirectStatus(response.statusCode) ||
        location == null ||
        location.isEmpty ||
        hop >= maxRedirects) {
      return response;
    }
    await response.stream.drain<void>();
    final next = current.resolve(location);
    if (!isSameOrigin(origin, next)) left = true;
    currentMethod = scopedRedirectMethod(response.statusCode, currentMethod);
    current = next;
  }
}

/// [sendWithScopedRedirects] read to the end, as `http.get` would.
Future<http.Response> getWithScopedRedirects(
  http.Client client,
  Uri uri, {
  Map<String, String> headers = const <String, String>{},
}) async =>
    http.Response.fromStream(
      await sendWithScopedRedirects(client, 'GET', uri, headers: headers),
    );
