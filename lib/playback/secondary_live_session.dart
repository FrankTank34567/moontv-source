/// A play session on the server for a live picture beside the big one: the
/// small picture of "Two pictures" and the guide's corner preview (round 9,
/// 2026-10-31).
///
/// THE FAULT. Until this file the small picture of "Two pictures" opened its
/// channel's stream (PlaybackInfo, through [LiveStreamLease]) and never told
/// the server anyone was watching it: no PlaybackStart, no progress, no stop.
/// The remote site's tuner watchdog (the server scripts server-jellyfin-tuner-watchdog.sh)
/// counts a busy antenna tuner as in use only when a playing session's item
/// carries that channel's number, so to it the small picture's tuner was a
/// leak, and after its 5 minute grace (passes every 2 minutes) it closed the
/// stream: the small picture went black about 7 minutes in. Multi picture
/// Phase 0 saw exactly that with an unreported antenna picture, twice. The
/// guide's corner preview had the same gap: a guide left up on one row for
/// seven minutes lost its preview the same way.
///
/// THE FIX. Each such stream gets a session of its own: a start
/// once its engine has opened, a progress report every [progressEvery], a
/// stop when its stream is let go. Under a second device id
/// ([SecondaryPlaySessionApi] says why), so the big picture's session is
/// left exactly as it was.
///
/// WHAT IT DOES NOT SEND: the live stream id. The lease is the one thing in
/// the app that closes a live stream ([LiveStreamLease], requirement 1), and
/// the small picture's stream is let go there, once. Naming the id in a stop
/// would make the server close it as well (one more decrement of its
/// consumer count, which can take the stream from whoever shares it), and
/// naming it only in the start would leave the server's record of who plays
/// that stream holding a session that never stops it. The watchdog does not
/// need it: it joins sessions to tuners by channel number, not by stream id
/// (PlayState.LiveStreamId is empty on live sessions, measured 2026-09).
library;

import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../util/mtv_probe.dart';

/// Starts a session for one secondary live stream; null when this server
/// cannot take a second session (not Jellyfin) or nothing is signed in.
abstract class SecondaryLiveSessionReporter {
  SecondaryLiveSession? begin({
    required String channelId,
    required String? channelNumber,
    required StreamResolutionResult resolution,
    required bool Function() muted,
  });
}

/// One secondary stream's session. [stop] is idempotent.
abstract class SecondaryLiveSession {
  /// Ends the session. [streamLivesOn]: the stream is NOT being let go, it
  /// goes on under another owner (the small picture handed to the grid,
  /// round 12): the stop then leaves out the play session id, because
  /// Jellyfin's stop report ends every conversion with that id before it
  /// records the stop (`PlaystateController.ReportPlaybackStopped` calls
  /// `KillTranscodingJobs` by play session id), and the new owner is still
  /// reading that conversion. TV 2026-11-01 22:08Z: the grid's N.5 drew at
  /// once, stalled at 10 s and failed at 15 s ("q" to its ffmpeg 30 ms after
  /// the handover, killed 5 s later, then "stopped playback ... -small-
  /// picture"): the "isn't coming in" card at 2 -> 3 seen in round 11.
  Future<void> stop({bool streamLivesOn = false});
}

/// The suffixes of the second device ids: `<this device's id><suffix>`. One
/// per kind of picture, so the small picture and the preview (both up at
/// once while the guide picks a small channel) never share a session.
const String smallPictureDeviceIdSuffix = '-small-picture';
const String guidePreviewDeviceIdSuffix = '-guide-preview';

/// The multi-picture grid (lib/playback/grid/grid_controller.dart): one
/// device id per grid picture, `-grid-1` to `-grid-3`, because the server
/// keeps one session per device and up to three grid pictures play at once.
String gridPictureDeviceIdSuffix(int slot) => '-grid-$slot';

class ServerSecondaryLiveSessionReporter implements SecondaryLiveSessionReporter {
  ServerSecondaryLiveSessionReporter({
    MediaServerClient? Function()? client,
    this.deviceIdSuffix = smallPictureDeviceIdSuffix,
    this.probeTag = 'MTV-2PIC',
    this.probeSlot = 'pic=small',
    this.progressEvery = defaultProgressEvery,
  }) : _client = client ?? _defaultClient;

  /// The guide's corner preview.
  ServerSecondaryLiveSessionReporter.guidePreview({
    MediaServerClient? Function()? client,
    Duration progressEvery = defaultProgressEvery,
  }) : this(
          client: client,
          deviceIdSuffix: guidePreviewDeviceIdSuffix,
          probeTag: 'MTV-PREV',
          probeSlot: 'pic=preview',
          progressEvery: progressEvery,
        );

  /// Grid picture [slot] (`MTV-GRID session ... pic=g2`).
  ServerSecondaryLiveSessionReporter.gridPicture(
    int slot, {
    MediaServerClient? Function()? client,
    Duration progressEvery = defaultProgressEvery,
  }) : this(
          client: client,
          deviceIdSuffix: gridPictureDeviceIdSuffix(slot),
          probeTag: 'MTV-GRID',
          probeSlot: 'pic=g$slot',
          progressEvery: progressEvery,
        );

  /// Far inside the server's idle sweep (a session with no report for 5
  /// minutes is stopped by the server) and cheap: one small request.
  static const Duration defaultProgressEvery = Duration(seconds: 10);

  final MediaServerClient? Function() _client;
  final String deviceIdSuffix;
  final String probeTag;
  final String probeSlot;
  final Duration progressEvery;

  static MediaServerClient? _defaultClient() =>
      GetIt.instance.isRegistered<MediaServerClient>()
          ? GetIt.instance<MediaServerClient>()
          : null;

  @override
  SecondaryLiveSession? begin({
    required String channelId,
    required String? channelNumber,
    required StreamResolutionResult resolution,
    required bool Function() muted,
  }) {
    // Never throws: this runs in the middle of opening a picture, and a
    // report it cannot make must not cost the picture.
    final MediaServerClient? client;
    final SecondaryPlaySessionApi api;
    try {
      client = _client();
      if (client == null || client.accessToken == null) return null;
      // Not a subtype of PlaybackApi, so a plain `is` would not promote.
      if (client.playbackApi case final SecondaryPlaySessionApi secondary) {
        api = secondary;
      } else {
        return null;
      }
    } catch (_) {
      return null;
    }
    final session = _ServerSecondaryLiveSession(
      api: api,
      sessionDeviceId: '${client.deviceInfo.id}$deviceIdSuffix',
      probe: '$probeTag session', slot: probeSlot,
      channelId: channelId,
      channelNumber: channelNumber,
      resolution: resolution,
      muted: muted,
      progressEvery: progressEvery,
    );
    session._start();
    return session;
  }
}

class _ServerSecondaryLiveSession implements SecondaryLiveSession {
  _ServerSecondaryLiveSession({
    required this.api,
    required this.sessionDeviceId,
    required this.channelId,
    required this.channelNumber,
    required this.resolution,
    required this.muted,
    required this.progressEvery,
    required this.probe,
    required this.slot,
  });

  final String probe;
  final String slot;

  final SecondaryPlaySessionApi api;
  final String sessionDeviceId;
  final String channelId;
  final String? channelNumber;
  final StreamResolutionResult resolution;
  final bool Function() muted;
  final Duration progressEvery;

  final Stopwatch _clock = Stopwatch();
  Timer? _timer;
  Future<void>? _started;
  bool _stopped = false;

  String get _label => 'channel=${channelNumber ?? '-'} $slot';

  PlayMethod get _method => switch (resolution.playMethod) {
        StreamPlayMethod.directPlay => PlayMethod.directPlay,
        StreamPlayMethod.directStream => PlayMethod.directStream,
        StreamPlayMethod.transcode => PlayMethod.transcode,
      };

  int get _ticks => _clock.elapsedMicroseconds * 10;

  void _start() {
    _clock.start();
    final report = PlaybackStartReport(
      itemId: channelId,
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      playMethod: _method,
      positionTicks: 0,
    );
    _started = () async {
      try {
        await api.reportSecondaryPlaybackStart(report.toJson(),
            sessionDeviceId: sessionDeviceId);
        mtvProbe('$probe start $_label');
      } catch (e) {
        // The progress reports carry on: the server makes a session of a
        // progress report too, so one lost start costs a few seconds.
        mtvProbe('$probe start failed $_label ($e)');
      }
    }();
    _timer = Timer.periodic(progressEvery, (_) => unawaited(_progress()));
  }

  Future<void> _progress() async {
    if (_stopped) return;
    final report = PlaybackProgressReport(
      itemId: channelId,
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      positionTicks: _ticks,
      isMuted: muted(),
    );
    try {
      await api.reportSecondaryPlaybackProgress(report.toJson(),
          sessionDeviceId: sessionDeviceId);
    } catch (_) {
      // The next one tries again; the server waits 5 minutes.
    }
  }

  @override
  Future<void> stop({bool streamLivesOn = false}) async {
    if (_stopped) return;
    _stopped = true;
    _timer?.cancel();
    _timer = null;
    // The start goes first even when the stop follows at once (a picture
    // closed while its start was in flight), or the server would see a
    // stop for a session it does not have yet and then a start nobody ends.
    await _started;
    _clock.stop();
    final report = PlaybackStopReport(
      itemId: channelId,
      mediaSourceId: resolution.mediaSourceId,
      // Not when the stream lives on: the server would end its conversion.
      playSessionId: streamLivesOn ? null : resolution.playSessionId,
      positionTicks: _ticks,
    );
    try {
      await api.reportSecondaryPlaybackStopped(report.toJson(),
          sessionDeviceId: sessionDeviceId);
      mtvProbe('$probe stop $_label${streamLivesOn ? ' stream kept' : ''}');
    } catch (e) {
      // The server stops it by itself after 5 minutes without a report.
      mtvProbe('$probe stop failed $_label ($e)');
    }
  }
}
