/// Jellyfin's remote Stop, Pause and Unpause for the player that is on screen
/// (round 12, 2026-11-01).
///
/// THE FAULT. The session socket's Playstate commands went straight to
/// `PlaybackManager` (`SessionRepository._handlePlaystateMessage`). On the
/// Apple TV's live player a remote Stop answered 204 and nothing happened
/// (round 11's TV proof and round 12's, KAAA): the manager stopped, but the
/// live host is the one that owns the screen, the tuner and the way out, and
/// it carried on. So nobody (the dashboard, a household member's phone, a TV
/// proof) could stop the TV cleanly from afar.
///
/// THE FIX. The player on screen registers here and is asked first: Stop
/// leaves the player the way the viewer would (the live host releases its
/// tuner and goes Home; the phone players leave as Back does), Pause and
/// Unpause are the viewer's own pause. With no player registered the manager
/// is told, as before.
library;

import 'dart:async';

/// The remote commands a player host answers.
enum RemotePlaybackCommand { stop, pause, unpause, playPause }

/// A player host's answer: true when it acted on [command].
typedef RemotePlaybackHandler = Future<bool> Function(
    RemotePlaybackCommand command);

abstract final class RemotePlaybackCommands {
  static final List<RemotePlaybackHandler> _handlers = <RemotePlaybackHandler>[];

  /// The player now on screen; the newest one registered is asked first.
  static void register(RemotePlaybackHandler handler) {
    _handlers
      ..remove(handler)
      ..add(handler);
  }

  static void unregister(RemotePlaybackHandler handler) =>
      _handlers.remove(handler);

  /// Jellyfin's Playstate command name, or null for one a host does not take.
  static RemotePlaybackCommand? parse(String command) =>
      switch (command.toLowerCase()) {
        'stop' => RemotePlaybackCommand.stop,
        'pause' => RemotePlaybackCommand.pause,
        'unpause' => RemotePlaybackCommand.unpause,
        'playpause' => RemotePlaybackCommand.playPause,
        _ => null,
      };

  /// Asks the players on screen, newest first; true when one acted.
  static Future<bool> dispatch(RemotePlaybackCommand command) async {
    for (final handler in _handlers.reversed.toList()) {
      try {
        if (await handler(command)) return true;
      } catch (_) {
        // A host that throws has not acted; the next one, or the manager, does.
      }
    }
    return false;
  }

  static void debugReset() => _handlers.clear();
}
