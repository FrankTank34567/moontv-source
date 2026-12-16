import 'package:playback_core/playback_core.dart';

import '../data/repositories/offline_repository.dart';
import '../data/services/offline_progress.dart';
import 'live_stream_lease.dart';

/// Decorates the server play-session service so local-file playback keeps the
/// downloads DB position current (the source of truth for offline resume) and
/// only talks to the server when it's reachable.
///
/// The manager fires these callbacks unawaited, so server failures while
/// offline must be swallowed here. The sync service flushes the locally
/// recorded progress on reconnect.
class LocalAwarePlayerService implements PlayerService, HandOffStopReporter {
  final PlayerService _inner;
  final OfflineRepository _offlineRepo;
  final bool Function() _canReachServer;

  /// The single owner of every open live stream. Every close in the app is
  /// routed through it so that closing twice is a no-op rather than a second
  /// `/LiveStreams/Close`, which would decrement the server's consumer count
  /// a second time and could pull a tuner out from under another consumer.
  final LiveStreamLease? _lease;

  /// The per-profile queue (DOWNLOADS-2026-10-10 section 4). With it, local
  /// progress is queued as the profile that played it and dropped again once
  /// the server took the report directly. Without it (older callers, tests)
  /// the single position per download is kept as before.
  final OfflineProgressRecorder? _recorder;

  LocalAwarePlayerService(
    this._inner,
    this._offlineRepo, {
    required bool Function() canReachServer,
    LiveStreamLease? lease,
    OfflineProgressRecorder? recorder,
  }) : _canReachServer = canReachServer,
       _lease = lease,
       _recorder = recorder;

  Future<void> _recordLocal(dynamic mediaItem, int positionTicks) async {
    try {
      final itemId = MediaStreamResolver.extractItemId(mediaItem);
      final recorder = _recorder;
      if (recorder != null) {
        await recorder.record(itemId, positionTicks);
      } else {
        await _offlineRepo.updatePlaybackPosition(itemId, positionTicks);
      }
    } catch (_) {}
  }

  Future<void> _forward(
    dynamic mediaItem,
    Future<void> Function() report,
  ) async {
    if (!_canReachServer()) return;
    try {
      await report();
    } catch (_) {
      return;
    }
    try {
      await _recorder?.forwarded(MediaStreamResolver.extractItemId(mediaItem));
    } catch (_) {}
  }

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    if (!resolution.isLocalMedia) {
      return _inner.onPlaybackStart(
        mediaItem,
        resolution,
        positionTicks: positionTicks,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
      );
    }
    await _forward(
      mediaItem,
      () => _inner.onPlaybackStart(
        mediaItem,
        resolution,
        positionTicks: positionTicks,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
      ),
    );
  }

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    if (!resolution.isLocalMedia) {
      return _inner.onPlaybackProgress(
        mediaItem,
        resolution,
        position,
        isPaused: isPaused,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
      );
    }
    await _recordLocal(mediaItem, position.inMicroseconds * 10);
    await _forward(
      mediaItem,
      () => _inner.onPlaybackProgress(
        mediaItem,
        resolution,
        position,
        isPaused: isPaused,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
      ),
    );
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool failed = false,
  }) async {
    // The wrapped play session service closes the live stream itself as part
    // of reporting the stop. Tell the lease that happened so it drops the hold
    // instead of sending a duplicate close, and so the tuner count the UI
    // shows goes back down.
    _lease?.noteClosedElsewhere(resolution.liveStreamId);
    if (!resolution.isLocalMedia) {
      return _inner.onPlaybackStop(
        mediaItem,
        resolution,
        position,
        failed: failed,
      );
    }
    await _recordLocal(mediaItem, position.inMicroseconds * 10);
    await _forward(
      mediaItem,
      () => _inner.onPlaybackStop(
        mediaItem,
        resolution,
        position,
        failed: failed,
      ),
    );
  }

  /// The app's one close path for live streams.
  ///
  /// Idempotent by way of the lease: a second close of the same id does
  /// nothing and never throws. Falls back to the wrapped service only when no
  /// lease was supplied, which in the running app does not happen.
  @override
  bool get handsOffStops {
    final inner = _inner;
    return inner is HandOffStopReporter &&
        (inner as HandOffStopReporter).handsOffStops;
  }

  /// Forwarded: the session's stream goes on under another picture of this
  /// device ([HandOffStopReporter]).
  @override
  Future<void> onPlaybackHandedOff(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position,
  ) async {
    final inner = _inner;
    if (inner is! HandOffStopReporter) return;
    await (inner as HandOffStopReporter)
        .onPlaybackHandedOff(mediaItem, resolution, position);
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) {
    final lease = _lease;
    if (lease == null) return _inner.closeLiveStream(liveStreamId);
    return lease.closeByLiveStreamId(liveStreamId);
  }

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    if (resolution.isLocalMedia) return;
    return _inner.stopTranscoding(resolution);
  }

  @override
  void dispose() => _inner.dispose();
}
