import 'stream_resolution_result.dart';

abstract class PlayerService {
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  });

  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  });

  /// [failed] is true for a session that never showed a frame: its start
  /// was abandoned or its bring-up failed, so no start was reported. A
  /// server that understands it then records no play.
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool failed = false,
  });

  /// Closes an opened server-side live stream session by id. Used to release the
  /// server's upstream connection when the client is playing the live source
  /// directly (so only one upstream connection remains). Default: no-op.
  Future<void> closeLiveStream(String liveStreamId) async {}

  /// Kills the server-side transcode job for [resolution]'s play session so a
  /// track-switch restart never races the old encoder. Default: no-op.
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {}

  void dispose();
}
