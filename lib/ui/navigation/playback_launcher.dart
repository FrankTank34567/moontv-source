import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:playback_core/playback_core.dart';

import '../../data/services/log_service.dart';
import 'destinations.dart';

typedef PlaybackStarter = Future<bool> Function(PlaybackLaunchSession? session);

Future<T> runPlaybackStart<T>(
  PlaybackLaunchSession? session,
  Future<T> Function() action,
) {
  return session == null ? action() : session.runIfActive(action);
}

/// Aborts a preparation whose launch is gone, the user backed out or another
/// launch took over. The session is the lifecycle a start belongs to, the
/// widget that happened to be tapped is not: on a phone the player forces
/// landscape as it opens, the covered screen rebuilds for the new orientation
/// and the tapped element is unmounted while the start it began is still
/// wanted. A null session is a start with no player route to lose, so there
/// is nothing to check.
void ensureLaunchStillWanted(PlaybackLaunchSession? session) {
  if (session != null && !session.isActive) {
    throw PlaybackStartupRecoveryAbortedException();
  }
}

PlaybackLaunchSession? _activeVideoLaunch;

/// Opens the appropriate player around [startPlayback]. Video routes paint
/// before the start callback runs; audio keeps its existing start-then-open
/// behavior because its compact player remains visible on the current page.
Future<bool> launchPlayerWhilePreparing(
  BuildContext context, {
  required PlaybackManager manager,
  required String destination,
  required PlaybackStarter startPlayback,
}) async {
  if (!context.mounted) return false;

  if (destination != Destinations.videoPlayer) {
    final started = await startPlayback(null);
    if (!started || !context.mounted) return false;
    await context.push(destination);
    return true;
  }

  if (_activeVideoLaunch != null) {
    // The slot is held until the holder's player route pops, which is the
    // guard against one press opening two players. It is refused ONLY while
    // that route is the one on screen. Two other shapes give the slot up:
    //
    //  * The route is gone. A location change (go/replace) removes the
    //    player route without completing its push future, so a launch whose
    //    route is already gone would otherwise hold the slot for the rest of
    //    the process and swallow every later play press.
    //
    //  * The route is covered. A top-menu screen opened over the film is a
    //    panel pushed OVER the player route (PanelOverPicture), and a live
    //    channel chosen in that panel pushes its own host over that: the film
    //    host retires but its route stays on the stack as a husk until it is
    //    revealed. the owner, 2026-11-02 22:59 local time: Starport One, then a live
    //    channel over it, then Home over the live picture, then an episode
    //    page; two Selects on its Play button logged nothing at all, because
    //    the husk's route was still present and this returned false in
    //    silence. A play press from a page that is itself above the player
    //    route is the viewer choosing something else to play; the host under
    //    it sees the second player route arrive and retires (its
    //    `_retireForTakeover`), exactly as it does for a live channel.
    final presence = _videoPlayerRoutePresence(context);
    if (presence == _RoutePresence.current) {
      _log(
        'Bringup: play refused, the player route is already up and on screen',
        level: LogLevel.warning,
      );
      return false;
    }
    final stale = _activeVideoLaunch!;
    _activeVideoLaunch = null;
    stale._cancelled = true;
    _log(
      presence == _RoutePresence.absent
          ? 'Bringup: a launch whose player route is gone gives up the slot'
          : 'Bringup: a launch whose player route is covered by another '
              'screen gives up the slot; the new play takes over',
    );
  }

  final session = PlaybackLaunchSession._();
  _activeVideoLaunch = session;

  Future<Object?> routeFuture;
  try {
    manager.beginPlaybackPreparation();
    // The queue still points at the previous item until preparation finishes.
    // Keep the temporary internal route from being redirected using stale data.
    manager.skipExternalRoutingOnce();
    routeFuture = context.push(Destinations.videoPlayer);
  } catch (_) {
    // Release the slot before touching the manager again. The cleanup below
    // goes through the same call that just threw, and a second throw here
    // would leave the slot claimed for the rest of the process.
    _activeVideoLaunch = null;
    manager.consumeSkipExternalRoutingOnce();
    manager.cancelPlaybackPreparation();
    rethrow;
  }

  unawaited(
    routeFuture.whenComplete(() {
      session._routeOpen = false;
      if (!session._startupFinished) {
        session._cancelled = true;
        manager.cancelPlaybackPreparation();
        // The slot is normally released in the finally below, but that only
        // runs once startPlayback settles. A start that hangs on an await
        // with no timeout never settles, and without this the slot survives
        // the user backing out and swallows every following play press. The
        // session is already cancelled here, so a hung pipeline that later
        // wakes throws at its next checkpoint rather than continuing.
        if (identical(_activeVideoLaunch, session)) {
          _activeVideoLaunch = null;
        }
      }
    }),
  );

  try {
    // Let the opaque black player and its loading treatment paint before any
    // item hydration, prompts, or source resolution continues.
    await WidgetsBinding.instance.endOfFrame;
    if (!session.isActive) return false;

    final started = await startPlayback(session);
    // A preparation that quietly gives up on the way to playItems still
    // reports success, and taking it at its word parks the player route on a
    // bringup that never leaves preparing. Nothing was asked to play, so the
    // phase is the ground truth.
    final startedNothing =
        started && manager.bringupState.phase == PlaybackBringupPhase.preparing;
    if (startedNothing) {
      GetIt.instance<LogService>().log(
        LogCategory.playback,
        'Bringup: start reported success without starting playback, '
        'closing the player',
        level: LogLevel.warning,
      );
    }
    if (!started || startedNothing || !session.isActive) {
      if (started && !startedNothing) {
        unawaited(manager.stop(userInitiated: true));
      }
      if (context.mounted) {
        _closePlayerRoute(context, session);
      }
      manager.cancelPlaybackPreparation();
      return false;
    }

    session._startupFinished = true;
    if (manager.playbackDeferredToExternalPlayer) {
      if (context.mounted) {
        _closePlayerRoute(context, session);
      }
      await routeFuture;
      if (!context.mounted) return false;
      routeFuture = context.push(Destinations.externalPlayer);
    }

    await routeFuture;
    return true;
  } on _PlaybackLaunchCanceledException {
    manager.cancelPlaybackPreparation();
    return false;
  } catch (_) {
    if (context.mounted) {
      _closePlayerRoute(context, session);
    }
    manager.cancelPlaybackPreparation();
    rethrow;
  } finally {
    session._cancelled = true;
    if (identical(_activeVideoLaunch, session)) {
      _activeVideoLaunch = null;
    }
  }
}

enum _RoutePresence { absent, covered, current }

/// Reads the router that owns [context] rather than the app-wide one, so the
/// answer describes the stack the launch actually pushed onto.
_RoutePresence _videoPlayerRoutePresence(BuildContext context) {
  try {
    final configuration = GoRouter.of(context).routerDelegate.currentConfiguration;
    if (!videoPlayerRouteIn(configuration)) return _RoutePresence.absent;
    return videoPlayerRouteOnTop(configuration)
        ? _RoutePresence.current
        : _RoutePresence.covered;
  } catch (_) {
    // Router not usable, so treat the slot as held and never steal on doubt.
    return _RoutePresence.current;
  }
}

/// One line in the app's log, which a diagnostic report carries. A refused
/// or taken-over play press used to leave no trace at all.
void _log(String message, {LogLevel level = LogLevel.info}) {
  if (!GetIt.instance.isRegistered<LogService>()) return;
  GetIt.instance<LogService>().log(LogCategory.playback, message, level: level);
}

/// Whether the video player route is the one on screen: the last match of
/// [configuration], descending into shell routes. False when a panel, a
/// detail page or another player host has been pushed over it.
bool videoPlayerRouteOnTop(RouteMatchList configuration) {
  RouteMatchBase? last(List<RouteMatchBase> matches) {
    if (matches.isEmpty) return null;
    final match = matches.last;
    if (match is ShellRouteMatch) return last(match.matches) ?? match;
    return match;
  }

  return last(configuration.matches)?.matchedLocation ==
      Destinations.videoPlayer;
}

/// Whether [configuration] still holds the video player route, pushed
/// (an `ImperativeRouteMatch`, whose `matchedLocation` is its inner match's)
/// or navigated to. The launcher asks it to tell a live launch from a dead
/// slot; the Apple TV film host asks it, from the router's own notification,
/// to learn that its route has been replaced under it (`go`, a deep link, a
/// Top Shelf tile) so it can end the film itself instead of trusting the
/// Navigator's teardown to reach its `dispose`.
bool videoPlayerRouteIn(RouteMatchList configuration) {
  bool present(List<RouteMatchBase> matches) {
    for (final match in matches) {
      if (match.matchedLocation == Destinations.videoPlayer) return true;
      if (match is ShellRouteMatch && present(match.matches)) return true;
    }
    return false;
  }

  return present(configuration.matches);
}

void _closePlayerRoute(BuildContext context, PlaybackLaunchSession session) {
  if (!context.mounted || !session._routeOpen) return;
  final sourceRoute = ModalRoute.of(context);
  if (sourceRoute != null && !sourceRoute.isCurrent) {
    Navigator.of(context).pop();
  }
}

class PlaybackLaunchSession {
  PlaybackLaunchSession._();

  bool _routeOpen = true;
  bool _startupFinished = false;
  bool _cancelled = false;

  bool get isActive =>
      identical(_activeVideoLaunch, this) && _routeOpen && !_cancelled;

  Future<T> runIfActive<T>(Future<T> Function() action) {
    if (!isActive) {
      throw const _PlaybackLaunchCanceledException();
    }
    return action();
  }
}

class _PlaybackLaunchCanceledException implements Exception {
  const _PlaybackLaunchCanceledException();
}
