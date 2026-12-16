import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../data/services/log_service.dart';
import '../util/platform_detection.dart';
import 'live_recording_source.dart';

/// Away viewing with smooth quality changes: the phone half (round 19).
///
/// the owner 2026-11-07/08: "Trying to use the iPhone app away from home it's
/// stuttering a lot." "Can the step up happen without the screen going
/// black? Other apps step up and down in quality without pausing playback."
/// "Yes build the give-way version please. The remote viewing should be the
/// lowest priority stuff that the server does."
///
/// Jellyfin makes one quality per viewer, so the app's own Automatic changes
/// size away from home by restarting the channel (a black gap). The server's
/// away service (the server scripts the design notes, the
/// contract is its section 6) serves one master playlist per live channel
/// with the away ladder's four qualities and one shared sound, cut so the
/// native player (AVPlayer, the engine's remote-HLS route) switches between
/// them by itself with no restart.
///
/// WHEN. Only on an iPhone or iPad ([AwayLiveRouter.wants]): away from home
/// ([NetworkPlace.away]), the viewer's quality choice Automatic (no forced
/// size, no numeric override), a live channel (antenna, internet, CALM!),
/// and the site's `Status` saying available. Home, a forced quality, films,
/// recordings and the Apple TV keep today's path untouched.
///
/// WHAT. The master is asked for first ([AwayLiveRouter.tryLadder]):
///  * 200: its URL goes to the player as a [StreamResolutionResult.liveLadder]
///    resolution; the manager plays it as live (the weak-link hold included)
///    and the app's Automatic stepping stands down for that play
///    (`AdaptiveQualityService`), since the player switches by itself.
///  * 503 (not now) or no answer at all: today's path at once, with nothing
///    on screen. EXCEPT reason `recording`: the tuner is wanted for a
///    recording, so today's path is not tried either and the server's
///    sentence is shown ([AwayLiveRefused]).
///  * 403: the server's sentence, no fallback. 401: sign in again.
///
/// Leaving the channel sends `Stop` ([AwayLivePlayerService]); the playback
/// is still reported to Jellyfin as for every other play (the item is the
/// channel), which the tuner watchdog reads. When the player reaches the
/// playlist's end (`#EXT-X-ENDLIST`: the server ended the channel) or dies,
/// the master is asked again once ([AwayLiveRouter.onLost]); a not-now there
/// is today's path, and a refusal there (the tuner is wanted for a
/// recording, or this profile may not watch) leaves nothing playing and is
/// said through [AwayLiveRouter.refusals], since no start of the viewer's
/// is there to throw it to.

/// What the app needs from the server for this; [ServerAwayLiveGateway] in
/// the app, a fake in tests.
abstract class AwayLiveGateway {
  /// Which server and viewer this is, so a cached `Status` never crosses
  /// to another.
  String get serverKey;

  Future<AwayLiveStatus> status();

  Future<AwayLiveMasterAnswer> master(String channelId);

  Future<void> stop(String channelId);

  /// The master's URL as the player is handed it (the token in the query).
  String masterUrl(String channelId);

  /// The headers the player sends with it (the tunnel's among them).
  Map<String, String> playerHeaders();
}

/// The gateway over the signed-in server's Unified Search plugin.
class ServerAwayLiveGateway implements AwayLiveGateway {
  ServerAwayLiveGateway(this._client);

  final MediaServerClient _client;

  AwayLiveApi? get _api {
    final api = _client.unifiedSearchApi;
    return api is AwayLiveApi ? api as AwayLiveApi : null;
  }

  String get _token {
    final token = _client.accessToken;
    if (token == null || token.isEmpty) {
      throw StateError('no token to ask for the away stream with');
    }
    return token;
  }

  @override
  String get serverKey => '${_client.baseUrl}|${_client.userId ?? ''}';

  @override
  Future<AwayLiveStatus> status() async {
    final api = _api;
    if (api == null) return const AwayLiveStatus(available: false);
    return api.awayLiveStatus();
  }

  @override
  Future<AwayLiveMasterAnswer> master(String channelId) {
    final api = _api;
    if (api == null) throw StateError('no away route on this server');
    return api.awayLiveMaster(channelId, token: _token);
  }

  @override
  Future<void> stop(String channelId) async {
    final api = _api;
    if (api == null) return;
    await api.awayLiveStop(channelId, token: _token);
  }

  @override
  String masterUrl(String channelId) {
    var base = _client.baseUrl;
    while (base.endsWith('/')) {
      base = base.substring(0, base.length - 1);
    }
    return '$base/UnifiedSearch/AwayLive/${Uri.encodeComponent(channelId)}'
        '/master.m3u8?ApiKey=${Uri.encodeQueryComponent(_token)}';
  }

  @override
  Map<String, String> playerHeaders() {
    final token = _client.accessToken;
    final headers = <String, String>{
      'Authorization': buildServerAuthorizationHeader(
        scheme: 'MediaBrowser',
        deviceInfo: _client.deviceInfo,
        accessToken: token,
      ),
      if (token != null && token.isNotEmpty) 'X-Emby-Token': token,
    };
    final base = Uri.tryParse(_client.baseUrl);
    if (base != null) headers.addAll(additionalServerHeaders(base));
    return headers;
  }
}

/// The server said this channel may not be played now, and today's path is
/// not to be tried either: a 403, a 401, or a 503 with reason `recording`.
/// [message] is the server's own sentence (plain words, never a mechanism),
/// or the app's when the server sent none.
class AwayLiveRefused implements Exception {
  const AwayLiveRefused(this.message, {this.reason, this.channelId});

  final String message;

  /// `refused`, `signIn`, or the 503's reason (`recording`, `budget`).
  final String? reason;

  /// The channel the server was asked for, so a refusal that lands late (a
  /// restart the viewer has since tuned away from) is not said over another
  /// channel. Null only when whoever threw it did not know.
  final String? channelId;

  /// The app's words when the server sent none (the plugin's own wording,
  /// AwayLive.cs).
  static const String defaultRefused = "This profile can't watch this channel.";
  static const String defaultSignIn = 'Sign in again to watch.';
  static const String defaultRecording =
      'This channel is needed for a recording right now. Try again in a minute.';
  static const String defaultBudget =
      'Internet channels are paused for now by the data budget.';

  @override
  String toString() => 'AwayLiveRefused($reason): $message';
}

/// The decision, the server's answers, and what is remembered between
/// starts. One per app; [gateway] follows the signed-in server.
class AwayLiveRouter {
  AwayLiveRouter({
    required NetworkPlace Function() place,
    required VideoQuality Function() choice,
    bool Function()? bitrateOverridden,
    bool? deviceAllows,
    DateTime Function()? now,
    void Function(String message)? log,
    AwayLiveGateway? gateway,
  }) : _place = place,
       _choice = choice,
       _bitrateOverridden = bitrateOverridden ?? _never,
       deviceAllows = deviceAllows ?? PlatformDetection.isIOS,
       _now = now ?? DateTime.now,
       _log = log,
       _gateway = gateway;

  static bool _never() => false;

  final NetworkPlace Function() _place;
  final VideoQuality Function() _choice;
  final bool Function() _bitrateOverridden;
  final DateTime Function() _now;
  final void Function(String message)? _log;

  /// iPhone and iPad only: never the Apple TV, which is at home and must not
  /// change, and nothing else that plays through a different player.
  final bool deviceAllows;

  /// Restarts what is playing at its place (the app wires
  /// `AdaptiveQualityService.restartForLiveLadder`, so the failure controller
  /// is told first). Null: an end is left to what the manager always did.
  Future<void> Function()? restart;

  /// Told [restartWindow] just before a [restart] after the ladder's end
  /// (the app tells Apple's Picture in Picture window, which would close
  /// on a reload that takes longer than its own hold). Null: nobody needs
  /// to know.
  void Function(Duration within)? beforeRestart;

  /// The longest a restart after the ladder's end may take before the
  /// engine has a source again: the master's answer
  /// (`MoonfinUnifiedSearchApi.awayLiveMasterWait`, 35 s) and then the
  /// player's hold for its first picture (`IosPiPController.
  /// reloadHoldSeconds`, 25 s). Review 2026-11-11, finding 9: the window's
  /// hold started at the stop, before the server was asked.
  static const Duration restartWindow = Duration(seconds: 60);

  AwayLiveGateway? _gateway;

  AwayLiveGateway? get gateway => _gateway;

  /// The signed-in server changed: nothing remembered for the old one holds.
  set gateway(AwayLiveGateway? value) {
    _gateway = value;
    _status = null;
    _usualUntil.clear();
    _lastEnd.clear();
    _endedAgain.clear();
  }

  /// How long a `Status` answer is believed.
  static const Duration statusLifetime = Duration(minutes: 5);

  /// How long `Status` may take before the usual path is taken without it.
  static const Duration statusWait = Duration(seconds: 3);

  /// How long a leave's `Stop` may hold the next ask for the same channel
  /// (the last viewer's Stop ends the channel at once, so it must land
  /// first).
  static const Duration stopWait = Duration(seconds: 5);

  /// A second end of the same channel inside this goes to the usual path
  /// (the ladder is started again once per end, not in a loop). The master
  /// is still asked that once, only to hear a refusal ([repeatEndAsk]).
  static const Duration repeatEndWindow = Duration(minutes: 2);

  /// How long the ask after a second end may take. It is made only to hear
  /// whether the channel may be played at all (review 2026-11-10: a
  /// recording wanting the tuner or the data budget ending the channel there
  /// was never learned, and the usual path was started against it). A
  /// refusal is answered at once; a channel being started again takes
  /// longer, and that one goes to the usual path whatever it answers.
  static const Duration repeatEndAsk = Duration(seconds: 4);

  /// How long a channel keeps the usual path after a start that never
  /// showed a picture, or a second end inside [repeatEndWindow] (which a
  /// refusal at that end's ask lifts).
  static const Duration usualAfterTrouble = Duration(minutes: 10);

  /// The longest a not-now's `retryAfterS` keeps a channel on the usual path.
  static const Duration maxNotNowHold = Duration(minutes: 5);

  ({bool available, DateTime at, String key})? _status;
  final Map<String, DateTime> _usualUntil = <String, DateTime>{};
  final Map<String, DateTime> _lastEnd = <String, DateTime>{};

  /// Channels whose ladder ended a second time inside [repeatEndWindow]:
  /// the next start, while [_usualUntil] holds, asks the master once to hear
  /// a refusal and takes the usual path otherwise.
  final Set<String> _endedAgain = <String>{};
  final Map<String, Future<void>> _stops = <String, Future<void>>{};

  final StreamController<AwayLiveRefused> _refusals =
      StreamController<AwayLiveRefused>.broadcast();

  /// A refusal met by the restart after a ladder ended ([onLost]): the
  /// channel is not playing any more and the server's sentence says why. The
  /// screen showing the channel says it (a start's refusal is thrown to that
  /// start instead). Each carries its [AwayLiveRefused.channelId]; a screen
  /// on another channel by then drops it.
  Stream<AwayLiveRefused> get refusals => _refusals.stream;

  /// Pure: whether a start may take the ladder at all, before the server is
  /// asked anything.
  static bool wants({
    required bool deviceAllows,
    required NetworkPlace place,
    required VideoQuality choice,
    required bool bitrateOverridden,
    required bool liveChannel,
    required bool recordingSource,
  }) =>
      deviceAllows &&
      place == NetworkPlace.away &&
      choice == VideoQuality.automatic &&
      !bitrateOverridden &&
      liveChannel &&
      !recordingSource;

  /// The ladder's resolution for [item], or null for today's path. Throws
  /// [AwayLiveRefused] when the channel is not to be played at all.
  Future<StreamResolutionResult?> tryLadder(dynamic item) async {
    final gateway = _gateway;
    final live = MediaStreamResolver.isLiveTvChannel(item);
    if (gateway == null ||
        !wants(
          deviceAllows: deviceAllows,
          place: _place(),
          choice: _choice(),
          bitrateOverridden: _bitrateOverridden(),
          liveChannel: live,
          recordingSource: LiveRecordingSource.resolutionFor(item) != null,
        )) {
      return null;
    }
    final channelId = MediaStreamResolver.extractItemId(item);
    final now = _now();
    final until = _usualUntil[channelId];
    // The ladder ended twice in a row: the usual path, unless the server
    // says the channel is not to be played at all.
    var refusalOnly = false;
    if (until != null) {
      if (now.isBefore(until)) {
        if (!_endedAgain.remove(channelId)) {
          _note('usual path for this channel a while longer');
          return null;
        }
        refusalOnly = true;
      } else {
        _usualUntil.remove(channelId);
        _endedAgain.remove(channelId);
      }
    }
    if (!await _available(gateway)) {
      _note('off here, usual path');
      return null;
    }
    await _stopLanded(channelId);
    final AwayLiveMasterAnswer answer;
    try {
      final asked = gateway.master(channelId);
      answer = await (refusalOnly ? asked.timeout(repeatEndAsk) : asked);
    } catch (e) {
      _note('no answer (${e.runtimeType}), usual path');
      // Still being started for this viewer, who is not taking it.
      if (refusalOnly && e is TimeoutException) unawaited(stop(channelId));
      return null;
    }
    if (refusalOnly) {
      final refuses =
          answer.forbidsUsualPath ||
          answer.kind == AwayLiveMasterKind.refused ||
          answer.kind == AwayLiveMasterKind.signIn;
      if (!refuses) {
        // Started again for this viewer, who is not taking it.
        if (answer.kind == AwayLiveMasterKind.ok) unawaited(stop(channelId));
        _note('ended again and not refused, usual path');
        return null;
      }
      // The server's answer stands in place of the hold: the viewer's next
      // ask for this channel goes to the master as usual.
      _usualUntil.remove(channelId);
    }
    switch (answer.kind) {
      case AwayLiveMasterKind.ok:
        final qualities = answer.qualityCount;
        if (qualities < 1) {
          _note('master had no qualities, usual path');
          return null;
        }
        _note('master ok, $qualities qualities');
        return StreamResolutionResult(
          streamUrl: gateway.masterUrl(channelId),
          mediaSourceId: channelId,
          requestHeaders: gateway.playerHeaders(),
          playMethod: StreamPlayMethod.transcode,
          container: 'ts',
          mediaType: 'video',
          liveLadder: true,
        );
      case AwayLiveMasterKind.notNow:
        final reason = answer.reason ?? 'unknown';
        if (answer.forbidsUsualPath) {
          _note('not now ($reason), not played');
          throw AwayLiveRefused(
            answer.message ??
                (reason == AwayLiveMasterAnswer.reasonBudget
                    ? AwayLiveRefused.defaultBudget
                    : AwayLiveRefused.defaultRecording),
            reason: reason,
            channelId: channelId,
          );
        }
        final hold = Duration(seconds: answer.retryAfterSeconds ?? 60);
        _usualUntil[channelId] =
            now.add(hold > maxNotNowHold ? maxNotNowHold : hold);
        _note('not now ($reason), usual path');
        return null;
      case AwayLiveMasterKind.refused:
        _note('refused, not played');
        throw AwayLiveRefused(
          answer.message ?? AwayLiveRefused.defaultRefused,
          reason: 'refused',
          channelId: channelId,
        );
      case AwayLiveMasterKind.signIn:
        _note('sign in again, not played');
        throw AwayLiveRefused(
          answer.message ?? AwayLiveRefused.defaultSignIn,
          reason: 'signIn',
          channelId: channelId,
        );
    }
  }

  Future<bool> _available(AwayLiveGateway gateway) async {
    final now = _now();
    final cached = _status;
    if (cached != null &&
        cached.key == gateway.serverKey &&
        now.difference(cached.at) < statusLifetime) {
      return cached.available;
    }
    var available = false;
    try {
      available = (await gateway.status().timeout(statusWait)).available;
    } catch (_) {
      available = false;
    }
    _status = (available: available, at: now, key: gateway.serverKey);
    return available;
  }

  Future<void> _stopLanded(String channelId) async {
    final pending = _stops[channelId];
    if (pending == null) return;
    try {
      await pending.timeout(stopWait);
    } catch (_) {}
  }

  /// Tells the server this viewer left [channelId]. Never throws; the next
  /// ask for the same channel waits for it ([stopWait]).
  Future<void> stop(String channelId) {
    final gateway = _gateway;
    if (gateway == null) return Future<void>.value();
    late final Future<void> sent;
    sent = () async {
      try {
        await gateway.stop(channelId).timeout(stopWait);
        _note('stop sent');
      } catch (e) {
        _note('stop not delivered (${e.runtimeType})');
      } finally {
        if (identical(_stops[channelId], sent)) _stops.remove(channelId);
      }
    }();
    _stops[channelId] = sent;
    return sent;
  }

  /// The manager's `onLiveLadderLost`.
  bool onLost(StreamResolutionResult resolution, LiveLadderLoss loss) {
    if (!resolution.liveLadder) return false;
    final channelId = resolution.mediaSourceId;
    final now = _now();
    switch (loss) {
      case LiveLadderLoss.startFailed:
        _usualUntil[channelId] = now.add(usualAfterTrouble);
        _endedAgain.remove(channelId);
        _note('start never showed a picture, usual path');
        unawaited(stop(channelId));
        return false;
      case LiveLadderLoss.ended:
        final restart = this.restart;
        if (restart == null) return false;
        final last = _lastEnd[channelId];
        _lastEnd[channelId] = now;
        if (last != null && now.difference(last) < repeatEndWindow) {
          _usualUntil[channelId] = now.add(usualAfterTrouble);
          _endedAgain.add(channelId);
          _note('ended again, usual path unless the server refuses');
        } else {
          _note('ended, asking again');
        }
        try {
          beforeRestart?.call(restartWindow);
        } catch (_) {
          // Telling the window must never be the thing that stops a restart.
        }
        scheduleMicrotask(() {
          unawaited(
            restart().then<void>(
              (_) {},
              onError: (Object e) {
                // The player's own recovery owns any other failed restart.
                if (e is! AwayLiveRefused) return;
                _note('refused after the end (${e.reason}), not played');
                if (_refusals.isClosed) return;
                // Always with its channel: the one the server was asked
                // for, or failing that the one whose ladder ended.
                _refusals.add(
                  e.channelId != null
                      ? e
                      : AwayLiveRefused(
                          e.message,
                          reason: e.reason,
                          channelId: channelId,
                        ),
                );
              },
            ),
          );
        });
        return true;
    }
  }

  void _note(String message) {
    final line = 'AwayLive: $message';
    final log = _log;
    if (log != null) {
      log(line);
      return;
    }
    if (GetIt.instance.isRegistered<LogService>()) {
      GetIt.instance<LogService>().log(
        LogCategory.playback,
        line,
        level: LogLevel.info,
      );
    }
  }
}

/// The manager's resolver: asks [AwayLiveRouter] first, then [inner] (the
/// app's local-first resolver) for today's path. Only the main player's
/// resolves come here; the small picture and the guide's preview keep
/// resolving through [inner] as before (a hand-off to AirPlay or DLNA
/// resolves through its own server's plugin resolver,
/// lib/data/services/cast/receiver_live_stream.dart).
class AwayLiveMediaStreamResolver extends MediaStreamResolver {
  AwayLiveMediaStreamResolver({
    required MediaStreamResolver inner,
    required AwayLiveRouter router,
  }) : _inner = inner,
       _router = router;

  final MediaStreamResolver _inner;
  final AwayLiveRouter _router;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    String? liveStreamId,
  }) async {
    // A start that names a live stream to answer from is a hand-down of
    // today's path (a track or transcode re-resolve); it stays there.
    if (liveStreamId == null || liveStreamId.isEmpty) {
      final ladder = await _router.tryLadder(mediaItem);
      if (ladder != null) return ladder;
    }
    return _inner.resolve(
      mediaItem,
      deviceProfile: deviceProfile,
      maxStreamingBitrate: maxStreamingBitrate,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      startTimeTicks: startTimeTicks,
      mediaSourceId: mediaSourceId,
      enableDirectPlay: enableDirectPlay,
      enableDirectStream: enableDirectStream,
      enableTranscoding: enableTranscoding,
      liveStreamId: liveStreamId,
    );
  }
}

/// The manager's play session service: everything goes to [inner] as
/// before (Jellyfin hears the start, the progress and the stop of the
/// channel, which the tuner watchdog reads), and a ladder's stop also tells
/// the away service the viewer left.
class AwayLivePlayerService implements PlayerService, HandOffStopReporter {
  AwayLivePlayerService(this._inner, this._router);

  final PlayerService _inner;
  final AwayLiveRouter _router;

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) => _inner.onPlaybackStart(
    mediaItem,
    resolution,
    positionTicks: positionTicks,
    audioStreamIndex: audioStreamIndex,
    subtitleStreamIndex: subtitleStreamIndex,
  );

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) => _inner.onPlaybackProgress(
    mediaItem,
    resolution,
    position,
    isPaused: isPaused,
    audioStreamIndex: audioStreamIndex,
    subtitleStreamIndex: subtitleStreamIndex,
  );

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool failed = false,
  }) async {
    if (!resolution.liveLadder) {
      return _inner.onPlaybackStop(
        mediaItem,
        resolution,
        position,
        failed: failed,
      );
    }
    final away = _router.stop(resolution.mediaSourceId);
    try {
      await _inner.onPlaybackStop(
        mediaItem,
        resolution,
        position,
        failed: failed,
      );
    } finally {
      await away;
    }
  }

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
  Future<void> closeLiveStream(String liveStreamId) =>
      _inner.closeLiveStream(liveStreamId);

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) =>
      _inner.stopTranscoding(resolution);

  @override
  void dispose() => _inner.dispose();
}
