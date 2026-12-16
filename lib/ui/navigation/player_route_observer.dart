import 'package:flutter/widgets.dart';

import 'destinations.dart';

/// Tracks whether a full-screen player route is on the navigator stack.
///
/// Lifted out of `app_router.dart` so widgets can ask the question without
/// importing the router (which imports every screen in the app, including the
/// ones that would then be asking). `app_router.dart` re-exports it, so every
/// existing import site is unchanged.
///
/// This is the app's one answer to "is something playing behind me". The Live
/// TV section screens read it to decide what sits behind them
/// (`LiveTvSectionScaffold`), and the router reads it to decide whether their
/// page may be opaque: an opaque route stops the route below from painting at
/// all, which drops the video platform view out of the composition, so a
/// screen that wants the picture behind it has to be pushed non-opaque.
class PlayerRouteObserver extends NavigatorObserver {
  static final instance = PlayerRouteObserver();
  final ValueNotifier<bool> isPlayerActive = ValueNotifier<bool>(false);
  final List<Route<dynamic>> _playerRoutes = [];

  bool _isPlayer(Route<dynamic> route) => isPlayerRoute(route);

  /// Whether [route] is a full-screen player. Shared with the app-wide sound
  /// observer, which leaves a player's own coming and going to the player.
  static bool isPlayerRoute(Route<dynamic> route) {
    final name = route.settings.name;
    return name != null &&
        (name.startsWith('/player/') ||
         name.startsWith('/game-player/') ||
         name == '/live-tv/player' ||
         name == Destinations.audioPlayer ||
         name == Destinations.videoPlayer);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (_isPlayer(route)) {
      _playerRoutes.add(route);
      isPlayerActive.value = true;
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (_isPlayer(route)) {
      _playerRoutes.remove(route);
      isPlayerActive.value = _playerRoutes.isNotEmpty;
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (_isPlayer(route)) {
      _playerRoutes.remove(route);
      isPlayerActive.value = _playerRoutes.isNotEmpty;
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (oldRoute != null && _isPlayer(oldRoute)) {
      _playerRoutes.remove(oldRoute);
    }
    if (newRoute != null && _isPlayer(newRoute)) {
      _playerRoutes.add(newRoute);
    }
    isPlayerActive.value = _playerRoutes.isNotEmpty;
  }
}
