/// The Dart end of the Apple TV's native probe lines.
///
/// WHY THIS EXISTS. Measured 2026-09-24 on the profile build: the native
/// `MTV-` probes (`MoonTvLog.probe` in `tvos/Runner/AppDelegate.swift`, among
/// them the tvOS 27 picture-capability probe MTV-VTSR, MTV-VTFI, MTV-MFX,
/// MTV-VOL, and MTV-MEM, MTV-CAPS, MTV-PIP, MTV-HDR) reached neither place the
/// build machine can read. `devicectl device process launch --console`
/// captured only "Launched application ... Waiting for the application to
/// terminate", and the diagnostic report, built from the [LogService] ring,
/// had none of them. Dart probes reach that ring through [mtvProbeSink]; this
/// puts the native ones through the same sink.
///
/// HOW A LINE TRAVELS. `MoonTvLog.probe` hands the line to
/// `MoonTvProbeForwarder`, which keeps the newest 200 until [start] says
/// `ready` on [channelName], then sends everything waiting, in order, as one
/// `lines` call, and each later burst the same way. [handleCall] writes each
/// line to [mtvProbeSink] with [tag] in front. Not through [mtvProbe]: the
/// native side has already written the line to the unified log and stderr,
/// and a second copy there through `debugPrint` would be counted twice by
/// anything that reads `MTV-` lines off the simulator's log.
///
/// Debug and profile builds only, on both sides. The native class and its
/// channel are compiled out of release, and [start] is only called when
/// [mtvProbes] is true (`lib/di/injection.dart`).
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'mtv_probe.dart';

class NativeProbeChannel {
  NativeProbeChannel({MethodChannel? channel, void Function(String line)? sink})
    : _channel = channel ?? const MethodChannel(channelName),
      _sink = sink;

  /// Shared with `tvos/Runner/AppDelegate.swift`
  /// (MoonTvProbeForwarder.channelName).
  static const String channelName = 'moontv/native_probe';

  /// Put in front of every native line, so a report tells a line the native
  /// layer wrote from one Dart wrote.
  static const String tag = '[native]';

  final MethodChannel _channel;

  /// Where lines go. Null means [mtvProbeSink], read at each line, so a sink
  /// set later is still used.
  final void Function(String line)? _sink;

  /// Installs the handler, then tells the native side Dart is listening, which
  /// is what releases the lines it has been holding since launch. Must run
  /// after [mtvProbeSink] is set, or the held lines have nowhere to go.
  ///
  /// Never throws. A missing native side (a host with no such channel) is a
  /// [MissingPluginException] and is ignored.
  Future<void> start() async {
    _channel.setMethodCallHandler(handleCall);
    try {
      await _channel.invokeMethod<void>('ready');
    } catch (_) {
      // Nothing to read from; a probe route must never become a failure.
    }
  }

  /// The native side's calls. Public for tests.
  @visibleForTesting
  Future<void> handleCall(MethodCall call) async {
    if (call.method != 'lines') return;
    final args = call.arguments;
    if (args is! Map) return;
    final dropped = args['dropped'];
    if (dropped is int && dropped > 0) {
      _write(
        'MTV-PROBEFWD dropped=$dropped oldest native lines '
        '(more than the native buffer holds were waiting)',
      );
    }
    final lines = args['lines'];
    if (lines is! List) return;
    for (final line in lines) {
      if (line is String && line.isNotEmpty) _write(line);
    }
  }

  void _write(String line) {
    final sink = _sink ?? mtvProbeSink;
    if (sink == null) return;
    try {
      sink('$tag $line');
    } catch (_) {
      // A probe must never become a failure of its own.
    }
  }
}
