import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

/// Whether this platform can put headers on the websocket upgrade. dart:io
/// can; a browser cannot (its WebSocket API takes a url and protocols only).
const bool socketUpgradeTakesHeaders = true;

/// Opens [uri] with [headers] on the upgrade request.
///
/// Through dart:io's own WebSocket, the same HttpClient (and so the same
/// HttpOverrides: certificate leniency, the tunnel's headers) that
/// `WebSocketChannel.connect` used before.
WebSocketChannel connectServerSocket(Uri uri, Map<String, String> headers) =>
    IOWebSocketChannel.connect(uri, headers: headers.isEmpty ? null : headers);
