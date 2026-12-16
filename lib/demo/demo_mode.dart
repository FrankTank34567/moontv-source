import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/models/server.dart';
import '../auth/models/user.dart';
import '../auth/repositories/server_repository.dart';
import '../auth/repositories/session_repository.dart';
import '../auth/store/authentication_store.dart';
import '../data/services/media_server_client_factory.dart';
import '../data/services/row_data_source.dart';
import '../data/services/topshelf_service.dart';
import '../util/tv_image_cache_stub.dart'
    if (dart.library.io) '../util/tv_image_cache_io.dart';
import 'demo_catalogue.dart';
import 'demo_prefs_snapshot.dart';
import 'demo_server.dart';
import 'demo_words.dart';

/// How the demo signs its profile in and out. The app's is the ordinary
/// session ([SessionRepository]); tests hand in their own.
abstract class DemoSessionHost {
  Future<bool> signIn({
    required String serverId,
    required String userId,
    required String username,
  });

  /// Ends the session if it is the demo's.
  Future<void> signOutIfActive(String serverId);
}

class _AppSessionHost implements DemoSessionHost {
  const _AppSessionHost();

  @override
  Future<bool> signIn({
    required String serverId,
    required String userId,
    required String username,
  }) =>
      GetIt.instance<SessionRepository>().switchCurrentSession(
        serverId: serverId,
        userId: userId,
        username: username,
      );

  @override
  Future<void> signOutIfActive(String serverId) async {
    final getIt = GetIt.instance;
    if (getIt.isRegistered<PlaybackManager>()) {
      try {
        await getIt<PlaybackManager>().stop();
      } catch (_) {}
    }
    final session = getIt<SessionRepository>();
    if (session.activeServerId == serverId) {
      await session.destroyCurrentSession();
    }
  }
}

/// Demo mode, for App Review (the release notes): the real app
/// against a sample household served from inside the app, with Creative
/// Commons films that play from their publishers' sites.
///
/// THE RULES THIS CLASS KEEPS (`.spec/DEMO-MODE.md`):
/// - It is offered only where no household is stored ([isOffered]), and only
///   from the first sign-in screen. Nothing in a signed-in household session
///   starts it; a test scans lib/ for any other caller of [start].
/// - [start] is the only place a [DemoServer] is started.
/// - The demo's entry is never stored: the server list holds it in memory
///   ([ServerRepository.registerEphemeralServer]) and so does the profile
///   store ([AuthenticationStore.holdInMemory]), so no address, profile or
///   token reaches preferences or the Keychain.
/// - Everything else the demo writes to preferences is undone by [end],
///   from the snapshot taken at [start] ([DemoPrefsSnapshot]); a demo the app
///   was killed in is undone at the next launch. The image cache and the Top
///   Shelf are emptied too.
class DemoMode {
  DemoMode({
    DemoSessionHost? host,
    DemoAssetReader? read,
    Future<void> Function()? clearCaches,
  })  : _host = host ?? const _AppSessionHost(),
        _read = read ?? _readBundled,
        _clearCaches = clearCaches ?? _clearAppCaches;

  static DemoMode _instance = DemoMode();

  /// The app's demo. Tests may put their own in its place.
  static DemoMode get instance => _instance;
  @visibleForTesting
  static set instance(DemoMode value) => _instance = value;

  /// The id of the demo's (never stored) server entry.
  static const serverId = 'moon-tv-demo';

  final DemoSessionHost _host;
  final DemoAssetReader _read;
  final Future<void> Function() _clearCaches;

  /// True from the moment the demo is signed in until [end] has finished.
  final ValueNotifier<bool> active = ValueNotifier<bool>(false);

  DemoServer? _server;
  Future<void>? _ending;
  Future<bool>? _starting;

  bool get isActive => active.value;

  /// The running demo's films and credits; null outside the demo.
  DemoCatalogue? get catalogue => _server?.catalogue;

  /// What CarPlay and HomeView play for a demo item: its public address,
  /// never the loopback (DemoServer.carPlayStreamFor). Null outside the demo
  /// or for an item Apple's player cannot open.
  ({String url, Duration start, bool live})? carPlayStreamFor(String itemId) =>
      _server?.carPlayStreamFor(itemId);

  /// The running server, for tests.
  @visibleForTesting
  DemoServer? get debugServer => _server;

  /// "Try the demo" is offered on a device with no household stored, and
  /// never on the web build (no loopback server there).
  static bool isOffered({required List<Server> storedServers}) =>
      !kIsWeb && storedServers.isEmpty;

  static Future<Uint8List> _readBundled(String path) async {
    final data = await rootBundle.load('assets/demo/$path');
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }

  static Future<void> _clearAppCaches() async {
    RowDataSource.clearRecommendationCache();
    try {
      await TopShelfService().clear();
    } catch (_) {}
    try {
      await clearImageDiskCache();
    } catch (_) {}
  }

  /// Starts the demo: the loopback server, its never-stored entry, and a
  /// sign-in through the ordinary session. False, with nothing left behind,
  /// when a household is stored or anything fails.
  ///
  /// Called only by the "Try the demo" button on the first sign-in screen.
  Future<bool> start() {
    final running = _starting;
    if (running != null) return running;
    final attempt = _startNow().whenComplete(() => _starting = null);
    _starting = attempt;
    return attempt;
  }

  Future<bool> _startNow() async {
    if (_server != null) return true;
    final getIt = GetIt.instance;
    final serverRepo = getIt<ServerRepository>();
    final authStore = getIt<AuthenticationStore>();
    final factory = getIt<MediaServerClientFactory>();

    await serverRepo.loadStoredServers();
    if (!isOffered(storedServers: serverRepo.servers)) return false;

    final prefs = await SharedPreferences.getInstance();
    // A snapshot from a demo that never ended is put back first, so this
    // one starts from the household's own preferences, not the last demo's.
    await DemoPrefsSnapshot.restore(prefs);
    await DemoPrefsSnapshot.take(prefs);

    try {
      final catalogue = await DemoCatalogue.load(_read);
      final server = await DemoServer.start(
        catalogue: catalogue,
        onUnhandled: (what) => debugPrint('Demo: nothing answers $what'),
      );
      _server = server;

      authStore.holdInMemory(serverId);
      serverRepo.registerEphemeralServer(
        Server(
          id: serverId,
          name: DemoWords.homeName,
          address: server.baseUrl,
          version: DemoServer.serverVersion,
          serverType: ServerType.jellyfin,
          dateAdded: DateTime.now(),
        ),
      );

      final client = factory.getClient(
        serverId: serverId,
        serverType: ServerType.jellyfin,
        baseUrl: server.baseUrl,
      );
      final result =
          await client.authApi.authenticateByName(DemoServer.userName, '');
      final token = result['AccessToken'] as String;
      final userJson = (result['User'] as Map).cast<String, dynamic>();
      final userId = userJson['Id'] as String;
      final name = userJson['Name'] as String? ?? DemoServer.userName;
      client.accessToken = token;
      client.userId = userId;

      await authStore.putUser(
        PrivateUser(
          id: userId,
          name: name,
          serverId: serverId,
          accessToken: token,
          lastUsed: DateTime.now(),
          canManageRecordings: false,
        ),
      );

      active.value = true;
      final signedIn = await _host.signIn(
        serverId: serverId,
        userId: userId,
        username: name,
      );
      if (!signedIn) {
        await end();
        return false;
      }
      return true;
    } catch (e) {
      debugPrint('Demo: could not start: $e');
      active.value = true;
      await end();
      return false;
    }
  }

  /// Leaves the demo: signs its profile out, stops the server, forgets its
  /// entry, puts every preference back as it was before [start] and empties
  /// the caches the demo filled. Safe to call more than once, and from inside
  /// the session's own sign-out (which calls it for the demo's entry).
  Future<void> end() {
    final running = _ending;
    if (running != null) return running;
    if (_server == null && !active.value) return Future<void>.value();
    final done = Completer<void>();
    _ending = done.future;
    unawaited(() async {
      try {
        await _endNow();
      } finally {
        _ending = null;
        done.complete();
      }
    }());
    return done.future;
  }

  Future<void> _endNow() async {
    try {
      await _host.signOutIfActive(serverId);
    } catch (_) {}

    final getIt = GetIt.instance;
    if (getIt.isRegistered<ServerRepository>()) {
      getIt<ServerRepository>().forgetEphemeralServer(serverId);
    }
    if (getIt.isRegistered<AuthenticationStore>()) {
      getIt<AuthenticationStore>().forgetInMemory(serverId);
    }

    final server = _server;
    _server = null;
    try {
      await server?.stop();
    } catch (_) {}

    try {
      final prefs = await SharedPreferences.getInstance();
      await DemoPrefsSnapshot.restore(prefs);
    } catch (_) {}

    try {
      await _clearCaches();
    } catch (_) {}

    active.value = false;
  }
}
