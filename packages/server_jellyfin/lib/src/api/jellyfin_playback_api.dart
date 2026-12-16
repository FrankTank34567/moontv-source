import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

class JellyfinPlaybackApi implements PlaybackApi, SecondaryPlaySessionApi {
  final Dio _dio;
  final String _baseUrl;

  JellyfinPlaybackApi(this._dio, this._baseUrl);

  @override
  Future<void> reportPlaybackStart(Map<String, dynamic> info) async {
    await _dio.post('/Sessions/Playing', data: info);
  }

  @override
  Future<void> reportPlaybackProgress(Map<String, dynamic> info) async {
    await _dio.post('/Sessions/Playing/Progress', data: info);
  }

  @override
  Future<void> reportPlaybackStopped(Map<String, dynamic> info) async {
    await _dio.post('/Sessions/Playing/Stopped', data: info);
  }

  @override
  Future<void> reportSecondaryPlaybackStart(
    Map<String, dynamic> info, {
    required String sessionDeviceId,
  }) async {
    await _dio.post('/Sessions/Playing',
        data: info, options: _asDevice(sessionDeviceId));
  }

  @override
  Future<void> reportSecondaryPlaybackProgress(
    Map<String, dynamic> info, {
    required String sessionDeviceId,
  }) async {
    await _dio.post('/Sessions/Playing/Progress',
        data: info, options: _asDevice(sessionDeviceId));
  }

  @override
  Future<void> reportSecondaryPlaybackStopped(
    Map<String, dynamic> info, {
    required String sessionDeviceId,
  }) async {
    await _dio.post('/Sessions/Playing/Stopped',
        data: info, options: _asDevice(sessionDeviceId));
  }

  static Options _asDevice(String sessionDeviceId) =>
      Options(extra: {serverSessionDeviceIdExtra: sessionDeviceId});

  @override
  Future<void> closeLiveStream(String liveStreamId) async {
    await _dio.post(
      '/LiveStreams/Close',
      queryParameters: {'LiveStreamId': liveStreamId},
    );
  }

  @override
  Future<void> stopActiveEncodings({
    required String deviceId,
    String? playSessionId,
  }) async {
    await _dio.delete(
      '/Videos/ActiveEncodings',
      queryParameters: {
        'deviceId': deviceId,
        if (playSessionId != null && playSessionId.isNotEmpty)
          'playSessionId': playSessionId,
      },
    );
  }

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool opensLiveStream = false,
  }) async {
    final body = <String, dynamic>{
      'UserId': ?userId,
      ...?requestBody,
    };

    final audioStreamIndex = requestBody?['AudioStreamIndex'] ?? requestBody?['audioStreamIndex'];
    final subtitleStreamIndex = requestBody?['SubtitleStreamIndex'] ?? requestBody?['subtitleStreamIndex'];
    final mediaSourceId = requestBody?['MediaSourceId'] ?? requestBody?['mediaSourceId'];
    final maxStreamingBitrate = requestBody?['MaxStreamingBitrate'] ?? requestBody?['maxStreamingBitrate'];
    final liveStreamId = requestBody?['LiveStreamId'] ?? requestBody?['liveStreamId'];

    final query = <String, dynamic>{
      'userId': ?userId,
      'startTimeTicks': ?startTimeTicks,
      'audioStreamIndex': ?audioStreamIndex?.toString(),
      'subtitleStreamIndex': ?subtitleStreamIndex?.toString(),
      'mediaSourceId': ?mediaSourceId,
      'maxStreamingBitrate': ?maxStreamingBitrate?.toString(),
      'liveStreamId': ?liveStreamId?.toString(),
    };

    return postPlaybackInfo(
      _dio,
      itemId,
      body: body,
      query: query,
      userId: userId,
      opensLiveStream: opensLiveStream,
    );
  }

  @override
  String getStreamUrl(
    String itemId, {
    String? mediaSourceId,
    String? audioStreamIndex,
    String? subtitleStreamIndex,
    String? liveStreamId,
  }) {
    final params = <String, String>{
      'MediaSourceId': ?mediaSourceId,
      'AudioStreamIndex': ?audioStreamIndex,
      'SubtitleStreamIndex': ?subtitleStreamIndex,
      'LiveStreamId': ?liveStreamId,
      'Static': 'true',
    };
    final query = params.entries.map((e) => '${e.key}=${e.value}').join('&');
    return '$_baseUrl/Videos/$itemId/stream?$query';
  }
}
