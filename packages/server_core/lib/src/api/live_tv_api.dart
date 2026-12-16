/// A server that can list its channels with their tags and nothing else.
///
/// The plain channel list carries each channel's current programme, images
/// and user data, none of which a reader of the tags wants: on the
/// household's Jellyfin (812 channels, 2026-11-13) that list was 1.1 MB and
/// 0.72 s, and the tags alone 248 KB and 0.04 s. A capability rather than a
/// new parameter on [LiveTvApi.getChannels], so every other implementation
/// (and every test fake) stays as it is and simply falls back to the full list.
abstract interface class ChannelTagsApi {
  /// Every channel the user can see, each with at least `Id` and `Tags`.
  Future<Map<String, dynamic>> getChannelTags({String? userId});
}

abstract class LiveTvApi {
  Future<Map<String, dynamic>> getChannels({
    int? startIndex,
    int? limit,
    String? sortBy,
    String? sortOrder,
    String? fields,
    bool? enableTotalRecordCount,
    String? userId,
  });

  /// [isSports] true asks the server for sports programmes only (the guide's
  /// own `IsSports` flag), which is how the Live sports row and the Top Shelf
  /// read a day of games without the whole guide.
  Future<Map<String, dynamic>> getGuide({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? channelIds,
    String? fields,
    bool? enableTotalRecordCount,
    bool? enableImages,
    bool? enableUserData,
    String? userId,
    bool? isSports,
  });

  /// [isAiring] has to be true for the server to recommend anything. Without
  /// it the endpoint falls back to a plain guide listing sorted by start date,
  /// which is neither filtered to what is on right now nor ranked.
  Future<Map<String, dynamic>> getRecommendedPrograms({
    int? limit,
    bool? isAiring,
  });

  /// [isInProgress] true lists only recordings still being written. The
  /// server's `ChannelId` filter is not honoured on this endpoint (measured
  /// 2026-09-25: a channel with no recording still returned the one in
  /// progress), and the rows carry no `ChannelId`, so a caller matches a row
  /// to a channel by its `TimerId`.
  Future<Map<String, dynamic>> getRecordings({
    int? limit,
    String? fields,
    bool? enableImages,
    bool? isSeries,
    bool? isMovie,
    bool? isSports,
    bool? isKids,
    bool? isInProgress,
  });

  Future<Map<String, dynamic>> getTimers();

  /// The bookings one series rule has made, cancelled ones included: what
  /// the guide reads to say why a showing the rule covers will not record.
  /// Only that rule's, so the answer is a few kilobytes rather than every
  /// booking in the house with its programme attached.
  Future<Map<String, dynamic>> getTimersForSeries(String seriesTimerId);

  Future<Map<String, dynamic>> getSeriesTimers();

  Future<void> createTimer(String programId);

  /// Records every showing of a program's series, not just this one.
  Future<void> createSeriesTimer(String programId);

  Future<void> cancelTimer(String timerId);

  Future<void> cancelSeriesTimer(String seriesTimerId);

  /// Reads one timer, whole.
  ///
  /// Needed because [updateTimer] replaces rather than merges: the only safe
  /// way to change one field is to read the object, change that field, and
  /// send the rest back untouched.
  Future<Map<String, dynamic>> getTimer(String timerId);

  /// Saves changed settings on an existing one-off timer.
  ///
  /// [body] must be the WHOLE timer object with the edited fields replaced,
  /// for the same reason [updateSeriesTimer] says so.
  ///
  /// Measured against the live server on 2026-09-13 with a timer created and
  /// deleted for the purpose: `POST /LiveTv/Timers/{id}` answered 204 and the
  /// changed `PostPaddingSeconds` read back on the next GET.
  Future<void> updateTimer(String timerId, Map<String, dynamic> body);

  /// Saves changed settings on an existing series timer.
  ///
  /// [body] must be the WHOLE timer object with the edited fields replaced --
  /// these servers replace rather than merge, so sending a partial object
  /// silently resets everything it omits.
  Future<void> updateSeriesTimer(String seriesTimerId, Map<String, dynamic> body);
}
