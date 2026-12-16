import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:media_kit/media_kit.dart';

import '../../util/debug_output_mute.dart';
import '../../util/platform_detection.dart';

abstract class ThemeAudioPlayer {
  Future<void> setVolume(double volume);
  /// Opens [url] and starts it (at the volume last set). [loop]: play it
  /// again from the start each time it ends ("Loop theme music").
  Future<void> open(String url, {bool loop = false});
  Future<void> pause();
  Future<void> dispose();
  double get currentVolume;

  factory ThemeAudioPlayer.create() => PlatformDetection.useApplePreviewPlayer
      ? AppleTvThemeAudioPlayer()
      : MediaKitThemeAudioPlayer();
}

class MediaKitThemeAudioPlayer implements ThemeAudioPlayer {
  final Player _player = Player();

  @override
  double get currentVolume => _player.state.volume;

  @override
  Future<void> setVolume(double volume) => _player.setVolume(volume);

  @override
  Future<void> open(String url, {bool loop = false}) async {
    await _player.setPlaylistMode(loop ? PlaylistMode.loop : PlaylistMode.none);
    await _player.open(Media(url));
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> dispose() => _player.dispose();
}

class AppleTvThemeAudioPlayer implements ThemeAudioPlayer {
  AppleTvThemeAudioPlayer() {
    // The test remote's silent mode (diagnostic builds; only the test
    // remote switches it): sent 0 while it holds, its asked level after.
    if (!kReleaseMode) DebugOutputMute.addWire(_resendVolume);
  }

  static const _channel = MethodChannel('moonfin/appletv_theme_music');
  static int _nextToken = 0;

  final int _token = _nextToken++;
  double _volume = 0;

  @override
  double get currentVolume => _volume;

  Future<void> _send(String method, [Map<String, dynamic>? extra]) async {
    try {
      await _channel.invokeMethod(method, {'token': _token, ...?extra});
    } catch (_) {}
  }

  void _resendVolume() =>
      _send('setVolume', {'volume': DebugOutputMute.volume(_volume)});

  @override
  Future<void> setVolume(double volume) {
    _volume = volume;
    return _send('setVolume', {'volume': DebugOutputMute.volume(volume)});
  }

  /// The loop rides on the open: the Swift player (AppleTvThemeMusicChannel)
  /// loops only when told to. Settings audit 2026-11-21 (A1 #11): it looped
  /// always and this player's setLoop did nothing, so "Loop theme music"
  /// off still looped on every Apple device.
  @override
  Future<void> open(String url, {bool loop = false}) =>
      _send('open', {'url': url, 'loop': loop});

  @override
  Future<void> pause() => _send('stop');

  @override
  Future<void> dispose() {
    if (!kReleaseMode) DebugOutputMute.removeWire(_resendVolume);
    return _send('stop');
  }
}
