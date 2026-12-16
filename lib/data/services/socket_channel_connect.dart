/// How the server websocket is opened: with headers where the platform can
/// send them (dart:io), by url alone in a browser.
library;

export 'socket_channel_connect_web.dart'
    if (dart.library.io) 'socket_channel_connect_io.dart';
