import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/mtv_probe.dart';
import '../screens/livetv/overlay/channel_not_playing.dart' show NoticeButton;
import '../theme/app_theme.dart';
import '../widgets/adaptive/adaptive_glass.dart';
import '../widgets/adaptive/still_frame_backed.dart';
import '../widgets/nav_pill_metrics.dart';
import '../widgets/oled/oled_shift.dart';
import '../../input/remote_play.dart';
import 'live_behind_home.dart';
import '../../util/focus/named_focus_node.dart';

/// A top-menu screen opened OVER a paused programme, as a panel.
///
/// the owner, 2026-09-26: *"the DVR screen should pop up over the paused video so
/// the UI remains unified as different menus come and go"*, and, asked which
/// entries, *"every item"*. So when a player host opens Recordings, Search,
/// Home, Settings or a library list from its top menu, it pauses the picture
/// and pushes the screen with [request] as the route's `extra`. The router
/// ([panelAwarePage], and `liveTvSectionPage` for the Live TV section
/// screens) then builds a [PanelOverPicturePage]: the same screen, over one
/// scrim, over the paused picture, instead of a page that hides the player.
/// Back pops it like any route and the host plays again.
///
/// Design: `.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md`, from the UI
/// consistency audit's section 4.
///
/// What the panel is made of:
///
///  * **The route is not opaque**, so the player route under it keeps
///    painting: its platform view, and over it the paused frame as a Flutter
///    texture (`StillFrameLayer`), which is what a pane in the panel can
///    blur.
///  * **One scrim** ([scrimColor]): the theme's scrim at [scrimAlpha], the
///    value the overlay sheets use, solid under Reduce Transparency and deeper
///    under Increase Contrast ([AppTheme.modalBarrierColor]). The screen's
///    own ground stands aside inside a panel (it asks [isPanel]), so there is
///    one scrim, not the screen's floor on top of it.
///  * **A transparent Scaffold ground** for the screens that never paint one
///    of their own (Settings): the panel's theme sets
///    `scaffoldBackgroundColor` to transparent. A screen that names its own
///    background colour asks [isPanel] instead.
///  * **The same arrival as the overlay sheets**: a 200 ms fade in, 160 ms
///    out (the bar's own collapse), nothing under Reduce Motion.
///  * **Full glass over the still** (D1): while a panel is up, its panes are
///    over the paused picture ([PanelOverPictureOpen]); they draw the full
///    tier while the paused frame is a texture and sheen once the picture
///    moves ([adaptiveGlassTier]). The ground rebuilds its screen when that
///    changes ([PanelOverPictureGround]).
///  * **A visible way back** ([PanelBackToProgramButton]): "Back to the
///    program" in the top left, beside where the toolbar's avatar sits. Back
///    on the remote still closes the panel; the button is for the viewer who
///    does not know that. Up from the top of the screen reaches it.
///
/// **Over a MOVING picture: Home at launch** ([liveBehind], the owner 2026-10-17,
/// `.spec/LIVE-BEHIND-HOME-2026-10-17.md`). The same panel with the last
/// channel playing, silently, behind it. Until the picture moves
/// ([LiveBehindHome.pictureUp]) the panel draws no scrim and no button and
/// Home draws its own ground ([standsAside]), so a channel that never comes
/// leaves Home exactly as it always looks. It arrives at once (it is what the
/// cold open dissolves into). Back, a Play that nothing on Home answers, or
/// the button go to the picture, with its sound.
class PanelOverPicture {
  const PanelOverPicture._({this.live = false});

  /// The `extra` a host pushes a panel with.
  static const PanelOverPicture request = PanelOverPicture._();

  /// The `extra` the launch pushes Home with, over the last channel playing
  /// behind it (`LastChannelBehindHome`).
  static const PanelOverPicture liveBehind = PanelOverPicture._(live: true);

  /// Over a moving picture rather than a paused one.
  final bool live;

  /// Whether a route's `extra` asks for a panel.
  static bool requested(Object? extra) => extra is PanelOverPicture;

  /// Whether [context] is inside a panel over a paused picture.
  static bool isPanel(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_PanelOverPictureScope>() != null;

  /// Whether [context] is inside Home's panel over the last channel playing
  /// behind it ([liveBehind]).
  static bool isLiveBehind(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_PanelOverPictureScope>()?.live ??
      false;

  /// Whether a screen inside a panel lets its own ground (its floor, its
  /// backdrop) stand aside for the picture right now: always over a paused
  /// picture; over a live one only while it moves. Outside a panel, false.
  /// A screen that reads this listens to [LiveBehindHome.pictureUp] when
  /// [isLiveBehind].
  static bool standsAside(BuildContext context) {
    final scope =
        context.getInheritedWidgetOfExactType<_PanelOverPictureScope>();
    if (scope == null) return false;
    return !scope.live || LiveBehindHome.instance.pictureUp.value;
  }

  /// The scrim's alpha over the picture: the overlay sheets' barrier
  /// (`OverlaySheetController.show`), so a panel and a sheet dim the picture
  /// alike (audit 4.1).
  static const double scrimAlpha = 0.70;

  /// The one scrim, with Reduce Transparency and Increase Contrast applied.
  static Color scrimColor() => AppTheme.modalBarrierColor(
    scrim: AppColorScheme.scrim.withValues(alpha: scrimAlpha),
  );

  /// The overlay sheet's fade in (`OverlaySheetController.show`).
  static const Duration openDuration = Duration(milliseconds: 200);

  /// The bar's collapse (`LiveOverlayConstants.collapseToStage0`).
  static const Duration closeDuration = Duration(milliseconds: 160);

  /// Keyed so a test can find the scrim.
  static const Key scrimKey = Key('panel-over-picture-scrim');

  /// Keyed so a test can find the "Back to the program" button.
  static const Key backToProgramKey = Key('panel-back-to-program');

  /// The panel's "Back to the program" button, for a screen whose own header
  /// sits where the floating one would (Settings' title bar, the guide's top
  /// strip): the screen draws this in its header and the floating one stands
  /// aside while it is mounted. The same button, the same focus node (so Up
  /// from the top of the screen still reaches it) and the same close. Null
  /// outside a panel.
  /// Whether [node] is a "Back to the program" button a screen draws in its
  /// own header ([backButtonFor]). A header that has its own key handling
  /// (the main-menu toolbar) lets Down from it through, so the panel puts
  /// the ring back where it was before Up carried it there.
  static bool isBackButtonNode(FocusNode? node) =>
      node != null && _inlineNodes.contains(node);

  static final Set<FocusNode> _inlineNodes = <FocusNode>{};

  static Widget? backButtonFor(BuildContext context) {
    final scope =
        context.getInheritedWidgetOfExactType<_PanelOverPictureScope>();
    if (scope == null) return null;
    return _InlineBackButton(scope: scope);
  }
}

/// The page for a route that may be opened as a panel: a
/// [PanelOverPicturePage] when the push asked for one, the app's ordinary
/// page otherwise (what go_router builds for a `builder:` route).
Page<void> panelAwarePage({
  required GoRouterState state,
  required Widget child,
}) {
  final extra = state.extra;
  if (extra is PanelOverPicture) {
    return PanelOverPicturePage(
      key: state.pageKey,
      name: state.name ?? state.path,
      live: extra.live,
      child: child,
    );
  }
  return MaterialPage<void>(
    key: state.pageKey,
    name: state.name ?? state.path,
    arguments: <String, String>{
      ...state.pathParameters,
      ...state.uri.queryParameters,
    },
    restorationId: state.pageKey.value,
    child: child,
  );
}

/// A screen as a panel over the paused picture. See [PanelOverPicture].
///
/// One page type for its whole life, as `LiveTvSectionPage` is: go_router
/// rebuilds its pages on every stack change and the Navigator keeps a route
/// only when the new page has the same runtime type and key. The request is
/// the route's `extra`, which go_router keeps with the match, so every
/// rebuild answers the same.
class PanelOverPicturePage extends Page<void> {
  const PanelOverPicturePage({
    required this.child,
    super.key,
    super.name,
    this.live = false,
  });

  final Widget child;

  /// Over the last channel playing behind Home ([PanelOverPicture.liveBehind]).
  final bool live;

  @override
  Route<void> createRoute(BuildContext context) =>
      _PanelOverPictureRoute(page: this);
}

class _PanelOverPictureRoute extends PageRoute<void> {
  _PanelOverPictureRoute({required PanelOverPicturePage page})
    : super(settings: page);

  PanelOverPicturePage get _page => settings as PanelOverPicturePage;

  /// Reduce Motion, read the way `systemReduceMotion` does (Apple TV sets the
  /// dispatcher's reduceMotion bit, not MediaQuery's disableAnimations), and
  /// VoiceOver or Switch Control, which take the instant path as well.
  static bool get _instant {
    final f = WidgetsBinding.instance.platformDispatcher.accessibilityFeatures;
    return f.reduceMotion || f.disableAnimations || f.accessibleNavigation;
  }

  @override
  bool get opaque => false;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  /// Home over the channel at launch arrives at once: it is what the cold
  /// open hands off into, and under it is the channel's own black loading
  /// screen, which a fade would show.
  @override
  Duration get transitionDuration => _instant || _page.live
      ? Duration.zero
      : PanelOverPicture.openDuration;

  @override
  Duration get reverseTransitionDuration =>
      _instant ? Duration.zero : PanelOverPicture.closeDuration;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => PanelOverPictureGround(live: _page.live, child: _page.child);

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeTransition(opacity: animation, child: child);

  @override
  String get debugLabel => '${super.debugLabel}(panel ${_page.name})';
}

class _PanelOverPictureScope extends InheritedWidget {
  const _PanelOverPictureScope({
    required super.child,
    required this.register,
    required this.unregister,
    required this.onBack,
    required this.live,
  });

  /// Over the last channel playing behind Home.
  final bool live;

  /// A screen's own button ([PanelOverPicture.backButtonFor]) hands its
  /// node to the ground while it is mounted, and the floating one stands
  /// aside. One node per button: a node handed from one Focus to another
  /// across frames ends up attached to neither.
  final void Function(FocusNode node) register;
  final void Function(FocusNode node) unregister;
  final VoidCallback onBack;


  @override
  bool updateShouldNotify(_PanelOverPictureScope oldWidget) => false;
}

/// The panel's ground: the one scrim, and the screen over it on a
/// transparent Scaffold ground. Everything under it answers
/// [PanelOverPicture.isPanel] with true.
///
/// It also holds the panel's glass: while it is mounted the app counts a
/// panel open over the paused picture ([PanelOverPictureOpen]), so every
/// pane in it resolves its tier against the still ([adaptiveGlassTier]);
/// and when the still comes or goes ([StillFrameBacked]: the capture landing
/// a moment after the panel opened, or the picture moving again behind it)
/// it rebuilds the screen under it once, so every pane draws the tier that
/// is true now. A pane's tier is read when it builds, and nothing else would
/// tell it the picture behind it changed.
class PanelOverPictureGround extends StatefulWidget {
  const PanelOverPictureGround({
    super.key,
    required this.child,
    this.live = false,
  });

  final Widget child;

  /// Over the last channel playing behind Home ([PanelOverPicture.liveBehind]):
  /// the scrim, the button and the glass's "over the picture" count follow
  /// [LiveBehindHome.pictureUp] instead of being there from the start.
  final bool live;

  @override
  State<PanelOverPictureGround> createState() => _PanelOverPictureGroundState();
}

class _PanelOverPictureGroundState extends State<PanelOverPictureGround> {
  /// Whether this panel counts in [PanelOverPictureOpen] now: from the start
  /// over a paused picture; over a live one only while it moves, so Home's
  /// panes draw the tier they always do over Home's own ground until then.
  bool _counted = false;

  bool get _pictureShows =>
      !widget.live || LiveBehindHome.instance.pictureUp.value;

  void _syncCount() {
    final want = _pictureShows;
    if (want == _counted) return;
    _counted = want;
    if (want) {
      PanelOverPictureOpen.opened();
    } else {
      PanelOverPictureOpen.closed();
    }
  }

  @override
  void initState() {
    super.initState();
    _syncCount();
    StillFrameBacked.value.addListener(_onBackedChanged);
    if (widget.live) {
      LiveBehindHome.instance.pictureUp.addListener(_onLivePictureChanged);
    }
    _floatingNode.addListener(_onBackFocus);
    HardwareKeyboard.instance.addHandler(_noteKey);
    _probe('open${widget.live ? ' live' : ''}');
  }

  /// The channel behind Home began to move, or stopped: the scrim and the
  /// button come or go (in [build]), and every pane redraws at the tier
  /// that is true now, as for a still that comes or goes.
  void _onLivePictureChanged() {
    if (!mounted) return;
    // Heard from a player's dispose while the frame tears its route down
    // (the stack replaced under Home, a Top Shelf jump): the tree is locked
    // until the frame ends, so the redraw waits for that.
    final scheduler = SchedulerBinding.instance;
    if (scheduler.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      scheduler.addPostFrameCallback((_) => _onLivePictureChanged());
      return;
    }
    _syncCount();
    setState(() {});
    _onBackedChanged();
  }

  @override
  void dispose() {
    StillFrameBacked.value.removeListener(_onBackedChanged);
    LiveBehindHome.instance.pictureUp.removeListener(_onLivePictureChanged);
    if (_counted) PanelOverPictureOpen.closed();
    _counted = false;
    HardwareKeyboard.instance.removeHandler(_noteKey);
    _floatingNode.removeListener(_onBackFocus);
    _inlineNode?.removeListener(_onBackFocus);
    _floatingNode.dispose();
    _placedByScreen.dispose();
    super.dispose();
  }

  void _probe(String why) {
    mtvProbe('MTV-GLASS panel $why still=${StillFrameBacked.isBacked ? 1 : 0} '
        'tier=${adaptiveGlassTier().name}');
  }

  bool _rebuildQueued = false;

  /// [StillFrameBacked] changes from inside the host's build (the still
  /// layer reports as it builds and as it goes), where marking this subtree
  /// dirty is not allowed; so the rebuild waits for the end of that frame.
  void _onBackedChanged() {
    if (!mounted || _rebuildQueued) return;
    _rebuildQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _rebuildQueued = false;
      if (!mounted) return;
      _probe('still-changed');
      // Every pane under here read its tier when it last built. Once per
      // change, so the cost is one rebuild of the screen, not one per frame.
      void rebuild(Element element) {
        element.markNeedsBuild();
        element.visitChildren(rebuild);
      }

      (context as Element).visitChildren(rebuild);
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  /// The "Back to the program" button's node. Owned here so the ground can
  /// hand it the ring when Up finds nothing above the top of the screen.
  final FocusNode _floatingNode =
      NamedFocusNode(debugLabel: 'PanelOverPicture.back');

  /// The node of a button a screen draws in its own header, while mounted.
  FocusNode? _inlineNode;

  /// The button on screen now: the screen's own, or the floating one.
  FocusNode get _backNode => _inlineNode ?? _floatingNode;

  void _registerInline(FocusNode node) {
    if (!mounted) return;
    _inlineNode?.removeListener(_onBackFocus);
    node.addListener(_onBackFocus);
    _inlineNode = node;
    _placedByScreen.value = 1;
  }

  void _unregisterInline(FocusNode node) {
    node.removeListener(_onBackFocus);
    if (_inlineNode != node) return;
    _inlineNode = null;
    // After the frame: this runs while the screen's button is being torn
    // down, when the floating one may not be rebuilt yet.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _inlineNode == null) _placedByScreen.value = 0;
    });
  }

  /// When the viewer last pressed a key, so the button can tell a move the
  /// viewer made (Up onto it) from the screen's own start-up focus landing
  /// on it because it is the first control at the top left.
  Duration? _lastKeyAt;
  final Stopwatch _clock = Stopwatch()..start();

  bool _noteKey(KeyEvent event) {
    if (event is KeyDownEvent || event is KeyRepeatEvent) {
      _lastKeyAt = _clock.elapsed;
    }
    if (event is KeyDownEvent && event.logicalKey.isUpKey) _watchUp();
    return false;
  }

  /// UP THAT WENT NOWHERE GOES TO THE BUTTON. The screens under a panel were
  /// written with nothing above their top: most of them swallow Up there
  /// (Home's top row, the toolbar's pill, the Settings search field), so an
  /// Up that bubbles up to [_onKey] unanswered is the exception, not the
  /// rule. So the ground watches every Up press the viewer makes inside this
  /// panel, and when it has left the ring exactly where it was, the next
  /// place up is this button. Nothing is taken from a screen that uses Up:
  /// if the ring moved, or a dialog over the panel holds it, this does
  /// nothing.
  void _watchUp() {
    final from = FocusManager.instance.primaryFocus;
    if (from == null || from == _backNode) return;
    final fromContext = from.context;
    if (fromContext == null || !mounted) return;
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) return;
    if (ModalRoute.of(fromContext) != route) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (FocusManager.instance.primaryFocus != from) return;
      if (!_backNode.canRequestFocus || _backNode.context == null) return;
      _cameFrom = from;
      _lastKeyAt = _clock.elapsed;
      _backNode.requestFocus();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  /// The button never takes the ring by itself (HIG Focus and selection:
  /// "Avoid changing focus without people's interaction"). A screen that
  /// opens with nothing of its own to focus falls back to the first control
  /// in reading order, which is this one; that is handed straight on to the
  /// screen's own first control. Arriving from a key press is the viewer's
  /// move and stays.
  void _onBackFocus() {
    if (!_backNode.hasPrimaryFocus) return;
    final last = _lastKeyAt;
    if (last != null &&
        _clock.elapsed - last < const Duration(milliseconds: 500)) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_backNode.hasPrimaryFocus) return;
      final first = _firstOfScreen();
      if (first != null) {
        mtvProbe('MTV-PANEL back-button gave back unasked focus');
        first.requestFocus();
      }
    });
  }

  /// The screen's first control, the button left out.
  FocusNode? _firstOfScreen() {
    final scope = _backNode.nearestScope;
    if (scope == null) return null;
    final candidates = scope.traversalDescendants
        .where((n) =>
            n != _backNode &&
            n is! FocusScopeNode &&
            n.canRequestFocus &&
            n.context != null &&
            !n.rect.isEmpty)
        .toList();
    if (candidates.isEmpty) return null;
    // Reading order, as the default first focus would have chosen.
    candidates.sort((a, b) {
      final dy = a.rect.top.compareTo(b.rect.top);
      return dy != 0 ? dy : a.rect.left.compareTo(b.rect.left);
    });
    return candidates.first;
  }

  /// A screen drawing the button in its own header
  /// ([PanelOverPicture.backButtonFor]) hides the floating one.
  final ValueNotifier<int> _placedByScreen = ValueNotifier<int>(0);

  /// Where the ring was when Up carried it to the button, so Down puts it
  /// back on the row the viewer came from instead of wherever geometry says.
  FocusNode? _cameFrom;

  /// Closes the panel the way Back on the remote does: the route pops (its
  /// screen's own PopScope still has its say), the host under it takes the
  /// mark off and plays again (`.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md`
  /// "Back").
  void _backToProgram() {
    mtvProbe('MTV-PANEL back-button');
    Navigator.of(context).maybePop();
  }

  /// Up that nothing in the screen answered. the owner, 2026-10-05 (HIG audit
  /// section 5 item 4: "YES, a visible Back to the program button"): the
  /// button has to be reachable, and the screens under it were written with
  /// nothing above their top row, so some of them sit in traversal groups the
  /// default directional move never leaves. So: the move the app's own
  /// directional action would make, and when there is nothing above, the
  /// button. Only Up that reached here unanswered: a screen that uses Up for
  /// itself (the toolbar's music bar, a list's own edge rule) keeps it.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null) return KeyEventResult.ignored;
    final key = event.logicalKey;
    // Over the channel behind Home, a Play that nothing on Home answered (a
    // card answers it first: Play plays the thing with focus, the owner
    // 2026-09-24) goes to the picture.
    if (widget.live && event is KeyDownEvent && RemotePlay.isPlayKey(key)) {
      mtvProbe('MTV-PANEL live play: to the picture');
      _backToProgram();
      return KeyEventResult.handled;
    }
    if (primary == _backNode) {
      if (!key.isDownKey) return KeyEventResult.ignored;
      final back = _cameFrom;
      _cameFrom = null;
      if (back != null &&
          back != _backNode &&
          back is! FocusScopeNode &&
          back.context != null &&
          back.canRequestFocus) {
        back.requestFocus();
        return KeyEventResult.handled;
      }
      if (primary.focusInDirection(TraversalDirection.down)) {
        return KeyEventResult.handled;
      }
      // Nothing below by geometry: the screen's own first control.
      final first = _firstOfScreen();
      if (first != null) {
        first.requestFocus();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (!key.isUpKey) return KeyEventResult.ignored;
    if (primary.focusInDirection(TraversalDirection.up)) {
      if (FocusManager.instance.primaryFocus == _backNode) _cameFrom = primary;
      return KeyEventResult.handled;
    }
    if (!_backNode.canRequestFocus || _backNode.context == null) {
      return KeyEventResult.ignored;
    }
    _cameFrom = primary;
    _backNode.requestFocus();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shows = _pictureShows;
    final instant = WidgetsBinding
            .instance.platformDispatcher.accessibilityFeatures.reduceMotion ||
        MediaQuery.maybeDisableAnimationsOf(context) == true;
    return Stack(
      fit: StackFit.expand,
      children: [
        // Over a live picture there is no flat scrim: Home's own gradient is
        // the one dimming, at the person's brightness (home_screen.dart,
        // behindHomeScrimAlphas). the owner, 2026-10-17: the 70 % here on top of
        // it was "slightly too dim, can barely tell it's there".
        AnimatedOpacity(
          opacity: shows && !widget.live ? 1 : 0,
          duration: instant ? Duration.zero : LiveBehindHomeGround.fade,
          child: ColoredBox(
            key: PanelOverPicture.scrimKey,
            color: PanelOverPicture.scrimColor(),
            child: const SizedBox.expand(),
          ),
        ),
        // OLED protection: the screen and its button move; the scrim, and the
        // picture under it, stay (oled_shift.dart).
        OledPage(child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: _onKey,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Theme(
                data: theme.copyWith(
                  scaffoldBackgroundColor: Colors.transparent,
                ),
                child: _PanelOverPictureScope(
                  register: _registerInline,
                  unregister: _unregisterInline,
                  onBack: _backToProgram,
                  live: widget.live,
                  child: widget.child,
                ),
              ),
              ValueListenableBuilder<int>(
                valueListenable: _placedByScreen,
                builder: (context, placed, _) => placed > 0 || !shows
                    ? const SizedBox.shrink()
                    : PanelBackToProgramButton(
                        focusNode: _floatingNode,
                        onPressed: _backToProgram,
                      ),
              ),
            ],
          ),
        )),
      ],
    );
  }
}

/// "Back to the program": the visible way out of a panel over the paused
/// picture.
///
/// the owner, 2026-10-05, answering the HIG audit's section 5 item 4: *YES*, a
/// visible button on every panel that opens over the paused picture; Back on
/// the remote still closes them too. HIG Modality, tvOS: "people expect to
/// find a button in the main content view" to dismiss. Without it the only
/// way back to the programme was a remote button the screen never names.
///
/// Where it sits: the toolbar's row, at the pill's own top and height
/// ([NavPillMetrics.overscanV], [NavPillMetrics.bandHeightTv]), just right of
/// the slot the avatar takes at the left end ([NavPillMetrics.safeSideTv] and
/// the toolbar's 44 px start slot), which is empty on every panel screen
/// measured (Home: the avatar, then nothing until the pill; Recordings: the
/// pill alone, its title below). It never takes the ring by itself (HIG Focus
/// and selection: "Avoid changing focus without people's interaction"); Up
/// from the top of the screen reaches it, Down goes back to where the ring
/// was, Select closes the panel.
class PanelBackToProgramButton extends StatelessWidget {
  const PanelBackToProgramButton({
    super.key,
    required this.focusNode,
    required this.onPressed,
  });

  final FocusNode focusNode;
  final VoidCallback onPressed;

  /// The left edge: the safe side, the toolbar's avatar slot, its gap.
  static const double left = NavPillMetrics.safeSideTv + 44 + 14;

  @override
  Widget build(BuildContext context) {
    // Its own Stack, so it can sit in the ground's Stack behind a builder.
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          left: left,
          top: NavPillMetrics.overscanV,
          child: _BackToProgramControl(
            focusNode: focusNode,
            onPressed: onPressed,
          ),
        ),
      ],
    );
  }
}

/// The control itself, wherever it is placed.
class _BackToProgramControl extends StatelessWidget {
  const _BackToProgramControl({
    required this.focusNode,
    required this.onPressed,
  });

  final FocusNode focusNode;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // English when the app's translations are not in the tree (a screen
    // pumped on its own); the app always has them.
    final label =
        Localizations.of<AppLocalizations>(context, AppLocalizations)
                ?.backToTheProgram ??
            'Back to the program';
    // One VoiceOver stop: the button's own words as its name, a button,
    // focusable, and Select from the tap the control already has.
    return MergeSemantics(
      key: PanelOverPicture.backToProgramKey,
      child: Semantics(
        button: true,
        child: NoticeButton(
          focusNode: focusNode,
          label: label,
          icon: Icons.arrow_back_rounded,
          onPressed: onPressed,
          compact: true,
        ),
      ),
    );
  }
}

/// [PanelOverPicture.backButtonFor]: the button in a screen's own header.
class _InlineBackButton extends StatefulWidget {
  const _InlineBackButton({required this.scope});

  final _PanelOverPictureScope scope;

  @override
  State<_InlineBackButton> createState() => _InlineBackButtonState();
}

class _InlineBackButtonState extends State<_InlineBackButton> {
  final FocusNode _node = NamedFocusNode(debugLabel: 'PanelOverPicture.back.inline');
  late final _PanelOverPictureScope _scope = widget.scope;

  @override
  void initState() {
    super.initState();
    PanelOverPicture._inlineNodes.add(_node);
    // After the frame: the ground is building above this when it mounts.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scope.register(_node);
    });
  }

  @override
  void dispose() {
    PanelOverPicture._inlineNodes.remove(_node);
    _scope.unregister(_node);
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _BackToProgramControl(
        focusNode: _node,
        onPressed: _scope.onBack,
      );
}

/// Home's own ground (its floor and backdrop, [ground]) under Home's panel
/// over the picture behind it, until that picture moves
/// ([LiveBehindHome.pictureUp]); it fades out as the picture comes up, back
/// in if the picture is given up, and back in while an item's artwork takes
/// the background over ([LiveBehindHome.takeover]). Outside that panel it is [ground]
/// as it always was.
class LiveBehindHomeGround extends StatelessWidget {
  const LiveBehindHomeGround({super.key, required this.ground});

  /// The cross-fade between Home's ground and the picture.
  static const Duration fade = Duration(milliseconds: 400);

  /// Keyed so a test can find it.
  static const Key groundKey = Key('live-behind-home-ground');

  final Widget ground;

  @override
  Widget build(BuildContext context) {
    if (!PanelOverPicture.isLiveBehind(context)) return ground;
    final instant = WidgetsBinding
            .instance.platformDispatcher.accessibilityFeatures.reduceMotion ||
        MediaQuery.maybeDisableAnimationsOf(context) == true;
    final behind = LiveBehindHome.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([behind.pictureUp, behind.takeover]),
      builder: (context, child) => IgnorePointer(
        child: AnimatedOpacity(
          key: groundKey,
          // Home's own ground while there is no picture, and while an item's
          // artwork has taken the background over (the hover takeover).
          opacity: behind.pictureUp.value && !behind.takeover.value ? 0 : 1,
          duration: instant ? Duration.zero : fade,
          child: child,
        ),
      ),
      child: ground,
    );
  }
}
