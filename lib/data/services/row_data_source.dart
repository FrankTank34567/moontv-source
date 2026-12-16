import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';
import 'package:dio/dio.dart';

import '../../preference/home_section_config.dart';
import '../../preference/user_preferences.dart';
import '../../preference/preference_constants.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';
import '../utils/bounded_concurrency.dart';
import '../utils/latest_media_row_normalizer.dart';
import '../utils/genre_browse_utils.dart';
import '../utils/next_up_cutoff.dart';
import '../utils/next_up_enrichment.dart';
import '../utils/playlist_utils.dart';
import '../utils/started_recordings.dart';
import 'package:flutter/foundation.dart';
import '../../util/memory_pressure.dart';
import '../../util/mtv_probe.dart';
import 'age_scope_guide.dart';
import 'voice_commands.dart';
import '../repositories/seerr_repository.dart';
import '../repositories/unified_search_repository.dart';
import '../repositories/user_views_repository.dart';
import '../../preference/seerr_preferences.dart';
import '../viewmodels/seerr_discover_view_model.dart';
import '../viewmodels/live_tv_guide_view_model.dart';
import '../viewmodels/recordings_view_model.dart'
    show RecordingItem, dvrRootsFromConfiguration, isRecordedByTheBox;
import 'custom_external_lists_service.dart';
import 'hidden_channels.dart';
import 'live_sports.dart';
import 'items_by_ids.dart';
import 'plugin_sync_service.dart';

class RowDataSource {
  final MediaServerClient _client;

  static const _defaultLimit = 15;
  static const _maxItems = 100;
  static const _recordingsWindow = 500;
  static const _defaultSortBy = 'SortName';
  static const _defaultSortOrder = 'Ascending';
  static const _studioPageSize = 200;
  static const _genreArtworkConcurrency = 6;

  static const _fields =
      'DateCreated,Type,UserData,Overview,Genres,CommunityRating,CriticRating,'
      'OfficialRating,RunTimeTicks,ProductionYear,SeriesName,'
      'ParentIndexNumber,IndexNumber,Status,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,ParentThumbItemId,'
      'ParentThumbImageTag,SeriesId,SeriesPrimaryImageTag,'
      'ParentLogoItemId,ParentLogoImageTag,PrimaryImageTag,PrimaryImageAspectRatio,'
      // When a series' newest episode came, so the combined Recently Added
      // row puts a show by its newest episode (combineLatestMoviesAndShows).
      'DateLastMediaAdded,'
      // A recorded game's own title and the server's mark that it has its
      // own matchup picture (`MoonTvGame`; game_card_art.dart). Without it a
      // recorded game on Home drew its series' league card (the owner,
      // 2026-11-17): the item carries no genre to tell it is sport.
      'ProviderIds';
  static const _fallbackFields =
      'DateCreated,Type,UserData,OfficialRating,RunTimeTicks,ProductionYear,SeriesName,'
      'ParentIndexNumber,IndexNumber,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,ParentThumbItemId,'
      'ParentThumbImageTag,SeriesId,SeriesPrimaryImageTag,'
      'ParentLogoItemId,ParentLogoImageTag,PrimaryImageAspectRatio,ProviderIds';
  static const _minimalFields =
      'Type,UserData,RunTimeTicks,ProductionYear,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,SeriesId';

  // Cache for local recommendations to make them practically instantaneous
  static const int _recommendationCacheMaxEntries = 64;
  static final Map<String, List<Map<String, dynamic>>> _recommendationCache = {};

  /// When each pool was fetched. A pool carries what the viewer had watched
  /// at that moment, and a TV stays up for days: past
  /// [recommendationPoolFreshFor] it is asked for again, so last night's film
  /// stops being offered and one added since can be (Fable review
  /// 2026-11-29, M-L3).
  static final Map<String, DateTime> _recommendationCachedAt = {};
  static const Duration recommendationPoolFreshFor = Duration(minutes: 30);

  /// The clock the pools are aged by; tests replace it.
  @visibleForTesting
  static DateTime Function() debugRecommendationClock = DateTime.now;

  /// Whether a fresh pool is kept under [key], for tests.
  @visibleForTesting
  static bool debugHasFreshRecommendations(String key) =>
      _freshRecommendations(key) != null;

  static List<Map<String, dynamic>>? _freshRecommendations(String key) {
    final cached = _recommendationCache[key];
    if (cached == null) return null;
    final at = _recommendationCachedAt[key];
    if (at != null &&
        debugRecommendationClock().difference(at) < recommendationPoolFreshFor) {
      return cached;
    }
    _recommendationCache.remove(key);
    _recommendationCachedAt.remove(key);
    return null;
  }
  static final Map<String, List<AggregatedItem>> _scoredRecommendationsCache = {};

  /// Per-genre rarity weights, keyed by server and candidate item types. The
  /// library's genre histogram does not move while the app is open, so this
  /// is fetched once and reused by every row and every detail screen.
  static final Map<String, Map<String, double>> _genreRarityWeightCache = {};

  /// This household's Jellyfin reports 25 genres over 128 Movies and Series
  /// (measured 2026-09-20); the ceiling is only here so a pathological
  /// library cannot turn the histogram into a large response.
  static const int _genreHistogramLimit = 500;

  /// A pool or histogram already being fetched, by the same key as its cache,
  /// so a second row asking for it while the first request is out waits for
  /// that answer instead of sending its own. The cache alone only helps once
  /// the first answer is in, and Home starts its rows together: on the new
  /// Apple TV (2026-11-13) two Since you watched rows sent the same /Genres
  /// histogram twice, each 0.75 s on the server.
  static final Map<String, Future<List<Map<String, dynamic>>>>
  _recommendationInFlight = {};
  static final Map<String, Future<Map<String, double>>> _genreWeightsInFlight =
      {};

  /// The fields a recommendation candidate is scored on, without People.
  ///
  /// People is the costly one: on the household's Jellyfin (2026-11-13) a
  /// 40-title genre query took 0.69 s and 253 KB with People and 0.18 s and
  /// 72 KB without. Only a candidate that shares a person can score on
  /// People, and the people query is the one that finds those (the source's
  /// directors, writers and first ten actors), so that query alone asks for
  /// it ([_candidateFieldsWithPeople]). The one thing given up: a genre match
  /// sharing only an actor past the tenth no longer counts that actor.
  static const _candidateFields =
      'Genres,Tags,UserData,OfficialRating,ProductionYear,CommunityRating,Studios';
  static const _candidateFieldsWithPeople = '$_candidateFields,People';

  static void clearRecommendationCache() {
    _recommendationCache.clear();
    _recommendationCachedAt.clear();
    _scoredRecommendationsCache.clear();
    _genreRarityWeightCache.clear();
    _recommendationInFlight.clear();
    _genreWeightsInFlight.clear();
  }

  /// [key]'s pool from the cache, from a fetch already out for it, or from
  /// [fetch], which is then cached. A failed fetch caches nothing and throws
  /// to every caller waiting on it.
  static Future<List<Map<String, dynamic>>> _sharedRecommendationPool(
    String key,
    Future<List<Map<String, dynamic>>> Function() fetch,
  ) {
    final cached = _freshRecommendations(key);
    if (cached != null) return Future.value(cached);
    final running = _recommendationInFlight[key];
    if (running != null) return running;
    late final Future<List<Map<String, dynamic>>> future;
    future = () async {
      try {
        final items = await fetch();
        _cacheRecommendations(key, items);
        return items;
      } finally {
        if (identical(_recommendationInFlight[key], future)) {
          _recommendationInFlight.remove(key);
        }
      }
    }();
    _recommendationInFlight[key] = future;
    return future;
  }

  /// The list the Since you watched rows each pick one title from, shared by
  /// the rows of one Home load: row 1 takes the first title and row 2 the
  /// second of the SAME list. Each row used to fetch the whole list itself,
  /// the same three library queries with People twice over (0.39 s each on
  /// the server, over 1 s each with the rest of Home in flight, 2026-11-13),
  /// and with the Random source two rows could even land on the same title.
  ///
  /// Held for [_sinceYouWatchedBaseReuse], about one Home load; a failure is
  /// not held.
  final Map<String, ({DateTime at, Future<List<AggregatedItem>> items})>
  _sinceYouWatchedBase = {};
  static const _sinceYouWatchedBaseReuse = Duration(seconds: 60);

  Future<List<AggregatedItem>> _sharedSinceYouWatchedBase(
    String key,
    Future<List<AggregatedItem>> Function() fetch,
  ) {
    final now = DateTime.now();
    final held = _sinceYouWatchedBase[key];
    if (held != null && now.difference(held.at) < _sinceYouWatchedBaseReuse) {
      return held.items;
    }
    final future = fetch();
    final entry = (at: now, items: future);
    _sinceYouWatchedBase[key] = entry;
    future.catchError((Object _) {
      if (identical(_sinceYouWatchedBase[key], entry)) {
        _sinceYouWatchedBase.remove(key);
      }
      return const <AggregatedItem>[];
    });
    return future;
  }

  /// Memory warnings ([MemoryPressure.sheds]). One for the process, because
  /// the caches above are static and shared by every instance.
  static StreamSubscription<MemoryShed>? _memoryShedSub;

  /// Empties the recommendation caches on every memory warning (fix F11 of
  /// `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md`, row A10). Up to 64 lists
  /// of item maps have no expiry, an estimated 5 to 20 MB, and all of it is
  /// a shortcut: the next detail screen or row asks the server again.
  static void _listenForMemorySheds() {
    _memoryShedSub ??= MemoryPressure.instance.sheds.listen(
      (_) => clearRecommendationCache(),
    );
  }

  /// Drops the memory-warning subscription, so a test that installs its own
  /// [MemoryPressure.instance] gets a fresh one.
  @visibleForTesting
  static void debugResetMemoryShedListener() {
    _memoryShedSub?.cancel();
    _memoryShedSub = null;
  }

  /// Puts [items] in the recommendation cache under [key], for tests.
  @visibleForTesting
  static void debugCacheRecommendations(
    String key,
    List<Map<String, dynamic>> items,
  ) => _cacheRecommendations(key, items);

  /// How many recommendation lists are cached, for tests.
  @visibleForTesting
  static int get debugRecommendationCacheLength => _recommendationCache.length;

  static void _cacheRecommendations(String key, List<Map<String, dynamic>> items) {
    _recommendationCache.remove(key);
    _recommendationCache[key] = items;
    _recommendationCachedAt[key] = debugRecommendationClock();
    while (_recommendationCache.length > _recommendationCacheMaxEntries) {
      final oldest = _recommendationCache.keys.first;
      _recommendationCache.remove(oldest);
      _recommendationCachedAt.remove(oldest);
    }
  }

  // Cap image tags to one per type (server returns all by default)
  static const _imageTypes = 'Primary,Backdrop,Thumb,Banner';
  static const _imageTypeLimit = 1;

  // ParentIds that returned 401/403 (no library access) this session. They are
  // skipped on later requests so a restricted user does not repeatedly hit the
  // server with 401s, which can trip reverse-proxy Fail2Ban jails (#635).
  final Set<String> _accessDeniedParentIds = <String>{};

  RowDataSource(this._client) {
    _listenForMemorySheds();
  }

  ImageApi get imageApi => _client.imageApi;
  AppLocalizations get _l10n => currentAppLocalizations();

  bool _isAccessDenied(String? parentId) =>
      parentId != null && _accessDeniedParentIds.contains(parentId);

  void _recordIfAccessDenied(int statusCode, String? parentId) {
    if ((statusCode == 401 || statusCode == 403) && parentId != null) {
      _accessDeniedParentIds.add(parentId);
    }
  }

  /// A rejected request is worth one more try without the optional fields,
  /// since a server that has no name for one of them turns the whole call down
  /// rather than ignoring it.
  static bool _shouldRetryWithoutFields(int statusCode) =>
      statusCode == 400 || statusCode >= 500;

  Future<bool> hasLiveTvChannels() async {
    final response = await _client.liveTvApi.getChannels(
      limit: 1,
      enableTotalRecordCount: true,
    );
    final total = response['TotalRecordCount'] as int? ?? 0;
    return total > 0;
  }

  /// Ordered the same way as the guide, so a channel sits where the user
  /// expects to find it.
  ///
  /// A starred channel the household hid (Settings > Live TV > Channels) is
  /// left out: hidden means gone from everything a viewer is offered.
  Future<HomeRow> loadFavoritesChannels(String serverId) async {
    final response = await _client.liveTvApi.getChannels(
      fields: 'ImageTags,UserData,Tags',
    );
    final pairs = <(GuideChannel, AggregatedItem)>[];
    for (final item in _parseItems(response, serverId)) {
      if (!item.isFavorite) continue;
      final channel = GuideChannel.fromRawItem(item.rawData);
      if (channel.isHidden) continue;
      pairs.add((channel, item));
    }
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      final prefs = GetIt.instance<UserPreferences>();
      final sortBy = prefs.get(UserPreferences.liveTvChannelSortBy);
      final channelCompare = LiveTvGuideViewModel.comparatorFor(sortBy);
      pairs.sort((a, b) => channelCompare(a.$1, b.$1));
    }
    final items = [for (final pair in pairs) pair.$2];
    return HomeRow(
      id: 'liveTvFavorites',
      title: _l10n.favoriteChannels,
      items: items,
      rowType: HomeRowType.liveTvFavorites,
      totalCount: items.length,
    );
  }

  Future<HomeRow> loadOnNow(String serverId) async {
    final response = await _client.liveTvApi.getRecommendedPrograms(
      limit: _defaultLimit,
      isAiring: true,
    );
    return _buildRow(
      id: 'liveTvOnNow',
      title: _l10n.onNow,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.liveTvOnNow,
    );
  }

  /// What is on right now, ranked by the Unified Search plugin when the server
  /// has it: the viewer's own favorite channels first, then the learned set.
  /// The two lists stay two rows -- the plugin's contract lives in that split
  /// and the client does not undo it. A server without the plugin, or one that
  /// answers with nothing, keeps the server's own recommendations.
  ///
  /// Nothing on a channel the household hid (Settings > Live TV > Channels)
  /// is offered, in either row.
  Future<List<HomeRow>> loadOnNowRows(String serverId) async {
    final hiddenKnown = HiddenChannels.ensureLoaded(client: _client);
    var rows = await _loadOnNowRows(serverId);
    await hiddenKnown;
    // The age limit (2026-09-28): nothing on now that the profile may not
    // watch, even where the server's recommendation let it through.
    final ageScope = AgeScopeGuide.instance;
    if (ageScope.filters) {
      final now = DateTime.now();
      await ageScope.ensureCovered(now, now.add(const Duration(hours: 1)));
      rows = [
        for (final row in rows)
          if ([
            for (final item in row.items)
              if (ageScope.allowsProgrammeRow(item.rawData)) item,
          ]
              case final kept)
            kept.length == row.items.length
                ? row
                : row.copyWith(items: kept, totalCount: kept.length),
      ];
    }
    rows = [
      for (final row in rows)
        if (HiddenChannels.withoutHidden(row.items, (i) => i.channelId)
            case final items when items.isNotEmpty)
          items.length == row.items.length
              ? row
              : row.copyWith(items: items, totalCount: items.length),
    ];
    return _withLiveSportsArt(rows);
  }

  /// What is on [channelIds] from [from] to [to], as cards in the On Now
  /// row's shape, for Home to move a card on to when its programme ends
  /// (`on_now_roll.dart`). One guide read for those channels only; the age
  /// limit and the matchup pictures as [loadOnNowRows] applies them. The
  /// channels are ones already on the row, so the hidden list has nothing to
  /// add.
  Future<List<AggregatedItem>> loadOnNowSuccessors(
    String serverId,
    List<String> channelIds,
    DateTime from,
    DateTime to,
  ) async {
    if (channelIds.isEmpty) return const [];
    final response = await _client.liveTvApi.getGuide(
      startDate: from,
      endDate: to,
      channelIds: channelIds,
      fields: 'Overview,Genres,ChannelInfo,OfficialRating',
      enableImages: true,
      enableTotalRecordCount: false,
      userId: _client.userId,
    );
    var items = _parseItems(response, serverId);
    final ageScope = AgeScopeGuide.instance;
    if (ageScope.filters) {
      await ageScope.ensureCovered(from, to);
      items = [
        for (final item in items)
          if (ageScope.allowsProgrammeRow(item.rawData)) item,
      ];
    }
    final rows = await _withLiveSportsArt([
      HomeRow(
        id: 'liveTvOnNow',
        title: '',
        items: items,
        rowType: HomeRowType.liveTvOnNow,
        totalCount: items.length,
      ),
    ]);
    return rows.isEmpty ? items : rows.first.items;
  }

  /// A game on now draws the two-team matchup picture the Live sports row
  /// draws for it ([withLiveSportsArt]). The list is the one the Live sports
  /// row reads (held a quarter of an hour, one read shared); On Now waits for
  /// it two seconds at most, and without it the cards are as before.
  Future<List<HomeRow>> _withLiveSportsArt(List<HomeRow> rows) async {
    if (rows.isEmpty) return rows;
    LiveSportsList? list;
    try {
      list = await LiveSportsRepository.instance.load().timeout(
        const Duration(seconds: 2),
        onTimeout: () => LiveSportsRepository.instance.last,
      );
    } catch (_) {
      list = null;
    }
    final games = list?.games;
    if (games == null || games.isEmpty) return rows;
    return [
      for (final row in rows)
        row.copyWith(items: withLiveSportsArt(row.items, games)),
    ];
  }

  Future<List<HomeRow>> _loadOnNowRows(String serverId) async {
    final base = await loadOnNow(serverId);
    final ranked = await UnifiedSearchRepository(_client).onNow();
    // Kept for Siri's "What's on Moon TV" (round 10), said at once.
    if (ranked != null) VoiceCommands.publishOnNow(ranked);
    if (ranked == null || (ranked.favorites.isEmpty && ranked.learned.isEmpty)) {
      return base.items.isEmpty ? const <HomeRow>[] : [base];
    }

    // The ranking names programs by id; the cards need the real items. The
    // recommendation row already holds most of them, so only what is missing
    // is fetched.
    // "Worth a Look" is a suggestion only where the plugin learned something
    // (2026-10-17, read live): with ranking off, or for a profile with
    // nothing learned yet, the plugin hands back every programme on air (791
    // that afternoon), all scored 0 in channel-number order, and the row was
    // that list under a title promising a pick. Only programmes it scored
    // above nothing are offered, and as many as any other row holds; with
    // none, the server's own recommendation keeps its place. Three rows'
    // worth are looked up, best first, because not every programme the
    // plugin names comes back as an item (measured: 3 of the best 15).
    final learnedEntries = ranked.rankingEnabled
        ? ranked.learned
            .where((e) => (e.score ?? 0) > 0)
            .take(_defaultLimit * 3)
            .toList(growable: false)
        : const <OnNowItem>[];
    if (ranked.favorites.isEmpty && learnedEntries.isEmpty) {
      return base.items.isEmpty ? const <HomeRow>[] : [base];
    }

    final byId = {for (final item in base.items) item.id: item};
    final missing = <String>{
      for (final entry in [...ranked.favorites, ...learnedEntries])
        if ((entry.programId ?? '').isNotEmpty) entry.programId!,
    }..removeWhere(byId.containsKey);
    if (missing.isNotEmpty) {
      try {
        // In bounded requests: the ranking named 500 programmes on
        // 2026-09-24 and one request for all of them was a 17 KB URL the
        // server refused (414), twice per Home load.
        final response = await getItemsByIds(
          _client.itemsApi,
          missing.toList(),
          fields: _fields,
          enableImageTypes: _imageTypes,
          imageTypeLimit: _imageTypeLimit,
        );
        for (final item in _parseItems(response, serverId)) {
          byId[item.id] = item;
        }
      } catch (_) {
        // A program the server will not hand back as an item is dropped below
        // rather than drawn as a card that leads nowhere.
      }
    }

    List<AggregatedItem> itemsFor(List<OnNowItem> entries) => [
      for (final entry in entries) ?byId[entry.programId],
    ];

    // Each pick carries the plugin's account of its score, so Home can say
    // why it is there ("Because you watch Starport Harbor";
    // lib/ui/screens/home/home_reason.dart).
    List<AggregatedItem> picksFor(List<OnNowItem> entries) => [
      for (final entry in entries)
        if (byId[entry.programId] case final item?)
          entry.reason.trim().isEmpty
              ? item
              : AggregatedItem(
                  id: item.id,
                  serverId: item.serverId,
                  rawData: {
                    ...item.rawData,
                    kOnNowPickReasonKey: entry.reason,
                  },
                ),
    ];

    final favorites = itemsFor(ranked.favorites);
    final learned = picksFor(learnedEntries).take(_defaultLimit).toList();
    if (favorites.isEmpty && learned.isEmpty) {
      return base.items.isEmpty ? const <HomeRow>[] : [base];
    }

    return [
      if (favorites.isNotEmpty)
        HomeRow(
          id: 'liveTvOnNow',
          title: _l10n.onNow,
          items: favorites,
          rowType: HomeRowType.liveTvOnNow,
          totalCount: favorites.length,
        ),
      if (learned.isNotEmpty)
        HomeRow(
          id: 'onNowWorthALook',
          // TODO(l10n): the plugin's own name for the learned set.
          title: 'Worth a Look',
          items: learned,
          rowType: HomeRowType.liveTvOnNow,
          totalCount: learned.length,
        ),
    ];
  }

  /// DVR recordings, newest first with anything still recording pulled to the
  /// front.
  ///
  /// The server types a recording after whatever it recorded rather than after
  /// the DVR: a recorded news broadcast comes back as a Movie while a recorded
  /// episode comes back as an Episode carrying its SeriesName. Nothing here
  /// filters on type, so both reach the same cards every other row uses.
  ///
  /// Only what the DVR wrote, the rule the Recordings screen keeps
  /// ([isRecordedByTheBox]): this household's Shows and Movies libraries also
  /// hold the DVR's folders, so the feed hands back the whole library. Read
  /// live 2026-10-17: 2,052 rows, 238 of them recordings, and the Home row
  /// opened on Toy Box 5 and Daydream, films just delivered to the shelf.
  /// The feed comes newest first and cannot be paged, so the window is wide
  /// enough that a delivered series landing in one go (hundreds of library
  /// episodes, all "new") does not push the recordings out of it; the
  /// Recordings screen, which lists every recording, reads the whole feed.
  Future<HomeRow> loadRecordings(String serverId) async {
    final rootsFuture = _dvrRoots();
    final response = await _client.liveTvApi.getRecordings(
      limit: _recordingsWindow,
      fields: '$_fields,Path',
      enableImages: true,
    );
    final roots = await rootsFuture;
    final items = _parseItems(response, serverId)
        .where((item) =>
            isRecordedByTheBox(RecordingItem.fromJson(item.rawData), roots))
        .toList()
      ..sort((a, b) {
        final aRecording = _isRecordingInProgress(a);
        final bRecording = _isRecordingInProgress(b);
        if (aRecording != bRecording) return aRecording ? -1 : 1;
        final da = _recordingDateOf(a);
        final db = _recordingDateOf(b);
        if (da != null && db != null) return db.compareTo(da);
        if (da != null) return -1;
        if (db != null) return 1;
        return 0;
      });
    final limited = items.length > _defaultLimit
        ? items.take(_defaultLimit).toList()
        : items;
    return HomeRow(
      id: 'activeRecordings',
      title: _l10n.recordings,
      items: limited,
      rowType: HomeRowType.activeRecordings,
      totalCount: limited.length,
    );
  }

  /// The DVR's output folders (/System/Configuration/livetv), read once per
  /// data source; empty when the server will not say, which keeps every row.
  Future<List<String>>? _dvrRootsFuture;
  Future<List<String>> _dvrRoots() => _dvrRootsFuture ??= () async {
        try {
          return dvrRootsFromConfiguration(
            await _client.adminLiveTvApi.getLiveTvConfiguration(),
          );
        } catch (_) {
          return const <String>[];
        }
      }();

  static bool _isRecordingInProgress(AggregatedItem item) =>
      item.rawData['Status']?.toString() == 'InProgress';

  static DateTime? _recordingDateOf(AggregatedItem item) {
    final start = item.rawData['StartDate'];
    final created = item.rawData['DateCreated'];
    return DateTime.tryParse(start is String ? start : '') ??
        DateTime.tryParse(created is String ? created : '');
  }

  Future<HomeRow> loadResume(String serverId, {int? startIndex}) async {
    // The first page also carries a recording still being written that the
    // signed-in person started, which the server's list leaves out once it
    // has marked it played (started_recordings.dart). Read beside the list.
    final firstPage = (startIndex ?? 0) == 0;
    final recordingsFuture = firstPage
        ? _recordingsBeingWritten(serverId)
        : Future.value(const <AggregatedItem>[]);
    final response = await _getResumeItemsWithFallback(
      mediaTypes: 'Video',
      startIndex: startIndex,
      limit: _defaultLimit,
    );
    final row = _buildRow(
      id: 'resume',
      title: _l10n.continueWatching,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
    final recordings = await recordingsFuture;
    if (recordings.isEmpty) return row;
    final items = withStartedRecordings(
      row.items,
      recordings,
      now: DateTime.now(),
    );
    return row.copyWith(
      items: items,
      totalCount: row.totalCount + (items.length - row.items.length),
    );
  }

  /// The recordings still being written, as the signed-in person sees them
  /// (with their own play state), or none when they cannot be read. A
  /// handful at most: only what is recording right now.
  Future<List<AggregatedItem>> _recordingsBeingWritten(String serverId) async {
    try {
      final response = await _client.liveTvApi.getRecordings(
        isInProgress: true,
        fields: _fields,
        enableImages: true,
      );
      return _parseItems(response, serverId);
    } catch (_) {
      return const [];
    }
  }

  Future<HomeRow> loadResumeAudio(String serverId) async {
    final response = await _getResumeItemsWithFallback(
      mediaTypes: 'Audio',
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'resumeAudio',
      title: _l10n.continueListening,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resumeAudio,
    );
  }

  Future<HomeRow> loadNextUp(String serverId, {int? startIndex}) async {
    final response = await _getNextUpWithFallback(
      startIndex: startIndex,
      limit: _defaultLimit,
      enableResumable: false,
    );
    final row = _buildRow(
      id: 'nextUp',
      title: _l10n.nextUp,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.nextUp,
    );
    final enrichedItems = await _enrichNextUpItemsWithSeriesLastPlayed(
      row.items,
    );
    return row.copyWith(items: enrichedItems);
  }

  Future<HomeRow> loadResumeRelaxed(String serverId) async {
    final response = await getResumeItemsRelaxed(
      mediaTypes: 'Video',
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'resume',
      title: _l10n.continueWatching,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
  }

  Future<HomeRow> loadNextUpRelaxed(String serverId) async {
    final response = await getNextUpRelaxed(limit: _defaultLimit);
    final row = _buildRow(
      id: 'nextUp',
      title: _l10n.nextUp,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.nextUp,
    );
    final enrichedItems = await _enrichNextUpItemsWithSeriesLastPlayed(
      row.items,
    );
    return row.copyWith(items: enrichedItems);
  }

  Future<HomeRow> loadLatestMedia(
    String parentId,
    String libraryName,
    String serverId, [
    String? collectionType,
  ]) async {
    final fetchLimit = latestMediaFetchLimitForCollection(
      collectionType,
      defaultLimit: _defaultLimit,
      maxLimit: _maxItems,
    );
    final response = await _getLatestItemsWithFallback(
      parentId: parentId,
      limit: fetchLimit,
    );
    final items = normalizeLatestMediaItems(
      _parseItems(response, serverId),
      collectionType: collectionType,
      limit: _defaultLimit,
    );
    return HomeRow(
      id: 'latest_$parentId',
      title: _l10n.latestLibraryName(libraryName),
      items: items,
      rowType: HomeRowType.latestMedia,
      totalCount: items.length < _defaultLimit ? items.length : _maxItems,
      isAudio: collectionType == 'music',
    );
  }

  /// Latest items of [includeItemTypes] across every library, used to feed the
  /// Android TV launcher channel rows where a single per library row does not
  /// make sense.
  Future<List<AggregatedItem>> loadLatestByType(
    String serverId,
    List<String> includeItemTypes, {
    int limit = _defaultLimit,
  }) async {
    final response = await _client.itemsApi.getLatestItems(
      includeItemTypes: includeItemTypes,
      limit: limit,
      fields: _fields,
      enableImageTypes: _imageTypes,
      imageTypeLimit: _imageTypeLimit,
    );
    return _parseItems(response, serverId);
  }

  /// Recently released items of [includeItemTypes] across every library, the
  /// "upcoming" companion to [loadLatestByType].
  Future<List<AggregatedItem>> loadRecentlyReleasedByType(
    String serverId,
    List<String> includeItemTypes, {
    int limit = _defaultLimit,
  }) async {
    final response = await _client.itemsApi.getRecentlyReleasedItems(
      includeItemTypes: includeItemTypes,
      limit: limit,
      fields: _fields,
      enableImageTypes: _imageTypes,
      imageTypeLimit: _imageTypeLimit,
      // No parent to scope to, so without recursion the server only offers
      // the library folders themselves.
      recursive: true,
    );
    return _parseItems(response, serverId);
  }

  Future<HomeRow> loadRecentlyReleased(
    String parentId,
    String libraryName,
    String serverId, [
    String? collectionType,
  ]) async {
    final fetchLimit = latestMediaFetchLimitForCollection(
      collectionType,
      defaultLimit: _defaultLimit,
      maxLimit: _maxItems,
    );
    final includeItemTypes = recentlyReleasedItemTypesFor(
      collectionType,
      seriesType: () => GetIt.instance<UserPreferences>().get(
        UserPreferences.recentlyReleasedSeriesType,
      ),
    );
    final response = await _getRecentlyReleasedItemsWithFallback(
      parentId: parentId,
      limit: fetchLimit,
      includeItemTypes: includeItemTypes,
      recursive: includeItemTypes != null,
    );
    final items = normalizeLatestMediaItems(
      _parseItems(response, serverId),
      collectionType: collectionType,
      limit: _defaultLimit,
    );
    return HomeRow(
      id: 'recently_released_$parentId',
      title: _l10n.recentlyReleasedLibraryName(libraryName),
      items: items,
      rowType: HomeRowType.recentlyReleased,
      totalCount: items.length < _defaultLimit ? items.length : _maxItems,
      isAudio: collectionType == 'music',
    );
  }

  Future<HomeRow> loadPlaylists(
    String serverId, {
    String? mediaType,
    String? sortBy,
    String? sortOrder,
  }) async {
    final response = await _getItemsWithFallback(
      includeItemTypes: const ['Playlist'],
      sortBy: sortBy ?? 'SortName',
      sortOrder: sortOrder ?? 'Ascending',
      recursive: true,
      limit: _defaultLimit,
      fields: '$_fields,ChildCount,RecursiveItemCount',
    );
    var row = _buildRow(
      id: 'playlists',
      title: _l10n.playlists,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.playlists,
    );
    final playlistsOnly = row.items
        .where((item) => item.type == 'Playlist')
        .toList();
    row = row.copyWith(
      items: await filterBrowsablePlaylists(
        _client,
        playlistsOnly,
        mediaType: mediaType,
      ),
      isAudio: mediaType == 'Audio',
    );
    return row;
  }

  Future<HomeRow> loadFavorites(
    String serverId, {
    required String rowId,
    required String title,
    List<String>? includeItemTypes,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    return _loadSortedItemsRow(
      serverId: serverId,
      id: rowId,
      title: title,
      rowType: HomeRowType.favorites,
      includeItemTypes: includeItemTypes,
      isFavorite: true,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  Future<HomeRow> loadCollections(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    return _loadSortedItemsRow(
      serverId: serverId,
      id: 'collections',
      title: _l10n.collections,
      rowType: HomeRowType.collections,
      includeItemTypes: const ['BoxSet'],
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  Future<HomeRow> loadAudioArtists(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await _loadSortedItemsRow(
      serverId: serverId,
      id: 'audioArtists',
      title: _l10n.artists,
      rowType: HomeRowType.audioArtists,
      includeItemTypes: const ['MusicArtist'],
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(isAudio: true);
  }

  Future<HomeRow> loadAudioAlbums(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await _loadSortedItemsRow(
      serverId: serverId,
      id: 'audioAlbums',
      title: _l10n.albums,
      rowType: HomeRowType.audioAlbums,
      includeItemTypes: const ['MusicAlbum'],
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(isAudio: true);
  }

  Future<HomeRow> loadAudioPlaylists(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await loadPlaylists(
      serverId,
      mediaType: 'Audio',
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(
      id: 'audioPlaylists',
      title: _l10n.audioPlaylists,
      rowType: HomeRowType.audioPlaylists,
      isAudio: true,
    );
  }

  Future<HomeRow> loadGenres(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    List<String>? includeItemTypes,
    String? parentId,
  }) async {
    final browseItemTypes = normalizeBrowsableGenreItemTypes(includeItemTypes);
    if (_isAccessDenied(parentId)) {
      return _buildRow(
        id: 'genres',
        title: _l10n.genres,
        response: const <String, dynamic>{'Items': <dynamic>[]},
        serverId: serverId,
        rowType: HomeRowType.genres,
      );
    }
    Map<String, dynamic> response;
    try {
      response = await _client.itemsApi.getGenres(
        parentId: parentId,
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: _defaultLimit,
        fields: 'ItemCounts,PrimaryImageAspectRatio',
        includeItemTypes: browseItemTypes,
      );
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      _recordIfAccessDenied(statusCode, parentId);
      if (!_shouldRetryWithoutFields(statusCode)) rethrow;
      response = await _client.itemsApi.getGenres(
        parentId: parentId,
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: _defaultLimit,
        includeItemTypes: browseItemTypes,
      );
    }

    final enrichedResponse = await _enrichGenreResponseForBrowse(
      response,
      includeItemTypes: browseItemTypes,
    );

    final row = _buildRow(
      id: 'genres',
      title: _l10n.genres,
      response: enrichedResponse,
      serverId: serverId,
      rowType: HomeRowType.genres,
    );
    final totalCount = row.items.length < _defaultLimit
        ? row.items.length
        : _maxItems;
    return row.copyWith(totalCount: totalCount);
  }

  Future<HomeRow> loadStudios(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    String selectedIds = '',
    String? title,
    String? parentId,
  }) async {
    final rowTitle = title ?? _l10n.studios;
    if (_isAccessDenied(parentId)) {
      return _buildRow(
        id: 'studios',
        title: rowTitle,
        response: const <String, dynamic>{'Items': <dynamic>[]},
        serverId: serverId,
        rowType: HomeRowType.studios,
      );
    }
    final selectedSet = selectedIds
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet();

    Future<Map<String, dynamic>> fetchPage(int startIndex, int limit) async {
      try {
        return await _client.itemsApi.getStudios(
          parentId: parentId,
          userId: _client.userId,
          sortBy: sortBy,
          sortOrder: sortOrder,
          recursive: true,
          startIndex: startIndex,
          limit: limit,
          fields: 'ItemCounts,PrimaryImageAspectRatio',
        );
      } on DioException catch (e) {
        final statusCode = e.response?.statusCode ?? 0;
        _recordIfAccessDenied(statusCode, parentId);
        if (!_shouldRetryWithoutFields(statusCode)) rethrow;
        return _client.itemsApi.getStudios(
          parentId: parentId,
          userId: _client.userId,
          sortBy: sortBy,
          sortOrder: sortOrder,
          recursive: true,
          startIndex: startIndex,
          limit: limit,
        );
      }
    }

    final List<Map<String, dynamic>> items;
    if (selectedSet.isEmpty) {
      final page = await fetchPage(0, _defaultLimit);
      items = (page['Items'] as List? ?? []).cast<Map<String, dynamic>>();
    } else {
      items = await _collectStudios(selectedSet, fetchPage);
    }

    return _buildRow(
      id: 'studios',
      title: rowTitle,
      response: {'Items': items},
      serverId: serverId,
      rowType: HomeRowType.studios,
    );
  }

  /// Walks the studio list a page at a time until every id in [wanted] has
  /// turned up.
  ///
  /// The endpoint has no way to ask for particular studios and a library can
  /// report well over a thousand of them, so reading the lot to keep a handful
  /// is a heavy call to make on every home load. Stopping once the selection is
  /// accounted for usually means one page.
  Future<List<Map<String, dynamic>>> _collectStudios(
    Set<String> wanted,
    Future<Map<String, dynamic>> Function(int startIndex, int limit) fetchPage,
  ) async {
    final outstanding = wanted.toSet();
    final found = <Map<String, dynamic>>[];
    var startIndex = 0;

    while (outstanding.isNotEmpty) {
      final response = await fetchPage(startIndex, _studioPageSize);
      final page = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      if (page.isEmpty) break;
      for (final studio in page) {
        if (outstanding.remove(studio['Id']?.toString() ?? '')) {
          found.add(studio);
        }
      }
      if (page.length < _studioPageSize) break;
      startIndex += _studioPageSize;
    }

    return found;
  }

  Future<Map<String, dynamic>> _enrichGenreResponseForBrowse(
    Map<String, dynamic> response, {
    required List<String> includeItemTypes,
  }) async {
    final rawItems = response['Items'] as List? ?? const [];
    final genres = rawItems
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .where(
          (genre) =>
              browsableGenreCount(
                genre,
                normalizedItemTypes: includeItemTypes,
              ) >
              0,
        )
        .toList(growable: false);

    if (genres.isEmpty) {
      return {
        ...response,
        'Items': const <Map<String, dynamic>>[],
        'TotalRecordCount': 0,
      };
    }

    final resolved = await mapBounded(
      genres,
      _genreArtworkConcurrency,
      (genre) => _enrichSingleGenreForBrowse(
        genre,
        includeItemTypes: includeItemTypes,
      ),
    );
    final enriched = resolved.whereType<Map<String, dynamic>>().toList();

    return {
      ...response,
      'Items': enriched,
      'TotalRecordCount': enriched.length,
    };
  }

  Future<Map<String, dynamic>?> _enrichSingleGenreForBrowse(
    Map<String, dynamic> genreData, {
    required List<String> includeItemTypes,
  }) async {
    final genreId = genreData['Id']?.toString();
    if (genreId == null || genreId.isEmpty) {
      return null;
    }

    try {
      final response = await _getItemsWithFallback(
        genreIds: [genreId],
        includeItemTypes: includeItemTypes,
        excludeItemTypes: const ['Episode'],
        sortBy: 'Random',
        sortOrder: 'Ascending',
        recursive: true,
        limit: 10,
      );

      final items = (response['Items'] as List?) ?? const [];
      final maps = List<Map<String, dynamic>>.from(
        items.whereType<Map>().map((item) => item.cast<String, dynamic>()),
      );
      if (maps.isEmpty) {
        return null;
      }

      maps.shuffle();
      final representative = maps[0];
      final backdropRepresentative = maps.length > 1 ? maps[1] : null;

      final rawTotalCount = response['TotalRecordCount'];
      final totalCount = rawTotalCount is num
          ? rawTotalCount.toInt()
          : browsableGenreCount(
              genreData,
              normalizedItemTypes: includeItemTypes,
            );
      if (totalCount <= 0) {
        return null;
      }

      return mergeGenreWithRepresentativeItem(
        genreData: genreData,
        representativeItem: representative,
        itemCount: totalCount,
        backdropRepresentativeItem: backdropRepresentative,
      );
    } catch (_) {
      return null;
    }
  }

  Future<HomeRow> loadCollectionRow(
    String serverId, {
    required String collectionId,
    required String title,
    required String rowId,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    bool usePlaylistOrder = false,
    bool showEpisodes = false,
    int startIndex = 0,
    int limit = _defaultLimit,
  }) async {
    // A stored order is the only thing the flat fetch below is for, so it is
    // asked for first. Servers without the plugin have none, and rebuilding
    // series cards out of episodes for a row that never needed them read is
    // what leaves episodes in it.
    final customOrder = usePlaylistOrder
        ? await _customCollectionOrder(collectionId)
        : null;
    if (customOrder != null) {
      // The order stores episode ids rather than series ids, so a non-recursive
      // fetch returns a series whose id is never in the order and it sinks to
      // the end. Fetching recursively gives the flat movie and episode list the
      // order was built against, which is then collapsed back to series cards
      // unless the caller wants episodes.
      final response = await _getItemsWithFallback(
        parentId: collectionId,
        recursive: true,
        startIndex: 0,
        limit: _fullRowFetchLimit,
      );
      final flatItems = _parseItems(response, serverId);

      final orderMap = {
        for (var i = 0; i < customOrder.length; i++) customOrder[i]: i,
      };
      flatItems.sort((a, b) {
        final ai = orderMap[a.id];
        final bi = orderMap[b.id];
        if (ai == null && bi == null) return 0;
        if (ai == null) return 1;
        if (bi == null) return -1;
        return ai.compareTo(bi);
      });

      final displayItems = showEpisodes
          ? _capItems(flatItems)
          : _collapseEpisodesToSeries(flatItems, serverId);

      return HomeRow(
        id: rowId,
        title: title,
        items: displayItems,
        rowType: HomeRowType.collections,
        // The row holds everything it will ever hold, so paging stays off it.
        totalCount: displayItems.length,
      );
    }

    // Expansion multiplies every series into its episodes, so the top level is
    // fetched narrower to keep the result within reach of low memory devices.
    final fetchLimit = showEpisodes ? _expandSourceFetchLimit : limit;
    final response = await _getItemsWithFallback(
      parentId: collectionId,
      // Playlist Order with nothing stored still means the collection's own
      // order, so the server is left to it rather than told to sort by name.
      sortBy: usePlaylistOrder ? null : sortBy,
      sortOrder: sortOrder,
      recursive: false,
      startIndex: startIndex,
      limit: fetchLimit,
    );
    var row = _buildRow(
      id: rowId,
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.collections,
    );

    if (!showEpisodes) return row;
    final expanded = await _expandSeriesItems(row.items, serverId);
    return row.copyWith(items: expanded, totalCount: expanded.length);
  }

  /// The stored order for a collection, or null when there is none to apply.
  /// An empty answer counts as none, since sorting against it would leave every
  /// item unplaced.
  Future<List<String>?> _customCollectionOrder(String collectionId) async {
    try {
      final order = await GetIt.instance<PluginSyncService>()
          .fetchCustomCollectionOrder(
            _client,
            collectionId,
            requireAvailable: false,
          );
      return (order == null || order.isEmpty) ? null : order;
    } catch (_) {
      return null;
    }
  }

  Future<HomeRow> loadPlaylistRow(
    String serverId, {
    required String playlistId,
    required String title,
    required String rowId,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    bool usePlaylistOrder = false,
    bool showEpisodes = false,
  }) async {
    // Collapsing dedupes across the whole playlist, so the list is pulled up
    // front either way. Paging can't help here, since the lazy load path keeps
    // only items of type Playlist, which a playlist's own contents never are.
    final response = usePlaylistOrder
        ? await _client.itemsApi.getPlaylistItems(
            playlistId,
            limit: _fullRowFetchLimit,
          )
        : await _getItemsWithFallback(
            parentId: playlistId,
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: false,
            limit: _fullRowFetchLimit,
          );
    final row = _buildRow(
      id: rowId,
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.playlists,
    );
    final items = showEpisodes
        ? _capItems(row.items)
        : _collapseEpisodesToSeries(row.items, serverId);
    return row.copyWith(items: items, totalCount: items.length);
  }

  Future<HomeRow> loadGenreRow(
    String serverId, {
    required String genreId,
    required String title,
    required String rowId,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    List<String>? includeItemTypes,
    int startIndex = 0,
    int limit = _defaultLimit,
  }) async {
    final response = await _getItemsWithFallback(
      genreIds: [genreId],
      sortBy: sortBy,
      sortOrder: sortOrder,
      recursive: true,
      startIndex: startIndex,
      limit: limit,
      includeItemTypes: includeItemTypes,
      excludeItemTypes: const ['Episode'],
    );
    return _buildRow(
      id: rowId,
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.genres,
    );
  }

  Future<HomeRow> _loadSortedItemsRow({
    required String serverId,
    required String id,
    required String title,
    required HomeRowType rowType,
    List<String>? includeItemTypes,
    bool? isFavorite,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    int limit = _defaultLimit,
  }) async {
    final response = await _getItemsWithFallback(
      includeItemTypes: includeItemTypes,
      sortBy: sortBy,
      sortOrder: sortOrder,
      recursive: true,
      limit: limit,
      isFavorite: isFavorite,
    );
    return _buildRow(
      id: id,
      title: title,
      response: response,
      serverId: serverId,
      rowType: rowType,
    );
  }

  Future<HomeRow> loadLibraryTiles(
    String serverId, [
    HomeRowType rowType = HomeRowType.libraryTiles,
  ]) async {
    final response = GetIt.instance.isRegistered<UserViewsRepository>()
        ? await GetIt.instance<UserViewsRepository>().getVisibleViewsResponse()
        : await loadVisibleUserViews(_client);

    return _buildRow(
      id: rowType == HomeRowType.libraryTilesSmall
          ? 'libraryTilesSmall'
          : 'libraryTiles',
      title: _l10n.myMedia,
      response: response,
      serverId: serverId,
      rowType: rowType,
    );
  }

  Future<HomeRow> loadLibraryResume(String parentId, String serverId) async {
    final response = await _getResumeItemsWithFallback(
      parentId: parentId,
      mediaTypes: 'Video',
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'resume_$parentId',
      title: _l10n.continueWatching,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
  }

  Future<HomeRow> loadLibraryNextUp(String parentId, String serverId) async {
    final response = await _getNextUpWithFallback(
      parentId: parentId,
      limit: _defaultLimit,
    );
    final row = _buildRow(
      id: 'nextUp_$parentId',
      title: _l10n.nextUp,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.nextUp,
    );
    final enrichedItems = await _enrichNextUpItemsWithSeriesLastPlayed(
      row.items,
    );
    return row.copyWith(items: enrichedItems);
  }

  Future<HomeRow> loadLibraryFavorites(
    String parentId,
    String serverId, {
    List<String>? includeItemTypes,
    String sortBy = 'SortName',
    String sortOrder = 'Ascending',
  }) async {
    final response = await _getItemsWithFallback(
      parentId: parentId,
      isFavorite: true,
      sortBy: sortBy,
      sortOrder: sortOrder,
      recursive: true,
      limit: _defaultLimit,
      includeItemTypes: includeItemTypes,
    );
    return _buildRow(
      id: 'favorites_$parentId',
      title: _l10n.favorites,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  Future<HomeRow> loadLibraryCollections(
    String parentId,
    String serverId,
  ) async {
    final response = await _getItemsWithFallback(
      parentId: parentId,
      includeItemTypes: ['BoxSet'],
      sortBy: 'SortName',
      sortOrder: 'Ascending',
      recursive: true,
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'collections_$parentId',
      title: _l10n.collections,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  Future<HomeRow> loadLibraryLastPlayed(
    String parentId,
    String serverId, {
    List<String>? includeItemTypes,
  }) async {
    final response = await _getItemsWithFallback(
      parentId: parentId,
      sortBy: 'DatePlayed',
      sortOrder: 'Descending',
      filters: ['IsPlayed'],
      recursive: true,
      limit: _defaultLimit,
      includeItemTypes: includeItemTypes,
    );
    return _buildRow(
      id: 'lastPlayed_$parentId',
      title: _l10n.lastPlayed,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  Future<HomeRow> loadLibraryItemsByType(
    String parentId,
    String serverId, {
    required String title,
    required List<String> includeItemTypes,
    String sortBy = 'SortName',
    String sortOrder = 'Ascending',
  }) async {
    final isAlbumArtistBrowse =
        includeItemTypes.length == 1 && includeItemTypes.first == 'AlbumArtist';
    final response = isAlbumArtistBrowse
        ? await _client.itemsApi.getAlbumArtists(
            parentId: parentId,
            userId: _client.userId,
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: true,
            limit: _defaultLimit,
            fields: 'PrimaryImageAspectRatio,SortName',
          )
        : await _getItemsWithFallback(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: true,
            limit: _defaultLimit,
          );
    return _buildRow(
      id: '${includeItemTypes.first.toLowerCase()}_$parentId',
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  /// Continue row for book/audiobook libraries. The Resume endpoint omits
  /// Book items on some servers, so an empty result retries with the
  /// IsResumable items filter.
  Future<HomeRow> loadBookResume(
    String parentId,
    String serverId, {
    required List<String> includeItemTypes,
    required String title,
  }) async {
    Map<String, dynamic> response;
    try {
      response = await _getResumeItemsWithFallback(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        limit: _defaultLimit,
      );
    } catch (_) {
      response = const <String, dynamic>{'Items': <dynamic>[]};
    }
    var row = _buildRow(
      id: 'bookResume_$parentId',
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
    if (row.items.isEmpty) {
      try {
        final fallback = await _getItemsWithFallback(
          parentId: parentId,
          includeItemTypes: includeItemTypes,
          filters: ['IsResumable'],
          sortBy: 'DatePlayed',
          sortOrder: 'Descending',
          recursive: true,
          limit: _defaultLimit,
        );
        row = _buildRow(
          id: 'bookResume_$parentId',
          title: title,
          response: fallback,
          serverId: serverId,
          rowType: HomeRowType.resume,
        );
      } catch (_) {}
    }
    return row;
  }

  /// Book/audiobook authors. Jellyfin indexes book authors as artists, so
  /// /Artists scoped to the library returns them; servers that don't index
  /// them return an empty row and the caller hides it.
  Future<HomeRow> loadBookAuthors(String parentId, String serverId) async {
    Map<String, dynamic> response;
    try {
      response = await _client.itemsApi.getArtists(
        parentId: parentId,
        userId: _client.userId,
        sortBy: _defaultSortBy,
        sortOrder: _defaultSortOrder,
        recursive: true,
        limit: _defaultLimit,
        fields: 'PrimaryImageAspectRatio,SortName',
      );
    } catch (_) {
      response = const <String, dynamic>{'Items': <dynamic>[]};
    }
    return _buildRow(
      id: 'bookAuthors_$parentId',
      title: _l10n.authors,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.audioArtists,
    );
  }

  _ParsedStableId? _parseStableId(String id) {
    if (!id.startsWith('pluginDynamic:')) return null;
    final lastColon = id.lastIndexOf(':');
    if (lastColon < 0) return null;
    final additionalData = id.substring(lastColon + 1);

    final rest = id.substring(0, lastColon);
    final secondLastColon = rest.lastIndexOf(':');
    if (secondLastColon < 0) return null;
    final section = rest.substring(secondLastColon + 1);

    final rest2 = rest.substring(0, secondLastColon);
    const prefix = 'pluginDynamic:';
    if (rest2.length <= prefix.length) return null;
    final sub = rest2.substring(prefix.length);
    final sourceEnd = sub.indexOf(':');
    if (sourceEnd < 0) return null;
    final sourceName = sub.substring(0, sourceEnd);
    final serverIdPart = sub.substring(sourceEnd + 1);

    return _ParsedStableId(
      source: HomeSectionPluginSource.fromSerialized(sourceName),
      serverId: serverIdPart,
      section: section,
      additionalData: additionalData,
    );
  }

  Future<(List<AggregatedItem>, int)> loadMore({
    required HomeRow row,
    required String serverId,
    int? offset,
  }) async {
    if (!row.hasMore || row.items.length >= _maxItems) {
      return (row.items, row.totalCount);
    }

    final prefs = GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>()
        : null;
    Map<String, dynamic> response;
    final currentOffset = offset ?? row.items.length;

    switch (row.rowType) {
      // The merged row is capped at six by design and never pages. See
      // lib/ui/screens/home/start_watching_row.dart.
      case HomeRowType.startWatching:
      // Capped at ten and never pages (lib/data/services/live_sports.dart).
      case HomeRowType.liveSports:
        return (row.items, row.totalCount);
      case HomeRowType.playlists:
        final parsed = _parseStableId(row.id);
        if (parsed != null &&
            parsed.source == HomeSectionPluginSource.playlists) {
          final playlistId = parsed.additionalData;
          final sortPref = prefs?.get(UserPreferences.playlistsRowSortBy) ??
              LibrarySortBy.playlistOrder;
          final usePlaylistOrder = sortPref.usesDedicatedEndpoint;
          if (usePlaylistOrder) {
            response = await _client.itemsApi.getPlaylistItems(
              playlistId,
              startIndex: currentOffset,
              limit: _defaultLimit,
            );
          } else {
            final sortOrder =
                prefs?.get(UserPreferences.playlistsRowSortOrder).apiValue ??
                _defaultSortOrder;
            response = await _getItemsWithFallback(
              parentId: playlistId,
              sortBy: sortPref.apiValue,
              sortOrder: sortOrder,
              recursive: false,
              startIndex: currentOffset,
              limit: _defaultLimit,
            );
          }
        } else {
          final pageCount = (currentOffset / _defaultLimit).ceil();
          final startIndex = pageCount * _defaultLimit;
          final sortOpt = prefs?.get(UserPreferences.audioSortOption) ?? 'name';
          final (querySortBy, querySortOrder) = _resolveAudioSort(
            sortOpt,
            'Playlist',
          );
          response = await _getItemsWithFallback(
            includeItemTypes: const ['Playlist'],
            sortBy: querySortBy,
            sortOrder: querySortOrder,
            recursive: true,
            startIndex: startIndex,
            limit: _defaultLimit,
            fields: '$_fields,ChildCount,RecursiveItemCount',
          );
        }
      case HomeRowType.favorites:
        final sortBy =
            prefs?.get(UserPreferences.favoritesRowSortBy).apiValue ??
            _defaultSortBy;
        final sortOrder =
            prefs?.get(UserPreferences.favoritesRowSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          includeItemTypes: FavoriteTypeFilter.fromRowId(row.id).itemTypes,
          sortBy: sortBy,
          sortOrder: sortOrder,
          recursive: true,
          startIndex: currentOffset,
          limit: _defaultLimit,
          isFavorite: true,
        );
      case HomeRowType.collections:
        final sortPref = prefs?.get(UserPreferences.collectionsRowSortBy) ??
            LibrarySortBy.playlistOrder;
        final parsed = _parseStableId(row.id);
        final isPinnedCollection =
            parsed != null &&
            parsed.source == HomeSectionPluginSource.collections;
        final parentId = isPinnedCollection
            ? parsed.additionalData
            : (row.id == 'collections' ? null : row.id);
        final includeItemTypes = row.id == 'collections'
            ? const ['BoxSet']
            : null;
        // Playlist Order for a specific pinned collection: fetch without a
        // server sort so the Items API returns items in native linked-children
        // order. The custom plugin order is only applied at the initial load
        // (loadCollectionRow); lazy-load pages simply append in server order.
        final effectiveSortBy = (sortPref.usesDedicatedEndpoint && parentId != null)
            ? null
            : sortPref.apiValue;
        final sortOrder =
            prefs?.get(UserPreferences.collectionsRowSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          parentId: parentId,
          includeItemTypes: includeItemTypes,
          sortBy: effectiveSortBy,
          sortOrder: sortOrder,
          // A pinned collection pages through its own children, the way its
          // first page was read. Walking it would hand back the episodes inside
          // each series instead.
          recursive: !isPinnedCollection,
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.audioArtists:
        final sortBy =
            prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
            _defaultSortBy;
        final audioSortOrder =
            prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          includeItemTypes: const ['MusicArtist'],
          sortBy: sortBy,
          sortOrder: audioSortOrder,
          recursive: true,
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.audioAlbums:
        final sortBy =
            prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
            _defaultSortBy;
        final audioSortOrder =
            prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          includeItemTypes: const ['MusicAlbum'],
          sortBy: sortBy,
          sortOrder: audioSortOrder,
          recursive: true,
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.audioPlaylists:
        final sortBy =
            prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
            _defaultSortBy;
        final audioSortOrder =
            prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
            _defaultSortOrder;
        final pageCount = (currentOffset / _defaultLimit).ceil();
        final startIndex = pageCount * _defaultLimit;
        response = await _getItemsWithFallback(
          includeItemTypes: const ['Playlist'],
          sortBy: sortBy,
          sortOrder: audioSortOrder,
          recursive: true,
          startIndex: startIndex,
          limit: _defaultLimit,
          fields: '$_fields,ChildCount,RecursiveItemCount',
        );
      case HomeRowType.genres:
        final sortBy =
            prefs?.get(UserPreferences.genresRowSortBy).apiValue ??
            _defaultSortBy;
        final genresSortOrder =
            prefs?.get(UserPreferences.genresRowSortOrder).apiValue ??
            _defaultSortOrder;
        final includeItemTypes = prefs
            ?.get(UserPreferences.genresRowItemFilter)
            .includeItemTypes;
        final parsed = _parseStableId(row.id);
        if (row.id == 'genres') {
          final browseItemTypes = normalizeBrowsableGenreItemTypes(
            includeItemTypes,
          );
          final pageCount = (currentOffset / _defaultLimit).ceil();
          final startIndex = pageCount * _defaultLimit;
          try {
            response = await _client.itemsApi.getGenres(
              sortBy: sortBy,
              sortOrder: genresSortOrder,
              recursive: true,
              startIndex: startIndex,
              limit: _defaultLimit,
              fields: 'ItemCounts',
              includeItemTypes: browseItemTypes,
            );
          } on DioException catch (e) {
            final statusCode = e.response?.statusCode ?? 0;
            if (statusCode < 500) rethrow;
            response = await _client.itemsApi.getGenres(
              sortBy: sortBy,
              sortOrder: genresSortOrder,
              recursive: true,
              startIndex: startIndex,
              limit: _defaultLimit,
              includeItemTypes: browseItemTypes,
            );
          }
          final enrichedResponse = await _enrichGenreResponseForBrowse(
            response,
            includeItemTypes: browseItemTypes,
          );
          final newItems = _parseItems(enrichedResponse, serverId);
          final totalCount =
              enrichedResponse['TotalRecordCount'] as int? ??
              (row.items.length + newItems.length);
          return ([...row.items, ...newItems], totalCount);
        } else {
          final genreId =
              (parsed != null &&
                  parsed.source == HomeSectionPluginSource.genres)
              ? parsed.additionalData
              : row.id;
          response = await _getItemsWithFallback(
            genreIds: [genreId],
            sortBy: sortBy,
            sortOrder: genresSortOrder,
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
            includeItemTypes: includeItemTypes,
            excludeItemTypes: const ['Episode'],
          );
        }
      case HomeRowType.studios:
        // The row holds exactly the studios the viewer picked, so it arrives
        // complete and there is no next page to ask the server for.
        return (row.items, row.totalCount);
      case HomeRowType.latestMedia:
        // Stitched from several libraries at load time, so the id names a media
        // kind rather than a parent the server would recognise.
        if (isMergedTypeRowId(row.id)) {
          return (row.items, row.totalCount);
        }
        if (row.id.startsWith('latest_')) {
          final parentId = row.id.substring('latest_'.length);
          final response = await _getLatestItemsWithFallback(
            parentId: parentId,
            limit: currentOffset + _defaultLimit,
          );
          final items = normalizeLatestMediaItems(
            _parseItems(response, serverId),
            limit: currentOffset + _defaultLimit,
          );
          final totalCount = items.length <= row.items.length
              ? items.length
              : _maxItems;
          return (items, totalCount);
        } else if (row.id.startsWith('favorites_')) {
          final parentId = row.id.substring('favorites_'.length);
          final sortOpt = prefs?.get(UserPreferences.audioSortOption) ?? 'name';
          final (querySortBy, querySortOrder) = _resolveAudioSort(
            sortOpt,
            'Favorites',
          );
          response = await _getItemsWithFallback(
            parentId: parentId,
            isFavorite: true,
            sortBy: querySortBy,
            sortOrder: querySortOrder,
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
          );
        } else if (row.id.startsWith('collections_')) {
          final parentId = row.id.substring('collections_'.length);
          response = await _getItemsWithFallback(
            parentId: parentId,
            includeItemTypes: const ['BoxSet'],
            sortBy: 'SortName',
            sortOrder: 'Ascending',
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
          );
        } else if (row.id.startsWith('lastPlayed_')) {
          final parentId = row.id.substring('lastPlayed_'.length);
          response = await _getItemsWithFallback(
            parentId: parentId,
            sortBy: 'DatePlayed',
            sortOrder: 'Descending',
            filters: const ['IsPlayed'],
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
          );
        } else if (row.id.startsWith('albumartist_')) {
          final parentId = row.id.substring('albumartist_'.length);
          final sortOpt = prefs?.get(UserPreferences.audioSortOption) ?? 'name';
          final (querySortBy, querySortOrder) = _resolveAudioSort(
            sortOpt,
            'AlbumArtist',
          );
          response = await _client.itemsApi.getAlbumArtists(
            parentId: parentId,
            userId: _client.userId,
            sortBy: querySortBy,
            sortOrder: querySortOrder,
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
            fields: 'PrimaryImageAspectRatio,SortName',
          );
        } else {
          if (row.id.startsWith('sinceYouWatched')) {
            final cached = _scoredRecommendationsCache[row.id];
            if (cached != null) {
              final nextItems = cached.take(currentOffset + _defaultLimit).toList();
              return (nextItems, cached.length);
            }
            return (row.items, row.totalCount);
          }
          final underscoreIndex = row.id.indexOf('_');
          if (underscoreIndex >= 0) {
            final type = row.id.substring(0, underscoreIndex);
            final parentId = row.id.substring(underscoreIndex + 1);
            var itemType = type.isEmpty
                ? ''
                : '${type[0].toUpperCase()}${type.substring(1)}';
            if (itemType == 'Musicartist') itemType = 'MusicArtist';
            if (itemType == 'Musicalbum') itemType = 'MusicAlbum';

            final sortOpt =
                prefs?.get(UserPreferences.audioSortOption) ?? 'name';
            final (querySortBy, querySortOrder) = _resolveAudioSort(
              sortOpt,
              itemType,
            );

            response = await _getItemsWithFallback(
              parentId: parentId,
              includeItemTypes: [itemType],
              sortBy: querySortBy,
              sortOrder: querySortOrder,
              recursive: true,
              startIndex: currentOffset,
              limit: _defaultLimit,
            );
          } else {
            return (row.items, row.totalCount);
          }
        }
      case HomeRowType.resume:
        response = await _getResumeItemsWithFallback(
          mediaTypes: 'Video',
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.resumeAudio:
        response = await _getResumeItemsWithFallback(
          mediaTypes: 'Audio',
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.nextUp:
        response = await _getNextUpWithFallback(
          startIndex: currentOffset,
          limit: _defaultLimit,
          enableResumable: false,
        );
      case HomeRowType.recentlyReleased:
      case HomeRowType.libraryTiles:
      case HomeRowType.libraryTilesSmall:
      case HomeRowType.liveTv:
      case HomeRowType.liveTvOnNow:
      case HomeRowType.liveTvFavorites:
      case HomeRowType.activeRecordings:
      // "New for you" is three lists made one, capped, and never pages.
      case HomeRowType.newForYou:
      case HomeRowType.mediaBar:
      case HomeRowType.pluginDynamic:
        return (row.items, row.totalCount);
    }

    final newItems =
        (row.rowType == HomeRowType.playlists ||
            row.rowType == HomeRowType.audioPlaylists)
        ? await filterBrowsablePlaylists(
            _client,
            _parseItems(
              response,
              serverId,
            ).where((item) => item.type == 'Playlist').toList(),
            mediaType: row.rowType == HomeRowType.audioPlaylists || row.isAudio
                ? 'Audio'
                : null,
          )
        : _parseItems(response, serverId);
    final totalCount =
        response['TotalRecordCount'] as int? ??
        (row.items.length + newItems.length);
    return ([...row.items, ...newItems], totalCount);
  }

  Future<Map<String, dynamic>> _getItemsWithFallback({
    String? parentId,
    List<String>? includeItemTypes,
    List<String>? excludeItemTypes,
    List<String>? genreIds,
    List<String>? filters,
    String? sortBy,
    String? sortOrder,
    bool? recursive,
    int? startIndex,
    int? limit,
    bool? isFavorite,
    String? fields,
  }) async {
    if (_isAccessDenied(parentId)) {
      return const <String, dynamic>{'Items': <dynamic>[], 'TotalRecordCount': 0};
    }
    try {
      final response = await _client.itemsApi.getItems(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        excludeItemTypes: excludeItemTypes,
        genreIds: genreIds,
        filters: filters,
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: recursive,
        startIndex: startIndex,
        limit: limit,
        isFavorite: isFavorite,
        fields: fields ?? _fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      _recordIfAccessDenied(statusCode, parentId);
      if (statusCode < 500) rethrow;

      final fallbackSort = (sortBy ?? '').toLowerCase().contains('isfolder')
          ? 'SortName'
          : sortBy;

      final response = await _client.itemsApi.getItems(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        excludeItemTypes: excludeItemTypes,
        genreIds: genreIds,
        filters: filters,
        sortBy: fallbackSort,
        sortOrder: sortOrder,
        recursive: recursive,
        startIndex: startIndex,
        limit: limit,
        isFavorite: isFavorite,
        fields: fields ?? _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        enableTotalRecordCount: false,
      );
      return response;
    }
  }

  Future<Map<String, dynamic>> _getResumeItemsWithFallback({
    String? parentId,
    List<String>? includeItemTypes,
    String? mediaTypes,
    int? startIndex,
    required int limit,
  }) async {
    try {
      final response = await _client.itemsApi
          .getResumeItems(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            mediaTypes: mediaTypes,
            startIndex: startIndex,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          )
          .timeout(const Duration(seconds: 8));
      return response;
    } on TimeoutException {
      final response = await _client.itemsApi
          .getResumeItems(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            mediaTypes: mediaTypes,
            startIndex: startIndex,
            limit: limit,
            fields: _fallbackFields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          )
          .timeout(const Duration(seconds: 6));
      return response;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      if (statusCode < 500) rethrow;
      final response = await _client.itemsApi.getResumeItems(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        mediaTypes: mediaTypes,
        startIndex: startIndex,
        limit: limit,
        fields: _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    }
  }

  Future<Map<String, dynamic>> _getNextUpWithFallback({
    String? parentId,
    int? startIndex,
    required int limit,
    bool? enableResumable,
  }) async {
    try {
      final response = await _client.itemsApi
          .getNextUp(
            parentId: parentId,
            startIndex: startIndex,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
            enableResumable: enableResumable,
            nextUpDateCutoff: nextUpDateCutoff,
          )
          .timeout(const Duration(seconds: 8));
      return response;
    } on TimeoutException {
      final response = await _client.itemsApi
          .getNextUp(
            parentId: parentId,
            startIndex: startIndex,
            limit: limit,
            fields: _fallbackFields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
            enableResumable: enableResumable,
            nextUpDateCutoff: nextUpDateCutoff,
          )
          .timeout(const Duration(seconds: 6));
      return response;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      if (statusCode < 500) rethrow;
      final response = await _client.itemsApi.getNextUp(
        parentId: parentId,
        startIndex: startIndex,
        limit: limit,
        fields: _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        enableResumable: enableResumable,
        nextUpDateCutoff: nextUpDateCutoff,
      );
      return response;
    }
  }

  Future<Map<String, dynamic>> getResumeItemsRelaxed({
    String? parentId,
    List<String>? includeItemTypes,
    String? mediaTypes,
    required int limit,
  }) async {
    try {
      final response = await _client.itemsApi
          .getResumeItems(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            mediaTypes: mediaTypes,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          )
          .timeout(const Duration(seconds: 20));
      return response;
    } on TimeoutException {
      try {
        final response = await _client.itemsApi
            .getResumeItems(
              parentId: parentId,
              includeItemTypes: includeItemTypes,
              mediaTypes: mediaTypes,
              limit: limit,
              fields: _minimalFields,
              enableImageTypes: _imageTypes,
              imageTypeLimit: _imageTypeLimit,
            )
            .timeout(const Duration(seconds: 12));
        return response;
      } catch (e) {
        return {'Items': []};
      }
    } catch (e) {
      return {'Items': []};
    }
  }

  Future<Map<String, dynamic>> getNextUpRelaxed({
    String? parentId,
    required int limit,
    bool? enableResumable,
  }) async {
    try {
      final response = await _client.itemsApi
          .getNextUp(
            parentId: parentId,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
            enableResumable: enableResumable,
            nextUpDateCutoff: nextUpDateCutoff,
          )
          .timeout(const Duration(seconds: 20));
      return response;
    } on TimeoutException {
      try {
        final response = await _client.itemsApi
            .getNextUp(
              parentId: parentId,
              limit: limit,
              fields: _minimalFields,
              enableImageTypes: _imageTypes,
              imageTypeLimit: _imageTypeLimit,
              enableResumable: enableResumable,
              nextUpDateCutoff: nextUpDateCutoff,
            )
            .timeout(const Duration(seconds: 12));
        return response;
      } catch (e) {
        return {'Items': []};
      }
    } catch (e) {
      return {'Items': []};
    }
  }

  Future<Map<String, dynamic>> _getLatestItemsWithFallback({
    required String parentId,
    required int limit,
  }) async {
    try {
      final response = await _client.itemsApi.getLatestItems(
        parentId: parentId,
        limit: limit,
        fields: _fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      if (statusCode < 500) rethrow;
      final response = await _client.itemsApi.getLatestItems(
        parentId: parentId,
        limit: limit,
        fields: _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    }
  }

  HomeRow _buildRow({
    required String id,
    required String title,
    required Map<String, dynamic> response,
    required String serverId,
    required HomeRowType rowType,
  }) {
    final items = _parseItems(response, serverId);
    final totalCount = response['TotalRecordCount'] as int? ?? items.length;
    return HomeRow(
      id: id,
      title: title,
      items: items,
      rowType: rowType,
      totalCount: totalCount,
    );
  }

  Future<Map<String, dynamic>> _getRecentlyReleasedItemsWithFallback({
    required String parentId,
    required int limit,
    List<String>? includeItemTypes,
    bool recursive = false,
  }) async {
    try {
      final response = await _client.itemsApi.getRecentlyReleasedItems(
        parentId: parentId,
        limit: limit,
        fields: _fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        includeItemTypes: includeItemTypes,
        recursive: recursive,
      );
      return response;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      if (statusCode < 500) rethrow;
      final response = await _client.itemsApi.getRecentlyReleasedItems(
        parentId: parentId,
        limit: limit,
        fields: _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        includeItemTypes: includeItemTypes,
        recursive: recursive,
      );
      return response;
    }
  }

  /// Loads items for a dynamic section provided by a third-party plugin or dynamic source.
  /// Dispatches on [pluginSource] so callers can mix HSS rows (server-driven
  /// REST endpoint) and other dynamic source rows (like collections, genres, or playlists).
  Future<HomeRow> loadDynamicSection({
    required String rowId,
    required String section,
    required String title,
    required String serverId,
    String? additionalData,
    HomeSectionPluginSource pluginSource = HomeSectionPluginSource.collections,
    bool forceRefresh = false,
  }) async {
    switch (pluginSource) {
      case HomeSectionPluginSource.collections:
        final collectionId = additionalData?.trim();
        if (collectionId == null || collectionId.isEmpty) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.collections,
          );
        }
        try {
          final prefs = GetIt.instance.isRegistered<UserPreferences>()
              ? GetIt.instance<UserPreferences>()
              : null;
          final sortPref = prefs?.get(UserPreferences.collectionsRowSortBy) ??
              LibrarySortBy.playlistOrder;
          final collectionsSortOrder =
              prefs?.get(UserPreferences.collectionsRowSortOrder).apiValue ??
              _defaultSortOrder;
          final usePlaylistOrder = sortPref.usesDedicatedEndpoint;
          final showEpisodes =
              prefs?.get(UserPreferences.collectionsRowShowEpisodes) ?? false;
          final row = await loadCollectionRow(
            serverId,
            collectionId: collectionId,
            title: title,
            rowId: rowId,
            sortBy: usePlaylistOrder ? _defaultSortBy : sortPref.apiValue,
            sortOrder: collectionsSortOrder,
            usePlaylistOrder: usePlaylistOrder,
            showEpisodes: showEpisodes,
          );
          return row;
        } catch (_) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.collections,
          );
        }
      case HomeSectionPluginSource.genres:
        final genreId = additionalData?.trim();
        if (genreId == null || genreId.isEmpty) {
          return HomeRow(id: rowId, title: title, rowType: HomeRowType.genres);
        }
        try {
          var sortBy = _defaultSortBy;
          var sortOrder = _defaultSortOrder;
          List<String>? includeItemTypes;
          if (GetIt.instance.isRegistered<UserPreferences>()) {
            final prefs = GetIt.instance<UserPreferences>();
            sortBy = prefs.get(UserPreferences.genresRowSortBy).apiValue;
            sortOrder = prefs.get(UserPreferences.genresRowSortOrder).apiValue;
            includeItemTypes = prefs
                .get(UserPreferences.genresRowItemFilter)
                .includeItemTypes;
          }
          final row = await loadGenreRow(
            serverId,
            genreId: genreId,
            title: title,
            rowId: rowId,
            sortBy: sortBy,
            sortOrder: sortOrder,
            includeItemTypes: includeItemTypes,
          );
          return row;
        } catch (_) {
          return HomeRow(id: rowId, title: title, rowType: HomeRowType.genres);
        }
      case HomeSectionPluginSource.playlists:
        final playlistId = additionalData?.trim();
        if (playlistId == null || playlistId.isEmpty) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.playlists,
          );
        }
        try {
          final prefs = GetIt.instance.isRegistered<UserPreferences>()
              ? GetIt.instance<UserPreferences>()
              : null;
          final sortPref = prefs?.get(UserPreferences.playlistsRowSortBy) ??
              LibrarySortBy.playlistOrder;
          final playlistsSortOrder =
              prefs?.get(UserPreferences.playlistsRowSortOrder).apiValue ??
              _defaultSortOrder;
          final usePlaylistOrder = sortPref.usesDedicatedEndpoint;
          final showEpisodes =
              prefs?.get(UserPreferences.playlistsRowShowEpisodes) ?? false;
          final row = await loadPlaylistRow(
            serverId,
            playlistId: playlistId,
            title: title,
            rowId: rowId,
            sortBy: usePlaylistOrder ? _defaultSortBy : sortPref.apiValue,
            sortOrder: playlistsSortOrder,
            usePlaylistOrder: usePlaylistOrder,
            showEpisodes: showEpisodes,
          );
          return row;
        } catch (_) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.playlists,
          );
        }

      case HomeSectionPluginSource.custom:
        try {
          final customService = GetIt.instance<CustomExternalListsService>();
          final config = HomeSectionConfig.pluginDynamic(
            serverId: serverId,
            pluginSection: section,
            pluginAdditionalData: additionalData,
            pluginDisplayText: title,
            pluginSource: pluginSource,
          );
          List<ImdbExternalListItem> items;
          if (forceRefresh) {
            items = await customService.fetchCustomRow(config, forceRefresh: true);
          } else {
            items = await customService.loadCustomRowFromCache(
              config,
              maxAge: CustomExternalListsService.cacheMaxAge,
            );
            if (items.isEmpty) {
              items = await customService.fetchCustomRow(config);
            }
          }
          Map<String, dynamic> rowConfig = {};
          try {
            rowConfig = jsonDecode(additionalData ?? '{}') as Map<String, dynamic>;
          } catch (_) {}
          final showUserRatings = rowConfig['show_user_ratings'] == true;

          final aggregatedItems = items.map((item) {
            return AggregatedItem(
              id: item.imdbId.isNotEmpty ? item.imdbId : item.tmdbId,
              serverId: 'seerr',
              rawData: {
                'Name': item.title,
                'Type': item.type,
                'Overview': '',
                'PosterPath': item.posterUrl ?? '',
                'BackdropPath': item.backdropUrl ?? item.posterUrl ?? '',
                'ProductionYear': item.year,
                'SeerrMediaType': item.type == 'Series' ? 'tv' : 'movie',
                'UserRating': item.userRating ?? '',
                'ShowUserRatings': showUserRatings,
                'ProviderIds': {
                  if (item.imdbId.isNotEmpty) 'Imdb': item.imdbId,
                  if (item.tmdbId.isNotEmpty) 'Tmdb': item.tmdbId,
                },
              },
            );
          }).toList();
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.pluginDynamic,
            items: aggregatedItems,
          );
        } catch (e) {
          debugPrint('[RowDataSource] Failed to load custom dynamic section: $e');
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.pluginDynamic,
          );
        }
    }
  }


  List<AggregatedItem> _parseItems(
    Map<String, dynamic> response,
    String serverId,
  ) {
    final rawItems = response['Items'] as List? ?? [];
    final blocked = _blockedParentalRatings();
    final items = rawItems.map((item) {
      final data = item as Map<String, dynamic>;
      return AggregatedItem(
        id: data['Id']?.toString() ?? '',
        serverId: serverId,
        rawData: data,
      );
    });
    if (blocked.isEmpty) return items.toList();
    return items.where((item) {
      final rating = item.officialRating?.trim().toUpperCase();
      if (rating == null || rating.isEmpty) return true;
      return !blocked.contains(rating);
    }).toList();
  }

  // Ceilings that keep a row within reach of low memory devices like the
  // Firestick when a collection expands into episodes.
  static const int _maxExpandedItems = 200;
  static const int _maxEpisodesPerSeries = 100;
  // How many items a row pulls when it has to see the whole list at once.
  static const int _fullRowFetchLimit = 500;
  // Narrower, since every series here turns into a run of episodes.
  static const int _expandSourceFetchLimit = 100;
  // How many series are asked for their episodes at once.
  static const int _expandBatchSize = 8;

  static List<AggregatedItem> _capItems(List<AggregatedItem> items) =>
      items.length > _maxExpandedItems
      ? items.sublist(0, _maxExpandedItems)
      : items;

  /// Replaces every series in [items] with its episodes in season and episode
  /// order, leaving anything else alone. A series whose episodes fail to load
  /// stays as its own card.
  ///
  /// The result is capped at [_maxExpandedItems], so a long collection loses
  /// its tail rather than the device losing the row.
  Future<List<AggregatedItem>> _expandSeriesItems(
    List<AggregatedItem> items,
    String serverId,
  ) async {
    // A batch at a time. One by one would put a round trip per series in front
    // of the row appearing, and all at once would open a request per series.
    final result = <AggregatedItem>[];
    for (var i = 0; i < items.length; i += _expandBatchSize) {
      if (result.length >= _maxExpandedItems) break;
      final end = i + _expandBatchSize;
      final batch = items.sublist(i, end < items.length ? end : items.length);
      final lists = await Future.wait(
        batch.map((item) => _episodesForSeries(item, serverId)),
      );
      result.addAll(lists.expand((e) => e));
    }
    return _capItems(result);
  }

  /// The episodes of [item] in season and episode order, or [item] on its own
  /// when it is not a series or its episodes are out of reach.
  Future<List<AggregatedItem>> _episodesForSeries(
    AggregatedItem item,
    String serverId,
  ) async {
    if (item.type != 'Series') return [item];
    try {
      final episodeData = await _client.itemsApi.getEpisodes(item.id);
      final rawEpisodes = (episodeData['Items'] as List?) ?? const [];
      final episodes = rawEpisodes
          .whereType<Map<String, dynamic>>()
          .map((data) => AggregatedItem(
                id: data['Id']?.toString() ?? '',
                serverId: serverId,
                rawData: data,
              ))
          .toList()
        ..sort((a, b) {
          // Season 0 holds the specials, which belong after the rest.
          int seasonKey(int s) => s == 0 ? 0x7FFFFFFF : s;
          final aSeason = seasonKey(a.rawData['ParentIndexNumber'] as int? ?? 0);
          final bSeason = seasonKey(b.rawData['ParentIndexNumber'] as int? ?? 0);
          if (aSeason != bSeason) return aSeason.compareTo(bSeason);
          final aEp = a.rawData['IndexNumber'] as int? ?? 0;
          final bEp = b.rawData['IndexNumber'] as int? ?? 0;
          return aEp.compareTo(bEp);
        });
      if (episodes.isEmpty) return [item];
      return episodes.length > _maxEpisodesPerSeries
          ? episodes.sublist(0, _maxEpisodesPerSeries)
          : episodes;
    } catch (_) {
      return [item];
    }
  }

  /// Replaces the episodes in [items] with one card for each series they came
  /// from, sitting where that series first appeared. Anything else is left
  /// alone, including an episode with no series to fold into.
  List<AggregatedItem> _collapseEpisodesToSeries(
    List<AggregatedItem> items,
    String serverId,
  ) {
    final result = <AggregatedItem>[];
    final seenSeriesIds = <String>{};
    for (final item in items) {
      // Track series that arrive whole too, so a playlist holding both a series
      // and one of its episodes still shows a single card.
      if (item.type == 'Series') {
        if (seenSeriesIds.add(item.id)) result.add(item);
        continue;
      }
      if (item.type != 'Episode') {
        result.add(item);
        continue;
      }
      final seriesId = item.seriesId;
      if (seriesId == null || seriesId.isEmpty) {
        result.add(item);
        continue;
      }
      if (!seenSeriesIds.add(seriesId)) continue;
      // Only the fields an episode carries about its series are safe to lift.
      // Anything describing the episode itself, its watched state above all,
      // would read as the whole series being part watched.
      result.add(AggregatedItem(
        id: seriesId,
        serverId: serverId,
        rawData: {
          'Id': seriesId,
          'Name': item.rawData['SeriesName'] ?? '',
          'Type': 'Series',
          'ImageTags': {
            if (item.seriesPrimaryImageTag != null)
              'Primary': item.seriesPrimaryImageTag,
          },
          'BackdropImageTags':
              item.rawData['ParentBackdropImageTags'] ?? const <dynamic>[],
        },
      ));
    }
    return result;
  }

  Set<String> _blockedParentalRatings() {
    if (!GetIt.instance.isRegistered<UserPreferences>()) return const {};
    final csv = GetIt.instance<UserPreferences>().get(
      UserPreferences.blockedParentalRatings,
    );
    if (csv.trim().isEmpty) return const {};
    return csv
        .split(',')
        .map((e) => e.trim().toUpperCase())
        .where((e) => e.isNotEmpty)
        .toSet();
  }

  Future<List<AggregatedItem>> _enrichNextUpItemsWithSeriesLastPlayed(
    List<AggregatedItem> items,
  ) => enrichNextUpItemsWithSeriesLastPlayed(items, _client);

  (String, String) _resolveAudioSort(String? sortOpt, String itemType) {
    if (sortOpt == 'release_year' &&
        (itemType == 'MusicAlbum' || itemType == 'Favorites')) {
      return ('ProductionYear,SortName', 'Descending');
    } else if (sortOpt == 'date_added') {
      return ('DateCreated', 'Descending');
    }
    return ('SortName', 'Ascending');
  }

  int? _extractYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    final parsed = DateTime.tryParse(dateString);
    return parsed?.year;
  }

  int _getRatingLevel(String? rating) {
    if (rating == null || rating.isEmpty) return 100;
    final clean = rating.trim().toUpperCase();

    // Movies (US/Global)
    if (clean == 'G') return 1;
    if (clean == 'PG') return 2;
    if (clean == 'PG-13') return 3;
    if (clean == 'R') return 4;
    if (clean == 'NC-17') return 5;

    // TV Shows (US/Global)
    if (clean == 'TV-Y' || clean == 'TV-Y7') return 1;
    if (clean == 'TV-G') return 1;
    if (clean == 'TV-PG') return 2;
    if (clean == 'TV-14') return 3;
    if (clean == 'TV-MA') return 4;

    // UK Ratings
    if (clean == 'U' || clean == 'UC') return 1;
    if (clean == 'PG') return 2;
    if (clean == '12' || clean == '12A') return 3;
    if (clean == '15') return 4;
    if (clean == '18') return 5;

    // Fallback: parse numbers if found (e.g. "12", "16", "18")
    final match = RegExp(r'\d+').firstMatch(clean);
    if (match != null) {
      final age = int.tryParse(match.group(0)!);
      if (age != null) {
        if (age <= 7) return 1;
        if (age <= 12) return 2;
        if (age <= 15) return 3;
        if (age <= 17) return 4;
        return 5;
      }
    }

    return 3; // Default intermediate severity level
  }

  Future<HomeRow> loadSinceYouWatchedRow(String serverId, int rowIndex) async {
    final prefs = GetIt.instance<UserPreferences>();
    final sourceType = prefs.get(UserPreferences.sinceYouWatchedSourceType);
    final sourceItemType = prefs.get(UserPreferences.sinceYouWatchedSourceItem);
    final isLocal = prefs.get(UserPreferences.sinceYouWatchedSource) == SinceYouWatchedSource.local;

    final List<String> queryItemTypes;
    if (sourceItemType == SinceYouWatchedSourceItem.recentlyWatched) {
      if (sourceType == SinceYouWatchedSourceType.movies) {
        queryItemTypes = const ['Movie'];
      } else if (sourceType == SinceYouWatchedSourceType.shows) {
        queryItemTypes = const ['Episode'];
      } else {
        queryItemTypes = const ['Movie', 'Episode'];
      }
    } else {
      if (sourceType == SinceYouWatchedSourceType.movies) {
        queryItemTypes = const ['Movie'];
      } else if (sourceType == SinceYouWatchedSourceType.shows) {
        queryItemTypes = const ['Series'];
      } else {
        queryItemTypes = const ['Movie', 'Series'];
      }
    }

    final List<String> candidateItemTypes = switch (sourceType) {
      SinceYouWatchedSourceType.movies => const ['Movie'],
      SinceYouWatchedSourceType.shows => const ['Series'],
      SinceYouWatchedSourceType.both => const ['Movie', 'Series'],
    };

    // One list for every row of this load (see _sharedSinceYouWatchedBase).
    // The hidden libraries are in the key, since they narrow the search.
    final baseItems = await _sharedSinceYouWatchedBase(
      '$serverId|${_client.userId}|${sourceItemType.name}|'
      '${queryItemTypes.join(",")}|${(await _myMediaExcludes()).join(",")}',
      () => _sinceYouWatchedBaseItems(
        serverId,
        sourceItemType: sourceItemType,
        queryItemTypes: queryItemTypes,
      ),
    );

    final sourceIdx = rowIndex - 1;
    if (sourceIdx >= baseItems.length) {
      return HomeRow(
        id: 'sinceYouWatched$rowIndex',
        title: 'Since you watched',
        rowType: HomeRowType.latestMedia,
        items: const [],
      );
    }

    final baseItem = baseItems[sourceIdx];
    final baseItemName = baseItem.name;

    final recommendedItems = await getRecommendations(
      serverId: serverId,
      baseItem: baseItem,
      isLocal: isLocal,
      candidateItemTypes: candidateItemTypes,
      limit: 100,
    );

    final rowId = 'sinceYouWatched$rowIndex';
    _scoredRecommendationsCache[rowId] = recommendedItems;

    return HomeRow(
      id: rowId,
      title: 'Since you watched "$baseItemName"',
      rowType: HomeRowType.latestMedia,
      items: recommendedItems.take(15).toList(),
      totalCount: recommendedItems.length,
    );
  }

  /// The titles a Since you watched row can be about, newest first for the
  /// recently-watched source (an episode stands for its series). Fetched with
  /// Tags and People so the row needs no detail call for its title.
  Future<List<AggregatedItem>> _sinceYouWatchedBaseItems(
    String serverId, {
    required SinceYouWatchedSourceItem sourceItemType,
    required List<String> queryItemTypes,
  }) async {
    List<AggregatedItem> baseItems = [];
    if (sourceItemType == SinceYouWatchedSourceItem.recentlyWatched) {
      final rawBaseItems = await _searchVisibleLibraryItems(
        serverId,
        queryItemTypes,
        (parentId) => _getItemsWithFallback(
          parentId: parentId,
          sortBy: 'DatePlayed',
          sortOrder: 'Descending',
          filters: const ['IsPlayed'],
          recursive: true,
          includeItemTypes: queryItemTypes,
          limit: 30, // Query more items to ensure we get enough unique shows
          fields: '$_fields,Tags,People,SeriesId',
        ),
        merge: _byLastPlayed,
      );
      
      // Resolve Episode items to their parent Series (Show) items
      final resolvedBaseItems = <AggregatedItem>[];
      final seenSeriesIds = <String>{};
      final episodeToSeriesMap = <String, String>{}; // Episode ID -> Series ID
      final seriesIdsToFetch = <String>[];
      
      for (final item in rawBaseItems) {
        if (item.type == 'Movie') {
          resolvedBaseItems.add(item);
        } else if (item.type == 'Episode') {
          final sId = item.rawData['SeriesId']?.toString();
          if (sId != null && sId.isNotEmpty) {
            episodeToSeriesMap[item.id] = sId;
            if (!seenSeriesIds.contains(sId)) {
              seenSeriesIds.add(sId);
              seriesIdsToFetch.add(sId);
            }
          }
        } else if (item.type == 'Series') {
          resolvedBaseItems.add(item);
        }
      }
      
      if (seriesIdsToFetch.isNotEmpty) {
        try {
          final seriesRes = await _client.itemsApi.getItems(
            ids: seriesIdsToFetch,
            fields: '$_fields,Tags,People',
          );
          final fetchedSeries = _parseItems(seriesRes, serverId);
          final seriesMap = {for (final s in fetchedSeries) s.id: s};
          
          final finalItems = <AggregatedItem>[];
          final addedSeriesIds = <String>{};
          
          for (final item in rawBaseItems) {
            if (item.type == 'Movie') {
              finalItems.add(item);
            } else if (item.type == 'Episode') {
              final sId = episodeToSeriesMap[item.id];
              if (sId != null) {
                final seriesItem = seriesMap[sId];
                if (seriesItem != null && !addedSeriesIds.contains(sId)) {
                  addedSeriesIds.add(sId);
                  finalItems.add(seriesItem);
                }
              }
            } else if (item.type == 'Series') {
              if (!addedSeriesIds.contains(item.id)) {
                addedSeriesIds.add(item.id);
                finalItems.add(item);
              }
            }
          }
          baseItems = finalItems;
        } catch (_) {
          baseItems = rawBaseItems;
        }
      } else {
        baseItems = resolvedBaseItems;
      }
    } else if (sourceItemType == SinceYouWatchedSourceItem.favorites) {
      final res = await _getItemsWithFallback(
        isFavorite: true,
        filters: const ['IsPlayed'],
        recursive: true,
        includeItemTypes: queryItemTypes,
        limit: 30,
        fields: '$_fields,Tags,People',
      );
      baseItems = _parseItems(res, serverId);
    } else {
      // Random
      final res = await _getItemsWithFallback(
        sortBy: 'Random',
        filters: const ['IsPlayed'],
        recursive: true,
        includeItemTypes: queryItemTypes,
        limit: 30,
        fields: '$_fields,Tags,People',
      );
      baseItems = _parseItems(res, serverId);
    }
    return baseItems;
  }

  Future<List<AggregatedItem>> getRecommendations({
    required String serverId,
    required AggregatedItem baseItem,
    required bool isLocal,
    List<String>? candidateItemTypes,
    int limit = 15,
    bool? includeWatched,
  }) async {
    final prefs = GetIt.instance<UserPreferences>();
    final itemDetail = baseItem.rawData;
    final types = candidateItemTypes ?? (baseItem.type == 'Series' ? const ['Series'] : const ['Movie']);
    List<AggregatedItem> recommendedItems = [];

    if (isLocal) {
      final genres = (itemDetail['Genres'] as List?)?.map((e) => e?.toString()).whereType<String>().toList() ?? const <String>[];
      final tags = (itemDetail['Tags'] as List?)?.map((e) => e?.toString()).whereType<String>().toList() ?? const <String>[];
      final people = (itemDetail['People'] as List?)?.map((e) => e is Map ? Map<String, dynamic>.from(e) : null).whereType<Map<String, dynamic>>().toList() ?? const <Map<String, dynamic>>[];
      final baseStudios = (itemDetail['Studios'] as List?)?.map((e) => e is Map ? e['Name']?.toString() : e?.toString()).whereType<String>().toList() ?? const <String>[];
      final baseYear = itemDetail['ProductionYear'] as int?;

      final actorNames = people
          .where((p) => p['Type'] == 'Actor')
          .map((p) => p['Name']?.toString())
          .whereType<String>()
          .toList();
      final directorNames = people
          .where((p) => p['Type'] == 'Director')
          .map((p) => p['Name']?.toString())
          .whereType<String>()
          .toList();
      final writerNames = people
          .where((p) => p['Type'] == 'Writer')
          .map((p) => p['Name']?.toString())
          .whereType<String>()
          .toList();

      final actorIds = people
          .where((p) => p['Type'] == 'Actor')
          .map((p) => p['Id']?.toString())
          .whereType<String>()
          .toList();
      final directorIds = people
          .where((p) => p['Type'] == 'Director')
          .map((p) => p['Id']?.toString())
          .whereType<String>()
          .toList();
      final writerIds = people
          .where((p) => p['Type'] == 'Writer')
          .map((p) => p['Id']?.toString())
          .whereType<String>()
          .toList();

      // A pool gathered from a narrowed set of libraries is not the pool a
      // server wide sweep gives, so the scope belongs in the key or a toggled
      // library would keep answering from the cache.
      final parentIds = await _visibleLibraryIds(types);
      final scope = parentIds?.join(',') ?? '';

      final candidatesMap = <String, Map<String, dynamic>>{};
      final futures = <Future<void>>[];

      // A title can come back from more than one pool. The copy that carries
      // People (the people pool's) is the one kept, whichever answered first,
      // since it is the only one the shared-person score can be read from.
      void addCandidates(List<Map<String, dynamic>> items) {
        for (final item in items) {
          final id = item['Id']?.toString() ?? '';
          if (id.isEmpty) continue;
          final held = candidatesMap[id];
          if (held != null &&
              held['People'] != null &&
              item['People'] == null) {
            continue;
          }
          candidatesMap[id] = item;
        }
      }

      // One pool: the cache, a fetch already out for the same key (another row
      // asking for it at the same moment), or a fresh fetch across [parentIds].
      void addPool(
        String cacheKey,
        Future<Map<String, dynamic>> Function(String? parentId) search,
      ) {
        futures.add(() async {
          try {
            final items = await _sharedRecommendationPool(cacheKey, () async {
              final responses = await _searchLibraries(parentIds, search);
              return [
                for (final response in responses) ..._rawItems(response),
              ];
            });
            addCandidates(items);
          } catch (_) {}
        }());
      }

      // The histogram rides along with the candidate fetches rather than
      // ahead of them, so weighting the genres costs the row no extra wait.
      var genreWeights = const <String, double>{};
      futures.add(() async {
        genreWeights = await _genreRarityWeightsFor(serverId, types);
      }());

      // Fetch candidates matching genres in parallel
      if (genres.isNotEmpty) {
        addPool(
          '$serverId:$scope:genres:${types.join(",")}:${genres.join(",")}',
          (parentId) => _client.itemsApi.getItems(
            parentId: parentId,
            includeItemTypes: types,
            genres: genres,
            recursive: true,
            limit: 40,
            fields: _candidateFields,
          ),
        );
      }

      // Fetch candidates matching tags in parallel
      if (tags.isNotEmpty) {
        addPool(
          '$serverId:$scope:tags:${types.join(",")}:${tags.join(",")}',
          (parentId) => _client.itemsApi.getItems(
            parentId: parentId,
            includeItemTypes: types,
            tags: tags,
            recursive: true,
            limit: 40,
            fields: _candidateFields,
          ),
        );
      }

      // Fetch candidates matching any directors, writers, or actors in parallel
      // using a single combined query. A person credited twice (an actor in
      // two roles) is asked for once.
      final allPersonIds = <String>{
        ...directorIds,
        ...writerIds,
        ...actorIds.take(10),
      }.toList(growable: false);
      if (allPersonIds.isNotEmpty) {
        addPool(
          '$serverId:$scope:people:${types.join(",")}:${allPersonIds.join(",")}',
          (parentId) => _client.itemsApi.getItems(
            parentId: parentId,
            includeItemTypes: types,
            personIds: allPersonIds,
            recursive: true,
            limit: 40,
            fields: _candidateFieldsWithPeople,
          ),
        );
      }

      await Future.wait(futures);

      final bool effectiveIncludeWatched = includeWatched ?? prefs.get(UserPreferences.sinceYouWatchedIncludeWatched);
      final bool applyRatingCap = prefs.get(UserPreferences.recommendationsApplyParentalRatingCap);
      final sourceRating = baseItem.officialRating;
      final sourceRatingLevel = _getRatingLevel(sourceRating);
      final baseIsKidsOriented = isKidsOrientedItem(
        genres: genres,
        officialRating: sourceRating,
      );

      final scoredCandidates = <MapEntry<Map<String, dynamic>, double>>[];

      for (final candidate in candidatesMap.values) {
        final id = candidate['Id']?.toString() ?? '';
        if (id.isEmpty || id == baseItem.id) continue;

        // Played check
        final userData = candidate['UserData'] as Map?;
        final isPlayed = userData?['Played'] as bool? ?? false;
        if (!effectiveIncludeWatched && isPlayed) continue;

        // Parental rating constraint upper bound
        if (applyRatingCap) {
          final candRating = candidate['OfficialRating'] as String?;
          if (_getRatingLevel(candRating) > sourceRatingLevel) continue;
        }

        final match = matchRecommendationCandidate(
          candidate,
          genres: genres,
          tags: tags,
          actorNames: actorNames,
          directorNames: directorNames,
          writerNames: writerNames,
          baseStudios: baseStudios,
          baseYear: baseYear,
          baseName: baseItem.name,
          baseIsKidsOriented: baseIsKidsOriented,
          genreWeights: genreWeights,
        );
        if (!match.qualifies) continue;
        scoredCandidates.add(MapEntry(candidate, match.score));
      }

      // The candidate queries page at 40 per library, so a genuinely related
      // title can sit outside them; this second sweep goes looking for it. It
      // is not padding: the same two-signal bar and the same kids gate apply,
      // and a short row is the honest answer when nothing else clears them.
      if (scoredCandidates.length < 15) {
        try {
          final fallbackCacheKey = '$serverId:fallback:${types.join(",")}:${genres.join(",")}';
          final items = await _sharedRecommendationPool(
            fallbackCacheKey,
            () async {
              final res = await _client.itemsApi.getItems(
                includeItemTypes: types,
                genres: genres.isNotEmpty ? genres : null,
                recursive: true,
                limit: 30,
                sortBy: 'ProductionYear,SortName',
                sortOrder: 'Descending',
                // Without People: a title sharing a person with the source is
                // in the people pool already (bar an actor past the tenth),
                // and only titles not already pooled are taken from here.
                fields: _candidateFields,
              );
              return (res['Items'] as List? ?? [])
                  .map((e) => e is Map ? Map<String, dynamic>.from(e) : null)
                  .whereType<Map<String, dynamic>>()
                  .toList();
            },
          );
          for (final item in items) {
            final id = item['Id']?.toString() ?? '';
            if (id.isNotEmpty && !candidatesMap.containsKey(id) && id != baseItem.id) {
              final userData = item['UserData'] as Map?;
              final isPlayed = userData?['Played'] as bool? ?? false;
              if (!effectiveIncludeWatched && isPlayed) continue;

              if (applyRatingCap) {
                final candRating = item['OfficialRating'] as String?;
                if (_getRatingLevel(candRating) > sourceRatingLevel) continue;
              }

              final match = matchRecommendationCandidate(
                item,
                genres: genres,
                tags: tags,
                actorNames: actorNames,
                directorNames: directorNames,
                writerNames: writerNames,
                baseStudios: baseStudios,
                baseYear: baseYear,
                baseName: baseItem.name,
                baseIsKidsOriented: baseIsKidsOriented,
                genreWeights: genreWeights,
              );
              if (!match.qualifies) continue;

              candidatesMap[id] = item;
              scoredCandidates.add(MapEntry(item, match.score));

              // Cap the extra items to prevent bloating
              if (scoredCandidates.length >= 30) {
                break;
              }
            }
          }
        } catch (_) {}
      }

      // Sort by score desc, then by premiere date desc
      scoredCandidates.sort((a, b) {
        final scoreCompare = b.value.compareTo(a.value);
        if (scoreCompare != 0) return scoreCompare;
        final dateA = a.key['PremiereDate'] as String? ?? '';
        final dateB = b.key['PremiereDate'] as String? ?? '';
        return dateB.compareTo(dateA);
      });

      recommendedItems = scoredCandidates
          .take(limit)
          .map((e) => AggregatedItem(
                id: e.key['Id']?.toString() ?? '',
                serverId: serverId,
                rawData: e.key,
              ))
          .toList();
    } else {
      // Online
      var tmdbId = baseItem.tmdbId;
      if (tmdbId == null || tmdbId.isEmpty) {
        try {
          final details = await _client.itemsApi.getItem(baseItem.id);
          final pIds = details['ProviderIds'] as Map?;
          tmdbId = pIds?['Tmdb']?.toString();
          if (tmdbId == null || tmdbId.isEmpty) {
            final imdbId = pIds?['Imdb']?.toString();
            if (imdbId != null && imdbId.isNotEmpty) {
              try {
                final repo = await GetIt.instance.getAsync<SeerrRepository>();
                await repo.ensureInitialized();
                if (repo.isAvailable) {
                  final searchPage = await repo.search(imdbId);
                  if (searchPage.results.isNotEmpty) {
                    tmdbId = searchPage.results.first.id.toString();
                  }
                }
              } catch (_) {}
            }
          }
        } catch (e) {
          mtvProbe('[RowDataSource] Failed to resolve TMDB ID for online recommendations: $e');
        }
      }

      if (tmdbId != null && tmdbId.isNotEmpty) {
        final tmdbIdInt = int.tryParse(tmdbId);
        if (tmdbIdInt != null) {
          // Seerr goes first. Its results carry the server's mediaInfo, which
          // is what lets the blocklist apply, including tags the server has
          // blocklisted by keyword. Direct TMDB is the fallback and can't
          // honor any of that.
          try {
            final repo = await GetIt.instance.getAsync<SeerrRepository>();
            await repo.ensureInitialized();
            if (repo.isAvailable) {
              final isTv = baseItem.type == 'Series';
              final page = isTv
                  ? await repo.getTvRecommendations(tmdbIdInt)
                  : await repo.getMovieRecommendations(tmdbIdInt);

              final blockNsfw = GetIt.instance<SeerrPreferences>().blockNsfw;

              final filtered = page.results.where((item) {
                if (item.isBlacklisted) return false;
                if (blockNsfw) {
                  if (item.adult) return false;
                  final text = '${item.displayTitle} ${item.overview ?? ''}';
                  if (SeerrDiscoverViewModel.nsfwPatterns.any((p) => p.hasMatch(text))) {
                    return false;
                  }
                }
                return true;
              }).toList();

              recommendedItems = filtered.map((item) {
                return AggregatedItem(
                  id: item.id.toString(),
                  serverId: 'seerr',
                  rawData: {
                    'Name': item.displayTitle,
                    'Type': item.mediaType == 'tv' ? 'Series' : 'Movie',
                    'Overview': item.overview ?? '',
                    'PosterPath': item.posterPath ?? '',
                    'BackdropPath': item.backdropPath ?? '',
                    'ProductionYear': _extractYear(item.releaseDate ?? item.firstAirDate),
                    'SeerrMediaType': item.mediaType,
                  },
                );
              }).take(limit).toList();
            }
          } catch (_) {}

          final apiKey = prefs.get(UserPreferences.tmdbApiKey);
          if (recommendedItems.isEmpty && apiKey.isNotEmpty) {
            try {
              final dio = Dio(BaseOptions(
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
              ));
              final isTv = baseItem.type == 'Series';
              final path = isTv
                  ? 'tv/$tmdbIdInt/recommendations'
                  : 'movie/$tmdbIdInt/recommendations';
              final url = 'https://api.themoviedb.org/3/$path';
              final response = await dio.get(
                url,
                queryParameters: {
                  'api_key': apiKey,
                  'language': 'en-US',
                  'page': 1,
                },
              );
              if (response.statusCode == 200 && response.data != null) {
                final results = response.data['results'] as List? ?? [];
                recommendedItems = results.map((res) {
                  final idVal = res['id'];
                  final id = idVal?.toString() ?? '';
                  final title = (res['title'] as String?) ?? (res['name'] as String?) ?? 'Unknown';
                  final posterPath = res['poster_path'] as String? ?? '';
                  final backdropPath = res['backdrop_path'] as String? ?? '';
                  
                  final dateStr = (res['release_date'] as String?) ?? (res['first_air_date'] as String?);
                  int? year;
                  if (dateStr != null && dateStr.length >= 4) {
                    year = int.tryParse(dateStr.substring(0, 4));
                  }
                  
                  final mediaTypeRaw = res['media_type'] as String?;
                  final String type;
                  if (mediaTypeRaw != null) {
                    type = mediaTypeRaw == 'tv' ? 'Series' : 'Movie';
                  } else {
                    type = isTv ? 'Series' : 'Movie';
                  }
                  
                  return AggregatedItem(
                    id: id,
                    serverId: 'seerr',
                    rawData: {
                      'Name': title,
                      'Type': type,
                      'Overview': res['overview'] as String? ?? '',
                      'PosterPath': posterPath,
                      'BackdropPath': backdropPath,
                      'ProductionYear': year,
                      'SeerrMediaType': type == 'Series' ? 'tv' : 'movie',
                    },
                  );
                }).take(limit).toList();
              }
            } catch (e) {
              mtvProbe('[RowDataSource] Direct TMDB recommendation query failed: $e');
            }
          }
        }
      }
    }

    return recommendedItems;
  }

  /// Collection types that can hold each item type, so a search only visits
  /// the libraries worth visiting. A library that declares no type holds
  /// anything, so it is always worth a look.
  static const _libraryTypesByItemType = <String, String>{
    'Movie': 'movies',
    'Series': 'tvshows',
    'Episode': 'tvshows',
  };

  /// Runs [search] once for every library that could hold [includeItemTypes],
  /// or once across the whole server when the user has hidden nothing, and
  /// hands back every answer.
  ///
  /// Neither server leaves a hidden library out of a search, since hiding one
  /// is a display choice rather than a permission, so a row that would sweep
  /// everything has to narrow the search itself.
  Future<List<Map<String, dynamic>>> _searchVisibleLibraries(
    List<String> includeItemTypes,
    Future<Map<String, dynamic>> Function(String? parentId) search,
  ) async =>
      _searchLibraries(await _visibleLibraryIds(includeItemTypes), search);

  /// The same fan out against libraries already resolved, so a caller making
  /// several searches at one scope resolves it once.
  Future<List<Map<String, dynamic>>> _searchLibraries(
    List<String>? parentIds,
    Future<Map<String, dynamic>> Function(String? parentId) search,
  ) async {
    if (parentIds == null) return [await search(null)];

    Future<Map<String, dynamic>?> attempt(String parentId) async {
      try {
        return await search(parentId);
      } catch (_) {
        return null;
      }
    }

    final responses = await Future.wait(parentIds.map(attempt));
    return responses.whereType<Map<String, dynamic>>().toList(growable: false);
  }

  /// The same search parsed into items, ordered by [merge] when more than one
  /// library answered and their separate orderings have to become one.
  Future<List<AggregatedItem>> _searchVisibleLibraryItems(
    String serverId,
    List<String> includeItemTypes,
    Future<Map<String, dynamic>> Function(String? parentId) search, {
    Comparator<AggregatedItem>? merge,
  }) async {
    final responses = await _searchVisibleLibraries(includeItemTypes, search);
    final items = [
      for (final response in responses) ..._parseItems(response, serverId),
    ];
    if (merge != null && responses.length > 1) items.sort(merge);
    return items;
  }

  static String _lastPlayedOf(AggregatedItem item) =>
      item.rawData['UserData']?['LastPlayedDate']?.toString() ?? '';

  /// Newest play first, the order a DatePlayed sort gives, so libraries
  /// answering separately still read as one list.
  static int _byLastPlayed(AggregatedItem a, AggregatedItem b) =>
      _lastPlayedOf(b).compareTo(_lastPlayedOf(a));

  static List<Map<String, dynamic>> _rawItems(Map<String, dynamic> response) =>
      ((response['Items'] as List?) ?? const [])
          .whereType<Map>()
          .map((item) => item.cast<String, dynamic>())
          .toList(growable: false);

  /// What the user hid from My Media, sorted, or none when it cannot be read.
  Future<List<String>> _myMediaExcludes() async {
    if (!GetIt.instance.isRegistered<UserViewsRepository>()) return const [];
    try {
      final excludes = await GetIt.instance<UserViewsRepository>()
          .getMyMediaExcludes();
      return excludes.toList()..sort();
    } catch (_) {
      return const [];
    }
  }

  /// The libraries to search, or null when one sweep of the server is still
  /// right because nothing is hidden.
  Future<List<String>?> _visibleLibraryIds(List<String> includeItemTypes) async {
    if (!GetIt.instance.isRegistered<UserViewsRepository>()) return null;
    try {
      final repo = GetIt.instance<UserViewsRepository>();
      if ((await repo.getMyMediaExcludes()).isEmpty) return null;

      final wanted = includeItemTypes
          .map((type) => _libraryTypesByItemType[type])
          .whereType<String>()
          .toSet();
      final ids = <String>[];
      for (final view in await repo.getUserViews()) {
        final type = view.collectionType.toLowerCase();
        if (view.id.isEmpty) continue;
        if (type.isEmpty || wanted.isEmpty || wanted.contains(type)) {
          ids.add(view.id);
        }
      }
      // Nothing left to search would empty the row, so let the sweep stand and
      // show something rather than nothing.
      return ids.isEmpty ? null : ids;
    } catch (_) {
      return null;
    }
  }

  /// "Because you watched" (2026-10-24): the house's own list for the
  /// signed-in person (`GET /UnifiedSearch/BecauseYouWatched`), worked out
  /// overnight from what they watch, like and asked to watch for, and
  /// re-checked by the server as it answers (their age limit, nothing they
  /// started since, never CALM!).
  ///
  /// Null, so the row is absent rather than empty, when the server has no
  /// such route, did not answer, says the list is not made for this person
  /// (`Ready` false), or it holds nothing yet; and when none of its titles
  /// comes back as an item. The cards keep the server's order, each stamped
  /// with the server's own sentence ([kBecauseYouWatchedReasonKey]), which
  /// Home shows as it is (home_reason.dart).
  Future<HomeRow?> loadBecauseYouWatchedRow(String serverId) async {
    final api = _client.unifiedSearchApi;
    final userId = _client.userId;
    if (api is! BecauseYouWatchedApi || userId == null || userId.isEmpty) {
      return null;
    }
    BecauseYouWatchedList? list;
    try {
      list = await (api as BecauseYouWatchedApi)
          .becauseYouWatched(userId: userId, limit: 20);
    } catch (_) {
      return null;
    }
    if (list == null || !list.showsRow) return null;

    final picks = list.items;
    final byId = <String, AggregatedItem>{};
    try {
      // Asked in Jellyfin's own form (no dashes, lower case), which is how
      // the answer names them and how getItemsByIds matches them up.
      final response = await getItemsByIds(
        _client.itemsApi,
        [for (final p in picks) _normalizedId(p.itemId)],
        fields: _fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      for (final item in _parseItems(response, serverId)) {
        byId[_normalizedId(item.id)] = item;
      }
    } catch (_) {
      return null;
    }
    final items = <AggregatedItem>[
      for (final pick in picks)
        if (byId[_normalizedId(pick.itemId)] case final item?)
          pick.reason == null
              ? item
              : AggregatedItem(
                  id: item.id,
                  serverId: item.serverId,
                  rawData: {
                    ...item.rawData,
                    kBecauseYouWatchedReasonKey: pick.reason,
                  },
                ),
    ];
    if (items.isEmpty) return null;
    return HomeRow(
      id: kBecauseYouWatchedRowId,
      // TODO(l10n)
      title: 'Because you watched',
      items: items,
      rowType: HomeRowType.latestMedia,
      totalCount: items.length,
    );
  }

  static String _normalizedId(String id) =>
      id.replaceAll('-', '').toLowerCase();

  Future<HomeRow> loadRewatchRow(String serverId) async {
    final prefs = GetIt.instance<UserPreferences>();
    final includeMovies = prefs.get(UserPreferences.rewatchIncludeMovies);
    final includeShows = prefs.get(UserPreferences.rewatchIncludeShows);
    final includeCollections = prefs.get(UserPreferences.rewatchIncludeCollections);
    final sortBy = prefs.get(UserPreferences.rewatchSortBy);

    final watchedItems = <AggregatedItem>[];
    final seriesLastPlayedDates = <String, String>{};

    // 1. Movies
    if (includeMovies) {
      try {
        watchedItems.addAll(
          await _searchVisibleLibraryItems(
            serverId,
            const ['Movie'],
            (parentId) => _getItemsWithFallback(
              parentId: parentId,
              includeItemTypes: const ['Movie'],
              filters: const ['IsPlayed'],
              sortBy: 'DatePlayed',
              sortOrder: 'Descending',
              recursive: true,
              limit: 50,
              fields: '$_fields,UserData',
            ),
            merge: _byLastPlayed,
          ),
        );
      } catch (_) {}
    }

    // 2. Shows
    if (includeShows) {
      try {
        final episodes = await _searchVisibleLibraryItems(
          serverId,
          const ['Episode'],
          (parentId) => _getItemsWithFallback(
            parentId: parentId,
            includeItemTypes: const ['Episode'],
            filters: const ['IsPlayed'],
            sortBy: 'DatePlayed',
            sortOrder: 'Descending',
            recursive: true,
            limit: 100,
            fields: 'SeriesId,UserData',
          ),
          merge: _byLastPlayed,
        );
        final seriesIds = <String>[];
        
        for (final ep in episodes) {
          final sId = ep.rawData['SeriesId']?.toString();
          if (sId != null && sId.isNotEmpty) {
            final lpDate = ep.rawData['UserData']?['LastPlayedDate']?.toString() ?? '';
            if (lpDate.isNotEmpty) {
              final existing = seriesLastPlayedDates[sId] ?? '';
              if (lpDate.compareTo(existing) > 0) {
                seriesLastPlayedDates[sId] = lpDate;
              }
            }
            if (!seriesIds.contains(sId)) {
              seriesIds.add(sId);
            }
          }
        }
            
        if (seriesIds.isNotEmpty) {
          final seriesRes = await _client.itemsApi.getItems(
            ids: seriesIds,
            fields: '$_fields,UserData',
          );
          final parsedSeries = _parseItems(seriesRes, serverId);
          
          final checkFutures = parsedSeries.map((s) async {
            final userData = s.rawData['UserData'] as Map?;
            final isPlayed = userData?['Played'] as bool? ?? false;
            final unplayedCount = s.rawData['UnplayedItemCount'] as int? ?? userData?['UnplayedItemCount'] as int? ?? 0;
            
            if (!isPlayed || unplayedCount > 0) return null;
            
            try {
              final episodesRes = await _client.itemsApi.getItems(
                parentId: s.id,
                includeItemTypes: const ['Episode'],
                recursive: true,
                filters: const ['IsUnplayed'],
                limit: 1,
              );
              final itemsCount = episodesRes['TotalRecordCount'] as int? ?? (episodesRes['Items'] as List?)?.length ?? 0;
              if (itemsCount == 0) {
                return s;
              }
            } catch (_) {
              return s;
            }
            return null;
          }).toList();
          
          final checkedResults = await Future.wait(checkFutures);
          final filteredSeries = checkedResults.whereType<AggregatedItem>().toList();
          watchedItems.addAll(filteredSeries);
        }
      } catch (_) {}
    }

    // 3. Collections
    final collectionLastPlayedDates = <String, String>{};
    if (includeCollections) {
      try {
        final res = await _getItemsWithFallback(
          includeItemTypes: const ['BoxSet'],
          recursive: true,
          limit: 50,
          fields: '$_fields',
        );
        final collections = _parseItems(res, serverId);
        
        final collectionFutures = collections.map((col) async {
          try {
            final childrenRes = await _client.itemsApi.getItems(
              parentId: col.id,
              recursive: true,
              fields: 'UserData',
            );
            final children = childrenRes['Items'] as List? ?? [];
            if (children.isNotEmpty && children.every((c) => (c['UserData']?['Played'] as bool?) == true)) {
              // Find max LastPlayedDate of children to assign to the collection
              String maxLp = '';
              for (final c in children) {
                final lp = c['UserData']?['LastPlayedDate']?.toString() ?? '';
                if (lp.compareTo(maxLp) > 0) maxLp = lp;
              }
              return {
                'col': col,
                'isPlayed': true,
                'lastPlayed': maxLp,
              };
            }
          } catch (_) {}
          return {
            'col': col,
            'isPlayed': false,
            'lastPlayed': '',
          };
        }).toList();

        final collectionInfos = await Future.wait(collectionFutures);
        for (final info in collectionInfos) {
          if (info['isPlayed'] as bool) {
            watchedItems.add(info['col'] as AggregatedItem);
            collectionLastPlayedDates[(info['col'] as AggregatedItem).id] = info['lastPlayed'] as String;
          }
        }
      } catch (_) {}
    }

    // Sort the watchedItems
    if (sortBy == RewatchSortBy.recentlyWatched) {
      watchedItems.sort((a, b) {
        String lpA = _lastPlayedOf(a);
        if (a.type == 'BoxSet' && collectionLastPlayedDates.containsKey(a.id)) {
          lpA = collectionLastPlayedDates[a.id]!;
        } else if (a.type == 'Series' && seriesLastPlayedDates.containsKey(a.id)) {
          lpA = seriesLastPlayedDates[a.id]!;
        }
        
        String lpB = _lastPlayedOf(b);
        if (b.type == 'BoxSet' && collectionLastPlayedDates.containsKey(b.id)) {
          lpB = collectionLastPlayedDates[b.id]!;
        } else if (b.type == 'Series' && seriesLastPlayedDates.containsKey(b.id)) {
          lpB = seriesLastPlayedDates[b.id]!;
        }
        return lpB.compareTo(lpA);
      });
    } else {
      watchedItems.shuffle();
    }

    // Take top 15 and resolve rewatch entries in parallel
    final resolveFutures = watchedItems.take(15).map((item) async {
      if (item.type == 'Movie') {
        return item;
      } else if (item.type == 'BoxSet') {
        return item;
      } else if (item.type == 'Series') {
        // Fetch first episode of this series
        try {
          final epRes = await _getItemsWithFallback(
            parentId: item.id,
            includeItemTypes: const ['Episode'],
            recursive: true,
            sortBy: 'SortName,ProductionYear',
            sortOrder: 'Ascending',
            limit: 1,
          );
          final eps = _parseItems(epRes, serverId);
          if (eps.isNotEmpty) {
            return eps.first;
          }
        } catch (_) {}
        return item;
      }
      return item;
    }).toList();

    final resolvedItems = await Future.wait(resolveFutures);

    return HomeRow(
      id: 'rewatch',
      title: 'Rewatch',
      rowType: HomeRowType.latestMedia,
      items: resolvedItems,
    );
  }

  /// The library's genre histogram, turned into a weight per genre.
  ///
  /// One request per server and item-type pair for the life of the session:
  /// /Genres with ItemCounts answers with a count for every genre at once,
  /// which is the whole histogram, so paging the library to count it by hand
  /// is not worth the round trips on a household box. A failure caches the
  /// empty map on purpose. Uniform weights are what the scorer used before
  /// this, and the two-signal bar in [RecommendationMatch.qualifies] is what
  /// actually keeps Little Fawn off a Starport row, so one failed request per
  /// session is the right cost rather than one per row.
  Future<Map<String, double>> _genreRarityWeightsFor(
    String serverId,
    List<String> types,
  ) async {
    final key = '$serverId:${types.join(",")}';
    final cached = _genreRarityWeightCache[key];
    if (cached != null) return cached;
    // Every row of a Home load asks at once; the first request answers all.
    // A block body: remove() hands back this very future, and whenComplete
    // waits on a future its callback returns, which would never finish.
    return _genreWeightsInFlight[key] ??= _fetchGenreRarityWeights(key, types)
        .whenComplete(() {
          _genreWeightsInFlight.remove(key);
        });
  }

  Future<Map<String, double>> _fetchGenreRarityWeights(
    String key,
    List<String> types,
  ) async {
    var weights = const <String, double>{};
    try {
      final response = await _client.itemsApi.getGenres(
        userId: _client.userId,
        recursive: true,
        includeItemTypes: types,
        fields: 'ItemCounts',
        limit: _genreHistogramLimit,
      );
      final counts = <String, int>{};
      for (final genre in _rawItems(response)) {
        final name = genre['Name']?.toString() ?? '';
        if (name.isEmpty) continue;
        // ChildCount counts Episodes and live TV Programs as well as titles,
        // and on this household's server the guide alone puts 1,166 Drama
        // programmes against 37 Drama Movies and Series (measured
        // 2026-09-20), so only the per-type counts describe the shelf the
        // recommendations are drawn from.
        final count = browsableGenreCount(genre, includeItemTypes: types);
        if (count > 0) counts[name] = count;
      }
      weights = genreRarityWeights(counts);
    } catch (_) {}
    _genreRarityWeightCache[key] = weights;
    return weights;
  }
}

/// The floor and ceiling on a genre's rarity weight. The floor never bites
/// with a full histogram, where the commonest genre lands at exactly 1.0; it
/// is there so a caller passing partial counts cannot drive a weight to zero
/// and silently delete a genre from the scoring.
const double kMinGenreRarityWeight = 0.5;
const double kMaxGenreRarityWeight = 3.0;

/// Genres that put an item on the children's shelf, lower-cased.
const Set<String> _kidsGenres = {
  'kids',
  'family',
  'children',
  "children's",
  'childrens',
  'preschool',
};

/// Certificates issued for young children, as Jellyfin spells them.
const Set<String> _youngChildrenRatings = {
  'G',
  'TV-Y',
  'TV-Y7',
  'TV-Y7-FV',
  'TV-G',
  'TVY',
  'TVY7',
  'TVG',
  'U',
  'UC',
  'E',
  'EC',
  'ALL',
};

List<String> _namesOf(dynamic raw) =>
    (raw as List?)
        ?.map((entry) => entry?.toString())
        .whereType<String>()
        .toList(growable: false) ??
    const <String>[];

/// How much a shared genre is worth, keyed by the lower-cased genre name.
///
/// Inverse document frequency, with the commonest genre standing in for the
/// size of the library. /Genres reports how many titles carry each genre but
/// not how many titles exist, and a second request to learn that is not worth
/// the round trip; what the scorer needs is the ordering between genres, and
/// the commonest one as the reference gives that. Measured against the
/// household's 128 Movies and Series on 2026-09-20: Drama 37, Adventure 33,
/// Comedy 31, Sci-Fi & Fantasy 16, Action & Adventure 12, Animation 13,
/// Family 13. Drama therefore lands at 1.0 while the two genres that actually
/// describe Starport Harbor land at 1.7 and 2.0.
///
/// An empty map, the answer when the histogram could not be fetched, means
/// every genre is worth 1.0, which is what the scorer did before this.
Map<String, double> genreRarityWeights(Map<String, int> genreCounts) {
  final counts = <String, int>{};
  for (final entry in genreCounts.entries) {
    final name = entry.key.trim().toLowerCase();
    if (name.isEmpty || entry.value <= 0) continue;
    // This household's Jellyfin 12.1 reports "mystery" and "Mystery" as two
    // Genre entities over disjoint sets of items (measured 2026-09-19, see
    // genre_browse_utils), so case variants have to be added together rather
    // than let one overwrite the other and halve the genre's apparent size.
    counts[name] = (counts[name] ?? 0) + entry.value;
  }
  if (counts.isEmpty) return const <String, double>{};

  final commonest = counts.values.reduce(math.max);
  return <String, double>{
    for (final entry in counts.entries)
      entry.key: (math.log(1 + commonest / entry.value) / math.ln2)
          .clamp(kMinGenreRarityWeight, kMaxGenreRarityWeight)
          .toDouble(),
  };
}

/// Whether an item belongs on the children's shelf.
///
/// the households share this box and one of them has children's content on
/// it. The test is deliberately generous, because the cost of calling a
/// children's film an adult one is that it turns up under "Since you watched
/// Starport Harbor", while the cost of the reverse is a missing card.
bool isKidsOrientedItem({
  required List<String> genres,
  required String? officialRating,
}) {
  for (final genre in genres) {
    if (_kidsGenres.contains(genre.trim().toLowerCase())) return true;
  }

  final rating = officialRating?.trim().toUpperCase() ?? '';
  if (rating.isEmpty) return false;
  if (_youngChildrenRatings.contains(rating)) return true;

  // Age-numbered certificates, the shape most of Europe uses. Seven is the
  // line because TV-Y7 is: above it sits PG and TV-PG, which Starport
  // Harbor carries and which are not children's ratings.
  final digits = RegExp(r'\d+').firstMatch(rating);
  if (digits != null) {
    final age = int.tryParse(digits.group(0)!);
    if (age != null && age <= 7) return true;
  }
  return false;
}

/// Two titles that read as the same series: "Iron Man" and "Iron Man 2",
/// "Starport Harbor" and "Starport One".
bool isSequelOrSimilarTitle(String titleA, String titleB) {
  const stopWords = {
    'the',
    'and',
    'with',
    'from',
    'under',
    'over',
    'about',
    'chapter',
    'part',
    'movie',
    'film',
  };

  List<String> keyWords(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\s]'), ' ')
      .split(RegExp(r'\s+'))
      .where((w) => w.length >= 4 && !stopWords.contains(w))
      .toList();

  final a = keyWords(titleA);
  final b = keyWords(titleB);
  if (a.isEmpty || b.isEmpty) return false;

  final setA = a.toSet();
  final setB = b.toSet();

  // If one title's meaningful words all show up in the other, call it related.
  // That catches "Predator" and "The Predator", "Iron Man" and "Iron Man 2",
  // or "The Dark Knight" and "The Dark Knight Rises", while a single word
  // shared between "Dark Knight" and "Dark Waters" is not enough.
  if (setA.containsAll(setB) || setB.containsAll(setA)) return true;

  // A single subject word that only differs by a short suffix, so pluralized
  // sequels like "Alien" and "Aliens" or "Predator" and "Predators" still
  // count without matching something unrelated like "Alien" and "Alienist".
  if (setA.length == 1 && setB.length == 1) {
    final short = a.first.length <= b.first.length ? a.first : b.first;
    final long = a.first.length <= b.first.length ? b.first : a.first;
    return long.startsWith(short) && long.length - short.length <= 2;
  }

  return false;
}

/// What a candidate actually shares with the item a recommendation row is
/// built from, and what that is worth.
///
/// the owner, the first evening the app was on his television, pointing at a row
/// headed 'Since you watched "Starport Harbor"': "the app roccomended little fawn
/// and racers 3 with starport. little fawn and racers 3 do not make sense in a 'because
/// you watched starport harbor' situation. this is part of the
/// reccomendation engine work we need to do", and "Only the first suggestion
/// makes sense". Measured against the live library on 2026-09-20:
///
///     Starport Harbor   Sci-Fi & Fantasy | Action & Adventure | Drama
///     Starport One       Sci-Fi & Fantasy | Action & Adventure
///     Little Fawn               Animation | Drama | Family
///     Racers 3              Animation | Drama | Family | Adventure
///
/// The only thing the two wrong cards shared was Drama, which 37 of the 128
/// Movies and Series carry, and the old scorer paid 3.0 for it exactly as it
/// paid 3.0 for Sci-Fi & Fantasy. Nor did the parental rating cap stop them:
/// Starport Harbor is TV-PG and both films are G, so they sat comfortably under the
/// ceiling. Hence three changes here: genres are weighted by how rare they
/// are, a card needs more than one signal to appear at all, and the kids line
/// is a gate rather than a term in the sum.
class RecommendationMatch {
  const RecommendationMatch({
    required this.score,
    required this.genreOverlap,
    required this.sharesPerson,
    required this.sharesStudio,
    required this.sharesTag,
    required this.isSequel,
    required this.crossesKidsLine,
  });

  final double score;
  final int genreOverlap;
  final bool sharesPerson;
  final bool sharesStudio;
  final bool sharesTag;
  final bool isSequel;
  final bool crossesKidsLine;

  /// Signals are counted, not summed. Each shared genre is one, and a shared
  /// person, studio or tag is one each however many of them there are, so a
  /// long cast list cannot on its own out-vote what the title is about.
  int get signals =>
      genreOverlap +
      (sharesPerson ? 1 : 0) +
      (sharesStudio ? 1 : 0) +
      (sharesTag ? 1 : 0);

  /// A card earns its place with two independent signals, or with a title
  /// that puts it in the same series. One shared genre is not a
  /// recommendation: "A row of three where two are wrong is worse than a row
  /// of one, because it teaches the household the row is noise."
  bool get qualifies => !crossesKidsLine && (isSequel || signals >= 2);
}

/// Scores [candidate] against the item the row is built from, and decides
/// whether it belongs on the row at all. See [RecommendationMatch].
///
/// [genreWeights] is keyed by lower-cased genre name, as [genreRarityWeights]
/// returns it. An absent genre is worth 1.0, so an empty map reproduces the
/// old uniform weighting.
RecommendationMatch matchRecommendationCandidate(
  Map<String, dynamic> candidate, {
  required List<String> genres,
  required List<String> tags,
  required List<String> actorNames,
  required List<String> directorNames,
  required List<String> writerNames,
  required List<String> baseStudios,
  required int? baseYear,
  required String baseName,
  required bool baseIsKidsOriented,
  Map<String, double> genreWeights = const <String, double>{},
}) {
  double score = 0.0;

  final candidateGenres = _namesOf(candidate['Genres']);
  final candidateGenreSet = candidateGenres.toSet();
  var genreOverlap = 0;
  for (final genre in genres) {
    if (!candidateGenreSet.contains(genre)) continue;
    genreOverlap++;
    score += 3.0 * (genreWeights[genre.trim().toLowerCase()] ?? 1.0);
  }

  final candidateTags = _namesOf(candidate['Tags']).toSet();
  var sharedTags = 0;
  for (final tag in tags) {
    if (candidateTags.contains(tag)) {
      sharedTags++;
      score += 3.0;
    }
  }

  final candidatePeople =
      (candidate['People'] as List?)
          ?.map((e) => e is Map ? Map<String, dynamic>.from(e) : null)
          .whereType<Map<String, dynamic>>()
          .toList() ??
      const <Map<String, dynamic>>[];
  Set<String> namedAs(String type) => candidatePeople
      .where((p) => p['Type'] == type)
      .map((p) => p['Name']?.toString())
      .whereType<String>()
      .toSet();
  final candidateActors = namedAs('Actor');
  final candidateDirectors = namedAs('Director');
  final candidateWriters = namedAs('Writer');

  var sharedPeople = 0;
  for (final actor in actorNames) {
    if (candidateActors.contains(actor)) {
      sharedPeople++;
      score += 5.0;
    }
  }
  for (final director in directorNames) {
    if (candidateDirectors.contains(director)) {
      sharedPeople++;
      score += 6.0;
    }
  }
  for (final writer in writerNames) {
    if (candidateWriters.contains(writer)) {
      sharedPeople++;
      score += 6.0;
    }
  }

  final candidateStudios =
      (candidate['Studios'] as List?)
          ?.map((e) => e is Map ? e['Name']?.toString() : e?.toString())
          .whereType<String>()
          .toSet() ??
      const <String>{};
  var sharedStudios = 0;
  for (final studio in baseStudios) {
    if (candidateStudios.contains(studio)) {
      sharedStudios++;
      score += 3.0;
    }
  }

  final candidateYear = candidate['ProductionYear'] as int?;
  if (candidateYear != null && baseYear != null) {
    if (candidateYear == baseYear) {
      score += 2.0;
    } else if ((candidateYear - baseYear).abs() <= 3) {
      score += 1.0;
    }
  }

  final isSequel = isSequelOrSimilarTitle(
    baseName,
    candidate['Name']?.toString() ?? '',
  );
  if (isSequel) score += 10.0;

  final communityRating = (candidate['CommunityRating'] as num?)?.toDouble();
  if (communityRating != null) {
    score += communityRating / 10.0;
  }

  return RecommendationMatch(
    score: score,
    genreOverlap: genreOverlap,
    sharesPerson: sharedPeople > 0,
    sharesStudio: sharedStudios > 0,
    sharesTag: sharedTags > 0,
    isSequel: isSequel,
    crossesKidsLine:
        isKidsOrientedItem(
          genres: candidateGenres,
          officialRating: candidate['OfficialRating']?.toString(),
        ) !=
        baseIsKidsOriented,
  );
}


class _ParsedStableId {
  final HomeSectionPluginSource source;
  final String serverId;
  final String section;
  final String additionalData;

  _ParsedStableId({
    required this.source,
    required this.serverId,
    required this.section,
    required this.additionalData,
  });
}
