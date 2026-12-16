/// The dart:io half of the scoped redirect rule; the rule itself, and the
/// package:http half (which a web build can import), are in
/// scoped_redirects_http.dart.
library;

import 'dart:io';

import 'package:server_core/server_core.dart'
    show isSameOrigin, withoutCredentialHeaders;

import 'scoped_redirects_http.dart';

export 'scoped_redirects_http.dart';

/// Opens [method] [uri] on [client] with [headers], following redirects by
/// the rule above, and returns the final response (body unread).
///
/// [prepare] runs on every hop's request after the headers are set, for
/// anything that is not a credential (a Range, an Accept). [preserveHeaderCase]
/// is passed to `HttpHeaders.set`.
Future<HttpClientResponse> openWithScopedRedirects(
  HttpClient client,
  String method,
  Uri uri, {
  Map<String, String> headers = const <String, String>{},
  void Function(HttpClientRequest request)? prepare,
  bool preserveHeaderCase = false,
  int maxRedirects = maxScopedRedirects,
}) async {
  final origin = uri;
  var current = uri;
  var currentMethod = method;
  var left = false;
  for (var hop = 0;; hop++) {
    final request = await client.openUrl(currentMethod, current);
    request.followRedirects = false;
    final hopHeaders = left ? withoutCredentialHeaders(headers) : headers;
    hopHeaders.forEach(
      (name, value) =>
          request.headers.set(name, value, preserveHeaderCase: preserveHeaderCase),
    );
    prepare?.call(request);
    final response = await request.close();
    final location = response.headers.value(HttpHeaders.locationHeader);
    if (!isScopedRedirectStatus(response.statusCode) ||
        location == null ||
        location.isEmpty ||
        hop >= maxRedirects) {
      return response;
    }
    await response.drain<void>();
    final next = current.resolve(location);
    if (!isSameOrigin(origin, next)) left = true;
    currentMethod = scopedRedirectMethod(response.statusCode, currentMethod);
    current = next;
  }
}

