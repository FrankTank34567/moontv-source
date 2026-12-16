import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import '../../ui/navigation/app_router.dart';
import '../../ui/navigation/destinations.dart';
import '../../ui/navigation/home_refresh_bus.dart';
import '../../ui/navigation/route_stack.dart';

import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/services/carplay_service.dart';
import '../../data/services/cast/cast_service.dart';
import '../../data/services/crash_report_service.dart';
import '../../data/services/home_widget_service.dart';
import '../../data/services/household_profiles.dart' show KidsChain;
import '../../data/services/landed_copy_service.dart';
import '../../data/services/live_landed_copy_world.dart';
import '../../data/services/topshelf_service.dart';
import '../../data/services/tv_channels_service.dart';
import '../../data/services/watch_next_service.dart';
import '../../demo/demo_mode.dart';
import '../../emergency_alerts/emergency_alert_service.dart';
import '../../house_sync/house_sync.dart';
import '../../data/services/voice_shortcuts_service.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../data/services/plugin_sync_service.dart';
import '../../data/services/remote_control_session.dart';
import '../../data/services/remote_play.dart';
import '../../data/services/remote_play_live.dart';
import '../../data/services/server_messages_service.dart';
import '../../data/services/socket_handler.dart';
import '../../di/modules/app_module.dart';
import '../../di/modules/playback_module.dart';
import '../../di/modules/server_module.dart';
import '../../playback/audio_handler.dart';
import '../../playback/headless_session_bootstrap.dart';
import '../../playback/last_playback_session_store.dart';
import '../../playback/media_browse_service.dart';
import '../../playback/tuner_requests.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../emergency_alerts/emergency_alert_outside_service.dart';
import '../../syncplay/syncplay_manager.dart';
import '../../ui/screens/home/recommended_home.dart'
    show ProfileKind, profileKindOf;
import '../models/server.dart';
import '../server_identity_check.dart';
import '../../util/mtv_probe.dart';
import '../../util/platform_detection.dart';
import '../store/authentication_preferences.dart';
import '../store/authentication_store.dart';
import '../store/credential_store.dart';
import '../models/user.dart';
import 'server_repository.dart';
import 'user_repository.dart';
import '../../playback/remote_playback_commands.dart';
import '../../data/services/unified_search_presence.dart';

enum SessionState { ready, restoring, switching }

class SessionRepository {
  static const Duration _initialLoginSyncWait = Duration(seconds: 3);

  final AuthenticationStore _authStore;
  final AuthenticationPreferences _authPrefs;
  final CredentialStore _credentialStore;
  final MediaServerClientFactory _clientFactory;
  final SocketHandler _socketHandler;
  final ServerRepository _serverRepository;
  final UserRepository _userRepository;
  final PluginSyncService _pluginSyncService;
  final _logger = Logger();

  String? _activeServerId;
  String? _activeUserId;
  SessionState _state = SessionState.ready;
  StreamSubscription<ServerWebSocketMessage>? _remoteCommandSubscription;
  StreamSubscription<ServerWebSocketMessage>? _pluginEventSubscription;
  StreamSubscription<ServerWebSocketMessage>? _landedCopySubscription;
  double _lastUnmutedVolume = 100;
  bool _remoteMuted = false;
  bool _hasCheckedWriteAccess = false;

  /// The socket's life over sign-in, sign-out and the background, and the
  /// capabilities after every open (remote_control_session.dart).
  late final RemoteControlSocket _remoteSocket = RemoteControlSocket(
    _socketHandler,
    stillNeeded: _shouldKeepSocketAlive,
    rule: _backgroundSocketRule,
    log: mtvProbe,
  );

  /// A remote Play of a channel or programme, and DisplayMessage
  /// (remote_play.dart). Built on first use: it reads the router and GetIt.
  RemotePlayHandler? _remotePlay;
  RemotePlayHandler get _remotePlayHandler =>
      _remotePlay ??= liveRemotePlayHandler(() {
        final serverId = _activeServerId;
        return serverId == null
            ? null
            : _clientFactory.getClientIfExists(serverId);
      });

  final _stateController = StreamController<SessionState>.broadcast();

  SessionRepository(
    this._authStore,
    this._authPrefs,
    this._credentialStore,
    this._clientFactory,
    this._socketHandler,
    this._serverRepository,
    this._userRepository,
    this._pluginSyncService,
  );

  String? get activeServerId => _activeServerId;
  String? get activeUserId => _activeUserId;

  // save or clear the auto login target based on the chosen behavior.
  Future<void> applyAutoLoginForBehavior(UserSelectBehavior behavior) async {
    if (behavior == UserSelectBehavior.currentUser) {
      final serverId = _activeServerId;
      final userId = _activeUserId;
      if (serverId != null && userId != null) {
        await _authPrefs.setAutoLogin(serverId, userId);
      }
    } else {
      await _authPrefs.clearAutoLogin();
    }
  }

  // true when the person using the app right now is the saved auto login user.
  bool get activeUserIsAutoLoginTarget =>
      _activeUserId != null &&
      _activeServerId != null &&
      _authPrefs.savedAutoLoginUserId == _activeUserId &&
      _authPrefs.savedAutoLoginServerId == _activeServerId;

  // the name of the saved auto-login user or null if none.
  String? autoLoginTargetDisplayName() {
    final serverId = _authPrefs.savedAutoLoginServerId;
    final userId = _authPrefs.savedAutoLoginUserId;
    if (serverId.isEmpty || userId.isEmpty) return null;
    return _authStore.getUser(serverId, userId)?.name;
  }

  SessionState get state => _state;
  Stream<SessionState> get stateStream => _stateController.stream;

  bool get hasCheckedWriteAccess => _hasCheckedWriteAccess;
  set hasCheckedWriteAccess(bool value) => _hasCheckedWriteAccess = value;

  Future<bool> restoreSession() async {
    _setState(SessionState.restoring);

    final behavior = _authPrefs.loginBehavior;
    String serverId;
    String userId;

    switch (behavior) {
      case UserSelectBehavior.disabled:
        _setState(SessionState.ready);
        return false;
      case UserSelectBehavior.lastUser:
        serverId = _authPrefs.savedLastServerId;
        userId = _authPrefs.savedLastUserId;
      case UserSelectBehavior.currentUser:
        serverId = _authPrefs.savedAutoLoginServerId;
        userId = _authPrefs.savedAutoLoginUserId;
    }

    if (serverId.isEmpty || userId.isEmpty) {
      _setState(SessionState.ready);
      return false;
    }

    try {
      return await switchCurrentSession(
        serverId: serverId,
        userId: userId,
        validateToken: true,
      );
    } catch (error) {
      // Secure storage refuses on a machine whose keychain the app cannot
      // reach, and an escape from here leaves the session mid switch forever,
      // which strands the startup screen waiting to become ready.
      _logger.w('Restoring the last session failed: $error');
      _setState(SessionState.ready);
      return false;
    }
  }

  /// False only when the server at [server]'s address answered with another
  /// server's Id. Learns the Id of a server saved before the check existed.
  Future<bool> _serverIdentityHolds(
    Server server,
    MediaServerClient client,
  ) async {
    Map<String, dynamic>? info;
    try {
      info = await client.systemApi.getPublicSystemInfo().timeout(
        const Duration(seconds: 4),
      );
    } catch (_) {
      return true;
    }
    switch (compareServerIdentity(server.serverIdentity, info)) {
      case ServerIdentityVerdict.same:
      case ServerIdentityVerdict.unknown:
        return true;
      case ServerIdentityVerdict.learned:
        try {
          await _serverRepository.updateServer(
            server.copyWith(serverIdentity: info['Id'].toString().trim()),
          );
        } catch (_) {}
        return true;
      case ServerIdentityVerdict.different:
        _logger.w(
          'The server at the saved address answered as a different server; '
          'the stored sign-in was not sent.',
        );
        return false;
    }
  }

  Future<bool> switchCurrentSession({
    required String serverId,
    required String userId,
    String? username,
    String? password,
    bool validateToken = false,
  }) async {
    // A household sign-in while the demo runs ends the demo first, so its
    // preference snapshot is put back before the household writes any.
    final ephemeral = _serverRepository.isEphemeral(serverId);
    if (!ephemeral && DemoMode.instance.isActive) {
      await DemoMode.instance.end();
    }
    _setState(SessionState.switching);
    _pluginSyncService.resetState();
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().clear();
    }

    final server = _serverRepository.getServer(serverId);
    if (server == null) {
      _logger.w('Server $serverId not found in stored servers');
      _setState(SessionState.ready);
      return false;
    }

    final users = _authStore.getUsers(serverId);
    final userIndex = users.indexWhere((u) => u.id == userId);
    if (userIndex < 0) {
      _logger.w('User $userId not found for server $serverId');
      _setState(SessionState.ready);
      return false;
    }
    final user = users[userIndex];

    // The store hydrates the token from the Keychain (audit S-1); the direct
    // read is the belt to its braces.
    final token = await _credentialStore.getToken(
      CredentialStore.profileKey(serverId, userId),
    );
    final accessToken = user.accessToken.isNotEmpty ? user.accessToken : token;

    if (accessToken == null || accessToken.isEmpty) {
      _logger.w(
        'No access token available for user $userId on server $serverId',
      );
      _setState(SessionState.ready);
      return false;
    }

    final client = _clientFactory.getClient(
      serverId: serverId,
      serverType: server.serverType,
      baseUrl: server.address,
    );

    // Plain http: is this still the server the token was issued by? Asked
    // with no token on the client, so nothing secret goes out first (security
    // review 2026-11-17, M3). This stops a different server at the saved
    // address (another network's 192.0.2.10, say) from receiving it; it
    // cannot stop someone who copies the Id on purpose.
    if (!ephemeral && server.isUnencrypted) {
      client.accessToken = null;
      if (!await _serverIdentityHolds(server, client)) {
        _setState(SessionState.ready);
        return false;
      }
    }

    client.accessToken = accessToken;
    client.userId = userId;

    // A stored token can be long dead, and everything past this point fires
    // authenticated requests in parallel. One rejected probe here keeps a dead
    // token to a single 401 instead of a burst that trips fail2ban jails.
    ServerUser? validatedUser;
    if (validateToken) {
      try {
        validatedUser = await client.usersApi.getCurrentUser();
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          _logger.w('Stored access token was rejected. Logging out.');
          // Point the teardown at this session so it removes the right
          // stored credentials.
          _activeServerId = serverId;
          _activeUserId = userId;
          await destroyCurrentSession(tokenKnownInvalid: true);
          appRouter.go(
            '${Destinations.login}?serverId=$serverId&username=${Uri.encodeComponent(user.name)}',
          );
          return false;
        }
        // Anything else is the server being unreachable, and startup still
        // has to reach the offline experience.
      } catch (_) {}
    }

    setActiveServerClient(client);
    // Once per sign-in and restore: whether this server has the household's
    // plugin. A plain Jellyfin says 404 and its features stay hidden; see
    // UnifiedSearchPresence. Not awaited: until it answers nothing changes.
    unawaited(UnifiedSearchPresence.refresh(client));
    resetUserScopedSingletons();
    setActiveStreamResolver(client);
    // A headless boot has no UI to serve, and car browse, playback, and
    // progress reporting all go over REST, so skip the socket there and let
    // onAppResumed connect it if the user opens the app later. The
    // capabilities follow every open (RemoteControlSocket).
    _remoteSocket.open(client, suspended: _isHeadlessAndroidBoot());
    _bindRemoteCommandHandling();
    _bindPluginEventHandling(client);
    _bindLandedCopyTidying(client);
    // HOUSE SYNC: this screen says it can sync, once the socket is open (a
    // server without the routes answers 404 and nothing is shown).
    unawaited(Future<void>.delayed(
      const Duration(seconds: 2),
      HouseSync.instance.hello,
    ));
    _refreshCarBrowseTree(signedIn: true);

    // "Came from Kids", carried through every switch whichever door made
    // it (security review 2026-11-24, H1; household_profiles.dart). Read
    // before the active profile changes; never throws.
    _noteKidsChain(
      toServerId: serverId,
      toUserId: userId,
      withPassword: password != null && password.isNotEmpty,
    );

    _activeServerId = serverId;
    _activeUserId = userId;

    _userRepository.setCurrentUser(user);
    // The demo's entry is never remembered: the next launch must not try to
    // restore a session whose server went with the demo.
    if (!ephemeral) {
      await _authPrefs.setLastServerId(serverId);
      await _authPrefs.setLastUserId(userId);
      // Remember WHO signed in on THIS server, so the server picker can show
      // it. Deliberately keyed per server: the global lastUserId above is
      // overwritten the moment anybody touches a different box.
      await _authPrefs.setUsernameForServer(serverId, username);
    }

    final shouldPrioritizeInitialSync = !_pluginSyncService
        .isSyncInitializedForServer(client, serverId: serverId);
    final Future<void> postLoginSyncFuture = _postLoginSync(
      client,
      user,
      serverId,
      username,
      password,
      preFetchedServerUser: validatedUser,
    ).catchError((_) {});

    if (shouldPrioritizeInitialSync) {
      // Give first-login server sync a short head start so Home can build
      // from synced preferences, without blocking startup indefinitely.
      await Future.any<void>([
        postLoginSyncFuture,
        Future<void>.delayed(_initialLoginSyncWait),
      ]);
    } else {
      unawaited(postLoginSyncFuture);
    }

    _setState(SessionState.ready);

    return true;
  }

  /// [KidsChain.noteSwitch] for a switch from the profile active now. Its
  /// kind is the signed-in user's when that is still the active profile (a
  /// sign-in has already made the new one current by now), otherwise the
  /// stored record's.
  void _noteKidsChain({
    required String toServerId,
    required String toUserId,
    required bool withPassword,
  }) {
    try {
      final fromServerId = _activeServerId;
      final fromUserId = _activeUserId;
      ProfileKind? fromKind;
      if (fromServerId != null && fromUserId != null) {
        String norm(String id) => id.replaceAll('-', '').toLowerCase();
        final current = _userRepository.currentUser;
        final from = current != null && norm(current.id) == norm(fromUserId)
            ? current
            : _authStore.getUser(fromServerId, fromUserId);
        fromKind = profileKindOf(from);
      }
      KidsChain.noteSwitch(
        fromServerId: fromServerId,
        fromUserId: fromUserId,
        fromKind: fromKind,
        toServerId: toServerId,
        toUserId: toUserId,
        withPassword: withPassword,
      );
    } catch (e) {
      _logger.w('The kids chain was not noted: ${e.runtimeType}');
    }
  }

  Future<void> _postLoginSync(
    MediaServerClient client,
    PrivateUser user,
    String serverId,
    String? username,
    String? password, {
    ServerUser? preFetchedServerUser,
  }) async {
    // Also said here, at sign-in, whether or not the socket is open yet; the
    // post that makes the session controllable is the one after each open.
    await _remoteSocket.reportCapabilities(client);

    // A server is signed in now, so crash reports from earlier runs can go;
    // but not to the demo's, which would swallow them.
    if (!_serverRepository.isEphemeral(serverId)) {
      try {
        unawaited(GetIt.instance<CrashReportService>().flushPending());
      } catch (_) {}
    }

    try {
      final serverUser =
          preFetchedServerUser ?? await client.usersApi.getCurrentUser();
      final isAdmin = serverUser.policy?.isAdministrator ?? false;
      final canDownload = serverUser.policy?.enableContentDownloading ?? false;
      final canManageSubtitles =
          serverUser.policy?.canFetchRemoteSubtitles ?? false;
      final canManageCollections =
          serverUser.policy?.enableCollectionManagement ?? false;
      // No policy in the answer: keep what is stored rather than guess.
      final canManageRecordings = serverUser.policy?.enableLiveTvManagement ??
          user.canManageRecordings;
      final maxParentalRating = serverUser.policy != null
          ? serverUser.policy!.maxParentalRating
          : user.maxParentalRating;

      if (isAdmin != user.isAdministrator ||
          canDownload != user.canDownload ||
          canManageSubtitles != user.canManageSubtitles ||
          canManageCollections != user.canManageCollections ||
          canManageRecordings != user.canManageRecordings ||
          maxParentalRating != user.maxParentalRating) {
        final updatedUser = user.copyWith(
          isAdministrator: isAdmin,
          canDownload: canDownload,
          canManageSubtitles: canManageSubtitles,
          canManageCollections: canManageCollections,
          canManageRecordings: canManageRecordings,
          maxParentalRating: () => maxParentalRating,
        );
        await _authStore.putUser(updatedUser);
        _userRepository.setCurrentUser(updatedUser);
      }

      // init language prefs if not already set
      if (serverUser.configuration != null) {
        GetIt.instance<UserPreferences>().initLanguagePrefs(
          serverUser.configuration!,
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        // This sync runs unawaited after the switch returns, so the viewer
        // may have moved to another user or server since. The teardown reads
        // the ACTIVE ids; only this sync's own session may be torn down (AP-7).
        if (_activeServerId != serverId || _activeUserId != user.id) {
          _logger.w('Stale session rejected its token; the active one stays.');
          return;
        }
        _logger.w('Access token expired or unauthorized. Logging out.');
        await destroyCurrentSession(tokenKnownInvalid: true);
        appRouter.go(
          '${Destinations.login}?serverId=$serverId&username=${Uri.encodeComponent(user.name)}',
        );
        return;
      }
    } catch (_) {}

    await _pluginSyncService.syncOnLogin(client, serverId: serverId);

    // Send the current notification prefs so the server plugin has the
    // defaults. This goes to your own server and nowhere else.
    if (PlatformDetection.isMobile) {
      try {
        await _pluginSyncService.pushNotificationPrefs(client);
      } catch (_) {}
    }

    final seerrAvailable = await _pluginSyncService.configureSeerr(
      client,
      username: username ?? user.name,
      password: password,
    );
    if (seerrAvailable) {
      homeRefreshBus.requestNowOrAfterNavigation();
    }
  }

  /// Called when the app moves to the background (lib/app.dart, on the
  /// phone and the Apple TV). The socket closes by [_backgroundSocketRule].
  void onAppBackgrounded() => _remoteSocket.backgrounded();

  /// Called when the app returns to the foreground. Reopens the socket if it
  /// was closed for the background; the server then sends a waiting remote
  /// command within 5 s (measured 2026-10-31).
  void onAppResumed() {
    _remoteSocket.resumed();
    unawaited(recheckToken().catchError((Object _) {}));
  }

  DateTime? _tokenCheckedAt;
  bool _tokenCheckRunning = false;

  /// How often, at most, a return to the front asks the server whether the
  /// sign-in still stands.
  static const Duration tokenRecheckEvery = Duration(minutes: 10);

  /// The clock [recheckToken] spaces its asks by; tests move it.
  @visibleForTesting
  DateTime Function() tokenCheckClock = DateTime.now;

  /// Tests only: a session in place without the whole sign-in.
  @visibleForTesting
  void debugSetActiveSession(String? serverId, String? userId) {
    _activeServerId = serverId;
    _activeUserId = userId;
  }

  /// A sign-in the server ended while the app was alive (the device removed,
  /// a password change, a token rotation) used to be silent: Home's rows
  /// went, the socket retried for ever, and nothing said sign in again
  /// (Fable review 2026-11-29, S-M1). On coming back to the front, at most
  /// every [tokenRecheckEvery], the server is asked once who this is. Only a
  /// 401 to that one question ends the session and opens the sign-in page;
  /// an unreachable server, a timeout or any other answer changes nothing.
  Future<void> recheckToken() async {
    final serverId = _activeServerId;
    final userId = _activeUserId;
    if (serverId == null || userId == null || _tokenCheckRunning) return;
    if (_state != SessionState.ready) return;
    if (_serverRepository.isEphemeral(serverId)) return;
    final now = tokenCheckClock();
    final last = _tokenCheckedAt;
    if (last != null && now.difference(last) < tokenRecheckEvery) return;
    final client = _clientFactory.getClientIfExists(serverId);
    if (client == null) return;
    _tokenCheckedAt = now;
    _tokenCheckRunning = true;
    try {
      await client.usersApi.getCurrentUser();
    } on DioException catch (e) {
      // Signed out or switched while asking: that answer is not ours.
      if (e.response?.statusCode == 401 &&
          _activeServerId == serverId &&
          _activeUserId == userId &&
          _state == SessionState.ready) {
        final name = _authStore.getUser(serverId, userId)?.name ?? '';
        _logger.w('Access token was rejected on return. Logging out.');
        await destroyCurrentSession(tokenKnownInvalid: true);
        appRouter.go(
          '${Destinations.login}?serverId=$serverId&username=${Uri.encodeComponent(name)}',
        );
      }
    } catch (_) {
      // Not an answer about the sign-in.
    } finally {
      _tokenCheckRunning = false;
    }
  }

  /// Called when the device regains a network, so a socket part way through
  /// its backoff reconnects now rather than at the end of the wait.
  void onNetworkRegained() => _remoteSocket.networkRegained();

  /// The Apple TV closes at once (a TV app in the background has no screen,
  /// and the server must see it as not open so it waits); the iPhone at once
  /// unless audio, SyncPlay or a cast needs it; Android after its grace.
  static BackgroundSocketRule _backgroundSocketRule() {
    if (PlatformDetection.isAppleTV) return BackgroundSocketRule.closeAtOnce;
    if (PlatformDetection.isIOS) {
      return BackgroundSocketRule.closeAtOnceUnlessNeeded;
    }
    return BackgroundSocketRule.closeAfterGraceUnlessNeeded;
  }

  /// True when this engine was booted without a UI, which on Android happens
  /// when Android Auto or media resumption binds the media browser service.
  /// Such an engine never receives an activity lifecycle event, so its state
  /// stays null or detached. Treat inactive as having a UI to avoid false
  /// positives.
  bool _isHeadlessAndroidBoot() {
    if (!PlatformDetection.isAndroid) return false;
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    return lifecycle == null || lifecycle == AppLifecycleState.detached;
  }

  /// Background audio still needs the socket for remote control and SyncPlay,
  /// and a joined group or a live cast session needs it too.
  bool _shouldKeepSocketAlive() {
    final getIt = GetIt.instance;
    if (getIt.isRegistered<PlaybackManager>() &&
        getIt<PlaybackManager>().state.isPlaying) {
      return true;
    }
    if (getIt.isRegistered<SyncPlayManager>() &&
        getIt<SyncPlayManager>().state.groupId != null) {
      return true;
    }
    if (getIt.isRegistered<CastService>() &&
        getIt<CastService>().activeKindNotifier.value != null) {
      return true;
    }
    return false;
  }

  /// [tokenKnownInvalid] is set when the server has already rejected the
  /// token. The push unregister and the logout both authenticate with it, so
  /// sending them would only add 401s to the burst that got us here.
  Future<void> destroyCurrentSession({bool tokenKnownInvalid = false}) async {
    final serverId = _activeServerId;
    final userId = _activeUserId;
    final wasDemo = _serverRepository.isEphemeral(serverId);

    _pluginSyncService.resetState();
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().clear();
    }

    if (serverId != null && !tokenKnownInvalid) {
      try {
        final client = _clientFactory.getClientIfExists(serverId);
        // Emergency alerts outside Moon TV: the home stops pushing to this
        // device (docs/EMERGENCY-ALERTS-API.md 7.4), while the sign-in
        // still works. At most a few seconds; never throws.
        await EmergencyAlertOutside.signingOut(client);
        await client?.authApi.logout();
      } catch (_) {}
    }

    _remoteCommandSubscription?.cancel();
    _remoteCommandSubscription = null;
    _pluginEventSubscription?.cancel();
    _pluginEventSubscription = null;
    _landedCopySubscription?.cancel();
    _landedCopySubscription = null;
    _remoteSocket.close();

    if (serverId != null) {
      if (userId != null) {
        // Both: the store drops the Keychain entry with the record, and the
        // direct delete covers a store built without credentials.
        await _credentialStore.deleteToken(
          CredentialStore.profileKey(serverId, userId),
        );
        await _authStore.removeUser(serverId, userId);
      }
      _clientFactory.removeClient(serverId);
      resetActiveStreamResolver();
    }

    await _authPrefs.setLastServerId('');
    await _authPrefs.setLastUserId('');
    if (_authPrefs.loginBehavior != UserSelectBehavior.currentUser) {
      await _authPrefs.clearAutoLogin();
    }

    _activeServerId = null;
    _activeUserId = null;
    _hasCheckedWriteAccess = false;
    _userRepository.setCurrentUser(null);
    // The Apple TV's Top Shelf is the signed-out profile's rows (titles and
    // artwork) until Home rewrites it for the next sign-in (review
    // 2026-11-07, finding 7): emptied with the sign-in, so the home screen
    // shows the app's own art meanwhile. Never throws; nothing off the
    // Apple TV.
    unawaited(TopShelfService().clear());
    // The iPhone and iPad Home Screen widgets hold this sign-in's snapshot
    // and its authorisation in the shared Keychain group. They go with the
    // sign-in, by every door (Fable review 2026-11-29, N-M4: the only clear
    // was in a method nothing called). Never throws; nothing off iOS.
    unawaited(HomeWidgetService().clear());
    _refreshCarBrowseTree(signedIn: false);
    _setState(SessionState.ready);
    // Signing the demo's profile out by any door (the profile menu included)
    // leaves the demo: the server stops and its writes are undone. When the
    // demo itself is what is signing out, this returns its own end.
    if (wasDemo) unawaited(DemoMode.instance.end());
  }

  // Keep car clients (Android Auto / CarPlay) in sync with sign-in changes:
  // drop cached browse data and make the car re-query its root. On sign-out
  // the persisted resumption queue is cleared too.
  void _refreshCarBrowseTree({required bool signedIn}) {
    try {
      GetIt.instance<HeadlessSessionBootstrap>().invalidate();
      GetIt.instance<MediaBrowseService>().clearCache();
      if (signedIn) {
        WatchNextService().schedulePeriodicRefresh();
        unawaited(TvChannelsService().publish());
      } else {
        unawaited(GetIt.instance<LastPlaybackSessionStore>().clear());
        WatchNextService().clear();
        WatchNextService().cancelPeriodicRefresh();
        TvChannelsService().clear();
        unawaited(VoiceShortcutsService().clear());
      }
      if (GetIt.instance.isRegistered<MoonfinAudioHandler>()) {
        GetIt.instance<MoonfinAudioHandler>().notifyChildrenChanged();
      }
      if (GetIt.instance.isRegistered<CarPlayService>()) {
        GetIt.instance<CarPlayService>().notifySignInChanged(signedIn: signedIn);
      }
    } catch (_) {}
  }

  void _setState(SessionState state) {
    _state = state;
    _stateController.add(state);
  }

  void _bindRemoteCommandHandling() {
    _remoteCommandSubscription?.cancel();
    _remoteCommandSubscription = _socketHandler.events.listen(
      (event) => unawaited(_handleRemoteCommand(event)),
    );
  }

  // Plugin events pushed over the session websocket (Emby transport) get
  // forwarded to the same dispatch the SSE stream uses.
  void _bindPluginEventHandling(MediaServerClient client) {
    _pluginEventSubscription?.cancel();
    _pluginEventSubscription = _socketHandler.events.listen((event) {
      if (event is! ServerEventMessage || event.type != 'MoonfinEvent') {
        return;
      }
      try {
        unawaited(
          _pluginSyncService
              .handleServerEvent(client, event.data)
              .catchError((_) {}),
        );
      } catch (_) {}
    });
  }

  /// A fulfilled want can land a second copy of an episode the house already
  /// holds. The library announces every id it gains over this same socket, so
  /// the tidy-up listens here; the decision and every refusal live in
  /// LandedCopyService, never in this file.
  void _bindLandedCopyTidying(MediaServerClient client) {
    _landedCopySubscription?.cancel();
    _landedCopySubscription = LandedCopyService(LiveLandedCopyWorld(client))
        .listenTo(_socketHandler.events);
  }

  Future<void> _handleRemoteCommand(ServerWebSocketMessage event) async {
    switch (event) {
      case PlayMessage():
        // A channel or a programme goes to the guide's tune route (a HomeKit
        // switch, round 10); anything else plays as any remote Play does.
        final outcome = await _remotePlayHandler.play(event);
        if (outcome == RemotePlayOutcome.notLive) {
          await _handlePlayMessage(event);
        }
      case PlaystateMessage():
        await _handlePlaystateMessage(event);
      case GeneralCommandMessage():
        await _handleGeneralCommandMessage(event);
      default:
        break;
    }
  }

  int? _parseIntArg(Map<String, String> args, String key) {
    final value = args[key];
    if (value == null) {
      return null;
    }
    return int.tryParse(value);
  }

  Future<void> _setLocalVolume(PlaybackManager manager, double volume) async {
    final backend = manager.backend;
    if (backend == null) {
      return;
    }
    await backend.setVolume(volume.clamp(0, 100));
  }

  double _normalizeVolume(String raw) {
    final parsed = double.tryParse(raw) ?? 100;
    if (parsed <= 1) {
      return (parsed * 100).clamp(0, 100).toDouble();
    }
    return parsed.clamp(0, 100).toDouble();
  }

  Future<void> _setRepeatMode(PlaybackManager manager, String mode) async {
    final target = switch (mode) {
      'repeatall' => RepeatMode.repeatAll,
      'repeatone' => RepeatMode.repeatOne,
      _ => RepeatMode.none,
    };

    var attempts = 0;
    while (manager.state.repeatMode != target && attempts < 3) {
      manager.toggleRepeat();
      attempts++;
    }
  }

  Future<void> _setShuffleMode(PlaybackManager manager, String mode) async {
    final wantsShuffle = mode.toLowerCase() == 'shuffle';
    if (manager.state.isShuffled != wantsShuffle) {
      manager.toggleShuffle();
    }
  }

  Duration? _durationFromTicks(int? ticks) {
    if (ticks == null || ticks <= 0) {
      return null;
    }
    return Duration(microseconds: ticks ~/ 10);
  }

  Future<void> _handlePlayMessage(PlayMessage message) async {
    final serverId = _activeServerId;
    if (serverId == null || message.itemIds.isEmpty) {
      return;
    }

    final client = _clientFactory.getClientIfExists(serverId);
    if (client == null) {
      return;
    }

    final loaded = await Future.wait(
      message.itemIds.map((itemId) async {
        try {
          final itemData = await client.itemsApi.getItem(itemId);
          return AggregatedItem(
            id: itemId,
            serverId: serverId,
            rawData: itemData,
          );
        } catch (_) {
          return null;
        }
      }),
    );
    final items = loaded.whereType<AggregatedItem>().toList(growable: false);

    if (items.isEmpty) {
      return;
    }

    final startIndex = message.startIndex.clamp(0, items.length - 1).toInt();
    final manager = GetIt.instance<PlaybackManager>();
    final command = message.playCommand.toLowerCase();

    switch (command) {
      case 'playnow':
        await _playRemoteItems(manager, items, startIndex, message);
        break;
      case 'playnext':
        for (final item in items.reversed) {
          manager.queueService.insertNext(item);
        }
        break;
      case 'playlast':
      case 'enqueue':
        manager.queueService.addItems(items);
        break;
      default:
        await _playRemoteItems(manager, items, startIndex, message);
        break;
    }
  }

  Future<void> _playRemoteItems(
    PlaybackManager manager,
    List<AggregatedItem> items,
    int startIndex,
    PlayMessage message,
  ) async {
    final item = items[startIndex];
    final isLiveTv = _isLiveTvItem(item);
    final allowDirect = isLiveTv
        ? remoteLiveTvAllowsDirect(GetIt.instance<UserPreferences>())
        : true;

    _ensurePlayerRouteForItem(item);
    await manager.playItems(
      items,
      startIndex: startIndex,
      startPosition:
          _durationFromTicks(message.startPositionTicks) ?? Duration.zero,
      audioStreamIndex: message.audioStreamIndex,
      subtitleStreamIndex: message.subtitleStreamIndex,
      mediaSourceId: message.mediaSourceId,
      enableDirectPlay: allowDirect,
      enableDirectStream: allowDirect,
      enableTranscoding: !isLiveTv || !allowDirect,
    );
  }

  bool _isLiveTvItem(AggregatedItem item) {
    final type = item.type;
    return type == 'TvChannel' ||
        type == 'LiveTvChannel' ||
        type == 'Program' ||
        item.rawData['ChannelId'] != null ||
        item.rawData['TimerId'] != null;
  }

  void _ensurePlayerRouteForItem(AggregatedItem item) {
    // The route stack, not the router's uri: a film started from an item
    // page is a push, which leaves the uri on /item/<id>, so the uri check
    // pushed a second player over the first on a remote Play during it (the
    // route-stack trap of c0c66bdfb, left for later at TODO-LOG L26305).
    if (mediaPlayerRouteHeld(appRouter.routerDelegate.currentConfiguration)) {
      return;
    }

    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';

    appRouter.push(
      isAudio ? Destinations.audioPlayer : Destinations.videoPlayer,
    );
  }

  Future<void> _handlePlaystateMessage(PlaystateMessage message) async {
    // The player on screen first (round 12): Stop leaves it the viewer's way,
    // tuner released; Pause and Unpause are the viewer's own pause.
    final hosted = RemotePlaybackCommands.parse(message.command);
    if (hosted != null && await RemotePlaybackCommands.dispatch(hosted)) return;
    final manager = GetIt.instance<PlaybackManager>();
    switch (message.command.toLowerCase()) {
      case 'playpause':
        manager.state.isPlaying ? await manager.pause() : await manager.resume();
      case 'pause':
        await manager.pause();
      case 'unpause':
      case 'play':
        await manager.resume();
      case 'stop':
        await manager.stop(userInitiated: false);
      case 'seek':
        final seek = _durationFromTicks(message.seekPositionTicks);
        if (seek != null) {
          await manager.seekTo(seek);
        }
      case 'nexttrack':
        await manager.next();
      case 'previoustrack':
        await manager.previous();
      default:
        break;
    }
  }

  Future<void> _handleGeneralCommandMessage(
    GeneralCommandMessage message,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    switch (message.name.toLowerCase()) {
      case 'displaymessage':
        // The home sends other Jellyfin apps an emergency alert's text as a
        // DisplayMessage and never Moon TV (it shows its own); should one
        // arrive anyway it is not shown twice.
        if (EmergencyAlertService.isAlertEcho(message.arguments['Header'])) {
          break;
        }
        // Over the screen for its TimeoutMs when the app is in front (the
        // Apple TV shows no system notification), the system notification
        // when it is not (remote_play_live.dart).
        _remotePlayHandler.displayMessage(message);
      case 'sendstring':
        final text = message.arguments['String'];
        // The home's emergency alerts nudge (`moontv-alerts:`) asks for the
        // alerts at once and goes nowhere else; anything else is a tuner
        // question as before.
        // HOUSE SYNC: the house's sync pushes (`moontv-housesync:`) go to
        // house sync and nowhere else (lib/house_sync/house_sync.dart).
        if (text != null &&
            !HouseSync.receivePush(text) &&
            !EmergencyAlertService.receiveNudge(text)) {
          TunerRequests.receive(text);
        }
      case 'setvolume':
        final raw = message.arguments['Volume'];
        if (raw != null) {
          final volume = _normalizeVolume(raw);
          await _setLocalVolume(manager, volume);
          if (volume > 0) {
            _lastUnmutedVolume = volume;
            _remoteMuted = false;
          } else {
            _remoteMuted = true;
          }
        }
      case 'mute':
        if (!_remoteMuted) {
          _remoteMuted = true;
          await _setLocalVolume(manager, 0);
        }
      case 'unmute':
        _remoteMuted = false;
        await _setLocalVolume(manager, _lastUnmutedVolume);
      case 'togglemute':
        _remoteMuted = !_remoteMuted;
        await _setLocalVolume(manager, _remoteMuted ? 0 : _lastUnmutedVolume);
      case 'setaudiostreamindex':
        final index = _parseIntArg(message.arguments, 'Index');
        if (index != null) {
          await manager.changeAudioTrack(index);
        }
      case 'setsubtitlestreamindex':
        final index = _parseIntArg(message.arguments, 'Index');
        if (index == null) {
          return;
        }
        if (index < 0) {
          await manager.disableSubtitles();
          return;
        }
        await manager.changeSubtitleTrack(index);
      case 'setrepeatmode':
        final mode = message.arguments['RepeatMode'];
        if (mode != null) {
          await _setRepeatMode(manager, mode.toLowerCase());
        }
      case 'setshufflequeue':
        final mode = message.arguments['ShuffleMode'];
        if (mode != null) {
          await _setShuffleMode(manager, mode);
        }
      default:
        break;
    }
  }

  void dispose() {
    _remoteCommandSubscription?.cancel();
    _pluginEventSubscription?.cancel();
    _landedCopySubscription?.cancel();
    _remoteSocket.dispose();
    _stateController.close();
  }
}

/// Whether a live channel started from another device (a remote Play) may
/// play as it is sent. On the Apple TV always, the same as its own live
/// players, which never read the setting (settings audit 2026-11-21: the
/// setting is not drawn there, so a remote Play must not depend on it).
/// Elsewhere the "Live TV" quality switch decides.
bool remoteLiveTvAllowsDirect(UserPreferences prefs) =>
    PlatformDetection.isAppleTV ||
    prefs.get(UserPreferences.liveTvDirectPlayEnabled);
