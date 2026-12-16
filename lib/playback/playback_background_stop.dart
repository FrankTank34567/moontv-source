import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';

/// The app's last word to the server when Apple TV puts it in the
/// background: the current session's Stopped, and with it the live stream
/// behind a channel.
///
/// WHY. tvOS suspends a backgrounded app within seconds and may end it later
/// without another word. Until this existed the app paused and said nothing,
/// so the server kept the session "playing" until its idle sweep and held the
/// live stream open (2026-09-24: a CALM! TV stream copied to disk for five
/// hours). A stop that goes out now is exact; the pending stop the service
/// keeps (sent on the next launch) is the fallback when this one cannot.
///
/// HOW. The native scene delegate (`tvos/Runner/SceneDelegate.swift`,
/// `PlaybackLastGasp`) opens a `UIApplication.beginBackgroundTask` window in
/// `sceneDidEnterBackground` and calls [finalStopMethod] on [channelName]. The
/// answer is whether a stop was sent; the native side ends the task on the
/// answer or after its own limit, whichever comes first.
///
/// NOT when playback carries on in the background by design: Picture in
/// Picture (the corner window keeps playing the same session), music and
/// audiobooks (the background audio mode keeps them playing), or a cast
/// session. Those are the same exemptions `App._maybePausePlaybackForBackground`
/// makes before it pauses anything.
///
/// Back on screen, the session is picked up again when it can be
/// ([PlaybackManager.resumeReportingAfterBackground]).
class PlaybackBackgroundStop with WidgetsBindingObserver {
  PlaybackBackgroundStop({
    required PlaybackManager manager,
    required PlaybackArbiter arbiter,
    bool Function()? castActive,
    MethodChannel? channel,
    this.answerWithin = const Duration(seconds: 6),
  }) : _manager = manager,
       _arbiter = arbiter,
       _castActive = castActive ?? _never,
       _channel = channel ?? const MethodChannel(channelName);

  /// Shared with `PlaybackLastGasp.Wire` in `tvos/Runner/SceneDelegate.swift`.
  static const String channelName = 'moontv/playback_background';
  static const String finalStopMethod = 'finalStop';

  /// How long the stop may take before the answer is "not sent". Shorter than
  /// the native side's wait (8 s), so the native task ends on an answer.
  final Duration answerWithin;

  final PlaybackManager _manager;
  final PlaybackArbiter _arbiter;
  final bool Function() _castActive;
  final MethodChannel _channel;
  bool _attached = false;

  static bool _never() => false;

  void attach() {
    if (_attached) return;
    _attached = true;
    _channel.setMethodCallHandler(_handle);
    WidgetsBinding.instance.addObserver(this);
  }

  void detach() {
    if (!_attached) return;
    _attached = false;
    _channel.setMethodCallHandler(null);
    WidgetsBinding.instance.removeObserver(this);
  }

  Future<Object?> _handle(MethodCall call) async {
    if (call.method == finalStopMethod) return finalStop();
    throw MissingPluginException('No handler for ${call.method}');
  }

  /// Sends the current session's stop unless something is meant to keep
  /// playing. True when a stop went out and was answered.
  Future<bool> finalStop() async {
    if (_arbiter.pipActive) return false;
    if (_castActive()) return false;
    final item = _manager.queueService.currentItem;
    if (item == null || _isAudio(item)) return false;
    try {
      return await _manager.reportStopForBackground().timeout(
        answerWithin,
        onTimeout: () => false,
      );
    } catch (_) {
      return false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(
        _manager.resumeReportingAfterBackground().catchError((_) => false),
      );
    }
  }

  bool _isAudio(dynamic item) {
    if (item is AggregatedItem) return item.isAudioLike;
    Map? meta;
    if (item is Map) {
      meta = item;
    } else if (item is String) {
      meta = _manager.currentOfflineMetadata;
    }
    if (meta == null) return false;
    final type = meta['Type']?.toString();
    final mediaType = meta['MediaType']?.toString();
    return type == 'Audio' || type == 'AudioBook' || mediaType == 'Audio';
  }
}
