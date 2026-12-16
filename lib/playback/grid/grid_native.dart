import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../util/debug_output_mute.dart';

/// The grid's native side: ONE platform view hosting a render view per grid
/// picture, each its own engine, laid out at the frames Dart sends
/// (`AppleTvGridChannel` in `tvos/Runner/AppleTvPreviewChannel.swift`;
/// design 10.2). One view rather than one Flutter platform view per tile:
/// Flutter composites an overlay layer for widgets drawn over platform
/// views, and labels over N views is its worst case.
///
/// The view is a Flutter platform view, so it sits UNDER the app's own UI
/// (the guide, the menus, the panels). Phase 0's diagnostic slots were drawn
/// straight into the window and covered the guide (finding 2).
///
/// The wire is pinned in both directions by `test/playback/grid/
/// grid_wire_test.dart`; change a name here and the Swift side together.
abstract final class GridWire {
  static const String channel = 'moonfin/appletv_grid';
  static const String viewType = 'moonfin/aether_grid';

  // Dart to native.
  static const String open = 'open';
  static const String setVolume = 'setVolume';
  static const String setFrames = 'setFrames';
  static const String animateFrames = 'animateFrames';
  static const String close = 'close';
  static const String closeAll = 'closeAll';
  static const String standardRange = 'standardRange';
  static const String highlight = 'highlight';
  static const String adoptSmall = 'adoptSmall';

  // Native to Dart.
  static const String firstFrame = 'firstFrame';
  static const String failed = 'failed';

  /// A picture decoded on the box whose clock stopped for 3 s (the engine's
  /// `softwareClockWedgeSuspected`): picture and sound frozen together.
  static const String stalled = 'stalled';

  /// The engine tag of grid picture [slot] (`pic=g2`), as Phase 0's.
  static String tag(int slot) => 'g$slot';
}

/// Something one grid picture's engine said on its own.
@immutable
class GridNativeEvent {
  const GridNativeEvent(this.kind, this.slot, {this.route, this.reason});

  /// [GridWire.firstFrame], [GridWire.failed] or [GridWire.stalled].
  final String kind;
  final int slot;

  /// The engine's video route on the first frame (`software`, `loopback`,
  /// `remoteBypass`).
  final String? route;

  /// Why, for a failure (`error`, `ended`, `load`, `engine`).
  final String? reason;

  @override
  String toString() =>
      'GridNativeEvent($kind g$slot route=${route ?? '-'} reason=${reason ?? '-'})';
}

/// What [GridNative.adoptSmallPicture] answers when the small picture's
/// engine now draws in a grid tile: whether it has a frame up already, and
/// its route.
@immutable
class GridAdoption {
  const GridAdoption({required this.firstFrame, this.route});

  final bool firstFrame;
  final String? route;
}

abstract class GridNative {
  /// Starts (or replaces) grid picture [slot]. Silent unless [volume] says
  /// otherwise (0 to 100). False when no engine could start.
  ///
  /// [liveStartupCushionSeconds] is the channel's startup cushion
  /// (GuideChannel.liveStartupCushionSeconds: CALM! TV's 8 s, null for every
  /// other channel), the same value the full-screen live payload carries.
  /// Round 10: without it a slot took the engine's 3 x TARGETDURATION
  /// holdback and 30 s gate timeout on CALM! (2026-10-31 grid run).
  Future<bool> open({
    required int slot,
    required String url,
    Map<String, String> headers = const {},
    double volume = 0,
    int lowres = 0,
    double? liveStartupCushionSeconds,
  });

  Future<void> setVolume(int slot, double volume);

  /// Where each grid picture is drawn, in the grid view's points (the whole
  /// screen), at once. A slot left out is hidden, not stopped.
  Future<void> setFrames(Map<int, Rect> frames);

  /// The same, as one motion (the owner 2026-11-01, every layout change smooth):
  /// each tile named moves from where it is to its frame over [duration],
  /// ease in and out, on its own layer; a tile not named fades out and is
  /// hidden; a tile not shown before fades in at its frame. [crossfade]
  /// (Reduce Motion): no motion, the tiles take their frames at once and
  /// only the fades remain. Completes when the motion has ended (at once
  /// when nothing moves), so a swap under a grown tile can wait for it.
  Future<void> animateFrames(
    Map<int, Rect> frames, {
    required Duration duration,
    required bool crossfade,
  });

  /// The 2 -> 3 handover without a re-open (round 12): the small picture's
  /// RUNNING engine (moonfin/appletv_second_picture) becomes grid picture
  /// [slot]'s, drawn at [frame] (where the small picture is on screen, so
  /// nothing moves until the grid's own motion takes it to its square;
  /// null: hidden until the next motion fades it in). Its decode, buffer and
  /// stream go on untouched; no second reader ever asks the server for the
  /// stream. Null when the small picture had no engine to give (then it is
  /// opened the usual way).
  Future<GridAdoption?> adoptSmallPicture({required int slot, Rect? frame});

  /// Stops grid picture [slot] and lets its engine go.
  Future<void> close(int slot);

  Future<void> closeAll();

  /// While two or more pictures are up the television stays in standard
  /// range (decision 7); false gives the big picture its own range back.
  Future<void> setStandardRange(bool on);

  /// The highlighted grid picture is lifted (the tvOS focus effect: a
  /// little larger, above its neighbours, with a shadow); null lifts none.
  Future<void> setHighlight(int? slot);

  Stream<GridNativeEvent> get events;
}

class MethodChannelGridNative implements GridNative {
  MethodChannelGridNative({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel(GridWire.channel) {
    _channel.setMethodCallHandler(_onCall);
    // The test remote's silent mode (diagnostic builds; only the test
    // remote switches it): each tile is sent 0 while it holds, its asked level after.
    if (!kReleaseMode) DebugOutputMute.addWire(_resendVolumes);
  }

  final MethodChannel _channel;

  /// Each open tile's last asked level, for [DebugOutputMute]'s resend.
  final Map<int, double> _asked = <int, double>{};

  void _resendVolumes() {
    for (final e in Map<int, double>.of(_asked).entries) {
      unawaited(_invoke<void>(GridWire.setVolume, {
        'slot': e.key,
        'volume': DebugOutputMute.volume(e.value),
      }));
    }
  }
  final StreamController<GridNativeEvent> _events =
      StreamController<GridNativeEvent>.broadcast();

  Future<Object?> _onCall(MethodCall call) async {
    final args = call.arguments is Map ? call.arguments as Map : const {};
    final slot = (args['slot'] as num?)?.toInt();
    if (slot == null) return null;
    switch (call.method) {
      case GridWire.firstFrame:
      case GridWire.failed:
      case GridWire.stalled:
        _events.add(GridNativeEvent(
          call.method,
          slot,
          route: args['route']?.toString(),
          reason: args['reason']?.toString(),
        ));
    }
    return null;
  }

  @override
  Stream<GridNativeEvent> get events => _events.stream;

  Future<T?> _invoke<T>(String method, [Object? args]) async {
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  @override
  Future<bool> open({
    required int slot,
    required String url,
    Map<String, String> headers = const {},
    double volume = 0,
    int lowres = 0,
    double? liveStartupCushionSeconds,
  }) async {
    _asked[slot] = volume;
    return await _invoke<bool>(GridWire.open, {
          'slot': slot,
          'url': url,
          if (headers.isNotEmpty) 'headers': headers,
          'volume': DebugOutputMute.volume(volume),
          'lowres': lowres,
          'tag': GridWire.tag(slot),
          'liveStartupCushionSeconds': ?liveStartupCushionSeconds,
        }) ??
        false;
  }

  @override
  Future<void> setVolume(int slot, double volume) {
    _asked[slot] = volume;
    return _invoke<void>(GridWire.setVolume, {
      'slot': slot,
      'volume': DebugOutputMute.volume(volume),
    });
  }

  @override
  Future<void> setFrames(Map<int, Rect> frames) =>
      _invoke<void>(GridWire.setFrames, {
        'frames': {
          for (final e in frames.entries)
            '${e.key}': [e.value.left, e.value.top, e.value.width, e.value.height],
        },
      });

  @override
  Future<void> animateFrames(
    Map<int, Rect> frames, {
    required Duration duration,
    required bool crossfade,
  }) =>
      _invoke<void>(GridWire.animateFrames, {
        'frames': {
          for (final e in frames.entries)
            '${e.key}': [e.value.left, e.value.top, e.value.width, e.value.height],
        },
        'durationMs': duration.inMilliseconds,
        'crossfade': crossfade,
      });

  @override
  Future<GridAdoption?> adoptSmallPicture({required int slot, Rect? frame}) async {
    final got = await _invoke<Object?>(GridWire.adoptSmall, {
      'slot': slot,
      'tag': GridWire.tag(slot),
      if (frame != null) 'frame': [frame.left, frame.top, frame.width, frame.height],
    });
    if (got is! Map) return null;
    return GridAdoption(
      firstFrame: got['firstFrame'] == true,
      route: got['route']?.toString(),
    );
  }

  @override
  Future<void> close(int slot) {
    _asked.remove(slot);
    return _invoke<void>(GridWire.close, {'slot': slot});
  }

  @override
  Future<void> closeAll() {
    _asked.clear();
    return _invoke<void>(GridWire.closeAll);
  }

  @override
  Future<void> setStandardRange(bool on) =>
      _invoke<void>(GridWire.standardRange, {'on': on});

  @override
  Future<void> setHighlight(int? slot) =>
      _invoke<void>(GridWire.highlight, {'slot': slot ?? 0});
}
