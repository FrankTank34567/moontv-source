import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../ui/widgets/adaptive/still_frame_backed.dart';
import '../util/mtv_probe.dart';

/// One frame of the paused picture, as a Flutter texture.
///
/// The Dart half of `AppleTvStillFrameChannel` (tvos/Runner/Playback). The
/// picture on Apple TV is the `moonfin/aether_video` platform view, which a
/// Flutter backdrop filter cannot sample, so glass over the paused picture
/// had to stay sheen (.spec/LIQUID-GLASS-2026-09-26.md D1). the owner chose to hand
/// the paused frame to Flutter as an image instead: the native side captures
/// it once into a texture, [StillFrameLayer] draws that texture full screen
/// over the platform view, and every pane above it (a panel that opens over
/// the paused programme, the pause card, the top menu) has a real backdrop.
///
/// Lifetime: a host asks [capture] once its playback has paused, and asks
/// [release] when it plays again, seeks, scans or goes away. The native side
/// may let the frame go on its own under a memory warning; [current] then
/// goes null and the layer draws nothing, leaving the platform view's paused
/// frame showing underneath (nothing goes black; the glass above drops back
/// to sheen through [StillFrameBacked]).
class StillFrame {
  const StillFrame({
    required this.textureId,
    required this.width,
    required this.height,
    required this.source,
  });

  final int textureId;
  final int width;
  final int height;

  /// Which native source answered: `output`, `snapshot` or `cache`. For the
  /// log; the television decides which of the three works on which route.
  final String source;

  double get aspectRatio => height == 0 ? 16 / 9 : width / height;

  @override
  String toString() => 'StillFrame($textureId ${width}x$height $source)';
}

/// The wire to the native side, replaceable in tests.
abstract class StillFrameChannel {
  /// Asks for the current frame. Null when the native side had nothing.
  Future<Map<Object?, Object?>?> capture();

  /// Tells the native side the frame is no longer drawn.
  Future<void> release();

  /// Called when the native side let the frame go on its own.
  void setReleasedHandler(void Function(String reason)? handler);
}

/// The real wire: `moonfin/appletv_still_frame`, both directions.
class MethodStillFrameChannel implements StillFrameChannel {
  MethodStillFrameChannel([this._channel = const MethodChannel(channelName)]) {
    _channel.setMethodCallHandler(_onNativeCall);
  }

  static const String channelName = 'moonfin/appletv_still_frame';

  final MethodChannel _channel;
  void Function(String reason)? _released;

  @override
  Future<Map<Object?, Object?>?> capture() =>
      _channel.invokeMethod<Map<Object?, Object?>>('capture');

  @override
  Future<void> release() => _channel.invokeMethod<void>('release');

  @override
  void setReleasedHandler(void Function(String reason)? handler) {
    _released = handler;
  }

  Future<Object?> _onNativeCall(MethodCall call) async {
    if (call.method == 'released') {
      final args = call.arguments;
      final reason =
          args is Map ? (args['reason']?.toString() ?? 'native') : 'native';
      _released?.call(reason);
    }
    return null;
  }
}

/// The paused picture's still frame for the hosts: capture, release, and
/// [current] to draw. Registered in GetIt on Apple TV (playback module); the
/// hosts look it up and go without on any other platform.
class AppleTvStillFrame {
  AppleTvStillFrame({StillFrameChannel? channel})
      : _channel = channel ?? MethodStillFrameChannel() {
    _channel.setReleasedHandler(_onNativeReleased);
  }

  final StillFrameChannel _channel;

  /// The frame to draw, or null.
  final ValueNotifier<StillFrame?> current = ValueNotifier<StillFrame?>(null);

  /// Counts captures, so a release that lands while a capture is out with
  /// the native side discards that capture's answer instead of resurrecting
  /// a frame the host has already let go.
  int _generation = 0;
  Future<StillFrame?>? _inFlight;

  /// Captures the frame the picture is showing now. One capture at a time: a
  /// second call while one is out joins it. Null when nothing could be
  /// captured; the host then draws nothing and the platform view stands.
  Future<StillFrame?> capture() {
    final pending = _inFlight;
    if (pending != null) return pending;
    final generation = ++_generation;
    final future = _capture(generation);
    _inFlight = future;
    return future.whenComplete(() {
      if (identical(_inFlight, future)) _inFlight = null;
    });
  }

  Future<StillFrame?> _capture(int generation) async {
    Map<Object?, Object?>? answer;
    try {
      answer = await _channel.capture();
    } catch (error) {
      mtvProbe('MTV-STILL capture threw $error');
      answer = null;
    }
    if (generation != _generation) {
      // Released while this was out: the native side has dropped or will
      // drop the frame this describes, so it must not go on screen.
      return null;
    }
    final frame = _parse(answer);
    current.value = frame;
    return frame;
  }

  /// Lets the frame go. Idempotent.
  Future<void> release({String reason = 'host'}) async {
    _generation++;
    final had = current.value != null;
    current.value = null;
    if (had) mtvProbe('MTV-STILL dart released reason=$reason');
    try {
      await _channel.release();
    } catch (_) {
      // The native side is the one holding the bytes; if it cannot be told,
      // its own memory warning path still frees them.
    }
  }

  void _onNativeReleased(String reason) {
    _generation++;
    if (current.value == null) return;
    mtvProbe('MTV-STILL dart dropped by native reason=$reason');
    current.value = null;
  }

  static StillFrame? _parse(Map<Object?, Object?>? answer) {
    if (answer == null) return null;
    final id = answer['textureId'];
    final width = answer['width'];
    final height = answer['height'];
    if (id is! int || width is! int || height is! int) return null;
    if (id < 0 || width <= 0 || height <= 0) return null;
    return StillFrame(
      textureId: id,
      width: width,
      height: height,
      source: answer['source']?.toString() ?? '-',
    );
  }

  void dispose() {
    _channel.setReleasedHandler(null);
    current.dispose();
  }
}

/// Draws [frame] full screen over the video platform view: the picture
/// fitted inside a black ground, the same `fit` zoom the platform view is
/// created with. Draws nothing for a null frame. Reports itself to
/// [StillFrameBacked] while a frame is in the tree.
class StillFrameLayer extends StatefulWidget {
  const StillFrameLayer({super.key, required this.frame});

  final StillFrame? frame;

  @override
  State<StillFrameLayer> createState() => _StillFrameLayerState();
}

class _StillFrameLayerState extends State<StillFrameLayer> {
  bool _reportedBacked = false;

  @override
  void initState() {
    super.initState();
    _report();
  }

  @override
  void didUpdateWidget(StillFrameLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    _report();
  }

  void _report() {
    final backed = widget.frame != null;
    if (backed == _reportedBacked) return;
    _reportedBacked = backed;
    StillFrameBacked.value.value = backed;
  }

  @override
  void dispose() {
    if (_reportedBacked) StillFrameBacked.value.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final frame = widget.frame;
    if (frame == null) return const SizedBox.shrink();
    return ColoredBox(
      color: const Color(0xFF000000),
      child: Center(
        child: AspectRatio(
          aspectRatio: frame.aspectRatio,
          child: Texture(textureId: frame.textureId),
        ),
      ),
    );
  }
}
