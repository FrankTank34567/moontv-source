import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../util/mtv_probe.dart';

/// Whether the Apple TV's sound is at nothing, as the box reports it.
///
/// The native end is `MoonTvSystemMuteChannel`
/// (`tvos/Runner/Playback/SystemMuteChannel.swift`), which watches
/// `AVAudioSession.outputVolume`, the only system-wide sound level tvOS lets
/// an app read (mute APIs such as `AVAudioSession.outputMuted` are
/// unavailable on tvOS; the Swift file lists what was checked). Muted means
/// that level is 0, which is how Apple's own Show When Muted defines it:
/// "when volume is muted or turned all the way down".
///
/// NOT YET SEEN ON THE TELEVISION: whether muting the TV from the Siri Remote
/// or the iPhone remote (HDMI-CEC) moves that level at all. Until a test on
/// the box shows an `MTV-MUTE muted=1` line, [muted] may simply never become
/// true there, and "Subtitles when muted" then does nothing.
///
/// Anything other than an Apple TV has no native end: [start] swallows the
/// missing channel and [muted] stays false.
class SystemMute {
  SystemMute({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(channelName);

  /// The app's one instance; the two player hosts listen to it.
  static final SystemMute instance = SystemMute();

  /// Shared with `MoonTvSystemMuteChannel.channelName`.
  static const String channelName = 'moontv/system_mute';

  final MethodChannel _channel;
  bool _started = false;

  /// True while the box's sound is at nothing.
  final ValueNotifier<bool> muted = ValueNotifier<bool>(false);

  /// Listens for changes and asks for the level now. Safe to call more than
  /// once; only the first does anything. Never throws.
  Future<void> start() async {
    if (_started) return;
    _started = true;
    _channel.setMethodCallHandler(handleCall);
    try {
      final state = await _channel.invokeMethod<Object?>('state');
      _apply(state, 'state');
    } catch (_) {
      // No native end (tests, other platforms): stays unmuted.
    }
  }

  /// The native side's calls. Public for tests.
  @visibleForTesting
  Future<void> handleCall(MethodCall call) async {
    if (call.method != 'changed') return;
    _apply(call.arguments, 'changed');
  }

  void _apply(Object? state, String how) {
    if (state is! Map) return;
    final value = state['muted'];
    if (value is! bool) return;
    final volume = state['volume'];
    mtvProbe(
      'MTV-MUTE dart muted=${value ? 1 : 0} via=$how '
      'value=${volume is num ? volume.toStringAsFixed(3) : '-'}',
    );
    muted.value = value;
  }

  /// Puts [muted] back to false and forgets [start], between tests.
  @visibleForTesting
  void debugReset() {
    _started = false;
    muted.value = false;
  }
}
