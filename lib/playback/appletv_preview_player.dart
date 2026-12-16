import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../util/debug_output_mute.dart';

/// Inline preview player for Apple TV backed by a native AVPlayer rendering
/// into a Flutter texture, so previews composite inside the Flutter UI
/// (media bar trailers, episode focus previews) without presenting the
/// full-screen native player.
class AppleTvPreviewPlayer {
  AppleTvPreviewPlayer() : _playerId = _nextPlayerId++ {
    // The test remote's silent mode (diagnostic builds; only the test
    // remote switches it): sent 0 while it holds, its asked level after.
    if (!kReleaseMode) DebugOutputMute.addWire(_resendVolume);
  }

  static const _control = MethodChannel('moonfin/appletv_preview');
  static const _events = EventChannel('moonfin/appletv_preview_events');
  static Stream<Map<String, dynamic>>? _sharedEvents;
  static int _nextPlayerId = 1;

  final int _playerId;

  /// The id the native side logs this player by (`MTV-PIP ... id=`).
  int get playerId => _playerId;
  int? textureId;
  final ValueNotifier<int?> textureIdListenable = ValueNotifier<int?>(null);
  bool _disposed = false;

  /// The last asked level, for [DebugOutputMute]'s resend.
  double? _asked;

  void _resendVolume() {
    final asked = _asked;
    if (asked != null) unawaited(_sendVolume(asked));
  }

  static Stream<Map<String, dynamic>> get _eventStream {
    return _sharedEvents ??= _events
        .receiveBroadcastStream()
        .where((event) => event is Map)
        .map((event) => (event as Map).cast<String, dynamic>())
        .asBroadcastStream();
  }

  Stream<void> get completedStream => _eventStream
      .where(
        (e) => e['playerId'] == _playerId && e['event'] == 'completed',
      )
      .map((_) {});

  Stream<void> get errorStream => _eventStream
      .where((e) => e['playerId'] == _playerId && e['event'] == 'error')
      .map((_) {});

  /// The player's fault with what the native side knows of it
  /// (`failedToEnd CoreMediaErrorDomain -12938`, or null for a failed open).
  Stream<AppleTvPreviewFault> get faultStream => _eventStream
      .where((e) => e['playerId'] == _playerId && e['event'] == 'error')
      .map(AppleTvPreviewFault.fromEvent);

  /// What the player is doing: `playing`, `waiting` (for data), `paused`,
  /// or `stalled` (its buffer ran dry), with the position it is at.
  Stream<AppleTvPreviewState> get stateStream => _eventStream
      .where((e) => e['playerId'] == _playerId && e['event'] == 'state')
      .map(AppleTvPreviewState.fromEvent);

  Future<void> open(
    String url, {
    Map<String, String>? headers,
    double volume = 0,
    bool live = false,
  }) async {
    if (_disposed) return;
    _asked = volume;
    final result = await _control.invokeMethod<Map<dynamic, dynamic>>('open', {
      'playerId': _playerId,
      'url': url,
      if (headers != null && headers.isNotEmpty) 'headers': headers,
      'volume': DebugOutputMute.volume(volume),
      if (live) 'live': true,
    });
    textureId = (result?['textureId'] as num?)?.toInt();
    if (textureId == null) {
      throw PlatformException(code: 'open_failed');
    }
    if (!_disposed) {
      textureIdListenable.value = textureId;
    }
  }

  /// Opens [url] and, when [at] is past the start, seeks there before
  /// anything plays; the caller resumes. A stream whose start point cannot
  /// ride on its URL (Jellyfin's HLS refuses `StartTimeTicks` on every
  /// segment) starts this way: CALM!'s crossfade picture and the Home row
  /// preview both do.
  Future<void> openAt(
    String url,
    Duration at, {
    Map<String, String>? headers,
    double volume = 0,
  }) async {
    await open(url, headers: headers, volume: volume);
    if (at > Duration.zero) await seek(at);
  }

  Future<void> resume() => _invoke('resume');

  Future<void> pause() => _invoke('pause');

  Future<void> stop() => _invoke('stop');

  Future<void> seek(Duration position) async {
    if (_disposed) return;
    try {
      await _control.invokeMethod<void>('seek', {
        'playerId': _playerId,
        'seconds': position.inMilliseconds / 1000.0,
      });
    } catch (_) {}
  }

  Future<void> setVolume(double volume) {
    _asked = volume;
    return _sendVolume(volume);
  }

  Future<void> _sendVolume(double volume) async {
    if (_disposed) return;
    try {
      await _control.invokeMethod<void>('setVolume', {
        'playerId': _playerId,
        'volume': DebugOutputMute.volume(volume),
      });
    } catch (_) {}
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    if (!kReleaseMode) DebugOutputMute.removeWire(_resendVolume);
    textureId = null;
    textureIdListenable.value = null;
    textureIdListenable.dispose();
    try {
      await _control.invokeMethod<void>('dispose', {'playerId': _playerId});
    } catch (_) {}
  }

  Future<void> _invoke(String method) async {
    if (_disposed) return;
    try {
      await _control.invokeMethod<void>(method, {'playerId': _playerId});
    } catch (_) {}
  }
}

Duration? _position(Object? seconds) {
  if (seconds is! num || seconds < 0 || !seconds.isFinite) return null;
  return Duration(milliseconds: (seconds * 1000).round());
}

/// One `state` event from the native preview player.
@immutable
class AppleTvPreviewState {
  const AppleTvPreviewState(this.state, {this.position, this.reason});

  factory AppleTvPreviewState.fromEvent(Map<String, dynamic> e) =>
      AppleTvPreviewState(
        e['state']?.toString() ?? 'unknown',
        position: _position(e['position']),
        reason: e['reason']?.toString(),
      );

  /// `playing`, `waiting`, `paused` or `stalled`.
  final String state;
  final Duration? position;

  /// AVPlayer's reasonForWaitingToPlay while waiting, else `-`.
  final String? reason;

  bool get isPlaying => state == 'playing';
}

/// One `error` event from the native preview player.
@immutable
class AppleTvPreviewFault {
  const AppleTvPreviewFault({this.reason, this.position});

  factory AppleTvPreviewFault.fromEvent(Map<String, dynamic> e) =>
      AppleTvPreviewFault(
        reason: e['reason']?.toString(),
        position: _position(e['position']),
      );

  final String? reason;
  final Duration? position;
}
