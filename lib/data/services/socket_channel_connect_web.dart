import 'package:web_socket_channel/web_socket_channel.dart';

/// A browser's WebSocket takes no headers, so a web build still names its
/// token in the url (socket_handler.dart, JellyfinWebSocketClient.buildUri).
const bool socketUpgradeTakesHeaders = false;

WebSocketChannel connectServerSocket(Uri uri, Map<String, String> headers) =>
    WebSocketChannel.connect(uri);
