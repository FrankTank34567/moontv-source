import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../util/debug_output_mute.dart';

/// The Apple TV's second picture: a second, long-running engine instance in
/// its own platform view, beside the main one (`AppleTvSecondPictureChannel`
/// in `tvos/Runner/AppleTvPreviewChannel.swift`).
///
/// The wire is pinned in both directions by
/// `test/two_pictures/second_picture_wire_test.dart`; change a name here and
/// the Swift side together.
abstract final class SecondPictureWire {
  static const String channel = 'moonfin/appletv_second_picture';
  static const String viewType = 'moonfin/aether_second_picture';

  // Dart to native.
  static const String open = 'open';
  static const String setVolume = 'setVolume';
  static const String close = 'close';

  /// The viewer's pause and play, made in place on the small picture's
  /// engine ([SecondPictureKick]).
  static const String kick = 'kick';

  // Native to Dart.
  static const String firstFrame = 'firstFrame';
  static const String failed = 'failed';
  static const String closedByHost = 'closedByHost';

  /// The small picture's clock stopped while it was told to play (the
  /// engine's `softwareClockWedgeSuspected` rising; decoded on the box only).
  static const String stalled = 'stalled';

  /// The tag the engine's log lines carry for this picture (`pic=small`).
  static const String tag = 'small';
}

/// Something the second picture's engine said on its own.
@immutable
class SecondPictureEvent {
  const SecondPictureEvent(this.kind, {this.route, this.reason});

  /// [SecondPictureWire.firstFrame], [SecondPictureWire.failed],
  /// [SecondPictureWire.closedByHost] or [SecondPictureWire.stalled].
  final String kind;

  /// The engine's video route on the first frame (`software`, `loopback`,
  /// `remoteBypass`), or null.
  final String? route;

  /// Why, for a failure or a host close (`memory`, `ended`, `error`).
  final String? reason;

  @override
  String toString() =>
      'SecondPictureEvent($kind route=${route ?? '-'} reason=${reason ?? '-'})';
}

/// What the controller needs from the native side. The real one talks to
/// the method channel; tests hand in a fake.
abstract class SecondPictureNative {
  /// Starts (or replaces) the second picture. [volume] is 0 to 100; the
  /// small picture opens silent. Returns false when no engine could start.
  Future<bool> open({
    required String url,
    Map<String, String> headers = const {},
    double volume = 0,
  });

  Future<void> setVolume(double volume);

  /// Stops the picture and lets its engine go. Safe when nothing is open.
  Future<void> close();

  /// What the engine says on its own: first frame, failure, a close the
  /// Swift host made (memory).
  Stream<SecondPictureEvent> get events;
}

/// A native side that can give the small picture the viewer's pause and
/// play in place (2026-11-14: a picture decoded on the box whose clock stops
/// beside another player comes back from exactly that). Kept apart from
/// [SecondPictureNative] so a stand-in without it still builds; the
/// controller fetches the picture again converted instead.
abstract class SecondPictureKick {
  Future<void> kick();
}

class MethodChannelSecondPictureNative
    implements SecondPictureNative, SecondPictureKick {
  MethodChannelSecondPictureNative({MethodChannel? channel})
      : _channel =
            channel ?? const MethodChannel(SecondPictureWire.channel) {
    _channel.setMethodCallHandler(_onCall);
    // The test remote's silent mode (diagnostic builds; only the test
    // remote switches it): the small picture is sent 0 while it holds, its asked level
    // after.
    if (!kReleaseMode) {
      DebugOutputMute.addWire(() {
        final asked = _asked;
        if (asked != null) unawaited(_sendVolume(asked));
      });
    }
  }

  final MethodChannel _channel;

  /// The open picture's last asked level, for [DebugOutputMute]'s resend.
  double? _asked;
  final StreamController<SecondPictureEvent> _events =
      StreamController<SecondPictureEvent>.broadcast();

  Future<Object?> _onCall(MethodCall call) async {
    final args = call.arguments is Map ? call.arguments as Map : const {};
    switch (call.method) {
      case SecondPictureWire.firstFrame:
      case SecondPictureWire.failed:
      case SecondPictureWire.closedByHost:
      case SecondPictureWire.stalled:
        _events.add(SecondPictureEvent(
          call.method,
          route: args['route']?.toString(),
          reason: args['reason']?.toString(),
        ));
    }
    return null;
  }

  @override
  Stream<SecondPictureEvent> get events => _events.stream;

  @override
  Future<bool> open({
    required String url,
    Map<String, String> headers = const {},
    double volume = 0,
  }) async {
    _asked = volume;
    try {
      return await _channel.invokeMethod<bool>(SecondPictureWire.open, {
            'url': url,
            if (headers.isNotEmpty) 'headers': headers,
            'volume': DebugOutputMute.volume(volume),
            'tag': SecondPictureWire.tag,
          }) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<void> setVolume(double volume) {
    _asked = volume;
    return _sendVolume(volume);
  }

  Future<void> _sendVolume(double volume) async {
    try {
      await _channel.invokeMethod<void>(
        SecondPictureWire.setVolume,
        {'volume': DebugOutputMute.volume(volume)},
      );
    } on MissingPluginException {
      // No native side (a test, another platform).
    } on PlatformException {
      // Nothing open.
    }
  }

  @override
  Future<void> kick() async {
    try {
      await _channel.invokeMethod<void>(SecondPictureWire.kick);
    } on MissingPluginException {
      // No native side.
    } on PlatformException {
      // Nothing open.
    }
  }

  @override
  Future<void> close() async {
    _asked = null;
    try {
      await _channel.invokeMethod<void>(SecondPictureWire.close);
    } on MissingPluginException {
      // No native side.
    } on PlatformException {
      // Nothing open.
    }
  }
}
