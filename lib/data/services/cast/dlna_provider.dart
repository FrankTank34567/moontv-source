import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

import '../../../util/platform_detection.dart';
import '../../../playback/device_profile_builder.dart';
import '../../models/aggregated_item.dart';
import '../app_tunnel_service.dart';
import '../log_service.dart' show LogLevel;
import '../media_server_client_factory.dart';
import 'airplay_relay.dart';
import 'airplay_relay_host.dart';
import 'airplay_relay_rules.dart';
import 'cast_provider.dart';
import 'cast_target.dart';
import 'cast_transport_controls.dart';
import 'native_dlna_channel.dart';
import 'receiver_live_stream.dart';
import 'receiver_stream_url.dart' show ReceiverCannotReachServer;

/// Starts the relay a DLNA renderer is handed (replaceable in tests, which
/// bind it on loopback).
typedef DlnaRelayStarter =
    Future<AirPlayRelay> Function({
      required String bindAddress,
      required Uri upstreamBase,
      required String sessionPrefix,
      required Map<String, String> upstreamHeaders,
      required String? serverTokenKey,
      required String? serverToken,
      required Duration idleTimeout,
      required void Function(String message, {bool warning}) diag,
    });

Future<AirPlayRelay> _startRelay({
  required String bindAddress,
  required Uri upstreamBase,
  required String sessionPrefix,
  required Map<String, String> upstreamHeaders,
  required String? serverTokenKey,
  required String? serverToken,
  required Duration idleTimeout,
  required void Function(String message, {bool warning}) diag,
}) => AirPlayRelay.start(
  bindAddress: bindAddress,
  upstreamBase: upstreamBase,
  sessionPrefix: sessionPrefix,
  upstreamHeaders: upstreamHeaders,
  serverTokenKey: serverTokenKey,
  serverToken: serverToken,
  idleTimeout: idleTimeout,
  diag: diag,
);

class DlnaProvider implements CastProvider, CastTransportControls {
  final NativeDlnaChannel _native;
  final MediaServerClientFactory _clientFactory;

  static final Logger _logger = Logger();

  DlnaProvider(
    this._native,
    this._clientFactory, {
    MediaStreamResolver Function(MediaServerClient client)? resolverFor,
    ReceiverLiveStream? liveStream,
    Future<String?> Function()? relayAddress,
    DlnaRelayStarter? startRelay,
  })  : _resolverFor = resolverFor,
        _liveStream = liveStream ?? ReceiverLiveStream(),
        _relayAddress = relayAddress ?? AirPlayRelayHost.addressNow,
        _relayStarter = startRelay ?? _startRelay;

  /// The phone's Wi-Fi address for the relay, replaceable in tests.
  final Future<String?> Function() _relayAddress;
  final DlnaRelayStarter _relayStarter;

  /// The relay of the current hand-off (security review 2026-11-17, M5).
  AirPlayRelay? _relay;

  /// A paused renderer may hold no request open; the relay waits this long.
  static const relayIdleTimeout = Duration(minutes: 45);

  /// The resolver for a hand-off's server, replaceable in tests.
  final MediaStreamResolver Function(MediaServerClient client)? _resolverFor;

  /// A live channel's stream for the renderer: written down, held and
  /// closed when the hand-off ends (review 2026-11-11, finding 3).
  final ReceiverLiveStream _liveStream;

  StreamSubscription<Map<String, dynamic>>? _eventsSub;

  /// The renderer went away (stopped, or unreachable): the live stream it
  /// was playing is closed.
  void _listenForEnd() {
    _eventsSub ??= _native.dlnaEventStream().listen((event) {
      if (event['kind'] != 'dlna') return;
      if (event['state'] == 'disconnected') {
        unawaited(_closeRelay('renderer disconnected'));
        unawaited(_liveStream.end());
      }
    }, onError: (_) {});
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
  Set<CastTargetKind> get supportedKinds => {CastTargetKind.dlna};

  @override
  Set<CastTargetKind> get controllableKinds => {CastTargetKind.dlna};

  @override
  Future<List<CastTarget>> discoverTargets(AggregatedItem item) async {
    if (!PlatformDetection.isAndroid && !PlatformDetection.isIOS) {
      return const [];
    }

    try {
      return await _native.discoverDlnaTargets();
    } catch (e, st) {
      _logger.w('DLNA discovery failed', error: e, stackTrace: st);
      return const [];
    }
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
    final client =
        _clientFactory.getClientIfExists(item.serverId) ?? GetIt.instance<MediaServerClient>();
    final hasExplicitIndices = audioStreamIndex != null || subtitleStreamIndex != null;
    // A live channel's answer opens a stream on the server that only the
    // renderer plays: written down and held until the hand-off ends (and a
    // new hand-off ends the last one's first).
    final resolution = await _liveStream.resolve(
      item,
      () => _resolverForClient(client).resolve(
        item,
        deviceProfile: DeviceProfileBuilder.build(),
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        mediaSourceId: mediaSourceId,
        enableDirectPlay: !hasExplicitIndices,
        enableDirectStream: !hasExplicitIndices,
      ),
    );
    try {
      await _handOff(target, client, item, resolution, startPositionTicks);
    } catch (_) {
      // Whatever stopped the hand-off, nothing will play the stream.
      await _closeRelay('hand-off failed');
      await _liveStream.end();
      rethrow;
    }
  }

  Future<void> _handOff(
    CastTarget target,
    MediaServerClient client,
    AggregatedItem item,
    StreamResolutionResult resolution,
    int? startPositionTicks,
  ) async {
    // The renderer is handed the phone's relay, never the server's URL
    // (security review 2026-11-17, M5): the server's URL carries the
    // viewer's token, and a device on the LAN that calls itself a television
    // would have the account. The relay listens on the phone's Wi-Fi address
    // only, answers only this session's 128-bit token and one directory on
    // the server, puts the server's token back on its own upstream request
    // and strips it from everything the renderer sees (airplay_relay.dart).
    final streamUrl = await _relayUrlFor(resolution.streamUrl, client);

    await _native.playToDlnaDevice(
      targetId: target.id,
      streamUrl: streamUrl,
      title: item.name,
      startPositionTicks: startPositionTicks,
    );
    _listenForEnd();
  }

  Future<String> _relayUrlFor(String serverUrl, MediaServerClient client) async {
    final upstream = Uri.tryParse(serverUrl);
    if (upstream == null || !upstream.hasScheme) {
      throw const ReceiverCannotReachServer();
    }
    final address = await _relayAddress();
    if (address == null) {
      castDiag(
        'MTV-DLNA refused: the phone has no Wi-Fi address a renderer could reach',
        level: LogLevel.warning,
      );
      throw const ReceiverCannotReachServer();
    }
    await _closeRelay('new hand-off');
    final base = upstream.replace(path: '', query: null, fragment: null);
    final relay = await _relayStarter(
      bindAddress: address,
      upstreamBase: base,
      sessionPrefix: sessionPathPrefix(upstream.path),
      upstreamHeaders: AppTunnelService.headersFor(base),
      serverTokenKey: client.serverType.tokenQueryParam,
      serverToken: client.accessToken,
      idleTimeout: relayIdleTimeout,
      diag: (message, {warning = false}) => castDiag(
        'MTV-DLNA $message',
        level: warning ? LogLevel.warning : LogLevel.info,
      ),
    );
    _relay = relay;
    return relay.publicUrlFor(upstream).toString();
  }

  Future<void> _closeRelay(String reason) async {
    final relay = _relay;
    _relay = null;
    if (relay != null) await relay.close(reason);
  }

  @override
  Future<void> pause(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    await _native.pauseDlna();
  }

  @override
  Future<void> play(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    await _native.playDlna();
  }

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    await _native.seekDlna(positionTicks: positionTicks);
  }

  @override
  Future<void> stop(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    try {
      await _native.stopDlna();
    } finally {
      await _closeRelay('stopped');
      await _liveStream.end();
    }
  }

  @override
  Future<double?> getVolume(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    return _native.getDlnaVolume();
  }

  @override
  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    await _native.setDlnaVolume(volume: volume);
  }
}
