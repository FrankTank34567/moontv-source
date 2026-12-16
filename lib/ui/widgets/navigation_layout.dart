import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../../util/system_motion.dart';
import '../../util/overlay_color_palette.dart';
import 'adaptive/adaptive_layout.dart';
import 'adaptive/phone_layout_choices.dart';
import 'download_progress_bar.dart';
import 'left_sidebar.dart';
import 'mobile_bottom_nav_bar.dart';
import 'top_toolbar.dart';

import 'dart:async';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import '../../data/models/aggregated_item.dart';
import '../../l10n/app_localizations.dart';
import '../../util/focus/dpad_keys.dart';
import '../navigation/app_router.dart';
import '../navigation/destinations.dart';
import '../navigation/route_stack.dart';
import '../../util/focus/named_focus_node.dart';

class NavigationLayout extends StatefulWidget {
  final String? activeRoute;
  final Widget child;
  final bool showBackButton;
  final bool showNavigationChrome;

  /// Keep the top toolbar fixed instead of letting it translate away as the
  /// content scrolls. No effect off-TV, where the toolbar is already fixed.
  final bool pinTopToolbar;

  static bool get allowBottomNavbar =>
      PlatformDetection.useMobileUi && !PlatformDetection.isWeb;

  /// True where the navigation is the labelled bottom tab bar whatever the
  /// stored position says: iOS in compact width ([PhoneLayoutChoices], the owner's
  /// decision 8.1 of 2026-10-05), and an iPhone in compact height (a Pro Max
  /// held sideways is regular width; iOS keeps an iPhone's tab bar at the
  /// bottom, and the alternative was the unlabelled icon pill of HIG audit
  /// H3). Everywhere else [usesTopTabBar] holds instead, the iPhone Duo's
  /// inner display included. Never on a television, which has no
  /// [AdaptiveLayout]. Reads the
  /// layout without registering a dependency, so focus handlers and
  /// post-frame callbacks may ask too; a build that must follow a class
  /// change depends on [AdaptiveLayout] itself.
  static bool usesLabelledTabBar(BuildContext context) {
    if (!PhoneLayoutChoices.labelledBottomTabBarHere) return false;
    final scope = context.getInheritedWidgetOfExactType<AdaptiveLayout>();
    if (scope == null) return false;
    return !_topBarRoom(scope.data);
  }

  /// True on an iPad in regular width, and in any window that is regular in
  /// both directions (the inner display of an iPhone Duo): the same five
  /// labelled tabs as the phone, in a bar near the top that turns into a
  /// sidebar (HIG audit H3; HIG Tab bars, iPadOS). Never on a television.
  static bool usesTopTabBar(BuildContext context) {
    if (!PhoneLayoutChoices.labelledBottomTabBarHere) return false;
    final scope = context.getInheritedWidgetOfExactType<AdaptiveLayout>();
    return scope != null && _topBarRoom(scope.data);
  }

  /// Room for the iPad's top bar: regular width, and either an iPad (whose
  /// windows always had it, so no iPad window changes) or regular height.
  ///
  /// Until 2026-11-21 this asked "an iPad?" alone, so the iPhone Duo's inner
  /// display, regular in both directions like an iPad mini, kept the phone's
  /// bottom bar. Apple, "Prepare your app for iPhone Duo" (tech talk 111461):
  /// "On the inner display ... it has regular horizontal and vertical size
  /// classes", "you can opt into a sidebar"; and "Don't use
  /// userInterfaceIdiom ... for layout decisions" (Preparing your app for
  /// iPhone Duo). A Pro Max held sideways is regular width but compact
  /// height, so it keeps the bottom bar as before.
  static bool _topBarRoom(AdaptiveLayoutData data) =>
      data.isRegularWidth && (data.isPad || data.isRegularInBoth);

  /// True where the iPad's labelled tabs are the side rail: regular width,
  /// a landscape window, and the viewer has not turned the full sidebar on
  /// (`.spec/HOME-REDESIGN-2026-10-24.md` section 9.4, "a side rail in
  /// landscape"; HIG Sidebars, iPadOS). A portrait iPad keeps the top bar and
  /// every compact window the bottom bar. Never on a television, which has no
  /// [AdaptiveLayout]. Reads without registering a dependency, as
  /// [usesLabelledTabBar] does.
  static bool usesSideRail(BuildContext context) {
    if (!usesTopTabBar(context)) return false;
    if (MobileBottomNavBar.sidebarShown.value) return false;
    final size = context.getInheritedWidgetOfExactType<AdaptiveLayout>()!.data.size;
    return size.width > size.height;
  }

  /// True where the iPad's top bar is drawn above the screen: regular width,
  /// neither the rail nor the sidebar. Reads without registering a
  /// dependency.
  static bool drawsTopTabBar(BuildContext context) =>
      usesTopTabBar(context) &&
      !MobileBottomNavBar.sidebarShown.value &&
      !usesSideRail(context);

  /// Either labelled tab bar: every iPhone and iPad window.
  static bool usesAnyTabBar(BuildContext context) =>
      usesLabelledTabBar(context) || usesTopTabBar(context);

  /// The places that are tabs of the labelled bars. At one of these the
  /// screen is the tab's own root and has nowhere to go back to.
  static const Set<String> tabRoots = <String>{
    Destinations.home,
    Destinations.liveTvGuide,
    Destinations.liveTvRecordings,
    Destinations.search,
  };

  /// True when [route] (or, without one, the router's current path) is a
  /// tab's root and a labelled tab bar is drawn: such a screen draws no Back.
  ///
  /// HIG audit H14; HIG Tab bars (tabs are peers) and Toolbars (Back only
  /// where there is somewhere to go back to). Measured on 2026-10-05: the
  /// Guide tab's arrow landed on Home while the bar still said Guide. Always
  /// false on a television, which has no labelled tab bar.
  ///
  /// A tab's route is its root only when nothing but other tabs' roots lies
  /// under it. The tabs push (`navigateTopLevel`), so Home, then the Guide
  /// tab, is a stack of two roots and the Guide has nowhere to go back to;
  /// but the guide opened from Home's Live TV tile sits on a live channel
  /// (`navigateToGuide`), and there Back must stay, or the picture under it
  /// would keep playing with no way back to it.
  static bool isTabRoot(BuildContext context, [String? route]) {
    if (!usesAnyTabBar(context)) return false;
    final path = route ?? currentPath(context);
    if (path == null || !tabRoots.contains(path)) return false;
    final stack = _routeStack(context);
    if (stack == null) return true;
    final at = stack.lastIndexOf(path);
    final below = at < 0 ? stack : stack.sublist(0, at);
    return below.every(tabRoots.contains);
  }

  static List<String>? _routeStack(BuildContext context) {
    try {
      final router = GoRouter.maybeOf(context);
      if (router == null) return null;
      return routeStackLocations(router.routerDelegate.currentConfiguration);
    } catch (_) {
      return null;
    }
  }

  /// The router's current path, or null outside a router.
  static String? currentPath(BuildContext context) {
    try {
      return GoRouterState.of(context).uri.path;
    } catch (_) {
      return null;
    }
  }

  /// Where the navigation really is for [context]: on iPhone and iPad a
  /// labelled tab bar that takes its own room ([NavbarPosition.bottom]: the
  /// bar sits beside the content, never over it, so a screen reserves
  /// nothing for it, whether it is at the bottom, at the top of an iPad or
  /// the iPad's sidebar), otherwise the stored position. Screens that leave
  /// room for the bar or route focus to it ask this, never the preference
  /// alone, so a phone that shows the bottom bar never reserves room for a top
  /// pill it does not draw.
  static NavbarPosition effectivePosition(BuildContext context) {
    if (usesAnyTabBar(context)) return NavbarPosition.bottom;
    return sanitizeNavbarPosition(
      GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition),
    );
  }

  static List<NavbarPosition> get availableNavbarPositions => <NavbarPosition>[
    NavbarPosition.top,
    NavbarPosition.left,
    if (allowBottomNavbar) NavbarPosition.bottom,
  ];

  static NavbarPosition sanitizeNavbarPosition(NavbarPosition position) {
    if (position == NavbarPosition.bottom && !allowBottomNavbar) {
      return NavbarPosition.top;
    }
    return position;
  }

  static final positionNotifier = ValueNotifier<NavbarPosition?>(
    sanitizeNavbarPosition(
      GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition),
    ),
  );

  static final focusNavbarNotifier = ValueNotifier<VoidCallback?>(null);
  static final focusNavbarAvatarNotifier = ValueNotifier<VoidCallback?>(null);
  static final focusContentFromNavbarNotifier = ValueNotifier<VoidCallback?>(
    null,
  );
  static final focusDetailsPlayButtonNotifier = ValueNotifier<FocusNode?>(null);

  /// True while a media-bar trailer is playing; the toolbar and sidebar fade
  /// out on TV. Focusing chrome cancels the trailer, which fades them back in.
  static final trailerImmersiveNotifier = ValueNotifier<bool>(false);

  const NavigationLayout({
    super.key,
    this.activeRoute,
    required this.child,
    this.showBackButton = false,
    this.showNavigationChrome = true,
    this.pinTopToolbar = false,
  });

  @override
  State<NavigationLayout> createState() => _NavigationLayoutState();
}

class _NavigationLayoutState extends State<NavigationLayout> with WidgetsBindingObserver {
  final _prefs = GetIt.instance<UserPreferences>();
  final _contentFocusNode = NamedFocusNode(debugLabel: 'NavigationContent');
  final ValueNotifier<double> _toolbarScrollOffset = ValueNotifier<double>(0.0);
  late NavbarPosition _position;
  final _playbackManager = GetIt.instance<PlaybackManager>();
  StreamSubscription? _playSub;
  StreamSubscription? _queueSub;

  @override
  void initState() {
    super.initState();
    final storedPosition = _prefs.get(UserPreferences.navbarPosition);
    _position = NavigationLayout.sanitizeNavbarPosition(storedPosition);
    if (_position != storedPosition) {
      _prefs.set(UserPreferences.navbarPosition, _position);
    }
    WidgetsBinding.instance.addObserver(this);
    NavigationLayout.positionNotifier.addListener(_onPositionNotified);
    // The top toolbar grows to host the embedded music bar; rebuild so the
    // content inset tracks that height when playback starts or stops.
    _playSub = _playbackManager.state.playingStream.listen((_) {
      if (mounted) setState(() {});
    });
    _queueSub = _playbackManager.queueService.queueChangedStream.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    NavigationLayout.positionNotifier.removeListener(_onPositionNotified);
    WidgetsBinding.instance.removeObserver(this);
    _playSub?.cancel();
    _queueSub?.cancel();
    _contentFocusNode.dispose();
    _toolbarScrollOffset.dispose();
    super.dispose();
  }

  void _onPositionNotified() {
    final pos = NavigationLayout.positionNotifier.value;
    if (pos != null && pos != _position && mounted) {
      final normalized = NavigationLayout.sanitizeNavbarPosition(pos);
      if (normalized != pos) {
        NavigationLayout.positionNotifier.value = normalized;
      }
      if (_prefs.get(UserPreferences.navbarPosition) != normalized) {
        _prefs.set(UserPreferences.navbarPosition, normalized);
      }
      if (normalized != _position) {
        setState(() => _position = normalized);
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshPosition();
  }

  void _refreshPosition() {
    final storedPosition = _prefs.get(UserPreferences.navbarPosition);
    final pos = NavigationLayout.sanitizeNavbarPosition(storedPosition);
    if (storedPosition != pos) {
      _prefs.set(UserPreferences.navbarPosition, pos);
      NavigationLayout.positionNotifier.value = pos;
    }
    if (pos != _position && mounted) setState(() => _position = pos);
  }

  @override
  Widget build(BuildContext context) {
    // Depend on the layout so a rotation or an iPad window resize that
    // crosses the compact line swaps the bar in the same frame.
    AdaptiveLayout.maybeOf(context);
    final layout = NavigationLayout.usesTopTabBar(context)
        ? _buildTopTabBar()
        : NavigationLayout.usesLabelledTabBar(context)
        ? _buildBottomBar(labelled: true)
        : switch (_position) {
            NavbarPosition.left => _buildSidebar(),
            NavbarPosition.top => _buildToolbar(),
            NavbarPosition.bottom => NavigationLayout.allowBottomNavbar
                ? _buildBottomBar()
                : _buildToolbar(),
          };
    // Grouping only pays off when the tier draws real backdrop blurs, the
    // sheen tier never does.
    return AppColorScheme.isGlass && GlassSettings.blursBackdrop
        ? BackdropGroup(child: layout)
        : layout;
  }

  /// The route the labelled bars mark as current: the screen's own, or the
  /// router's when the screen did not say (Search passes none).
  String? get _tabRoute =>
      widget.activeRoute ?? NavigationLayout.currentPath(context);

  /// Back on iPhone and iPad: only off a tab's root (H14).
  bool get _showsBackOnPhone =>
      widget.showBackButton &&
      !NavigationLayout.isTabRoot(context, _tabRoute);

  /// One key for the screen below the bars, whichever bar is drawn.
  ///
  /// The four arrangements below build different trees around the screen,
  /// so a window that crosses a size-class line (an iPhone Duo opened or
  /// closed, an iPad window resized across the compact line) would otherwise
  /// tear the screen down and build it afresh: scroll position, focus and
  /// anything the screen holds lost. With a global key Flutter moves the same
  /// subtree into the new arrangement in that frame instead. Off TV only: a
  /// television never changes arrangement under a screen, so nothing there
  /// changes.
  final GlobalKey _contentKey = GlobalKey(debugLabel: 'NavigationContent');

  Widget _content() => Focus(
    key: PlatformDetection.isTV ? null : _contentKey,
    focusNode: _contentFocusNode,
    skipTraversal: true,
    child: widget.child,
  );

  Widget _buildTopTabBar() {
    final content = _content();
    return TabBarFrame(
      activeRoute: _tabRoute,
      showChrome: widget.showNavigationChrome,
      leading: _showsBackOnPhone ? _buildFloatingBackButton() : null,
      child: Column(
        children: [
          Expanded(child: content),
          const DownloadProgressBar(),
          const BottomMusicBar(),
        ],
      ),
    );
  }

  Widget _buildBottomBar({bool labelled = false}) {
    final content = _content();
    final showBack = labelled ? _showsBackOnPhone : widget.showBackButton;
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: content),
            const DownloadProgressBar(),
            const BottomMusicBar(),
            AnimatedOpacity(
              opacity: widget.showNavigationChrome ? 1.0 : 0.0,
              // At once under Reduce Motion (HIG audit H22).
              duration: systemReduceMotion(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              child: IgnorePointer(
                ignoring: !widget.showNavigationChrome,
                child: MobileBottomNavBar(
                  activeRoute: labelled ? _tabRoute : widget.activeRoute,
                  labelled: labelled,
                ),
              ),
            ),
          ],
        ),
        if (showBack)
          Positioned(
            top: 16,
            left: 16,
            child: SafeArea(
              child: _buildFloatingBackButton(),
            ),
          ),
      ],
    );
  }

  Widget _buildToolbar() {
    final translateWithScroll = PlatformDetection.isTV && !widget.pinTopToolbar;
    final content = _content();
    final toolbar = ValueListenableBuilder<bool>(
      valueListenable: NavigationLayout.trailerImmersiveNotifier,
      builder: (context, trailerImmersive, child) {
        final show = widget.showNavigationChrome &&
            !(trailerImmersive && PlatformDetection.isTV);
        return AnimatedOpacity(
          opacity: show ? 1.0 : 0.0,
          // At once under Reduce Motion (HIG audit H22).
          duration: systemReduceMotion(context)
              ? Duration.zero
              : const Duration(milliseconds: 200),
          child: IgnorePointer(
            ignoring: !show,
            child: child,
          ),
        );
      },
      child: TopToolbar(
        activeRoute: widget.activeRoute,
        showBackButton: widget.showBackButton,
        contentFocusNode: _contentFocusNode,
      ),
    );
    final maxTranslate = TopToolbar.heightFor(context);
    final body = translateWithScroll
        ? NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n.metrics.axis != Axis.vertical) return false;
              final px = n.metrics.pixels.clamp(0.0, double.infinity);
              if ((px - _toolbarScrollOffset.value).abs() > 0.5) {
                _toolbarScrollOffset.value = px;
              }
              return false;
            },
            child: content,
          )
        : content;
    final musicExtra = TopToolbar.musicBarExtraHeight();
    final insetBody = (widget.pinTopToolbar && musicExtra > 0)
        ? Padding(padding: EdgeInsets.only(top: musicExtra), child: body)
        : body;
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(child: insetBody),
              if (translateWithScroll)
                ValueListenableBuilder<bool>(
                  valueListenable: TopToolbar.isFocusedNotifier,
                  builder: (_, toolbarFocused, child) =>
                      ValueListenableBuilder<double>(
                    valueListenable: _toolbarScrollOffset,
                    builder: (_, offset, child) {
                      // A focused toolbar must be visible. Screens can hand
                      // focus to it while the content is scrolled down, which
                      // would leave focus in a toolbar translated off screen.
                      final translate = !widget.showNavigationChrome
                          ? maxTranslate
                          : toolbarFocused
                          ? 0.0
                          : offset.clamp(0.0, maxTranslate);
                      return Positioned(
                        left: 0,
                        right: 0,
                        top: -translate,
                        child: IgnorePointer(
                          ignoring: !widget.showNavigationChrome ||
                              translate >= maxTranslate,
                          child: child!,
                        ),
                      );
                    },
                    child: child,
                  ),
                  child: toolbar,
                )
              else
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: toolbar,
                ),
              if (widget.showBackButton &&
                  !PlatformDetection.isTV &&
                  !widget.showNavigationChrome)
                Positioned(
                  top: 16,
                  left: 16,
                  child: SafeArea(child: _buildFloatingBackButton()),
                ),
            ],
          ),
        ),
        const DownloadProgressBar(),
      ],
    );
  }

  Widget _buildSidebar() {
    final content = _content();

    final sidebar = ValueListenableBuilder<bool>(
      valueListenable: NavigationLayout.trailerImmersiveNotifier,
      builder: (context, trailerImmersive, child) {
        final show = widget.showNavigationChrome &&
            !(trailerImmersive && PlatformDetection.isTV);
        return AnimatedOpacity(
          opacity: show ? 1.0 : 0.0,
          // At once under Reduce Motion (HIG audit H22).
          duration: systemReduceMotion(context)
              ? Duration.zero
              : const Duration(milliseconds: 200),
          child: IgnorePointer(
            ignoring: !show,
            child: child,
          ),
        );
      },
      child: LeftSidebar(
        activeRoute: widget.activeRoute,
        contentFocusNode: _contentFocusNode,
        showBackButton: widget.showBackButton,
      ),
    );

    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      return Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(child: content),
                Positioned(
                  top: 0,
                  left: 0,
                  bottom: 0,
                  child: sidebar,
                ),
                if (widget.showBackButton && !PlatformDetection.isTV)
                  Positioned(
                    top: 16,
                    left: 88,
                    child: _buildFloatingBackButton(),
                  ),
              ],
            ),
          ),
          const DownloadProgressBar(),
        ],
      );
    }

    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(child: content),
              Positioned.fill(
                child: sidebar,
              ),
            ],
          ),
        ),
        const DownloadProgressBar(),
      ],
    );
  }

  Widget _buildFloatingBackButton() {
    final overlayColor = OverlayColorPalette.resolveColor(
      _prefs.get(UserPreferences.navbarColor),
    );
    final opacity = _prefs.get(UserPreferences.navbarOpacity) / 100.0;
    final backgroundColor = ThemeRegistry.active.transparentNavbarSurface
        ? Colors.transparent
        : overlayColor.withValues(alpha: opacity);

    final label = AppLocalizations.of(context).back;
    // Named for VoiceOver, and a 44 pt target round the 40 pt circle (HIG
    // audit H7 and H26 for the shell; HIG Buttons, 44x44 pt). Drawn only off
    // the television: the television's floating back is never built.
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        key: const ValueKey('navigation_floating_back'),
        behavior: HitTestBehavior.opaque,
        onTap: () => context.popOrHome(),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(
            Icons.arrow_back,
            size: 20,
            color: Colors.white,
          ),
        ),
          ),
        ),
      ),
      ),
    );
  }
}

/// The iPad's labelled navigation for a screen in regular width: the top tab
/// bar over [child] in a portrait window, the side rail beside it in a
/// landscape one ([NavigationLayout.usesSideRail]), or the sidebar beside it
/// when the viewer turned it on (HIG audit H3). Anywhere else
/// it is [child] unchanged, so a screen drawn outside [NavigationLayout] (the
/// guide, the Live TV section screens) can wrap itself in it at no cost to the
/// phone or the television, which never reach the iPad branch.
class TabBarFrame extends StatelessWidget {
  const TabBarFrame({
    super.key,
    required this.activeRoute,
    required this.child,
    this.leading,
    this.showChrome = true,
    this.enabled = true,
  });

  final String? activeRoute;
  final Widget child;

  /// The screen's Back, drawn at the bar's leading edge.
  final Widget? leading;

  /// False hides the bar (it keeps its room), as the phone's bar does under
  /// a full-screen moment.
  final bool showChrome;

  /// False draws [child] alone, for a screen shown as a panel.
  final bool enabled;

  static const Key topBarKey = ValueKey<String>('ipad_top_tab_bar');
  static const Key sidebarKey = ValueKey<String>('ipad_sidebar');
  static const Key railKey = ValueKey<String>('ipad_side_rail');

  @override
  Widget build(BuildContext context) {
    AdaptiveLayout.maybeOf(context);
    if (!enabled || !NavigationLayout.usesTopTabBar(context)) return child;
    return ValueListenableBuilder<bool>(
      valueListenable: MobileBottomNavBar.sidebarShown,
      builder: (context, sidebar, _) {
        Widget chrome(Widget bar) => AnimatedOpacity(
              opacity: showChrome ? 1.0 : 0.0,
              duration: systemReduceMotion(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              child: IgnorePointer(ignoring: !showChrome, child: bar),
            );
        final rail = !sidebar && NavigationLayout.usesSideRail(context);
        final beside = sidebar || rail;
        // One shape for all three, the screen always the last child of the
        // last child: turning the iPad (top bar to rail) or the toggle (to
        // the sidebar) swaps the bar and keeps the screen's own state, its
        // scroll position and a playing picture among it (touch design
        // section 4.4: "A resize never ... resets a scroll position").
        return Column(
          children: [
            if (!beside)
              chrome(MobileBottomNavBar(
                key: topBarKey,
                activeRoute: activeRoute,
                labelled: true,
                placement: TabBarPlacement.top,
                leading: leading,
              )),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (beside)
                    chrome(MobileBottomNavBar(
                      key: sidebar ? sidebarKey : railKey,
                      activeRoute: activeRoute,
                      labelled: true,
                      placement: sidebar
                          ? TabBarPlacement.sidebar
                          : TabBarPlacement.rail,
                      leading: leading,
                    )),
                  Expanded(
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: !beside,
                      removeLeft: beside,
                      // Beside the rail or the sidebar the screen measures
                      // itself in the room it has, not the whole window: the
                      // item page sized its hero from the window and ran 26
                      // to 39 points past the right edge of an iPad Air 11
                      // held sideways (App round 8). The window's size
                      // classes stay with AdaptiveLayout above.
                      child: _SizedToRoom(active: beside, child: child),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// [child] with MediaQuery's size set to the box it is laid out in, while
/// [active]. Always the same two widgets, active or not, so turning the iPad
/// (top bar to rail) keeps the screen's own state.
class _SizedToRoom extends StatelessWidget {
  const _SizedToRoom({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final media = MediaQuery.of(context);
        final room = constraints.biggest;
        final sized = active && room.isFinite && room != media.size;
        return MediaQuery(
          data: sized ? media.copyWith(size: room) : media,
          child: child,
        );
      },
    );
  }
}

class BottomMusicBar extends StatefulWidget {
  const BottomMusicBar({super.key});

  @override
  State<BottomMusicBar> createState() => _BottomMusicBarState();
}

class _BottomMusicBarState extends State<BottomMusicBar> {
  final _manager = GetIt.instance<PlaybackManager>();
  StreamSubscription? _playSub;
  StreamSubscription? _queueSub;

  @override
  void initState() {
    super.initState();
    _playSub = _manager.state.playingStream.listen((_) {
      if (mounted) setState(() {});
    });
    _queueSub = _manager.queueService.queueChangedStream.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _playSub?.cancel();
    _queueSub?.cancel();
    super.dispose();
  }

  AggregatedItem? get _currentItem {
    final raw = _manager.queueService.currentItem;
    return raw is AggregatedItem ? raw : null;
  }

  Widget _buildBarButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    // Named for VoiceOver (HIG audit H7, the shell's part): these were four
    // unnamed circles. Phones and desktops only; the television's music bar
    // is TopMusicBar.
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Focus(
      debugLabel: 'BottomMusicBar.$icon',
      onKeyEvent: (node, event) {
        if (isActivateKey(event)) {
          onPressed();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Builder(
        builder: (context) {
          final focused = Focus.of(context).hasFocus;
          return GestureDetector(
            onTap: onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 90),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: focused
                    ? AppColorScheme.onSurface
                    : Colors.transparent,
              ),
              child: Icon(
                icon,
                size: 20,
                color: focused ? AppColorScheme.surface : AppColorScheme.onSurface,
              ),
            ),
          );
        },
      ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final item = _currentItem;
    if (item == null || !item.isAudioLike) {
      return const SizedBox.shrink();
    }

    final isPlaying = _manager.state.isPlaying;
    final artist = item.artists.isNotEmpty
        ? item.artists.join(', ')
        : item.albumArtist ?? '';
    final displayText = artist.isNotEmpty ? '${item.name} - $artist' : item.name;

    return FocusTraversalGroup(
      child: GlassSurface(
        cornerRadius: 0,
        reinforced: true,
        fallbackColor: AppColorScheme.surfaceVariant.withValues(alpha: 0.3),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: SizedBox(
          height: 38,
          child: Row(
            children: [
              Icon(
                Icons.music_note,
                size: 16,
                color: AppColorScheme.accent,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  onTap: () => appRouter.push(Destinations.audioPlayer),
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: AppColorScheme.onSurface,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildBarButton(
                    icon: Icons.skip_previous,
                    label: l10n.playerTooltipPrevious,
                    onPressed: _manager.previous,
                  ),
                  const SizedBox(width: 4),
                  _buildBarButton(
                    icon: isPlaying ? Icons.pause : Icons.play_arrow,
                    label: isPlaying ? l10n.pause : l10n.play,
                    onPressed: isPlaying ? _manager.pause : _manager.resume,
                  ),
                  const SizedBox(width: 4),
                  _buildBarButton(
                    icon: Icons.skip_next,
                    label: l10n.next,
                    onPressed: _manager.next,
                  ),
                  const SizedBox(width: 4),
                  _buildBarButton(
                    icon: Icons.stop,
                    label: l10n.stop,
                    onPressed: () => unawaited(_manager.stop(userInitiated: true)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
