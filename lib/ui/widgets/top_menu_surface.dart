import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/focus/dpad_keys.dart';
import '../../util/platform_detection.dart';
import '../navigation/nav_entries.dart';
import '../screens/playback/overlay/top_menu_controller.dart';
import '../screens/playback/overlay/top_menu_drawer.dart';
import 'focus/request_initial_focus.dart';
import 'nav_pill_metrics.dart';

/// The main menu over a screen that is not a player, and the dead-end Up that
/// brings it down -- or, DOCKED, the same pill kept at rest at the top of the
/// screen in the place the home screen's toolbar pill occupies.
///
/// the owner, 2026-09-15: *"pressing up all the way anywhere you are should bring up
/// the home row from the home screen"*, and 2026-09-19: *"the top drawer needs
/// to animate just like the bottom drawer, where it slides down from the top
/// everywhere it can be invoked"*. The two player hosts already wire
/// [TopMenuDrawer] by hand, each with its own controller, its own key branch
/// and its own `_onMenu` to take the focus ring back. Copying those three
/// pieces onto every other screen with a dead end would be four more places
/// for them to drift apart, so they are one widget here instead.
///
/// ## Docked: the home bar on the Recordings and library screens
///
/// the owner, 2026-09-25: *"the recording screen and all of the show/movie library
/// screens dont have the home bar pill at the top, they have an exit arrow
/// instead. they should have the home bar, that should be the unified way to
/// navigate the entire app."* On those screens the menu is not something that
/// has to be summoned: it is drawn at rest, where the home screen draws its
/// own pill, by a [TopMenuBar] the screen places at the top of its header, and
/// the exit arrow it replaces is gone. Up from the top row of the screen walks
/// onto it the way Up walks onto the toolbar on the home screen, Down walks
/// back to where the ring came from, Select goes where the entry goes, and
/// Back is left alone so it keeps popping the screen exactly as it did. Only
/// the television docks ([docksOnThisDevice]); everywhere else the arrow and
/// the pull-down stay as they were.
///
/// The guide and the two player hosts keep the pull-down: over a picture the
/// menu must be absent until asked for, which is the whole of the owner's original
/// instruction for those screens.
///
/// ## What "a dead end" means, and why this is not a list of rows
///
/// An earlier reading of this work named the exact row on each screen where Up
/// runs out: the guide's channel column, the guide's filter rail, the tabs on
/// Favourites. Two of those three were off by one row -- Favourites' tabs
/// already hand Up to the header's own buttons, and the guide's filter rail
/// already hands Up to the toolbar above it -- and a list of rows would have
/// put the menu one row below the real edge on both, which is worse than not
/// having it: the viewer would get the menu while there was still somewhere
/// above to go.
///
/// So the question is asked of the focus system rather than of a list. A key
/// that nobody handled bubbles to the [Focus] this widget wraps the screen in,
/// and the handler asks the traversal policy whether anything is above the
/// ring. **Something above: move there, exactly as the default
/// `DirectionalFocusAction` would have.** Nothing above: that press is the dead
/// end, wherever it happens to be, and the menu comes down. A screen gaining or
/// losing a header row cannot desync this, because there is nothing to keep in
/// step. Docked, the same question is asked, and the pill IS the thing above
/// the top row, so the traversal lands on it; if the traversal cannot see it
/// (a nested focus scope, an unlaid list), the ring is put on its first entry
/// by hand.
///
/// The traversal call is the same one Flutter's own action makes
/// (`primaryFocus.focusInDirection`), including its text-field exemption, so a
/// screen that relies on default Up traversal behaves exactly as it did.
///
/// ## What this deliberately does NOT do
///
///  * **No cue.** [TopMenuDrawer.cueVisible] is false on every surface here.
///    The lip is the paused-video affordance the owner asked for -- *"when video is
///    paused, the more subtle context clue should show up"* -- and a chevron
///    permanently stuck to the top of the guide is a new piece of furniture he
///    did not ask for.
///  * **No stream teardown.** The hosts' `_onTopMenuChoice` releases the
///    server's transcode and its tuner before it navigates. Nothing this
///    widget wraps is holding either, so the plan is just the navigation:
///    `go` home, then the entry's own pushes. See [TopMenuNavigation] for why
///    both halves are load bearing.
class TopMenuSurface extends StatefulWidget {
  const TopMenuSurface({
    super.key,
    required this.child,
    this.enabled = true,
    this.docked = false,
    this.knownHasLiveTv = false,
    this.knownHasLibraries = false,
  });

  /// The screen. Drawn under the menu, and never removed: the menu is a layer
  /// over it, not a replacement for it.
  final Widget child;

  /// False while the screen has something else of its own on top -- the
  /// guide's jump panel is the shipped case. A second panel over the first is
  /// two things owning the remote, and the one underneath is the one the
  /// viewer cannot see to get out of.
  ///
  /// Read at FIRE time, like [ModalRoute.isCurrent] below, and for the same
  /// reason: a cached answer is a wrong answer by the time the key arrives.
  final bool enabled;

  /// True: the pill is drawn at rest by a [TopMenuBar] the screen places in
  /// its header, and nothing slides. False: the pull-down. See the class
  /// note. A screen that says true and places no [TopMenuBar] has no menu at
  /// all, which is why every docked screen's test looks for the bar.
  final bool docked;

  /// What the screen knows by construction, whatever the cold-start memo says.
  /// See [NavAvailabilityMemo].
  final bool knownHasLiveTv;
  final bool knownHasLibraries;

  /// Where the home bar is docked rather than pulled down: the television.
  /// One place for the rule, so the screens agree with each other.
  static bool get docksOnThisDevice => PlatformDetection.isTV;

  /// Bring the menu down over whatever screen [context] sits in, or, docked,
  /// put the ring on the bar.
  ///
  /// False when there is no surface above [context], when the surface is
  /// disabled, or when the route it is on is covered -- and a false answer
  /// means the caller must do whatever it did before, never that the press is
  /// spent. A press that opens nothing and does nothing else is the dead
  /// remote the owner ruled out.
  static bool open(BuildContext context) =>
      context.findAncestorStateOfType<TopMenuSurfaceState>()?.open() ?? false;

  /// Whether the pull-down is currently down over [context]. For a screen
  /// that needs to stand out of the way while it is. Always false on a docked
  /// surface: a bar at rest owns nothing.
  static bool isOpen(BuildContext context) =>
      context.findAncestorStateOfType<TopMenuSurfaceState>()?.isOpen ?? false;

  @override
  State<TopMenuSurface> createState() => TopMenuSurfaceState();
}

/// Public only so [TopMenuSurface.open] can find it by type.
class TopMenuSurfaceState extends State<TopMenuSurface> {
  final _controller = TopMenuController();

  /// The docked pill, when a [TopMenuBar] has drawn one.
  final _bar = GlobalKey<TopMenuPillState>();

  /// Where the ring was standing when the menu came down, or when it walked
  /// up onto the docked bar.
  ///
  /// **Closing the menu takes the last focusable thing out of the tree and
  /// SOMETHING has to take the ring back**, or the remote goes dead -- the
  /// same rule the hosts solve with their own `_onMenu`. A host knows where to
  /// put it back (on the video); a browse screen does not, so the answer is
  /// remembered rather than guessed. Docked, it is the fallback for Down when
  /// the traversal policy cannot find the row the viewer came from.
  FocusNode? _ringWasOn;

  bool get isOpen => !widget.docked && _controller.isOpen;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool open() {
    if (!mounted || !widget.enabled) return false;
    if (widget.docked) return _focusBar();
    // Already down is a success: a viewer pressing Up twice is trying to get
    // INTO the menu, which is [TopMenuController.open]'s own rule.
    if (_controller.isOpen) return true;
    if (!_routeIsCurrent()) return false;
    _ringWasOn = FocusManager.instance.primaryFocus;
    setState(_controller.open);
    return true;
  }

  /// FOCUS TRAP, measured on this codebase and written up in
  /// `deferred_focus_guard.dart`: a screen that is covered still owns its
  /// callbacks, and a global one fired from underneath puts the ring on a
  /// screen the viewer cannot see. Asked HERE, at fire time, never cached at
  /// build time.
  bool _routeIsCurrent() {
    final route = ModalRoute.of(context);
    return route == null || route.isCurrent;
  }

  bool _barHolds(FocusNode? node) => _bar.currentState?.holds(node) ?? false;

  /// Docked: put the ring on the bar's first entry, remembering where it was.
  bool _focusBar() {
    if (!_routeIsCurrent()) return false;
    final bar = _bar.currentState;
    if (bar == null) return false;
    final focused = FocusManager.instance.primaryFocus;
    if (bar.holds(focused)) return true;
    if (!bar.focusFirst()) return false;
    _ringWasOn = focused;
    return true;
  }

  /// Docked, Down on the bar: back down into the screen.
  ///
  /// THE ROW THE RING WALKED UP FROM, FIRST. It is remembered on the way up
  /// ([_onKey], [_focusBar]) and it is what the viewer means by Down: the
  /// home screen's toolbar does the same with its `_previousFocus`. The
  /// traversal policy is the fallback, for a bar the ring reached some other
  /// way, and it is not the first choice for a measured reason: on a section
  /// screen `LiveTvSectionTraversalPolicy` can HOLD a move for a frame and
  /// report it done, so at this instant the ring is still on the bar, and
  /// the held move then lands on whichever card is nearest below rather than
  /// on the row the viewer left (seen once in the closure run,
  /// `recordings_home_bar_test.dart`, Down landing on an unlabelled node).
  /// Wrapped for the same reason the Up path is: `FocusNode.rect` throws on
  /// a box that has not been laid out, and a throw here is a dead press.
  void _leaveBar() {
    final node = _ringWasOn;
    _ringWasOn = null;
    if (node != null &&
        node.context != null &&
        node.canRequestFocus &&
        !_barHolds(node)) {
      node.requestFocus();
      return;
    }
    final focused = FocusManager.instance.primaryFocus;
    if (focused == null || !_barHolds(focused)) return;
    try {
      focused.focusInDirection(TraversalDirection.down);
    } catch (_) {
      // Nothing below that can be measured yet. The press is spent, but the
      // ring is still on the bar and every other key still works there.
    }
  }

  void _dismiss() {
    if (!_controller.isOpen) return;
    setState(_controller.close);
    final node = _ringWasOn;
    _ringWasOn = null;
    if (node == null || node.context == null || !node.canRequestFocus) {
      // Nothing to go back to. Better the screen's own first stop than
      // nowhere: `previousFocus` at least leaves the ring somewhere on this
      // screen rather than on whatever is underneath it.
      FocusScope.of(context).previousFocus();
      return;
    }
    node.requestFocus();
  }

  void _onChoose(NavEntry entry) {
    final plan = topMenuNavigationFor(entry);
    if (plan == null) return;
    if (!widget.docked) _dismiss();
    if (!mounted) return;
    final router = GoRouter.maybeOf(context);
    // A screen mounted without a router (every widget test of one) has
    // nowhere to go; closing the menu is still the right half of the answer.
    if (router == null) return;
    // Docked, the entry for the screen the viewer is already on does nothing,
    // the same as the home screen's toolbar: reloading Recordings from the
    // Recordings bar is a flash of empty screen for no destination.
    if (widget.docked && _alreadyAt(router, plan)) return;
    // Home first, so Back from wherever this lands stays inside the app. See
    // [TopMenuNavigation] for the Apple TV root-Back rule that makes a flat
    // `go` to a top-level route a way out of the app.
    router.go(TopMenuNavigation.goTo);
    for (final route in plan.pushes) {
      router.push(route);
    }
  }

  static bool _alreadyAt(GoRouter router, TopMenuNavigation plan) {
    final target =
        plan.pushes.isEmpty ? TopMenuNavigation.goTo : plan.pushes.last;
    try {
      return router.state.uri.path == target;
    } catch (_) {
      return false;
    }
  }

  /// Everything the screen underneath did not handle.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;

    if (isOpen) {
      // Back puts it away rather than popping the screen out from under it.
      // The tiles already take Down, Left, Right, Up and Select, so this is
      // the only press that can reach here while the menu is down -- and
      // without it the viewer's way out of the menu is a way off the screen.
      if (key.isBackKey) {
        _dismiss();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (!key.isUpKey) return KeyEventResult.ignored;
    final focused = FocusManager.instance.primaryFocus;
    final focusedContext = focused?.context;
    if (focused == null || focusedContext == null) {
      return KeyEventResult.ignored;
    }
    // `DirectionalFocusAction`'s own exemption: a text field owns its arrows.
    if (focusedContext.widget is EditableText) return KeyEventResult.ignored;
    // On the bar there is nothing above; the tile takes Up itself, and this
    // is only for a press that somehow got past it.
    if (widget.docked && _barHolds(focused)) return KeyEventResult.handled;
    // Exactly what the default action would have done, done here so the
    // answer to "was there anything above?" is the traversal policy's rather
    // than a hand-kept list of top rows.
    // WRAPPED, BECAUSE THIS THROWS AND THE PRESS IS THEN LOST.
    //
    // the owner, 2026-09-20, of the Recording Manager: "cant get to the nav bar at
    // the top". Up is the gesture that brings this menu down, and it goes
    // through the line below. `focusInDirection` walks the focus tree asking
    // each candidate for its rectangle, and `FocusNode.rect` throws
    //     Bad state: RenderBox was not laid out: RenderTransform
    // whenever a candidate's render object has not been laid out yet -- a
    // focused card inside a lazy list that is still building, which is
    // ordinary on a long screen. The app has produced exactly that stack from
    // this call path, out of DirectionalFocusAction, on the Recordings
    // screen. When it throws here the whole key handler unwinds, the press is
    // swallowed, and the viewer presses Up on a screen whose menu never
    // arrives.
    //
    // A THROW IS TREATED AS "NOTHING ABOVE", which is the honest reading: the
    // traversal could not find anywhere to go. So the menu comes down, which
    // is what the viewer wanted. Five lines, no pixels changed, and it covers
    // every screen in the app rather than the one that reported it.
    // Docked: remembered BEFORE the move, not after it landed, because the
    // section screens' traversal policy may land it a frame later (see
    // [_leaveBar]). Only [_leaveBar] reads it, and only from the bar, so a
    // move that went somewhere else on the screen costs nothing.
    if (widget.docked) _ringWasOn = focused;
    bool movedUp;
    try {
      movedUp = focused.focusInDirection(TraversalDirection.up);
    } catch (_) {
      movedUp = false;
    }
    if (movedUp) return KeyEventResult.handled;
    return open() ? KeyEventResult.handled : KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final child = widget.docked
        ? widget.child
        : Stack(
            fit: StackFit.expand,
            children: [
              widget.child,
              TopMenuDrawer(
                controller: _controller,
                // No lip. See the class note: the cue is the paused-video
                // affordance, and there is no paused video here.
                cueVisible: false,
                knownHasLiveTv: widget.knownHasLiveTv,
                knownHasLibraries: widget.knownHasLibraries,
                onDismiss: _dismiss,
                onChoose: _onChoose,
              ),
            ],
          );
    return Focus(
      // Never a focus target itself, and never in the traversal order: this
      // node exists to watch keys go past, and a ring that could land on it
      // would be a control that does nothing.
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onKey,
      child: child,
    );
  }
}

/// The home bar at rest: the main-menu pill, drawn at the top of a screen in
/// the band the home screen's toolbar pill occupies.
///
/// Placed by the screen as the first thing in its header, inside a docked
/// [TopMenuSurface]; it draws nothing under a surface that is not docked, and
/// nothing with no surface above it, so a screen can place it unconditionally.
///
/// **Same pill, same position.** The pill is [TopMenuPill], the one the
/// pull-down slides in, in the toolbar's own glass ([NavPillGlass] with
/// `overVideo: false`), and its top is [NavPillMetrics.overscanV] below the
/// top of the screen, which is where the toolbar's pill rests and where the
/// pull-down comes to rest. The bar's height is that gap plus the band, the
/// same box the pull-down travels ([TopMenuDrawer.panelHeight]); the screen's
/// own title row follows it with its own spacing.
///
/// **Never the screen's first focus.** Wrapped in [InitialFocusBoundary], so
/// a screen whose initial focus is "the top-left control" still lands on its
/// content rather than on Home. Up from the top row reaches the bar; Down
/// from the bar goes back down. Back is not the bar's business.
class TopMenuBar extends StatelessWidget {
  const TopMenuBar({super.key});

  /// The bar's height: the gap above the pill plus the pill.
  static const double height = TopMenuDrawer.panelHeight;

  /// Test handle for the bar as a whole; the pill inside it is
  /// [topMenuPillKey] and its entries are `top_menu_<id>`, the same as the
  /// pull-down's.
  static const Key barKey = ValueKey<String>('top_menu_bar');

  @override
  Widget build(BuildContext context) {
    final surface = context.findAncestorStateOfType<TopMenuSurfaceState>();
    if (surface == null || !surface.widget.docked) {
      return const SizedBox.shrink();
    }
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    return InitialFocusBoundary(
      child: SizedBox(
        key: barKey,
        height: height,
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: NavPillMetrics.overscanV),
            child: TopMenuPill(
              key: surface._bar,
              overVideo: false,
              neon: isNeon,
              knownHasLiveTv: surface.widget.knownHasLiveTv,
              knownHasLibraries: surface.widget.knownHasLibraries,
              onChoose: surface._onChoose,
              onDown: surface._leaveBar,
            ),
          ),
        ),
      ),
    );
  }
}
