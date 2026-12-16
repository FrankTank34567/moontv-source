import 'package:dio/dio.dart';

import 'credential_names.dart';

/// Interceptor that follows HTTP redirects (301, 302, 307, 308) for all
/// request methods including POST/PUT, which Dart's HttpClient does not
/// follow automatically.
Interceptor redirectInterceptor(Dio dio) {
  return InterceptorsWrapper(
    onError: (error, handler) async {
      final statusCode = error.response?.statusCode;
      if (statusCode != null &&
          (statusCode == 301 ||
              statusCode == 302 ||
              statusCode == 307 ||
              statusCode == 308)) {
        final depth =
            (error.requestOptions.extra['_redirectDepth'] as int?) ?? 0;
        if (depth >= 5) return handler.next(error);
        final location = error.response?.headers.value('location');
        if (location != null && location.isNotEmpty) {
          final redirectUri = error.requestOptions.uri.resolve(location);
          try {
            final response = await dio.request(
              redirectUri.toString(),
              data: error.requestOptions.data,
              queryParameters: _queryForRedirect(
                error.requestOptions.queryParameters,
                from: error.requestOptions.uri,
                to: redirectUri,
              ),
              options: Options(
                method: error.requestOptions.method,
                headers: _headersForRedirect(
                  error.requestOptions.headers,
                  from: error.requestOptions.uri,
                  to: redirectUri,
                ),
                extra: {
                  ...error.requestOptions.extra,
                  '_redirectDepth': depth + 1,
                },
              ),
            );
            return handler.resolve(response);
          } on DioException catch (e) {
            return handler.next(e);
          }
        }
      }
      handler.next(error);
    },
  );
}

/// Headers to send on a redirect.
///
/// A same-origin redirect keeps everything. A cross-origin one drops the
/// credential headers, which is what a browser does and what this interceptor
/// did not do.
///
/// Why this matters here (found by audit, 2026-09-12): `Uri.resolve` follows an
/// absolute `Location` to ANY host, this interceptor passed
/// `error.requestOptions.headers` through verbatim, and it will do so up to
/// five hops. The client stamps `Authorization: MediaBrowser Token=...` with
/// the access token and DeviceId on every server request, so a server that
/// redirected cross-host was handed the viewer's token. The stack made it
/// worse: `configureServerDio` sets `badCertificateCallback` to accept any
/// certificate, so the destination did not even need a valid one.
///
/// The hazard was already understood in one place and not generalised:
/// `retro_artwork_transport.dart` sets `followRedirects: false` for exactly
/// this reason.
Map<String, dynamic> _headersForRedirect(
  Map<String, dynamic> headers, {
  required Uri from,
  required Uri to,
}) {
  if (isSameOrigin(from, to)) return headers;
  return withoutCredentialHeaders(headers);
}

/// Query parameters to send on a redirect (privacy audit 2026-11-15).
///
/// The request's own query parameters are sent again with the redirect, so a
/// cross-origin hop used to carry an `ApiKey` query to whatever host the
/// `Location` named, even though the headers were already stripped. A
/// same-origin redirect keeps them all; a cross-origin one drops the
/// credential ones. The `Location` URL's own query is the redirecting
/// server's choice and is left as it is.
Map<String, dynamic> _queryForRedirect(
  Map<String, dynamic> query, {
  required Uri from,
  required Uri to,
}) {
  if (isSameOrigin(from, to)) return query;
  return withoutCredentialQuery(query);
}
