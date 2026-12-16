import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../navigation/destinations.dart';
import '../../../navigation/nav_entries.dart';
import '../../../../preference/seerr_preferences.dart';
import '../../../widgets/expandable_icon_button.dart';
import '../../../widgets/nav_pill_metrics.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../../widgets/seerr_icons.dart';
import '../../../../util/system_motion.dart';
import '../../livetv/overlay/live_overlay_constants.dart';
import '../../livetv/overlay/pause_hint.dart';
import 'top_menu_controller.dart';
import '../../../../util/focus/named_focus_node.dart';

/// What choosing an entry from the top menu does to the navigation stack.
///
/// **`go` HOME first, then `push`, and both halves are load bearing.**
///
/// The `go`: `context.navigateTopLevel` -- what all three shipped nav surfaces
/// call -- is `router.push` (`destinations.dart:33`). Pushing a destination
/// from over a player leaves the film RUNNING, invisible, holding a stream,
/// and on the live host holding a tuner; the comment at `destinations.dart:50`
/// is already worried about exactly that for the guide path. `go` replaces the
/// stack, so the player route is unmounted and disposed and its stream and
/// tuner go with it, which is also what a viewer means by "main menu": you
/// have left the film.
///
/// The `push`, and why it is not a flat `go` to the destination: `/search`,
/// `/settings`, `/live-tv` and `/libraries` are all TOP-LEVEL routes in
/// `app_router.dart`, so `go('/search')` leaves a stack one entry deep. On
/// Apple TV a Back press with nothing to pop is handed to tvOS (`app.dart`,
/// `interceptsBackAtRoot`), which takes the viewer to the Apple TV Home
/// Screen: out of the app. A viewer who chose Search from a film and pressed
/// Back once would have lost the app. So every entry seats home underneath
/// itself, which is also what the toolbar does when the same entry is chosen
/// from the home screen, and Back from any main-menu destination lands on home
/// both ways.
///
/// [pushes] is a list for one entry. the owner, 2026-09-07: *"the interface should
/// go home-livetv-guide, so back always goes to Live TV"*. The guide pushes
/// Live TV first and itself second. Nothing else needs more than one.
///
/// **FROM A PLAYER, SINCE 2026-09-26, THE PLAN IS A PANEL, NOT A WAY OUT.**
/// the owner: *"the DVR screen should pop up over the paused video so the UI
/// remains unified as different menus come and go"*, for every entry. The
/// hosts no longer `go` home and push [pushes]: they pause the picture and
/// push the plan's last page (Home for Home) as a panel over it
/// (`PanelOverPicture`, .spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md), and
/// Back closes the panel and plays again. The `go` above is what is left for
/// the entries that are something else to play (Live TV from a film) and for
/// a live host with nothing under it. The difference between the guide and
/// everything else is deliberate: on the live host the guide stays in the
/// host and the channel keeps PLAYING behind it ([topMenuStaysInHost]),
/// because choosing a channel is the guide's job and seeing the picture
/// matters there; every other entry PAUSES the picture. Do not "fix" one to
/// match the other.
@immutable
class TopMenuNavigation {
  const TopMenuNavigation(this.pushes);

  /// The stack ABOVE home, bottom first. Empty for home itself.
  final List<String> pushes;

  /// What the host calls `go` with, always. Named so a test can say it.
  static const String goTo = Destinations.home;

  @override
  bool operator ==(Object other) =>
      other is TopMenuNavigation &&
      other.pushes.length == pushes.length &&
      [for (var i = 0; i < pushes.length; i++) other.pushes[i] == pushes[i]]
          .every((same) => same);

  @override
  int get hashCode => Object.hashAll(pushes);

  @override
  String toString() => 'TopMenuNavigation(home, then ${pushes.join(' > ')})';
}

/// Where choosing [entry] from the top menu goes, or null for an entry that
/// has no over-player destination and therefore must not be drawn here.
///
/// **Why some entries are missing, and it is deliberate.** Shuffle opens an
/// overlay, SyncPlay pushes a page of its own and Server Messages opens a
/// panel -- three actions that belong to a nav surface that does not exist
/// over a player. the owner's rule is that a control that does nothing, or appears
/// when it cannot work, is worse than no control, so they are not drawn rather
/// than drawn dead.
///
/// **Libraries is present, and it was the one the owner named.** The shipped nav
/// surfaces reach a library through a dropdown, a fan-out or a sheet, none of
/// which is a route, which is why an earlier draft of this table left it out.
/// the owner, 2026-09-18: libraries must be in the menu and selectable. So there is
/// now a `/libraries` route (`LibrariesScreen`) that lists them as rows, and
/// this entry goes there like every other entry goes somewhere: the film ends,
/// the list comes up, and choosing a row pushes that library.
TopMenuNavigation? topMenuNavigationFor(NavEntry entry) => switch (entry) {
      NavEntry.home => const TopMenuNavigation([]),
      NavEntry.search => const TopMenuNavigation([Destinations.search]),
      NavEntry.genres => const TopMenuNavigation([Destinations.allGenres]),
      NavEntry.favorites =>
        const TopMenuNavigation([Destinations.allFavorites]),
      NavEntry.liveTv => const TopMenuNavigation([Destinations.liveTv]),
      NavEntry.liveTvRecordings =>
        const TopMenuNavigation([Destinations.liveTvRecordings]),
      NavEntry.liveTvGuide => const TopMenuNavigation([
          Destinations.liveTv,
          Destinations.liveTvGuide,
        ]),
      NavEntry.folders => const TopMenuNavigation([Destinations.folderView]),
      NavEntry.seerr => const TopMenuNavigation([Destinations.seerrDiscover]),
      NavEntry.libraries => const TopMenuNavigation([Destinations.libraries]),
      NavEntry.settings => const TopMenuNavigation([Destinations.settings]),
      NavEntry.shuffle || NavEntry.syncPlay || NavEntry.serverMessages => null,
    };

/// Whether choosing [entry] must be answered BY THE HOST UNDERNEATH, in place,
/// instead of by leaving through [topMenuNavigationFor].
///
/// **The rule, which is wider than the one entry that forced it.** The drawer
/// was built on a single instruction (the owner, when it was written): choosing any
/// entry while something is playing STOPS the playback and navigates, rather
/// than pushing a screen over a film that keeps running and holds a stream or
/// a tuner. That is right for Search, Libraries, DVR and Home, and it is
/// exactly wrong wherever the host ALREADY HAS the same destination as
/// something it draws over its own picture: tearing the host down to reach a
/// copy of what it was about to show leaves that copy nothing to show. So:
/// **an entry prefers the host's own equivalent when the host has one, and
/// navigates only when it does not.**
///
/// **The one entry that has one today, and the survey behind that.** Checked
/// on all three hosts, 2026-09-19:
///
///  * The unified live host (`appletv_livetv_overlay_host_screen.dart`) draws
///    the guide over its own picture -- `_openGuide` sets `_inGuide` and hides
///    the overlay stage, the stream and the tuner stay up, and the guide reads
///    [UserPreferences.liveTvGuideVideoMode] to decide where the channel keeps
///    playing. That is the mechanism the Guide entry was bypassing, and it is
///    the same one the BOTTOM drawer's Guide control already uses.
///  * Nothing else on that host is a nav entry. Search, Libraries, DVR, Live
///    TV and Home have no in-host surface at all: what looks like a search
///    dependency there (`UnifiedSearchRepository`) is the thumbs-up/down rating
///    call, not a search screen.
///  * The film host (`appletv_player_host_screen.dart`) has no guide by
///    ruling, not by omission -- it passes `showGuideControl: false` and an
///    empty `onGuide` because a recording or a film has no channel to keep
///    playing. Every entry there navigates, which is what a viewer watching a
///    recording means by Guide.
///  * The native live host (`appletv_livetv_player_host_screen.dart`) has no
///    in-place guide: `_enterGuideMode` dismisses the native player and PUSHES
///    [LiveTvGuideScreen] as a route with a separate AVPlayer PiP. It also
///    cannot reach this drawer while it is playing -- AVKit owns the screen,
///    Flutter gets no arrow keys, and its [TopMenuSurface] is only on the
///    failure card, which by then holds no stream and no tuner. So there is
///    nothing here to prefer and nothing to bypass.
///
/// A host that grows another in-place equivalent adds a flag here rather than
/// a second copy of the rule.
bool topMenuStaysInHost(
  NavEntry entry, {
  required bool hostHasInPlaceGuide,
}) =>
    switch (entry) {
      NavEntry.liveTvGuide => hostHasInPlaceGuide,
      // Exhaustive on purpose: a new entry has to be considered here rather
      // than defaulting into leaving. None of these has an in-host twin on any
      // shipped host; see the survey above.
      NavEntry.home ||
      NavEntry.search ||
      NavEntry.shuffle ||
      NavEntry.genres ||
      NavEntry.favorites ||
      NavEntry.liveTv ||
      NavEntry.liveTvRecordings ||
      NavEntry.folders ||
      NavEntry.syncPlay ||
      NavEntry.seerr ||
      NavEntry.libraries ||
      NavEntry.serverMessages ||
      NavEntry.settings =>
        false,
    };

/// The entries the top menu will actually draw, in the viewer's own order.
///
/// Separated from the widget so a test can ask what the menu WOULD contain
/// without mounting a player.
List<NavEntry> topMenuEntries(
  UserPreferences prefs,
  NavEntryAvailability availability,
) =>
    [
      for (final entry in visibleNavEntries(prefs, availability))
        if (topMenuNavigationFor(entry) != null) entry,
      for (final entry in NavEntry.pinned)
        if (isNavEntryVisible(entry, prefs, availability) &&
            topMenuNavigationFor(entry) != null)
          entry,
    ];

/// The main menu, above the picture, and the small lip that says it is there.
///
/// the owner, 2026-09-15: *"pressing up all the way anywhere you are should bring up
/// the home row from the home screen ... it should slide down from the top, and
/// have a similar context cue as the bottom drawer, but at the top. much
/// smaller then the bottom drawer context clue"*, and then, clarifying: *"an up
/// press with nowhere left to go ... during playing video it should be
/// completely hidden and only pop down from the top when pressing up. when
/// video is paused, the more subtle context clue should show up just like the
/// status bar drawer, but on the top of the screen"*.
///
/// So three states, and they are the bottom drawer's three states mirrored:
///
///  * **playing** -- nothing at all, and *nothing* means unfocusable as well
///    as invisible: the panel is not in the tree, because an invisible
///    [ExpandableIconButton] is still a focus target and a menu that is merely
///    transparent still eats an arrow press. See [_TopMenuDrawerState._travel]
///    for how a panel that is genuinely absent when closed can still slide.
///  * **paused** -- the tab, and only the tab: a short centred stadium one
///    button wide, peeking over the top edge where the pill will appear. See
///    [TopMenuDrawer.cueWidth] for why it is a fixed width rather than the
///    pill's own, and what that costs.
///  * **dead-end Up** -- the menu comes down.
///
/// **Why the cue and the panel are ONE widget.** They are two halves of one
/// object: the tab is the PILL's own edge peeking -- same glass, same
/// hairline, same [NavPillMetrics.pillRadius], same centre line -- and when
/// the panel arrives the tab has to ride down with it and fade out rather
/// than sit there being overtaken. That coupling is [PauseHint]'s `drawerHeight`, and the only
/// way it cannot desync is if the thing that knows the panel's height is the
/// same thing that draws the lip. Two sibling widgets would leave the host to
/// keep them in step by hand.
///
/// **The CUE's motion is [PauseHint]'s, with the signs flipped, and the
/// PANEL's motion is the bottom BAR's.** That split is not an inconsistency,
/// it is the point: a cue and a drawer are different things, and the bottom
/// pair already differ in exactly the same way. The cue arrives and leaves on
/// [PauseHint.slideIn] / [PauseHint.slideOut] and rides on
/// [LiveOverlayConstants.expandToStage1], the same three timings
/// `pause_hint.dart` uses; the panel opens and closes on
/// [TopMenuDrawer.openDuration] / [TopMenuDrawer.closeDuration], which ARE the
/// bar's own. Arriving and leaving is translation; being absorbed is riding
/// plus a fade. Those stay two nested animations with the opacity between
/// them, because collapsing them into one is the bug logged at the top of
/// `pause_hint.dart`.
class TopMenuDrawer extends StatefulWidget {
  const TopMenuDrawer({
    super.key,
    required this.controller,
    required this.onChoose,
    // DEFAULTED ON PURPOSE. Deleting the host's `cueVisible:` argument has to
    // leave this file COMPILING, or "delete the shipped line and watch a named
    // test go red" becomes "delete the shipped line and watch the build break",
    // which pins nothing.
    this.cueVisible = true,
    this.onDismiss,
    this.knownHasLiveTv = false,
    this.knownHasLibraries = false,
  });

  final TopMenuController controller;

  /// Called with the chosen entry. The host decides what that means, because
  /// the host is the only thing that can end its own playback first.
  final ValueChanged<NavEntry> onChoose;

  /// Put the menu away and take the focus ring back. Null falls back to
  /// closing the controller, which leaves the ring nowhere.
  final VoidCallback? onDismiss;

  /// Paused over clean video: draw the lip. Exactly the condition [PauseHint]
  /// takes, and the hosts pass the same `_stage.pauseHintVisible` to both, so
  /// the two lips can never disagree about whether there is anything to reach
  /// for.
  final bool cueVisible;

  /// What the host knows by construction, whatever the cold-start memo says.
  /// See [NavAvailabilityMemo].
  final bool knownHasLiveTv;
  final bool knownHasLibraries;

  /// Half the bottom cue, and expressed as a ratio rather than as numbers of
  /// its own so "much smaller" survives somebody nudging the bottom one.
  static const double cueScale = 0.5;

  static const double lipHeight = PauseHint.lipHeight * cueScale;
  static const double glyphSize = PauseHint.glyphSize * cueScale;

  /// **THE CUE IS A SHORT CENTRED TAB, ONE BUTTON WIDE, NOT A FULL-WIDTH
  /// LIP.**
  ///
  /// the owner, 2026-09-19, shown two options and asked to pick: *"a short
  /// stadium-shaped tab, about one button wide, centred where the pill will
  /// appear, reading as the pill's own edge peeking over the top. The tab
  /// grows into the pill."*
  ///
  /// What it replaced, and why that was wrong: the cue was a bar across the
  /// whole screen with `Radius.circular(18)` across its top, which then
  /// dropped down and became a stadium pill the width of its own contents.
  /// A wide bar turning into a narrow pill is two shapes, not one object
  /// arriving.
  ///
  /// **The hard part, said plainly: the cue is drawn BEFORE the pill exists,
  /// and the pill's width is its contents'.** The closed panel is genuinely
  /// absent from the tree (see the class doc and [_TopMenuDrawerState.build])
  /// so there is nothing to measure, and mounting it merely to measure it
  /// would put a live [ExpandableIconButton] back in the tree while the menu
  /// is shut, which is exactly the focus defect that removal exists to
  /// prevent. Three ways out were weighed:
  ///
  ///  1. **A fixed width of one button, which is what this is.** The tab
  ///     needs no knowledge of the pill to be placed, because the thing that
  ///     actually has to agree is the CENTRE, and both are centred: the pill
  ///     by `Align(topCenter)` round a shrink-wrapped row, this by the same
  ///     `Align(topCenter)`. So the tab sits over the pill's middle at every
  ///     row length, and only its width is a guess. the owner's own words allow the
  ///     guess ("about one button wide").
  ///  2. **The panel measures and reports upward.** Genuinely correct, and
  ///     genuinely expensive: a hidden layout pass over the whole row on
  ///     every frame the menu is shut, a width that is one frame stale, the
  ///     focus hazard above, and a cue that would visibly change width when
  ///     the viewer turns labels on. Rejected as more machinery than the
  ///     defect is worth.
  ///  3. **Derive both from the entry COUNT.** Cheap, and wrong the moment
  ///     `navbarAlwaysExpanded` is on or an entry has the ring, because then
  ///     a button's width is its text's. It would also make the tab ~412 px,
  ///     which is not the tab the owner picked.
  ///
  /// **WHAT IT COSTS, SAID PLAINLY.** The tab does not match the pill's real
  /// width and cannot: at nine entries, glyphs only, the pill is roughly
  /// 412 px and this is 44. The tab therefore GROWS sideways as it becomes
  /// the pill rather than only travelling down. the owner asked for exactly that
  /// ("the tab grows into the pill"), and the alternative was option 2.
  ///
  /// **44 is one collapsed [ExpandableIconButton] on a television**
  /// (`expandable_icon_button.dart:177`, `isTV ? 44.0 : ...`) before the
  /// viewer's `desktopUiScale`, which the button multiplies in and so does
  /// the tab ([cueWidthAt]): the default step was 1.0 until 2026-11-08 and
  /// is 0.9 since, and a fixed 44 would have stopped being one button wide.
  /// The 44 is a literal there rather than a constant, so it is NOT
  /// referenced here; it is PINNED instead, in `top_menu_cue_shape_test.dart`,
  /// by measuring a real button out of a real open pill and holding the tab
  /// to it. A test that measures beats a constant that might not be the one
  /// the button reads.
  static const double cueWidth = 44;

  /// The tab's width at the viewer's UI size step ([cueWidth] times it).
  static double cueWidthAt(double uiScale) => cueWidth * uiScale;

  /// How far the pull-down travels: the gap it comes to rest under, plus the
  /// pill itself.
  ///
  /// **THE PANEL IS A PILL, NOT A FULL-WIDTH SLAB, AND THE SHAPE IS THE HOME
  /// SCREEN'S.** the owner, 2026-09-19: *"on the Home Screen it's an elongated pill
  /// that expands when adding buttons with settings, on the other screens it
  /// takes up the entire top. It should match the [home] screen everywhere it
  /// can be invoked"*. Every number below is [NavPillMetrics], which IS the
  /// toolbar's own block moved out of `top_toolbar.dart`, so the two are the
  /// same object rather than two things that currently agree.
  ///
  /// [pillHeight] is the toolbar's band, [restInset] is the gap the toolbar
  /// leaves above it, and the pill comes to rest at exactly the y the home
  /// screen's pill occupies. The travel is the sum, because the thing that
  /// slides is the pill AND its gap: at the closed end the whole of it is
  /// above the top edge, so nothing peeks.
  static const double pillHeight = NavPillMetrics.bandHeightTv;
  static const double restInset = NavPillMetrics.overscanV;
  static const double panelHeight = restInset + pillHeight;

  /// **The panel is the bottom BAR's twin, not the cue's, and these are the
  /// bar's own numbers, referenced rather than restated.**
  ///
  /// Followed in the code rather than taken from the constant names. The
  /// bar's real movement is the `AnimatedContainer` inside the `Positioned`
  /// pinned to `bottom: 0` in `LivePlaybackOverlay.build`
  /// (`live_playback_overlay.dart`), whose duration comes from
  /// `LiveOverlayStageController.transitionDuration` and whose curve is
  /// `LiveOverlayConstants.stageCurve` in BOTH directions:
  ///
  ///  * clean -> status bar, the bar appearing: `expandToStage1`, 200 ms.
  ///  * status bar -> clean, the bar going away: `collapseToStage0`, 160 ms.
  ///  * `collapseToStage1` (180 ms) is the TRAY shrinking back to the bar, a
  ///    transition this drawer has no equivalent of, so it is the wrong figure
  ///    to copy even though it is the one [PauseHint.slideOut] reads.
  ///
  /// It GROWS rather than translating (`video_player_screen.dart`: "translate
  /// nothing, grow the container"), which this panel cannot do -- a menu that
  /// unrolled would show half a row of buttons -- so the panel translates and
  /// takes the bar's timing and curve. The timing is the part a viewer reads
  /// as "the same drawer".
  ///
  /// `easeOutCubic` / `easeInCubic` are likewise the CUE's pair, not the
  /// bar's. Nothing here is a number of its own, so nudging the bar moves the
  /// drawer with it, and `top_menu_drawer_motion_test.dart` measures the
  /// drawer's actual travel against `transitionDuration` rather than against
  /// 200 and 160.
  static const Duration openDuration = LiveOverlayConstants.expandToStage1;
  static const Duration closeDuration = LiveOverlayConstants.collapseToStage0;
  static const Curve travelCurve = LiveOverlayConstants.stageCurve;

  /// Reduce Motion: the same movement, 120 ms, linear.
  ///
  /// Which is what the bottom bar ACTUALLY does -- it still grows, and only
  /// the duration and the curve change -- whatever the word "crossfade" in
  /// the stage controller's comment says. Read through [systemReduceMotion],
  /// never `MediaQuery.disableAnimationsOf`, which is always false on Apple
  /// TV (`lib/util/system_motion.dart`, measured on the simulator).
  static const Duration reduceMotionTravel =
      LiveOverlayConstants.reduceMotionCrossfade;

  @override
  State<TopMenuDrawer> createState() => _TopMenuDrawerState();
}

class _TopMenuDrawerState extends State<TopMenuDrawer>
    with SingleTickerProviderStateMixin {
  final _panelFocus = NamedFocusScopeNode(debugLabel: 'TopMenuDrawerPanel');

  /// The panel's travel, driven EXPLICITLY, and this is the whole of the bug
  /// it replaces.
  ///
  /// **What shipped.** `build` returned the cue alone when closed and a
  /// `Stack` when open, so the ROOT WIDGET TYPE changed between the two
  /// states and Flutter tore the entire subtree down and built it again on
  /// every open. The panel's `AnimatedSlide` was therefore a brand new
  /// element on the open frame, and an [ImplicitlyAnimatedWidget] seeds its
  /// tween from the value it is FIRST built with -- `Offset.zero`, the end
  /// state. There was nothing to animate from, and the same reset killed the
  /// cue's ride.
  ///
  /// MEASURED 2026-09-19, before this change: on the frame after `open()` the
  /// panel was already at `top = 0`, every frame out to 500 ms identical, and
  /// on `close()` it was gone on the first frame. `PauseHint.slideIn` was
  /// referenced three times in this file and spent zero times. The drawer did
  /// not open slowly. It did not animate at all.
  ///
  /// **Why a controller and not simply a widget that stays in the tree.** The
  /// closed panel must be absent, not merely invisible (see the class doc, and
  /// `top_menu_drawer_test.dart`, 'closed is unfocusable, not merely
  /// invisible'), and an implicit animation cannot animate a subtree that is
  /// created at the moment the animation should start. A controller holds the
  /// position ACROSS that creation: the panel is mounted while this is off
  /// zero, so the open has something to travel from and the close has
  /// something to travel to, and it leaves the tree on the frame this lands
  /// back on zero.
  late final AnimationController _travel = AnimationController(
    vsync: this,
    duration: TopMenuDrawer.openDuration,
    reverseDuration: TopMenuDrawer.closeDuration,
    value: widget.controller.isOpen ? 1 : 0,
  );

  /// The system's Reduce Motion bit, read in [didChangeDependencies] so a
  /// change to it rebuilds this.
  bool _reduceMotion = false;

  /// The pill inside the travelling panel. Reached for on a reopen, when the
  /// first entry's `autofocus` cannot fire a second time (see
  /// [_onControllerChanged]).
  final _pillKey = GlobalKey<TopMenuPillState>();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerChanged);
    _travel.addStatusListener(_onTravelStatus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = systemReduceMotion(context);
    if (reduce == _reduceMotion) return;
    _reduceMotion = reduce;
    _travel.duration =
        reduce ? TopMenuDrawer.reduceMotionTravel : TopMenuDrawer.openDuration;
    _travel.reverseDuration =
        reduce ? TopMenuDrawer.reduceMotionTravel : TopMenuDrawer.closeDuration;
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    _travel.removeStatusListener(_onTravelStatus);
    _travel.dispose();
    _panelFocus.dispose();
    super.dispose();
  }

  /// The panel leaves the tree on the frame its travel lands back on zero, and
  /// not before: a panel removed at the moment [TopMenuController.close] is
  /// called has nothing left to slide out with.
  void _onTravelStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed && mounted) setState(() {});
  }

  void _onControllerChanged() {
    if (!mounted) return;
    // Reopened before the close had finished: the subtree was never taken
    // down, so the first entry's `autofocus` cannot fire a second time and
    // the ring would stay wherever the host had just put it. Asking for it
    // here is the same three lines the autofocus would have run.
    final stillMounted = _travel.value > 0;
    if (widget.controller.isOpen) {
      _travel.forward();
      if (stillMounted) {
        _pillKey.currentState?.focusFirst();
      }
    } else {
      _travel.reverse();
    }
    setState(() {});
  }

  /// Putting the menu away.
  ///
  /// Routed through the host when the host gave one, because closing the menu
  /// takes the last focusable thing out of the tree and SOMETHING has to take
  /// the ring back or the remote goes dead. The host's own Back guard already
  /// does exactly this, so both ways out end in the same three lines.
  void _dismiss() {
    final viaHost = widget.onDismiss;
    if (viaHost != null) {
      viaHost();
      return;
    }
    widget.controller.close();
  }

  @override
  Widget build(BuildContext context) {
    final isOpen = widget.controller.isOpen;

    final cue = _buildCue(
      // Rides down on the arriving panel and fades, so the lip turns into the
      // thing it was pointing at rather than being overtaken by it.
      drawerHeight: isOpen ? TopMenuDrawer.panelHeight : 0,
      visible: widget.cueVisible,
    );

    // COMPLETELY HIDDEN means not in the tree, and it stays that way: an
    // invisible ExpandableIconButton is still a focus target, and an arrow
    // press that lands in one is exactly the "control that does nothing" the owner
    // ruled out. What changed is WHEN it leaves: the panel is mounted while
    // it is open or still travelling, so the slide out has something to move.
    //
    // THE ROOT IS A STACK IN BOTH STATES, and that half is load bearing. The
    // early return that used to stand here returned an IgnorePointer when
    // closed and a Stack when open; the root widget type changed, Flutter
    // rebuilt the whole subtree, and every implicit animation inside it --
    // the cue's ride included -- was reseeded at its end state and never
    // moved. See [_travel].
    final showPanel = isOpen || _travel.value > 0;

    return Stack(
      fit: StackFit.expand,
      children: [
        cue,
        if (showPanel)
          Align(
            alignment: Alignment.topCenter,
            // Gated the way the bottom bar gates itself (`ignoring:` on its
            // own IgnorePointer, rather than removal): on the way out the
            // panel is still drawn for [TopMenuDrawer.closeDuration] and must
            // not answer a tap in that time.
            //
            // AND NOT WRAPPED IN ExcludeFocus, deliberately. `ExcludeFocus`
            // sets `descendantsAreFocusable: false`, whose setter UNFOCUSES
            // any focused descendant (`focus_manager.dart`), and that unfocus
            // would run during this build -- after the host's `_onMenu` has
            // already asked for the ring back, so it would win, and the
            // remote would go dead for 160 ms. the owner's worst outcome. The ring
            // is the host's job on the way out (see [_dismiss]) and the only
            // arrow that could walk back into the closing panel is Up, which
            // the host answers itself.
            child: IgnorePointer(
              ignoring: !isOpen,
              child: AnimatedBuilder(
                animation: _travel,
                builder: (context, child) => FractionalTranslation(
                  translation: Offset(0, _travelled() - 1),
                  child: child,
                ),
                // THE GLASS FOLLOWS THE TRAVEL (Liquid Glass D4,
                // 2026-09-26). The pill used to slide in and out as a
                // finished slab and vanish on the frame it left. Its glass
                // now condenses as it comes down and melts as it goes back
                // up, on the same controller, so the two can never disagree
                // about how far it has gone. Under Reduce Motion, and on the
                // looks that are not Liquid Glass, the pane is simply whole,
                // as before (GlassPresenceTransition returns its child).
                child: GlassPresenceTransition(
                  animation: _travel,
                  child: _buildPanel(context),
                ),
              ),
            ),
          ),
      ],
    );
  }

  /// How far down the panel stands, 0 (clear of the top edge) to 1 (home),
  /// with the curve applied.
  ///
  /// **The curve runs FORWARDS in both directions**, which is what makes this
  /// the bar's movement rather than its mirror image. The bottom bar is an
  /// `AnimatedContainer`, and an implicit animation always runs its own
  /// controller from 0 to 1 once per change, so [LiveOverlayConstants.stageCurve]
  /// is traversed front to back on the way down AND on the way up. A single
  /// controller run in reverse would traverse it back to front, turning the
  /// bar's deceleration into an acceleration, so the reverse case is flipped
  /// back here.
  double _travelled() {
    final curve = _reduceMotion ? Curves.linear : TopMenuDrawer.travelCurve;
    final v = _travel.value;
    return _travel.status == AnimationStatus.reverse
        ? 1 - curve.transform(1 - v)
        : curve.transform(v);
  }

  /// The viewer's UI size step, as the pill's buttons read it; 1.0 where the
  /// preferences are not registered (the host test fixtures).
  double _viewerUiScale() {
    try {
      return GetIt.instance<UserPreferences>()
          .get(UserPreferences.desktopUiScale)
          .scaleFactor;
    } catch (_) {
      return 1.0;
    }
  }

  Widget _buildCue({required double drawerHeight, required bool visible}) {
    // Far enough up that the glyph's ink and the glass clear the top of the
    // screen. It was believed to clear their shadows too, and it did not:
    // the chevron's Shadow(blurRadius: 14) and the glass's pane shadow both
    // left a faint smudge at the top centre for the whole of playback, which
    // on an OLED is burn-in (the owner, 2026-09-27). What makes the lip gone now is
    // [EdgeCueSlide], which stops painting it once the slide out lands.
    const double hidden = 1.06;
    // Only once the panel has actually committed to moving.
    final absorbing = drawerHeight > 0.5;
    const span = TopMenuDrawer.lipHeight + TopMenuDrawer.glyphSize;

    return IgnorePointer(
      // OLED protection: a pixel or two, every couple of minutes, while the
      // lip sits at the top centre of a paused picture.
      child: OledShift(child: Align(
        alignment: Alignment.topCenter,
        // Outer: absorbed by the real panel, riding DOWN with it, on the
        // PANEL's own duration so the two arrive together instead of the lip
        // trailing half a second behind the thing that swallowed it. Exactly
        // what `pause_hint.dart` does with the same two lines: it rides on
        // `LiveOverlayConstants.expandToStage1`, the bar's own figure, not on
        // its own `slideIn`. Same sign flip as everything else here:
        // PauseHint's lip rides up.
        child: AnimatedSlide(
          offset: Offset(0, drawerHeight / span),
          duration: _reduceMotion
              ? TopMenuDrawer.reduceMotionTravel
              : TopMenuDrawer.openDuration,
          curve: _reduceMotion ? Curves.linear : Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: absorbing ? 0 : 1,
            duration: PauseHint.absorbFade,
            curve: Curves.easeOut,
            // Inner: arriving and leaving. Kept a separate animation from the
            // one above so riding and sliding can never cancel each other.
            //
            // NOT gated on Reduce Motion, and that is deliberate rather than
            // an oversight: this is the CUE's own arrival, PauseHint's motion
            // with the sign flipped, and PauseHint has no Reduce Motion path
            // either. Giving one to the top lip alone would leave the pair
            // behaving differently on the same press. The ride above IS gated,
            // because it has to keep step with the panel, which is. Fixing the
            // pair means retiming the shipped bottom hint, which is a change
            // of its own.
            //
            // [EdgeCueSlide] is the same AnimatedSlide PauseHint uses, plus
            // the part that matters for an OLED: once the slide out lands the
            // lip paints nothing, not even the tail of a shadow.
            child: EdgeCueSlide(
              visible: visible,
              hiddenOffset: const Offset(0, -hidden),
              child: SizedBox(
                key: topMenuCueKey,
                // ONE BUTTON WIDE. Without this the SizedBox has no width of
                // its own, the Stack inside it has no unpositioned child, and
                // a Stack with nothing to size to takes the whole of the
                // loose constraint it was offered: the full-width bar this
                // replaced. See [TopMenuDrawer.cueWidth].
                width: TopMenuDrawer.cueWidthAt(_viewerUiScale()),
                height: TopMenuDrawer.lipHeight +
                    TopMenuDrawer.glyphSize * 0.85,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    // THE TAB, and it is the PILL's shape at the cue's
                    // scale, not the bottom drawer's.
                    //
                    // A WHOLE STADIUM, half of it above the top edge. The box
                    // is [TopMenuDrawer.lipHeight] * 2 tall and sits at
                    // `-lipHeight`, so the screen cuts it exactly in half and
                    // what shows is the BOTTOM half of a stadium: the pill's
                    // own edge peeking over. Rounding only the bottom corners
                    // -- what shipped -- would have been a rounded box whose
                    // ends happen to be off-screen, and it read as a bar.
                    //
                    // [NavPillMetrics.pillRadius] is the pill's own figure,
                    // used the pill's own way: it is deliberately larger than
                    // half the band, Skia scales an over-large RRect radius
                    // down until it fits, and the binding edge here is the
                    // 30 px side, so 36 paints as 15 -- half the height, a
                    // true stadium with a 14 px flat bottom between two
                    // quarter-round ends. Nudging the pill's radius moves
                    // this with it, and neither can become a rounded
                    // rectangle without the other doing so too.
                    //
                    // THE PILL'S OWN GLASS, not a copy of it: [NavPillGlass],
                    // the one the home screen's toolbar and the panel below
                    // draw, over the video (sheen until frost over the
                    // picture is verified, darkened, never lighter than the
                    // black 55% this used to be). Its edge is ALL ROUND
                    // rather than a bottom-only rule, because a stadium's
                    // outline is the thing that separates it from a bright
                    // frame behind it: the glass hairline where the glass
                    // look is on, a flat hairline where it is off.
                    const Positioned(
                      left: 0,
                      right: 0,
                      top: -TopMenuDrawer.lipHeight,
                      height: TopMenuDrawer.lipHeight * 2,
                      child: NavPillGlass(
                        overVideo: true,
                        child: SizedBox.expand(),
                      ),
                    ),
                    // The chevron, floating clear of the lip rather than
                    // resting on it: a glyph touching the panel reads as part
                    // of it, a small gap reads as pointing at it.
                    Positioned(
                      top: TopMenuDrawer.lipHeight -
                          TopMenuDrawer.glyphSize * 0.18,
                      child: Icon(
                        Icons.keyboard_arrow_up_rounded,
                        size: TopMenuDrawer.glyphSize,
                        // Not full white: this sits over a paused picture and
                        // must not compete with it.
                        color: Colors.white.withValues(alpha: 0.72),
                        shadows: const [
                          Shadow(blurRadius: 14, color: Color(0xAA000000)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      )),
    );
  }

  Widget _buildPanel(BuildContext context) {
    return FocusScope(
      node: _panelFocus,
      // The KEY IS ON THE TRAVELLING BOX, not on the pill, and the box is the
      // pill plus the gap it rests under. That is what slides, so that is
      // what a motion test measures: closed, its top is at
      // -[TopMenuDrawer.panelHeight] and the pill is genuinely off-screen.
      child: Container(
        key: topMenuPanelKey,
        padding: const EdgeInsets.only(top: TopMenuDrawer.restInset),
        // The pill itself is [TopMenuPill], shared with the docked bar the
        // browse screens draw at rest (`TopMenuBar`), so the pull-down and
        // the bar are one object rather than two that agree today.
        child: TopMenuPill(
          key: _pillKey,
          // The FIRST entry's BUTTON takes the ring on open, so the ring is
          // drawn and Select lands on something.
          autofocusFirst: true,
          // Over the video, so it is the sheen tier until frost over the
          // picture is verified, darkened for the moving picture behind it.
          overVideo: true,
          knownHasLiveTv: widget.knownHasLiveTv,
          knownHasLibraries: widget.knownHasLibraries,
          onChoose: widget.onChoose,
          // DOWN PUTS IT AWAY. Up opened it, so Down closing it is the
          // gesture that hand will try first anyway; see [_TopMenuTile._onKey]
          // for why it cannot be left to fall through to the host.
          onDown: _dismiss,
        ),
      ),
    );
  }
}

/// The main-menu pill: the row of nav entries in the home screen's own glass,
/// band and bound, without any opinion about where it sits.
///
/// Two things draw it. [TopMenuDrawer] slides it down from the top edge over
/// a player or the guide, and `TopMenuBar` (in `top_menu_surface.dart`) keeps
/// it at rest at the top of the Recordings and library screens, in the place
/// the home screen's toolbar pill occupies. the owner, 2026-09-25: *"the recording
/// screen and all of the show/movie library screens dont have the home bar
/// pill at the top, they have an exit arrow instead. they should have the home
/// bar, that should be the unified way to navigate the entire app."* Before
/// this the pill lived inside the drawer's state, so a second surface would
/// have been a copy, and the shape the owner asked to be one shape would have been
/// two.
///
/// What the two callers decide, and this does not:
///  * [autofocusFirst]: the drawer's ring lands on Home the moment the panel
///    arrives; the bar never takes the ring on its own, because a screen's
///    initial focus belongs to its content.
///  * [onDown]: the drawer closes on Down; the bar hands the ring back down
///    into the screen. Null leaves the press for whoever is above.
///  * [overVideo]: the drawer sits over a moving picture; the bar sits over
///    the screen's own ground, and takes the toolbar's untinted glass.
class TopMenuPill extends StatefulWidget {
  const TopMenuPill({
    super.key,
    required this.onChoose,
    this.onDown,
    this.autofocusFirst = false,
    this.overVideo = true,
    this.neon = false,
    this.knownHasLiveTv = false,
    this.knownHasLibraries = false,
  });

  /// Called with the chosen entry. The owner decides what that means.
  final ValueChanged<NavEntry> onChoose;

  /// What a Down press on an entry does. Null: the press is left alone.
  final VoidCallback? onDown;

  /// Whether the first entry takes the ring when the pill mounts.
  final bool autofocusFirst;

  /// See [NavPillGlass.overVideo].
  final bool overVideo;

  /// See [NavPillGlass.neon].
  final bool neon;

  /// What the owner knows by construction, whatever the cold-start memo says.
  /// See [NavAvailabilityMemo].
  final bool knownHasLiveTv;
  final bool knownHasLibraries;

  @override
  State<TopMenuPill> createState() => TopMenuPillState();
}

/// Public so an owner can put the ring on the row ([focusFirst]) and ask
/// whether a node is one of its entries ([holds]).
class TopMenuPillState extends State<TopMenuPill> {
  /// One node per entry, handed to the entry's BUTTON rather than to a Focus
  /// wrapped round it. Measured 2026-09-19 (both adversaries, independently):
  /// with a wrapper `Focus(autofocus: true)` the ring landed on the wrapper,
  /// the button drew unfocused, its own Select handler never ran, and Select
  /// bubbled to the host's root, which over clean video raised the BOTTOM bar
  /// under the still-open top menu with nothing chosen. Owned here rather
  /// than by the tile because walking the row needs the neighbours' nodes.
  final List<FocusNode> _entryNodes = [];

  @override
  void dispose() {
    for (final node in _entryNodes) {
      node.dispose();
    }
    super.dispose();
  }

  /// Put the ring on the first entry. False when there is no entry to put it
  /// on, so a caller can do whatever it did before rather than leave the
  /// press spent.
  bool focusFirst() {
    for (final node in _entryNodes) {
      if (node.context != null && node.canRequestFocus) {
        node.requestFocus();
        return true;
      }
    }
    return false;
  }

  /// True when the ring is on one of the entries.
  bool get hasFocus => _entryNodes.any((n) => n.hasFocus);

  /// Whether [node] is one of the entries, or sits under one.
  bool holds(FocusNode? node) {
    if (node == null) return false;
    for (final entry in _entryNodes) {
      if (identical(entry, node) || node.ancestors.contains(entry)) return true;
    }
    return false;
  }

  /// The node for entry [i], creating the tail of the list as the row grows
  /// and dropping it as the row shrinks. Nodes are keyed by position, not by
  /// entry, which is fine because the row is rebuilt whole each time it opens.
  List<FocusNode> _nodesFor(List<NavEntry> entries) {
    while (_entryNodes.length < entries.length) {
      final i = _entryNodes.length;
      _entryNodes.add(NamedFocusNode(debugLabel: 'TopMenu:${entries[i].id}'));
    }
    while (_entryNodes.length > entries.length) {
      _entryNodes.removeLast().dispose();
    }
    return _entryNodes;
  }

  /// Left and Right walk the row, CLAMPED at the ends: a Right on the last
  /// entry stays on the last entry rather than wrapping to the first. The
  /// bottom control row clamps, and a viewer scanning towards Settings must
  /// not overshoot into Home and end the film by mistake. Always handled by
  /// the caller, so that an end-of-row press cannot fall through to the host,
  /// where a Right over clean video is a ten second skip of the film
  /// (measured 2026-09-19: one Right inside the open menu seeked the VOD).
  void _walk(int from, int delta) {
    final to = (from + delta).clamp(0, _entryNodes.length - 1);
    if (to == from) return;
    _entryNodes[to].requestFocus();
  }

  /// Everything the pill would offer, asked at BUILD time rather than cached,
  /// so a preference changed in Settings is honoured the next time the menu
  /// is drawn rather than the next time the app starts.
  List<NavEntry> _entries() {
    // The host test fixtures register UserPreferences, PlaybackManager and the
    // backend, and nothing else. An unguarded service lookup here would crash
    // every one of them, and on a device would turn a missing plugin into a
    // missing menu.
    UserPreferences prefs;
    try {
      prefs = GetIt.instance<UserPreferences>();
    } catch (_) {
      return const [];
    }
    return topMenuEntries(
      prefs,
      NavAvailabilityMemo.orKnown(
        knownHasLiveTv: widget.knownHasLiveTv,
        knownHasLibraries: widget.knownHasLibraries,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Looked up the nullable way rather than through `AppLocalizations.of`,
    // whose `!` throws. Every viewer-facing word in this menu comes from
    // `entry.label(l10n)`, the same getter the real nav reads, so a tree with
    // no delegates has no words to draw and must draw an empty panel rather
    // than crash the player behind it. Several shipped host tests mount
    // exactly that tree.
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final entries = l10n == null ? const <NavEntry>[] : _entries();
    // The request plugin can be renamed by the viewer, and all three shipped
    // nav surfaces honour that. Guarded because the host test fixtures register
    // UserPreferences, PlaybackManager and the backend and nothing else, and an
    // unguarded lookup here would crash every one of them over live video.
    String? seerrLabel;
    try {
      seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
        l10n?.seerr ?? '',
      );
    } catch (_) {
      seerrLabel = null;
    }
    final nodes = _nodesFor(entries);
    // WORDS OR GLYPHS IS THE VIEWER'S SETTING, NOT THIS WIDGET'S OPINION, and
    // it is the SAME setting the home screen's toolbar reads
    // (`top_toolbar.dart`, `navbarAlwaysExpanded`, off by default). That is
    // what "match the home screen" has to mean here, because the two cannot
    // both be true at once: MEASURED on the Apple TV canvas (1324 x 744.5,
    // real font, 2026-09-19) the nine-entry row is 1612 px wide with its
    // labels always showing and 412 px with them on focus, against a pill
    // that has 1008 px to give. Always-on labels overflow it by 60% at nine
    // entries and by 7% at six, and 1.3x text scale takes the nine-entry row
    // to 1726. So a pill with permanent words is not a pill, it is the slab
    // again; a household that wants the words turns on the one switch it
    // already has and gets them in BOTH places, and the pill scrolls the way
    // the toolbar's does rather than clipping.
    //
    // WHAT THIS DISPLACED, SAID PLAINLY: `_TopMenuTile` used to hardcode
    // `forceExpanded: true` with the reason "the audience is the households
    // of viewers and an icon-only main menu asks them to remember
    // what a glyph meant". That reason has not stopped being true. It is now
    // answered by the setting rather than by this file, and it is the same
    // answer the home screen already gives those households.
    var alwaysExpanded = false;
    try {
      alwaysExpanded =
          GetIt.instance<UserPreferences>().get(
            UserPreferences.navbarAlwaysExpanded,
          );
    } catch (_) {
      alwaysExpanded = false;
    }
    // Shrink-wrapped, so the pill is as wide as its buttons and no wider, up
    // to the bound below; the owner centres it. The home screen does the same
    // with a `Center` round a `MainAxisSize.min` row.
    return ConstrainedBox(
      // WHERE THE PILL STOPS, and without this it does not stop. A
      // `SingleChildScrollView` shrink-wraps its child only up to the
      // width it is offered, so an unbounded one grows to the whole
      // canvas the moment the row is longer than the screen -- which is
      // the slab again, with round ends. MEASURED 2026-09-19: labels on,
      // nine entries, the pill came out 1324 px wide on a 1324 px canvas.
      // The toolbar is bounded by its own `centerSidePadding`; this is
      // the same bound. See [NavPillMetrics.pillSideInsetTv].
      constraints: BoxConstraints(
        maxWidth: math.max(
          0,
          MediaQuery.sizeOf(context).width -
              NavPillMetrics.pillSideInsetTv * 2,
        ),
      ),
      child: SizedBox(
        key: topMenuPillKey,
        height: TopMenuDrawer.pillHeight,
        // THE TOOLBAR'S OWN GLASS, [NavPillGlass], so this is the home
        // screen's pill in every theme rather than a black slab that only
        // matched it under one. It clips to the stadium like the toolbar's
        // pill; the row inside keeps clear of that edge by what a focused
        // entry's lift adds (NavPillMetrics.liftInsetH / V).
        child: NavPillGlass(
          overVideo: widget.overVideo,
          neon: widget.neon,
          // The toolbar's own overflow answer, not a new one: the row scrolls
          // inside the pill and each button calls `Scrollable.ensureVisible`
          // when it takes the ring, so a row too long to fit walks instead of
          // clipping.
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: NavPillMetrics.liftInsetH,
              vertical: NavPillMetrics.liftInsetV,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              // What gives every button the pill's height, exactly as it does
              // in the toolbar.
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < entries.length; i++) ...[
                  if (i > 0)
                    const SizedBox(width: NavPillMetrics.buttonSpacingTv),
                  _TopMenuTile(
                    entry: entries[i],
                    label: entries[i].label(l10n!, seerrLabel: seerrLabel),
                    focusNode: nodes[i],
                    autofocus: widget.autofocusFirst && i == 0,
                    forceExpanded: alwaysExpanded,
                    onWalk: (delta) => _walk(i, delta),
                    onPressed: () => widget.onChoose(entries[i]),
                    onDown: widget.onDown,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One button, and the same widget the home screen's toolbar draws.
///
/// [forceExpanded] is the viewer's `navbarAlwaysExpanded`, read once by the
/// drawer and handed down, so the words appear here exactly when they appear
/// on the home screen. See the measurement in `_buildPanel` for why this is a
/// setting rather than a constant `true`.
///
/// NO Focus OF ITS OWN. The node and the key handler go INTO the button, so
/// the ring is on the node the button draws and Select reaches the button's
/// own handler (`expandable_icon_button.dart`, which fires `onPressed` on the
/// Select key-down). An outer Focus with `autofocus: true` was the shipped
/// defect: see [TopMenuPillState._entryNodes].
class _TopMenuTile extends StatelessWidget {
  const _TopMenuTile({
    required this.entry,
    required this.label,
    required this.focusNode,
    required this.autofocus,
    required this.forceExpanded,
    required this.onWalk,
    required this.onPressed,
    required this.onDown,
  });

  final NavEntry entry;
  final String label;
  final FocusNode focusNode;
  final bool autofocus;

  /// [UserPreferences.navbarAlwaysExpanded]: words at all times, or words on
  /// the ring only, the same as the toolbar.
  final bool forceExpanded;

  /// Move the ring along the row by this many entries; the drawer clamps.
  final ValueChanged<int> onWalk;
  final VoidCallback onPressed;

  /// What Down does. Null leaves the press alone.
  final VoidCallback? onDown;

  /// Runs BEFORE the button's own handler, which only takes Select.
  ///
  /// Left and Right walk the row and are ALWAYS handled, even at the ends:
  /// an ignored arrow falls out of the menu to the host's root, where over
  /// clean video Left and Right are a ten second skip of the film. Up has
  /// nowhere left to go and must not fall back out into the player's own
  /// handler, which would open the menu it is already in.
  ///
  /// DOWN IS THE OWNER'S. In the drawer it PUTS THE MENU AWAY, and it has to
  /// be handled here rather than left to fall through: `_rootKey` treats
  /// Down over clean video as "raise the status bar", so without this the
  /// viewer gets the BOTTOM drawer up, the ring taken away from the menu it
  /// is standing in, and the top menu still open above it. Up opened it, so
  /// Down closing it is the gesture that hand will try first anyway. In the
  /// docked bar the owner hands the ring back down into the screen instead.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isLeftKey) {
      onWalk(-1);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      onWalk(1);
      return KeyEventResult.handled;
    }
    if (key.isUpKey) return KeyEventResult.handled;
    if (key.isDownKey) {
      final down = onDown;
      if (down == null) return KeyEventResult.ignored;
      down();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return ExpandableIconButton(
      key: ValueKey('top_menu_${entry.id}'),
      focusNode: focusNode,
      autofocus: autofocus,
      onKeyEvent: _onKey,
      forceExpanded: forceExpanded,
      iconBuilder: (size, color) => navEntryIcon(
        entry,
        size: size,
        color: color,
        // The plugin's own mark, the same one the bottom bar draws.
        seerrIcon: (s, c) => SeerrIcon(size: s, color: c),
      ),
      label: label,
      onPressed: onPressed,
    );
  }
}

/// Test handles. The cue and the panel are found by key rather than by type so
/// a test can tell the two halves apart without reaching into private state.
const topMenuCueKey = ValueKey<String>('top_menu_cue');

/// The box that TRAVELS: the pill plus the gap it comes to rest under. What a
/// motion test measures.
const topMenuPanelKey = ValueKey<String>('top_menu_panel');

/// The pill itself, inside [topMenuPanelKey]. What a SHAPE test measures: its
/// height is the toolbar's band, its width is its contents, and it is centred
/// rather than edge to edge.
const topMenuPillKey = ValueKey<String>('top_menu_pill');
