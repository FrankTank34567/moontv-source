import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../util/mtv_probe.dart';

/// The guide's corner preview of a highlighted channel on Apple TV: a second,
/// muted engine instance rendering into the `moonfin/aether_preview` platform
/// view, playing IN ADDITION to the channel behind the guide.
///
/// Why not [AppleTvPreviewPlayer]: that is a bare AVPlayer texture, which
/// cannot decode the antenna's MPEG-2 transport stream and cannot start a
/// freshly spawned HLS transcode (both measured 2026-09-12). The engine can,
/// from the same direct-play URL the main picture uses.
///
/// Contract with the guide: while [activeChannelId] is non-null, draw
/// `IgnorePointer(child: UiKitView(viewType: 'moonfin/aether_preview'))` in
/// the corner box; otherwise the placeholder. The stream must come through
/// `LiveStreamLease` with purpose guidePreview and be resolved with direct
/// play and direct stream ENABLED (the engine wants the raw transport stream,
/// not a transcode), then handed here; release the lease after [close].
class AppleTvLivePreview {
  AppleTvLivePreview._();

  static const _control = MethodChannel('moonfin/appletv_live_preview');

  /// Id of the channel currently previewing, or null.
  static final ValueNotifier<String?> activeChannelId =
      ValueNotifier<String?>(null);

  /// Bumped by every [open] and [close]. An open whose reply lands after a
  /// later open or close is superseded: the surface belongs to whatever came
  /// after it, and its reply says nothing about what is playing now
  /// (audit LT-4).
  static int _generation = 0;

  /// Opens whose native reply has not landed yet. The native side starts the
  /// engine BEFORE it answers (`AppleTvLivePreviewChannel.handle`, "open"),
  /// so a [close] in that window has to reach it; [activeChannelId] alone
  /// cannot say so, because it is only set from the reply.
  static int _opensInFlight = 0;

  /// Asks whoever owns the preview to stop it, with a short [reason] for the
  /// log (`playback`, `host:<why>`).
  ///
  /// WHY A REQUEST AND NOT [close]. The preview's stream is a tuner held
  /// through `LiveStreamLease`, and only its owner (the unified live TV host)
  /// holds that lease. Closing the engine from anywhere else would leave the
  /// tuner held until the guide closed. So the owner listens to
  /// [stopRequests] and runs its own close, which stops the engine AND
  /// releases the lease. When nobody is listening there is no owner and no
  /// lease, and this closes the engine directly.
  ///
  /// Sent when a programme starts playing on another player screen
  /// (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P17, fix F13), and when the
  /// native side stopped the preview itself (see [_onNativeCall]).
  static void requestStop(String reason) {
    mtvProbe('MTV-PREV dart stop requested reason=$reason '
        'owner=${_stopRequests.hasListener}');
    if (_stopRequests.hasListener) {
      _stopRequests.add(reason);
    } else {
      unawaited(close());
    }
  }

  /// Not synchronous on purpose: a player screen asks from its initState,
  /// in the middle of a build, and the owner's close changes notifiers other
  /// routes' widgets listen to. Delivered as a microtask, it lands after the
  /// build that asked.
  static final StreamController<String> _stopRequests =
      StreamController<String>.broadcast();

  /// Stop requests, for the preview's owner. See [requestStop].
  static Stream<String> get stopRequests => _stopRequests.stream;

  static bool _nativeHandlerInstalled = false;

  /// The native side speaks first only to say it stopped the preview on its
  /// own (`closedByHost`, sent by `AppleTvLivePreviewChannel.closeForHost`
  /// on a memory warning, fix F12). The engine is already stopped; the owner
  /// still has to give the tuner back, so it goes out as a stop request.
  /// Installed by the first [open], since nothing can be stopped before one.
  static void _ensureNativeHandler() {
    if (_nativeHandlerInstalled) return;
    _nativeHandlerInstalled = true;
    _control.setMethodCallHandler(_onNativeCall);
  }

  static Future<Object?> _onNativeCall(MethodCall call) async {
    if (call.method != 'closedByHost') return null;
    final args = call.arguments is Map ? call.arguments as Map : const {};
    requestStop('host:${args['reason'] ?? '-'}');
    return null;
  }

  /// Forgets the native handler, for tests that swap the channel's mock.
  @visibleForTesting
  static void debugReset() {
    if (_nativeHandlerInstalled) _control.setMethodCallHandler(null);
    _nativeHandlerInstalled = false;
  }

  /// Starts (or replaces) the preview. Returns false when the native side
  /// could not start an engine, or when a later [open] or [close] superseded
  /// this one before it answered; the guide then keeps its placeholder.
  static Future<bool> open({
    required String channelId,
    required String streamUrl,
    Map<String, String> headers = const {},
  }) async {
    _ensureNativeHandler();
    final generation = ++_generation;
    mtvProbe('MTV-PREV dart open channel=$channelId');
    _opensInFlight++;
    bool ok;
    try {
      ok = await _control.invokeMethod<bool>('open', {
            'url': streamUrl,
            if (headers.isNotEmpty) 'headers': headers,
          }) ??
          false;
    } on PlatformException catch (e) {
      // The native side could not make an engine (memory pressure is the
      // likely cause). Answer "no preview" like any other refusal, instead
      // of an uncaught error that leaves the corner in limbo (audit A-4).
      mtvProbe('MTV-PREV dart open failed channel=$channelId: ${e.code}');
      ok = false;
    } on MissingPluginException {
      ok = false;
    } finally {
      _opensInFlight--;
    }
    if (generation != _generation) {
      // A later open owns the surface, or a close has already stopped this
      // engine. Saying "this channel is previewing" would be false either
      // way.
      mtvProbe('MTV-PREV dart open superseded channel=$channelId');
      return false;
    }
    activeChannelId.value = ok ? channelId : null;
    return ok;
  }

  /// The big picture has taken the preview's engine running
  /// (`AppleTvBackend.adoptRunning` with `RunningPicture.preview`): nothing is
  /// previewing any more and nothing is sent, because the native side already
  /// let the engine go to the big picture, and a reply still on its way from
  /// an older [open] says nothing about what plays now.
  static void handedToBigPicture() {
    mtvProbe('MTV-PREV dart handed to the big picture '
        'channel=${activeChannelId.value ?? "-"}');
    _generation++;
    activeChannelId.value = null;
  }

  /// Stops the preview and releases its decode; the platform view shows black
  /// until the guide swaps in its placeholder. Sent to the native side when a
  /// preview is up OR an open is still awaiting its reply; a no-op otherwise.
  static Future<void> close() async {
    if (activeChannelId.value == null && _opensInFlight == 0) return;
    mtvProbe(
      'MTV-PREV dart close channel=${activeChannelId.value ?? "(opening)"}',
    );
    _generation++;
    activeChannelId.value = null;
    try {
      await _control.invokeMethod<void>('close');
    } catch (_) {}
  }
}
