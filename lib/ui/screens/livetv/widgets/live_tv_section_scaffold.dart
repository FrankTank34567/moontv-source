import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../preference/user_preferences.dart';
import '../../../../util/system_motion.dart';
import '../../../navigation/live_tv_section_page.dart';
import '../../../navigation/panel_over_picture.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/ambient_backdrop.dart';
import '../../../widgets/focus/focus_glide.dart';
import '../../../widgets/focus/focus_lift.dart';
import '../../../widgets/focus/focus_theme.dart';
import '../../../widgets/mobile_bottom_nav_bar.dart';
import '../../../widgets/navigation_layout.dart';
import '../../../widgets/screen_back_button.dart';
import '../../../widgets/screen_header.dart';
import '../../../widgets/top_menu_surface.dart';
import '../overlay/live_overlay_constants.dart';

/// What sits behind a Live TV section screen.
///
/// Not a setting. It is decided by what the viewer is doing, which is the
/// whole of the ruling: opened over a playing channel the picture stays,
/// dimmed; opened from the home screen it gets the home screen's own blurred
/// artwork; with backdrops turned off it gets the theme's flat field, which is
/// exactly what these screens drew before.
enum LiveTvSectionGround {
  /// A player route is on the stack and is still painting underneath. The
  /// route is non-opaque (see `app_router.dart`) so the picture reaches the
  /// compositor, and the ground is a deep scrim over it.
  overVideo,

  /// Nothing playing, backdrops on: the home screen's blurred artwork.
  backdrop,

  /// Nothing playing, backdrops off: the theme's own background colour.
  flat,
}

/// The shell every Live TV section screen is drawn in: Recordings, Schedule,
/// the Recording Manager, Recording options, and Suggestions.
///
/// the owner, 2026-09-13: *"The recording manager and suggestions engine still look
/// markedly different than the rest of the interface, should it be glass with
/// whats currently playing behind it?"* They did, and the reason was that the
/// five screens each built their own `Scaffold` on
/// `AppColorScheme.background` with no layer behind it at all. On the
/// television that is flat black with grey cards on it: a settings page from
/// another product, sitting one button press away from a guide that is glass
/// over live video.
///
/// This is the one place that decision is now made. Each screen hands over a
/// title and a body; the header, the ground and the scrim are the same object
/// on all five, so they cannot drift apart again.
///
/// ### Legibility outranks the glass
///
/// The ground is a real scrim, at the opacities the live-playback overlay
/// settled on after the owner read white synopsis text over a bright saloon
/// scene (see [LiveOverlayConstants.trayScrimOpacity]). It is painted as a
/// [DecoratedBox] **with a child** inside a [Stack] that gives it tight
/// constraints, because the overlay's own ground painted nothing for its whole
/// life: a `Column` at the default [CrossAxisAlignment] hands its children
/// loose width constraints, and a childless `DecoratedBox` then takes the
/// smallest width it is allowed, which is zero. No overflow, no exception,
/// nothing in the log. `live_tv_section_ground_test.dart` asserts the ground's
/// SIZE first and its colour second for that reason.
///
/// ### Which appearance setting reaches this, and how
///
/// * **Theme** -- every colour is [AppColorScheme] / [ThemeRegistry], so a
///   theme change repaints the header, the ground and the rows.
/// * **Interface style / Glass Quality** -- the rows are `recordingSurface`,
///   which is `adaptiveGlass`, which reads `GlassCapability.glassLookActive`
///   and [GlassSettings.tier]. A [BackdropGroup] is added here whenever the
///   rows actually blur ([adaptiveGlassTier] is frost or liquid), so a list of
///   frosted rows costs one backdrop pass rather than one per row. That is
///   every theme on Apple TV, not only Glass: the rows are glass there under
///   Moonfin too, and the group used to be added under Glass alone.
/// * **UI scale** -- `_TvUiScale` / `DesktopUiScale` wrap the whole router in
///   `lib/app.dart`, above this widget, so it is inherited.
/// * **Text scale** -- nothing here is a fixed box around text; the rows size
///   to their content and use `scaledForText`.
/// * **Backdrop on / off** -- [UserPreferences.backdropEnabled] chooses
///   between [LiveTvSectionGround.backdrop] and [LiveTvSectionGround.flat],
///   and [UserPreferences.browsingBackgroundBlurAmount] sets its blur, the
///   same two preferences the home screen reads.
/// * **Reduce Transparency** -- [GlassSettings.reduceTransparency] drives the
///   ground to fully opaque. Nothing reads through, which is what the setting
///   asks for, and `glassPane` separately makes the rows near-opaque.
/// * **Increase Contrast** -- [GlassSettings.highContrast] deepens the ground
///   to the floor every dialog barrier takes ([AppTheme.modalBarrierColor]),
///   so the rows stand off whatever is behind them.
/// * **Reduce Motion** -- [systemReduceMotion] shortens the backdrop crossfade
///   to [LiveOverlayConstants.reduceMotionCrossfade] and is passed down to the
///   rows. A focused row still lifts, in one frame rather than over
///   [FocusTheme.animationDuration]: the setting asks for less movement, not
///   for the focus state to go missing, which is how every other lift in the
///   app reads it ([FocusTheme.durationFor]).
/// * **Card focus expansion** -- [UserPreferences.cardFocusExpansion], read
///   here and handed to the rows, so the Recording Manager's rows grow on
///   focus exactly when the home screen's cards do. With it off a row still
///   lights; it just does not grow.
/// * **Focus** -- lift and illumination, with the ring only when
///   [FocusTheme.showOutline] asks for one, in the viewer's own colour. Wide
///   rows lift through [LiveTvRowLift], which caps the growth so a row as
///   wide as the screen is never cut off at its edges.
class LiveTvSectionScaffold extends StatelessWidget {
  /// The scrim under everything. Keyed so a test can measure it.
  static const Key groundKey = Key('livetv-section-ground');

  /// The blurred artwork layer, present only on [LiveTvSectionGround.backdrop].
  static const Key backdropKey = Key('livetv-section-backdrop');

  /// The one leading gutter all five screens share, and the one the sibling
  /// search screen uses (`unified_search_action_screen.dart`). Off the
  /// television only: on the television the header's leading control is
  /// gone and the home bar stands above the title (see [build]).
  static const double leadingWidth = 68;

  /// The header's title row, under the home bar on the television.
  static const double titleRowHeight = ScreenHeader.titleRowHeight;

  final String title;
  final Widget body;

  /// Extra header controls, drawn in the app bar's trailing slot.
  final List<Widget>? actions;

  /// What the screen knows about the server by construction, handed to the
  /// main menu this shell hangs over every one of its screens. See
  /// [NavAvailabilityMemo]: neither can be narrowed by a cold memo, so a
  /// screen that IS the libraries list says so rather than waiting for a nav
  /// surface to have run.
  final bool knownHasLiveTv;
  final bool knownHasLibraries;

  /// Overrides what the shell decides for itself. Tests pass this; screens
  /// do not.
  @visibleForTesting
  final LiveTvSectionGround? ground;

  const LiveTvSectionScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.ground,
    this.knownHasLiveTv = false,
    this.knownHasLibraries = false,
  });

  /// The ruling, as one function, so it can be asserted without a navigator.
  static LiveTvSectionGround resolveGround({
    required bool playerActive,
    required bool backdropEnabled,
  }) {
    // CHANGED 2026-09-13, on the owner watching it happen: "the recordings options
    // and manager screen dont carry the blurred background that the search
    // screen was set to to keep the app unified", and a moment later, of the
    // options sheet, "its on options right now, black background".
    //
    // This used to answer overVideo whenever a player route was on the stack.
    // Two things are wrong with that and the second is decisive.
    //
    // First, overVideo paints no opaque floor, on purpose, because the point is
    // that the picture reads through. When the picture is NOT actually behind
    // it, that is not a dim panel, it is a scrim over nothing, and the screen
    // goes black. Search hit exactly this earlier today and opted out.
    //
    // Second, and this is the part that settles it: **the one screen that
    // genuinely wants the picture behind it does not use this shell.**
    // `live_tv_guide_screen.dart` contains no reference to
    // LiveTvSectionScaffold. Every screen that does use it is a management
    // surface: Recordings, Schedule, the Recording Manager, Suggestions and the
    // recording options. Nobody opens the options sheet in order to keep
    // watching the picture behind it.
    //
    // So the branch was serving no real case and costing the app-wide backdrop
    // the owner asked for: "whatever is on the homescreen as the blurred background
    // carries over to other screens until changed by context." A player being
    // somewhere on the route stack is not that change of context.
    //
    // `playerActive` is kept in the signature, and the enum value and its alpha
    // cases are kept, so the ruling can be revisited and the existing tests
    // that exercise those values still compile. Nothing reaches overVideo now.
    return backdropEnabled
        ? LiveTvSectionGround.backdrop
        : LiveTvSectionGround.flat;
  }

  /// Alpha at the top of the ground, 0..1.
  ///
  /// The numbers are the live overlay's, not new ones. Over moving video the
  /// panel gets the tray's ground (0.82 deepening to 0.92), which was measured
  /// against the worst case -- a white picture -- and leaves white text a
  /// contrast ratio of roughly 8:1 and 15:1. Over the blurred still backdrop
  /// the picture is already softened and does not move, so it gets the bar's
  /// 0.72 deepening to the tray's 0.82: still a real scrim, and enough of the
  /// artwork survives to be worth drawing.
  static double topAlpha(LiveTvSectionGround ground) {
    if (GlassSettings.reduceTransparency) return 1;
    return _contrasted(switch (ground) {
      LiveTvSectionGround.overVideo => LiveOverlayConstants.trayScrimOpacity,
      LiveTvSectionGround.backdrop => LiveOverlayConstants.stage2ScrimOpacity,
      LiveTvSectionGround.flat => 1,
    });
  }

  /// Increase Contrast raises a see-through ground to the floor every dialog
  /// barrier in the app takes, through the same recipe
  /// ([AppTheme.modalBarrierColor]); a ground already deeper than that keeps
  /// its own depth.
  static double _contrasted(double alpha) => AppTheme.modalBarrierColor(
    scrim: AppColorScheme.scrim.withValues(alpha: alpha),
  ).a;

  /// Alpha at the bottom of the ground, 0..1. Deeper than [topAlpha]: the
  /// bottom of one of these screens is where the longest lines of small print
  /// sit.
  static double bottomAlpha(LiveTvSectionGround ground) {
    if (GlassSettings.reduceTransparency) return 1;
    return _contrasted(switch (ground) {
      LiveTvSectionGround.overVideo =>
        LiveOverlayConstants.trayScrimBottomOpacity,
      LiveTvSectionGround.backdrop => LiveOverlayConstants.trayScrimOpacity,
      LiveTvSectionGround.flat => 1,
    });
  }

  /// The colour the ground is made of. The theme's own scrim where something
  /// shows through it, the theme's background where nothing does, so a light
  /// theme does not get a black slab.
  static Color groundColor(LiveTvSectionGround ground) =>
      ground == LiveTvSectionGround.flat
          ? AppColorScheme.background
          : AppColorScheme.scrim;

  static T? _maybe<T extends Object>() =>
      GetIt.instance.isRegistered<T>() ? GetIt.instance<T>() : null;

  static String? _currentPath(BuildContext context) {
    try {
      return GoRouterState.of(context).uri.path;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final prefs = _maybe<UserPreferences>();
    final backdropEnabled =
        prefs?.get(UserPreferences.backdropEnabled) ?? true;
    final blurAmount =
        (prefs?.get(UserPreferences.browsingBackgroundBlurAmount) ?? 10)
            .toDouble();
    final cardFocusExpansion =
        prefs?.get(UserPreferences.cardFocusExpansion) ?? true;
    final reduceMotion = systemReduceMotion(context);
    final docked = TopMenuSurface.docksOnThisDevice;

    // The route's answer, not the moment's. This used to ask
    // PlayerRouteObserver on every build, on the reasoning that a player
    // cannot start above a section screen. It can: Recordings, then a
    // recording's page, then Play puts the player ABOVE Recordings, and a
    // rebuild of Recordings under it (a list refresh) then read "a player is
    // up" for a route that was created with nothing playing. The route
    // settles it once when it is created (LiveTvSectionPage, b9a20b57b) and
    // keeps it; this reads that, so every build of the screen agrees with the
    // route it is drawn in.
    final resolved = ground ??
        resolveGround(
          playerActive: LiveTvSectionPage.overPlayerOf(context),
          backdropEnabled: backdropEnabled,
        );

    // Opened as a panel over a paused picture (a player host's top menu),
    // the panel's page paints the one scrim over the picture and this shell
    // paints no ground of its own: no floor, no artwork, no second scrim
    // (panel_over_picture.dart).
    final panel = PanelOverPicture.isPanel(context);

    final shell = Stack(
      fit: StackFit.expand,
      children: [
        // An opaque floor, on every ground EXCEPT over video -- there, the
        // point is that the picture reads through. It is what the home screen
        // paints as its Scaffold colour, and it is what stops the panel being
        // a transparent hole on the frame where there is no backdrop artwork
        // yet (a cold start straight into Live TV, or a viewer who has not
        // opened anything for the background service to have a picture of).
        if (!panel && resolved != LiveTvSectionGround.overVideo)
          ColoredBox(color: AppColorScheme.background),
        if (!panel && resolved == LiveTvSectionGround.backdrop)
          // The app's one backdrop, not a copy of it. the owner, 2026-09-13: "that
          // could be the unifier at first, whatever is on the homescreen as the
          // blurred background carries over to other screens until changed by
          // context." A private _Backdrop lived here and read the service's
          // screen-local `currentUrl`, which goes to null when a screen is
          // left, so walking home -> Recording Manager cut to black. The shared
          // widget reads the sticky `ambientUrl` instead and the picture
          // carries. Same service, same blur preference, one rule.
          KeyedSubtree(
            key: backdropKey,
            child: AmbientBackdrop(
              blurAmount: blurAmount,
              reduceMotion: reduceMotion,
            ),
          ),
        // The ground. A DecoratedBox WITH a child, in a Stack that constrains
        // it tightly: see the class comment for why that is spelled out.
        if (!panel)
          DecoratedBox(
            key: groundKey,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  groundColor(resolved).withValues(alpha: topAlpha(resolved)),
                  groundColor(resolved).withValues(alpha: bottomAlpha(resolved)),
                ],
              ),
            ),
            child: const SizedBox.expand(),
          ),
        // iPad, regular width: the labelled top tab bar or the sidebar over
        // the whole screen (HIG audit H3); the screen itself anywhere else.
        TabBarFrame(
          activeRoute: _currentPath(context),
          enabled: !panel,
          child: Scaffold(
          // Transparent, because the ground above is what paints. An opaque
          // Scaffold here would hide both the picture and the backdrop.
          backgroundColor: Colors.transparent,
          appBar: _header(context, docked: docked),
          // iPhone, compact width: Recordings and its section screens keep
          // the tab bar on screen, as every tab does. Never on a television
          // (no AdaptiveLayout) and never as a panel over a picture.
          bottomNavigationBar:
              !panel && NavigationLayout.usesLabelledTabBar(context)
              ? MobileBottomNavBar(
                  activeRoute: _currentPath(context),
                  labelled: true,
                )
              : null,
          body: SafeArea(child: body),
        ),
        ),
      ],
    );

    final scoped = LiveTvSectionStyle(
      ground: resolved,
      cardFocusExpansion: cardFocusExpansion,
      reduceMotion: reduceMotion,
      child: shell,
    );

    // THE MAIN MENU, AND IT IS FIXED HERE RATHER THAN ON EACH SCREEN.
    //
    // Every screen drawn in this shell -- Recordings, Schedule, the Recording
    // Manager, Recording options, Suggestions and the Libraries list -- has
    // the same two properties: the only control above its body is the single
    // back button, and there is no toolbar and no navbar to reach. An Up press
    // at the top of any of them is a dead end today.
    //
    // The sharpest case is `/libraries`, which is reachable ONLY from the top
    // menu: a viewer who arrives there and presses Up expecting the menu they
    // just came from gets silence. The argument is identical on the other
    // five, and six copies of the same three lines is six places for them to
    // drift, so the shell that already owns the header and the ground owns
    // this too. [TopMenuSurface] asks the traversal policy whether anything is
    // above the ring before it opens, so a screen whose body has rows above
    // rows keeps walking them exactly as it did.
    //
    // DOCKED ON THE TELEVISION. the owner, 2026-09-25: "the recording screen and
    // all of the show/movie library screens dont have the home bar pill at
    // the top, they have an exit arrow instead. they should have the home
    // bar, that should be the unified way to navigate the entire app." So on
    // the television the pill is not pulled down, it is drawn at rest by the
    // [TopMenuBar] in [_header], where the home screen draws its own, and the
    // back arrow it replaces is not drawn. Back on the remote still pops.
    final withMenu = TopMenuSurface(
      docked: docked,
      knownHasLiveTv: knownHasLiveTv,
      knownHasLibraries: knownHasLibraries,
      child: scoped,
    );

    // One traversal group round the whole screen, so every arrow press on
    // any of these screens goes through [LiveTvSectionTraversalPolicy]. See
    // that class for the crash it closes.
    final grouped = FocusTraversalGroup(
      policy: LiveTvSectionTraversalPolicy(),
      child: withMenu,
    );

    // Grouping only pays off when the rows draw real backdrop blurs; the
    // sheen and solid tiers never do. Asked of the tier the rows themselves
    // resolve (adaptiveGlassTier), not of the Glass theme: on Apple TV the
    // rows are frost under every theme, and under Moonfin each row was paying
    // for its own backdrop pass.
    final tier = adaptiveGlassTier();
    return tier == GlassTier.frost || tier == GlassTier.liquid
        ? BackdropGroup(child: grouped)
        : grouped;
  }

  /// The header: the title row, and on the television the home bar above it.
  ///
  /// Off the television it is the app bar these screens have always had.
  /// TIVO-DESIGN-PRINCIPLES.md §1: the one back control, in the one leading
  /// position, drawn the same as every other screen -- Settings and the
  /// search action screen reach for the same widget. Escape, the Apple TV
  /// Menu button and Android back are handled globally in app.dart; the
  /// button only adds a visible, focusable route to the same place.
  ///
  /// On the television there is no back control in the header at all. The
  /// home bar ([TopMenuBar]) is the one way to navigate at the top, the same
  /// pill in the same band as the home screen's, and the title sits under it
  /// on the section gutter so it lines up with the rows below. The Apple TV
  /// remote's Menu button still goes back one screen; what changed is the
  /// picture, not the remote.
  PreferredSizeWidget _header(BuildContext context, {required bool docked}) {
    if (!docked) {
      // No Back at a tab's own root on iPhone and iPad: Recordings reached
      // from its tab has nowhere to go back to (HIG audit H14). Always drawn
      // elsewhere, the television's undocked panels included.
      final atTabRoot = NavigationLayout.isTabRoot(context, _currentPath(context));
      return AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        leadingWidth: atTabRoot ? AppSpacing.spaceMd : leadingWidth,
        leading: atTabRoot
            ? const SizedBox.shrink()
            : const Padding(
                padding: EdgeInsets.only(left: AppSpacing.spaceMd),
                child: ScreenBackButton(),
              ),
        title: Text(title, style: ScreenHeader.titleStyle()),
        actions: actions,
      );
    }
    // The app's one screen header (UI consistency audit item 21): the same
    // band, title row, type and gutter as the guide, Search and the library
    // screens, so this shell no longer draws a header of its own.
    return PreferredSize(
      preferredSize: Size.fromHeight(ScreenHeader.heightFor(context)),
      child: ScreenHeader(title: title, trailing: actions ?? const <Widget>[]),
    );
  }
}

/// The traversal policy of every Live TV section screen: the app's own
/// reading-order policy, which waits for one frame when an arrow press
/// arrives at a screen that has been built but not yet laid out.
///
/// THE CRASH THIS CLOSES, reproduced 2026-09-24 in
/// `test/livetv/recordings_poster_traversal_test.dart`. The app's uploaded
/// reports carried, twice, from the Recordings screen:
///
///     Bad state: RenderBox was not laid out: RenderTransform
///       FocusNode.rect
///       DirectionalFocusTraversalPolicyMixin._findNextFocusInDirection
///       DirectionalFocusAction.invoke
///
/// A route that is built while an opaque route covers it is never laid out:
/// the overlay skips covered entries, the page's own ScaleTransition
/// included. That happens when the screen is pushed in the same frame as an
/// instant route above it. Until 2026-09-24 it also happened whenever the
/// router rebuilt its pages while a player was up, because the section page
/// changed type on `isPlayerActive` and so replaced the route; the page now
/// keeps one type and one route (`LiveTvSectionPage` in
/// `ui/navigation/live_tv_section_page.dart`). When the cover goes, focus
/// lands on the screen at once and its first layout waits for the next
/// frame. An arrow press in between asks every candidate for its rectangle
/// through an ancestor with no size, and throws; the press is lost and the
/// error goes to the report.
///
/// The posters on the show strips were taken out for this on 2026-09-20. They
/// were not the cause: the same press throws with the 16:9 stills, which is
/// how the test reproduces it.
///
/// So the policy looks before it measures. If the focused node or any
/// candidate in its scope sits under a box that has no size yet, the move is
/// held until the frame that lays the screen out, and made then; the press is
/// kept, not dropped. It waits once. A screen still unlaid after that frame
/// is covered, and a press there is let go rather than retried every frame.
///
/// THE SCROLL ON A PRESS IS THE GLIDE'S, NOT THE FRAMEWORK'S. the owner,
/// 2026-09-25: *"the scrolling of focus on all glass panels is jerky."* A
/// directional move in Flutter ends in [FocusTraversalPolicy.requestFocusCallback],
/// whose default requests focus and then calls `Scrollable.ensureVisible`
/// with `Duration.zero`: a row that is partly off screen is JUMPED into view
/// on the frame of the press, before the row itself has heard about the
/// focus. A frame later the row's own `FocusableWrapper` glided it to the
/// middle from the jumped position. Two scrolls for one press, the first a
/// snap. [glideRequestFocus] keeps the request and hands the reveal to
/// [FocusGlide], with the same keep-visible meaning the framework asked
/// for, so the row comes in on one continuous motion, and with
/// [LiveTvRowLift.paintRoom] around it so a row revealed at the list's edge
/// has room for its lift and shadow.
class LiveTvSectionTraversalPolicy extends ReadingOrderTraversalPolicy {
  LiveTvSectionTraversalPolicy({
    TraversalRequestFocusCallback? requestFocusCallback,
  }) : super(requestFocusCallback: requestFocusCallback ?? glideRequestFocus);

  /// Focus, then the glide. The signature is the framework's, so the policy
  /// receives exactly the alignment it would have given `ensureVisible`;
  /// only the motion differs. `duration` and `curve` are the framework's
  /// parameters for its own animation and have no meaning for a spring.
  static void glideRequestFocus(
    FocusNode node, {
    ScrollPositionAlignmentPolicy? alignmentPolicy,
    double? alignment,
    Duration? duration,
    Curve? curve,
  }) {
    node.requestFocus();
    final context = node.context;
    if (context == null) return;
    FocusGlide.reveal(
      context,
      alignment: alignment ?? 1.0,
      alignmentPolicy:
          alignmentPolicy ?? ScrollPositionAlignmentPolicy.explicit,
      margin: LiveTvRowLift.paintRoom,
    );
  }

  /// The nodes a move is already waiting on. Further presses before that
  /// frame are let go: the screen has not been drawn yet, so there is nothing
  /// on it the viewer could have been counting presses against. Static
  /// because a policy is immutable; one frame empties it.
  static final Set<FocusNode> _held = <FocusNode>{};

  @override
  bool inDirection(FocusNode currentNode, TraversalDirection direction) {
    final scope = currentNode.nearestScope;
    if (scope != null && !isLaidOut(currentNode, scope)) {
      return _holdForLayout(currentNode, direction);
    }
    return super.inDirection(currentNode, direction);
  }

  bool _holdForLayout(FocusNode node, TraversalDirection direction) {
    if (!_held.add(node)) return true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _held.remove(node);
      if (!node.hasPrimaryFocus || node.context == null) return;
      final scope = node.nearestScope;
      // Still not laid out after a frame: the screen is covered. Let the
      // press go rather than wait for ever.
      if (scope == null || !isLaidOut(node, scope)) return;
      inDirection(node, direction);
    });
    SchedulerBinding.instance.ensureVisualUpdate();
    return true;
  }

  /// Whether [node] and every traversal candidate in [scope] can be asked for
  /// its rectangle: attached, and with every box from it up to the root laid
  /// out at least once. A box laid out earlier and not since is fine; only a
  /// box that has never had a size throws.
  @visibleForTesting
  static bool isLaidOut(FocusNode node, FocusScopeNode scope) {
    final checked = <RenderObject>{};
    bool chainLaidOut(FocusNode n) {
      final context = n.context;
      if (context == null) return true;
      final object = context.findRenderObject();
      if (object == null || !object.attached) return false;
      RenderObject? r = object;
      while (r != null) {
        // Everything above a node already walked was found laid out.
        if (!checked.add(r)) return true;
        if (r is RenderBox && !r.hasSize) return false;
        if (r is RenderSliver && r.geometry == null) return false;
        r = r.parent;
      }
      return true;
    }

    if (!chainLaidOut(node)) return false;
    for (final candidate in scope.traversalDescendants) {
      if (!chainLaidOut(candidate)) return false;
    }
    return true;
  }
}

/// The lift of a row as wide as the screen, painted and capped.
///
/// The rows of these screens (the recording options, the Suggestions cards
/// and their buttons) run the full width between the 32 pt gutters. Grown by
/// the whole [FocusTheme.scale] a 1260 pt row gains about 63 pt each side and
/// is cut off by the edge of the screen. This grows it by [maxGrowth] each
/// side at most, the way the settings rows lift within their margin; the
/// illumination, and the ring when one is wanted, come from the
/// `FocusableWrapper` inside, which is told `disableScale: true`.
///
/// It follows the same settings as every other lift: none with Card Focus
/// Expansion off ([LiveTvSectionStyle.expandOnFocusOf]), in one frame under
/// Reduce Motion ([FocusTheme.durationFor]).
class LiveTvRowLift extends StatelessWidget {
  const LiveTvRowLift({
    super.key,
    required this.focusNode,
    required this.child,
    this.maxGrowth = rowLiftRoom,
  });

  /// How far a row may grow past each of its edges: well inside the 32 pt
  /// gutter, so the lifted row never meets the screen edge.
  static const double rowLiftRoom = 12;

  /// The room a lifted row PAINTS past its own box, on each side: the
  /// growth ([rowLiftRoom]) plus the shadow `FocusableWrapper` lays under a
  /// focused row ([FocusTheme.liftShadow]), which reaches its blur radius
  /// plus its spread past the box, shifted by its offset.
  ///
  /// the owner, 2026-09-25: *"The recording manager clips the screen when items
  /// lift to show selection."* Two things were cutting a lifted row. Across:
  /// the Recording Manager's rows took the full 1.10 lift and a 1260 pt row
  /// grew past the screen edge (fixed by putting them through this lift).
  /// Down: every one of these lists ended in a 24 pt margin, and the shadow
  /// under a focused row reaches about 36 pt below it, so the LAST row's
  /// shadow, and a point of its lift, were cut by the bottom of the list's
  /// own viewport. A list clips (Clip.hardEdge) and has to, because rows
  /// scrolled past its top would otherwise paint over the pinned notice and
  /// the header; so the answer is room inside the list, not Clip.none. This
  /// is that room, worked out from the shadow the theme actually draws
  /// rather than a number that goes stale when the shadow changes.
  static EdgeInsets get paintRoom {
    var left = 0.0, top = 0.0, right = 0.0, bottom = 0.0;
    for (final s in FocusTheme.liftShadow()) {
      final reach = s.blurRadius + s.spreadRadius;
      if (reach - s.offset.dx > left) left = reach - s.offset.dx;
      if (reach + s.offset.dx > right) right = reach + s.offset.dx;
      if (reach - s.offset.dy > top) top = reach - s.offset.dy;
      if (reach + s.offset.dy > bottom) bottom = reach + s.offset.dy;
    }
    return EdgeInsets.fromLTRB(
      (left + rowLiftRoom).ceilToDouble(),
      (top + rowLiftRoom).ceilToDouble(),
      (right + rowLiftRoom).ceilToDouble(),
      (bottom + rowLiftRoom).ceilToDouble(),
    );
  }

  /// What a list of these rows leaves after its last row, on top of its own
  /// bottom margin, so a focused last row is drawn whole: its lift and its
  /// shadow inside the viewport. 48 pt with the app's default shadow.
  static double get listEndRoom => paintRoom.bottom;

  /// The node whose focus lifts the row: the one its `FocusableWrapper` owns.
  final FocusNode focusNode;
  final double maxGrowth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: focusNode,
      child: child,
      builder: (context, child) {
        final lifted =
            focusNode.hasFocus && LiveTvSectionStyle.expandOnFocusOf(context);
        return TweenAnimationBuilder<double>(
          tween: Tween<double>(end: lifted ? 1.0 : 0.0),
          duration: FocusTheme.durationFor(context),
          curve: Curves.easeOut,
          child: child,
          builder: (context, t, child) => _RowLiftPaint(
            progress: t,
            maxGrowth: maxGrowth,
            child: child,
          ),
        );
      },
    );
  }
}

class _RowLiftPaint extends SingleChildRenderObjectWidget {
  const _RowLiftPaint({
    required this.progress,
    required this.maxGrowth,
    super.child,
  });

  final double progress;
  final double maxGrowth;

  @override
  RenderFocusLift createRenderObject(BuildContext context) => RenderFocusLift(
    progress: progress,
    maxScale: FocusTheme.scale,
    maxGrowth: maxGrowth,
  );

  @override
  void updateRenderObject(BuildContext context, RenderFocusLift renderObject) {
    renderObject
      ..progress = progress
      ..maxScale = FocusTheme.scale
      ..maxGrowth = maxGrowth;
  }
}

/// What the shell decided, handed down to the rows so they do not each read
/// the preference store and each reach a slightly different answer.
class LiveTvSectionStyle extends InheritedWidget {
  final LiveTvSectionGround ground;

  /// [UserPreferences.cardFocusExpansion]: whether a focused row grows.
  final bool cardFocusExpansion;

  /// The system's Reduce Motion, via [systemReduceMotion]. It makes a lift
  /// arrive in one frame and cuts the scrolls and fades; it does not take the
  /// lift away (see [expandOnFocus]).
  final bool reduceMotion;

  const LiveTvSectionStyle({
    super.key,
    required this.ground,
    required this.cardFocusExpansion,
    required this.reduceMotion,
    required super.child,
  });

  /// Whether a focused row in this section should grow.
  ///
  /// Card Focus Expansion alone decides it. Until 2026-09-24 Reduce Motion
  /// turned the lift off here as well, which left a focused row lit but
  /// flat under Reduce Motion while every other control in the app lifted in
  /// one frame; the controls read [FocusTheme.durationFor] for the timing.
  bool get expandOnFocus => cardFocusExpansion;

  static LiveTvSectionStyle? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LiveTvSectionStyle>();

  /// True when a focused row here should grow. Defaults to the app preference
  /// for a row built outside one of these screens (the tests pump rows bare).
  static bool expandOnFocusOf(BuildContext context) {
    final style = maybeOf(context);
    if (style != null) return style.expandOnFocus;
    final prefs = LiveTvSectionScaffold._maybe<UserPreferences>();
    return prefs?.get(UserPreferences.cardFocusExpansion) ?? true;
  }

  @override
  bool updateShouldNotify(LiveTvSectionStyle old) =>
      old.ground != ground ||
      old.cardFocusExpansion != cardFocusExpansion ||
      old.reduceMotion != reduceMotion;
}
