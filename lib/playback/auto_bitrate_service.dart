import 'dart:async';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../data/offline/connectivity_aware_media_server_client.dart';
import '../data/services/log_service.dart';
import '../data/services/media_server_client_factory.dart';

/// Measures what the link to the active server can carry, so an Auto bitrate
/// setting means a measured ceiling instead of none at all. Left uncapped the
/// server is asked for the highest quality it can encode, which makes every
/// remote transcode the heaviest job the machine can produce.
///
/// Jellyfin and Emby both serve a throwaway body from BitrateTest, and the
/// time it takes to arrive gives bits per second.
class AutoBitrateService {
  AutoBitrateService(this._clientFactory);

  final MediaServerClientFactory _clientFactory;

  static const _testBytes = 2500000;
  static const _requestTimeout = Duration(seconds: 8);
  static const _cacheLifetime = Duration(minutes: 15);

  /// Leaves room under what the link actually managed, since a stream has to
  /// share it with everything else the device is doing.
  static const _safetyFactor = 0.8;

  final _cache = <String, ({int bps, DateTime measuredAt})>{};
  final _inFlight = <String, Future<int?>>{};

  /// Bits per second the active server can deliver, or null when nothing
  /// could be measured, which leaves the request uncapped as before.
  Future<int?> measuredBpsForActiveServer() {
    if (_clientFactory.clients.isEmpty) return Future.value(null);
    // Offline playback would otherwise wait out the probe's timeout before
    // the local file starts.
    if (shouldUseOfflineCatalog()) return Future.value(null);
    final client = _clientFactory.getActiveClient();

    final key = client.baseUrl;
    final cached = _cache[key];
    if (cached != null &&
        DateTime.now().difference(cached.measuredAt) < _cacheLifetime) {
      return Future.value(cached.bps);
    }

    // One measurement per server at a time, so a burst of plays does not
    // spend the link on its own tests.
    return _inFlight[key] ??= _measure(client).whenComplete(() {
      _inFlight.remove(key);
    });
  }

  /// A fresh measurement, ignoring the cache (Automatic quality's step-up
  /// check while playing). Null when nothing could be measured.
  Future<int?> remeasureActiveServer() {
    if (_clientFactory.clients.isEmpty) return Future.value(null);
    if (shouldUseOfflineCatalog()) return Future.value(null);
    final client = _clientFactory.getActiveClient();
    _cache.remove(client.baseUrl);
    return measuredBpsForActiveServer();
  }

  Future<int?> _measure(MediaServerClient client) async {
    // The probe runs on its own client, so without these lines it is
    // invisible in the network log and a start waiting on it looks hung.
    final log = GetIt.instance<LogService>();
    log.log(LogCategory.playback, 'Auto bitrate: measuring');
    final base = client.baseUrl.endsWith('/')
        ? client.baseUrl.substring(0, client.baseUrl.length - 1)
        : client.baseUrl;

    final dio = Dio(
      BaseOptions(
        responseType: ResponseType.bytes,
        receiveTimeout: _requestTimeout,
        connectTimeout: _requestTimeout,
        // NOT X-Emby-Token. That was here on the belief that "both server
        // types accept this one, so the measurement does not need to know
        // which it is talking to." Jellyfin 12 does not accept it: measured
        // 2026-09-14 against the live server, X-Emby-Token answers 401 with a
        // zero-length body while the scheme header below answers 200 with the
        // full payload. The measurement therefore failed on EVERY attempt,
        // returned null, and left the device profile with no
        // MaxStreamingBitrate at all. The consequence was not a missing
        // ceiling, it was a floor: with no video bitrate to work from the
        // server advertises an HLS variant whose BANDWIDTH is the audio
        // bitrate alone (192000) and scales the picture to 416x234. A 720p
        // broadcast recording played at 416x234, and nothing logged an error
        // because a failed measurement is a normal, quiet null here.
        headers: {
          'Authorization': buildServerAuthorizationHeader(
            scheme: client.serverType == ServerType.emby
                ? 'Emby'
                : 'MediaBrowser',
            deviceInfo: client.deviceInfo,
            accessToken: client.accessToken,
          ),
        },
      ),
    );

    try {
      final stopwatch = Stopwatch()..start();
      final response = await dio.get<List<int>>(
        '$base/Playback/BitrateTest?size=$_testBytes',
      );
      stopwatch.stop();

      final bytes = response.data?.length ?? 0;
      final seconds = stopwatch.elapsedMicroseconds / 1000000;
      // A body that arrived short measures the server giving up, not the link.
      if (bytes < _testBytes ~/ 4 || seconds <= 0) return null;

      final bps = (bytes * 8 / seconds * _safetyFactor).round();
      _cache[client.baseUrl] = (bps: bps, measuredAt: DateTime.now());
      log.log(LogCategory.playback, 'Auto bitrate: measured ${bps}bps');
      return bps;
    } catch (e) {
      log.log(LogCategory.playback, 'Auto bitrate: measurement failed ($e)');
      return null;
    } finally {
      dio.close();
    }
  }
}
