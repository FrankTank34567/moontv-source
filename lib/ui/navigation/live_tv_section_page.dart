import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/oled/oled_shift.dart';
import 'panel_over_picture.dart';
import 'player_route_observer.dart';

/// A Live TV section screen's page: Schedule, Recordings, the Recording
/// Manager and Suggestions, and the "Watch for this" screen, which is
/// drawn in the same shell and therefore needs the same coverage rule.
///
/// Opaque, except when a player route is already on the stack. An opaque route
/// stops the route below from painting at all, which drops the video platform
/// view out of the composition, so a screen that wants the picture behind it
/// has to be pushed non-opaque, the same thing the guide route does one
/// screen over, and for the same reason.
///
/// The screen itself does not have to be told: `LiveTvSectionScaffold` asks
/// [PlayerRouteObserver] the same question and paints the matching ground, so
/// pushing one of these from anywhere (the record sheet, the guide, the
/// Recordings pills, a voice shortcut) gets the right treatment with no flag
/// to pass and no call site to keep in step.
Page<void> liveTvSectionPage({
  required GoRouterState state,
  required Widget child,
}) {
  // Opened by a player host as a panel over its paused picture: the panel's
  // page, whose scrim is the one ground (panel_over_picture.dart).
  if (PanelOverPicture.requested(state.extra)) {
    return PanelOverPicturePage(
      key: state.pageKey,
      name: state.name ?? state.uri.path,
      child: child,
    );
  }
  return LiveTvSectionPage(
    key: state.pageKey,
    name: state.name ?? state.uri.path,
    child: child,
  );
}

/// ONE page type whatever is playing, so the route survives a player.
///
/// go_router calls a route's pageBuilder again every time its page list is
/// rebuilt, which is every push, pop or `go` anywhere in the stack. The
/// Navigator keeps the existing route only when the new page is the same
/// runtime type with the same key (`Page.canUpdate`). This used to answer
/// `isPlayerActive` by returning a `MaterialPage` or a `CustomTransitionPage`,
/// so any rebuild that happened while a player was up (the player opening a
/// cast member's page and coming back, a route removed under it) came back
/// with the other type and the Navigator threw the section route away and
/// built a new one under the player. Recordings lost its scroll position and
/// the ring, and the new copy was built covered, which is where the
/// unlaid-box arrow press that `LiveTvSectionTraversalPolicy` holds came from.
///
/// So the question is asked once, when the route is created, and kept by the
/// route for its whole life: over a player it is non-opaque and instant, as
/// before; otherwise it is the app's ordinary page with the theme's
/// transition. A rebuild hands the route a new page of the same type and key,
/// and the route stays.
class LiveTvSectionPage extends MaterialPage<void> {
  const LiveTvSectionPage({
    required super.child,
    super.key,
    super.name,
  });

  @override
  Route<void> createRoute(BuildContext context) => _LiveTvSectionRoute(
        page: this,
        overPlayer: PlayerRouteObserver.instance.isPlayerActive.value,
      );

  /// Whether the screen at [context] was put over a player: the answer its
  /// route settled when it was created, the same for every build of the
  /// screen for the route's whole life.
  ///
  /// Read from the route's opacity. A [LiveTvSectionPage] route is
  /// non-opaque exactly when it was created over a player ([createRoute]),
  /// and opacity is fixed for a route's life, so this is that decision. Any
  /// other route these screens are pushed in (the recording options, the
  /// libraries list) is opaque, and the picture cannot show through an opaque
  /// route whatever is playing under it, so for them the answer is no.
  ///
  /// What it replaces: asking [PlayerRouteObserver] on every build. A section
  /// screen is not always the top of the stack while a player is up. From
  /// Recordings the viewer can open a recording's page and play it, and the
  /// player then sits ABOVE Recordings; a rebuild of Recordings in that time
  /// (a list refresh) read "a player is up" and came out different from the
  /// route it is drawn in, which was created with nothing playing.
  ///
  /// Only the opacity aspect of the route is depended on, so a route pushed
  /// or popped above does not rebuild the screen. No route (a bare test
  /// tree) is no player.
  static bool overPlayerOf(BuildContext context) =>
      !(ModalRoute.opaqueOf(context) ?? true);
}

class _LiveTvSectionRoute extends PageRoute<void>
    with MaterialRouteTransitionMixin<void> {
  _LiveTvSectionRoute({required LiveTvSectionPage page, required this.overPlayer})
      : super(settings: page);

  /// Whether a player route was on the stack when this route was created.
  /// Fixed for the route's life: see [LiveTvSectionPage].
  final bool overPlayer;

  LiveTvSectionPage get _page => settings as LiveTvSectionPage;

  @override
  Widget buildContent(BuildContext context) => _page.child;

  @override
  bool get opaque => !overPlayer;

  @override
  Duration get transitionDuration =>
      overPlayer ? Duration.zero : super.transitionDuration;

  @override
  Duration get reverseTransitionDuration =>
      overPlayer ? Duration.zero : super.reverseTransitionDuration;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // The theme's transition, which moves every other page for OLED
    // protection, is not used here: the same, without it.
    if (overPlayer) return OledPage(child: child);
    return super.buildTransitions(
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }

  /// Over a player the route below is not moved as this one arrives, as it
  /// was not when this was a plain `CustomTransitionPage`.
  @override
  bool canTransitionFrom(TransitionRoute<dynamic> previousRoute) =>
      !overPlayer && super.canTransitionFrom(previousRoute);

  @override
  bool get maintainState => _page.maintainState;

  @override
  bool get fullscreenDialog => _page.fullscreenDialog;

  @override
  String get debugLabel => '${super.debugLabel}(${_page.name})';
}
