import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

class EmbyPlaySessionService implements PlayerService {
  final MediaServerClient _client;

  EmbyPlaySessionService(this._client);

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    final report = PlaybackStartReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      playMethod: _toPlayMethod(resolution.playMethod),
      positionTicks: positionTicks,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
    );
    await _client.playbackApi.reportPlaybackStart(report.toJson());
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
    final report = PlaybackProgressReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      positionTicks: position.inMicroseconds * 10,
      isPaused: isPaused,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
    );
    await _client.playbackApi.reportPlaybackProgress(report.toJson());
  }

  /// [failed] is not sent to Emby: whether its stop report honours the
  /// field has not been checked against an Emby server, so the report stays
  /// as it was.
  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool failed = false,
  }) async {
    final report = PlaybackStopReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      positionTicks: position.inMicroseconds * 10,
    );
    Object? reportError;
    StackTrace? reportStackTrace;
    try {
      if (!_isAudiobook(mediaItem)) {
        await _client.playbackApi.reportPlaybackStopped(report.toJson());
      }
    } catch (error, stackTrace) {
      reportError = error;
      reportStackTrace = stackTrace;
    }

    final liveStreamId = resolution.liveStreamId;
    // Let go at start (played from an upstream URL): one close was this
    // session's, a second would take another viewer's consumer.
    if (liveStreamId != null &&
        liveStreamId.isNotEmpty &&
        !resolution.liveStreamLetGoAtStart) {
      try {
        await _client.playbackApi.closeLiveStream(liveStreamId);
      } catch (_) {}
    }

    if (reportError != null) {
      Error.throwWithStackTrace(reportError, reportStackTrace!);
    }
  }

  /// Throws when the close did not land, so the lease can owe it and try
  /// again (audit 2026-10-11, A-1).
  @override
  Future<void> closeLiveStream(String liveStreamId) async {
    if (liveStreamId.isEmpty) return;
    await _client.playbackApi.closeLiveStream(liveStreamId);
  }

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    final playSessionId = resolution.playSessionId;
    if (playSessionId == null || playSessionId.isEmpty) return;
    try {
      await _client.playbackApi.stopActiveEncodings(
        deviceId: _client.deviceInfo.id,
        playSessionId: playSessionId,
      );
    } catch (_) {}
  }

  static PlayMethod _toPlayMethod(StreamPlayMethod method) => switch (method) {
    StreamPlayMethod.directPlay => PlayMethod.directPlay,
    StreamPlayMethod.directStream => PlayMethod.directStream,
    StreamPlayMethod.transcode => PlayMethod.transcode,
  };

  bool _isAudiobook(dynamic mediaItem) {
    if (mediaItem is Map) {
      final type = mediaItem['Type']?.toString().toLowerCase();
      final mediaType = mediaItem['MediaType']?.toString().toLowerCase();
      return type == 'audiobook' || type == 'audio_book' || mediaType == 'audiobook';
    }
    try {
      final type = mediaItem.type?.toString().toLowerCase();
      final mediaType = mediaItem.mediaType?.toString().toLowerCase();
      return type == 'audiobook' || type == 'audio_book' || mediaType == 'audiobook';
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {}
}
