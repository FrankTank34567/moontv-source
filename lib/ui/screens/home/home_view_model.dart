import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/aggregated_library.dart';
import '../../../data/models/home_row.dart';
import '../../../data/repositories/multi_server_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/models/sports_recordings.dart';
import '../../../data/models/team_matchup_art.dart';
import '../../../data/repositories/user_views_repository.dart';
import '../../../data/utils/latest_media_row_normalizer.dart';
import '../../../data/utils/one_card_per_series.dart';
import '../../../data/services/arrival_marks.dart';
import '../../../data/services/connectivity_service.dart';
import '../../../data/services/hidden_channels.dart';
import '../../../data/services/live_sports.dart';
import '../../../data/services/home_row_cache_store.dart';
import '../../../data/services/row_data_source.dart';
import '../../../data/services/age_scope_guide.dart';
import '../../../data/services/age_scope_titles.dart';
import '../../../data/services/home_widget_service.dart';
import '../../../data/services/topshelf_service.dart';
import '../../../data/services/voice_shortcuts_service.dart';
import '../../../data/services/tv_channels_service.dart';
import '../../../data/services/watch_next_service.dart';
import '../../../data/viewmodels/media_bar_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../widgets/cold_start/cold_start_gate.dart';
import 'start_watching_row.dart';
import 'your_team_cards.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/discover_access.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../discover/discover_press.dart';
import 'home_reason.dart' show homeArrivalFactFor;
import 'new_for_you_row.dart';
import 'recommended_home.dart';
import '../../../auth/models/user.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/utils/bounded_concurrency.dart';
import '../../../util/platform_detection.dart';
import '../../../util/server_url.dart';
import '../../../util/sports_game_title.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../data/viewmodels/seerr_discover_view_model.dart';
import '../../widgets/seerr/seerr_shortcuts.dart';
import '../../../data/services/custom_external_lists_service.dart';
import '../../../util/seerr_genre_art.dart';
import '../../../util/mtv_probe.dart';
import 'on_now_roll.dart';

class HomeViewModel extends ChangeNotifier {
  /// Cards in a merged row, matching what a single library row shows.
  static const _mergedRowItemLimit = 15;

  final RowDataSource _dataSource;
  final UserPreferences _prefs;
  final MediaServerClient _client;
  final MediaBarViewModel _mediaBarViewModel;
  final MultiServerRepository _multiServerRepo;
  final String _ownerUserId;
  final HomeRowCacheStore _cacheStore = HomeRowCacheStore();
  final Set<String> _inFlightPagingRowIds = {};
  final Map<String, int> _rowOffsets = {};

  /// How many items a row asks for per page, matching what RowDataSource
  /// requests so the offsets tracked here stay in step with it.
  static const _rowPageSize = 15;

  final TopShelfService _topShelf = TopShelfService();
  final VoiceShortcutsService _voiceShortcuts = VoiceShortcutsService();
  final WatchNextService _watchNext = WatchNextService();
  final TvChannelsService _tvChannels = TvChannelsService();

  /// One per view model, because it holds the five-minute answer to "which
  /// of the household's teams are playing" across every refresh of the row.
  late final UnifiedSearchRepository _unifiedSearch =
      UnifiedSearchRepository(_client);

  List<HomeRow> _rows = [];
  List<HomeRow> get rows => _rows;

  // ---- On Now, true at the moment it is shown (CALM! guide truth) -------
  //
  // the owner 2026-11-13: the On Now cards named whatever was airing when Home last
  // loaded. Each card is now judged when it is painted, and Home's screen arms
  // one timer for [nextOnNowChange]; [rollOnNow] moves the cards on.

  /// What the last rolls read for each channel with a card that ended: the
  /// next few hours, so the following changes on that channel need no
  /// request. Cleared by every full load, which reads the row afresh.
  final Map<String, List<AggregatedItem>> _onNowHeld = {};
  bool _onNowRollInFlight = false;

  /// How far ahead a roll reads a channel's guide.
  static const Duration _onNowHoldAhead = Duration(hours: 2);

  /// The next instant an On Now card on Home stops being true, or null.
  DateTime? nextOnNowChange() => nextOnNowChangeIn(_rows, DateTime.now());

  /// Moves every On Now card whose programme has ended on to what is on its
  /// channel now ([rollOnNowRows]), reading the guide only for channels the
  /// held reads do not cover. Costs nothing when every card is still true.
  Future<void> rollOnNow() async {
    if (_onNowRollInFlight || _isLoading) return;
    _onNowRollInFlight = true;
    try {
      final at = DateTime.now();
      final need = onNowChannelsToRead(_rows, at, _onNowHeld);
      if (need.isNotEmpty && !_isOffline) {
        try {
          final read = await _dataSource.loadOnNowSuccessors(
            _serverId,
            need.toList(growable: false),
            at,
            at.add(_onNowHoldAhead),
          );
          for (final id in need) {
            _onNowHeld[id] = [
              for (final item in read)
                if (item.channelId == id) item,
            ];
          }
        } catch (_) {
          // Unreachable: the ended cards still go, below.
        }
        // A full load that started meanwhile paints the row afresh.
        if (_isLoading) return;
      }
      final rolled = rollOnNowRows(_rows, DateTime.now(), held: _onNowHeld);
      if (identical(rolled, _rows)) return;
      _rows = rolled;
      notifyListeners();
    } finally {
      _onNowRollInFlight = false;
    }
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _bgMergeInFlight = false;

  /// The merged row load [_bgMergeInFlight] guards, so the background
  /// refresh can wait for it ([settleForTopShelf]).
  Future<void>? _bgMergeFuture;
  bool _bgResumeRefreshInFlight = false;
  bool _reloadRequestedWhileLoading = false;
  bool _pendingReloadPreserveExisting = true;
  bool _pendingReloadForceRefresh = false;

  String get _serverId => _client.baseUrl;
  MediaBarViewModel get mediaBarViewModel => _mediaBarViewModel;

  // TV can't download, so it never enters offline browsing mode and keeps
  // rendering its cached rows instead.
  bool get _isOffline =>
      !PlatformDetection.isTV &&
      GetIt.instance.isRegistered<ConnectivityService>() &&
      !GetIt.instance<ConnectivityService>().canReachServer;

  bool get _multiServerEnabled =>
      !_isOffline && _prefs.get(UserPreferences.enableMultiServerLibraries);

  /// Whether a stored address is the server this client is on, ignoring the
  /// harmless ways the two spellings differ, such as a trailing slash or the
  /// `/web/index.html` the dashboard runs under.
  bool _isThisServer(String? storedServerId) {
    if (storedServerId == null || storedServerId.isEmpty) return false;
    return normalizeServerBaseUrl(storedServerId) ==
        normalizeServerBaseUrl(_serverId);
  }

  /// Whether a section should show on this server's home screen.
  ///
  /// The admin config page stamps dynamic rows with whatever address Moonbase
  /// was opened at, which is often not how users reach the server, so a LAN
  /// address against a public domain never matches however it is spelled. With
  /// one server there is nowhere else the row could belong, so keep it anyway.
  bool _belongsToThisServer(HomeSectionConfig cfg) {
    if (cfg.isBuiltin || cfg.pluginSource == HomeSectionPluginSource.custom) {
      return true;
    }
    if (!_multiServerEnabled) return true;
    return _isThisServer(cfg.serverId);
  }

  /// The address a dynamic row loads from. A row carrying an address this
  /// client can't match falls back to the active server rather than reaching
  /// for one it may not be able to see.
  String _sectionServerId(HomeSectionConfig cfg) {
    final stored = cfg.serverId;
    if (stored == null || stored.isEmpty) return _serverId;
    if (!_multiServerEnabled || _isThisServer(stored)) return _serverId;
    return stored;
  }

  String _homeCacheKey() {
    final userId = _ownerUserId;
    final sections = _prefs.get(UserPreferences.homeSectionsJson);
    final multiServer = _prefs.get(UserPreferences.enableMultiServerLibraries);
    final merge = _prefs.get(UserPreferences.mergeContinueWatchingNextUp);
    final blocked = _prefs.get(UserPreferences.blockedParentalRatings);
    // Offline rows are cached separately so cached online rows never hydrate
    // an offline home (and vice versa).
    final offline = _isOffline;
    return '$_serverId|$userId|$sections|$multiServer|$merge|$blocked|'
        'offline:$offline|limit:${_profileLimitSignature()}';
  }

  /// The file this profile's Home is kept in: one per server and profile, so
  /// a switch between profiles paints the other profile's own rows at once.
  String _homeCacheSlot() => '$_serverId|$_ownerUserId';

  /// The client now answers as someone other than the profile this view
  /// model was built for.
  bool get _orphanedBySwitch => (_client.userId ?? '') != _ownerUserId;

  /// The signed-in profile's age limit as the server last said, in the cache
  /// key: a Home written under one limit is never painted under another (a
  /// limit lowered on the server would otherwise show the old titles until
  /// the fetch replaced them).
  static String _profileLimitSignature() {
    final user = _signedInUser();
    if (user == null) return 'none';
    if (!user.parentalPolicyKnown) return 'unknown';
    return '${user.maxParentalRating ?? 'none'}';
  }

  static User? _signedInUser() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) return null;
    try {
      return getIt<UserRepository>().currentUser;
    } catch (_) {
      return null;
    }
  }

  /// Which cached rows a profile may see painted before its fetch answers.
  /// A profile with an age limit, or one whose limit is not known yet
  /// (unless it is an administrator), sees only rows from its own libraries,
  /// which Jellyfin filters for it; rows of outside titles wait for their
  /// live, age-checked load. Fail closed: an unknown limit is treated as one.
  @visibleForTesting
  static bool paintsCachedRow(HomeRow row, {required User? user}) {
    if (!HomeRowCacheStore.isOutsideTitlesRow(row)) return true;
    if (user == null) return true;
    if (!user.parentalPolicyKnown) return user.isAdministrator;
    return user.maxParentalRating == null;
  }

  /// Sections whose load waits on a slow query or an outside service: the
  /// Live TV and sports rows (whole guide reads, team searches), the
  /// recommendation rows (many library queries each), and every row from
  /// outside the libraries. They load in a lane of their own
  /// ([_slowSectionConcurrency]) beside the quick rows
  /// ([_quickSectionConcurrency]), so a slow row near the top never holds the
  /// library rows below it back (2026-11-13: with one lane of three, the
  /// Latest rows started 5 s into the load, behind Since you watched).
  @visibleForTesting
  static bool isSlowSection(HomeSectionConfig cfg) {
    if (cfg.isPluginDynamic) {
      return cfg.pluginSource == HomeSectionPluginSource.custom;
    }
    final type = cfg.type;
    if (_isSeerrSectionType(type) ||
        _isImdbSectionType(type) ||
        _isTmdbSectionType(type) ||
        _isSinceYouWatchedSectionType(type)) {
      return true;
    }
    return switch (type) {
      HomeSectionType.startWatching ||
      HomeSectionType.liveSports ||
      HomeSectionType.liveTv ||
      HomeSectionType.genres ||
      HomeSectionType.studios ||
      HomeSectionType.rewatch ||
      HomeSectionType.becauseYouWatched ||
      HomeSectionType.radarrCalendar ||
      HomeSectionType.sonarrCalendar => true,
      _ => false,
    };
  }

  static const int _quickSectionConcurrency = 4;
  static const int _slowSectionConcurrency = 3;

  /// The section's name in the MTV-HOME probe lines.
  static String _sectionProbeName(HomeSectionConfig cfg) => cfg.isPluginDynamic
      ? 'plugin:${cfg.pluginSource.name}'
      : cfg.type.name;

  static bool _isFavoriteSectionType(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.favoriteMovies ||
      HomeSectionType.favoriteSeries ||
      HomeSectionType.favoriteEpisodes ||
      HomeSectionType.favoritePeople ||
      HomeSectionType.favoriteArtists ||
      HomeSectionType.favoriteMusicVideos ||
      HomeSectionType.favoriteAlbums ||
      HomeSectionType.favoriteSongs => true,
      _ => false,
    };
  }

  static bool _isCollectionsSectionType(HomeSectionType type) {
    return type == HomeSectionType.collections;
  }

  static bool _isGenresSectionType(HomeSectionType type) {
    return type == HomeSectionType.genres;
  }

  static bool _isPlaylistsSectionType(HomeSectionType type) {
    return type == HomeSectionType.playlists;
  }

  static bool _isAudioSectionType(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.audioArtists ||
      HomeSectionType.audioAlbums ||
      HomeSectionType.audioPlaylists => true,
      _ => false,
    };
  }

  /// Sections the offline downloads catalog can answer. Everything else
  /// (live TV, seerr/tmdb/arr externals, server plugin rows) is skipped when
  /// the server is unreachable.
  static bool _isOfflineCapableSection(HomeSectionConfig c) {
    if (!c.isBuiltin) return false;
    return switch (c.type) {
      HomeSectionType.liveTv ||
      HomeSectionType.activeRecordings ||
      HomeSectionType.startWatching ||
      HomeSectionType.liveSports ||
      HomeSectionType.playlists ||
      HomeSectionType.audioPlaylists ||
      HomeSectionType.radarrCalendar ||
      HomeSectionType.sonarrCalendar ||
      // The server's list for the person: nothing offline to answer it.
      HomeSectionType.becauseYouWatched =>
        false,
      final t when _isSeerrSectionType(t) || _isTmdbSectionType(t) => false,
      _ => true,
    };
  }

  static bool _isSeerrSectionType(HomeSectionType type) {
    return type == HomeSectionType.seerrShortcuts ||
        type == HomeSectionType.seerrRecentRequests ||
        type == HomeSectionType.seerrWatchlist ||
        type == HomeSectionType.seerrRecentlyAdded ||
        type == HomeSectionType.seerrPopularMovies ||
        type == HomeSectionType.seerrUpcomingMovies ||
        type == HomeSectionType.seerrPopularSeries ||
        type == HomeSectionType.seerrUpcomingSeries ||
        type == HomeSectionType.seerrTrending ||
        type == HomeSectionType.seerrMovieGenres ||
        type == HomeSectionType.seerrStudios ||
        type == HomeSectionType.seerrSeriesGenres ||
        type == HomeSectionType.seerrNetworks;
  }

  static bool _isTmdbSectionType(HomeSectionType type) {
    return type == HomeSectionType.tmdbPopularMovies ||
        type == HomeSectionType.tmdbTopRatedMovies ||
        type == HomeSectionType.tmdbNowPlayingMovies ||
        type == HomeSectionType.tmdbUpcomingMovies ||
        type == HomeSectionType.tmdbPopularTv ||
        type == HomeSectionType.tmdbTopRatedTv ||
        type == HomeSectionType.tmdbAiringTodayTv ||
        type == HomeSectionType.tmdbOnTheAirTv ||
        type == HomeSectionType.tmdbTrendingMovieDaily ||
        type == HomeSectionType.tmdbTrendingMovieWeekly ||
        type == HomeSectionType.tmdbTrendingTvDaily ||
        type == HomeSectionType.tmdbTrendingTvWeekly ||
        type == HomeSectionType.tmdbTrendingAllWeekly;
  }

  bool _isTmdbSectionEnabled(HomeSectionType type) {
    switch (type) {
      case HomeSectionType.tmdbPopularMovies:
        return _prefs.get(UserPreferences.tmdbPopularMoviesEnabled);
      case HomeSectionType.tmdbTopRatedMovies:
        return _prefs.get(UserPreferences.tmdbTopRatedMoviesEnabled);
      case HomeSectionType.tmdbNowPlayingMovies:
        return _prefs.get(UserPreferences.tmdbNowPlayingMoviesEnabled);
      case HomeSectionType.tmdbUpcomingMovies:
        return _prefs.get(UserPreferences.tmdbUpcomingMoviesEnabled);
      case HomeSectionType.tmdbPopularTv:
        return _prefs.get(UserPreferences.tmdbPopularTvEnabled);
      case HomeSectionType.tmdbTopRatedTv:
        return _prefs.get(UserPreferences.tmdbTopRatedTvEnabled);
      case HomeSectionType.tmdbAiringTodayTv:
        return _prefs.get(UserPreferences.tmdbAiringTodayTvEnabled);
      case HomeSectionType.tmdbOnTheAirTv:
        return _prefs.get(UserPreferences.tmdbOnTheAirTvEnabled);
      case HomeSectionType.tmdbTrendingMovieDaily:
        return _prefs.get(UserPreferences.tmdbTrendingMovieDailyEnabled);
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return _prefs.get(UserPreferences.tmdbTrendingMovieWeeklyEnabled);
      case HomeSectionType.tmdbTrendingTvDaily:
        return _prefs.get(UserPreferences.tmdbTrendingTvDailyEnabled);
      case HomeSectionType.tmdbTrendingTvWeekly:
        return _prefs.get(UserPreferences.tmdbTrendingTvWeeklyEnabled);
      case HomeSectionType.tmdbTrendingAllWeekly:
        return _prefs.get(UserPreferences.tmdbTrendingAllWeeklyEnabled);
      default:
        return false;
    }
  }

  bool _isAnyTmdbSectionEnabled() {
    return _prefs.get(UserPreferences.tmdbPopularMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbTopRatedMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbNowPlayingMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbUpcomingMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbPopularTvEnabled) ||
        _prefs.get(UserPreferences.tmdbTopRatedTvEnabled) ||
        _prefs.get(UserPreferences.tmdbAiringTodayTvEnabled) ||
        _prefs.get(UserPreferences.tmdbOnTheAirTvEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingMovieDailyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingMovieWeeklyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingTvDailyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingTvWeeklyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingAllWeeklyEnabled);
  }

  static bool _isImdbSectionType(HomeSectionType type) {
    return type == HomeSectionType.imdbTop250Movies ||
        type == HomeSectionType.imdbTop250TvShows ||
        type == HomeSectionType.imdbMostPopularMovies ||
        type == HomeSectionType.imdbMostPopularTvShows ||
        type == HomeSectionType.imdbLowestRatedMovies ||
        type == HomeSectionType.imdbTopEnglishMovies;
  }

  bool _isImdbSectionEnabled(HomeSectionType type) {
    switch (type) {
      case HomeSectionType.imdbTop250Movies:
        return _prefs.get(UserPreferences.imdbTop250MoviesEnabled);
      case HomeSectionType.imdbTop250TvShows:
        return _prefs.get(UserPreferences.imdbTop250TvShowsEnabled);
      case HomeSectionType.imdbMostPopularMovies:
        return _prefs.get(UserPreferences.imdbMostPopularMoviesEnabled);
      case HomeSectionType.imdbMostPopularTvShows:
        return _prefs.get(UserPreferences.imdbMostPopularTvShowsEnabled);
      case HomeSectionType.imdbLowestRatedMovies:
        return _prefs.get(UserPreferences.imdbLowestRatedMoviesEnabled);
      case HomeSectionType.imdbTopEnglishMovies:
        return _prefs.get(UserPreferences.imdbTopEnglishMoviesEnabled);
      default:
        return false;
    }
  }

  bool _isAnyImdbSectionEnabled() {
    return _prefs.get(UserPreferences.imdbTop250MoviesEnabled) ||
        _prefs.get(UserPreferences.imdbTop250TvShowsEnabled) ||
        _prefs.get(UserPreferences.imdbMostPopularMoviesEnabled) ||
        _prefs.get(UserPreferences.imdbMostPopularTvShowsEnabled) ||
        _prefs.get(UserPreferences.imdbLowestRatedMoviesEnabled) ||
        _prefs.get(UserPreferences.imdbTopEnglishMoviesEnabled);
  }

  static bool _isSinceYouWatchedSectionType(HomeSectionType type) {
    return type == HomeSectionType.sinceYouWatched1 ||
        type == HomeSectionType.sinceYouWatched2 ||
        type == HomeSectionType.sinceYouWatched3 ||
        type == HomeSectionType.sinceYouWatched4 ||
        type == HomeSectionType.sinceYouWatched5;
  }

  static int _getSinceYouWatchedIndex(HomeSectionType type) {
    switch (type) {
      case HomeSectionType.sinceYouWatched1: return 1;
      case HomeSectionType.sinceYouWatched2: return 2;
      case HomeSectionType.sinceYouWatched3: return 3;
      case HomeSectionType.sinceYouWatched4: return 4;
      case HomeSectionType.sinceYouWatched5: return 5;
      default: return 0;
    }
  }
  ImageApi imageApiForServer(String serverId) {
    if (!_multiServerEnabled) return _dataSource.imageApi;
    return _multiServerRepo.getImageApiForServer(serverId);
  }

  HomeViewModel({
    required RowDataSource dataSource,
    required UserPreferences prefs,
    required MediaServerClient client,
    required MediaBarViewModel mediaBarViewModel,
    required MultiServerRepository multiServerRepo,
  }) : _dataSource = dataSource,
       _prefs = prefs,
       _client = client,
       _mediaBarViewModel = mediaBarViewModel,
       _multiServerRepo = multiServerRepo,
       _ownerUserId = client.userId ?? '';

  /// Every setting besides the section list that decides which rows Home
  /// shows or how it builds them, as one value Home compares to reload on
  /// (2026-10-17: Display Favorites/Collections/Genres/Playlists/Audio/
  /// Studios rows, Merge Recent Rows by Type and the rest changed nothing on
  /// a Home already open; the settings panel sits over a Home that stays).
  static String rowGateSignature(UserPreferences prefs) => [
        prefs.get(UserPreferences.displayFavoritesRows),
        prefs.get(UserPreferences.displayCollectionsRows),
        prefs.get(UserPreferences.displayGenresRows),
        prefs.get(UserPreferences.displayPlaylistsRows),
        prefs.get(UserPreferences.displayAudioRows),
        prefs.get(UserPreferences.displayStudiosRows),
        prefs.get(UserPreferences.displaySinceYouWatchedRows),
        prefs.get(UserPreferences.sinceYouWatchedNumRows),
        prefs.get(UserPreferences.displayRewatchRow),
        prefs.get(UserPreferences.mergeRecentRowsByType),
        prefs.get(UserPreferences.recentlyReleasedSeriesType),
        prefs.get(UserPreferences.nextUpMaxDays),
      ].join('|');

  /// Whether a section whose load threw keeps what is already on screen.
  ///
  /// A thrown load is a transient failure rather than an empty result, so a
  /// populated row stays, and rows the cache restored count too since a first
  /// load is exactly when the cache put them there. With nothing worth keeping
  /// the row clears, so a cold load still drops its placeholder.
  @visibleForTesting
  static bool keepsRowsOnFailure({
    required bool preserveExisting,
    required bool hydratedFromCache,
    required bool hasVisibleRow,
  }) => (preserveExisting || hydratedFromCache) && hasVisibleRow;

  /// The rows that show one card per show ([oneCardPerSeries]): the ones that
  /// carry episodes. Continue Watching and Next Up, whether apart or merged
  /// (the merged row keeps the `resume` type). Start Watching keeps its own
  /// one-airing-per-title rule and is left alone. Every other row is films,
  /// music, libraries, channels or programmes, where a show does not repeat.
  static bool collapsesSeries(HomeRowType rowType) => switch (rowType) {
    HomeRowType.resume || HomeRowType.nextUp => true,
    _ => false,
  };

  /// Whether the home has to load again because the server came back.
  ///
  /// Rows built while it was unreachable came from the downloads catalog, so
  /// they hold only what was downloaded. Connectivity reports every probe it
  /// runs, so only the crossing counts.
  static bool reloadsOnReachability({
    required bool canReachServer,
    required bool couldReachServer,
  }) => canReachServer && !couldReachServer;

  Future<void> load({bool preserveExisting = false, bool forceRefresh = false}) async {
    _checkAndTriggerDailyExternalRowsRefresh();
    if (_isLoading) {
      _reloadRequestedWhileLoading = true;
      _pendingReloadPreserveExisting =
          _pendingReloadPreserveExisting && preserveExisting;
      _pendingReloadForceRefresh =
          _pendingReloadForceRefresh || forceRefresh;
      return;
    }
    _isLoading = true;
    _mediaBarViewModel.load(force: forceRefresh);
    notifyListeners();
    _rowOffsets.clear();
    _multiServerRepo.clearOffsets();
    _onNowHeld.clear();
    final loadClock = Stopwatch()..start();
    try {
      var hydratedFromCache = false;
      if (_rows.isEmpty) {
        final user = _signedInUser();
        final cached = await _cacheStore.read(
          _homeCacheKey(),
          slot: _homeCacheSlot(),
          keepRow: (row) => paintsCachedRow(row, user: user),
        );
        mtvProbe(
          'MTV-HOME cache ${cached == null ? 'miss' : 'hit rows=${cached.length}'} '
          'ms=${loadClock.elapsedMilliseconds}',
        );
        if (cached != null && _rows.isEmpty) {
          // Up to half an hour old: an On Now card whose programme has ended
          // is not painted (the fetch below brings what is on instead).
          _rows = rollOnNowRows(cached, DateTime.now());
          hydratedFromCache = true;
          notifyListeners();
          // Home has something to show, so the cold-start screen has nothing
          // left to hide. It must not sit over a painted home waiting for the
          // network round trip behind it.
          ColdStartGate.instance.markReady('homeCacheHydrated');
        }
      }

      var activeConfigs = _prefs.activeHomeSectionConfigs;
      // The recommended Home for this kind of profile, once per person (the owner,
      // 2026-10-24: "all profiles"; recommended_home.dart). Before the
      // Discover once, which then finds an adult's Discover rows already on.
      if (!_prefs.get(UserPreferences.recommendedHomeApplied) &&
          GetIt.instance.isRegistered<UserRepository>()) {
        final kind = profileKindOf(GetIt.instance<UserRepository>().currentUser);
        if (await applyRecommendedHomeOnce(_prefs, kind: kind)) {
          activeConfigs = _prefs.activeHomeSectionConfigs;
        }
      }
      // The 2026-11-22 trim, once, for a Home nobody has changed
      // (recommended_home.dart, applyHomeTrimOnce).
      if (!_prefs.get(UserPreferences.homeTrim1122Applied) &&
          GetIt.instance.isRegistered<UserRepository>()) {
        final kind = profileKindOf(GetIt.instance<UserRepository>().currentUser);
        if (await applyHomeTrimOnce(_prefs, kind: kind)) {
          activeConfigs = _prefs.activeHomeSectionConfigs;
        }
      }
      // "New for you" in place of Recordings and Recently Added (the owner
      // 2026-11-23), once, for a Home nobody has changed; after the trim, so
      // a Home of 2026-10-24 gets both (recommended_home.dart).
      if (!_prefs.get(UserPreferences.homeNewForYou1123Applied) &&
          GetIt.instance.isRegistered<UserRepository>()) {
        final kind = profileKindOf(GetIt.instance<UserRepository>().currentUser);
        if (await applyNewForYouOnce(_prefs, kind: kind)) {
          activeConfigs = _prefs.activeHomeSectionConfigs;
        }
      }
      // Discover on for adults (the owner, 2026-10-24): asked before the rows are
      // chosen, and the layout switched once (applyDiscoverDefaultOnce).
      final discoverAccess = DiscoverAccess.maybeInstance;
      if (discoverAccess != null &&
          !_prefs.get(UserPreferences.discoverRowsDefaulted)) {
        try {
          await discoverAccess.check().timeout(const Duration(seconds: 6));
        } catch (_) {}
        if (await applyDiscoverDefaultOnce(_prefs,
            offered: discoverAccess.offered)) {
          activeConfigs = _prefs.activeHomeSectionConfigs;
        }
      }
      final fallbackUsed = activeConfigs.isEmpty;
      final configs = fallbackUsed
          ? const [
              HomeSectionConfig(
                type: HomeSectionType.resume,
                enabled: true,
                order: 0,
              ),
              HomeSectionConfig(
                type: HomeSectionType.nextUp,
                enabled: true,
                order: 1,
              ),
              HomeSectionConfig(
                type: HomeSectionType.latestMedia,
                enabled: true,
                order: 2,
              ),
            ]
          : activeConfigs;
      final showFavoritesRows = _prefs.get(
        UserPreferences.displayFavoritesRows,
      );
      final showCollectionsRows = _prefs.get(
        UserPreferences.displayCollectionsRows,
      );
      final showGenresRows = _prefs.get(UserPreferences.displayGenresRows);
      final showPlaylistsRows = _prefs.get(
        UserPreferences.displayPlaylistsRows,
      );
      final showAudioRows = _prefs.get(UserPreferences.displayAudioRows);
      final showSeerrRows = GetIt.instance<PluginSyncService>().seerrAvailable;
      final seerrPrefs = GetIt.instance<SeerrPreferences>();
      // The five Discover lists come from Unified Search for adults only
      // (2026-10-24), never from Moonbase's Seerr link: asked once for this
      // profile before the rows are chosen, so a refused profile never gets
      // a Discover row, not even a placeholder.
      final discover = DiscoverAccess.maybeInstance;
      if (discover != null &&
          configs.any((c) =>
              c.isBuiltin && DiscoverAccess.listForSection(c.type) != null)) {
        try {
          await discover.check().timeout(const Duration(seconds: 6));
        } catch (_) {}
      }
      final showDiscoverRows = discover?.offered ?? false;
      final showImdbRows = _isAnyImdbSectionEnabled();
      final showTmdbRows = _isAnyTmdbSectionEnabled();
      final showSinceYouWatched = _prefs.get(UserPreferences.displaySinceYouWatchedRows);
      final sinceYouWatchedNum = _prefs.get(UserPreferences.sinceYouWatchedNumRows).value;
      final showRewatch = _prefs.get(UserPreferences.displayRewatchRow);
      final showStudiosRows = _prefs.get(UserPreferences.displayStudiosRows);

      final offline = _isOffline;
      final visibleConfigsRaw = configs
          .where(
            (c) =>
                // When offline, only sections the downloads catalog can
                // answer are shown.
                (!offline || _isOfflineCapableSection(c)) &&
                _belongsToThisServer(c) &&
                (showFavoritesRows || !_isFavoriteSectionType(c.type)) &&
                (showCollectionsRows ||
                    !((c.isBuiltin && _isCollectionsSectionType(c.type)) ||
                        (c.isPluginDynamic &&
                            c.pluginSource ==
                                HomeSectionPluginSource.collections))) &&
                (showGenresRows ||
                    !((c.isBuiltin && _isGenresSectionType(c.type)) ||
                        (c.isPluginDynamic &&
                            c.pluginSource ==
                                HomeSectionPluginSource.genres))) &&
                (showStudiosRows || c.type != HomeSectionType.studios) &&
                (showPlaylistsRows ||
                    !((c.isBuiltin && _isPlaylistsSectionType(c.type)) ||
                        (c.isPluginDynamic &&
                            c.pluginSource ==
                                HomeSectionPluginSource.playlists))) &&
                (showAudioRows || !_isAudioSectionType(c.type)) &&
                (!_isSeerrSectionType(c.type) ||
                    (DiscoverAccess.listForSection(c.type) != null
                        ? showDiscoverRows
                        : (showSeerrRows && seerrPrefs.isSeerrHomeRowEnabled(c.type)))) &&
                (!_isImdbSectionType(c.type) || (showImdbRows && _isImdbSectionEnabled(c.type))) &&
                (!_isTmdbSectionType(c.type) || (showTmdbRows && _isTmdbSectionEnabled(c.type))) &&
                // The calendars come through Moonbase's Seerr link and answer
                // 503 without it (2026-10-17), so they wait for it as the
                // Discover rows do.
                (c.type != HomeSectionType.radarrCalendar || (showSeerrRows && _prefs.get(UserPreferences.enableRadarrCalendar))) &&
                (c.type != HomeSectionType.sonarrCalendar || (showSeerrRows && _prefs.get(UserPreferences.enableSonarrCalendar))) &&
                (!_isSinceYouWatchedSectionType(c.type) || (showSinceYouWatched && _getSinceYouWatchedIndex(c.type) <= sinceYouWatchedNum)) &&
                (c.type != HomeSectionType.rewatch || showRewatch),
          )
          .toList(growable: false);

      // Filter out plugin-dynamic rows that duplicate already-enabled built-ins
      // and collapse equivalent plugin-dynamic rows so only the first
      // configured plugin row in a duplicate group remains visible.
      final enabledBuiltinKeys = visibleConfigsRaw
          .where((c) => c.isBuiltin)
          .expand(_duplicateKeysForConfig)
          .toSet();
      final seenPluginKeys = <String>{};
      final visibleConfigs = visibleConfigsRaw
          .where((c) {
            if (!c.isPluginDynamic) return true;
            final duplicateKeys = _duplicateKeysForConfig(c);
            if (duplicateKeys.any(enabledBuiltinKeys.contains)) {
              return false;
            }
            final duplicatesExistingPlugin = duplicateKeys.any(
              seenPluginKeys.contains,
            );
            if (!duplicatesExistingPlugin) {
              seenPluginKeys.addAll(duplicateKeys);
            }
            return !duplicatesExistingPlugin;
          })
          .toList(growable: false);

      final sections = visibleConfigs
          .where((c) => c.isBuiltin)
          .map((c) => c.type)
          .toList();

      if (!sections.contains(HomeSectionType.mediaBar)) {
        _mediaBarViewModel.load(force: forceRefresh);
      }

      final merge = _prefs.get(UserPreferences.mergeContinueWatchingNextUp);
      final effectiveConfigs = visibleConfigs
          .where(
            (c) => !(c.isBuiltin && merge && c.type == HomeSectionType.nextUp),
          )
          .toList();

      final nonResumeEffectiveConfigs = merge
          ? effectiveConfigs
                .where(
                  (c) => !(c.isBuiltin && c.type == HomeSectionType.resume),
                )
                .toList()
          : effectiveConfigs;

      final showMergedResume =
          merge &&
          effectiveConfigs.any(
            (c) => c.isBuiltin && c.type == HomeSectionType.resume,
          );

      if ((!preserveExisting && !hydratedFromCache) || _rows.isEmpty) {
        final placeholders = <HomeRow>[];
        for (final cfg in effectiveConfigs) {
          final placeholder = _placeholderForConfig(cfg);
          if (placeholder != null) {
            placeholders.add(placeholder);
          }
        }
        _rows = placeholders;
        notifyListeners();
      } else {
        final reconciledRows = _reconcilePreservedRows(effectiveConfigs);
        if (!listEquals(_rows, reconciledRows)) {
          _rows = reconciledRows;
          notifyListeners();
        }
      }

      Future<void> loadConfigItem(HomeSectionConfig cfg) async {
        final rowClock = Stopwatch()..start();
        final startedAt = loadClock.elapsedMilliseconds;
        String probe(String result, [int items = 0]) =>
            'MTV-HOME row=${_sectionProbeName(cfg)} '
            'lane=${isSlowSection(cfg) ? 'slow' : 'quick'} '
            'start=$startedAt ms=${rowClock.elapsedMilliseconds} '
            'items=$items result=$result';
        List<HomeRow> sectionRows;
        var failed = false;
        try {
          sectionRows = await _loadConfig(cfg, forceRefresh: forceRefresh);
        } catch (e) {
          if (mtvProbes) debugPrint('[Home] Failed to load section $cfg: $e');
          failed = true;
          final hasVisibleRow = _rowsForConfig(
            _rows,
            cfg,
          ).any((r) => !r.isLoading);
          if (keepsRowsOnFailure(
            preserveExisting: preserveExisting,
            hydratedFromCache: hydratedFromCache,
            hasVisibleRow: hasVisibleRow,
          )) {
            mtvProbe(probe('failed-kept'));
            return;
          }
          sectionRows = const <HomeRow>[];
        }
        final currentConfigs = _prefs.activeHomeSectionConfigs;
        final isStillActive = currentConfigs.any((c) => c.stableId == cfg.stableId);
        if (!isStillActive) {
          // The section was switched off while its request was out. Its rows
          // are not wanted, but the placeholder put down for it at the start
          // of this load is still in the list, and nothing after this point
          // would take it out: a skeleton row that spins forever. On a home
          // painted from the cache (or kept from the last load) the section's
          // row is a populated one instead, and it stayed on screen, and in
          // the cache this load writes, until the next load (TODO-LOG
          // L26095). Every row the section owns goes.
          _stripRowsForConfig(cfg);
          return;
        }
        // Cleanup runs even when the load failed, so the section's loading
        // placeholder is cleared instead of spinning forever.
        final loadedRows = sectionRows
            .map(_shapedRow)
            .where(
              (r) => r.items.isNotEmpty || r.rowType == HomeRowType.liveTv,
            )
            .toList();
        final placeholder = _placeholderForConfig(cfg);
        final loadedIds = loadedRows.map((r) => r.id).toSet();
        // Find the row that immediately follows this section's placeholder /
        // existing rows, so we can re-anchor after removals.

        String? anchorId;
        {
          // Walk forward past the section's current rows to find the next
          // sibling row that won't be removed.
          bool pastSection = false;
          for (final r in _rows) {
            final willRemove =
                (placeholder != null && r.id == placeholder.id) ||
                loadedIds.contains(r.id) ||
                _rowBelongsToConfig(r, cfg);
            if (willRemove) {
              pastSection = true;
            } else if (pastSection) {
              anchorId = r.id;
              break;
            }
          }
        }
        final newRows = List<HomeRow>.from(_rows);
        newRows.removeWhere(
          (r) =>
              (placeholder != null && r.id == placeholder.id) ||
              loadedIds.contains(r.id) ||
              // Also clear any stale rows that belonged to this section from a
              // prior load but were not included in the fresh result. This
              // prevents phantom rows when the section's row-set changes
              // (e.g. library added/removed, latestItemsExcludes updated).
              _rowBelongsToConfig(r, cfg),
        );

        if (loadedRows.isNotEmpty) {
          final insertIndex = anchorId != null
              ? newRows.indexWhere((r) => r.id == anchorId)
              : -1;
          if (insertIndex < 0) {
            // Nothing of this section was on screen to take the place of (a
            // section with no loading placeholder, such as Live sports, which
            // is absent whenever no game is on): it goes where the layout puts
            // it, before the first later section that has a row, rather than
            // at the bottom of Home.
            final at = _indexBeforeLaterSection(cfg, effectiveConfigs, newRows);
            if (at == null) {
              newRows.addAll(loadedRows);
            } else {
              newRows.insertAll(at, loadedRows);
            }
          } else {
            newRows.insertAll(insertIndex, loadedRows);
          }
        }
        _rows = newRows;
        notifyListeners();
        mtvProbe(probe(
          failed ? 'failed' : 'ok',
          loadedRows.fold<int>(0, (n, r) => n + r.items.length),
        ));
      }

      // Two lanes, each in the layout's order (see isSlowSection).
      await Future.wait([
        mapBounded<HomeSectionConfig, void>(
          [
            for (final cfg in nonResumeEffectiveConfigs)
              if (!isSlowSection(cfg)) cfg,
          ],
          _quickSectionConcurrency,
          loadConfigItem,
        ),
        mapBounded<HomeSectionConfig, void>(
          [
            for (final cfg in nonResumeEffectiveConfigs)
              if (isSlowSection(cfg)) cfg,
          ],
          _slowSectionConcurrency,
          loadConfigItem,
        ),
      ]);
      mtvProbe(
        'MTV-HOME load done ms=${loadClock.elapsedMilliseconds} '
        'sections=${nonResumeEffectiveConfigs.length} '
        'hydrated=$hydratedFromCache rows=${_rows.length}',
      );

      // A profile switch replaces this view model but cannot stop a load
      // already out, and the one client now answers as the new profile: rows
      // gathered across the switch are a mix. They are not written to the
      // old profile's Home cache, nor pushed to the Top Shelf, the widgets,
      // Siri or Watch Next over the new profile's own (Fable review
      // 2026-11-29, M-L1).
      if (_orphanedBySwitch) return;
      unawaited(
        _cacheStore.write(_homeCacheKey(), _rows, slot: _homeCacheSlot()),
      );
      _topShelf.update(_rows);
      HomeWidgetService().update(_rows);
      _voiceShortcuts.update(_rows);
      _watchNext.update(_rows);
      _tvChannels.update();
      // The shelf's own reads (live sports, new recordings, CALM!).
      unawaited(_topShelf.refreshFeeds());

      if (showMergedResume) {
        unawaited(_loadResumeAndNextUpInBackground());
      }
    } finally {
      _isLoading = false;
      notifyListeners();
      // The first data fetch is over, whether it succeeded or not. One shot,
      // so later reloads cost nothing.
      ColdStartGate.instance.markReady('homeLoaded');
      if (_orphanedBySwitch) _reloadRequestedWhileLoading = false;
      if (_reloadRequestedWhileLoading) {
        final nextPreserveExisting = _pendingReloadPreserveExisting;
        final nextForceRefresh = _pendingReloadForceRefresh;
        _reloadRequestedWhileLoading = false;
        _pendingReloadPreserveExisting = true;
        _pendingReloadForceRefresh = false;
        await load(preserveExisting: nextPreserveExisting, forceRefresh: nextForceRefresh);
      }
    }
  }

  /// Where a section's first row goes when none of its rows is on screen:
  /// before the first row of a section that comes after [cfg] in [configs]
  /// (the layout's order), or null when no later section has a row.
  int? _indexBeforeLaterSection(
    HomeSectionConfig cfg,
    List<HomeSectionConfig> configs,
    List<HomeRow> rows,
  ) {
    final position = configs.indexOf(cfg);
    if (position < 0) return null;
    for (final later in configs.skip(position + 1)) {
      final placeholder = _placeholderForConfig(later);
      final index = rows.indexWhere(
        (r) =>
            (placeholder != null && r.id == placeholder.id) ||
            _rowBelongsToConfig(r, later),
      );
      if (index >= 0) return index;
    }
    return null;
  }

  /// Drops every row a switched-off section owns: its loading placeholder
  /// and any populated row from the cache or the last load. Notifies only
  /// when something came out.
  void _stripRowsForConfig(HomeSectionConfig cfg) {
    final kept = _rows.where((r) => !_rowBelongsToConfig(r, cfg)).toList();
    if (kept.length == _rows.length) return;
    _rows = kept;
    notifyListeners();
  }

  List<HomeRow> _reconcilePreservedRows(
    List<HomeSectionConfig> effectiveConfigs,
  ) {
    final currentRows = _rows;
    final reconciledRows = <HomeRow>[];

    for (final cfg in effectiveConfigs) {
      final existingRows = _rowsForConfig(currentRows, cfg);
      if (existingRows.isNotEmpty) {
        reconciledRows.addAll(existingRows);
        continue;
      }

      final placeholder = _placeholderForConfig(cfg);
      if (placeholder != null) {
        reconciledRows.add(placeholder);
      }
    }

    return reconciledRows;
  }

  List<HomeRow> _rowsForConfig(List<HomeRow> rows, HomeSectionConfig cfg) {
    return rows
        .where((row) => _rowBelongsToConfig(row, cfg))
        .toList(growable: false);
  }

  /// Every list of items a row is given passes through here, whichever door
  /// it came in by (a section load, a refresh in place, a further page, the
  /// merged Continue Watching row): empty shells dropped, and one card per
  /// show in the rows that carry episodes ([collapsesSeries]).
  List<AggregatedItem> _shapeItems(
    HomeRowType rowType,
    List<AggregatedItem> items,
  ) {
    final kept = _filterEmptyElements(items);
    return collapsesSeries(rowType) ? oneCardPerSeries(kept) : kept;
  }

  /// [_shapeItems] for a whole row. The count the server reported comes down
  /// by what was collapsed, so the row does not ask for a page that would only
  /// hold the same shows again.
  HomeRow _shapedRow(HomeRow row) {
    final items = _shapeItems(row.rowType, row.items);
    final removed = row.items.length - items.length;
    return row.copyWith(
      items: items,
      totalCount: removed > 0
          ? (row.totalCount - removed).clamp(items.length, row.totalCount)
          : null,
    );
  }

  List<AggregatedItem> _filterEmptyElements(List<AggregatedItem> items) {
    return items.where((item) {
      if (item.type == 'BoxSet' || item.type == 'Playlist') {
        if (item.childCount == 0 || item.recursiveItemCount == 0) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  bool _rowBelongsToConfig(HomeRow row, HomeSectionConfig cfg) {
    if (cfg.isPluginDynamic) {
      return row.id == cfg.stableId;
    }

    switch (cfg.type) {
      case HomeSectionType.resume:
        return row.rowType == HomeRowType.resume;
      case HomeSectionType.resumeAudio:
        return row.rowType == HomeRowType.resumeAudio;
      case HomeSectionType.nextUp:
        return row.rowType == HomeRowType.nextUp;
      case HomeSectionType.latestMedia:
        // Only claim rows that belong to the built-in latest-media section.
        // Plugin-dynamic rows (per-collection, per-playlist, etc.) have IDs
        // starting with 'pluginDynamic:' and must NOT be claimed here.
        return row.rowType == HomeRowType.latestMedia &&
            !row.id.startsWith('pluginDynamic:') &&
            !row.id.startsWith('sinceYouWatched') &&
            row.id != 'rewatch' &&
            row.id != kBecauseYouWatchedRowId;
      case HomeSectionType.favoriteMovies:
      case HomeSectionType.favoriteSeries:
      case HomeSectionType.favoriteEpisodes:
      case HomeSectionType.favoritePeople:
      case HomeSectionType.favoriteArtists:
      case HomeSectionType.favoriteMusicVideos:
      case HomeSectionType.favoriteAlbums:
      case HomeSectionType.favoriteSongs:
        return row.rowType == HomeRowType.favorites &&
            row.id == _favoriteRowIdForSection(cfg.type);
      case HomeSectionType.collections:
        // Only claim the single aggregated collections row (id == 'collections').
        // Individual per-collection plugin rows have stableId-based IDs and
        // must NOT be claimed by the built-in section.
        return row.rowType == HomeRowType.collections &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.genres:
        return row.rowType == HomeRowType.genres &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.studios:
        return row.rowType == HomeRowType.studios &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.libraryTilesSmall:
        return row.rowType == HomeRowType.libraryTiles;
      case HomeSectionType.libraryButtons:
        return row.rowType == HomeRowType.libraryTilesSmall;
      case HomeSectionType.playlists:
        return row.rowType == HomeRowType.playlists &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.audioArtists:
        return row.rowType == HomeRowType.audioArtists;
      case HomeSectionType.audioAlbums:
        return row.rowType == HomeRowType.audioAlbums;
      case HomeSectionType.audioPlaylists:
        return row.rowType == HomeRowType.audioPlaylists;
      case HomeSectionType.liveTv:
        return row.rowType == HomeRowType.liveTv ||
            row.rowType == HomeRowType.liveTvOnNow;
      case HomeSectionType.activeRecordings:
        return row.rowType == HomeRowType.activeRecordings;
      case HomeSectionType.newForYou:
        return row.rowType == HomeRowType.newForYou;
      case HomeSectionType.startWatching:
        return row.rowType == HomeRowType.startWatching;
      case HomeSectionType.liveSports:
        return row.rowType == HomeRowType.liveSports;
      case HomeSectionType.seerrShortcuts:
        return row.id == 'seerr_shortcuts';
      case HomeSectionType.seerrRecentRequests:
        return row.id == 'seerr_recent_requests';
      case HomeSectionType.seerrWatchlist:
        return row.id == 'seerr_watchlist';
      case HomeSectionType.seerrRecentlyAdded:
        return row.id == 'seerr_recently_added';
      case HomeSectionType.seerrPopularMovies:
        return row.id == 'seerr_popular_movies';
      case HomeSectionType.seerrUpcomingMovies:
        return row.id == 'seerr_upcoming_movies';
      case HomeSectionType.seerrPopularSeries:
        return row.id == 'seerr_popular_series';
      case HomeSectionType.seerrUpcomingSeries:
        return row.id == 'seerr_upcoming_series';
      case HomeSectionType.seerrTrending:
        return row.id == 'seerr_trending';
      case HomeSectionType.seerrMovieGenres:
        return row.id == 'seerr_movie_genres';
      case HomeSectionType.seerrStudios:
        return row.id == 'seerr_studios';
      case HomeSectionType.seerrSeriesGenres:
        return row.id == 'seerr_series_genres';
      case HomeSectionType.seerrNetworks:
        return row.id == 'seerr_networks';
      case HomeSectionType.imdbTop250Movies:
        return row.id == 'imdb_top_250_movies';
      case HomeSectionType.imdbTop250TvShows:
        return row.id == 'imdb_top_250_tv_shows';
      case HomeSectionType.imdbMostPopularMovies:
        return row.id == 'imdb_most_popular_movies';
      case HomeSectionType.imdbMostPopularTvShows:
        return row.id == 'imdb_most_popular_tv_shows';
      case HomeSectionType.imdbLowestRatedMovies:
        return row.id == 'imdb_lowest_rated_movies';
      case HomeSectionType.imdbTopEnglishMovies:
        return row.id == 'imdb_top_english_movies';
      case HomeSectionType.tmdbPopularMovies:
        return row.id == 'tmdb_popular_movies';
      case HomeSectionType.tmdbTopRatedMovies:
        return row.id == 'tmdb_top_rated_movies';
      case HomeSectionType.tmdbNowPlayingMovies:
        return row.id == 'tmdb_now_playing_movies';
      case HomeSectionType.tmdbUpcomingMovies:
        return row.id == 'tmdb_upcoming_movies';
      case HomeSectionType.tmdbPopularTv:
        return row.id == 'tmdb_popular_tv';
      case HomeSectionType.tmdbTopRatedTv:
        return row.id == 'tmdb_top_rated_tv';
      case HomeSectionType.tmdbAiringTodayTv:
        return row.id == 'tmdb_airing_today_tv';
      case HomeSectionType.tmdbOnTheAirTv:
        return row.id == 'tmdb_on_the_air_tv';
      case HomeSectionType.tmdbTrendingMovieDaily:
        return row.id == 'tmdb_trending_movie_daily';
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return row.id == 'tmdb_trending_movie_weekly';
      case HomeSectionType.tmdbTrendingTvDaily:
        return row.id == 'tmdb_trending_tv_daily';
      case HomeSectionType.tmdbTrendingTvWeekly:
        return row.id == 'tmdb_trending_tv_weekly';
      case HomeSectionType.tmdbTrendingAllWeekly:
        return row.id == 'tmdb_trending_all_weekly';
      case HomeSectionType.radarrCalendar:
        return row.id == 'radarr_calendar';
      case HomeSectionType.sonarrCalendar:
        return row.id == 'sonarr_calendar';
      case HomeSectionType.recentlyReleased:
        return row.rowType == HomeRowType.recentlyReleased;
      case HomeSectionType.mediaBar:
        // Owns no row: claiming Recently Released here let the media bar
        // section's instant empty load delete that row (2026-10-17).
        return false;
      case HomeSectionType.sinceYouWatched1:
      case HomeSectionType.sinceYouWatched2:
      case HomeSectionType.sinceYouWatched3:
      case HomeSectionType.sinceYouWatched4:
      case HomeSectionType.sinceYouWatched5:
        final idx = _getSinceYouWatchedIndex(cfg.type);
        return row.rowType == HomeRowType.latestMedia && row.id == 'sinceYouWatched$idx';
      case HomeSectionType.rewatch:
        return row.rowType == HomeRowType.latestMedia && row.id == 'rewatch';
      case HomeSectionType.becauseYouWatched:
        return row.rowType == HomeRowType.latestMedia &&
            row.id == kBecauseYouWatchedRowId;
      case HomeSectionType.resumeBook:
      case HomeSectionType.none:
        return false;
    }
  }

  /// Builds the one merged row above My Media.
  ///
  /// Four sources, one row. Each is fetched on its own and each is allowed to
  /// fail on its own: a household with no DVR still gets continue watching, and
  /// a server with no library still gets the game it is recording. A source
  /// that throws contributes nothing and takes nothing else down with it
  /// (TIVO-DESIGN-PRINCIPLES.md §7 rule 7: "'Nothing yet' is a fine answer;
  /// 'can't' is not").
  ///
  /// The recordings source is the EXISTING `activeRecordings` section's own
  /// loader rather than a second path to the DVR. Worth knowing what that
  /// loader actually produces: despite the name it returns *every* recording,
  /// newest first, with in-progress ones pulled to the front -- not only the
  /// active ones. This row keeps only the in-progress ones; a finished
  /// recording is stored media and belongs in the Recordings row.
  ///
  /// Returning an empty list means the row is absent, not empty: the caller
  /// drops any row whose items are empty.
  Future<List<HomeRow>> _loadStartWatchingRows() async {
    if (_isOffline) return const [];

    Future<List<AggregatedItem>> guarded(
      Future<List<AggregatedItem>> Function() fetch,
    ) async {
      try {
        return await fetch();
      } catch (_) {
        return const [];
      }
    }

    final now = DateTime.now();
    final results = await Future.wait([
      guarded(() async => (await _dataSource.loadRecordings(_serverId)).items),
      guarded(
        () async => _prefs.filterContinueWatching(
          (await (_multiServerEnabled
                  ? _multiServerRepo.getAggregatedResume()
                  : _dataSource.loadResume(_serverId)))
              .items,
        ),
      ),
      guarded(
        () async => _prefs.filterNextUp(
          (await (_multiServerEnabled
                  ? _multiServerRepo.getAggregatedNextUp()
                  : _dataSource.loadNextUp(_serverId)))
              .items,
        ),
      ),
      guarded(() async {
        final upcoming = upcomingFromTimers(
          await _client.liveTvApi.getTimers(),
          serverId: _serverId,
          now: now,
        );
        // The household's bookings are everyone's: a profile with an age
        // limit is offered only the ones it may watch (2026-09-28).
        final ageScope = AgeScopeGuide.instance;
        if (!ageScope.filters) return upcoming;
        final until = now.add(const Duration(hours: 2));
        await ageScope.ensureCovered(now, until);
        // Left out when the limits cannot be read (allowsBookingRow).
        return [
          for (final item in upcoming)
            if (ageScope.allowsBookingRow(item.rawData, from: now, to: until))
              item,
        ];
      }),
      // The household's teams, from the server's own team tiles. The
      // repository answers from its five-minute cache on most refreshes. A
      // game on a channel the household hid is not offered.
      guarded(_loadFollowedTeamGameItems),
    ]);

    // After the game: a followed team's recording, until the end of the day
    // after it aired. See `your_team_cards.dart`.
    final recordedTeamGames = await _loadRecordedTeamCards(
      now: now,
      liveTeamGames: results[4],
      resumeIds: {for (final item in results[1]) item.id},
    );

    final items = mergeStartWatchingItems(
      recordings: results[0],
      resume: results[1],
      nextUp: results[2],
      upcoming: results[3],
      teamGames: results[4],
      recordedTeamGames: recordedTeamGames,
      now: now,
    );
    if (items.isEmpty) return const [];

    return [
      HomeRow(
        id: 'startWatching',
        title: startWatchingRowTitle,
        items: items,
        rowType: HomeRowType.startWatching,
        totalCount: items.length,
      ),
    ];
  }

  Future<void> refresh({bool preserveExisting = true}) async {
    await load(preserveExisting: preserveExisting);
  }

  // ---- A followed team's games, for the row the owner calls Continue Watching --
  //
  // the owner, 2026-09-26: "the continue watching and up next should suggest teams
  // that ive set to watch just before they are on, and at least for a day
  // after theyve aired and recorded if i havent watched it".
  //
  // On the household's Apple TV the Start Watching row is SWITCHED OFF
  // (synced `homeSections`, profile tv, read off the server 2026-09-26:
  // `startwatching` enabled false) and Continue Watching and Next Up are ONE
  // row (`mergeContinueWatchingNextUp` true, the 'resume' row, first on the
  // screen). So the band-0 cards that were built for Start Watching never
  // reached his screen. They now also go at the FRONT of the merged row,
  // ahead of what the server's resume and next-up lists put there, and
  // nothing else about Home's row order changes.

  /// The household's Team rules, from the same read as the team games and
  /// held as long as they are
  /// ([UnifiedSearchRepository.followedTeamGamesFreshness]), so the rule
  /// list is read once per five minutes however many rows ask.
  ///
  /// The team names also go to Siri (the owner, 2026-10-31: "put on the Lions game"
  /// in one breath), through [VoiceShortcutsService.publishTeams].
  Future<List<FollowedTeamRule>> _followedTeamRules() async {
    final rules = followedTeamRules(await _unifiedSearch.followedTeamRules());
    _voiceShortcuts.publishTeams(
      [for (final r in rules) r.title],
      ruleIds: {for (final r in rules.reversed) r.title.trim(): r.id},
    );
    return rules;
  }

  /// How many of the newest recordings are looked through for a followed
  /// team's game. The feed comes back newest-created first, and a game is
  /// offered for at most about two days, so it sits near the top: 100 is the
  /// same window the Recordings home row reads. A night that imports more
  /// than that many library files could push a game past it; the card is
  /// then simply not offered, never offered wrongly.
  static const int _teamRecordingsWindow = 100;

  /// ProviderIds carries a recorded game's own title (`MoonTvGame`, see
  /// `sports_game_title.dart`), which the card shows as its title.
  static const String _teamRecordingFields =
      'DateCreated,Type,UserData,Overview,Genres,RunTimeTicks,SeriesName,'
      'SeriesId,SeriesPrimaryImageTag,Path,Status,ImageTags,'
      'BackdropImageTags,ParentThumbItemId,ParentThumbImageTag,'
      'PrimaryImageAspectRatio,ProviderIds';

  /// A followed team's recorded games still worth offering. Never throws:
  /// Home without these cards is Home as it was.
  Future<List<AggregatedItem>> _loadRecordedTeamCards({
    required DateTime now,
    required List<AggregatedItem> liveTeamGames,
    required Set<String> resumeIds,
  }) async {
    if (_isOffline) return const [];
    try {
      final teams = await _followedTeamRules();
      if (teams.isEmpty) return const [];
      final response = await _client.liveTvApi.getRecordings(
        limit: _teamRecordingsWindow,
        fields: _teamRecordingFields,
        enableImages: true,
      );
      final raw = response['Items'];
      final recordings = <AggregatedItem>[
        if (raw is List)
          for (final entry in raw)
            if (entry is Map && entry['Id'] != null)
              AggregatedItem(
                id: entry['Id'].toString(),
                serverId: _serverId,
                rawData: Map<String, dynamic>.from(entry),
              ),
      ];
      final cards = recordedTeamGameCards(
        recordings: recordings,
        teams: teams,
        now: now,
        liveGameStarts: teamGameStartsOfferedAt(liveTeamGames, now),
        resumeIds: resumeIds,
        hiddenIds: _prefs.getHiddenContinueWatchingItems().keys.toSet(),
      );
      return await _withRecordedMatchupArt(cards, recordings);
    } catch (_) {
      return const [];
    }
  }

  /// Recorded team cards with the matchup picture stamped on, for a recording
  /// the server has not given its own team art yet (a game that ended minutes
  /// ago). A card that has server art keeps it: the picture is only drawn
  /// where the card has no image. Read from the recording's own words before
  /// the card dropped its description (spoilers), and never allowed to cost a
  /// card: any failure leaves it as it was.
  Future<List<AggregatedItem>> _withRecordedMatchupArt(
    List<AggregatedItem> cards,
    List<AggregatedItem> recordings,
  ) async {
    if (cards.isEmpty) return cards;
    final byId = {for (final r in recordings) r.id: r.rawData};
    final out = <AggregatedItem>[];
    for (final card in cards) {
      final team = startWatchingTeamOf(card);
      final source = byId[card.id] ?? card.rawData;
      String? text(String key) {
        final v = source[key];
        return v is String && v.trim().isNotEmpty ? v : null;
      }

      TeamMatchupArt? art;
      if (team != null) {
        try {
          // The server's own title for the game first ("Drake at the home state
          // State, Sat Dec 5 2:30 PM", read with exact names), and never the
          // description: free text is matched by words, so "Utah Valley"
          // read as Utah and "Western the home state" as the home state (review of
          // 94e043bdf, 2026-12-07). A side the title does not name exactly
          // is left out, and the card keeps the server's picture.
          art = await _unifiedSearch.teamMatchupArt(
            team: team,
            title: text('SeriesName') ?? text('Name'),
            episodeTitle: sportsGameTitle(source) ??
                text('EpisodeTitle') ??
                text('Name'),
          );
        } catch (_) {
          art = null;
        }
      }
      out.add(
        art == null
            ? card
            : AggregatedItem(
                id: card.id,
                serverId: card.serverId,
                rawData: {...card.rawData, kTeamMatchupArtKey: art.toJson()},
              ),
      );
    }
    return out;
  }

  /// Every game of a followed team, live or to come, as Home's team cards
  /// are built, less any on a channel the household hid: the server's team
  /// tiles ([followedTeamGameItems]), then the followed teams' games of the
  /// live sports list that the tiles did not list
  /// ([followedTeamGamesForHome]). The Top Shelf takes its games from that
  /// same list ([LiveSportsRepository], [refreshLiveSports]), so Home on
  /// every device offers what the shelf does (the owner, 2026-11-14: the Spartans
  /// were on the Apple TV and not on the iPhone).
  ///
  /// The tiles answer from a five-minute hold and the list from a quarter
  /// hour's on most calls. A list not yet read is waited for
  /// [_liveSportsWait] at most; Home is not held up for it, and the clock
  /// tick puts its games in once it has arrived.
  Future<List<AggregatedItem>> _loadFollowedTeamGameItems() async {
    final hiddenKnown = HiddenChannels.ensureLoaded(client: _client);
    final liveSports = _liveSportsForTeamCards();
    final games = await _unifiedSearch.followedTeamGames();
    await hiddenKnown;
    return followedTeamGamesForHome(
      tileGames: followedTeamGameItems(
        HiddenChannels.withoutHidden(games, (g) => g.game.channelId),
        serverId: _serverId,
      ),
      liveSports: await liveSports,
      serverId: _serverId,
    );
  }

  /// How long a team card waits for a live sports list not yet read.
  static const Duration _liveSportsWait = Duration(seconds: 2);

  /// The live sports list's games, or the last list read when this one is
  /// slow, or none. Never throws.
  Future<List<AggregatedItem>> _liveSportsForTeamCards() async {
    try {
      final repo = LiveSportsRepository.instance
        ..adoptUnifiedSearch(_client, _unifiedSearch);
      final list = await repo.load().timeout(
        _liveSportsWait,
        onTimeout: () => repo.last,
      );
      return list?.games ?? const [];
    } catch (_) {
      return const [];
    }
  }

  // ---- Live sports, at the top of Home and first on the Top Shelf --------
  //
  // the owner, 2026-10-17: "ensure live sports are first", and "have live sports
  // both in the app and on the top shelf show early, including a couple of
  // hours early". See lib/data/services/live_sports.dart.

  /// The Live sports row's id.
  static const String liveSportsRowId = 'liveSports';

  /// The Live sports section's row: the games on now or starting inside
  /// [kLiveSportsWindow], in the row's order, or nothing (the row is then
  /// absent). Never throws.
  Future<List<HomeRow>> _loadLiveSportsRows() async {
    try {
      final list = await LiveSportsRepository.instance.load();
      if (list == null) return const [];
      // A game the viewer took off Home stays off it.
      final hidden = _prefs.getHiddenContinueWatchingItems();
      // Only a followed team's games take over the top of Home (the owner,
      // 2026-10-24); any other game stays in On Now in its usual place.
      final games = liveSportsOnRow(
        [
          for (final g in liveSportsTakeover(list.games))
            if (!hidden.containsKey(g.id)) g,
        ],
        now: DateTime.now(),
      );
      if (games.isEmpty) return const [];
      return [
        HomeRow(
          id: liveSportsRowId,
          title: kLiveSportsRowTitle,
          items: games,
          rowType: HomeRowType.liveSports,
          totalCount: games.length,
        ),
      ];
    } catch (_) {
      return const [];
    }
  }

  /// For the Home clock tick: re-reads the live sports (held a quarter of an
  /// hour by the repository) and rebuilds the row where it stands, or takes
  /// it away when no game is on or coming. When the row is not on screen and
  /// the section is on, a game coming inside its window brings it back by
  /// reloading Home in place, the way Start Watching comes back. Then has the
  /// Top Shelf read its feeds. Never throws.
  Future<void> refreshLiveSports() async {
    try {
      final sectionOn = _prefs.activeHomeSectionConfigs
          .any((c) => c.type == HomeSectionType.liveSports);
      if (_isOffline || !sectionOn) {
        _replaceLiveSportsRow(null);
      } else {
        final fresh = await _loadLiveSportsRows();
        if (_rows.any((r) => r.id == liveSportsRowId)) {
          _replaceLiveSportsRow(fresh.isEmpty ? null : fresh.first);
        } else if (fresh.isNotEmpty && !_isLoading) {
          await load(preserveExisting: true);
        }
      }
    } catch (_) {
      // Home without the row is Home as it was.
    }
    unawaited(_topShelf.refreshFeeds());
  }

  /// Puts [row] where the Live sports row stands, or removes it (null).
  void _replaceLiveSportsRow(HomeRow? row) {
    final index = _rows.indexWhere((r) => r.id == liveSportsRowId);
    if (index < 0) return;
    final next = List<HomeRow>.of(_rows);
    if (row == null) {
      next.removeAt(index);
    } else {
      next[index] = row;
    }
    _rows = next;
    // Notified even when the games are the same: "7:30 PM" becomes "LIVE"
    // on the clock alone.
    notifyListeners();
  }

  /// For the background refresh (`background_refresh_live.dart`): waits,
  /// within [timeout], for what the Top Shelf is built from after a [load]
  /// that returned before all of it arrived. That is the merged Continue
  /// Watching row, which [load] starts and does not wait for, and the
  /// followed teams' games. Never throws.
  Future<void> settleForTopShelf({
    Duration timeout = const Duration(seconds: 12),
  }) async {
    Future<void> quietly(Future<void> Function() job) async {
      try {
        await job().timeout(timeout);
      } catch (_) {}
    }

    await Future.wait<void>([
      quietly(() async => _bgMergeFuture),
      if (!_isOffline) quietly(() async => _loadFollowedTeamGameItems()),
      // The shelf's own reads (live sports, new recordings, CALM!), in the
      // same budget, so the write after this finds them held.
      if (!_isOffline) quietly(() => _topShelf.refreshFeeds()),
    ]);
  }

  /// Every followed-team card for the front of the merged Continue Watching
  /// row: on now or about to start (from the team tiles), then recorded and
  /// not yet watched. At most as many as band 0 of Start Watching holds.
  Future<List<AggregatedItem>> _loadYourTeamCardsForContinueWatching({
    required Set<String> resumeIds,
  }) async {
    if (_isOffline) return const [];
    final now = DateTime.now();
    List<AggregatedItem> live;
    try {
      live = await _loadFollowedTeamGameItems();
    } catch (_) {
      live = const [];
    }
    final recorded = await _loadRecordedTeamCards(
      now: now,
      liveTeamGames: live,
      resumeIds: resumeIds,
    );
    // The same eligibility, order and cap as band 0 of Start Watching, by
    // running only that band.
    final merged = mergeStartWatchingItems(
      recordings: const [],
      resume: const [],
      nextUp: const [],
      upcoming: const [],
      teamGames: live,
      recordedTeamGames: recorded,
      now: now,
    );
    return _prefs.filterContinueWatching(merged);
  }

  /// [cards] in front of [items], with every piece of each card's game taken
  /// out of what follows, so one game is one card.
  static List<AggregatedItem> withYourTeamCardsFirst(
    List<AggregatedItem> cards,
    List<AggregatedItem> items,
  ) {
    if (cards.isEmpty) return items;
    final covered = <String>{
      for (final card in cards) ...{card.id, ...yourTeamPieceIds(card)},
    };
    return <AggregatedItem>[
      ...cards,
      for (final item in items)
        if (startWatchingKindOf(item) != StartWatchingKind.yourTeam &&
            !covered.contains(item.id))
          item,
    ];
  }

  /// For the Home clock tick: puts the merged Continue Watching row's team
  /// cards right as a game comes inside its lead, ends, or ages out, without
  /// asking the server for the resume and next-up lists again.
  Future<void> _refreshYourTeamCardsInContinueWatching() async {
    if (!_prefs.get(UserPreferences.mergeContinueWatchingNextUp)) return;
    final index = _rows.indexWhere((r) => r.id == 'resume');
    if (index < 0) {
      // The row drops out when it has nothing to show. A game coming inside
      // its lead must bring it back, the way Start Watching comes back.
      if (_isLoading) return;
      final sectionOn = _prefs.activeHomeSectionConfigs
          .any((c) => c.type == HomeSectionType.resume);
      if (!sectionOn) return;
      final cards = await _loadYourTeamCardsForContinueWatching(
        resumeIds: const {},
      );
      if (cards.isEmpty) return;
      if (_rows.any((r) => r.id == 'resume')) return;
      await load(preserveExisting: true);
      return;
    }
    if (_rows[index].isLoading) return;
    final rest = _rows[index].items
        .where((i) => startWatchingKindOf(i) != StartWatchingKind.yourTeam)
        .toList();
    final cards = await _loadYourTeamCardsForContinueWatching(
      resumeIds: {
        for (final item in _rows[index].items)
          if (_hasResumePosition(item)) item.id,
      },
    );
    final now = _rows.indexWhere((r) => r.id == 'resume');
    if (now < 0 || _rows[now].isLoading) return;
    final items = withYourTeamCardsFirst(cards, rest);
    _applyMergedResumeResult(items);
  }

  static bool _hasResumePosition(AggregatedItem item) {
    final ticks = item.rawData['UserData']?['PlaybackPositionTicks'];
    return ticks is num && ticks > 0;
  }

  /// Lightweight refresh for returning to home from a pushed route. Viewing or
  /// playing an item only changes the resume and next-up rows, so this refetches
  /// just those and updates them in place, leaving every other row (and its
  /// pagination, scroll, and focus state) untouched. A full [refresh] still runs
  /// on the Home button, pull-to-refresh, cold start, and periodic refresh.
  Future<void> refreshResumeAndNextUp() async {
    // A full load already covers these rows, so don't compete with it.
    if (_isLoading) return;

    // The merged row is built from the same two rows plus the DVR, so a
    // returning viewer must not be shown the episode they just finished.
    unawaited(_refreshStartWatchingInPlace());

    if (_prefs.get(UserPreferences.mergeContinueWatchingNextUp)) {
      await _loadResumeAndNextUpInBackground();
      return;
    }

    if (_bgResumeRefreshInFlight) return;
    _bgResumeRefreshInFlight = true;
    try {
      await Future.wait([
        _refreshRowInPlace(
          'resume',
          () => _multiServerEnabled
              ? _multiServerRepo.getAggregatedResume()
              : _dataSource.loadResume(_serverId),
          _prefs.filterContinueWatching,
        ),
        _refreshRowInPlace(
          'nextUp',
          () => _multiServerEnabled
              ? _multiServerRepo.getAggregatedNextUp()
              : _dataSource.loadNextUp(_serverId),
          _prefs.filterNextUp,
        ),
        _refreshRowInPlace(
          'resumeAudio',
          () => _multiServerEnabled
              ? _multiServerRepo.getAggregatedResumeAudio()
              : _dataSource.loadResumeAudio(_serverId),
          _prefs.filterContinueWatching,
        ),
      ]);
    } finally {
      _bgResumeRefreshInFlight = false;
    }
    _topShelf.update(_rows);
    HomeWidgetService().update(_rows);
    _voiceShortcuts.update(_rows);
    _watchNext.update(_rows);
    _tvChannels.update();
  }

  /// Rebuilds the merged row where it stands, or removes it when it has
  /// nothing left to say. Does nothing when the row is not on screen, so a
  /// household that switched it off never pays for it.
  /// For the home screen's clock tick: a followed team's game coming inside
  /// its lead ([kYourTeamLead]), or ending, has to reach the row while the viewer sits on Home with nothing
  /// pressed. When the row is on screen it is rebuilt where it stands and
  /// nothing else moves. When it is not (it drops out whenever it has nothing
  /// to offer), an approaching game would otherwise never bring it back until Home was
  /// reloaded by hand, so Home is reloaded in place once it has something to
  /// show. A household that switched the section off pays nothing.
  Future<void> refreshStartWatching() async {
    // The same clock moves the team cards at the front of the merged
    // Continue Watching row, which is where they reach a household with
    // Start Watching switched off, and the Live sports row at the top.
    unawaited(_refreshYourTeamCardsInContinueWatching());
    unawaited(refreshLiveSports());
    if (_rows.any((r) => r.id == 'startWatching')) {
      return _refreshStartWatchingInPlace();
    }
    if (_isLoading) return;
    final sectionOn = _prefs.activeHomeSectionConfigs
        .any((c) => c.type == HomeSectionType.startWatching);
    if (!sectionOn) return;
    final fresh = await _loadStartWatchingRows();
    if (fresh.isEmpty || fresh.first.items.isEmpty) return;
    if (_rows.any((r) => r.id == 'startWatching')) return;
    await load(preserveExisting: true);
  }

  Future<void> _refreshStartWatchingInPlace() async {
    if (!_rows.any((r) => r.id == 'startWatching')) return;
    final fresh = await _loadStartWatchingRows();
    final index = _rows.indexWhere((r) => r.id == 'startWatching');
    if (index < 0) return;
    _rows = List.of(_rows);
    if (fresh.isEmpty) {
      _rows.removeAt(index);
    } else {
      _rows[index] = fresh.first;
    }
    notifyListeners();
  }

  /// Refetches the row with [rowId] and replaces it in place, or removes it when
  /// it becomes empty. Does nothing when the row isn't currently present (e.g.
  /// the section is disabled), so it never disturbs the rest of the list.
  Future<void> _refreshRowInPlace(
    String rowId,
    Future<HomeRow> Function() fetch,
    List<AggregatedItem> Function(List<AggregatedItem>) filter,
  ) async {
    if (!_rows.any((r) => r.id == rowId)) return;
    final HomeRow fresh;
    try {
      fresh = await fetch();
    } catch (_) {
      // Transient failure: keep the existing row rather than wiping it.
      return;
    }
    final index = _rows.indexWhere((r) => r.id == rowId);
    if (index < 0) return;
    final items = _shapeItems(fresh.rowType, filter(fresh.items));
    _rows = List.of(_rows);
    if (items.isEmpty) {
      _rows.removeAt(index);
    } else {
      _rows[index] = _rows[index].copyWith(items: items, isLoading: false);
    }
    notifyListeners();
  }

  Future<void> loadMoreForRow(int rowIndex) async {
    if (rowIndex < 0 || rowIndex >= _rows.length) return;
    final row = _rows[rowIndex];
    if (!row.hasMore || _inFlightPagingRowIds.contains(row.id)) return;

    _inFlightPagingRowIds.add(row.id);
    try {
      final seerrType = _seerrRowTypeForId(row.id);
      if (seerrType != null) {
        await _loadMoreSeerrRow(rowIndex, seerrType);
        return;
      }

      // The aggregated multi-server rows take no offset, so they keep the
      // paging they already had.
      if (row.id == 'resume' &&
          !_multiServerEnabled &&
          _prefs.get(UserPreferences.mergeContinueWatchingNextUp)) {
        await _loadMoreMergedResume(rowIndex);
        return;
      }

      final int currentOffset = _rowOffsets[row.id] ?? row.items.length;
      final (List<AggregatedItem> items, int totalCount) result;
      if (_multiServerEnabled && !row.id.startsWith('pluginDynamic:')) {
        result = await _multiServerRepo.loadMore(row: row);
      } else {
        result = await _dataSource.loadMore(
          row: row,
          serverId: _serverId,
          offset: currentOffset,
        );
      }
      _rowOffsets[row.id] = currentOffset + _rowPageSize;

      final filteredItems = _shapeItems(row.rowType, result.$1);
      final newTotalCount = filteredItems.length <= row.items.length
          ? filteredItems.length
          : (result.$2 - (result.$1.length - filteredItems.length));
      // The rows can have moved while the page was out (a row above taken
      // away or added): the index asked with is not this row's any more, and
      // writing there overwrote a neighbour and left two rows with one id.
      final index = _rows.indexWhere((r) => r.id == row.id);
      if (index < 0) return;
      _rows = List.of(_rows);
      _rows[index] = row.copyWith(
        items: filteredItems,
        totalCount: newTotalCount,
      );
      notifyListeners();
    } catch (_) {
    } finally {
      _inFlightPagingRowIds.remove(row.id);
    }
  }

  Future<List<HomeRow>> _loadConfig(HomeSectionConfig cfg, {bool forceRefresh = false}) async {
    if (cfg.isPluginDynamic) {
      final section = cfg.pluginSection;
      if (section == null || section.isEmpty) return const [];
      final row = await _dataSource.loadDynamicSection(
        rowId: cfg.stableId,
        section: section,
        title: cfg.pluginDisplayText ?? section,
        serverId: _sectionServerId(cfg),
        additionalData: cfg.pluginAdditionalData,
        pluginSource: cfg.pluginSource,
        forceRefresh: forceRefresh,
      );
      return [row];
    }
    return _loadSection(cfg.type, forceRefresh: forceRefresh);
  }

  HomeRow? _placeholderForConfig(HomeSectionConfig cfg) {
    if (cfg.isPluginDynamic) {
      final section = cfg.pluginSection;
      if (section == null || section.isEmpty) return null;
      return HomeRow(
        id: cfg.stableId,
        title: cfg.pluginDisplayText ?? section,
        rowType: HomeRowType.pluginDynamic,
        isLoading: true,
      );
    }
    return _placeholderForSection(cfg.type);
  }

  static Set<String> _duplicateKeysForConfig(HomeSectionConfig cfg) {
    if (cfg.isBuiltin) {
      return _duplicateKeysForBuiltin(cfg.type);
    }
    return const <String>{};
  }

  static Set<String> _duplicateKeysForBuiltin(HomeSectionType type) {
    switch (type) {
      case HomeSectionType.latestMedia:
        return const {'latestMedia'};
      case HomeSectionType.recentlyReleased:
        return const {'recentlyReleased'};
      case HomeSectionType.resume:
        return const {'resume'};
      case HomeSectionType.resumeAudio:
        return const {'resumeAudio'};
      case HomeSectionType.resumeBook:
        return const {'resumeBook'};
      case HomeSectionType.nextUp:
        return const {'nextUp'};
      case HomeSectionType.liveTv:
        return const {'liveTv'};
      case HomeSectionType.libraryTilesSmall:
        return const {'libraryTiles'};
      case HomeSectionType.libraryButtons:
        return const {'libraryButtons'};
      case HomeSectionType.playlists:
        return const {'playlists'};
      case HomeSectionType.favoriteMovies:
        return const {'favoriteMovies'};
      case HomeSectionType.favoriteSeries:
        return const {'favoriteSeries'};
      case HomeSectionType.favoriteEpisodes:
        return const {'favoriteEpisodes'};
      case HomeSectionType.favoritePeople:
        return const {'favoritePeople'};
      case HomeSectionType.favoriteArtists:
        return const {'favoriteArtists'};
      case HomeSectionType.favoriteMusicVideos:
        return const {'favoriteMusicVideos'};
      case HomeSectionType.favoriteAlbums:
        return const {'favoriteAlbums'};
      case HomeSectionType.favoriteSongs:
        return const {'favoriteSongs'};
      case HomeSectionType.collections:
        return const {'collections'};
      case HomeSectionType.genres:
        return const {'genres'};
      case HomeSectionType.studios:
        return const {'studios'};
      case HomeSectionType.activeRecordings:
        return const {'activeRecordings'};
      case HomeSectionType.newForYou:
        return const {kNewForYouRowId};
      case HomeSectionType.startWatching:
        return const {'startWatching'};
      case HomeSectionType.liveSports:
        return const {liveSportsRowId};
      case HomeSectionType.seerrShortcuts:
        return const {'seerrShortcuts'};
      case HomeSectionType.seerrRecentRequests:
        return const {'seerrRecentRequests'};
      case HomeSectionType.seerrWatchlist:
        return const {'seerrWatchlist'};
      case HomeSectionType.seerrRecentlyAdded:
        return const {'seerrRecentlyAdded'};
      case HomeSectionType.seerrPopularMovies:
        return const {'seerrPopularMovies'};
      case HomeSectionType.seerrUpcomingMovies:
        return const {'seerrUpcomingMovies'};
      case HomeSectionType.seerrPopularSeries:
        return const {'seerrPopularSeries'};
      case HomeSectionType.seerrUpcomingSeries:
        return const {'seerrUpcomingSeries'};
      case HomeSectionType.seerrTrending:
        return const {'seerrTrending'};
      case HomeSectionType.seerrMovieGenres:
        return const {'seerrMovieGenres'};
      case HomeSectionType.seerrStudios:
        return const {'seerrStudios'};
      case HomeSectionType.seerrSeriesGenres:
        return const {'seerrSeriesGenres'};
      case HomeSectionType.seerrNetworks:
        return const {'seerrNetworks'};
      case HomeSectionType.audioArtists:
        return const {'audioArtists'};
      case HomeSectionType.audioAlbums:
        return const {'audioAlbums'};
      case HomeSectionType.audioPlaylists:
        return const {'audioPlaylists'};
      case HomeSectionType.imdbTop250Movies:
        return const {'imdbTop250Movies'};
      case HomeSectionType.imdbTop250TvShows:
        return const {'imdbTop250TvShows'};
      case HomeSectionType.imdbMostPopularMovies:
        return const {'imdbMostPopularMovies'};
      case HomeSectionType.imdbMostPopularTvShows:
        return const {'imdbMostPopularTvShows'};
      case HomeSectionType.imdbLowestRatedMovies:
        return const {'imdbLowestRatedMovies'};
      case HomeSectionType.imdbTopEnglishMovies:
        return const {'imdbTopEnglishMovies'};
      case HomeSectionType.tmdbPopularMovies:
        return const {'tmdbPopularMovies'};
      case HomeSectionType.tmdbTopRatedMovies:
        return const {'tmdbTopRatedMovies'};
      case HomeSectionType.tmdbNowPlayingMovies:
        return const {'tmdbNowPlayingMovies'};
      case HomeSectionType.tmdbUpcomingMovies:
        return const {'tmdbUpcomingMovies'};
      case HomeSectionType.tmdbPopularTv:
        return const {'tmdbPopularTv'};
      case HomeSectionType.tmdbTopRatedTv:
        return const {'tmdbTopRatedTv'};
      case HomeSectionType.tmdbAiringTodayTv:
        return const {'tmdbAiringTodayTv'};
      case HomeSectionType.tmdbOnTheAirTv:
        return const {'tmdbOnTheAirTv'};
      case HomeSectionType.tmdbTrendingMovieDaily:
        return const {'tmdbTrendingMovieDaily'};
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return const {'tmdbTrendingMovieWeekly'};
      case HomeSectionType.tmdbTrendingTvDaily:
        return const {'tmdbTrendingTvDaily'};
      case HomeSectionType.tmdbTrendingTvWeekly:
        return const {'tmdbTrendingTvWeekly'};
      case HomeSectionType.tmdbTrendingAllWeekly:
        return const {'tmdbTrendingAllWeekly'};
      case HomeSectionType.radarrCalendar:
        return const {'radarrCalendar'};
      case HomeSectionType.sonarrCalendar:
        return const {'sonarrCalendar'};
      case HomeSectionType.sinceYouWatched1:
        return const {'sinceYouWatched1'};
      case HomeSectionType.sinceYouWatched2:
        return const {'sinceYouWatched2'};
      case HomeSectionType.sinceYouWatched3:
        return const {'sinceYouWatched3'};
      case HomeSectionType.sinceYouWatched4:
        return const {'sinceYouWatched4'};
      case HomeSectionType.sinceYouWatched5:
        return const {'sinceYouWatched5'};
      case HomeSectionType.rewatch:
        return const {'rewatch'};
      case HomeSectionType.becauseYouWatched:
        return const {kBecauseYouWatchedRowId};
      case HomeSectionType.mediaBar:
      case HomeSectionType.none:
        return const <String>{};
    }
  }

  Future<List<HomeRow>> _loadSection(HomeSectionType section, {bool forceRefresh = false}) async {
    final rows = await _loadSectionUnscoped(section, forceRefresh: forceRefresh);
    // The age limit (2026-09-28): outside titles (discovery, TMDb and IMDb
    // charts, "coming soon") a profile with a limit may not be shown are left
    // out of every row; library rows are Jellyfin's and pass as they are.
    final titles = AgeScopeTitles.instance;
    if (!titles.applies || rows.isEmpty) return rows;
    return [
      for (final row in rows)
        if (await titles.keepCards(row.items) case final kept)
          kept.length == row.items.length
              ? row
              : row.copyWith(items: kept, totalCount: kept.length),
    ];
  }

  Future<List<HomeRow>> _loadSectionUnscoped(HomeSectionType section, {bool forceRefresh = false}) async {
    final l10n = currentAppLocalizations();
    final favoritesSortBy = _prefs
        .get(UserPreferences.favoritesRowSortBy)
        .apiValue;
    final favoritesSortOrder = _prefs
        .get(UserPreferences.favoritesRowSortOrder)
        .apiValue;
    final collectionsSortBy = _prefs
        .get(UserPreferences.collectionsRowSortBy)
        .apiValue;
    final collectionsSortOrder = _prefs
        .get(UserPreferences.collectionsRowSortOrder)
        .apiValue;
    final genresSortBy = _prefs.get(UserPreferences.genresRowSortBy).apiValue;
    final genresSortOrder = _prefs
        .get(UserPreferences.genresRowSortOrder)
        .apiValue;
    final genresItemFilter = _prefs
        .get(UserPreferences.genresRowItemFilter)
        .includeItemTypes;
    switch (section) {
      case HomeSectionType.resume:
        final row = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedResume()
            : await _dataSource.loadResume(_serverId);
        return [row.copyWith(items: _prefs.filterContinueWatching(row.items))];
      case HomeSectionType.resumeAudio:
        final row = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedResumeAudio()
            : await _dataSource.loadResumeAudio(_serverId);
        return [row.copyWith(items: _prefs.filterContinueWatching(row.items))];
      case HomeSectionType.nextUp:
        final row = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedNextUp()
            : await _dataSource.loadNextUp(_serverId);
        return [row.copyWith(items: _prefs.filterNextUp(row.items))];
      case HomeSectionType.latestMedia:
        // "Just arrived" heads the Recently Added rows: requested titles
        // that are here now, by when they arrived, which Jellyfin's own
        // Latest cannot tell (a delivered file keeps its source's date;
        // lib/data/services/arrival_marks.dart).
        final arrived = ArrivalMarks.instance.homeRow(
          _client,
          serverId: _serverId,
          forceRefresh: forceRefresh,
        );
        final latest = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedLatestMediaRows()
            : await _loadLatestMediaRows();
        return ArrivalMarks.withJustArrived(latest, await arrived);
      case HomeSectionType.newForYou:
        final row = await _loadNewForYouRow(forceRefresh: forceRefresh);
        return row == null ? const [] : [row];
      case HomeSectionType.playlists:
        final playlistsSortBy = _prefs
            .get(UserPreferences.playlistsRowSortBy)
            .apiValue;
        final playlistsSortOrder = _prefs
            .get(UserPreferences.playlistsRowSortOrder)
            .apiValue;
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedPlaylists(
                  sortBy: playlistsSortBy,
                  sortOrder: playlistsSortOrder,
                )
              : await _dataSource.loadPlaylists(
                  _serverId,
                  sortBy: playlistsSortBy,
                  sortOrder: playlistsSortOrder,
                ),
        ];
      case HomeSectionType.audioArtists:
        final audioSortBy = _prefs
            .get(UserPreferences.audioRowsSortBy)
            .apiValue;
        final audioSortOrder = _prefs
            .get(UserPreferences.audioRowsSortOrder)
            .apiValue;
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedAudioArtists(
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                )
              : await _dataSource.loadAudioArtists(
                  _serverId,
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                ),
        ];
      case HomeSectionType.audioAlbums:
        final audioSortBy = _prefs
            .get(UserPreferences.audioRowsSortBy)
            .apiValue;
        final audioSortOrder = _prefs
            .get(UserPreferences.audioRowsSortOrder)
            .apiValue;
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedAudioAlbums(
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                )
              : await _dataSource.loadAudioAlbums(
                  _serverId,
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                ),
        ];
      case HomeSectionType.audioPlaylists:
        final audioSortBy = _prefs
            .get(UserPreferences.audioRowsSortBy)
            .apiValue;
        final audioSortOrder = _prefs
            .get(UserPreferences.audioRowsSortOrder)
            .apiValue;
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedAudioPlaylists(
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                )
              : await _dataSource.loadAudioPlaylists(
                  _serverId,
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                ),
        ];
      case HomeSectionType.favoriteMovies:
      case HomeSectionType.favoriteSeries:
      case HomeSectionType.favoriteEpisodes:
      case HomeSectionType.favoritePeople:
      case HomeSectionType.favoriteArtists:
      case HomeSectionType.favoriteMusicVideos:
      case HomeSectionType.favoriteAlbums:
      case HomeSectionType.favoriteSongs:
        final favoriteFilter = _favoriteFilterForSection(section);
        final rowId = _favoriteRowIdForSection(section);
        final title = _favoriteTitleForSection(section, l10n);
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedFavorites(
                  rowId: rowId,
                  title: title,
                  includeItemTypes: favoriteFilter.itemTypes,
                  sortBy: favoritesSortBy,
                  sortOrder: favoritesSortOrder,
                )
              : await _dataSource.loadFavorites(
                  _serverId,
                  rowId: rowId,
                  title: title,
                  includeItemTypes: favoriteFilter.itemTypes,
                  sortBy: favoritesSortBy,
                  sortOrder: favoritesSortOrder,
                ),
        ];
      case HomeSectionType.collections:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedCollections(
                  sortBy: collectionsSortBy,
                  sortOrder: collectionsSortOrder,
                )
              : await _dataSource.loadCollections(
                  _serverId,
                  sortBy: collectionsSortBy,
                  sortOrder: collectionsSortOrder,
                ),
        ];
      case HomeSectionType.genres:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedGenres(
                  sortBy: genresSortBy,
                  sortOrder: genresSortOrder,
                  includeItemTypes: genresItemFilter,
                )
              : await _dataSource.loadGenres(
                  _serverId,
                  sortBy: genresSortBy,
                  sortOrder: genresSortOrder,
                  includeItemTypes: genresItemFilter,
                ),
        ];
      case HomeSectionType.studios:
        final studiosSortBy = _prefs.get(UserPreferences.studiosRowSortBy).apiValue;
        final studiosSortOrder = _prefs.get(UserPreferences.studiosRowSortOrder).apiValue;
        final selectedIds = _prefs.get(UserPreferences.studiosRowSelectedIds);
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedStudios(
                  sortBy: studiosSortBy,
                  sortOrder: studiosSortOrder,
                  selectedIds: selectedIds,
                  title: l10n.studios,
                )
              : await _dataSource.loadStudios(
                  _serverId,
                  sortBy: studiosSortBy,
                  sortOrder: studiosSortOrder,
                  selectedIds: selectedIds,
                  title: l10n.studios,
                ),
        ];
      case HomeSectionType.libraryTilesSmall:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedLibraryTiles(
                  rowType: HomeRowType.libraryTiles,
                )
              : await _dataSource.loadLibraryTiles(
                  _serverId,
                  HomeRowType.libraryTiles,
                ),
        ];
      case HomeSectionType.libraryButtons:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedLibraryTiles(
                  rowType: HomeRowType.libraryTilesSmall,
                )
              : await _dataSource.loadLibraryTiles(
                  _serverId,
                  HomeRowType.libraryTilesSmall,
                ),
        ];
      case HomeSectionType.liveTv:
        try {
          if (!await _dataSource.hasLiveTvChannels()) return [];
        } catch (_) {
          return [];
        }
        final rows = <HomeRow>[
          HomeRow(
            id: 'liveTv',
            title: l10n.liveTv,
            rowType: HomeRowType.liveTv,
            items: const [],
          ),
        ];
        try {
          rows.addAll(await _dataSource.loadOnNowRows(_serverId));
          final favorites = await _dataSource.loadFavoritesChannels(_serverId);
          if (favorites.items.isNotEmpty) rows.add(favorites);
        } catch (_) {}
        return rows;
      case HomeSectionType.startWatching:
        return _loadStartWatchingRows();
      case HomeSectionType.liveSports:
        return _loadLiveSportsRows();
      case HomeSectionType.activeRecordings:
        // Real items rather than an empty shell, so what the DVR recorded
        // reaches the same cards as the rest of home.
        try {
          return [await _dataSource.loadRecordings(_serverId)];
        } catch (_) {
          return const [];
        }
      case HomeSectionType.mediaBar:
        _mediaBarViewModel.load();
        return [];
      case HomeSectionType.seerrShortcuts:
        return [await _loadSeerrShortcutsRow(l10n)];
      case HomeSectionType.seerrRecentRequests:
        return _loadSeerrRow(
          SeerrRowType.recentRequests,
          l10n.recentRequests,
          'seerr_recent_requests',
        );
      case HomeSectionType.seerrWatchlist:
        return _loadSeerrRow(
          SeerrRowType.yourWatchlist,
          l10n.yourWatchlist,
          'seerr_watchlist',
        );
      case HomeSectionType.seerrRecentlyAdded:
        return _loadSeerrRow(
          SeerrRowType.recentlyAdded,
          l10n.recentlyAdded,
          'seerr_recently_added',
        );
      case HomeSectionType.seerrPopularMovies:
        return _loadSeerrRow(
          SeerrRowType.popularMovies,
          l10n.popularMovies,
          'seerr_popular_movies',
        );
      case HomeSectionType.seerrUpcomingMovies:
        return _loadSeerrRow(
          SeerrRowType.upcomingMovies,
          l10n.upcomingMovies,
          'seerr_upcoming_movies',
        );
      case HomeSectionType.seerrPopularSeries:
        return _loadSeerrRow(
          SeerrRowType.popularSeries,
          l10n.popularSeries,
          'seerr_popular_series',
        );
      case HomeSectionType.seerrUpcomingSeries:
        return _loadSeerrRow(
          SeerrRowType.upcomingSeries,
          l10n.upcomingSeries,
          'seerr_upcoming_series',
        );
      case HomeSectionType.seerrTrending:
        return _loadSeerrRow(
          SeerrRowType.trending,
          l10n.trending,
          'seerr_trending',
        );
      case HomeSectionType.seerrMovieGenres:
        return _loadSeerrRow(
          SeerrRowType.movieGenres,
          l10n.movieGenres,
          'seerr_movie_genres',
        );
      case HomeSectionType.seerrStudios:
        return _loadSeerrRow(
          SeerrRowType.studios,
          l10n.studios,
          'seerr_studios',
        );
      case HomeSectionType.seerrSeriesGenres:
        return _loadSeerrRow(
          SeerrRowType.seriesGenres,
          l10n.seriesGenres,
          'seerr_series_genres',
        );
      case HomeSectionType.seerrNetworks:
        return _loadSeerrRow(
          SeerrRowType.networks,
          l10n.networks,
          'seerr_networks',
        );
      case HomeSectionType.radarrCalendar:
        return _loadRadarrCalendarRow(forceRefresh: forceRefresh);
      case HomeSectionType.sonarrCalendar:
        return _loadSonarrCalendarRow(forceRefresh: forceRefresh);
      case HomeSectionType.imdbTop250Movies:
        return _loadImdbRow(
          HomeSectionType.imdbTop250Movies,
          l10n.imdbTop250Movies,
          'imdb_top_250_movies',
        );
      case HomeSectionType.imdbTop250TvShows:
        return _loadImdbRow(
          HomeSectionType.imdbTop250TvShows,
          l10n.imdbTop250TvShows,
          'imdb_top_250_tv_shows',
        );
      case HomeSectionType.imdbMostPopularMovies:
        return _loadImdbRow(
          HomeSectionType.imdbMostPopularMovies,
          l10n.imdbMostPopularMovies,
          'imdb_most_popular_movies',
        );
      case HomeSectionType.imdbMostPopularTvShows:
        return _loadImdbRow(
          HomeSectionType.imdbMostPopularTvShows,
          l10n.imdbMostPopularTvShows,
          'imdb_most_popular_tv_shows',
        );
      case HomeSectionType.imdbLowestRatedMovies:
        return _loadImdbRow(
          HomeSectionType.imdbLowestRatedMovies,
          l10n.imdbLowestRatedMovies,
          'imdb_lowest_rated_movies',
        );
      case HomeSectionType.imdbTopEnglishMovies:
        return _loadImdbRow(
          HomeSectionType.imdbTopEnglishMovies,
          l10n.imdbTopEnglishMovies,
          'imdb_top_english_movies',
        );
      case HomeSectionType.tmdbPopularMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbPopularMovies, _words.extListsPopularMovies, 'tmdb_popular_movies');
      case HomeSectionType.tmdbTopRatedMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbTopRatedMovies, _words.extListsTopRatedMovies, 'tmdb_top_rated_movies');
      case HomeSectionType.tmdbNowPlayingMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbNowPlayingMovies, _words.extListsNowPlayingMovies, 'tmdb_now_playing_movies');
      case HomeSectionType.tmdbUpcomingMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbUpcomingMovies, _words.extListsUpcomingMovies, 'tmdb_upcoming_movies');
      case HomeSectionType.tmdbPopularTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbPopularTv, _words.extListsPopularTv, 'tmdb_popular_tv');
      case HomeSectionType.tmdbTopRatedTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbTopRatedTv, _words.extListsTopRatedTv, 'tmdb_top_rated_tv');
      case HomeSectionType.tmdbAiringTodayTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbAiringTodayTv, _words.extListsAiringTodayTv, 'tmdb_airing_today_tv');
      case HomeSectionType.tmdbOnTheAirTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbOnTheAirTv, _words.extListsOnTheAirTv, 'tmdb_on_the_air_tv');
      case HomeSectionType.tmdbTrendingMovieDaily:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingMovieDaily, _words.extListsTrendingMoviesDaily, 'tmdb_trending_movie_daily');
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingMovieWeekly, _words.extListsTrendingMoviesWeekly, 'tmdb_trending_movie_weekly');
      case HomeSectionType.tmdbTrendingTvDaily:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingTvDaily, _words.extListsTrendingTvDaily, 'tmdb_trending_tv_daily');
      case HomeSectionType.tmdbTrendingTvWeekly:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingTvWeekly, _words.extListsTrendingTvWeekly, 'tmdb_trending_tv_weekly');
      case HomeSectionType.tmdbTrendingAllWeekly:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingAllWeekly, _words.extListsTrendingAllWeekly, 'tmdb_trending_all_weekly');
      case HomeSectionType.recentlyReleased:
        return _loadRecentlyReleasedRow();
      case HomeSectionType.sinceYouWatched1:
      case HomeSectionType.sinceYouWatched2:
      case HomeSectionType.sinceYouWatched3:
      case HomeSectionType.sinceYouWatched4:
      case HomeSectionType.sinceYouWatched5:
        final rowIndex = _getSinceYouWatchedIndex(section);
        final row = await _dataSource.loadSinceYouWatchedRow(_serverId, rowIndex);
        return [row];
      case HomeSectionType.rewatch:
        final row = await _dataSource.loadRewatchRow(_serverId);
        return [row];
      case HomeSectionType.becauseYouWatched:
        // Absent (no row at all) when the server has no list for this person.
        final row = await _dataSource.loadBecauseYouWatchedRow(_serverId);
        return row == null ? const <HomeRow>[] : [row];
      case HomeSectionType.resumeBook:
      case HomeSectionType.none:
        return [];
    }
  }

  /// "New for you" (the owner, 2026-11-23): the box's recordings, Just arrived and
  /// Recently Added read as their own rows read them, then made one row
  /// ([buildNewForYouRow]). Each source on its own: one that fails leaves
  /// the others.
  Future<HomeRow?> _loadNewForYouRow({bool forceRefresh = false}) async {
    Future<List<AggregatedItem>> guarded(
      Future<List<AggregatedItem>> Function() fetch,
    ) async {
      try {
        return await fetch();
      } catch (_) {
        return const [];
      }
    }

    final results = await Future.wait([
      guarded(() async => (await _dataSource.loadRecordings(_serverId)).items),
      guarded(() async =>
          (await ArrivalMarks.instance.homeRow(
            _client,
            serverId: _serverId,
            forceRefresh: forceRefresh,
          ))
              ?.items ??
          const []),
      guarded(() async => [
            for (final row in _multiServerEnabled
                ? await _multiServerRepo.getAggregatedLatestMediaRows()
                : await _loadLatestMediaRows())
              ...row.items,
          ]),
    ]);
    // Start Watching already says what is being recorded now.
    final startWatchingOn = _prefs.activeHomeSectionConfigs.any(
      (c) => c.isBuiltin && c.type == HomeSectionType.startWatching,
    );
    return buildNewForYouRow(
      recordings: results[0],
      arrivals: results[1],
      added: results[2],
      arrivedAt: (item) =>
          homeArrivalFactFor(item.id, ArrivalMarks.instance)?.arrivedAt,
      includeInProgress: !startWatchingOn,
      limit: _mergedRowItemLimit,
    );
  }

  Future<List<HomeRow>> _loadLatestMediaRows() {
    return _loadRecentRows(
      load: (lib, type) =>
          _dataSource.loadLatestMedia(lib.id, lib.name, _serverId, type),
      sortKey: (item) => _parseDate(item.rawData['DateCreated']),
      idPrefix: 'latest',
      rowType: HomeRowType.latestMedia,
      mergedTitle: (l10n, descriptor) => l10n.latestLibraryName(descriptor),
      // the owner, 2026-10-23: "Recently arrived should combine movies and shows":
      // one row of both, newest first (combineLatestMoviesAndShows).
      combineMoviesAndShows: true,
    );
  }

  Future<List<HomeRow>> _loadRecentlyReleasedRow() {
    return _loadRecentRows(
      load: (lib, type) =>
          _dataSource.loadRecentlyReleased(lib.id, lib.name, _serverId, type),
      sortKey: _premiereDateOf,
      idPrefix: 'recently_released',
      rowType: HomeRowType.recentlyReleased,
      mergedTitle: (l10n, descriptor) =>
          l10n.recentlyReleasedLibraryName(descriptor),
    );
  }

  /// One row per library, or one row per media kind when the user has asked for
  /// libraries of a kind to be merged.
  Future<List<HomeRow>> _loadRecentRows({
    required Future<HomeRow> Function(AggregatedLibrary lib, String type) load,
    required DateTime? Function(AggregatedItem item) sortKey,
    required String idPrefix,
    required HomeRowType rowType,
    required String Function(AppLocalizations l10n, String descriptor)
        mergedTitle,
    bool combineMoviesAndShows = false,
  }) async {
    final viewsRepo = GetIt.instance<UserViewsRepository>();
    final viewsFuture = viewsRepo.getAllViewsIncludingHidden();
    final configFuture = viewsRepo
        .cachedUserConfiguration()
        .then<Set<String>>((config) => config.latestItemsExcludes.toSet())
        .catchError((_) => const <String>{});

    final views = await viewsFuture;
    final Set<String> latestExcludes = await configFuture;

    final filteredViews = views.where((lib) {
      final collectionType = lib.collectionType.toLowerCase();
      if (collectionType == 'playlists' ||
          collectionType == 'boxsets' ||
          collectionType == 'livetv') {
        return false;
      }
      return !latestExcludes.contains(lib.id);
    }).toList();

    Future<HomeRow?> rowFor(AggregatedLibrary lib) async {
      try {
        return await load(lib, lib.collectionType.toLowerCase());
      } catch (_) {
        return null;
      }
    }

    List<HomeRow> combined(List<(String?, HomeRow)> rows) =>
        combineMoviesAndShows
        ? combineLatestMoviesAndShows(
            rows,
            title: currentAppLocalizations().recentlyAdded,
            limit: _mergedRowItemLimit,
          )
        : [
            for (final (_, row) in rows)
              if (row.items.isNotEmpty) row,
          ];

    if (!_prefs.get(UserPreferences.mergeRecentRowsByType)) {
      final resolved = await Future.wait(filteredViews.map(rowFor));
      return combined([
        for (final (i, row) in resolved.indexed)
          if (row != null) (filteredViews[i].collectionType, row),
      ]);
    }

    final grouped = <String, List<AggregatedLibrary>>{};
    for (final lib in filteredViews) {
      grouped.putIfAbsent(lib.collectionType.toLowerCase(), () => []).add(lib);
    }

    final l10n = currentAppLocalizations();
    final mergedRows = <(String?, HomeRow)>[];
    for (final entry in grouped.entries) {
      final collectionType = entry.key;
      final loadedRows = (await Future.wait(entry.value.map(rowFor)))
          .whereType<HomeRow>();

      // The same title can sit in more than one library, so it is kept once.
      final seenIds = <String>{};
      final allItems = [
        for (final row in loadedRows)
          for (final item in row.items)
            if (seenIds.add(item.id)) item,
      ];
      if (allItems.isEmpty) continue;

      allItems.sort((a, b) {
        final da = sortKey(a);
        final db = sortKey(b);
        if (da != null && db != null) return db.compareTo(da);
        if (da != null) return -1;
        if (db != null) return 1;
        return 0;
      });

      // Trimmed to the same length a single library row gets, so merging
      // changes what a row holds rather than how big it is.
      final items = normalizeLatestMediaItems(
        allItems,
        collectionType: collectionType,
        limit: _mergedRowItemLimit,
      );
      if (items.isEmpty) continue;

      mergedRows.add((
        collectionType,
        HomeRow(
          id: '$mergedTypeRowIdPrefix${idPrefix}_$collectionType',
          title: mergedTitle(
            l10n,
            genericDescriptorForCollectionType(l10n, collectionType),
          ),
          items: items,
          rowType: rowType,
          // Everything the row will ever hold is already here.
          totalCount: items.length,
          isAudio: collectionType == 'music',
        ),
      ));
    }

    return combined(mergedRows);
  }

  static DateTime? _parseDate(dynamic value) =>
      value is String ? DateTime.tryParse(value) : null;

  /// Release date, falling back to the production year and then to when the
  /// item was added, so an item missing one still lands somewhere sensible.
  static DateTime? _premiereDateOf(AggregatedItem item) {
    final premiere = _parseDate(item.rawData['PremiereDate']);
    if (premiere != null) return premiere;
    final year = item.rawData['ProductionYear'];
    if (year is int) return DateTime(year);
    return _parseDate(item.rawData['DateCreated']);
  }

  HomeRow? _placeholderForSection(HomeSectionType section) {
    final row = _placeholderForSectionByType(section);
    final discoverList = DiscoverAccess.listForSection(section);
    if (row == null || discoverList == null) return row;
    return row.copyWith(title: DiscoverAccess.titleOf(discoverList));
  }

  HomeRow? _placeholderForSectionByType(HomeSectionType section) {
    final l10n = currentAppLocalizations();
    switch (section) {
      case HomeSectionType.resume:
        return HomeRow(
          id: 'resume',
          title: l10n.continueWatching,
          rowType: HomeRowType.resume,
          isLoading: true,
        );
      case HomeSectionType.resumeAudio:
        return HomeRow(
          id: 'resumeAudio',
          title: l10n.continueListening,
          rowType: HomeRowType.resumeAudio,
          isLoading: true,
        );
      case HomeSectionType.nextUp:
        return HomeRow(
          id: 'nextUp',
          title: l10n.nextUp,
          rowType: HomeRowType.nextUp,
          isLoading: true,
        );
      case HomeSectionType.latestMedia:
        return HomeRow(
          id: 'latestMedia',
          title: l10n.latestMedia,
          rowType: HomeRowType.latestMedia,
          isLoading: true,
        );
      case HomeSectionType.playlists:
        return HomeRow(
          id: 'playlists',
          title: l10n.playlists,
          rowType: HomeRowType.playlists,
          isLoading: true,
        );
      case HomeSectionType.audioArtists:
        return HomeRow(
          id: 'audioArtists',
          title: l10n.artists,
          rowType: HomeRowType.audioArtists,
          isLoading: true,
          isAudio: true,
        );
      case HomeSectionType.audioAlbums:
        return HomeRow(
          id: 'audioAlbums',
          title: l10n.albums,
          rowType: HomeRowType.audioAlbums,
          isLoading: true,
          isAudio: true,
        );
      case HomeSectionType.audioPlaylists:
        return HomeRow(
          id: 'audioPlaylists',
          title: l10n.audioPlaylists,
          rowType: HomeRowType.audioPlaylists,
          isLoading: true,
          isAudio: true,
        );
      case HomeSectionType.favoriteMovies:
      case HomeSectionType.favoriteSeries:
      case HomeSectionType.favoriteEpisodes:
      case HomeSectionType.favoritePeople:
      case HomeSectionType.favoriteArtists:
      case HomeSectionType.favoriteMusicVideos:
      case HomeSectionType.favoriteAlbums:
      case HomeSectionType.favoriteSongs:
        return HomeRow(
          id: _favoriteRowIdForSection(section),
          title: _favoriteTitleForSection(section, l10n),
          rowType: HomeRowType.favorites,
          isLoading: true,
        );
      case HomeSectionType.collections:
        return HomeRow(
          id: 'collections',
          title: l10n.collections,
          rowType: HomeRowType.collections,
          isLoading: true,
        );
      case HomeSectionType.genres:
        return HomeRow(
          id: 'genres',
          title: l10n.genres,
          rowType: HomeRowType.genres,
          isLoading: true,
        );
      case HomeSectionType.studios:
        return HomeRow(
          id: 'studios',
          title: l10n.studios,
          rowType: HomeRowType.studios,
          isLoading: true,
        );
      case HomeSectionType.libraryTilesSmall:
        return HomeRow(
          id: 'libraryTiles',
          title: l10n.myMedia,
          rowType: HomeRowType.libraryTiles,
          isLoading: true,
        );
      case HomeSectionType.libraryButtons:
        return HomeRow(
          id: 'libraryTilesSmall',
          title: l10n.myMedia,
          rowType: HomeRowType.libraryTilesSmall,
          isLoading: true,
        );
      case HomeSectionType.seerrRecentRequests:
        return HomeRow(
          id: 'seerr_recent_requests',
          title: l10n.recentRequests,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrWatchlist:
        return HomeRow(
          id: 'seerr_watchlist',
          title: l10n.yourWatchlist,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrRecentlyAdded:
        return HomeRow(
          id: 'seerr_recently_added',
          title: l10n.recentlyAdded,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrPopularMovies:
        return HomeRow(
          id: 'seerr_popular_movies',
          title: l10n.popularMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrUpcomingMovies:
        return HomeRow(
          id: 'seerr_upcoming_movies',
          title: l10n.upcomingMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrPopularSeries:
        return HomeRow(
          id: 'seerr_popular_series',
          title: l10n.popularSeries,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrUpcomingSeries:
        return HomeRow(
          id: 'seerr_upcoming_series',
          title: l10n.upcomingSeries,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrShortcuts:
        return _seerrShortcutsRow(l10n);
      case HomeSectionType.seerrTrending:
        return HomeRow(
          id: 'seerr_trending',
          title: l10n.trending,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrMovieGenres:
        return HomeRow(
          id: 'seerr_movie_genres',
          title: l10n.movieGenres,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrStudios:
        return HomeRow(
          id: 'seerr_studios',
          title: l10n.studios,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrSeriesGenres:
        return HomeRow(
          id: 'seerr_series_genres',
          title: l10n.seriesGenres,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrNetworks:
        return HomeRow(
          id: 'seerr_networks',
          title: l10n.networks,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.radarrCalendar:
        return HomeRow(
          id: 'radarr_calendar',
          title: _words.homeRowMoviesComingSoon,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.sonarrCalendar:
        return HomeRow(
          id: 'sonarr_calendar',
          title: _words.homeRowShowsComingSoon,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbTop250Movies:
        return HomeRow(
          id: 'imdb_top_250_movies',
          title: l10n.imdbTop250Movies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbTop250TvShows:
        return HomeRow(
          id: 'imdb_top_250_tv_shows',
          title: l10n.imdbTop250TvShows,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbMostPopularMovies:
        return HomeRow(
          id: 'imdb_most_popular_movies',
          title: l10n.imdbMostPopularMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbMostPopularTvShows:
        return HomeRow(
          id: 'imdb_most_popular_tv_shows',
          title: l10n.imdbMostPopularTvShows,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbLowestRatedMovies:
        return HomeRow(
          id: 'imdb_lowest_rated_movies',
          title: l10n.imdbLowestRatedMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbTopEnglishMovies:
        return HomeRow(
          id: 'imdb_top_english_movies',
          title: l10n.imdbTopEnglishMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbPopularMovies:
        return HomeRow(
          id: 'tmdb_popular_movies',
          title: _words.extListsPopularMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTopRatedMovies:
        return HomeRow(
          id: 'tmdb_top_rated_movies',
          title: _words.extListsTopRatedMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbNowPlayingMovies:
        return HomeRow(
          id: 'tmdb_now_playing_movies',
          title: _words.extListsNowPlayingMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbUpcomingMovies:
        return HomeRow(
          id: 'tmdb_upcoming_movies',
          title: _words.extListsUpcomingMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbPopularTv:
        return HomeRow(
          id: 'tmdb_popular_tv',
          title: _words.extListsPopularTv,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTopRatedTv:
        return HomeRow(
          id: 'tmdb_top_rated_tv',
          title: _words.extListsTopRatedTv,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbAiringTodayTv:
        return HomeRow(
          id: 'tmdb_airing_today_tv',
          title: _words.extListsAiringTodayTv,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbOnTheAirTv:
        return HomeRow(
          id: 'tmdb_on_the_air_tv',
          title: _words.extListsOnTheAirTv,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingMovieDaily:
        return HomeRow(
          id: 'tmdb_trending_movie_daily',
          title: _words.extListsTrendingMoviesDaily,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return HomeRow(
          id: 'tmdb_trending_movie_weekly',
          title: _words.extListsTrendingMoviesWeekly,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingTvDaily:
        return HomeRow(
          id: 'tmdb_trending_tv_daily',
          title: _words.extListsTrendingTvDaily,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingTvWeekly:
        return HomeRow(
          id: 'tmdb_trending_tv_weekly',
          title: _words.extListsTrendingTvWeekly,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingAllWeekly:
        return HomeRow(
          id: 'tmdb_trending_all_weekly',
          title: _words.extListsTrendingAllWeekly,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      // No placeholder: the row is absent whenever no game is on or coming,
      // so a spinner in its place would mostly be a row that then vanishes.
      case HomeSectionType.liveSports:
        return null;
      case HomeSectionType.startWatching:
        return const HomeRow(
          id: 'startWatching',
          // TODO(l10n): move to app_en.arb once a build can regenerate
          // AppLocalizations; see watching_for_screen.dart for the precedent.
          title: startWatchingRowTitle,
          rowType: HomeRowType.startWatching,
          isLoading: true,
        );
      case HomeSectionType.newForYou:
        return const HomeRow(
          id: kNewForYouRowId,
          title: kNewForYouRowTitle,
          rowType: HomeRowType.newForYou,
          isLoading: true,
        );
      case HomeSectionType.activeRecordings:
        // Its own placeholder: sharing the Recently Released one made this
        // section's cleanup delete that row instead.
        return HomeRow(
          id: 'activeRecordings',
          title: l10n.recordings,
          rowType: HomeRowType.activeRecordings,
          isLoading: true,
        );
      case HomeSectionType.liveTv:
        // Its own placeholder, as Recordings has (2026-10-17): sharing the
        // Recently Released one put a "Recently Released" skeleton on every
        // Home with Live TV switched on while the section loaded.
        return HomeRow(
          id: 'liveTv',
          title: l10n.liveTv,
          rowType: HomeRowType.liveTv,
          isLoading: true,
        );
      case HomeSectionType.mediaBar:
        // The media bar is drawn above the rows from its own view model; the
        // section has no row of its own to hold a place for.
        return null;
      case HomeSectionType.recentlyReleased:
        return HomeRow(
          id: 'recentlyReleased',
          title: l10n.recentlyReleased,
          rowType: HomeRowType.recentlyReleased,
          isLoading: true,
        );
      case HomeSectionType.sinceYouWatched1:
      case HomeSectionType.sinceYouWatched2:
      case HomeSectionType.sinceYouWatched3:
      case HomeSectionType.sinceYouWatched4:
      case HomeSectionType.sinceYouWatched5:
        final index = _getSinceYouWatchedIndex(section);
        return HomeRow(
          id: 'sinceYouWatched$index',
          title: _words.homeRowSinceYouWatched,
          rowType: HomeRowType.latestMedia,
          isLoading: true,
        );
      case HomeSectionType.rewatch:
        return HomeRow(
          id: 'rewatch',
          title: _words.homeRowsRewatch,
          rowType: HomeRowType.latestMedia,
          isLoading: true,
        );
      case HomeSectionType.becauseYouWatched:
        // No skeleton: the row is often absent (no list yet for the
        // person), and a placeholder that then vanishes moves Home under the
        // viewer.
        return null;
      case HomeSectionType.resumeBook:
      case HomeSectionType.none:
        return null;
    }
  }

  static FavoriteTypeFilter _favoriteFilterForSection(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.favoriteMovies => FavoriteTypeFilter.movie,
      HomeSectionType.favoriteSeries => FavoriteTypeFilter.series,
      HomeSectionType.favoriteEpisodes => FavoriteTypeFilter.episode,
      HomeSectionType.favoritePeople => FavoriteTypeFilter.person,
      HomeSectionType.favoriteArtists => FavoriteTypeFilter.musicArtist,
      HomeSectionType.favoriteMusicVideos => FavoriteTypeFilter.musicVideo,
      HomeSectionType.favoriteAlbums => FavoriteTypeFilter.musicAlbum,
      HomeSectionType.favoriteSongs => FavoriteTypeFilter.audio,
      _ => FavoriteTypeFilter.all,
    };
  }

  static String _favoriteRowIdForSection(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.favoriteMovies => 'favorites_movies',
      HomeSectionType.favoriteSeries => 'favorites_series',
      HomeSectionType.favoriteEpisodes => 'favorites_episodes',
      HomeSectionType.favoritePeople => 'favorites_people',
      HomeSectionType.favoriteArtists => 'favorites_artists',
      HomeSectionType.favoriteMusicVideos => 'favorites_musicvideos',
      HomeSectionType.favoriteAlbums => 'favorites_albums',
      HomeSectionType.favoriteSongs => 'favorites_songs',
      _ => 'favorites',
    };
  }

  static String _favoriteTitleForSection(
    HomeSectionType type,
    AppLocalizations l10n,
  ) {
    final filter = _favoriteFilterForSection(type);
    return l10n.homeRowFavoriteKind(filter.displayName);
  }

  Future<void> _loadResumeAndNextUpInBackground() {
    if (_bgMergeInFlight) return _bgMergeFuture ?? Future<void>.value();
    _bgMergeInFlight = true;
    return _bgMergeFuture = () async {
      try {
        // Fetched side by side but tolerated separately. A server that is
        // slow to answer one of these must not take the other down with it,
        // which would leave the merged row empty and drop it from the home
        // screen.
        if (_multiServerEnabled) {
          final resumeFuture = _loadRowOrNull(
            () => _multiServerRepo.getAggregatedResume(),
          );
          final nextUpFuture = _loadRowOrNull(
            () => _multiServerRepo.getAggregatedNextUp(),
          );
          final resumeRow = await resumeFuture;
          _applyMergedResumeRows(
            resumeRow,
            await nextUpFuture,
            teamCards: await _loadYourTeamCardsForContinueWatching(
              resumeIds: {for (final i in resumeRow?.items ?? const []) i.id},
            ),
          );
        } else {
          final resumeFuture = _loadRowOrNull(
            () => _dataSource.loadResume(_serverId),
          );
          final nextUpFuture = _loadRowOrNull(
            () => _dataSource.loadNextUp(_serverId),
          );
          final resumeRow = await resumeFuture;
          _applyMergedResumeRows(
            resumeRow,
            await nextUpFuture,
            teamCards: await _loadYourTeamCardsForContinueWatching(
              resumeIds: {for (final i in resumeRow?.items ?? const []) i.id},
            ),
          );
        }
      } catch (_) {
      } finally {
        _bgMergeInFlight = false;
      }
    }();
  }

  /// Newest first by when the user last played the item.
  static int _byLastPlayedDate(AggregatedItem a, AggregatedItem b) {
    final aDate = a.rawData['UserData']?['LastPlayedDate'] as String? ?? '';
    final bDate = b.rawData['UserData']?['LastPlayedDate'] as String? ?? '';
    return bDate.compareTo(aDate);
  }

  /// Returns null rather than throwing, so a caller merging several sources
  /// can keep the ones that answered.
  static Future<HomeRow?> _loadRowOrNull(
    Future<HomeRow> Function() load,
  ) async {
    try {
      return await load();
    } catch (_) {
      return null;
    }
  }

  /// Merges a fresh first page of Continue Watching and Next Up into the
  /// resume row. Resume items win the dedupe.
  void _applyMergedResumeRows(
    HomeRow? resumeRow,
    HomeRow? nextUpRow, {
    List<AggregatedItem> teamCards = const [],
  }) {
    if (resumeRow == null && nextUpRow == null && teamCards.isEmpty) {
      // Both requests failed. A populated row stays, the failure being
      // transient, but a placeholder has nothing behind it and no later step
      // in this load touches it again, so it comes out rather than spin.
      final resumeIndex = _rows.indexWhere((r) => r.id == 'resume');
      if (resumeIndex >= 0 && _rows[resumeIndex].isLoading) {
        _rows = List.of(_rows)..removeAt(resumeIndex);
        notifyListeners();
      }
      return;
    }
    final merged = <String, AggregatedItem>{};
    for (final item in _prefs.filterContinueWatching(
      resumeRow?.items ?? const [],
    )) {
      merged[item.id] = item;
    }
    for (final item in _prefs.filterNextUp(nextUpRow?.items ?? const [])) {
      merged.putIfAbsent(item.id, () => item);
    }
    final sorted = merged.values.toList()..sort(_byLastPlayedDate);
    // Each source contributed its first page, and the merged item count can't
    // stand in for a per source offset, so the paging cursor starts at one
    // page no matter how many unique items the merge kept.
    _rowOffsets['resume'] = _rowPageSize;
    // A followed team's cards go first. See [withYourTeamCardsFirst].
    _applyMergedResumeResult(
      withYourTeamCardsFirst(
        teamCards,
        _shapeItems(HomeRowType.resume, sorted),
      ),
      totalCount: (resumeRow?.totalCount ?? 0) + (nextUpRow?.totalCount ?? 0),
    );
  }

  void _applyMergedResumeResult(
    List<AggregatedItem> mergedItems, {
    int? totalCount,
  }) {
    if (_orphanedBySwitch) return;
    final resumeIndex = _rows.indexWhere((r) => r.id == 'resume');
    if (resumeIndex < 0) return;
    _rows = List.of(_rows);
    if (mergedItems.isEmpty) {
      _rows.removeAt(resumeIndex);
    } else {
      _rows[resumeIndex] = _rows[resumeIndex].copyWith(
        items: mergedItems,
        isLoading: false,
        totalCount: totalCount ?? _rows[resumeIndex].totalCount,
      );
    }
    notifyListeners();
    // The merged row arrives after [load] has already handed the shelf its
    // rows, and the clock tick rebuilds it on its own; without this the
    // shelf held whatever the row was one load earlier (a placeholder, on a
    // cold start), and a followed team's game reached it a load late.
    _topShelf.update(_rows);
    HomeWidgetService().update(_rows);
    _watchNext.update(_rows);
    _tvChannels.update();
  }

  /// The merged row draws on two endpoints, so it pages both at the same offset
  /// and merges the results in. Each source is walked in full and the dedupe
  /// only drops what is already on screen, so nothing gets skipped. The counts
  /// the two report overlap, so a page that adds nothing new closes the row.
  Future<void> _loadMoreMergedResume(int rowIndex) async {
    final row = _rows[rowIndex];
    final offset = _rowOffsets[row.id] ?? row.items.length;

    final resumeFuture = _loadRowOrNull(
      () => _dataSource.loadResume(_serverId, startIndex: offset),
    );
    final nextUpFuture = _loadRowOrNull(
      () => _dataSource.loadNextUp(_serverId, startIndex: offset),
    );
    final resumeRow = await resumeFuture;
    final nextUpRow = await nextUpFuture;
    if (resumeRow == null && nextUpRow == null) return;
    _rowOffsets[row.id] = offset + _rowPageSize;

    final merged = <String, AggregatedItem>{
      for (final item in row.items) item.id: item,
    };
    final countBefore = merged.length;
    for (final item in _prefs.filterContinueWatching(
      resumeRow?.items ?? const [],
    )) {
      merged.putIfAbsent(item.id, () => item);
    }
    for (final item in _prefs.filterNextUp(nextUpRow?.items ?? const [])) {
      merged.putIfAbsent(item.id, () => item);
    }

    // A followed team's cards keep the front of the row through paging; the
    // sort by last played would otherwise move them.
    final teamCards = <AggregatedItem>[
      for (final item in row.items)
        if (startWatchingKindOf(item) == StartWatchingKind.yourTeam) item,
    ];
    final items = withYourTeamCardsFirst(
      teamCards,
      _shapeItems(
        HomeRowType.resume,
        merged.values
            .where((i) => startWatchingKindOf(i) != StartWatchingKind.yourTeam)
            .toList()
          ..sort(_byLastPlayedDate),
      ),
    );
    final index = _rows.indexWhere((r) => r.id == row.id);
    if (index < 0) return;
    _rows = List.of(_rows);
    _rows[index] = _rows[index].copyWith(
      items: items,
      totalCount: merged.length == countBefore ? items.length : null,
    );
    notifyListeners();
  }

  static const _seerrEnrichConcurrency = 5;
  static const _seerrRowIdPrefix = 'seerr_';

  /// Last page fetched per Seerr row. Seerr counts in pages where the rest of
  /// the home rows count in items, so this can't share `_rowOffsets`.
  final Map<String, int> _seerrRowPages = {};

  /// The Discover list behind one of the five Discover row types, else null.
  static DiscoverList? _discoverListFor(SeerrRowType type) =>
      DiscoverAccess.listForSection(type.homeSectionType);

  /// One Discover row from `GET /UnifiedSearch/Discover` (2026-10-24). No row
  /// at all for a refused profile, or when the house cannot read its lists:
  /// Home says nothing about either.
  Future<List<HomeRow>> _loadDiscoverRow(DiscoverList list, String rowId) async {
    final access = DiscoverAccess.maybeInstance;
    if (access == null) return const [];
    final outcome = await access.load(list);
    if (outcome is! DiscoverShown || outcome.page.items.isEmpty) {
      return const [];
    }
    final items = [
      for (final t in outcome.page.items) DiscoverHomeItems.toItem(t),
    ];
    _seerrRowPages[rowId] = 1;
    return [
      _seerrRow(
        rowId,
        DiscoverAccess.titleOf(list),
        items,
        totalCount: outcome.page.hasMore ? items.length + 1 : items.length,
      ),
    ];
  }

  Future<void> _loadMoreDiscoverRow(int rowIndex, DiscoverList list) async {
    final row = _rows[rowIndex];
    final access = DiscoverAccess.maybeInstance;
    if (access == null) return;
    final nextPage = (_seerrRowPages[row.id] ?? 1) + 1;
    final outcome = await access.load(list, page: nextPage);
    _seerrRowPages[row.id] = nextPage;
    final shown = outcome is DiscoverShown ? outcome.page : null;
    final existingIds = row.items.map((item) => item.id).toSet();
    final items = [
      ...row.items,
      for (final t in shown?.items ?? const <DiscoverTitle>[])
        if (existingIds.add('${t.mediaType}-${t.tmdbId}'))
          DiscoverHomeItems.toItem(t),
    ];
    if (rowIndex >= _rows.length || _rows[rowIndex].id != row.id) return;
    _rows = List.of(_rows);
    _rows[rowIndex] = row.copyWith(
      items: items,
      totalCount: (shown?.hasMore ?? false) ? items.length + 1 : items.length,
    );
    notifyListeners();
  }

  Future<List<HomeRow>> _loadSeerrRow(
    SeerrRowType type,
    String title,
    String rowId,
  ) async {
    final discoverList = _discoverListFor(type);
    if (discoverList != null) return _loadDiscoverRow(discoverList, rowId);
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final seerrPrefs = GetIt.instance<SeerrPreferences>();
      await repo.ensureInitialized();
      if (!repo.isAvailable) {
        return [];
      }

      final blockNsfw = seerrPrefs.blockNsfw;
      final limit = seerrPrefs.fetchLimit.limit;

      List<SeerrDiscoverItem> rawItems = [];
      var hasMorePages = false;

      if (type == SeerrRowType.movieGenres) {
        final genres = await repo.getGenreSliderMovies();
        return [
          _seerrRow(rowId, title, [
            for (final g in genres)
              _seerrFilterItem(
                id: g.id.toString(),
                name: g.name,
                imagePath: seerrGenreBackdropUrl(g.id, g.backdrops) ?? '',
                type: 'Genre',
                mediaType: 'movie',
                filterType: 'genre',
              ),
          ]),
        ];
      } else if (type == SeerrRowType.seriesGenres) {
        final genres = await repo.getGenreSliderTv();
        return [
          _seerrRow(rowId, title, [
            for (final g in genres)
              _seerrFilterItem(
                id: g.id.toString(),
                name: g.name,
                imagePath: seerrGenreBackdropUrl(g.id, g.backdrops) ?? '',
                type: 'Genre',
                mediaType: 'tv',
                filterType: 'genre',
              ),
          ]),
        ];
      } else if (type == SeerrRowType.networks) {
        return [
          _seerrRow(rowId, title, [
            for (final n in SeerrDiscoverViewModel.popularNetworks)
              _seerrFilterItem(
                id: n.id.toString(),
                name: n.name,
                imagePath: n.logoPath ?? '',
                type: 'Network',
                mediaType: 'tv',
                filterType: 'network',
              ),
          ]),
        ];
      } else if (type == SeerrRowType.studios) {
        return [
          _seerrRow(rowId, title, [
            for (final s in SeerrDiscoverViewModel.popularStudios)
              _seerrFilterItem(
                id: s.id.toString(),
                name: s.name,
                imagePath: s.logoPath ?? '',
                type: 'Studio',
                mediaType: 'movie',
                filterType: 'studio',
              ),
          ]),
        ];
      } else if (type == SeerrRowType.recentRequests) {
        final user = await repo.getCurrentUser();
        final response = await repo.getRequests(
          requestedBy: user.canViewAllRequests ? null : user.id,
          limit: limit,
        );
        rawItems = await _enrichSeerrItems(
          repo,
          _seerrItemsFromRequests(response.results),
        );
        hasMorePages = (response.pageInfo?.pages ?? 1) > 1;
      } else if (type == SeerrRowType.recentlyAdded) {
        final media = await repo.getRecentlyAdded(limit: limit);
        final mapped = media
            .map(
              (m) => SeerrDiscoverItem(
                id: m.tmdbId ?? m.id,
                title: m.title,
                name: m.name,
                overview: m.overview,
                releaseDate: m.releaseDate,
                firstAirDate: m.firstAirDate,
                mediaType: m.mediaType,
                posterPath: m.posterPath,
                backdropPath: m.backdropPath,
                mediaInfo: SeerrMediaInfo(
                  id: m.id,
                  tmdbId: m.tmdbId,
                  status: m.status,
                ),
              ),
            )
            .toList();
        rawItems = await _enrichSeerrItems(repo, mapped);
      } else {
        final page = await _loadSeerrPage(repo, type, page: 1, limit: limit);
        if (page != null) {
          rawItems = type == SeerrRowType.yourWatchlist
              ? await _enrichSeerrItems(repo, page.results)
              : page.results;
          hasMorePages = page.totalPages > 1;
        }
      }

      final items = _seerrAggregatedItems(rawItems, type, blockNsfw);
      _seerrRowPages[rowId] = 1;

      // Paging keys off `hasMore`, so a row with further pages has to claim a
      // total above what it holds. The real total is no help because the
      // filtering above drops items the count still includes.
      return [
        _seerrRow(
          rowId,
          title,
          items,
          totalCount: hasMorePages ? items.length + 1 : items.length,
        ),
      ];
    } catch (e) {
      if (mtvProbes) debugPrint('[SeerrHomeRow] Failed to load Seerr row $type: $e');
      return [];
    }
  }

  /// Appends the next Seerr page to [rowIndex]. Called from [loadMoreForRow],
  /// which owns the in-flight guard and the `hasMore` check.
  Future<void> _loadMoreSeerrRow(int rowIndex, SeerrRowType type) async {
    final discoverList = _discoverListFor(type);
    if (discoverList != null) {
      return _loadMoreDiscoverRow(rowIndex, discoverList);
    }
    final row = _rows[rowIndex];
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    final seerrPrefs = GetIt.instance<SeerrPreferences>();
    await repo.ensureInitialized();
    if (!repo.isAvailable) return;

    final limit = seerrPrefs.fetchLimit.limit;
    final nextPage = (_seerrRowPages[row.id] ?? 1) + 1;

    // Assume this is the last page until a response says otherwise, so a row
    // without a paged endpoint stops asking rather than retrying forever.
    var rawItems = const <SeerrDiscoverItem>[];
    var exhausted = true;

    if (type == SeerrRowType.recentRequests) {
      final user = await repo.getCurrentUser();
      final response = await repo.getRequests(
        requestedBy: user.canViewAllRequests ? null : user.id,
        limit: limit,
        offset: (nextPage - 1) * limit,
      );
      rawItems = await _enrichSeerrItems(
        repo,
        _seerrItemsFromRequests(response.results),
      );
      exhausted = nextPage >= (response.pageInfo?.pages ?? nextPage);
    } else {
      final page = await _loadSeerrPage(
        repo,
        type,
        page: nextPage,
        limit: limit,
      );
      if (page != null) {
        rawItems = type == SeerrRowType.yourWatchlist
            ? await _enrichSeerrItems(repo, page.results)
            : page.results;
        exhausted = nextPage >= page.totalPages;
      }
    }

    // Advance even when the page contributed nothing. Availability filtering can
    // empty a whole page, and holding the pointer back would refetch that same
    // page on every scroll instead of moving on.
    _seerrRowPages[row.id] = nextPage;

    final existingIds = row.items.map((item) => item.id).toSet();
    final items = [
      ...row.items,
      ..._seerrAggregatedItems(
        rawItems,
        type,
        seerrPrefs.blockNsfw,
      ).where((item) => !existingIds.contains(item.id)),
    ];

    // The rows can have moved while the page was out.
    final index = _rows.indexWhere((r) => r.id == row.id);
    if (index < 0) return;
    _rows = List.of(_rows);
    _rows[index] = row.copyWith(
      items: items,
      totalCount: exhausted ? items.length : items.length + 1,
    );
    notifyListeners();
  }

  /// Row ids are the prefix followed by the type's serialized name, so deriving
  /// the type keeps this in step as row types come and go.
  SeerrRowType? _seerrRowTypeForId(String rowId) {
    if (!rowId.startsWith(_seerrRowIdPrefix)) return null;
    final name = rowId.substring(_seerrRowIdPrefix.length);
    for (final type in SeerrRowType.values) {
      if (type.serializedName == name) return type;
    }
    return null;
  }

  Future<List<SeerrDiscoverItem>> _enrichSeerrItems(
    SeerrRepository repo,
    List<SeerrDiscoverItem> items,
  ) async =>
      (await mapBounded(
        items,
        _seerrEnrichConcurrency,
        (item) => _enrichSeerrItem(repo, item),
      )).whereType<SeerrDiscoverItem>().toList();

  List<SeerrDiscoverItem> _seerrItemsFromRequests(List<SeerrRequest> requests) {
    return requests.where((r) => r.media != null).map((r) {
      final media = r.media!;
      return SeerrDiscoverItem(
        id: media.tmdbId ?? media.id,
        title: media.title ?? media.name,
        name: media.name ?? media.title,
        overview: media.overview,
        releaseDate: media.releaseDate,
        firstAirDate: media.firstAirDate,
        mediaType: r.type,
        posterPath: media.posterPath,
        backdropPath: media.backdropPath,
        mediaInfo: SeerrMediaInfo(
          id: media.id,
          tmdbId: media.tmdbId,
          status: media.status,
        ),
      );
    }).toList();
  }

  List<AggregatedItem> _seerrAggregatedItems(
    List<SeerrDiscoverItem> rawItems,
    SeerrRowType type,
    bool blockNsfw,
  ) {
    // The request, watchlist and recently added rows are meant to show media the
    // user already has, so only the discovery rows hide what is available.
    final hidesAvailable =
        type != SeerrRowType.recentlyAdded &&
        type != SeerrRowType.recentRequests &&
        type != SeerrRowType.yourWatchlist;

    return rawItems
        .where((item) {
          if (hidesAvailable && (item.isAvailable || item.isBlacklisted)) {
            return false;
          }
          if (blockNsfw) {
            if (item.adult) return false;
            final text = '${item.displayTitle} ${item.overview ?? ''}';
            if (SeerrDiscoverViewModel.nsfwPatterns.any(
              (p) => p.hasMatch(text),
            )) {
              return false;
            }
          }
          return true;
        })
        .map(
          (item) => AggregatedItem(
            id: item.id.toString(),
            serverId: 'seerr',
            rawData: {
              'Name': item.displayTitle,
              'Type': item.mediaType == 'tv' ? 'Series' : 'Movie',
              'Overview': item.overview ?? '',
              'PosterPath': item.posterPath ?? '',
              'BackdropPath': item.backdropPath ?? '',
              'ProductionYear': _extractYear(
                item.releaseDate ?? item.firstAirDate,
              ),
              'SeerrMediaType': item.mediaType,
              'SeerrStatus': item.mediaInfo?.status,
            },
          ),
        )
        .toList();
  }

  HomeRow _seerrRow(
    String rowId,
    String title,
    List<AggregatedItem> items, {
    int totalCount = 0,
  }) {
    return HomeRow(
      id: rowId,
      title: title,
      rowType: HomeRowType.pluginDynamic,
      items: items,
      totalCount: totalCount,
    );
  }

  /// Jump tiles with no fetch behind them, so the row renders complete on the
  /// first frame while the artwork catches up.
  HomeRow _seerrShortcutsRow(
    AppLocalizations l10n, {
    Map<SeerrShortcut, String> backdrops = const {},
  }) => _seerrRow(
    'seerr_shortcuts',
    l10n.seerrShortcutsRow,
    [
      for (final shortcut in SeerrShortcut.values)
        AggregatedItem(
          id: 'seerr_shortcut_${shortcut.name}',
          serverId: 'seerr',
          rawData: {
            'Name': shortcut.label(l10n),
            'Type': 'Folder',
            'Overview': '',
            'SeerrShortcut': shortcut.name,
            'BackdropPath': backdrops[shortcut] ?? '',
          },
        ),
    ],
  );

  /// One trending read dresses every tile. Artwork is the only thing it adds,
  /// so a failure still leaves a usable row.
  Future<HomeRow> _loadSeerrShortcutsRow(AppLocalizations l10n) async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      if (!repo.isAvailable) return _seerrShortcutsRow(l10n);

      final page = await repo.getTrending(
        limit: GetIt.instance<SeerrPreferences>().fetchLimit.limit,
      );
      final items = page.results.toList()..shuffle();
      List<String> pathsFor(String mediaType) => [
        for (final item in items)
          if (item.mediaType == mediaType &&
              (item.backdropPath?.isNotEmpty ?? false))
            item.backdropPath!,
      ];

      return _seerrShortcutsRow(
        l10n,
        backdrops: pickShortcutBackdrops(
          shortcuts: SeerrShortcut.values,
          movieBackdrops: pathsFor('movie'),
          tvBackdrops: pathsFor('tv'),
        ),
      );
    } catch (_) {
      return _seerrShortcutsRow(l10n);
    }
  }

  AggregatedItem _seerrFilterItem({
    required String id,
    required String name,
    required String imagePath,
    required String type,
    required String mediaType,
    required String filterType,
  }) {
    return AggregatedItem(
      id: id,
      serverId: 'seerr',
      rawData: {
        'Name': name,
        'Type': type,
        'Overview': '',
        'PosterPath': imagePath,
        'BackdropPath': imagePath,
        'MediaType': mediaType,
        'FilterType': filterType,
        'FilterName': name,
      },
    );
  }

  Future<SeerrDiscoverPage?> _loadSeerrPage(
    SeerrRepository repo,
    SeerrRowType type, {
    required int page,
    required int limit,
  }) async {
    final offset = (page - 1) * limit;
    switch (type) {
      case SeerrRowType.yourWatchlist:
        return repo.getWatchlist(page: page);
      case SeerrRowType.trending:
        return repo.getTrending(limit: limit, offset: offset);
      case SeerrRowType.popularMovies:
        return repo.getTrendingMovies(limit: limit, offset: offset);
      case SeerrRowType.popularSeries:
        return repo.getTrendingTv(limit: limit, offset: offset);
      case SeerrRowType.upcomingMovies:
        return repo.getUpcomingMovies(page: page);
      case SeerrRowType.upcomingSeries:
        return repo.getUpcomingTv(page: page);
      default:
        return null;
    }
  }

  Future<SeerrDiscoverItem> _enrichSeerrItem(
    SeerrRepository repo,
    SeerrDiscoverItem item,
  ) async {
    if (item.backdropPath != null &&
        item.voteAverage != null &&
        (item.releaseDate != null || item.firstAirDate != null)) {
      return item;
    }
    final tmdbId = item.mediaInfo?.tmdbId ?? item.id;
    if (tmdbId <= 0) return item;
    try {
      if (item.mediaType == 'tv') {
        final details = await repo.getTvDetails(tmdbId);
        return SeerrDiscoverItem(
          id: item.id,
          mediaType: item.mediaType,
          title: item.title ?? details.title,
          name: item.name ?? details.name,
          originalTitle: item.originalTitle,
          originalName: item.originalName,
          posterPath: details.posterPath ?? item.posterPath,
          backdropPath: details.backdropPath ?? item.backdropPath,
          overview: details.overview ?? item.overview,
          releaseDate: item.releaseDate ?? details.firstAirDate,
          firstAirDate: item.firstAirDate ?? details.firstAirDate,
          originalLanguage: item.originalLanguage,
          genreIds: item.genreIds,
          voteAverage: details.voteAverage ?? item.voteAverage,
          voteCount: item.voteCount,
          popularity: item.popularity,
          adult: item.adult,
          mediaInfo: item.mediaInfo,
          character: item.character,
          job: item.job,
          department: item.department,
        );
      }
      final details = await repo.getMovieDetails(tmdbId);
      return SeerrDiscoverItem(
        id: item.id,
        mediaType: item.mediaType,
        title: item.title ?? details.title,
        name: item.name,
        originalTitle: item.originalTitle,
        originalName: item.originalName,
        posterPath: details.posterPath ?? item.posterPath,
        backdropPath: details.backdropPath ?? item.backdropPath,
        overview: details.overview ?? item.overview,
        releaseDate: item.releaseDate ?? details.releaseDate,
        firstAirDate: item.firstAirDate ?? details.releaseDate,
        originalLanguage: item.originalLanguage,
        genreIds: item.genreIds,
        voteAverage: details.voteAverage ?? item.voteAverage,
        voteCount: item.voteCount,
        popularity: item.popularity,
        adult: item.adult,
        mediaInfo: item.mediaInfo,
        character: item.character,
        job: item.job,
        department: item.department,
      );
    } catch (_) {
      return item;
    }
  }


  Future<List<HomeRow>> _loadImdbRow(
    HomeSectionType sectionType,
    String title,
    String rowId,
  ) async {
    try {
      final customService = GetIt.instance<CustomExternalListsService>();
      final config = HomeSectionConfig.pluginDynamic(
        serverId: 'seerr', // placeholder
        pluginSection: rowId,
        pluginDisplayText: title,
        pluginSource: HomeSectionPluginSource.custom,
        pluginAdditionalData: jsonEncode({
          'source': 'imdb',
          'type': rowId,
        }),
      );

      var items = await customService.loadCustomRowFromCache(
        config,
        maxAge: CustomExternalListsService.cacheMaxAge,
      );
      if (items.isEmpty) {
        items = await customService.fetchCustomRow(config);
      }

      if (items.isEmpty) {
        return const [];
      }

      final aggregatedItems = items.map((item) {
        final itemId = item.imdbId.isNotEmpty ? item.imdbId : item.tmdbId;
        return AggregatedItem(
          id: itemId,
          serverId: 'seerr',
          rawData: {
            'Name': item.title,
            'Type': item.type,
            'Overview': '',
            'PosterPath': item.posterUrl ?? '',
            'BackdropPath': item.backdropUrl ?? item.posterUrl ?? '',
            'ProductionYear': item.year,
            'SeerrMediaType': item.type == 'Series' ? 'tv' : 'movie',
            'ProviderIds': {
              if (item.imdbId.isNotEmpty) 'Imdb': item.imdbId,
              if (item.tmdbId.isNotEmpty) 'Tmdb': item.tmdbId,
            },
          },
        );
      }).toList();

      return [
        HomeRow(
          id: rowId,
          title: title,
          rowType: HomeRowType.pluginDynamic,
          items: aggregatedItems,
        )
      ];
    } catch (e) {
      if (mtvProbes) debugPrint('[ImdbRow] Failed to load IMDb row $sectionType: $e');
      return const [];
    }
  }

  Future<List<HomeRow>> _loadTmdbChartRow(
    HomeSectionType sectionType,
    String title,
    String rowId,
  ) async {
    try {
      final customService = GetIt.instance<CustomExternalListsService>();
      final config = HomeSectionConfig.pluginDynamic(
        serverId: 'seerr', // placeholder
        pluginSection: rowId,
        pluginDisplayText: title,
        pluginSource: HomeSectionPluginSource.custom,
        pluginAdditionalData: jsonEncode({
          'source': 'tmdb_chart',
          'type': _tmdbChartTypeForSection(sectionType),
        }),
      );

      var items = await customService.loadCustomRowFromCache(
        config,
        maxAge: CustomExternalListsService.cacheMaxAge,
      );
      if (items.isEmpty) {
        items = await customService.fetchCustomRow(config);
      }

      if (items.isEmpty) {
        return const [];
      }

      final aggregatedItems = items.map((item) {
        final itemId = item.imdbId.isNotEmpty ? item.imdbId : item.tmdbId;
        return AggregatedItem(
          id: itemId,
          serverId: 'seerr',
          rawData: {
            'Name': item.title,
            'Type': item.type,
            'Overview': '',
            'PosterPath': item.posterUrl ?? '',
            'BackdropPath': item.backdropUrl ?? item.posterUrl ?? '',
            'ProductionYear': item.year,
            'SeerrMediaType': item.type == 'Series' ? 'tv' : 'movie',
            'ProviderIds': {
              if (item.imdbId.isNotEmpty) 'Imdb': item.imdbId,
              if (item.tmdbId.isNotEmpty) 'Tmdb': item.tmdbId,
            },
          },
        );
      }).toList();

      return [
        HomeRow(
          id: rowId,
          title: title,
          rowType: HomeRowType.pluginDynamic,
          items: aggregatedItems,
        )
      ];
    } catch (e) {
      if (mtvProbes) debugPrint('[TmdbChartRow] Failed to load TMDB chart row $sectionType: $e');
      return const [];
    }
  }

  String _tmdbChartTypeForSection(HomeSectionType sectionType) {
    return switch (sectionType) {
      HomeSectionType.tmdbPopularMovies => 'movie/popular',
      HomeSectionType.tmdbTopRatedMovies => 'movie/top_rated',
      HomeSectionType.tmdbNowPlayingMovies => 'movie/now_playing',
      HomeSectionType.tmdbUpcomingMovies => 'movie/upcoming',
      HomeSectionType.tmdbPopularTv => 'tv/popular',
      HomeSectionType.tmdbTopRatedTv => 'tv/top_rated',
      HomeSectionType.tmdbAiringTodayTv => 'tv/airing_today',
      HomeSectionType.tmdbOnTheAirTv => 'tv/on_the_air',
      HomeSectionType.tmdbTrendingMovieDaily => 'trending/movie/day',
      HomeSectionType.tmdbTrendingMovieWeekly => 'trending/movie/week',
      HomeSectionType.tmdbTrendingTvDaily => 'trending/tv/day',
      HomeSectionType.tmdbTrendingTvWeekly => 'trending/tv/week',
      HomeSectionType.tmdbTrendingAllWeekly => 'trending/all/week',
      _ => 'movie/popular',
    };
  }

  int? _extractYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      final parts = dateString.split('-');
      if (parts.isNotEmpty) {
        return int.tryParse(parts[0]);
      }
    } catch (_) {}
    return null;
  }

  List<AggregatedItem> _filterAndFormatRadarrItems(List<AggregatedItem> rawItems) {
    final now = DateTime.now();
    final showCinema = _prefs.get(UserPreferences.radarrCalendarShowCinema);
    final showDigital = _prefs.get(UserPreferences.radarrCalendarShowDigital);
    final showPhysical = _prefs.get(UserPreferences.radarrCalendarShowPhysical);
    final showDate = _prefs.get(UserPreferences.radarrCalendarShowDate);

    final List<AggregatedItem> filtered = [];

    for (final item in rawItems) {
      final inCinemasStr = item.rawData['InCinemas'] as String?;
      final digitalReleaseStr = item.rawData['DigitalRelease'] as String?;
      final physicalReleaseStr = item.rawData['PhysicalRelease'] as String?;

      final inCinemas = inCinemasStr != null ? DateTime.tryParse(inCinemasStr) : null;
      final digitalRelease = digitalReleaseStr != null ? DateTime.tryParse(digitalReleaseStr) : null;
      final physicalRelease = physicalReleaseStr != null ? DateTime.tryParse(physicalReleaseStr) : null;

      final enabledReleases = <DateTime, String>{};
      if (showCinema && inCinemas != null && inCinemas.isAfter(now.subtract(const Duration(days: 1)))) {
        enabledReleases[inCinemas] = 'Cinema: ';
      }
      if (showDigital && digitalRelease != null && digitalRelease.isAfter(now.subtract(const Duration(days: 1)))) {
        enabledReleases[digitalRelease] = 'Digital: ';
      }
      if (showPhysical && physicalRelease != null && physicalRelease.isAfter(now.subtract(const Duration(days: 1)))) {
        enabledReleases[physicalRelease] = 'Physical: ';
      }

      if (enabledReleases.isEmpty) continue;

      final sortedDates = enabledReleases.keys.toList()..sort();
      final targetReleaseDate = sortedDates.first;
      final releaseType = enabledReleases[targetReleaseDate]!;

      String? subtitleText;
      if (showDate) {
        final dateStr = _formatDateHuman(targetReleaseDate);
        subtitleText = '$releaseType$dateStr';
      }

      final newRawData = Map<String, dynamic>.from(item.rawData);
      newRawData['Subtitle'] = subtitleText;
      newRawData['CalendarDate'] = targetReleaseDate.toIso8601String();

      filtered.add(AggregatedItem(
        id: item.id,
        serverId: item.serverId,
        rawData: newRawData,
      ));
    }

    filtered.sort((a, b) {
      final dateA = a.rawData['CalendarDate'] as String? ?? '';
      final dateB = b.rawData['CalendarDate'] as String? ?? '';
      return dateA.compareTo(dateB);
    });

    return filtered;
  }

  List<AggregatedItem> _formatSonarrItems(List<AggregatedItem> rawItems) {
    final showDate = _prefs.get(UserPreferences.sonarrCalendarShowDate);
    final showEpisodeInfo = _prefs.get(UserPreferences.sonarrCalendarShowEpisodeInfo);

    return rawItems.map((item) {
      final airDateUtcStr = item.rawData['CalendarDate'] as String?;
      final airDateUtc = airDateUtcStr != null ? DateTime.tryParse(airDateUtcStr) : null;
      if (airDateUtc == null) return item;

      final sNum = item.rawData['SeasonNumber'] as String? ?? '0';
      final eNum = item.rawData['EpisodeNumber'] as String? ?? '0';

      String? subtitleText;
      if (showDate && showEpisodeInfo) {
        final dateStr = _formatDateHuman(airDateUtc);
        subtitleText = _words.homeRowNextEpisodeDateAndNumber(
          dateStr,
          sNum,
          eNum,
        );
      } else if (showDate) {
        final dateStr = _formatDateHuman(airDateUtc);
        subtitleText = _words.homeRowNextEpisodeDate(dateStr);
      } else if (showEpisodeInfo) {
        subtitleText = _words.homeRowNextEpisodeNumber(sNum, eNum);
      }

      final newRawData = Map<String, dynamic>.from(item.rawData);
      newRawData['Subtitle'] = subtitleText;

      return AggregatedItem(
        id: item.id,
        serverId: item.serverId,
        rawData: newRawData,
      );
    }).toList();
  }

  Future<List<HomeRow>> _loadRadarrCalendarRow({bool forceRefresh = false}) async {
    final merge = _prefs.get(UserPreferences.mergeRadarrSonarrCalendars);
    if (merge) {
      return _loadMergedCalendarRow(forceRefresh: forceRefresh);
    }
    try {
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final lastFetch = _prefs.get(UserPreferences.lastRadarrCalendarFetchTime);
      final cacheAge = nowMs - lastFetch;
      final shouldFetch = forceRefresh || cacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> items;
      if (shouldFetch) {
        final fetchedItems = await _fetchRadarrCalendarFromApi();
        if (fetchedItems != null) {
          await _saveRadarrCalendarToCache(fetchedItems);
          await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
          items = _filterAndFormatRadarrItems(fetchedItems);
        } else {
          final cached = await _loadRadarrCalendarFromCache();
          items = _filterAndFormatRadarrItems(cached);
        }
      } else {
        final cached = await _loadRadarrCalendarFromCache();
        items = _filterAndFormatRadarrItems(cached);
        if (items.isEmpty) {
          final fetchedItems = await _fetchRadarrCalendarFromApi();
          if (fetchedItems != null) {
            await _saveRadarrCalendarToCache(fetchedItems);
            await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
            items = _filterAndFormatRadarrItems(fetchedItems);
          }
        }
      }

      return [
        HomeRow(
          id: 'radarr_calendar',
          title: _words.homeRowMoviesComingSoon,
          rowType: HomeRowType.pluginDynamic,
          items: items,
        )
      ];
    } catch (e) {
      if (mtvProbes) debugPrint('[RadarrCalendar] Failed to load: $e');
      return const [];
    }
  }

  Future<List<HomeRow>> _loadSonarrCalendarRow({bool forceRefresh = false}) async {
    final merge = _prefs.get(UserPreferences.mergeRadarrSonarrCalendars);
    if (merge) {
      final hasRadarrConfig = _prefs.homeSectionsConfig.any((c) => c.enabled && c.type == HomeSectionType.radarrCalendar);
      if (hasRadarrConfig) {
        return const [];
      } else {
        return _loadMergedCalendarRow(forceRefresh: forceRefresh);
      }
    }
    try {
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final lastFetch = _prefs.get(UserPreferences.lastSonarrCalendarFetchTime);
      final cacheAge = nowMs - lastFetch;
      final shouldFetch = forceRefresh || cacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> items;
      if (shouldFetch) {
        final fetchedItems = await _fetchSonarrCalendarFromApi();
        if (fetchedItems != null) {
          await _saveSonarrCalendarToCache(fetchedItems);
          await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
          items = _formatSonarrItems(fetchedItems);
        } else {
          final cached = await _loadSonarrCalendarFromCache();
          items = _formatSonarrItems(cached);
        }
      } else {
        final cached = await _loadSonarrCalendarFromCache();
        items = _formatSonarrItems(cached);
        if (items.isEmpty) {
          final fetchedItems = await _fetchSonarrCalendarFromApi();
          if (fetchedItems != null) {
            await _saveSonarrCalendarToCache(fetchedItems);
            await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
            items = _formatSonarrItems(fetchedItems);
          }
        }
      }

      return [
        HomeRow(
          id: 'sonarr_calendar',
          title: _words.homeRowShowsComingSoon,
          rowType: HomeRowType.pluginDynamic,
          items: items,
        )
      ];
    } catch (e) {
      if (mtvProbes) debugPrint('[SonarrCalendar] Failed to load: $e');
      return const [];
    }
  }

  /// Entries written before CacheVerV2 have a different shape, so the marker on
  /// its own decides staleness. Artwork fields are deliberately not checked,
  /// because an entry whose poster is genuinely missing is still valid and
  /// refetching it only writes the same empty value back.
  static bool _isStaleCalendarCache(List<AggregatedItem> items) =>
      items.any((x) => !x.rawData.containsKey('CacheVerV2'));

  Future<List<AggregatedItem>> _loadRadarrCalendarFromCache() async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/radarr_calendar_cache.json');
      if (await file.exists()) {
        final content = await file.readAsString();
        final list = jsonDecode(content) as List;
        final items = list.map((x) => _aggregatedItemFromJson(x as Map<String, dynamic>)).toList();
        if (_isStaleCalendarCache(items)) {
          if (mtvProbes) debugPrint('[RadarrCalendarCache] Old cache detected, invalidating to force fresh fetch');
          try {
            await file.delete();
          } catch (_) {}
          return const [];
        }
        return items;
      }
    } catch (e) {
      if (mtvProbes) debugPrint('[RadarrCalendarCache] Failed to load: $e');
    }
    return const [];
  }

  Future<void> _saveRadarrCalendarToCache(List<AggregatedItem> items) async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/radarr_calendar_cache.json');
      final content = jsonEncode(items.map((x) => _aggregatedItemToJson(x)).toList());
      await file.writeAsString(content, flush: true);
    } catch (e) {
      if (mtvProbes) debugPrint('[RadarrCalendarCache] Failed to save: $e');
    }
  }

  Future<List<AggregatedItem>> _loadSonarrCalendarFromCache() async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/sonarr_calendar_cache.json');
      if (await file.exists()) {
        final content = await file.readAsString();
        final list = jsonDecode(content) as List;
        final items = list.map((x) => _aggregatedItemFromJson(x as Map<String, dynamic>)).toList();
        if (_isStaleCalendarCache(items)) {
          if (mtvProbes) debugPrint('[SonarrCalendarCache] Old cache detected, invalidating to force fresh fetch');
          try {
            await file.delete();
          } catch (_) {}
          return const [];
        }
        return items;
      }
    } catch (e) {
      if (mtvProbes) debugPrint('[SonarrCalendarCache] Failed to load: $e');
    }
    return const [];
  }

  Future<void> _saveSonarrCalendarToCache(List<AggregatedItem> items) async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/sonarr_calendar_cache.json');
      final content = jsonEncode(items.map((x) => _aggregatedItemToJson(x)).toList());
      await file.writeAsString(content, flush: true);
    } catch (e) {
      if (mtvProbes) debugPrint('[SonarrCalendarCache] Failed to save: $e');
    }
  }

  Map<String, dynamic> _aggregatedItemToJson(AggregatedItem item) {
    return {
      'id': item.id,
      'serverId': item.serverId,
      'rawData': item.rawData,
    };
  }

  AggregatedItem _aggregatedItemFromJson(Map<String, dynamic> json) {
    return AggregatedItem(
      id: json['id'] as String,
      serverId: json['serverId'] as String,
      rawData: Map<String, dynamic>.from(json['rawData'] as Map),
    );
  }

  Future<List<AggregatedItem>?> _fetchRadarrCalendarFromApi() async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final now = DateTime.now();
      final start = now.toIso8601String().substring(0, 10);
      final end = now.add(const Duration(days: 90)).toIso8601String().substring(0, 10);

      // The plugin fetches the Radarr calendar server side, so the API key stays on the server and
      // this still works when a remote client cant reach a LAN only Radarr.
      final results = await repo.getRadarrCalendar(start: start, end: end);

      final enrichCompleters = await mapBounded(
        results,
        5,
        (res) async {
          if (res is! Map) return null;
          final tmdbIdVal = res['tmdbId'];
          if (tmdbIdVal == null || tmdbIdVal == 0) return null;
          final tmdbId = tmdbIdVal.toString();

          final title = res['title'] as String? ?? _words.unknown;
          final overview = res['overview'] as String? ?? '';
          final year = res['year'] as int?;

          final inCinemasStr = res['inCinemas'] as String?;
          final digitalReleaseStr = res['digitalRelease'] as String?;
          final physicalReleaseStr = res['physicalRelease'] as String?;

          final inCinemas = inCinemasStr != null ? DateTime.tryParse(inCinemasStr) : null;
          final digitalRelease = digitalReleaseStr != null ? DateTime.tryParse(digitalReleaseStr) : null;
          final physicalRelease = physicalReleaseStr != null ? DateTime.tryParse(physicalReleaseStr) : null;

          final allReleases = <DateTime>[];
          if (inCinemas != null && inCinemas.isAfter(now.subtract(const Duration(days: 1)))) {
            allReleases.add(inCinemas);
          }
          if (digitalRelease != null && digitalRelease.isAfter(now.subtract(const Duration(days: 1)))) {
            allReleases.add(digitalRelease);
          }
          if (physicalRelease != null && physicalRelease.isAfter(now.subtract(const Duration(days: 1)))) {
            allReleases.add(physicalRelease);
          }

          if (allReleases.isEmpty) return null;

          final sortedDates = allReleases..sort();
          final defaultReleaseDate = sortedDates.first;

          String? posterPath;
          String? backdropPath;
          final images = res['images'] as List?;
          if (images != null) {
            for (final img in images) {
              if (img is! Map) continue;
              final type = img['coverType'] as String?;
              final remoteUrl = img['remoteUrl'] as String? ?? img['url'] as String?;
              // Only external image URLs are used. A local arr image would need the API key and
              // wouldnt be reachable from a remote client anyway.
              if (remoteUrl != null && remoteUrl.startsWith('http')) {
                if (type == 'poster') {
                  posterPath = remoteUrl;
                } else if (type == 'fanart') {
                  backdropPath = remoteUrl;
                }
              }
            }
          }

          if (posterPath == null || posterPath.isEmpty) {
            try {
              final details = await repo.getMovieDetails(int.parse(tmdbId));
              posterPath = _tmdbImageUrl(details.posterPath, 300) ?? '';
              backdropPath = _tmdbImageUrl(details.backdropPath, 1280) ?? '';
            } catch (_) {}
          }

          return _CalendarItemWithDate(
            item: AggregatedItem(
              id: tmdbId,
              serverId: 'seerr',
              rawData: {
                'Name': title,
                'Type': 'Movie',
                'Overview': overview,
                'PosterPath': posterPath,
                'BackdropPath': backdropPath,
                'ProductionYear': year,
                'SeerrMediaType': 'movie',
                'InCinemas': inCinemasStr,
                'DigitalRelease': digitalReleaseStr,
                'PhysicalRelease': physicalReleaseStr,
                'CalendarDate': defaultReleaseDate.toIso8601String(),
                'CacheVerV2': true,
              },
            ),
            date: defaultReleaseDate,
          );
        },
      );

      final calendarItems = enrichCompleters.whereType<_CalendarItemWithDate>().toList()
        ..sort((a, b) => a.date.compareTo(b.date));

      return calendarItems.map((c) => c.item).toList();
    } catch (e) {
      if (mtvProbes) debugPrint('[RadarrCalendarApi] Failed to fetch: $e');
      return null;
    }
  }

  Future<List<AggregatedItem>?> _fetchSonarrCalendarFromApi() async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final now = DateTime.now();
      final start = now.toIso8601String().substring(0, 10);
      final end = now.add(const Duration(days: 90)).toIso8601String().substring(0, 10);

      // The plugin fetches the Sonarr calendar server side, so the API key stays on the server and
      // this still works when a remote client cant reach a LAN only Sonarr.
      final results = await repo.getSonarrCalendar(start: start, end: end);

      final groupedEpisodes = <int, Map<String, dynamic>>{};
      for (final res in results) {
        if (res is! Map) continue;
        final seriesMap = res['series'];
        if (seriesMap is! Map) continue;

        final tvdbIdVal = seriesMap['tvdbId'];
        if (tvdbIdVal == null || tvdbIdVal == 0) continue;
        final tvdbId = tvdbIdVal as int;

        final airDateUtcStr = res['airDateUtc'] as String?;
        final airDateUtc = airDateUtcStr != null ? DateTime.tryParse(airDateUtcStr) : null;
        if (airDateUtc == null) continue;

        final existing = groupedEpisodes[tvdbId];
        if (existing == null) {
          groupedEpisodes[tvdbId] = {
            'series': seriesMap,
            'airDate': airDateUtc,
            'seasonNumber': res['seasonNumber'],
            'episodeNumber': res['episodeNumber'],
          };
        } else {
          final existingAirDate = existing['airDate'] as DateTime;
          if (airDateUtc.isBefore(existingAirDate)) {
            existing['airDate'] = airDateUtc;
            existing['seasonNumber'] = res['seasonNumber'];
            existing['episodeNumber'] = res['episodeNumber'];
          }
        }
      }

      final enrichCompleters = await mapBounded(
        groupedEpisodes.values.toList(),
        5,
        (episodeInfo) async {
          final seriesMap = episodeInfo['series'] as Map;
          final tvdbId = seriesMap['tvdbId'] as int;
          final seriesTitle = seriesMap['title'] as String? ?? _words.unknown;
          final overview = seriesMap['overview'] as String? ?? '';
          final airDateUtc = episodeInfo['airDate'] as DateTime;

          int? tmdbId;
          final tmdbIdVal = seriesMap['tmdbId'];
          if (tmdbIdVal != null && tmdbIdVal != 0) {
            tmdbId = tmdbIdVal as int;
          } else {
            try {
              final tvDetails = await repo.getTvDetailsByTvdb(tvdbId);
              tmdbId = tvDetails.id;
            } catch (_) {}
          }

          if (tmdbId == null || tmdbId == 0) return null;

          String? posterPath;
          String? backdropPath;
          final images = seriesMap['images'] as List?;
          if (images != null) {
            for (final img in images) {
              if (img is! Map) continue;
              final type = img['coverType'] as String?;
              final remoteUrl = img['remoteUrl'] as String? ?? img['url'] as String?;
              // Only external image URLs are used. A local arr image would need the API key and
              // wouldnt be reachable from a remote client anyway.
              if (remoteUrl != null && remoteUrl.startsWith('http')) {
                if (type == 'poster') {
                  posterPath = remoteUrl;
                } else if (type == 'fanart') {
                  backdropPath = remoteUrl;
                }
              }
            }
          }

          if (posterPath == null || posterPath.isEmpty) {
            try {
              final details = await repo.getTvDetails(tmdbId);
              posterPath = _tmdbImageUrl(details.posterPath, 300) ?? '';
              backdropPath = _tmdbImageUrl(details.backdropPath, 1280) ?? '';
            } catch (_) {}
          }

          final sNum = (episodeInfo['seasonNumber'] ?? 0).toString();
          final eNum = (episodeInfo['episodeNumber'] ?? 0).toString();

          return _CalendarItemWithDate(
            item: AggregatedItem(
              id: tmdbId.toString(),
              serverId: 'seerr',
              rawData: {
                'Name': seriesTitle,
                'Type': 'Series',
                'Overview': overview,
                'PosterPath': posterPath,
                'BackdropPath': backdropPath,
                'SeerrMediaType': 'tv',
                'SeasonNumber': sNum,
                'EpisodeNumber': eNum,
                'CalendarDate': airDateUtc.toIso8601String(),
                'CacheVerV2': true,
              },
            ),
            date: airDateUtc,
          );
        },
      );

      final calendarItems = enrichCompleters.whereType<_CalendarItemWithDate>().toList()
        ..sort((a, b) => a.date.compareTo(b.date));

      return calendarItems.map((c) => c.item).toList();
    } catch (e) {
      if (mtvProbes) debugPrint('[SonarrCalendarApi] Failed to fetch: $e');
      return null;
    }
  }

  String? _tmdbImageUrl(String? path, int width) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return 'https://image.tmdb.org/t/p/w$width$path';
  }

  /// The row titles and lines in the app's language: the view model has no
  /// context (round 13 literal sweep, 2026-11-19).
  AppLocalizations get _words => currentAppLocalizations();

  String _formatDateHuman(DateTime date) {
    final day = date.day;
    final suffix = switch (day) {
      1 || 21 || 31 => 'st',
      2 || 22 => 'nd',
      3 || 23 => 'rd',
      _ => 'th',
    };
    return _words.homeRowDateOrdinal(
      _words.homeRowMonthShort('${date.month}'),
      day,
      suffix,
    );
  }

  Future<List<HomeRow>> _loadMergedCalendarRow({bool forceRefresh = false}) async {
    try {
      final nowMs = DateTime.now().millisecondsSinceEpoch;

      // 1. Load Radarr items
      final lastRadarrFetch = _prefs.get(UserPreferences.lastRadarrCalendarFetchTime);
      final radarrCacheAge = nowMs - lastRadarrFetch;
      final shouldFetchRadarr = forceRefresh || radarrCacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> radarrItems;
      if (shouldFetchRadarr) {
        final fetched = await _fetchRadarrCalendarFromApi();
        if (fetched != null) {
          radarrItems = fetched;
          await _saveRadarrCalendarToCache(radarrItems);
          await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
        } else {
          radarrItems = await _loadRadarrCalendarFromCache();
        }
      } else {
        radarrItems = await _loadRadarrCalendarFromCache();
        if (radarrItems.isEmpty) {
          final fetched = await _fetchRadarrCalendarFromApi();
          if (fetched != null) {
            radarrItems = fetched;
            await _saveRadarrCalendarToCache(radarrItems);
            await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
          }
        }
      }

      // 2. Load Sonarr items
      final lastSonarrFetch = _prefs.get(UserPreferences.lastSonarrCalendarFetchTime);
      final sonarrCacheAge = nowMs - lastSonarrFetch;
      final shouldFetchSonarr = forceRefresh || sonarrCacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> sonarrItems;
      if (shouldFetchSonarr) {
        final fetched = await _fetchSonarrCalendarFromApi();
        if (fetched != null) {
          sonarrItems = fetched;
          await _saveSonarrCalendarToCache(sonarrItems);
          await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
        } else {
          sonarrItems = await _loadSonarrCalendarFromCache();
        }
      } else {
        sonarrItems = await _loadSonarrCalendarFromCache();
        if (sonarrItems.isEmpty) {
          final fetched = await _fetchSonarrCalendarFromApi();
          if (fetched != null) {
            sonarrItems = fetched;
            await _saveSonarrCalendarToCache(sonarrItems);
            await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
          }
        }
      }

      // 3. Merge and sort
      final filteredRadarr = _filterAndFormatRadarrItems(radarrItems);
      final filteredSonarr = _formatSonarrItems(sonarrItems);
      final mergedItems = [...filteredRadarr, ...filteredSonarr];
      mergedItems.sort((a, b) {
        final dateA = a.rawData['CalendarDate'] as String? ?? '';
        final dateB = b.rawData['CalendarDate'] as String? ?? '';
        return dateA.compareTo(dateB);
      });

      return [
        HomeRow(
          id: 'merged_calendar',
          title: _words.homeRowUpcomingReleases,
          rowType: HomeRowType.pluginDynamic,
          items: mergedItems,
        )
      ];
    } catch (e) {
      if (mtvProbes) debugPrint('[MergedCalendar] Failed to load merged calendar: $e');
      return const [];
    }
  }

  /// Whether this instance is still the app's home view model.
  ///
  /// A user or server switch unregisters it and registers a fresh one
  /// (resetUserScopedSingletons), so work this instance started for the old
  /// session must stand down rather than write the home cache under the old
  /// key (audit AP-11). Asked by instance, so a lazily registered successor
  /// is not built just to answer.
  bool get _isRegisteredHome => GetIt.instance.isRegistered(instance: this);

  /// How long the daily custom-rows refresh waits for the first home load to
  /// settle before it starts. Tests shorten it.
  @visibleForTesting
  static Duration dailyExternalRowsRefreshSettle = const Duration(seconds: 15);

  Future<void> _checkAndTriggerDailyExternalRowsRefresh() async {
    final lastRefreshMs = _prefs.get(UserPreferences.lastExternalRowsRefreshTime);
    final now = DateTime.now();
    final lastRefreshDate = DateTime.fromMillisecondsSinceEpoch(lastRefreshMs);
    final isDifferentDay = lastRefreshMs == 0 ||
        now.year != lastRefreshDate.year ||
        now.month != lastRefreshDate.month ||
        now.day != lastRefreshDate.day ||
        now.difference(lastRefreshDate).inHours >= 24;

    if (!isDifferentDay) return;

    if (mtvProbes) debugPrint('[DailyRefresh] Day changed or first run. Triggering background cache refresh of enabled lists...');

    await _prefs.set(UserPreferences.lastExternalRowsRefreshTime, now.millisecondsSinceEpoch);

    unawaited(() async {
      try {
        // Let the initial home load settle before this network sweep and its
        // follow-up load() run.
        await Future.delayed(dailyExternalRowsRefreshSettle);
        if (_client.userId != _ownerUserId || !_isRegisteredHome) return;

        final futures = <Future<void>>[];

        final customService = GetIt.instance<CustomExternalListsService>();
        final configs = _prefs.homeSectionsConfig;
        for (final config in configs) {
          if (config.pluginSource == HomeSectionPluginSource.custom && config.enabled) {
            futures.add(() async {
              try {
                await customService.fetchCustomRow(config, forceRefresh: true);
              } catch (e) {
                if (mtvProbes) debugPrint('[DailyRefresh] Failed to refresh custom row ${config.pluginSection}: $e');
              }
            }());
          }
        }

        if (futures.isNotEmpty) {
          await Future.wait(futures);
          if (!_isRegisteredHome) return;
          if (mtvProbes) debugPrint('[DailyRefresh] Background cache refresh complete. Reloading HomeViewModel rows...');
          await load(preserveExisting: true);
        }
      } catch (e) {
        if (mtvProbes) debugPrint('[DailyRefresh] Error during background refresh: $e');
      }
    }());
  }
}

class _CalendarItemWithDate {
  final AggregatedItem item;
  final DateTime date;
  _CalendarItemWithDate({required this.item, required this.date});
}


/// Discover's one Home row (Trending), switched on once for an adult's
/// layout (the owner, 2026-10-24: "Discover ON for adults"; one row since
/// 2026-11-22, design drift review M4: the other four can be turned on in
/// Home rows, and this never turns them on).
///
/// HOW: the first time Home loads for a profile the server answers 200 on
/// `/UnifiedSearch/Discover` (an adult; Kids, Guest and a caller with no
/// user get 403 and are never touched), the five sections (Trending, Popular
/// films, Popular shows, Coming soon films and shows) are switched on in the
/// person's saved Home layout, where they already stand in its order. The
/// layout is the synced one (`homeSections`, pushed by PluginSyncService on
/// the change), so every device of the profile gets it. The once is
/// [UserPreferences.discoverRowsDefaulted], kept per person on the server
/// beside the layout: a viewer who then switches a row off keeps it off. A
/// new layout has them on already ([HomeSectionConfig.defaults]); for a
/// refused profile the rows are never offered whatever the layout says.
///
/// True when the layout was changed now.
Future<bool> applyDiscoverDefaultOnce(
  UserPreferences prefs, {
  required bool offered,
}) async {
  if (!offered || prefs.get(UserPreferences.discoverRowsDefaulted)) {
    return false;
  }
  final all = prefs.homeSectionsConfig;
  var changed = false;
  final next = [
    for (final c in all)
      if (c.isBuiltin && c.type == kHomeDiscoverRow && !c.enabled)
        () {
          changed = true;
          return c.copyWith(enabled: true);
        }()
      else
        c,
  ];
  if (changed) await prefs.setHomeSectionsConfig(next);
  await prefs.set(UserPreferences.discoverRowsDefaulted, true);
  return changed;
}
