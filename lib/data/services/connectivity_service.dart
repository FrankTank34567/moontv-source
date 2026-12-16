import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/session_repository.dart';
import '../../auth/store/authentication_store.dart';
import '../../util/platform_detection.dart';
import '../offline/connectivity_aware_media_server_client.dart';
import 'app_tunnel_service.dart';
import 'download_housekeeping.dart';
import 'offline_progress.dart';
import 'sync_service.dart';

class ConnectivityService extends ChangeNotifier {
  final Connectivity _connectivity;
  final Dio _pingDio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
    followRedirects: false,
  ));
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  Timer? _recheckDebounce;

  /// Startup, a network flip and the retry below can all ask at once, and two
  /// probes would each open a connection and each read the verdict from before
  /// either answered.
  Future<void>? _inFlightProbe;

  /// An unreachable verdict sends every browse call to the downloads catalog,
  /// and nothing else asks again until the network flips, so the verdict is
  /// re-checked on a growing delay for as long as it stands.
  Timer? _retryTimer;
  int _retryAttempt = 0;
  final Duration _retryBase;
  static const _retryCap = Duration(seconds: 30);

  static const _probeAttempts = 2;

  bool _isOnline = true;
  bool get isOnline => _isOnline;

  bool _serverReachable = true;
  bool get serverReachable => _serverReachable;

  bool get canReachServer => _isOnline && _serverReachable;

  /// Whether the initial connectivity check has completed.
  /// Stream events are ignored until this is true to prevent
  /// a false "offline" flash at boot.
  bool _initialCheckDone = false;

  /// Set when a sync was skipped because the app was backgrounded.
  bool _pendingSync = false;

  ConnectivityService({
    @visibleForTesting Connectivity? connectivity,
    @visibleForTesting Duration retryBase = const Duration(seconds: 5),
    @visibleForTesting Stream<AppTunnelPath>? tunnelPathChanges,
    @visibleForTesting Future<void> Function()? tunnelSettle,
  }) : _connectivity = connectivity ?? Connectivity(),
       _retryBase = retryBase,
       _tunnelPathChanges = tunnelPathChanges ??
           (AppTunnelService.enabled
               ? AppTunnelService.instance.pathChanges
               : null),
       _tunnelSettle = tunnelSettle ??
           (AppTunnelService.enabled
               ? AppTunnelService.instance.recheckAndSettle
               : null) {
    configureServerDio(_pingDio);
    _pingDio.interceptors.add(redirectInterceptor(_pingDio));
  }

  /// The in-app tunnel's path changes (home LAN to tunnel and back), null
  /// without the tunnel. The server's address never changes with the path
  /// (always the loopback listener), so the verdict here is re-asked when the
  /// path moves, and the socket is nudged: a probe made during the move
  /// failed against a path that is already gone (the owner 2026-10-17).
  final Stream<AppTunnelPath>? _tunnelPathChanges;
  StreamSubscription<AppTunnelPath>? _tunnelSub;

  /// Asks the tunnel to decide its path again and waits for the decision,
  /// so a probe after a network flip is made over the path that is staying.
  final Future<void> Function()? _tunnelSettle;

  void initialize() {
    if (!PlatformDetection.isAppleTV) {
      _subscription =
          _connectivity.onConnectivityChanged.listen(_onConnectivityChanged);
    }
    _tunnelSub = _tunnelPathChanges?.listen(_onTunnelPathChanged);
    _checkInitialState();
  }

  void _onTunnelPathChanged(AppTunnelPath path) {
    if (!_initialCheckDone || !_isOnline) return;
    _recheckDebounce?.cancel();
    _recheckDebounce = null;
    final wasReachable = _serverReachable;
    _checkServerReachability().then((_) {
      if (_serverReachable) {
        // The socket behind the loopback address was cut with the old path;
        // its backoff need not run out.
        _nudgeSocket();
        if (!wasReachable) _triggerSync();
      }
    });
  }

  Future<void> _checkInitialState() async {
    if (PlatformDetection.isAppleTV) {
      _isOnline = true;
      await _checkServerReachability();
      if (_serverReachable) {
        _triggerSync();
      }
      _initialCheckDone = true;
      notifyListeners();
      return;
    }
    final results = await _connectivity.checkConnectivity();
    _isOnline = results.any((r) => r != ConnectivityResult.none);
    if (_isOnline) {
      await _checkServerReachability();
      if (_serverReachable) {
        _triggerSync();
      }
    } else {
      _serverReachable = false;
    }
    _initialCheckDone = true;
    notifyListeners();
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    if (!_initialCheckDone) return;

    final wasOnline = _isOnline;
    final wasReachable = _serverReachable;
    _isOnline = results.any((r) => r != ConnectivityResult.none);

    if (!_isOnline) {
      _retryTimer?.cancel();
      if (wasOnline) {
        _serverReachable = false;
        notifyListeners();
      }
      return;
    }

    if (!wasOnline) {
      notifyListeners();
    }

    _recheckDebounce?.cancel();
    _recheckDebounce = Timer(const Duration(seconds: 2), () async {
      // With the tunnel, the path it uses is decided natively on the same
      // network event; a probe before that decision is made over the path
      // that is going away and reports the server gone for nothing.
      final settle = _tunnelSettle;
      if (settle != null) {
        try {
          await settle();
        } catch (_) {}
      }
      await _checkServerReachability();
      if (_serverReachable && !wasReachable) {
        _triggerSync();
      }
    });
  }

  /// Called when the app returns to the foreground. Runs a sync that was
  /// deferred while the app was backgrounded.
  void onAppResumed() {
    if (!_pendingSync) return;
    _pendingSync = false;
    _triggerSync();
  }

  /// Every path that reports the network came back lands here, and that is
  /// the moment a socket part way through its backoff should stop waiting.
  void _nudgeSocket() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<SessionRepository>()) return;
    getIt<SessionRepository>().onNetworkRegained();
  }

  void _triggerSync() {
    _nudgeSocket();
    // Every network flip lands here, and the full progress and metadata sync
    // keeps the radio and CPU busy on a device nobody is looking at. Defer it
    // until the app is visible again, unless playback is active and progress
    // sync still matters.
    if (!_isForegroundOrPlaying()) {
      _pendingSync = true;
      return;
    }
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<SyncService>() ||
        !getIt.isRegistered<MediaServerClient>()) {
      return;
    }
    final syncService = getIt<SyncService>();
    final client = getIt<MediaServerClient>();
    final serverId = getIt.isRegistered<SessionRepository>()
        ? getIt<SessionRepository>().activeServerId
        : null;
    // Ratings push first, so the metadata refresh at the end of the chain
    // pulls back items that already carry them.
    final online = client is ConnectivityAwareMediaServerClient
        ? client.onlineClient
        : client;
    syncService
        .syncPendingRatings(client, serverId: serverId)
        .then((_) => syncService.syncPlaybackProgress(client))
        .then(
          (_) => syncService.syncQueuedProgress(
            serverId: serverId,
            serverAddress: online.baseUrl,
            transport: HttpUserDataTransport(baseUrl: () => online.baseUrl),
            tokenFor: (server, user) => _storedToken(server, user, online),
          ),
        )
        .then((_) => syncService.refreshMetadata(client))
        .then((_) => DownloadHousekeeping.runIfRegistered())
        .catchError((Object e) {
          debugPrint('[Sync] reconnect chain: $e');
          return 0;
        });
  }

  /// [userId]'s sign-in on [serverId] as stored on this device, so a profile's
  /// offline progress is sent as that profile. The signed-in profile's live
  /// token first, since a stored copy can be older.
  static String? _storedToken(
    String serverId,
    String userId,
    MediaServerClient online,
  ) {
    if (online.userId == userId) {
      final live = online.accessToken;
      if (live != null && live.isNotEmpty) return live;
    }
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<AuthenticationStore>()) return null;
    final token = getIt<AuthenticationStore>().getUser(serverId, userId)?.accessToken;
    return token == null || token.isEmpty ? null : token;
  }

  bool _isForegroundOrPlaying() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    // A null state means no lifecycle event has arrived yet. On desktop that
    // can last the whole run so it counts as foreground, while on Android it
    // marks a headless engine and counts as background.
    final backgrounded = lifecycle == AppLifecycleState.paused ||
        lifecycle == AppLifecycleState.hidden ||
        lifecycle == AppLifecycleState.detached ||
        (lifecycle == null && PlatformDetection.isAndroid);
    if (!backgrounded) return true;

    final getIt = GetIt.instance;
    return getIt.isRegistered<PlaybackManager>() &&
        getIt<PlaybackManager>().state.isPlaying;
  }

  Future<void> _checkServerReachability() => _inFlightProbe ??= _probeServer()
      .whenComplete(() => _inFlightProbe = null);

  Future<void> _probeServer() async {
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
    final client = GetIt.instance<MediaServerClient>();
    final wasReachable = _serverReachable;
    Object? failure;
    // A pooled connection the server already dropped fails exactly like a
    // server that went away, and sending the whole app to the downloads
    // catalog over one of those is worse than asking twice. The failure takes
    // the bad connection with it, so the second try needs no wait in front.
    for (var attempt = 0; attempt < _probeAttempts; attempt++) {
      try {
        await _pingDio.get('${client.baseUrl}/System/Ping');
        failure = null;
        break;
      } catch (e) {
        failure = e;
      }
    }
    _serverReachable = failure == null;
    if (!_serverReachable && wasReachable) {
      ServerLog.network(
        'Server marked unreachable, every probe failed',
        level: ServerLogLevel.warning,
        error: failure,
      );
    }
    if (_serverReachable) {
      if (!wasReachable) ServerLog.network('Server reachable again');
      _retryAttempt = 0;
      _retryTimer?.cancel();
      _retryTimer = null;
    } else if (_isOnline) {
      _scheduleRetry();
    }
    notifyListeners();
  }

  void _scheduleRetry() {
    _retryTimer?.cancel();
    final delay = _retryBase * (1 << _retryAttempt);
    _retryTimer = Timer(delay < _retryCap ? delay : _retryCap, () {
      _retryTimer = null;
      if (!_isOnline || _serverReachable) return;
      if (_retryAttempt < 6) _retryAttempt++;
      _checkServerReachability().then((_) {
        if (_serverReachable) _triggerSync();
      });
    });
  }

  /// Resolves true as soon as the device reports online, or false after
  /// [timeout]. Lets cold-boot startup wait out the Wi-Fi association window
  /// instead of committing to the offline fallback immediately.
  Future<bool> waitForOnline(Duration timeout) async {
    if (_isOnline && _initialCheckDone) return true;
    final completer = Completer<bool>();
    void onChange() {
      if (_isOnline && !completer.isCompleted) {
        completer.complete(true);
      }
    }

    addListener(onChange);
    final timer = Timer(timeout, () {
      if (!completer.isCompleted) completer.complete(_isOnline);
    });
    final result = await completer.future;
    timer.cancel();
    removeListener(onChange);
    return result;
  }

  Future<void> recheckNow() async {
    final results = await _connectivity.checkConnectivity();
    _isOnline = results.any((r) => r != ConnectivityResult.none);
    if (_isOnline) {
      await _checkServerReachability();
    } else {
      _retryTimer?.cancel();
      _serverReachable = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _tunnelSub?.cancel();
    _recheckDebounce?.cancel();
    _retryTimer?.cancel();
    super.dispose();
  }
}
