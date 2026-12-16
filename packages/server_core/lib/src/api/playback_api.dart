abstract class PlaybackApi {
  Future<void> reportPlaybackStart(Map<String, dynamic> info);
  Future<void> reportPlaybackProgress(Map<String, dynamic> info);
  Future<void> reportPlaybackStopped(Map<String, dynamic> info);
  Future<void> closeLiveStream(String liveStreamId);

  /// Stops any active transcoding jobs for this device, optionally scoped to
  /// one play session. Default: no-op for servers without the endpoint.
  Future<void> stopActiveEncodings({
    required String deviceId,
    String? playSessionId,
  }) async {}

  /// [opensLiveStream] is true when [itemId] is a live TV channel, so the
  /// request opens a live stream on the server. A server fault (5xx), a
  /// timeout or a dropped connection is then thrown straight back as a
  /// `LiveStreamOpenException` and never sent again from here: see
  /// `postPlaybackInfo` for the measured reason.
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool opensLiveStream = false,
  });

  String getStreamUrl(
    String itemId, {
    String? mediaSourceId,
    String? audioStreamIndex,
    String? subtitleStreamIndex,
    String? liveStreamId,
  });
}

/// Play reports for a second picture on this same device: the small picture
/// of "Two pictures" on the Apple TV (round 9, 2026-10-31).
///
/// Why a second device id. The server keeps one session per client and
/// device id, and a session has one item playing. Reporting the small
/// picture under the device's own id would make the small channel that
/// session's item and leave the big channel's tuner looking unwatched (and
/// flip back with the big picture's next progress report). Under
/// [sessionDeviceId] the server keeps a session of its own for it, with the
/// same user and token, so both channels show as watched.
///
/// Why it matters. The remote site's tuner watchdog (the server scripts
/// server-jellyfin-tuner-watchdog.sh) protects a busy tuner only when a playing
/// session's item carries that channel's number; an antenna stream nobody
/// reports is a leak to it, and it closed one about 7 minutes in (multi
/// picture Phase 0, 2026-10-31).
abstract interface class SecondaryPlaySessionApi {
  Future<void> reportSecondaryPlaybackStart(
    Map<String, dynamic> info, {
    required String sessionDeviceId,
  });
  Future<void> reportSecondaryPlaybackProgress(
    Map<String, dynamic> info, {
    required String sessionDeviceId,
  });
  Future<void> reportSecondaryPlaybackStopped(
    Map<String, dynamic> info, {
    required String sessionDeviceId,
  });
}

/// The request option ([Dio] `extra`) a [SecondaryPlaySessionApi] request
/// carries: the device id its Authorization header names instead of this
/// device's own. Everything else in the header (client, device name,
/// version, token) stays this device's. The device name is kept on purpose:
/// the server stores the name against the token, and a second name would
/// rename this device there on every report.
const String serverSessionDeviceIdExtra = 'moontv.sessionDeviceId';
