import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/session_repository.dart';
import '../services/age_scope_titles.dart';
import '../services/seerr/seerr_api_models.dart';
import '../services/seerr/seerr_http_client.dart';
import '../services/seerr/seerr_models.dart';

class SeerrRepository {
  final PreferenceStore _store;
  final SessionRepository _session;
  final MediaServerClient _client;

  SeerrHttpClient? _httpClient;
  bool _initialized = false;
  String? _lastUserId;

  // Serializes init so two callers cant tear down each other's HTTP client at
  // once. A forced discover reload racing the nav badge used to close the
  // client mid probe, so the discover screen saw a dropped request and showed
  // Seerr as logged out.
  Future<void> _initChain = Future<void>.value();

  bool _isAvailable = false;
  bool _isMoonfinMode = false;
  bool _serverReportsEnabled = false;
  Map<String, dynamic>? _cachedPublicSettings;

  // Blocks further silent Quick Connect attempts after the server says it
  // can't support them. Kept in memory only so an upgrade or restart retries
  // instead of staying blocked forever.
  bool _quickConnectSsoBlocked = false;

  int _lastSessionCheckMs = 0;
  int _lastInitAttemptMs = 0;
  bool _lastSessionValid = false;
  static const _sessionCacheDurationMs = 5 * 60 * 1000;

  int _lastBadgeCountMs = 0;
  int _cachedBadgeCount = 0;
  static const _badgeCountCacheDurationMs = 60 * 1000;

  final Map<String, SeerrMediaSummary> _mediaSummaryCache = {};

  /// How many card titles and posters are remembered for the session.
  static const int maxMediaSummaries = 256;

  @visibleForTesting
  int get debugMediaSummaryCount => _mediaSummaryCache.length;

  // Whether Seerr has anywhere to SEND a request. Null until a probe has
  // answered definitely; see [hasFulfiller] for why null reads as false.
  bool? _hasFulfiller;
  Future<bool>? _fulfillerProbe;

  /// How the HTTP client is made. Tests hand in a fake; the app uses the
  /// default.
  final SeerrHttpClient Function(MoonfinProxyConfig) _clientFactory;

  bool get isAvailable => _isAvailable;
  bool get isMoonfinMode => _isMoonfinMode;

  /// Whether the server has Seerr configured and enabled, regardless of whether
  /// this user has a session yet. Lets callers tell "not set up on the server"
  /// apart from "set up but not signed in".
  bool get serverReportsEnabled => _serverReportsEnabled;

  /// Whether a request made through Seerr would reach something that fetches.
  ///
  /// A signed-in Seerr with no Radarr and no Sonarr behind it accepts every
  /// request and forwards none of them: the write returns 2xx, the row sits in
  /// Seerr's inbox, and nothing ever arrives. That is the dead control the
  /// product rules forbid, so the rows that make requests are only drawn when
  /// this is true. This is the remote site's state today (2026-09-18, the owner: "i have
  /// yet to build the server that seerr will fulfil from"); when the central
  /// server exists and Seerr is pointed at it, this turns true on the next
  /// session with no change here.
  ///
  /// FAILS CLOSED. Unknown reads as false: a probe that has not run, has not
  /// finished, or could not reach Seerr all hide the rows. Synchronous and
  /// cached for the session so the press-and-hold path, which has a 900 ms
  /// budget, never waits on it; [probeFulfillers] is what fills it in, and it
  /// is started the moment Seerr becomes available.
  bool get hasFulfiller => _hasFulfiller ?? false;

  SeerrRepository(
    this._store,
    this._session,
    this._client, {
    SeerrHttpClient Function(MoonfinProxyConfig)? clientFactory,
  }) : _clientFactory = clientFactory ?? _defaultClientFactory;

  static SeerrHttpClient _defaultClientFactory(MoonfinProxyConfig config) =>
      SeerrHttpClient(proxyConfig: config);

  /// Ask Seerr whether it has at least one Radarr or Sonarr instance, and
  /// remember the answer for the session.
  ///
  /// Reads `GET /api/v1/service/radarr` and `/service/sonarr`, the same two
  /// calls the request options sheet already makes as an ordinary signed-in
  /// user (they need a session, not admin scope; `/settings/radarr` is the
  /// admin one and is not used here). A definite answer, empty or not, is
  /// held until the session is torn down. An answer that could not be
  /// obtained is NOT held: it reads as false now and is asked again the next
  /// time Seerr becomes available or a caller asks, so a Seerr that was
  /// briefly unreachable does not hide the rows for the rest of the day.
  ///
  /// Never throws. Concurrent callers share one round trip.
  Future<bool> probeFulfillers() async {
    await ensureInitialized();
    return _probeFulfillersWith(_httpClient);
  }

  /// Fire-and-forget form for the availability transitions, where the client
  /// in hand is the one that just proved a session and nothing should wait.
  void _startFulfillerProbe() {
    unawaited(_probeFulfillersWith(_httpClient));
  }

  Future<bool> _probeFulfillersWith(SeerrHttpClient? client) {
    final known = _hasFulfiller;
    if (known != null) return Future<bool>.value(known);
    final inFlight = _fulfillerProbe;
    if (inFlight != null) return inFlight;
    if (client == null) return Future<bool>.value(false);

    final probe = () async {
      try {
        final radarr = await client.getRadarrServers();
        final sonarr = await client.getSonarrServers();
        final answer = radarr.isNotEmpty || sonarr.isNotEmpty;
        // Only trust the answer if this client is still the live one; a
        // teardown during the round trip has already reset the state.
        if (identical(client, _httpClient)) _hasFulfiller = answer;
        return answer;
      } catch (e) {
        // Fail closed and stay unknown. The words go to the log; no viewer
        // ever sees them (standing rule 13).
        debugPrint('SeerrRepository: could not learn whether Seerr has a '
            'fulfiller ($e); the request rows stay hidden.');
        return false;
      } finally {
        _fulfillerProbe = null;
      }
    }();
    _fulfillerProbe = probe;
    return probe;
  }

  void _forgetFulfillers() {
    _hasFulfiller = null;
  }

  String _userKey(String key) {
    final uid = _session.activeUserId ?? '';
    return 'seerr_${key}_$uid';
  }

  String get _enabledKey => _userKey('enabled');
  String get _authMethodKey => _userKey('auth_method');
  String get _moonfinModeKey => _userKey('moonfin_mode');
  String get _moonfinDisplayNameKey => _userKey('moonfin_display_name');
  String get _moonfinUserIdKey => _userKey('moonfin_user_id');
  String get _lastConnectionSuccessKey => _userKey('last_connection_success');

  void _invalidateSessionCache() {
    _lastSessionCheckMs = 0;
    _lastSessionValid = false;
  }

  Future<void> ensureInitialized({bool force = false}) {
    final next = _initChain.then((_) => _ensureInitialized(force: force));
    _initChain = next.catchError((_) {});
    return next;
  }

  Future<void> _ensureInitialized({bool force = false}) async {
    final currentUserId = _session.activeUserId;

    if (force) {
      _initialized = false;
      _httpClient?.close();
      _httpClient = null;
      _isAvailable = false;
      _invalidateSessionCache();
      _forgetFulfillers();
    }

    if (_initialized && currentUserId != null && currentUserId != _lastUserId) {
      _initialized = false;
      _httpClient?.close();
      _httpClient = null;
      _isAvailable = false;
      _invalidateSessionCache();
      _forgetFulfillers();
    }

    if (_initialized && _httpClient == null) {
      _initialized = false;
    }

    final now = DateTime.now().millisecondsSinceEpoch;
    if (_initialized && !_isAvailable) {
      if (now - _lastInitAttemptMs > 30000) {
        _initialized = false;
        _httpClient?.close();
        _httpClient = null;
      }
    }

    if (_initialized) return;
    if (_httpClient != null && _isAvailable) {
      _initialized = true;
      return;
    }
    _lastInitAttemptMs = now;

    try {
      if (currentUserId == null) {
        _isAvailable = false;
        _serverReportsEnabled = false;
        _initialized = true;
        return;
      }

      _lastUserId = currentUserId;

      await _initMoonfinMode();
      _initialized = true;
    } catch (_) {
      _isAvailable = false;
      _initialized = true;
    }
  }

  Future<void> _initMoonfinMode() async {
    final baseUrl = _client.baseUrl;
    final token = _client.accessToken;
    if (baseUrl.isEmpty || token == null || token.isEmpty) {
      _isAvailable = false;
      return;
    }

    _initClient(MoonfinProxyConfig(
      jellyfinBaseUrl: baseUrl,
      jellyfinToken: token,
    ));
    _isMoonfinMode = true;

    try {
      final status = await _httpClient!.getMoonfinStatus();
      _isAvailable = status.authenticated;
      _serverReportsEnabled = status.enabled;
      if (_isAvailable) _startFulfillerProbe();
    } catch (_) {
      _isAvailable = false;
      _serverReportsEnabled = false;
    }
  }

  void _initClient(MoonfinProxyConfig proxyConfig) {
    _httpClient?.close();
    _httpClient = _clientFactory(proxyConfig);
    _cachedPublicSettings = null;
  }

  Future<T> _withClient<T>(
    Future<T> Function(SeerrHttpClient client) fn,
  ) async {
    await ensureInitialized();
    final client = _httpClient;
    if (client == null) throw StateError('Requests are not available right now');
    final result = await fn(client);
    // The age limit (2026-09-28): every discovery page, whatever asked for it
    // (Home rows, the discovery screen, search, "similar"), loses the titles a
    // profile with a limit may not be shown. Nothing changes for anyone else.
    if (result is SeerrDiscoverPage && AgeScopeTitles.instance.applies) {
      final kept = await AgeScopeTitles.instance.keepDiscoveryResults(
        result.results,
        tmdbIdOf: (r) => r.id,
        mediaTypeOf: (r) => r.mediaType,
      );
      return SeerrDiscoverPage(
        results: kept,
        totalPages: result.totalPages,
        totalResults: result.totalResults,
        page: result.page,
      ) as T;
    }
    // A person's films and series, and a film collection's parts: the same.
    if (result is SeerrPersonCombinedCredits && AgeScopeTitles.instance.applies) {
      Future<List<SeerrDiscoverItem>> keep(List<SeerrDiscoverItem> items) =>
          AgeScopeTitles.instance.keepDiscoveryResults(
            items,
            tmdbIdOf: (r) => r.id,
            mediaTypeOf: (r) => r.mediaType,
          );
      return SeerrPersonCombinedCredits(
        cast: await keep(result.cast),
        crew: await keep(result.crew),
      ) as T;
    }
    if (result is SeerrCollection && AgeScopeTitles.instance.applies) {
      final parts = await AgeScopeTitles.instance.keepDiscoveryResults(
        result.parts,
        tmdbIdOf: (r) => r.id,
        // A collection's parts are films even where the row leaves it out.
        mediaTypeOf: (r) => r.mediaType ?? 'movie',
      );
      return SeerrCollection(
        id: result.id,
        name: result.name,
        overview: result.overview,
        posterPath: result.posterPath,
        backdropPath: result.backdropPath,
        parts: parts,
      ) as T;
    }
    return result;
  }

  Future<bool> testConnection() => _withClient((c) => c.testConnection());

  Future<bool> isSessionValid() async {
    try {
      await _withClient((c) => c.getCurrentUser());
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> isSessionValidCached() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    if ((now - _lastSessionCheckMs) < _sessionCacheDurationMs &&
        _lastSessionValid) {
      return true;
    }
    final valid = await isSessionValid();
    _lastSessionCheckMs = DateTime.now().millisecondsSinceEpoch;
    _lastSessionValid = valid;
    return valid;
  }

  Future<SeerrUser> getCurrentUser() =>
      _withClient((c) async => SeerrUser.fromJson(await c.getCurrentUser()));

  Future<MoonfinStatusResponse> configureWithMoonfin({
    required String jellyfinBaseUrl,
    required String jellyfinToken,
  }) async {
    final userId = _session.activeUserId;
    if (userId == null) throw StateError('No active user');
    _lastUserId = userId;

    _initClient(MoonfinProxyConfig(
      jellyfinBaseUrl: jellyfinBaseUrl,
      jellyfinToken: jellyfinToken,
    ));

    final status = await _httpClient!.getMoonfinStatus();
    final effectiveEnabled = status.enabled && status.authenticated;
    _serverReportsEnabled = status.enabled;

    await _store.setBool(_moonfinModeKey, true);
    if (effectiveEnabled) {
      await _store.setBool(_enabledKey, true);
    } else if (!status.enabled) {
      await _store.setBool(_enabledKey, false);
    }
    await _store.setString(_authMethodKey, 'moonfin');
    _isMoonfinMode = true;

    if (effectiveEnabled) {
      if (status.seerrUserId != null) {
        await _store.setString(
          _moonfinUserIdKey,
          status.seerrUserId.toString(),
        );
      }
      _isAvailable = true;
      _startFulfillerProbe();
    } else {
      _isAvailable = false;
    }

    return status;
  }

  Future<MoonfinStatusResponse> checkMoonfinStatus() =>
      _withClient((c) => c.getMoonfinStatus());

  Future<void> bootstrapMoonfinSso({
    required String jellyfinBaseUrl,
    required String jellyfinToken,
    String? username,
    String? password,
  }) async {
    final status = await configureWithMoonfin(
      jellyfinBaseUrl: jellyfinBaseUrl,
      jellyfinToken: jellyfinToken,
    );

    if (status.authenticated) return;
    if (!status.enabled) return;

    final hasPassword = username != null &&
        username.isNotEmpty &&
        password != null &&
        password.isNotEmpty;

    // Quick Connect and restored-token logins never held a password, so they
    // sign in through the plugin's Quick Connect bridge instead.
    if (!hasPassword) {
      await tryQuickConnectSignIn(username: username);
      return;
    }

    // Try to establish the session on each login. The caller retries this a few
    // times across a startup window, so a server that is briefly unreachable
    // recovers on its own instead of staying logged out until the next login.
    try {
      await loginWithMoonbase(username: username, password: password);
    } catch (_) {}
  }

  /// Attempts the password-less Quick Connect sign in through the plugin.
  /// Returns true when a session was minted. Failures never throw: the server
  /// saying it can't support the flow blocks further attempts this run, and
  /// anything else, including an old plugin answering with a generic error, is
  /// treated as transient so the startup retries can recover from it.
  Future<bool> tryQuickConnectSignIn({String? username}) async {
    if (_quickConnectSsoBlocked) return false;
    final client = _httpClient;
    if (client == null) return false;

    try {
      final result = await client.moonfinQuickConnectLogin(username: username);
      if (result.success) {
        await _store.setString(
          _moonfinDisplayNameKey,
          result.displayName ?? '',
        );
        await _store.setString(
          _moonfinUserIdKey,
          result.seerrUserId?.toString() ?? '',
        );
        await _store.setString(_authMethodKey, 'moonfin');
        await _store.setBool(_enabledKey, true);
        await _store.setBool(_lastConnectionSuccessKey, true);
        _isMoonfinMode = true;
        _isAvailable = true;
        _serverReportsEnabled = true;
        _invalidateSessionCache();
        _startFulfillerProbe();
        return true;
      }

      if (result.errorCode == 'sso_unsupported' ||
          result.errorCode == 'quickconnect_disabled') {
        _quickConnectSsoBlocked = true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<MoonfinLoginResponse> loginWithMoonbase({
    required String username,
    required String password,
    String authType = 'jellyfin',
  }) async {
    await ensureInitialized();
    if (_httpClient == null) {
      await _initMoonfinMode();
    }
    final client = _httpClient;
    if (client == null) {
      throw StateError(
        'Requests are not available right now. Sign in and try again.',
      );
    }

    final response = await client.moonfinLogin(
      username: username,
      password: password,
      authType: authType,
    );

    await _store.setString(
      _moonfinDisplayNameKey,
      response.displayName ?? '',
    );
    await _store.setString(
      _moonfinUserIdKey,
      response.seerrUserId?.toString() ?? '',
    );
    await _store.setString(_authMethodKey, 'moonfin');
    await _store.setBool(_enabledKey, true);
    await _store.setBool(_lastConnectionSuccessKey, true);
    _isMoonfinMode = true;
    _isAvailable = true;
    _serverReportsEnabled = true;
    _invalidateSessionCache();
    _startFulfillerProbe();

    return response;
  }

  Future<void> logoutMoonfin() async {
    final client = _httpClient;
    if (client != null) {
      try {
        await client.moonfinLogout();
      } catch (_) {}
    }

    await _store.setString(_moonfinDisplayNameKey, '');
    await _store.setString(_moonfinUserIdKey, '');
    await _store.setBool(_enabledKey, false);
    await _store.setString(_authMethodKey, 'moonfin');
    await _store.setBool(_moonfinModeKey, true);

    _isMoonfinMode = true;
    _isAvailable = false;
    _invalidateSessionCache();
    _forgetFulfillers();
  }

  Future<SeerrDiscoverPage> getTrending({int limit = 20, int offset = 0}) =>
      _withClient(
        (c) async => SeerrDiscoverPage.fromJson(
          await c.getTrending(limit: limit, offset: offset),
        ),
      );

  Future<SeerrDiscoverPage> getTrendingMovies({
    int limit = 20,
    int offset = 0,
  }) => _withClient(
    (c) async => SeerrDiscoverPage.fromJson(
      await c.getTrendingMovies(limit: limit, offset: offset),
    ),
  );

  Future<SeerrDiscoverPage> getTrendingTv({int limit = 20, int offset = 0}) =>
      _withClient(
        (c) async => SeerrDiscoverPage.fromJson(
          await c.getTrendingTv(limit: limit, offset: offset),
        ),
      );

  Future<SeerrDiscoverPage> getTopMovies({int limit = 20, int offset = 0}) =>
      _withClient(
        (c) async => SeerrDiscoverPage.fromJson(
          await c.getTopMovies(limit: limit, offset: offset),
        ),
      );

  Future<SeerrDiscoverPage> getTopTv({int limit = 20, int offset = 0}) =>
      _withClient(
        (c) async => SeerrDiscoverPage.fromJson(
          await c.getTopTv(limit: limit, offset: offset),
        ),
      );

  Future<SeerrDiscoverPage> getUpcomingMovies({int page = 1}) => _withClient(
    (c) async =>
        SeerrDiscoverPage.fromJson(await c.getUpcomingMovies(page: page)),
  );

  Future<SeerrDiscoverPage> getUpcomingTv({int page = 1}) => _withClient(
    (c) async => SeerrDiscoverPage.fromJson(await c.getUpcomingTv(page: page)),
  );

  Future<SeerrDiscoverPage> getWatchlist({int page = 1}) => _withClient(
    (c) async => SeerrDiscoverPage.fromJson(await c.getWatchlist(page: page)),
  );

  Future<void> addToWatchlist({required int tmdbId, required String mediaType}) =>
      _withClient((c) => c.addToWatchlist(tmdbId: tmdbId, mediaType: mediaType));

  Future<void> removeFromWatchlist({required int tmdbId, required String mediaType}) =>
      _withClient((c) => c.removeFromWatchlist(tmdbId: tmdbId, mediaType: mediaType));

  Future<SeerrDiscoverPage> discoverMovies({
    int page = 1,
    String sortBy = 'popularity.desc',
    String? genre,
    int? studio,
    int? keywords,
    String? language,
    double? voteAverageGte,
    int? voteCountGte,
    int? withRuntimeGte,
    int? withRuntimeLte,
    String? primaryReleaseDateGte,
    String? primaryReleaseDateLte,
  }) => _withClient(
    (c) async => SeerrDiscoverPage.fromJson(
      await c.discoverMovies(
        page: page,
        sortBy: sortBy,
        genre: genre,
        studio: studio,
        keywords: keywords,
        language: language,
        voteAverageGte: voteAverageGte,
        voteCountGte: voteCountGte,
        withRuntimeGte: withRuntimeGte,
        withRuntimeLte: withRuntimeLte,
        primaryReleaseDateGte: primaryReleaseDateGte,
        primaryReleaseDateLte: primaryReleaseDateLte,
      ),
    ),
  );

  Future<SeerrDiscoverPage> discoverTv({
    int page = 1,
    String sortBy = 'popularity.desc',
    String? genre,
    int? network,
    int? keywords,
    String? language,
    String? status,
    double? voteAverageGte,
    int? voteCountGte,
    int? withRuntimeGte,
    int? withRuntimeLte,
    String? firstAirDateGte,
    String? firstAirDateLte,
  }) => _withClient(
    (c) async => SeerrDiscoverPage.fromJson(
      await c.discoverTv(
        page: page,
        sortBy: sortBy,
        genre: genre,
        network: network,
        keywords: keywords,
        language: language,
        status: status,
        voteAverageGte: voteAverageGte,
        voteCountGte: voteCountGte,
        withRuntimeGte: withRuntimeGte,
        withRuntimeLte: withRuntimeLte,
        firstAirDateGte: firstAirDateGte,
        firstAirDateLte: firstAirDateLte,
      ),
    ),
  );

  Future<List<SeerrLanguage>> getLanguages() => _withClient(
    (c) async => (await c.getLanguages())
        .whereType<Map>()
        .map((e) => SeerrLanguage.fromJson(e.cast<String, dynamic>()))
        .where((l) => l.code.isNotEmpty)
        .toList(),
  );

  Future<SeerrDiscoverPage> search(
    String query, {
    String? mediaType,
    int limit = 20,
    int offset = 0,
  }) => _withClient(
    (c) async => SeerrDiscoverPage.fromJson(
      await c.search(query, mediaType: mediaType, limit: limit, offset: offset),
    ),
  );

  Future<SeerrMovieDetails> getMovieDetails(int tmdbId) => _withClient(
    (c) async => SeerrMovieDetails.fromJson(await c.getMovieDetails(tmdbId)),
  );

  Future<SeerrTvDetails> getTvDetails(int tmdbId) => _withClient(
    (c) async => SeerrTvDetails.fromJson(await c.getTvDetails(tmdbId)),
  );

  Future<SeerrTvDetails> getTvDetailsByTvdb(int tvdbId) => _withClient(
    (c) async => SeerrTvDetails.fromJson(await c.getTvDetailsByTvdb(tvdbId)),
  );

  Future<(SeerrMovieDetails, bool)> getMovieDetailsWithWatchlist(int tmdbId) =>
      _withClient((c) async {
        final json = await c.getMovieDetails(tmdbId);
        return (
          SeerrMovieDetails.fromJson(json),
          json['onUserWatchlist'] as bool? ?? false,
        );
      });

  Future<(SeerrTvDetails, bool)> getTvDetailsWithWatchlist(int tmdbId) =>
      _withClient((c) async {
        final json = await c.getTvDetails(tmdbId);
        return (
          SeerrTvDetails.fromJson(json),
          json['onUserWatchlist'] as bool? ?? false,
        );
      });

  Future<SeerrDiscoverPage> getSimilarMovies(int tmdbId, {int page = 1}) =>
      _withClient(
        (c) async => SeerrDiscoverPage.fromJson(
          await c.getSimilarMovies(tmdbId, page: page),
        ),
      );

  Future<SeerrDiscoverPage> getSimilarTv(int tmdbId, {int page = 1}) =>
      _withClient(
        (c) async => SeerrDiscoverPage.fromJson(
          await c.getSimilarTv(tmdbId, page: page),
        ),
      );

  Future<SeerrDiscoverPage> getMovieRecommendations(
    int tmdbId, {
    int page = 1,
  }) => _withClient(
    (c) async => SeerrDiscoverPage.fromJson(
      await c.getMovieRecommendations(tmdbId, page: page),
    ),
  );

  Future<SeerrDiscoverPage> getTvRecommendations(int tmdbId, {int page = 1}) =>
      _withClient(
        (c) async => SeerrDiscoverPage.fromJson(
          await c.getTvRecommendations(tmdbId, page: page),
        ),
      );

  Future<SeerrPersonDetails> getPersonDetails(int personId) => _withClient(
    (c) async =>
        SeerrPersonDetails.fromJson(await c.getPersonDetails(personId)),
  );

  Future<SeerrPersonCombinedCredits> getPersonCombinedCredits(int personId) =>
      _withClient(
        (c) async => SeerrPersonCombinedCredits.fromJson(
          await c.getPersonCombinedCredits(personId),
        ),
      );

  Future<List<SeerrGenre>> getGenreSliderMovies() => _withClient(
    (c) async => (await c.getGenreSliderMovies())
        .cast<Map<String, dynamic>>()
        .map(SeerrGenre.fromJson)
        .toList(),
  );

  Future<List<SeerrGenre>> getGenreSliderTv() => _withClient(
    (c) async => (await c.getGenreSliderTv())
        .cast<Map<String, dynamic>>()
        .map(SeerrGenre.fromJson)
        .toList(),
  );

  Future<SeerrRequestListResponse> getRequests({
    String? filter,
    String? sort,
    int? requestedBy,
    int limit = 50,
    int offset = 0,
  }) => _withClient(
    (c) async => SeerrRequestListResponse.fromJson(
      await c.getRequests(
        filter: filter,
        sort: sort,
        requestedBy: requestedBy,
        limit: limit,
        offset: offset,
      ),
    ),
  );

  Future<SeerrRequest> getRequest(int requestId) => _withClient(
    (c) async => SeerrRequest.fromJson(await c.getRequest(requestId)),
  );

  Future<SeerrRequest> createRequest({
    required int mediaId,
    required String mediaType,
    List<int>? seasons,
    bool allSeasons = false,
    bool is4k = false,
    int? profileId,
    String? rootFolder,
    int? serverId,
  }) => _withClient(
    (c) async => SeerrRequest.fromJson(
      await c.createRequest(
        mediaId: mediaId,
        mediaType: mediaType,
        seasons: seasons,
        allSeasons: allSeasons,
        is4k: is4k,
        profileId: profileId,
        rootFolder: rootFolder,
        serverId: serverId,
      ),
    ),
  );

  Future<void> deleteRequest(int requestId) =>
      _withClient((c) => c.deleteRequest(requestId));

  Future<List<SeerrMedia>> getRecentlyAdded({int limit = 20}) =>
      _withClient((c) async {
        final data = await c.getRecentlyAdded(take: limit);
        final results =
            (data['results'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        return results.map(SeerrMedia.fromJson).toList();
      });

  Future<void> approveRequest(int requestId) =>
      _withClient((c) => c.approveRequest(requestId));

  Future<void> declineRequest(int requestId) =>
      _withClient((c) => c.declineRequest(requestId));

  Future<void> retryRequest(int requestId) =>
      _withClient((c) => c.retryRequest(requestId));

  Future<SeerrRequestCounts> getRequestCount() => _withClient(
    (c) async => SeerrRequestCounts.fromJson(await c.getRequestCount()),
  );

  /// Pending requests plus open issues, for the discover entry badge.
  /// Cached briefly and only counted for users who can act on them.
  Future<int> getActionableBadgeCount({bool force = false}) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (!force && (now - _lastBadgeCountMs) < _badgeCountCacheDurationMs) {
      return _cachedBadgeCount;
    }

    var count = 0;
    try {
      final user = await getCurrentUser();
      if (user.hasPermission(SeerrPermission.manageRequests)) {
        try {
          count += (await getRequestCount()).pending;
        } catch (_) {}
      }
      if (user.canManageIssues) {
        try {
          count += (await getIssueCount()).open;
        } catch (_) {}
      }
    } catch (_) {}

    _cachedBadgeCount = count;
    _lastBadgeCountMs = DateTime.now().millisecondsSinceEpoch;
    return count;
  }

  void invalidateBadgeCount() {
    _lastBadgeCountMs = 0;
  }

  /// Title and poster for a card, since the request and issue lists only
  /// carry media ids. Cached for the session.
  Future<SeerrMediaSummary?> getMediaSummary(
    int tmdbId,
    String mediaType,
  ) async {
    final key = '$mediaType:$tmdbId';
    final cached = _mediaSummaryCache[key];
    if (cached != null) return cached;

    try {
      final SeerrMediaSummary summary;
      if (mediaType == 'tv') {
        final details = await getTvDetails(tmdbId);
        summary = SeerrMediaSummary(
          title: details.displayTitle,
          posterPath: details.posterPath,
        );
      } else {
        final details = await getMovieDetails(tmdbId);
        summary = SeerrMediaSummary(
          title: details.title,
          posterPath: details.posterPath,
        );
      }
      _mediaSummaryCache[key] = summary;
      // Nothing grows without bound: the oldest go (a map keeps the order
      // things were put in).
      while (_mediaSummaryCache.length > maxMediaSummaries) {
        _mediaSummaryCache.remove(_mediaSummaryCache.keys.first);
      }
      return summary;
    } catch (_) {
      return null;
    }
  }

  Future<SeerrQuota> getUserQuota(int userId) => _withClient(
    (c) async => SeerrQuota.fromJson(await c.getUserQuota(userId)),
  );

  Future<SeerrCollection> getCollectionDetails(int collectionId) => _withClient(
    (c) async => SeerrCollection.fromJson(
      await c.getCollectionDetails(collectionId),
    ),
  );

  Future<SeerrIssue> createIssue({
    required int issueType,
    required String message,
    required int mediaId,
    int problemSeason = 0,
    int problemEpisode = 0,
  }) => _withClient(
    (c) async => SeerrIssue.fromJson(
      await c.createIssue(
        issueType: issueType,
        message: message,
        mediaId: mediaId,
        problemSeason: problemSeason,
        problemEpisode: problemEpisode,
      ),
    ),
  );

  Future<SeerrIssueListResponse> getIssues({
    String? filter,
    String? sort,
    int? createdBy,
    int limit = 20,
    int offset = 0,
  }) => _withClient(
    (c) async => SeerrIssueListResponse.fromJson(
      await c.getIssues(
        filter: filter,
        sort: sort,
        createdBy: createdBy,
        limit: limit,
        offset: offset,
      ),
    ),
  );

  Future<SeerrIssueCounts> getIssueCount() => _withClient(
    (c) async => SeerrIssueCounts.fromJson(await c.getIssueCount()),
  );

  Future<SeerrIssue> getIssue(int issueId) => _withClient(
    (c) async => SeerrIssue.fromJson(await c.getIssue(issueId)),
  );

  Future<SeerrIssue> commentOnIssue(int issueId, String message) => _withClient(
    (c) async => SeerrIssue.fromJson(await c.commentOnIssue(issueId, message)),
  );

  Future<SeerrIssue> setIssueStatus(int issueId, String status) => _withClient(
    (c) async => SeerrIssue.fromJson(await c.setIssueStatus(issueId, status)),
  );

  Future<void> deleteIssue(int issueId) =>
      _withClient((c) => c.deleteIssue(issueId));

  /// Cached for the session, since these flags only change when an admin
  /// reconfigures Radarr or Sonarr.
  Future<Map<String, dynamic>> getPublicSettings() async {
    final cached = _cachedPublicSettings;
    if (cached != null) return cached;
    final settings = await _withClient((c) => c.getPublicSettings());
    _cachedPublicSettings = settings;
    return settings;
  }

  Future<List<SeerrServiceServer>> getRadarrServers() => _withClient(
    (c) async => (await c.getRadarrServers())
        .cast<Map<String, dynamic>>()
        .map(SeerrServiceServer.fromJson)
        .toList(),
  );

  Future<SeerrServiceServerDetails> getRadarrServerDetails(int serverId) =>
      _withClient(
        (c) async => SeerrServiceServerDetails.fromJson(
          await c.getRadarrServerDetails(serverId),
        ),
      );

  Future<List<SeerrServiceServer>> getSonarrServers() => _withClient(
    (c) async => (await c.getSonarrServers())
        .cast<Map<String, dynamic>>()
        .map(SeerrServiceServer.fromJson)
        .toList(),
  );

  Future<SeerrServiceServerDetails> getSonarrServerDetails(int serverId) =>
      _withClient(
        (c) async => SeerrServiceServerDetails.fromJson(
          await c.getSonarrServerDetails(serverId),
        ),
      );

  Future<List<SeerrRadarrSettings>> getRadarrSettings() => _withClient(
    (c) async => (await c.getRadarrSettings())
        .cast<Map<String, dynamic>>()
        .map(SeerrRadarrSettings.fromJson)
        .toList(),
  );

  Future<List<SeerrSonarrSettings>> getSonarrSettings() => _withClient(
    (c) async => (await c.getSonarrSettings())
        .cast<Map<String, dynamic>>()
        .map(SeerrSonarrSettings.fromJson)
        .toList(),
  );

  Future<List<dynamic>> getRadarrCalendar({String? start, String? end}) =>
      _withClient((c) => c.getRadarrCalendar(start: start, end: end));

  Future<List<dynamic>> getSonarrCalendar({String? start, String? end}) =>
      _withClient((c) => c.getSonarrCalendar(start: start, end: end));

  Future<SeerrStatus> getStatus() => _withClient((c) => c.getStatus());

  Future<void> logout() => logoutMoonfin();

  void close() {
    _httpClient?.close();
    _httpClient = null;
  }
}
