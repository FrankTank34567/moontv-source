import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../playback/adaptive_quality_service.dart';
import '../../../playback/airplay_hand_off_decision.dart';
import '../../../playback/airplay_receiver_quality.dart';
import '../../../playback/airplay_server_reach.dart';
import '../../../playback/car_artwork.dart';
import '../../../playback/live_stream_lease.dart';
import '../../models/aggregated_item.dart';
import '../app_tunnel_service.dart';
import '../cast/airplay_now_playing.dart';
import '../cast/cast_provider.dart' show castDiag;
import '../cast/receiver_device_profiles.dart';
import '../cast/receiver_live_stream.dart';
import '../cast/receiver_stream_url.dart';
import '../live_stream_capacity_report.dart';
import '../log_service.dart' show LogLevel;
import 'carplay_video_browse.dart';

/// Why a CarPlay video did not start, as the Alert template words it.
enum CarPlayRefusal {
  /// Every channel the home can play at once is playing or recording.
  allBusy,

  /// Anything else: the server refused, the item is gone.
  failed,

  /// Nobody is signed in.
  signedOut,
}

/// What the native side plays, or why it does not.
class CarPlayVideoStart {
  const CarPlayVideoStart._({
    this.url,
    this.headers = const {},
    this.title = '',
    this.subtitle = '',
    this.description = '',
    this.artUri,
    this.start = Duration.zero,
    this.duration,
    this.live = false,
    this.refusal,
  });

  const CarPlayVideoStart.refused(CarPlayRefusal why) : this._(refusal: why);

  final String? url;

  /// Headers the player must send (the app's own connection home asks for
  /// one on its loopback address, see [AppTunnelService.headersFor]).
  final Map<String, String> headers;
  final String title;
  final String subtitle;
  final String description;
  final String? artUri;
  final Duration start;
  final Duration? duration;
  final bool live;
  final CarPlayRefusal? refusal;

  bool get ok => refusal == null && url != null;

  Map<String, dynamic> toJson(AppLocalizations l10n) {
    final why = refusal;
    if (why != null || url == null) {
      return {
        'ok': false,
        'titleVariants': switch (why) {
          CarPlayRefusal.allBusy => [
              l10n.carPlayAllBusyLong,
              l10n.carPlayAllBusyShort,
            ],
          CarPlayRefusal.signedOut => [l10n.carSignInPrompt],
          _ => [l10n.carPlayWontPlayLong, l10n.carPlayWontPlayShort],
        },
        'okLabel': l10n.ok,
      };
    }
    return {
      'ok': true,
      'url': url,
      if (headers.isNotEmpty) 'headers': headers,
      'title': title,
      'subtitle': subtitle,
      'description': description,
      'artUri': ?artUri,
      'startSeconds': start.inMilliseconds / 1000,
      if (duration != null) 'durationSeconds': duration!.inMilliseconds / 1000,
      'live': live,
    };
  }
}

/// The one CarPlay (HomeView) picture being played, from its open to its
/// end: the server's answer, the live stream it may hold, and what the
/// server is told about progress.
class _Session {
  _Session({
    required this.nodeId,
    required this.item,
    required this.client,
    required this.resolution,
    required this.demo,
  });

  /// The node it was opened from (`live|...`, `video|...`), which is how
  /// the native side names it in every event.
  final String nodeId;
  final AggregatedItem item;
  final MediaServerClient? client;
  final StreamResolutionResult? resolution;
  final bool demo;
  bool started = false;
  Duration position = Duration.zero;
  bool paused = false;

  bool get live => item.type == 'TvChannel';
  String? get channelNumber => item.rawData['ChannelNumber']?.toString();
}

/// Plays a CarPlay or HomeView video item through the phone's own live
/// AirPlay hand-off pieces, without presenting anything on the phone:
///
///  * the server resolves it for an Apple player (`airPlayDeviceProfile`:
///    HLS H.264 AAC; an antenna MPEG-2 channel is converted on the server),
///    the same resolver the AirPlay hand-off uses;
///  * a live channel's open is written in the journal and held by the
///    household's lease ([ReceiverLiveStream]: `LiveStreamOpenJournal`,
///    `LiveStreamLease.holdForReceiver`), and closed once at the end;
///  * a film, episode or recording reports its place to the server, so it
///    resumes there on every screen;
///  * in the demo, the public address of the demo item (never the phone's
///    loopback: `DemoMode.carPlayStreamFor`).
///
/// The native player is `ios/Runner/CarPlayVideoPlayer.swift`; CarPlay
/// presents the picture itself (`CPPlaybackConfiguration` preferred
/// presentation video).
class CarPlayVideoPlayback {
  CarPlayVideoPlayback(
    this._server, {
    ReceiverLiveStream? liveStream,
    MediaStreamResolver Function(MediaServerClient client)? resolverFor,
    ServerReach Function()? reach,
    CarPlayDemoLookup? Function()? demo,
  })  : _liveStream = liveStream ?? ReceiverLiveStream(),
        _resolverFor = resolverFor,
        _reach = reach ?? serverReachNow,
        _demo = demo ?? carPlayDemoNow;

  final CarPlayServer _server;
  final ReceiverLiveStream _liveStream;
  final MediaStreamResolver Function(MediaServerClient client)? _resolverFor;
  final ServerReach Function() _reach;
  final CarPlayDemoLookup? Function() _demo;

  _Session? _session;

  /// The channel number of the live channel playing now, or null.
  String? get liveChannelNumber {
    final s = _session;
    return s != null && s.live ? s.channelNumber : null;
  }

  bool get isPlaying => _session != null;

  MediaStreamResolver _resolverForClient(MediaServerClient client) {
    final custom = _resolverFor;
    if (custom != null) return custom(client);
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinPlugin(client).createStreamResolver(),
      ServerType.emby => EmbyPlugin(client).createStreamResolver(),
    };
  }

  /// Opens [nodeId] (`live|<id>` or `video|<id>`). [restart] starts a film
  /// or recording from the beginning instead of where it was left.
  Future<CarPlayVideoStart> prepare(String nodeId, {bool restart = false}) async {
    await end('new picture');
    final itemId = CarPlayVideoBrowse.itemIdOf(nodeId);
    if (itemId == null) return const CarPlayVideoStart.refused(CarPlayRefusal.failed);
    final MediaServerClient? client;
    try {
      client = await _server.client().timeout(const Duration(seconds: 20));
    } catch (_) {
      return const CarPlayVideoStart.refused(CarPlayRefusal.failed);
    }
    if (client == null) {
      return const CarPlayVideoStart.refused(CarPlayRefusal.signedOut);
    }
    final server = client;
    final serverId = _server.serverIdOf(client);
    AggregatedItem item;
    try {
      final raw = await client.itemsApi.getItem(itemId).timeout(const Duration(seconds: 15));
      item = AggregatedItem(id: itemId, serverId: serverId, rawData: raw);
    } catch (e) {
      castDiag('MTV-CARPLAY item not read', error: e);
      return const CarPlayVideoStart.refused(CarPlayRefusal.failed);
    }
    final showing = airPlayNowPlayingFor(item);
    final art = showing.hasImage
        ? carAuthedImageUrl(
            client,
            client.imageApi.getPrimaryImageUrl(
              showing.imageItemId!,
              maxWidth: 600,
              tag: showing.imageTag,
            ),
          )
        : null;
    final live = item.type == 'TvChannel';
    final resumeAt =
        restart || live || item.isPlayed ? Duration.zero : (item.playbackPosition ?? Duration.zero);

    final demo = _demo();
    if (demo != null) {
      final stream = demo(itemId);
      if (stream == null) return const CarPlayVideoStart.refused(CarPlayRefusal.failed);
      _session = _Session(
          nodeId: nodeId, item: item, client: null, resolution: null, demo: true);
      castDiag('MTV-CARPLAY demo ${live ? 'channel' : 'item'} from its public address',
          level: LogLevel.info);
      return CarPlayVideoStart._(
        url: stream.url,
        title: showing.title,
        subtitle: showing.subtitle,
        description: showing.description,
        artUri: art,
        start: live ? stream.start : resumeAt,
        duration: live ? null : item.runtime,
        live: live,
      );
    }

    // Away from home the connection home is thin: the picture is asked for
    // at a size it can carry, as the AirPlay hand-off through the phone is.
    final throughPhone = _reach() == ServerReach.tunnel;
    QualityCap? cap;
    var profile = airPlayDeviceProfile();
    if (throughPhone) {
      cap = await _capAway();
      profile = withAwayStreamRule(
        <String, dynamic>{
          ...profile,
          'MaxStaticBitrate': cap.bitrateBps,
          'MaxStreamingBitrate': cap.bitrateBps,
        },
        live: live,
      );
    }

    final StreamResolutionResult resolution;
    try {
      resolution = await _liveStream.resolve(
        item,
        () => _resolverForClient(server).resolve(
          item,
          deviceProfile: profile,
          maxStreamingBitrate: cap?.bitrateBps,
          startTimeTicks: null,
        ),
      );
    } catch (e) {
      final busy = e is LiveStreamCapacityException ||
          LiveStreamCapacityReport.looksLikeNoTunerAvailable(e);
      castDiag('MTV-CARPLAY ${live ? 'channel' : 'item'} would not open '
          '(${busy ? 'all busy' : 'refused'})', error: e, level: LogLevel.warning);
      return CarPlayVideoStart.refused(
        busy ? CarPlayRefusal.allBusy : CarPlayRefusal.failed,
      );
    }

    var url = resolution.streamUrl;
    if (cap != null) url = withQualityCap(url, cap, forceEncode: live);
    final token = client.accessToken;
    final lower = url.toLowerCase();
    if (token != null &&
        token.isNotEmpty &&
        !lower.contains('api_key=') &&
        !lower.contains('apikey=')) {
      final sep = url.contains('?') ? '&' : '?';
      url = '$url$sep${client.serverType.tokenQueryParam}=${Uri.encodeComponent(token)}';
    }
    url = url.replaceFirst('?&', '?');

    // AT HOME the server's own home address stands in for the phone's
    // loopback (receiver_stream_url.dart), so the stream can be fetched by
    // the phone or, should it fetch for itself, by the screen it shows on
    // (a HomeView is on the same home network). AWAY the loopback is kept,
    // with the header the connection home asks for: the phone fetches it.
    // Whether a car ever fetches a CarPlay video itself is not in Apple's
    // documents; HOMEVIEW-ON-APPROVAL.md has the test.
    if (!throughPhone) {
      final local = await _serverLocalAddress(client);
      url = receiverReachableUrl(url, serverLocalAddress: local) ?? url;
    }
    final headers = AppTunnelService.headersFor(Uri.parse(url));
    final parsed = Uri.tryParse(url);
    castDiag(
      'MTV-CARPLAY resolved host=${parsed?.host ?? '-'} method=${resolution.playMethod.name} '
      'live=${resolution.liveStreamId != null} through=${throughPhone ? 'phone' : 'home'} '
      'start=${resumeAt.inSeconds}s',
      level: LogLevel.info,
    );
    _session = _Session(
        nodeId: nodeId, item: item, client: client, resolution: resolution, demo: false);
    return CarPlayVideoStart._(
      url: url,
      headers: headers,
      title: showing.title,
      subtitle: showing.subtitle,
      description: showing.description,
      artUri: art,
      start: resumeAt,
      duration: live ? null : item.runtime,
      live: live,
    );
  }

  /// The native player's state for the picture opened from [nodeId]:
  /// `playing`, `paused`, `progress` (every few seconds), `ended`, `failed`
  /// or `stopped`, at [position]. An event about an earlier picture (the
  /// native side reports the old one stopped after a new one was opened)
  /// is not this one's.
  Future<void> onEvent(String nodeId, String state, Duration position) async {
    final s = _session;
    if (s == null || s.nodeId != nodeId) return;
    s.position = position;
    switch (state) {
      case 'playing':
        s.paused = false;
        if (!s.started) {
          s.started = true;
          await _report(s, _ReportKind.start);
        } else {
          await _report(s, _ReportKind.progress);
        }
      case 'paused':
        s.paused = true;
        await _report(s, _ReportKind.progress);
      case 'progress':
        await _report(s, _ReportKind.progress);
      case 'ended' || 'failed' || 'stopped':
        await end(state);
    }
  }

  /// The picture is over: the server is told where it stopped, and a live
  /// channel's stream is closed. Idempotent.
  Future<void> end(String reason) async {
    final s = _session;
    _session = null;
    if (s == null) return;
    castDiag('MTV-CARPLAY ended ($reason) at ${s.position.inSeconds}s', level: LogLevel.info);
    if (s.started) await _report(s, _ReportKind.stop);
    await _liveStream.end();
  }

  /// Films, episodes and recordings only: a live channel's place means
  /// nothing, and its stream is the lease's to close (as for the AirPlay
  /// hand-off, which reports nothing either).
  Future<void> _report(_Session s, _ReportKind kind) async {
    final client = s.client;
    final resolution = s.resolution;
    if (s.demo || s.live || client == null || resolution == null) return;
    final ticks = s.position.inMicroseconds * 10;
    try {
      final api = client.playbackApi;
      switch (kind) {
        case _ReportKind.start:
          await api.reportPlaybackStart(PlaybackStartReport(
            itemId: s.item.id,
            mediaSourceId: resolution.mediaSourceId,
            playSessionId: resolution.playSessionId,
            playMethod: switch (resolution.playMethod) {
              StreamPlayMethod.directPlay => PlayMethod.directPlay,
              StreamPlayMethod.directStream => PlayMethod.directStream,
              StreamPlayMethod.transcode => PlayMethod.transcode,
            },
            positionTicks: ticks,
          ).toJson());
        case _ReportKind.progress:
          await api.reportPlaybackProgress(PlaybackProgressReport(
            itemId: s.item.id,
            mediaSourceId: resolution.mediaSourceId,
            playSessionId: resolution.playSessionId,
            positionTicks: ticks,
            isPaused: s.paused,
          ).toJson());
        case _ReportKind.stop:
          await api.reportPlaybackStopped(PlaybackStopReport(
            itemId: s.item.id,
            mediaSourceId: resolution.mediaSourceId,
            playSessionId: resolution.playSessionId,
            positionTicks: ticks,
          ).toJson());
      }
    } catch (e) {
      castDiag('MTV-CARPLAY ${kind.name} report not sent', error: e);
    }
  }

  Future<QualityCap> _capAway() async {
    if (GetIt.instance.isRegistered<AdaptiveQualityService>()) {
      try {
        return await GetIt.instance<AdaptiveQualityService>().capForReceiverAway();
      } catch (_) {}
    }
    return receiverCapAway(choice: VideoQuality.automatic);
  }

  Future<String?> _serverLocalAddress(MediaServerClient client) async {
    try {
      final info = await client.systemApi
          .getPublicSystemInfo()
          .timeout(const Duration(seconds: 4));
      final address = info['LocalAddress']?.toString().trim();
      return address == null || address.isEmpty ? null : address;
    } catch (_) {
      return null;
    }
  }

  /// The words for a refusal, for callers outside this class.
  static Map<String, dynamic> refusalJson(CarPlayRefusal why) =>
      CarPlayVideoStart.refused(why).toJson(currentAppLocalizations());
}

enum _ReportKind { start, progress, stop }
