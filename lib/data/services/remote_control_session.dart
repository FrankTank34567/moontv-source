/// This app as a session the server can send commands to (Moon TV HomeKit,
/// round 10; the owner 2026-10-31: "Hey Siri, Lions game" to any HomePod tunes the
/// Apple TV). The server half is server-tv-command at the hub server: it finds the
/// TV's Moon TV session on /Sessions, sends Jellyfin's remote Play with the
/// game's channel, and when the session cannot take commands it WAITS up to
/// five minutes and sends the moment it can (server-tv-command.py `tick`).
///
/// What makes the session controllable, measured on real Jellyfin 12 on
/// 2026-10-31: SupportsRemoteControl reads True only while this app's socket
/// is open on that session (the token in the Authorization header; see
/// JellyfinWebSocketClient) AND the session's capabilities say
/// SupportsMediaControl true. A server that restarts forgets both, so the
/// capabilities are posted again after EVERY open, never before one.
///
/// And when it must NOT be controllable: a suspended app. tvOS gives a
/// backgrounded app no screen and freezes it within seconds, and iOS does the
/// same to an app with nothing playing. A socket left open there still looks
/// open to the server until its keep-alive runs out, so a Play sent then is
/// delivered into a frozen process and lost, while the server marks the TV
/// tuned and never sends it again. Closed at once instead, the session reads
/// not controllable, the server waits, and the next foreground reopens the
/// socket; the server then delivers within 5 s (measured 10-31).
library;

import 'dart:async';

import 'package:server_core/server_core.dart';

import 'socket_handler.dart';

/// What happens to the socket when the app goes to the background.
enum BackgroundSocketRule {
  /// Closed at once, whatever is playing: the Apple TV. A TV app in the
  /// background has no screen, so a command could only be lost there, and
  /// a Moon TV that is not in front must read as "not open" to the server.
  closeAtOnce,

  /// Closed at once unless something still needs it (background audio,
  /// SyncPlay, a cast); then checked again until it does not: the iPhone,
  /// which suspends an app with nothing playing within seconds.
  closeAtOnceUnlessNeeded,

  /// Closed after [RemoteControlSocket.idleGrace] unless something needs it:
  /// Android, unchanged from before round 10.
  closeAfterGraceUnlessNeeded,
}

/// The capabilities this app tells the server it has.
abstract final class RemoteControlCapabilities {
  /// Every general command the app acts on (SessionRepository
  /// `_handleGeneralCommandMessage`), and Play: server-tv-command's "tune
  /// the TV" is Jellyfin's remote Play (`POST /Sessions/{id}/Playing`).
  static const List<String> supportedCommands = [
    'Play',
    'DisplayMessage',
    'SetVolume',
    'Mute',
    'Unmute',
    'ToggleMute',
    'SetAudioStreamIndex',
    'SetSubtitleStreamIndex',
    'SetRepeatMode',
    'SetShuffleQueue',
    // The aerial watchdog's tuner question (TunerRequests) rides on this.
    // Saying it here is also how the server tells a television that can show
    // the question from one that cannot: only a session listing SendString
    // is ever asked to give up its tuner.
    'SendString',
  ];

  static Map<String, dynamic> body() => {
    'PlayableMediaTypes': const ['Audio', 'Video'],
    'SupportsMediaControl': true,
    'SupportedCommands': supportedCommands,
  };
}

/// Opens, closes and reopens the session socket over sign-in, sign-out and
/// the app's trips to the background, and posts the capabilities after
/// every open.
class RemoteControlSocket {
  RemoteControlSocket(
    this._socket, {
    required bool Function() stillNeeded,
    required BackgroundSocketRule Function() rule,
    this.idleGrace = const Duration(seconds: 60),
    void Function(String line)? log,
  }) : _stillNeeded = stillNeeded,
       _rule = rule,
       _log = log ?? ((_) {});

  final SocketHandler _socket;
  final bool Function() _stillNeeded;
  final BackgroundSocketRule Function() _rule;
  final void Function(String line) _log;

  /// How long Android keeps an idle socket after the app leaves, and how
  /// often a socket kept for background audio is looked at again.
  final Duration idleGrace;

  MediaServerClient? _client;
  StreamSubscription<void>? _connections;
  Timer? _idleTimer;
  bool _suspended = false;

  /// True while the socket is closed because the app is in the background
  /// (or was never opened, for a headless boot).
  bool get suspended => _suspended;

  /// Signed in to [client]: the socket opens (unless [suspended], a boot
  /// with no UI, which opens it at the first resume) and every open from now
  /// on is followed by the capabilities.
  void open(MediaServerClient client, {bool suspended = false}) {
    _cancelIdleTimer();
    _client = client;
    _connections?.cancel();
    _connections = _socket.connections.listen(
      (_) => unawaited(reportCapabilities(client)),
    );
    _suspended = suspended;
    if (!suspended) {
      _log('MTV-REMOTE socket open (sign-in)');
      _socket.connectTo(client);
    }
  }

  /// Signed out: nothing reopens it until the next [open].
  void close() {
    _cancelIdleTimer();
    _connections?.cancel();
    _connections = null;
    _client = null;
    _suspended = false;
    _socket.disconnect();
  }

  void backgrounded() {
    _cancelIdleTimer();
    if (_client == null || _suspended) return;
    switch (_rule()) {
      case BackgroundSocketRule.closeAtOnce:
        _suspend();
      case BackgroundSocketRule.closeAtOnceUnlessNeeded:
        _evaluate();
      case BackgroundSocketRule.closeAfterGraceUnlessNeeded:
        _idleTimer = Timer(idleGrace, _evaluate);
    }
  }

  void resumed() {
    _cancelIdleTimer();
    final client = _client;
    if (client == null) return;
    if (!_suspended) {
      // A socket that dropped while the app sat idle is waiting out its
      // backoff, and the user is here now, so do not make them wait for it.
      _socket.retryNow();
      return;
    }
    _suspended = false;
    _log('MTV-REMOTE socket open (foreground)');
    _socket.connectTo(client);
  }

  /// The device has a network again: a socket part way through its backoff
  /// reconnects now rather than at the end of the wait.
  void networkRegained() {
    if (_suspended || _client == null) return;
    _socket.retryNow();
  }

  void dispose() {
    _cancelIdleTimer();
    _connections?.cancel();
    _connections = null;
  }

  void _evaluate() {
    _idleTimer = null;
    if (_stillNeeded()) {
      // Looked at again later, so the socket still goes once playback or
      // casting ends while the app stays in the background.
      _idleTimer = Timer(idleGrace, _evaluate);
      return;
    }
    _suspend();
  }

  void _suspend() {
    _log('MTV-REMOTE socket closed (background)');
    _socket.disconnect();
    _suspended = true;
  }

  void _cancelIdleTimer() {
    _idleTimer?.cancel();
    _idleTimer = null;
  }

  /// Posts [RemoteControlCapabilities.body]; never throws.
  Future<void> reportCapabilities(MediaServerClient client) async {
    try {
      await client.sessionApi.reportCapabilities(
        RemoteControlCapabilities.body(),
      );
      _log('MTV-REMOTE capabilities posted');
    } catch (e) {
      _log('MTV-REMOTE capabilities post failed (${e.runtimeType})');
    }
  }
}
