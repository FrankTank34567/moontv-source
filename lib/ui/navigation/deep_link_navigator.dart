import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../auth/models/user.dart';
import '../../auth/repositories/server_repository.dart';
import '../../auth/repositories/session_repository.dart';
import '../../auth/store/authentication_preferences.dart';
import '../../auth/store/authentication_store.dart';
import '../../util/mtv_probe.dart';
import '../../util/pin_code_util.dart';
import '../screens/home/recommended_home.dart' show ProfileKind, profileKindOf;
import 'app_router.dart';
import 'destinations.dart';
import 'route_stack.dart';

/// Opens a deep link (the test remote's /go, a Top Shelf tile, a launch)
/// with Home underneath it, so Back from it lands on Home.
///
/// A plain `go` to a top-level route left it alone on the stack: the round 5
/// TV proof (2026-10-24) went to CALM by /go and Back logged "pop
/// /live-tv/player back to null", an empty stack. Home itself, the startup
/// and sign-in screens and the server screen are gone to as before; anything
/// else is pushed over Home, the way the top menu seats its entries
/// (top_menu_drawer.dart).
void seatDeepLink(GoRouter router, String route) {
  final path = Uri.tryParse(route)?.path ?? route;
  if (!_seatsOverHome(path)) {
    router.go(route);
    return;
  }
  final top = topRouteLocation(router.routerDelegate.currentConfiguration);
  final homeOnly = top == Destinations.home &&
      router.routerDelegate.currentConfiguration.matches.length == 1;
  if (homeOnly) {
    unawaited(router.push(route));
    return;
  }
  router.go(Destinations.home);
  // After the go has been parsed and built: a push in the same turn would be
  // based on the stack the go is replacing.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(router.push(route));
  });
  WidgetsBinding.instance.scheduleFrame();
}

bool _seatsOverHome(String path) =>
    path != Destinations.home &&
    path != Destinations.startup &&
    path != Destinations.serverSelect &&
    path != Destinations.server &&
    !path.startsWith('${Destinations.server}/') &&
    !path.startsWith('/login') &&
    !path.startsWith('/setup');

/// Routes a launch or deep-link path, holding it back past the cold-start auth
/// window so the router's redirect doesn't swallow it. When the session is
/// already authenticated this navigates right away, the warm path from any
/// screen. Otherwise it waits for the first moment the app is authenticated and
/// settled on Home.
void navigateWhenReady(String route) {
  final query = Uri.tryParse(route)?.queryParameters;
  whenDeepLinkReady(
    () => seatDeepLink(appRouter, route),
    userId: query?['userId'],
    serverId: query?['serverId'],
  );
}

/// [navigateWhenReady]'s wait, for a caller that does more than seat a route
/// once the app is ready (a Top Shelf tile, which may first have to become
/// its own profile: `shelf_link_follower.dart`). [userId] and [serverId]
/// are the profile a link names, for the cold-start pin below.
void whenDeepLinkReady(
  void Function() action, {
  String? userId,
  String? serverId,
}) {
  if (_isAuthenticated()) {
    action();
    return;
  }

  var done = false;
  late final VoidCallback listener;
  void finish({required bool navigate}) {
    if (done) return;
    done = true;
    appRouter.routerDelegate.removeListener(listener);
    // Defer off the router-notification call stack. The listener fires
    // synchronously inside the startup navigation to Home (the delegate
    // notifies its listeners during go()), and navigating re-entrantly there
    // would fight go_router mid-transition. A post-frame hop lets Home settle.
    if (navigate) {
      WidgetsBinding.instance.addPostFrameCallback((_) => action());
    }
  }

  listener = () {
    if (deepLinkLandingIsReady(
      authenticated: _isAuthenticated(),
      path: _currentPath(),
    )) {
      finish(navigate: true);
    }
  };
  appRouter.routerDelegate.addListener(listener);

  // Detach only, never an early drop. This survives long PIN, login, and
  // server-select cold starts, and can't leak a listener if auth never lands.
  //
  // IT NO LONGER VANISHES WITHOUT TRACE. The symptom the owner can see is a Top
  // Shelf tile that opens the app and then does nothing, and until this line
  // existed a log could not tell that case apart from the tile never having
  // been delivered at all.
  Timer(const Duration(minutes: 5), () {
    if (done) return;
    mtvProbe(
      'MTV-LINK giving up on a held deep link after 5 min: '
      'authenticated=${_isAuthenticated()} path=${_currentPath()}',
    );
    finish(navigate: false);
  });

  // Cold start with a pinned user: establish that stored session directly so
  // the profile picker isn't needed. Best effort and non blocking, so any gate
  // or failure falls through to the picker path above, which is unchanged.
  unawaited(
    _pinUserIfRequested(
      userId,
      serverId,
      onPinned: () => finish(navigate: true),
    ),
  );
}

/// How long a Top Shelf tile whose profile was opened first waits to be
/// seated (review Low on 2fd08211b, 2026-12-06). The switch it waits for is
/// the one the tile itself started, which lands in seconds; held for
/// minutes, a later switch made by hand to that profile would open an old
/// tile's item over the Home the viewer asked for. A PIN that takes longer
/// than this lands on that profile's Home, without the tile's item.
const Duration shelfSeatHold = Duration(seconds: 30);

/// Seats [route] once the app has been through start-up or a sign-in screen
/// and is back, signed in as [userId]: a Top Shelf tile whose profile was
/// opened first (`shelf_link_follower.dart`). [restart] sends the app there
/// (`/startup?bootstrap=1` after a switch, the sign-in screen when the box
/// cannot open the profile alone); the route is seated over the Home that
/// follows, never over the old profile's. Held [shelfSeatHold] at most.
void seatWhenSignedInAs(
  String userId,
  String route, {
  required void Function() restart,
}) {
  holdShelfSeat(
    router: appRouter.routerDelegate,
    currentPath: _currentPath,
    activeUserId: _activeUserId,
    userId: userId,
    seat: () {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => seatDeepLink(appRouter, route));
      WidgetsBinding.instance.scheduleFrame();
    },
  );
  restart();
}

/// The waiting half of [seatWhenSignedInAs], on any [router]: [seat] runs
/// once, when the app has been through a sign-in screen and is back where a
/// link can be followed, signed in as [userId], and only within [hold];
/// after that the tile is let go and nothing is seated.
@visibleForTesting
void holdShelfSeat({
  required Listenable router,
  required String? Function() currentPath,
  required String? Function() activeUserId,
  required String userId,
  required void Function() seat,
  Duration hold = shelfSeatHold,
}) {
  var sawSignIn = false;
  var done = false;
  late final VoidCallback listener;
  Timer? giveUp;
  void finish({required bool seated}) {
    if (done) return;
    done = true;
    giveUp?.cancel();
    router.removeListener(listener);
    if (seated) seat();
  }

  listener = () {
    final path = currentPath();
    if (path != null && Destinations.preSignInRoutes.contains(path)) {
      sawSignIn = true;
      return;
    }
    if (!sawSignIn) return;
    final active = activeUserId();
    if (active == null || !sameProfileId(active, userId)) return;
    if (deepLinkLandingIsReady(authenticated: true, path: path)) {
      finish(seated: true);
    }
  };
  router.addListener(listener);
  giveUp = Timer(hold, () {
    if (done) return;
    mtvProbe(
      'MTV-LINK giving up on a shelf link held for its profile after '
      '${hold.inSeconds} s',
    );
    finish(seated: false);
  });
}

/// Whether two profile ids are the same profile: Jellyfin writes them with
/// and without dashes, in either case.
bool sameProfileId(String a, String b) =>
    a.replaceAll('-', '').toLowerCase() == b.replaceAll('-', '').toLowerCase();

/// Whether a held deep link can be followed from where the app is now.
///
/// WHAT WAS ESTABLISHED BEFORE THIS CHANGED, 2026-09-19. Every signed-in
/// entry point navigates to Home explicitly -- `startup_screen.dart:102` and
/// `:173`, `server_screen.dart:169` and `:186`,
/// `server_select_screen.dart:268`, `login_screen.dart:404` and `:533`,
/// `emby_connect_screen.dart:127`, `setup_wizard_screen.dart:118` -- and
/// go_router's delegate sets `currentConfiguration` before it notifies
/// (`delegate.dart:320`), so an ordinary cold start really does produce a
/// notification with `/home` on it and the old exact test really did fire.
/// Landing on `/server-select`, `/login` or `/server` therefore HOLDS a link
/// rather than losing it: the viewer signs in, the app goes Home, and the
/// tile opens. That much was not the defect.
///
/// The two ways a link still went nowhere:
///
///  * THE FIRST-RUN WIZARD. The top-level redirect sends every path except
///    `/setup` to `/setup` while the gate is open (`app_router.dart`), so
///    `/home` is unreachable until the wizard is done and the five minute
///    detach can run out while a viewer is still working through it
///    on a remote.
///  * A PIN THAT IS CANCELLED OR FORGOTTEN. `startup_screen.dart:150-169`
///    restores the session FIRST and asks for the PIN after, so
///    `activeUserId` is already set when the refusal branch and `onForgotPin`
///    both send the app to `/server-select`. That is a signed-in app parked
///    on a sign-in screen for as long as nobody touches it.
///
/// So the question is no longer "is this Home" but "is the app past the
/// screens it has to get past". This stays deliberately conservative about
/// those screens: a Top Shelf tile must never land a viewer past a PIN pad
/// or an unfinished sign-in, and nothing is worth showing before the setup
/// wizard has had its turn. Anywhere else the viewer is signed in and the
/// tile they pressed can be honoured, which is what makes the link survive a
/// landing screen that is not Home.
@visibleForTesting
bool deepLinkLandingIsReady({
  required bool authenticated,
  required String? path,
}) {
  if (!authenticated) return false;
  if (path == null) return false;
  if (Destinations.preSignInRoutes.contains(path)) return false;
  return path != Destinations.setup;
}

/// Cold-start user pin for a deep link that carried `userId`: establish that
/// stored session directly so automation doesn't need the profile picker.
/// Runs only while the app is still unauthenticated, and only after
/// StartupScreen has settled, since switching mid restore would interleave
/// with a second concurrent session setup. [onPinned] claims the shared
/// navigation once the session is live, so the picker path can't
/// double-navigate later.
Future<void> _pinUserIfRequested(
  String? userId,
  String? explicitServerId, {
  required void Function() onPinned,
}) async {
  if (userId == null || userId.isEmpty) return;

  // The same gates the picker applies before switching to a user: a link
  // must never silently bypass a PIN or an always-authenticate requirement.
  try {
    if (GetIt.instance<AuthenticationPreferences>().shouldAlwaysAuthenticate) {
      return;
    }
    if (PinCodeUtil(GetIt.instance<PreferenceStore>(), userId).isPinEnabled) {
      return;
    }
  } catch (_) {
    // Preferences unavailable, so don't pin and let the picker handle it.
    return;
  }

  if (!await _startupSettled()) return;
  if (_isAuthenticated()) return; // startup already gave us a session

  final session = GetIt.instance<SessionRepository>();
  if (session.state != SessionState.ready) {
    await session.stateStream
        .firstWhere((s) => s == SessionState.ready)
        .timeout(
          const Duration(seconds: 10),
          onTimeout: () => SessionState.ready,
        );
  }

  final serverId = _resolveServerIdForUser(userId, explicitServerId);
  // Unknown or ambiguous, so let the picker decide.
  if (serverId == null) return;

  // The household rule (household_profiles.dart, switchNeedsPin; security
  // review 2026-11-24, H1): from nobody, a profile with a password is
  // opened only with it, and a stored sign-in does not say whether there is
  // one. So a link opens only a kids' profile by itself (the age limit means
  // it opens nothing a child could not already see); anyone else waits for
  // the picker or the sign-in screen, which ask.
  final stored = _storedUser(serverId, userId);
  if (!deepLinkMayOpenProfile(stored)) {
    mtvProbe('MTV-LINK userId pin left to the picker: not a kids profile');
    return;
  }

  bool pinned = false;
  try {
    await GetIt.instance<ServerRepository>().loadStoredServers();
    pinned = await session.switchCurrentSession(
      serverId: serverId,
      userId: userId,
    );
  } catch (_) {
    pinned = false;
  }
  if (!pinned || !_isAuthenticated()) return;

  onPinned();
}

/// Polls until the app is no longer on the startup screen (StartupScreen's
/// own restore finished or it gave up and showed the picker), capped so a
/// stuck startup can't hold this forever. The picker fallback window still
/// applies.
Future<bool> _startupSettled() async {
  for (var i = 0; i < 60; i++) {
    if (_currentPath() != Destinations.startup) return true;
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  return _currentPath() != Destinations.startup;
}

/// Resolves which stored server [userId] belongs to. An explicit `serverId`
/// wins when it is a known server, otherwise the user must appear on exactly
/// one stored server. Never guess across several.
String? _resolveServerIdForUser(String userId, String? explicitServerId) {
  final authStore = GetIt.instance<AuthenticationStore>();
  if (explicitServerId != null &&
      authStore.getServer(explicitServerId) != null) {
    return explicitServerId;
  }
  final matches = authStore.getServers().where((server) =>
      authStore.getUsers(server.id).any((user) => user.id == userId)).toList();
  return matches.length == 1 ? matches.first.id : null;
}

User? _storedUser(String serverId, String userId) {
  for (final u in GetIt.instance<AuthenticationStore>().getUsers(serverId)) {
    if (u.id == userId) return u;
  }
  return null;
}

/// Whether a link's `userId` may open [user] with no one signed in and no
/// question asked: only an age-limited profile that is not an
/// administrator, which opens nothing a child could not already see.
/// Unknown, grown-up, guest and administrator profiles are left to the
/// picker and the sign-in screen, which ask for the password.
@visibleForTesting
bool deepLinkMayOpenProfile(User? user) =>
    user != null &&
    !user.isAdministrator &&
    profileKindOf(user) == ProfileKind.kids;

String? _activeUserId() => GetIt.instance.isRegistered<SessionRepository>()
    ? GetIt.instance<SessionRepository>().activeUserId
    : null;

bool _isAuthenticated() =>
    GetIt.instance.isRegistered<SessionRepository>() &&
    GetIt.instance<SessionRepository>().activeUserId != null;

/// The page on top of the stack, pushed pages included (route_stack.dart).
String? _currentPath() {
  try {
    return topRouteLocation(appRouter.routerDelegate.currentConfiguration);
  } catch (_) {
    return null;
  }
}
