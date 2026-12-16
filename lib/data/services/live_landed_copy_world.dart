/// [LandedCopyWorld] on this household's actual server. Translation only; the
/// decisions are in landed_copy_service.dart and want_planner.dart.
library;

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

import 'landed_copy_service.dart';

class LiveLandedCopyWorld implements LandedCopyWorld {
  LiveLandedCopyWorld(this._client);

  final MediaServerClient _client;

  /// The two shapes `HeldCopy.fromItemJson` reads. The episodes route sends
  /// neither unless asked, and an episode with no video stream grades as
  /// unknown, which would make every landing a refusal.
  static const String episodeFields = 'MediaSources,MediaStreams';

  @override
  Future<Map<String, dynamic>?> item(String itemId) async {
    try {
      return await _client.itemsApi.getItem(itemId);
    } on DioException catch (e) {
      // Gone again between the socket message and the read. Not an error.
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  @override
  Future<List<Map<String, dynamic>>> episodesOf(String seriesId) async {
    final response =
        await _client.itemsApi.getEpisodes(seriesId, fields: episodeFields);
    final items = response['Items'];
    if (items is! List) return const <Map<String, dynamic>>[];
    return <Map<String, dynamic>>[
      for (final item in items)
        if (item is Map) Map<String, dynamic>.from(item),
    ];
  }

  @override
  Future<Set<String>> playingNow() async {
    final sessions = await _client.sessionApi.getSessions();
    return <String>{
      for (final session in sessions)
        if (session['NowPlayingItem'] is Map &&
            (session['NowPlayingItem'] as Map)['Id'] is String)
          (session['NowPlayingItem'] as Map)['Id'] as String,
    };
  }

  @override
  Future<void> remove(String itemId) => _client.itemsApi.deleteItem(itemId);
}
