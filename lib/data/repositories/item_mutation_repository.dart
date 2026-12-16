import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';

class ItemMutationRepository {
  final MediaServerClient _client;

  ItemMutationRepository(this._client);

  Future<void> setFavorite(String itemId, {required bool isFavorite}) async {
    if (isFavorite) {
      await _client.userLibraryApi.markFavorite(itemId);
    } else {
      await _client.userLibraryApi.unmarkFavorite(itemId);
    }
  }

  Future<void> setPlayed(String itemId, {required bool isPlayed}) async {
    if (isPlayed) {
      await _client.userLibraryApi.markPlayed(itemId);
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setItemSubtitleStreamIndex(itemId, null);
      await prefs.setItemAudioStreamIndex(itemId, null);
    } else {
      await _client.userLibraryApi.unmarkPlayed(itemId);
    }
  }

  /// Start over, the part that changes the state of the thing.
  ///
  /// One call, one meaning, three callers: the Start over control in the
  /// drawer over a playing file (appletv_player_host_screen.dart), the Start
  /// over button on the item overview (item_detail_screen.dart) and the
  /// "Start from the Beginning" row in a card's context menu
  /// (context_action.dart). Owner, 2026-09-18: "all three should wipe,
  /// pressing start over is clear intent to change the state of the show."
  ///
  /// Until then the three disagreed: the context row forgot the resume point
  /// and the watched mark, the other two seeked to zero and left both alone,
  /// so the same words did two different things depending on where the
  /// viewer pressed them. This is the one place that says what they mean.
  ///
  /// What it forgets: the stored resume point AND the watched mark, both at
  /// once, because the server keeps them as one record. Jellyfin and Emby
  /// both answer an unmark by zeroing the position, the play count and the
  /// played flag together, and there is no call that clears the position on
  /// its own. On a series or a box set the server applies it to everything
  /// underneath, so starting a show over really does start the show over.
  ///
  /// It does not seek and it does not play. Each caller does its own half of
  /// that, because what "from the beginning" means differs by surface (the
  /// first frame of the file that is playing, S1 E1 of a series). The
  /// per-item audio and subtitle choices are deliberately left alone: the
  /// viewer said start over, not forget how I like to watch this.
  Future<void> startOver(String itemId) async {
    await _client.userLibraryApi.unmarkPlayed(itemId);
  }

  Future<void> setRating(String itemId, {required bool likes}) async {
    await _client.userLibraryApi.updateUserRating(itemId, likes: likes);
  }

  Future<void> setNumericRating(String itemId, {required double rating}) async {
    await _client.userLibraryApi.updateNumericUserRating(
      itemId,
      rating: rating,
    );
  }

  Future<void> clearRating(String itemId) async {
    await _client.userLibraryApi.deleteUserRating(itemId);
  }

  Future<void> addToCollection(String collectionId, List<String> itemIds) async {
    await _client.itemsApi.addToCollection(collectionId, itemIds);
  }

  Future<Map<String, dynamic>> createCollection({
    required String name,
    List<String>? itemIds,
  }) async {
    return _client.itemsApi.createCollection(name: name, itemIds: itemIds);
  }

  Future<void> refreshMetadata(
    String itemId, {
    bool? recursive,
    bool? replaceAllMetadata,
    bool? replaceAllImages,
    MetadataRefreshMode metadataRefreshMode = MetadataRefreshMode.defaultRefresh,
    MetadataRefreshMode imageRefreshMode = MetadataRefreshMode.defaultRefresh,
  }) async {
    await _client.adminItemsApi.refreshItem(
      itemId,
      recursive: recursive,
      replaceAllMetadata: replaceAllMetadata,
      replaceAllImages: replaceAllImages,
      metadataRefreshMode: metadataRefreshMode,
      imageRefreshMode: imageRefreshMode,
    );
  }
}
