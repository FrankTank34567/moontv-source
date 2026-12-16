/// Follows a Top Shelf tile: plays it, as the profile whose shelf it is.
///
/// the owner, 2026-12-06: "None of the Apple TV top row shortcuts actually go to
/// the show they point to, the user just lands on the home page with that
/// show selected. They should go straight into playback".
///
/// WHAT A TILE DOES ([ShelfLink.parse]). Select and Play/Pause alike:
///  * a film or an episode part-watched (Continue Watching): its page opens
///    and it resumes where it stopped;
///  * the next episode (Up next), a new recording, a film not started: it
///    plays from the start (a film from its resume point when it has one);
///  * a show: its next episode, as Play on its Home card;
///  * a live airing, a game on now, CALM!: the channel is tuned;
///  * an alert: its details, never a stream.
/// These are the app's own entry points, so CALM!, live TV and resume
/// behave as when the same thing is started inside the app: the item page
/// with `autoPlay` ([Destinations.item], `playItemFromCard`) and the live
/// player by channel ([Destinations.liveTvChannel]).
///
/// BACK. The route is seated over Home ([seatDeepLink]) and the item page
/// stays under the player, so Back from playback is the show's page and
/// Back again is Home. Apple, Human Interface Guidelines, Remotes: "In
/// almost all cases, open the parent of the current screen when people
/// press the Back button. ... within an app, the parent is defined by the
/// app hierarchy, and isn't necessarily the previous screen."
/// https://developer.apple.com/design/human-interface-guidelines/remotes
/// A channel's parent is Home.
///
/// WHOSE IT IS. The app writes the shelf for whoever is watching, and each
/// link carries that profile (`userId`). A tile plays as that profile and
/// no other: the profile watching now plays it at once; anyone else's tile
/// opens its profile first by the household's own rules
/// ([openHouseholdProfile]: a PIN wherever the box asks one, never fewer),
/// so a Kids tile plays as Kids and a grown-up's tile is never opened
/// past its PIN. When that profile is not opened (Back on the PIN, a
/// profile the box no longer has), nothing plays and the viewer is told
/// why. A tile from a shelf written before the profile was carried plays
/// as the profile watching now, as every tile did before.
///
/// WHEN IT CANNOT PLAY. A tile whose thing is gone opens its page, which
/// says so and goes Home (`ItemDetailScreen._leaveMissingItem`); a server
/// that does not answer leaves the page up with what failed and Try Again.
/// A channel with no server to tune it from is Home with a plain message,
/// never Home without a word (the router sends an offline live link Home
/// by itself: `_isOfflineBlocked`).
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';

import '../../auth/repositories/session_repository.dart';
import '../../data/services/connectivity_service.dart';
import '../../data/services/household_profiles.dart';
import '../../data/services/topshelf_link.dart';
import '../screens/livetv/last_channel_behind_home.dart';
import '../screens/profiles/who_is_watching.dart';
import '../widgets/status_banner_pill.dart';
import 'app_router.dart';
import 'deep_link_navigator.dart';
import 'destinations.dart';

/// The plain words a tile that does not play leaves on screen.
// TODO(l10n): the shelf's words, with the picker's.
abstract final class ShelfLinkWords {
  static const cannotTune =
      "Moon TV can't reach the server right now, so that channel can't be "
      'tuned. Try again in a moment.';
  static const profileGone =
      "That tile is from a profile this Apple TV doesn't have any more, so "
      'nothing was played.';
  static String notThisProfile(String name) =>
      "That tile is $name's, so nothing was played. Choose $name in "
      "Who's watching to play it.";
}

/// How following a tile ended.
enum ShelfLinkOutcome {
  /// Seated as the profile watching now.
  seated,

  /// Its profile opened first; seated once Home is up as that profile.
  seatedAfterSwitch,

  /// A channel with no server to tune it from: Home, with a message.
  offline,

  /// Its profile was not opened (Back on the PIN, a failure): nothing.
  notThisProfile,

  /// Its profile is not one this box knows: nothing.
  profileGone,
}

/// The steps, with everything that touches the app passed in so a test can
/// follow a tile without one.
class ShelfLinkFollower {
  ShelfLinkFollower({
    required this.activeUserId,
    required this.loadProfiles,
    required this.openProfile,
    required this.canReachServer,
    required this.seat,
    required this.continueAs,
    required this.say,
    this.onFollowed,
  });

  /// The profile watching now.
  final String? Function() activeUserId;
  final Future<List<HouseholdProfile>> Function() loadProfiles;

  /// Opens a profile by the household's rules (PIN where asked).
  final Future<SwitchResult> Function(HouseholdProfile profile) openProfile;
  final bool Function() canReachServer;

  /// Seats a route over Home ([seatDeepLink]).
  final void Function(String route) seat;

  /// After [openProfile] said [result] (switched, or the sign-in screen):
  /// start again as [profile] and seat [link] over its Home.
  final void Function(ShelfLink link, HouseholdProfile profile, SwitchResult result)
      continueAs;
  final void Function(String message) say;

  /// A tile that plays is being followed as its own profile.
  final void Function()? onFollowed;

  Future<ShelfLinkOutcome> follow(ShelfLink link) async {
    if (link.kind == ShelfLinkKind.alert) {
      seat(link.route);
      return ShelfLinkOutcome.seated;
    }
    if (link.kind == ShelfLinkKind.tune && !canReachServer()) {
      logShelfLink('tile not tuned: server unreachable');
      seat(Destinations.home);
      say(ShelfLinkWords.cannotTune);
      return ShelfLinkOutcome.offline;
    }
    final owner = link.userId;
    final active = activeUserId();
    if (owner == null || (active != null && sameProfileId(owner, active))) {
      if (link.plays) onFollowed?.call();
      logShelfLink('tile seated kind=${link.kind.name} '
          'profile=${owner == null ? 'unnamed' : 'own'}');
      seat(link.route);
      return ShelfLinkOutcome.seated;
    }

    // Someone else's tile: their profile first, by the household's rules.
    List<HouseholdProfile> profiles;
    try {
      profiles = await loadProfiles();
    } catch (_) {
      profiles = const [];
    }
    HouseholdProfile? profile;
    for (final p in profiles) {
      if (sameProfileId(p.id, owner)) profile = p;
    }
    if (profile == null) {
      logShelfLink('tile not played: its profile is not known');
      say(ShelfLinkWords.profileGone);
      return ShelfLinkOutcome.profileGone;
    }
    // Said before the PIN pad can open: the launch picker must not come up
    // over it (WhoIsWatchingLaunch waits for Home, and a dialog is not a
    // page).
    if (link.plays) onFollowed?.call();
    // A sign-in that throws (the home out of reach in the middle of the
    // switch) is a profile not opened: said, never an unhandled error and a
    // tile that does nothing.
    SwitchResult result;
    try {
      result = await openProfile(profile);
    } catch (e) {
      logShelfLink('tile: opening its profile threw (${e.runtimeType})');
      result = SwitchResult.failed;
    }
    switch (result) {
      case SwitchResult.switched:
      case SwitchResult.needsSignInScreen:
        logShelfLink('tile opens its profile first '
            'kind=${profile.kind.name} result=${result.name}');
        continueAs(link, profile, result);
        return ShelfLinkOutcome.seatedAfterSwitch;
      case SwitchResult.wrongPin:
      case SwitchResult.failed:
        logShelfLink('tile not played: its profile was not '
            'opened (${result.name})');
        say(ShelfLinkWords.notThisProfile(profile.name));
        return ShelfLinkOutcome.notThisProfile;
    }
  }
}

/// The app's follower, on the real router, session and household.
ShelfLinkFollower appShelfLinkFollower() => ShelfLinkFollower(
  activeUserId: () => GetIt.instance.isRegistered<SessionRepository>()
      ? GetIt.instance<SessionRepository>().activeUserId
      : null,
  loadProfiles: () => HouseholdProfiles().load(),
  openProfile: (profile) async {
    final context = appRouter.routerDelegate.navigatorKey.currentContext;
    if (context == null || !context.mounted) return SwitchResult.failed;
    return openHouseholdProfile(
      context,
      source: HouseholdProfiles(),
      profile: profile,
    );
  },
  canReachServer: () => !GetIt.instance.isRegistered<ConnectivityService>() ||
      GetIt.instance<ConnectivityService>().canReachServer,
  seat: (route) => seatDeepLink(appRouter, route),
  continueAs: (link, profile, result) => seatWhenSignedInAs(
    profile.id,
    link.route,
    restart: () => appRouter.go(
      result == SwitchResult.switched
          ? '${Destinations.startup}?bootstrap=1'
          : '${Destinations.login}?serverId=${profile.serverId}'
                '&username=${Uri.encodeComponent(profile.name)}',
    ),
  ),
  say: _sayOnScreen,
  onFollowed: WhoIsWatchingLaunch.answeredByLink,
);

/// The message pill, once the screen the tile left the viewer on is built.
void _sayOnScreen(String message) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final context = appRouter.routerDelegate.navigatorKey.currentContext;
    if (context == null || !context.mounted) return;
    showMessagePill(context, message, hold: const Duration(seconds: 6));
  });
  WidgetsBinding.instance.scheduleFrame();
}

/// A Top Shelf tile's link, from [TopShelfService.startDeepLinkListener]:
/// held past a cold start's sign-in like any deep link ([whenDeepLinkReady]),
/// then followed ([ShelfLinkFollower]).
void followShelfLink(ShelfLink link) {
  // The viewer has chosen what to watch: no last channel behind Home at
  // this launch (it would only be wiped by the tile).
  if (link.kind != ShelfLinkKind.alert) {
    LastChannelBehindHome.noteLinkFollowed();
  }
  whenDeepLinkReady(
    () => unawaited(appShelfLinkFollower().follow(link)),
    userId: link.userId,
    serverId: link.serverId,
  );
}
