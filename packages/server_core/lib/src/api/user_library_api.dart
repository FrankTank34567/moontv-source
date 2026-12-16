abstract class UserLibraryApi {
  bool get supportsNumericUserRatings;
  Future<void> markFavorite(String itemId);
  Future<void> unmarkFavorite(String itemId);
  Future<void> markPlayed(String itemId);
  Future<void> unmarkPlayed(String itemId);

  /// Clears the played flag and nothing else: the resume position, play
  /// count and last-played date stay as they are. [unmarkPlayed] zeroes all
  /// of those together, which is right for Start over and wrong for a
  /// rewatch that is simply under way.
  Future<void> clearPlayedFlag(String itemId);
  Future<void> updateUserRating(String itemId, {required bool likes});
  Future<void> updateNumericUserRating(String itemId, {required double rating});
  Future<void> deleteUserRating(String itemId);
  Future<Map<String, dynamic>> getItem(String itemId);
}

/// A server that takes a viewer's place in an item as the client says it:
/// not played, at this position. For an item whose running time the server
/// does not know (a recording still being written), which Jellyfin marks
/// played at position 0 on every progress report and stop.
abstract interface class PlaceKeepingApi {
  Future<void> keepPlace(String itemId, {required int positionTicks});
}
