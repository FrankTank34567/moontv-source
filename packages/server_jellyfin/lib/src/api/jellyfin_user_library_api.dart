import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'jellyfin_item_fields.dart';

class JellyfinUserLibraryApi implements UserLibraryApi, PlaceKeepingApi {
  final Dio _dio;

  JellyfinUserLibraryApi(this._dio);

  @override
  bool get supportsNumericUserRatings => true;

  @override
  Future<void> markFavorite(String itemId) async {
    await _dio.post('/UserFavoriteItems/$itemId');
  }

  @override
  Future<void> unmarkFavorite(String itemId) async {
    await _dio.delete('/UserFavoriteItems/$itemId');
  }

  @override
  Future<void> markPlayed(String itemId) async {
    await _dio.post('/UserPlayedItems/$itemId');
  }

  @override
  Future<void> unmarkPlayed(String itemId) async {
    await _dio.delete('/UserPlayedItems/$itemId');
  }

  /// `POST /UserItems/{itemId}/UserData` (operation UpdateItemUserData) with
  /// only `Played`: Jellyfin's `UserDataManager.SaveUserData` writes each
  /// field of `UpdateUserItemDataDto` only when it is present.
  @override
  Future<void> clearPlayedFlag(String itemId) async {
    await _dio.post('/UserItems/$itemId/UserData', data: {'Played': false});
  }

  /// The same call ([clearPlayedFlag]) with the position too: both fields
  /// of `UpdateUserItemDataDto`, each written only because it is present
  /// (route `UserItems/{itemId}/UserData`, operation UpdateItemUserData, in
  /// the remote site's Jellyfin 12.1.0 `Jellyfin.Api.dll`, read 2026-11-14).
  @override
  Future<void> keepPlace(String itemId, {required int positionTicks}) async {
    await _dio.post('/UserItems/$itemId/UserData', data: {
      'Played': false,
      'PlaybackPositionTicks': positionTicks,
    });
  }

  @override
  Future<void> updateUserRating(String itemId, {required bool likes}) async {
    await _dio.post('/UserItems/$itemId/Rating', queryParameters: {
      'Likes': likes,
    });
  }

  @override
  Future<void> updateNumericUserRating(
    String itemId, {
    required double rating,
  }) async {
    await _dio.post('/UserItems/$itemId/UserData', data: {'Rating': rating});
  }

  @override
  Future<void> deleteUserRating(String itemId) async {
    await _dio.delete('/UserItems/$itemId/Rating');
  }

  @override
  Future<Map<String, dynamic>> getItem(String itemId) async {
    final response = await _dio.get('/Items/$itemId', queryParameters: {
      'Fields': kItemFields,
    });
    return response.data as Map<String, dynamic>;
  }
}
