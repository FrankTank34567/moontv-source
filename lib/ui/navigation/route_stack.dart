import 'package:go_router/go_router.dart';

/// Where the app is, read from the route STACK rather than the router's uri.
///
/// go_router keeps a `RouteMatchList`'s `uri` at the location that was last
/// `go`ne to. A `push` appends an `ImperativeRouteMatch` and leaves the uri
/// alone, so `currentConfiguration.uri.path` names the page at the BASE of
/// the stack, not the one on screen. Every film a viewer starts from an item
/// page is a push (`PlaybackLauncher` pushes `/player/video` over
/// `/item/:id`), and so is live television from the guide. Measured on the
/// Apple TV 2026-09-25: the MTV-NAV log said "push /player/video over
/// /item/(id)" while the test remote's /state said `path=/item/(id)`, and
/// lib/app.dart's `_isPlayerRoute()`, reading that uri, answered false for
/// the whole film. Its Back handler then popped the film on the same press
/// the host had spent taking the bar down (test/app/back_in_pushed_film_test.dart).
///
/// Anything that asks "which screen is on top" reads [topRouteLocation];
/// anything that asks "is a player showing" reads [playerRouteOnTop].
String topRouteLocation(RouteMatchList configuration) {
  if (configuration.isEmpty) return configuration.uri.path;
  return configuration.last.matchedLocation;
}

/// Every matched location on the stack, base first and top last, with shell
/// routes flattened to the pages inside them. For the test remote's /state
/// line and the log, so an unattended check can see a pushed film.
List<String> routeStackLocations(RouteMatchList configuration) {
  final out = <String>[];
  void walk(List<RouteMatchBase> matches) {
    for (final match in matches) {
      if (match is ShellRouteMatch) {
        walk(match.matches);
      } else {
        out.add(match.matchedLocation);
      }
    }
  }

  walk(configuration.matches);
  return out;
}

/// The player routes lib/app.dart stands aside on: the film, the live TV
/// picture, the other `/player/` screens and the game player. Literal paths
/// (`Destinations.videoPlayer`, `Destinations.liveTvPlayer`) so that
/// destinations.dart can import this file without a cycle.
bool isPlayerLocation(String location) =>
    location.startsWith('/player/') ||
    location == '/live-tv/player' ||
    location.startsWith('/game-player/');

/// True while a player route is the page on top of the stack, whether it got
/// there by `go` or by `push`.
bool playerRouteOnTop(RouteMatchList configuration) =>
    isPlayerLocation(topRouteLocation(configuration));

/// True while Home is the page on top of the stack. The home screen stays
/// mounted under everything pushed over it (an item page, a film), and
/// go_router leaves the uri on `/home` through those pushes, so the home
/// screen's own "am I showing" checks (theme music, the Start Watching
/// clock) read this rather than `currentConfiguration.uri.path`, which said
/// Home for the whole of a film pushed over it. Literal path
/// (`Destinations.home`) for the same import reason as [isPlayerLocation].
bool homeRouteOnTop(RouteMatchList configuration) {
  final top = topRouteLocation(configuration);
  return top == '/home' || top.startsWith('/home/');
}

/// Whether a remote "Play" (a Jellyfin Play command from another device, or
/// a SyncPlay queue) already has a player to play into, so it must not push
/// one. True while the film or audio player is the page on top, or while the
/// film host is anywhere on the stack: a second `/player/video` would be a
/// second film host over the first, both driving the one playback manager. The check it replaces read the base uri, which a
/// push leaves at the page underneath, so a remote Play during a film
/// started from an item page pushed another player.
bool mediaPlayerRouteHeld(RouteMatchList configuration) {
  final top = topRouteLocation(configuration);
  if (top == '/player/video' || top == '/player/audio') return true;
  return routeStackLocations(configuration).contains('/player/video');
}
