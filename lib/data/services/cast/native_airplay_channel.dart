import 'package:flutter/services.dart';
import '../../../util/platform_detection.dart';

class NativeAirPlayChannel {
  static const _channel = MethodChannel('com.moonfin/native_cast');
  static const _events = EventChannel('com.moonfin/native_airplay_events');
  static Stream<Map<String, dynamic>>? _cachedEventStream;

  const NativeAirPlayChannel();

  static bool get _supported => PlatformDetection.isIOS;

  Future<void> pauseAirPlay() async {
    if (!_supported) {
      return;
    }
    await _channel.invokeMethod<void>('pauseAirPlay');
  }

  Future<void> playAirPlay() async {
    if (!_supported) {
      return;
    }
    await _channel.invokeMethod<void>('playAirPlay');
  }

  Future<void> seekAirPlay({required int positionTicks}) async {
    if (!_supported) {
      return;
    }
    await _channel.invokeMethod<void>('seekAirPlay', {'positionTicks': positionTicks});
  }

  Future<void> stopAirPlay() async {
    if (!_supported) {
      return;
    }
    await _channel.invokeMethod<void>('stopAirPlay');
  }

  /// [subtitle] and [description] are what the phone's player shows under
  /// the title while the Apple TV plays (airplay_now_playing.dart).
  Future<void> loadAirPlay({
    required String url,
    String? title,
    String? subtitle,
    String? description,
    int positionTicks = 0,
  }) async {
    if (!_supported) {
      return;
    }
    await _channel.invokeMethod<void>('loadAirPlay', {
      'url': url,
      'title': ?title,
      'subtitle': ?subtitle,
      'description': ?description,
      'positionTicks': positionTicks,
    });
  }

  /// The picture for the hand-off in play: the image bytes (JPEG or PNG),
  /// fetched by the app itself, given to the phone's player and Now Playing.
  /// A late arrival after the hand-off ended is dropped on the native side.
  Future<void> setAirPlayArtwork(Uint8List bytes) async {
    if (!_supported) {
      return;
    }
    try {
      await _channel.invokeMethod<void>('setAirPlayArtwork', {'bytes': bytes});
    } catch (_) {
      // An older native side without the method: the words still show.
    }
  }

  Future<void> updateAirPlayPlaybackState({
    required bool isPlaying,
    required bool isBuffering,
    required int positionTicks,
  }) async {
    if (!_supported) {
      return;
    }
    await _channel.invokeMethod<void>('updateAirPlayPlaybackState', {
      'isPlaying': isPlaying,
      'isBuffering': isBuffering,
      'positionTicks': positionTicks,
    });
  }

  Stream<Map<String, dynamic>> airPlayEventStream() {
    if (!_supported) {
      return const Stream<Map<String, dynamic>>.empty();
    }
    return _cachedEventStream ??= _events.receiveBroadcastStream().map((event) {
      if (event is Map) {
        return event.cast<String, dynamic>();
      }
      return <String, dynamic>{};
    }).where((event) => event.isNotEmpty);
  }
}
