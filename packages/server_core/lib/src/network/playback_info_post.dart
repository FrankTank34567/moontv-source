import 'package:dio/dio.dart';

/// A `PlaybackInfo` request that was opening a live stream, and failed.
///
/// Its own type so a caller can tell a server fault from anything else by the
/// status, without parsing a sentence. [toString] keeps the wording the older
/// failure used (`PlaybackInfo failed for item ...: HTTP <status> <body>`),
/// because the capacity report still reads the server's own words out of it
/// ("Unable to find host to play channel" and the like).
class LiveStreamOpenException implements Exception {
  const LiveStreamOpenException({
    required this.itemId,
    this.statusCode,
    this.body,
    this.cause,
  });

  final String itemId;

  /// The HTTP status, or null when no answer came back at all (a timeout or
  /// a dropped connection).
  final int? statusCode;

  /// Whatever the server sent with the failure.
  final Object? body;

  /// The transport error underneath, for the log.
  final Object? cause;

  /// The server answered with a 5xx: it tried to open the stream and could
  /// not. On an antenna channel that is the tuner getting nothing.
  bool get isServerFault => statusCode != null && statusCode! >= 500;

  @override
  String toString() {
    final status = statusCode == null
        ? 'no answer (${cause is DioException ? (cause as DioException).type.name : cause})'
        : 'HTTP $statusCode';
    return 'PlaybackInfo failed for item $itemId: $status ${body ?? ''}'.trim();
  }
}

/// Posts `/Items/{id}/PlaybackInfo`, falling back to a smaller body when a
/// strict server rejects the full one. Shared by the Jellyfin and Emby APIs,
/// which carried identical copies of this.
///
/// THE FALLBACK IS A RETRY, AND FOR A LIVE CHANNEL A 5xx MUST NOT GET ONE.
///
/// Strict Jellyfin-compatible servers (remux) reject the full DeviceProfile
/// with 400 or 422, and a 500 was lumped in with them. For a film that costs
/// nothing: the server answers at once. For a live channel a 500 is the TUNER
/// failing, not the body being refused, and Jellyfin opens live streams one
/// at a time behind a single lock. Measured 2026-09-25 on the household's
/// server (jellyfin20260925.log, 00:06:43 to 00:08:14 local time): every open of a
/// channel 16 sub-channel spent 10.0 s getting zero bytes from the HDHomeRun
/// before `Error opening tuner` and the 500, and the app then sent the same
/// POST again straight away (moon-tv report 2026-09-24 22:06:53, "✗ POST ...
/// (500)" then "→ POST ..." within 2 ms). Each repeat queued another 10 s of
/// dead open in front of every other channel, which is how a tune to N.1
/// waited 25 s and a tune to N.1 never answered at all.
///
/// So when [opensLiveStream] is true only a 400 or 422, which the server
/// sends before it has touched a tuner, earns the next, smaller body. A 5xx,
/// a timeout or a dropped connection is thrown at once as a
/// [LiveStreamOpenException], and whether to ask again is the caller's
/// decision, made where the viewer is.
Future<Map<String, dynamic>> postPlaybackInfo(
  Dio dio,
  String itemId, {
  required Map<String, dynamic> body,
  required Map<String, dynamic> query,
  required String? userId,
  bool opensLiveStream = false,
}) async {
  Future<Map<String, dynamic>> post(Map<String, dynamic> data) async {
    final response = await dio.post(
      '/Items/$itemId/PlaybackInfo',
      data: data,
      queryParameters: query,
    );
    return response.data as Map<String, dynamic>;
  }

  bool rejectedBody(DioException e) {
    final status = e.response?.statusCode;
    if (status == 400 || status == 422) return true;
    return !opensLiveStream && status == 500;
  }

  LiveStreamOpenException liveFailure(DioException e) =>
      LiveStreamOpenException(
        itemId: itemId,
        statusCode: e.response?.statusCode,
        body: e.response?.data,
        cause: e,
      );

  try {
    return await post(body);
  } on DioException catch (e) {
    // Strict servers (e.g. remux) reject our full DeviceProfile with 400/422;
    // real Jellyfin/Emby return 200 and never reach here. Retry without the
    // profile, then with a bare body, before giving up.
    if (!rejectedBody(e)) {
      if (opensLiveStream) throw liveFailure(e);
      rethrow;
    }

    final withoutProfile = Map<String, dynamic>.from(body)
      ..remove('DeviceProfile');
    try {
      return await post(withoutProfile);
    } on DioException catch (e1) {
      if (opensLiveStream && !rejectedBody(e1)) throw liveFailure(e1);
      try {
        // The bare body still names a held live stream: without it the
        // server opens the channel again, one more consumer to close.
        return await post(<String, dynamic>{
          'UserId': ?userId,
          'AutoOpenLiveStream': true,
          'LiveStreamId': ?body['LiveStreamId'],
        });
      } on DioException catch (e2) {
        if (opensLiveStream) throw liveFailure(e2);
        throw Exception(
          'PlaybackInfo failed for item $itemId: '
          'HTTP ${e2.response?.statusCode} ${e2.response?.data}',
        );
      }
    }
  }
}
