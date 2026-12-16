import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/current_app_localizations.dart';
import '../../../playback/adaptive_quality_service.dart';
import '../../../playback/airplay_hand_off_decision.dart';
import '../../../playback/airplay_receiver_quality.dart';
import '../../../playback/airplay_server_reach.dart';
import '../../../util/platform_detection.dart';
import '../../models/aggregated_item.dart';
import '../app_tunnel_service.dart';
import '../media_server_client_factory.dart';
import '../log_service.dart' show LogLevel;
import 'airplay_now_playing.dart';
import 'airplay_relay.dart';
import 'airplay_relay_host.dart';
import 'airplay_relay_rules.dart';
import 'cast_provider.dart';
import 'cast_target.dart';
import 'cast_transport_controls.dart';
import 'native_airplay_channel.dart';
import 'native_cast_channel.dart';
import 'receiver_device_profiles.dart';
import 'receiver_live_stream.dart';
import 'receiver_stream_url.dart';

/// What a screen may know about the relay of the current or last hand-off
/// through the phone (round 19): the size it was served at, and whether the
/// receiver ever reached the phone.
class AirPlayRelaySession {
  const AirPlayRelaySession({
    required this.cap,
    required this.requests,
    required this.bytesServed,
    required this.closed,
  });

  final QualityCap cap;
  final int requests;
  final int bytesServed;
  final bool closed;

  bool get isSmall => isSmallReceiverCap(cap);
}

class AirPlayProvider implements CastProvider, CastTransportControls {
  final NativeCastChannel _native;
  final NativeAirPlayChannel _nativeAirPlay;
  final MediaServerClientFactory _clientFactory;

  /// How the server is reached, replaceable in tests.
  final ServerReach Function() _reach;

  /// The phone's relay address, replaceable in tests.
  final Future<String?> Function() _relayAddress;

  AirPlayProvider(
    this._native,
    this._nativeAirPlay,
    this._clientFactory, {
    ServerReach Function()? reach,
    Future<String?> Function()? relayAddress,
    MediaStreamResolver Function(MediaServerClient client)? resolverFor,
    ReceiverLiveStream? liveStream,
  })  : _reach = reach ?? serverReachNow,
        _relayAddress = relayAddress ?? AirPlayRelayHost.addressNow,
        _resolverFor = resolverFor,
        _liveStream = liveStream ?? ReceiverLiveStream();

  /// The resolver for a hand-off's server, replaceable in tests.
  final MediaStreamResolver Function(MediaServerClient client)? _resolverFor;

  /// A live channel's stream for the receiver: written down, held and
  /// closed when the hand-off ends (review 2026-11-11, finding 3).
  final ReceiverLiveStream _liveStream;

  AirPlayRelay? _relay;
  QualityCap? _relayCap;
  StreamSubscription<Map<String, dynamic>>? _eventsSub;

  /// The relay of the current or last hand-off through the phone, null when
  /// the last hand-off was not through the phone.
  AirPlayRelaySession? get relaySession {
    final relay = _relay;
    final cap = _relayCap;
    if (relay == null || cap == null) return null;
    return AirPlayRelaySession(
      cap: cap,
      requests: relay.requests,
      bytesServed: relay.bytesServed,
      closed: relay.isClosed,
    );
  }

  /// The server's address on the home network, as it reports it
  /// (`/System/Info/Public` LocalAddress), bounded; null when it did not
  /// answer or names none.
  Future<String?> _serverLocalAddress(MediaServerClient client) async {
    try {
      final info = await client.systemApi
          .getPublicSystemInfo()
          .timeout(const Duration(seconds: 4));
      final address = info['LocalAddress']?.toString().trim();
      return address == null || address.isEmpty ? null : address;
    } catch (e) {
      castDiag('home address could not be read', error: e);
      return null;
    }
  }

  MediaStreamResolver _resolverForClient(MediaServerClient client) {
    final custom = _resolverFor;
    if (custom != null) return custom(client);
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinPlugin(client).createStreamResolver(),
      ServerType.emby => EmbyPlugin(client).createStreamResolver(),
    };
  }

  @override
  Set<CastTargetKind> get supportedKinds => {CastTargetKind.airPlay};

  @override
  Set<CastTargetKind> get controllableKinds => {CastTargetKind.airPlay};

  @override
  Future<List<CastTarget>> discoverTargets(AggregatedItem item) async {
    if (!PlatformDetection.isIOS) {
      return const [];
    }

    final isAvailable = await _native.isAirPlayRoutePickerAvailable();
    if (!isAvailable) {
      return const [];
    }

    final l10n = currentAppLocalizations();
    return [
      CastTarget(
        id: 'airplay-system-picker',
        kind: CastTargetKind.airPlay,
        title: l10n.castAirPlay,
        subtitle: l10n.openIosRoutePicker,
      ),
    ];
  }

  @override
  Future<void> playToTarget(
    CastTarget target, {
    required AggregatedItem item,
    List<AggregatedItem>? queueItems,
    int? startPositionTicks,
    String? mediaSourceId,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    final isAvailable = await _native.isAirPlayRoutePickerAvailable();
    if (!isAvailable) {
      throw StateError(currentAppLocalizations().airPlayRoutePickerUnavailable);
    }

    // A new hand-off ends the last relay and the last live stream,
    // whatever they were doing.
    await _endHandOff('new hand-off');

    final client =
        _clientFactory.getClientIfExists(item.serverId) ?? GetIt.instance<MediaServerClient>();
    // An explicit track pick forces a transcode so the server applies it,
    // since AVPlayer is never told which embedded track to use.
    final hasExplicitIndices =
        audioStreamIndex != null || subtitleStreamIndex != null;

    // THROUGH THE TUNNEL (round 19): the receiver fetches through the phone,
    // so the stream is asked for at a size the tunnel can carry (the away
    // ladder, airplay_receiver_quality.dart), AAC stereo, short live
    // segments, as the phone's own away playback is.
    final throughPhone = _reach() == ServerReach.tunnel;
    final live = item.type == 'TvChannel';
    QualityCap? cap;
    var profile = airPlayDeviceProfile();
    if (throughPhone) {
      cap = await _capForReceiver();
      profile = withAwayStreamRule(
        <String, dynamic>{
          ...profile,
          'MaxStaticBitrate': cap.bitrateBps,
          'MaxStreamingBitrate': cap.bitrateBps,
        },
        live: live,
      );
    }

    // A live channel's answer opens a stream on the server that only the
    // receiver plays: written down and held until the hand-off ends.
    final resolution = await _liveStream.resolve(
      item,
      () => _resolverForClient(client).resolve(
        item,
        deviceProfile: profile,
        maxStreamingBitrate: cap?.bitrateBps,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        startTimeTicks: null,
        mediaSourceId: mediaSourceId,
        enableDirectPlay: !hasExplicitIndices,
        enableDirectStream: !hasExplicitIndices,
      ),
    );
    try {
      await _handOff(
        item: item,
        client: client,
        resolution: resolution,
        cap: cap,
        throughPhone: throughPhone,
        live: live,
        startPositionTicks: startPositionTicks,
      );
    } catch (_) {
      // Whatever stopped the hand-off, nothing will play the stream.
      await _endHandOff('hand-off failed');
      rethrow;
    }
  }

  Future<void> _handOff({
    required AggregatedItem item,
    required MediaServerClient client,
    required StreamResolutionResult resolution,
    required QualityCap? cap,
    required bool throughPhone,
    required bool live,
    required int? startPositionTicks,
  }) async {

    var streamUrl = resolution.streamUrl;
    if (cap != null) {
      streamUrl = withQualityCap(streamUrl, cap, forceEncode: live);
    }
    final token = client.accessToken;
    if (token != null &&
        token.isNotEmpty &&
        !streamUrl.toLowerCase().contains('api_key=') &&
        !streamUrl.toLowerCase().contains('apikey=')) {
      final separator = streamUrl.contains('?') ? '&' : '?';
      streamUrl =
          '$streamUrl$separator${client.serverType.tokenQueryParam}=${Uri.encodeComponent(token)}';
    }

    streamUrl = streamUrl.replaceFirst('?&', '?');

    // THE URL MUST BE ONE THE APPLE TV CAN FETCH (receiver_stream_url.dart).
    // With the phone paired to its home, the server's address in the app is
    // the phone's own loopback at home and away alike, and that is what the
    // resolver just joined the path to. At home the server's own home
    // address stands in for it. Through the tunnel the phone's own relay
    // does (round 19): bound on the phone's Wi-Fi address, it fetches each
    // piece from the loopback forwarder, which carries it home. With
    // neither to be had, the hand-off is refused in plain words.
    if (throughPhone && cap != null) {
      streamUrl = await _startRelay(streamUrl, client: client, cap: cap);
    } else {
      final localAddress = await _serverLocalAddress(client);
      final reachable = receiverReachableUrl(
        streamUrl,
        serverLocalAddress: localAddress,
      );
      if (reachable == null) {
        castDiag(
          'MTV-AIRPLAY refused: the stream is at '
          '${Uri.tryParse(streamUrl)?.host ?? '-'} and the server gave '
          '${localAddress == null ? 'no' : 'an unusable'} home address',
          level: LogLevel.warning,
        );
        throw const ReceiverCannotReachServer();
      }
      streamUrl = reachable;
    }

    // Host and shape only, never the query (it carries the token).
    final parsed = Uri.tryParse(streamUrl);
    castDiag(
      'MTV-AIRPLAY resolved host=${parsed?.host ?? '-'}:${parsed?.port ?? '-'} '
      'path=${_pathForLog(parsed)} method=${resolution.playMethod.name} '
      'container=${resolution.container ?? '-'} '
      'live=${resolution.liveStreamId != null} '
      'through=${throughPhone ? 'phone' : 'server'} '
      'cap=${cap ?? 'none'} '
      'position=${(startPositionTicks ?? 0) ~/ 10000000}s',
      level: LogLevel.info,
    );

    // The native side seeks once the item is ready, so the resolve above
    // stays at zero and the whole stream remains seekable. The phone's
    // player shows the show's words at once and its picture when fetched
    // (airplay_now_playing.dart; the owner 2026-11-07: "just says Moon TV with no
    // picture").
    final showing = airPlayNowPlayingFor(item);
    try {
      await _nativeAirPlay.loadAirPlay(
        url: streamUrl,
        title: showing.title,
        subtitle: showing.subtitle,
        description: showing.description,
        positionTicks: startPositionTicks ?? 0,
      );
    } catch (_) {
      await _closeRelay('load failed');
      rethrow;
    }
    // Heard at home as well as through the phone: a live stream ends with
    // the hand-off either way.
    _listenForEnd();
    castDiag('MTV-AIRPLAY loadAirPlay returned', level: LogLevel.info);
    final generation = ++_artworkGeneration;
    unawaited(_sendArtwork(showing, client, generation));

    await _native.showAirPlayRoutePicker();
  }

  int _artworkGeneration = 0;

  /// The widest picture asked of the server, and the most bytes taken.
  static const int artworkMaxWidth = 600;
  static const int artworkMaxBytes = 3 << 20;

  /// Fetches the show's picture through the app's own connection (the
  /// phone's, so its loopback address is right here) and hands it to the
  /// phone's player. Never in the way of playback: after the load, bounded
  /// in size and time, dropped when a newer hand-off has started.
  Future<void> _sendArtwork(
    AirPlayNowPlaying showing,
    MediaServerClient client,
    int generation,
  ) async {
    final imageItemId = showing.imageItemId;
    if (imageItemId == null || imageItemId.isEmpty) {
      castDiag('MTV-AIRPLAY artwork none for this item');
      return;
    }
    try {
      final url = client.imageApi.getPrimaryImageUrl(
        imageItemId,
        maxWidth: artworkMaxWidth,
        tag: showing.imageTag,
      );
      final uri = Uri.parse(url);
      final dio = Dio(
        BaseOptions(
          responseType: ResponseType.bytes,
          connectTimeout: const Duration(seconds: 8),
          receiveTimeout: const Duration(seconds: 8),
          headers: {
            'Authorization': buildServerAuthorizationHeader(
              scheme: client.serverType == ServerType.emby
                  ? 'Emby'
                  : 'MediaBrowser',
              deviceInfo: client.deviceInfo,
              accessToken: client.accessToken,
            ),
            ...AppTunnelService.headersFor(uri),
          },
        ),
      );
      try {
        final response = await dio.getUri<List<int>>(uri);
        final bytes = response.data;
        if (generation != _artworkGeneration) return;
        if (bytes == null || bytes.isEmpty || bytes.length > artworkMaxBytes) {
          castDiag('MTV-AIRPLAY artwork skipped bytes=${bytes?.length ?? 0}');
          return;
        }
        await _nativeAirPlay.setAirPlayArtwork(Uint8List.fromList(bytes));
        castDiag('MTV-AIRPLAY artwork sent bytes=${bytes.length}', level: LogLevel.info);
      } finally {
        dio.close();
      }
    } catch (e) {
      // The words are up already; the picture is the one thing missing.
      castDiag('MTV-AIRPLAY artwork not fetched', error: e);
    }
  }

  /// The relay path without its token, for the log.
  static String _pathForLog(Uri? uri) {
    if (uri == null) return '-';
    final split = splitRelayPath(uri.path);
    return split == null ? uri.path : '/r/<token>${split.path}';
  }

  Future<QualityCap> _capForReceiver() async {
    if (GetIt.instance.isRegistered<AdaptiveQualityService>()) {
      try {
        return await GetIt.instance<AdaptiveQualityService>().capForReceiverAway();
      } catch (e) {
        castDiag('receiver cap not read', error: e);
      }
    }
    return receiverCapAway(choice: VideoQuality.automatic);
  }

  /// Starts the relay for [streamUrl] (a server stream URL joined to the
  /// loopback forwarder's address) and returns the URL the receiver is
  /// handed. Throws [ReceiverCannotReachServer] when the phone has no
  /// address a receiver could reach, or the stream is not at the forwarder.
  Future<String> _startRelay(
    String streamUrl, {
    required MediaServerClient client,
    required QualityCap cap,
  }) async {
    final upstream = Uri.tryParse(streamUrl);
    if (upstream == null || !upstream.hasScheme) {
      throw const ReceiverCannotReachServer();
    }
    final address = await _relayAddress();
    if (address == null) {
      castDiag(
        'MTV-AIRPLAY refused: through the tunnel and the phone has no Wi-Fi '
        'address a receiver could reach',
        level: LogLevel.warning,
      );
      throw const ReceiverCannotReachServer();
    }
    final base = upstream.replace(path: '', query: null, fragment: null);
    final relay = await AirPlayRelay.start(
      bindAddress: address,
      upstreamBase: base,
      sessionPrefix: sessionPathPrefix(upstream.path),
      upstreamHeaders: AppTunnelService.headersFor(base),
      serverTokenKey: client.serverType.tokenQueryParam,
      serverToken: client.accessToken,
      diag: (message, {warning = false}) => castDiag(
        'MTV-AIRPLAY $message',
        level: warning ? LogLevel.warning : LogLevel.info,
      ),
    );
    _relay = relay;
    _relayCap = cap;
    _listenForEnd();
    return relay.publicUrlFor(upstream).toString();
  }

  /// The relay ends with the hand-off: the route left AirPlay, the system
  /// player was closed, or it never started (the native 20 s watchdog).
  void _listenForEnd() {
    _eventsSub ??= _nativeAirPlay.airPlayEventStream().listen((event) {
      if (event['kind'] != 'airPlay') return;
      final state = event['state'];
      if (state == 'disconnected' || state == 'handOffFailed') {
        unawaited(_endHandOff('$state'));
      }
    }, onError: (_) {});
  }

  /// The hand-off is over: its relay closes and its live stream, if it
  /// opened one, is closed on the server.
  Future<void> _endHandOff(String reason) async {
    await _closeRelay(reason);
    await _liveStream.end();
  }

  Future<void> _closeRelay(String reason) async {
    final relay = _relay;
    if (relay == null) return;
    await relay.close(reason);
    // Kept for the words after a failed hand-off (relaySession); replaced
    // by the next relay.
  }

  @override
  Future<void> play(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    await _nativeAirPlay.playAirPlay();
  }

  @override
  Future<void> pause(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    await _nativeAirPlay.pauseAirPlay();
  }

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    await _nativeAirPlay.seekAirPlay(positionTicks: positionTicks);
  }

  @override
  Future<void> stop(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    try {
      await _nativeAirPlay.stopAirPlay();
    } finally {
      await _endHandOff('stopped');
    }
  }

  @override
  Future<double?> getVolume(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    return null;
  }

  @override
  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
  }
}
