import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

import 'api/jellyfin_auth_api.dart';
import 'api/jellyfin_items_api.dart';
import 'api/jellyfin_playback_api.dart';
import 'api/jellyfin_image_api.dart';
import 'api/jellyfin_session_api.dart';
import 'api/jellyfin_system_api.dart';
import 'api/jellyfin_user_library_api.dart';
import 'api/jellyfin_user_views_api.dart';
import 'api/jellyfin_live_tv_api.dart';
import 'api/jellyfin_instant_mix_api.dart';
import 'api/jellyfin_display_preferences_api.dart';
import 'api/jellyfin_users_api.dart';
import 'api/jellyfin_admin_system_api.dart';
import 'api/jellyfin_admin_users_api.dart';
import 'api/jellyfin_admin_library_api.dart';
import 'api/jellyfin_admin_environment_api.dart';
import 'api/jellyfin_admin_tasks_api.dart';
import 'api/jellyfin_admin_plugins_api.dart';
import 'api/jellyfin_admin_devices_api.dart';
import 'api/jellyfin_admin_api_keys_api.dart';
import 'api/jellyfin_admin_backup_api.dart';
import 'api/jellyfin_admin_live_tv_api.dart';
import 'api/jellyfin_admin_items_api.dart';
import 'api/jellyfin_client_log_api.dart';
import 'api/jellyfin_syncplay_api.dart';
import 'api/moonfin_unified_search_api.dart';

class JellyfinMediaServerClient extends MediaServerClient
    implements UnifiedSearchPresenceHost {
  final Dio _dio;

  @override
  final DeviceInfo deviceInfo;

  JellyfinMediaServerClient({
    required String baseUrl,
    required this.deviceInfo,
  }) : _dio = Dio(BaseOptions(
         baseUrl: baseUrl,
         followRedirects: false,
         // Only the connect. Waiting for a free slot happens before this
         // starts, so it can stay short enough to give up on a hung host.
         connectTimeout: const Duration(seconds: 8),
         receiveTimeout: const Duration(seconds: 30),
       )) {
    _baseUrl = baseUrl;
    configureServerDio(_dio);
    _setupInterceptors();
  }

  late String _baseUrl;
  String? _accessToken;
  String? _userId;

  // Progress goes out every five seconds, and at two entries apiece those
  // fill the diagnostic report inside an hour, taking the start of the
  // playback with them. Only one answer a minute is kept, which still shows
  // the session is reporting, and a ping that fails goes through onError.
  static const _progressPingLogInterval = 12;
  int _progressPings = 0;

  bool _isProgressPing(Uri uri) =>
      uri.path.endsWith('/Sessions/Playing/Progress');

  bool _progressPingIsDue() {
    _progressPings++;
    return _progressPings % _progressPingLogInterval == 1;
  }

  /// True when [uri] is the configured server: same scheme, host and port.
  ///
  /// Anything else is a different origin and must never see the access token.
  /// A malformed or unset base URL returns false, which fails closed.
  bool _isServerOrigin(Uri uri) {
    final base = Uri.tryParse(baseUrl);
    if (base == null || base.host.isEmpty) return false;
    return uri.scheme == base.scheme &&
        uri.host.toLowerCase() == base.host.toLowerCase() &&
        uri.port == base.port;
  }

  /// This device, or the second session of it a request asks for
  /// ([serverSessionDeviceIdExtra], the small picture's play reports): only
  /// the device id differs.
  DeviceInfo _deviceFor(RequestOptions options) {
    final id = options.extra[serverSessionDeviceIdExtra];
    if (id is! String || id.isEmpty || id == deviceInfo.id) return deviceInfo;
    return DeviceInfo(
      id: id,
      name: deviceInfo.name,
      appName: deviceInfo.appName,
      appVersion: deviceInfo.appVersion,
    );
  }

  void _setupInterceptors() {
    _dio.interceptors.add(redirectInterceptor(_dio));
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Only ever stamp credentials on requests going to the configured
        // server. Found by audit 2026-09-12: this interceptor fired on EVERY
        // request on this Dio, including the one `redirectInterceptor` issues
        // to follow a 3xx. `Uri.resolve` follows an absolute Location to any
        // host, for up to five hops, so a server that redirected cross-host
        // was handed the viewer's access token and DeviceId. Stripping the
        // header inside the redirect interceptor is not enough on its own,
        // because this runs afterwards and puts it straight back.
        //
        // The stack made it worse: `configureServerDio` sets
        // `badCertificateCallback` to accept any certificate, so the
        // destination did not even need a valid one.
        if (_isServerOrigin(options.uri)) {
          options.headers['Authorization'] = buildServerAuthorizationHeader(
            scheme: 'MediaBrowser',
            deviceInfo: _deviceFor(options),
            accessToken: _accessToken,
          );
        } else {
          for (final name in const [
            'Authorization',
            'X-Emby-Token',
            'X-MediaBrowser-Token',
            'X-Emby-Authorization',
            'Cookie',
          ]) {
            options.headers.remove(name);
          }
          ServerLog.network(
            '! credentials withheld, ${options.uri.host} is not this server',
          );
        }
        if (!_isProgressPing(options.uri)) {
          ServerLog.network('→ ${options.method} ${options.uri}');
        }
        handler.next(options);
      },
      onResponse: (response, handler) {
        final uri = response.requestOptions.uri;
        if (!_isProgressPing(uri) || _progressPingIsDue()) {
          ServerLog.network(
            '← ${response.statusCode} ${response.requestOptions.method} $uri',
          );
        }
        // The server's clock, for what is measured against its stamps
        // (CALM! over live TV; review I6). Only this server's answers.
        if (_isServerOrigin(uri)) {
          try {
            ServerClock.noteDateHeader(response.headers.value('date'));
          } catch (_) {}
        }
        _hideLiveBuffers(response);
        // Blocked Ratings (the owner, 2026-11-21): a title asked for by id with a
        // blocked rating is answered as a hidden one is, not found; every
        // list loses its blocked titles ([BlockedRatings]). Never throws.
        try {
          final path = response.requestOptions.uri.path;
          if (BlockedRatings.blocksItem(path, response.data)) {
            handler.reject(DioException(
              requestOptions: response.requestOptions,
              response: Response<dynamic>(
                requestOptions: response.requestOptions,
                statusCode: 404,
                statusMessage: 'Not Found',
              ),
              type: DioExceptionType.badResponse,
            ));
            return;
          }
          BlockedRatings.filterResponse(response.data);
        } catch (_) {}
        handler.next(response);
      },
      onError: (error, handler) {
        ServerLog.network(
          '✗ ${error.requestOptions.method} ${error.requestOptions.uri} '
          '(${error.response?.statusCode ?? error.type.name})',
          level: ServerLogLevel.error,
          error: error.message ?? error.toString(),
        );
        handler.next(error);
      },
    ));
  }

  // ---------------------------------------------------------------------
  // CALM! over live TV (TODO #67): the hidden buffers appear on no screen
  // ---------------------------------------------------------------------

  /// When the house's list of buffers was last asked for, and whether the
  /// route answered at all (a server without it is asked again rarely).
  DateTime? _buffersAskedAt;
  bool _buffersRouteMissing = false;
  static const Duration _buffersEvery = Duration(seconds: 60);
  static const Duration _buffersMissingEvery = Duration(minutes: 15);

  /// Every list the server answers loses its buffer rows
  /// ([LiveBufferItems.filterResponse]), and a Recordings list also asks
  /// for the house's own list of buffers now and then, so a buffer another
  /// television made is hidden by its id even where its row came without
  /// provider ids. Never throws: a filter that failed must not cost a list.
  void _hideLiveBuffers(Response<dynamic> response) {
    final path = response.requestOptions.uri.path;
    if (path.contains('/UnifiedSearch/LiveBuffer')) return;
    try {
      LiveBufferItems.filterResponse(response.data);
    } catch (_) {}
    if (path.endsWith('/LiveTv/Recordings') ||
        path.endsWith('/UserItems/Resume') ||
        path.endsWith('/Items/Resume')) {
      _refreshHouseBuffers();
    }
  }

  void _refreshHouseBuffers() {
    final now = DateTime.now();
    final last = _buffersAskedAt;
    final every = _buffersRouteMissing ? _buffersMissingEvery : _buffersEvery;
    if (last != null && now.difference(last) < every) return;
    _buffersAskedAt = now;
    final api = unifiedSearchApi;
    if (api is! LiveBufferApi) return;
    (api as LiveBufferApi).liveBuffers().then((rows) {
      _buffersRouteMissing = false;
      LiveBufferItems.replaceFromHouse([
        for (final r in rows) (itemId: r.itemId, timerId: r.timerId),
      ]);
    }, onError: (Object _) {
      _buffersRouteMissing = true;
    });
  }

  @override
  ServerType get serverType => ServerType.jellyfin;

  @override
  String get baseUrl => _baseUrl;

  @override
  set baseUrl(String url) {
    _baseUrl = url;
    _dio.options.baseUrl = url;
  }

  @override
  String? get accessToken => _accessToken;

  @override
  set accessToken(String? token) => _accessToken = token;

  @override
  String? get userId => _userId;

  @override
  set userId(String? id) => _userId = id;

  String _requireUserId() {
    final id = _userId;
    if (id == null) throw StateError('userId not configured');
    return id;
  }

  @override
  late final AuthApi authApi = JellyfinAuthApi(_dio);

  @override
  late final ItemsApi itemsApi = JellyfinItemsApi(_dio, _requireUserId);

  @override
  late final PlaybackApi playbackApi = JellyfinPlaybackApi(_dio, _baseUrl);

  @override
  late final ImageApi imageApi = JellyfinImageApi(_baseUrl);

  @override
  late final SessionApi sessionApi = JellyfinSessionApi(_dio);

  @override
  late final SystemApi systemApi = JellyfinSystemApi(_dio);

  @override
  late final UserLibraryApi userLibraryApi = JellyfinUserLibraryApi(_dio);

  @override
  late final UserViewsApi userViewsApi = JellyfinUserViewsApi(_dio);

  @override
  late final LiveTvApi liveTvApi = JellyfinLiveTvApi(_dio);

  @override
  late final InstantMixApi instantMixApi = JellyfinInstantMixApi(_dio);

  @override
  late final DisplayPreferencesApi displayPreferencesApi =
      JellyfinDisplayPreferencesApi(_dio);

  @override
  late final UsersApi usersApi = JellyfinUsersApi(_dio);

  @override
  late final AdminSystemApi adminSystemApi = JellyfinAdminSystemApi(_dio);

  @override
  late final AdminUsersApi adminUsersApi = JellyfinAdminUsersApi(_dio);

  @override
  late final AdminLibraryApi adminLibraryApi = JellyfinAdminLibraryApi(_dio);

  @override
  late final AdminEnvironmentApi adminEnvironmentApi =
      JellyfinAdminEnvironmentApi(_dio);

  @override
  late final AdminTasksApi adminTasksApi = JellyfinAdminTasksApi(_dio);

  @override
  late final AdminPluginsApi adminPluginsApi = JellyfinAdminPluginsApi(_dio);

  @override
  late final AdminDevicesApi adminDevicesApi = JellyfinAdminDevicesApi(_dio);

  @override
  late final AdminApiKeysApi adminApiKeysApi = JellyfinAdminApiKeysApi(_dio);

  @override
  late final AdminBackupApi adminBackupApi = JellyfinAdminBackupApi(_dio);

  @override
  late final AdminLiveTvApi adminLiveTvApi = JellyfinAdminLiveTvApi(_dio);

  @override
  late final AdminItemsApi adminItemsApi = JellyfinAdminItemsApi(_dio);

  @override
  late final SyncPlayApi syncPlayApi = JellyfinSyncPlayApi(_dio);

  @override
  late final ClientLogApi clientLogApi = JellyfinClientLogApi(_dio);

  @override
  late final GamesApi gamesApi = MoonbaseGamesApi(
      _dio, () => _baseUrl, () => _accessToken, ServerType.jellyfin);

  late final MoonfinUnifiedSearchApi _unifiedSearch =
      MoonfinUnifiedSearchApi(_dio);

  /// The server's answer to [probeUnifiedSearch], and the address it was
  /// given for. Null until asked.
  bool? _unifiedSearchPresent;
  String? _unifiedSearchPresentFor;

  /// Null once this server has said it has no Unified Search plugin (a stock
  /// Jellyfin answers 404 on every `/UnifiedSearch/*` route), so every caller's
  /// existing "no plugin here" path is taken instead of a request that can
  /// only fail. Until the server has been asked, the api is offered, as it
  /// always was.
  @override
  UnifiedSearchApi? get unifiedSearchApi =>
      unifiedSearchPresent == false ? null : _unifiedSearch;

  @override
  bool? get unifiedSearchPresent =>
      _unifiedSearchPresentFor == _baseUrl ? _unifiedSearchPresent : null;

  @override
  Future<bool?> probeUnifiedSearch() async {
    final asked = _baseUrl;
    final present = await _unifiedSearch.pluginPresent();
    // An unreachable server tells us nothing: keep what was known.
    if (present != null && asked == _baseUrl) {
      _unifiedSearchPresent = present;
      _unifiedSearchPresentFor = asked;
    }
    return unifiedSearchPresent;
  }

  @override
  void dispose() {
    _dio.close();
  }
}
