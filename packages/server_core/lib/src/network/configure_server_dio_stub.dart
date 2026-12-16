import 'package:dio/dio.dart';

import 'request_headers_hook.dart';

/// The browser owns the connection pool on web, so there is nothing here to
/// set and nothing that can hand out a connection the peer already closed.
const defaultServerConnectTimeout = Duration(seconds: 8);
const defaultServerReceiveTimeout = Duration(seconds: 30);

void configureServerDio(Dio dio, {Duration? idleTimeout}) {
  dio.options.connectTimeout ??= defaultServerConnectTimeout;
  dio.options.receiveTimeout ??= defaultServerReceiveTimeout;
  // Headers the app asks for on this address (the tunnel token); first, so
  // every later interceptor and the adapter see them.
  dio.interceptors.insert(0, InterceptorsWrapper(
    onRequest: (options, handler) {
      final extra = additionalServerHeaders(options.uri);
      if (extra.isNotEmpty) options.headers.addAll(extra);
      handler.next(options);
    },
  ));
}
