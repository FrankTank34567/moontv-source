import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/user_repository.dart';
import '../../data/models/aggregated_library.dart';
import '../../data/repositories/multi_server_repository.dart';
import '../../data/repositories/user_views_repository.dart';
import '../../data/services/discover_access.dart';
import '../../data/services/plugin_sync_service.dart';
import '../../data/services/server_messages_service.dart';
import '../../l10n/app_localizations.dart';
import '../../preference/seerr_preferences.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../../util/system_motion.dart';
import '../../util/overlay_color_palette.dart';
import '../../util/game_library.dart';
import '../navigation/destinations.dart';
import '../navigation/nav_entries.dart';
import '../navigation/home_refresh_bus.dart';
import '../screens/settings/settings_side_panel.dart';
import '../screens/syncplay/syncplay_screen.dart';
import 'adaptive/adaptive_glass.dart';
import 'adaptive/adaptive_icons.dart';
import 'adaptive/sf_symbol.dart';
import 'seerr_icons.dart';
import 'server_messages_dialog.dart';
import 'settings/settings_panel.dart';
import 'shuffle_overlay.dart';
import 'unread_badge.dart';
import 'user_menu_dialog.dart';
import 'app_glass_button.dart';
import 'emergency_alerts/emergency_alert_strip.dart' show EmergencyAlertStripLift;

const double _kBarHeight = 54.0;
const double _kIconSize = 24.0;
const double _kFloatingInset = 14.0;
const double _kFloatingRadius = 22.0;

/// Where the labelled tabs are drawn. iPhone, and an iPad in a narrow
/// window: [bottom]. An iPad in regular width: [top] in a portrait window and
/// the [rail] in a landscape one, either of which turns into the [sidebar]
/// with its toggle (HIG audit H3; HIG Tab bars, iPadOS "the tab bar sits near
/// the top, either fixed or with a button that converts it to a sidebar"; HIG
/// Sidebars, iPadOS: a leading column of the app's top-level places;
/// `.spec/the design notes` section 4.3,
/// `.spec/HOME-REDESIGN-2026-10-24.md` section 9.4 "a side rail in
/// landscape").
enum TabBarPlacement { bottom, top, sidebar, rail }

class MobileBottomNavBar extends StatefulWidget {
  final String? activeRoute;

  /// The iPhone tab bar: five labelled tabs (Home, Guide, Recordings,
  /// Search, More), each a word under its icon. the owner's decision 8.1
  /// (2026-10-05); `.spec/the design notes` section 4.3:
  /// HIG "Tab bar icons appear above tab labels in compact views", "Avoid
  /// overflow tabs", "Make sure the tab bar is visible". False keeps the
  /// floating icon bar the viewer can pick in Settings.
  final bool labelled;

  /// Where the tabs go. Only read when [labelled].
  final TabBarPlacement placement;

  /// Drawn before the tabs in the [TabBarPlacement.top] bar: the screen's
  /// Back, when the screen is not a tab's own root.
  final Widget? leading;

  const MobileBottomNavBar({
    super.key,
    this.activeRoute,
    this.labelled = false,
    this.placement = TabBarPlacement.bottom,
    this.leading,
  });

  /// The iPad's choice between the top bar and the sidebar. Kept on this
  /// device only: it is about the window, not the household, so it is not a
  /// synced setting and not scoped to a server.
  static final sidebarPreference = Preference<bool>(
    key: 'pref_ipad_sidebar_shown',
    defaultValue: false,
  );

  /// Whether the sidebar is up; the layout listens to this.
  static final ValueNotifier<bool> sidebarShown = ValueNotifier<bool>(
    _readSidebarPreference(),
  );

  static bool _readSidebarPreference() {
    try {
      return GetIt.instance<UserPreferences>().get(sidebarPreference);
    } catch (_) {
      return false;
    }
  }

  /// Turns the top bar into the sidebar or back, and remembers it.
  static void setSidebarShown(bool shown) {
    sidebarShown.value = shown;
    try {
      unawaited(GetIt.instance<UserPreferences>().set(sidebarPreference, shown));
    } catch (_) {}
  }

  /// How far down the window the iPad's top bar reaches: the window's top
  /// inset (the bar's SafeArea takes it), the 8 above and below the bar and
  /// the bar at the viewer's text size. A screen under the bar measures its
  /// own room from here (Home's hero cap).
  static double topBarExtent(BuildContext context) =>
      MediaQuery.viewPaddingOf(context).top +
      16 +
      _MobileBottomNavBarState._topBarHeightFor(context);

  /// The tint behind a rail tab a pointer is over (not the current tab,
  /// which keeps its own colour, a little deeper).
  static final Color railHoverColor = Colors.white.withValues(alpha: 0.12);

  /// The tab bar's own label size before any shrinking, and the line the
  /// labels are set at, for tests and for the layout's arithmetic.
  @visibleForTesting
  static const double labelFontSize = _MobileBottomNavBarState._labelFontSize;

  @override
  State<MobileBottomNavBar> createState() => _MobileBottomNavBarState();
}

class _MobileBottomNavBarState extends State<MobileBottomNavBar> {
  final _prefs = GetIt.instance<UserPreferences>();
  final _userRepo = GetIt.instance<UserRepository>();
  final _viewsRepo = GetIt.instance<UserViewsRepository>();

  List<AggregatedLibrary> _libraries = [];
  String? _userImageUrl;
  StreamSubscription? _userSub;
  Timer? _librariesReloadDebounce;

  @override
  void initState() {
    super.initState();
    _prefs.addListener(_onPrefsChanged);
    _viewsRepo.addListener(_onViewsChanged);
    GetIt.instance<PluginSyncService>().addListener(_onPrefsChanged);
    // The Discover entry waits for the server's answer for this profile.
    DiscoverAccess.maybeInstance?.addListener(_onPrefsChanged);
    GetIt.instance<ServerMessagesService>().addListener(
      _onServerMessagesChanged,
    );
    _userSub = _userRepo.currentUserStream.listen((_) => _loadUserImage());
    _loadUserImage();
    _loadLibraries();
  }

  @override
  void dispose() {
    try {
      GetIt.instance<PluginSyncService>().removeListener(_onPrefsChanged);
      DiscoverAccess.maybeInstance?.removeListener(_onPrefsChanged);
      GetIt.instance<ServerMessagesService>().removeListener(
        _onServerMessagesChanged,
      );
    } catch (_) {}
    _prefs.removeListener(_onPrefsChanged);
    try {
      _viewsRepo.removeListener(_onViewsChanged);
    } catch (_) {}
    _userSub?.cancel();
    _librariesReloadDebounce?.cancel();
    super.dispose();
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    _scheduleLibrariesReload();
    setState(() {});
  }

  // Only the button changes, so the libraries are left alone.
  void _onServerMessagesChanged() {
    if (mounted) setState(() {});
  }

  void _onViewsChanged() {
    if (!mounted) return;
    _scheduleLibrariesReload();
  }

  // Collapses a burst of change notifications, like the settings sync
  // applying a whole profile, into a single library reload.
  void _scheduleLibrariesReload() {
    _librariesReloadDebounce?.cancel();
    _librariesReloadDebounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) _loadLibraries();
    });
  }

  void _loadUserImage() {
    final user = _userRepo.currentUser;
    if (user == null) {
      if (mounted) setState(() => _userImageUrl = null);
      return;
    }
    try {
      final client = GetIt.instance<MediaServerClient>();
      final url = client.imageApi.getUserImageUrl(user.id);
      if (mounted) setState(() => _userImageUrl = url);
    } catch (_) {
      if (mounted) setState(() => _userImageUrl = null);
    }
  }

  Future<void> _loadLibraries() async {
    try {
      final useMultiServer = _prefs.get(
        UserPreferences.enableMultiServerLibraries,
      );
      final libs = useMultiServer
          ? await GetIt.instance<MultiServerRepository>()
                .getAggregatedLibraries()
          : await _viewsRepo.getUserViews();

      unawaited(GetIt.instance<GameLibraryRegistry>().refresh());

      List<AggregatedLibrary> filtered = libs;
      if (useMultiServer) {
        try {
          final config = await _viewsRepo.getUserConfiguration();
          final excluded = config.myMediaExcludes.toSet();
          if (excluded.isNotEmpty) {
            filtered = libs.where((lib) => !excluded.contains(lib.id)).toList();
          }
        } catch (_) {}
      }

      if (mounted && !_librariesEqual(_libraries, filtered)) {
        setState(() => _libraries = filtered);
      }
    } catch (_) {}
  }

  bool _librariesEqual(List<AggregatedLibrary> a, List<AggregatedLibrary> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id) return false;
    }
    return true;
  }

  bool _isActive(String route) => widget.activeRoute == route;

  /// Live TV only earns a top-level nav slot when the server actually serves a
  /// live TV library, so servers without one never get a dead button. This is
  /// the same signal the Libraries sheet uses for its Live TV entry.
  bool get _hasLiveTv =>
      _libraries.any((lib) => lib.collectionType == 'livetv');

  /// The content entries, in the viewer's order.
  ///
  /// The sequence and the "is this showing" question both come from
  /// `lib/ui/navigation/nav_entries.dart`, which the top bar and the left
  /// sidebar read as well. This method now only says how this surface DRAWS an
  /// entry. The two pinned entries (server messages, settings) are appended by
  /// the caller, after the overflow split, so a narrow screen never hides them.
  List<_BottomNavAction> _contentActions(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final availability = NavEntryAvailability(
      hasLiveTv: _hasLiveTv,
      hasLibraries: _libraries.isNotEmpty,
    );
    // Remembered for the top menu drawer, which is drawn over a player where
    // no nav surface exists to work this out. See [NavAvailabilityMemo].
    NavAvailabilityMemo.record(availability);
    final actions = <_BottomNavAction>[];
    for (final entry in visibleNavEntries(_prefs, availability)) {
      final action = _actionFor(entry, context, l10n);
      if (action != null) actions.add(action);
    }
    return actions;
  }

  _BottomNavAction? _actionFor(
    NavEntry entry,
    BuildContext context,
    AppLocalizations l10n,
  ) {
    switch (entry) {
      case NavEntry.home:
        return _BottomNavAction(
          icon: Icons.home_rounded,
          label: l10n.home,
          isActive: _isActive(Destinations.home),
          onTap: () {
            if (_isActive(Destinations.home)) {
              homeRefreshBus.request();
              return;
            }
            homeRefreshBus.requestAfterNavigation();
            context.go(Destinations.home);
          },
        );
      case NavEntry.search:
        return _BottomNavAction(
          icon: Icons.search_rounded,
          label: l10n.search,
          isActive: _isActive(Destinations.search),
          onTap: () {
            if (_isActive(Destinations.search)) return;
            context.navigateTopLevel(Destinations.search);
          },
        );
      case NavEntry.shuffle:
        return _BottomNavAction(
          icon: Icons.shuffle_rounded,
          label: l10n.shuffle,
          isActive: false,
          onTap: () => showShuffleOverlay(context),
        );
      case NavEntry.genres:
        return _BottomNavAction(
          iconBuilder: (size, color) => Image.asset(
            'assets/icons/genres.png',
            width: size,
            height: size,
            color: color,
            fit: BoxFit.contain,
          ),
          label: l10n.genres,
          isActive: _isActive(Destinations.allGenres),
          onTap: () {
            if (_isActive(Destinations.allGenres)) return;
            context.navigateTopLevel(Destinations.allGenres);
          },
        );
      case NavEntry.favorites:
        return _BottomNavAction(
          icon: Icons.favorite_rounded,
          label: l10n.favorites,
          isActive: _isActive(Destinations.allFavorites),
          onTap: () {
            if (_isActive(Destinations.allFavorites)) return;
            context.navigateTopLevel(Destinations.allFavorites);
          },
        );
      case NavEntry.liveTv:
        return _BottomNavAction(
          icon: Icons.live_tv,
          label: l10n.liveTv,
          isActive: _isActive(Destinations.liveTv),
          onTap: () {
            if (_isActive(Destinations.liveTv)) return;
            context.navigateTopLevel(Destinations.liveTv);
          },
        );
      // Live TV now goes straight into watching, so Recordings sits beside it
      // as its own destination rather than behind a menu.
      case NavEntry.liveTvRecordings:
        return _BottomNavAction(
          icon: recordingsIcon,
          label: l10n.recordings,
          isActive: _isActive(Destinations.liveTvRecordings),
          onTap: () {
            if (_isActive(Destinations.liveTvRecordings)) return;
            context.navigateTopLevel(Destinations.liveTvRecordings);
          },
        );
      // Straight to the grid. Same glyph the live player's control row uses
      // for its own Guide button, so the two read as one thing.
      case NavEntry.liveTvGuide:
        return _BottomNavAction(
          icon: Icons.grid_view_rounded,
          label: l10n.guide,
          isActive: _isActive(Destinations.liveTvGuide),
          onTap: () {
            if (_isActive(Destinations.liveTvGuide)) return;
            context.navigateToGuide();
          },
        );
      case NavEntry.folders:
        return _BottomNavAction(
          icon: Icons.folder_rounded,
          label: l10n.folders,
          isActive: _isActive(Destinations.folderView),
          onTap: () {
            if (_isActive(Destinations.folderView)) return;
            context.navigateTopLevel(Destinations.folderView);
          },
        );
      case NavEntry.syncPlay:
        return _BottomNavAction(
          icon: Icons.groups_rounded,
          label: l10n.syncPlay,
          isActive: false,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const SyncPlayScreen()),
          ),
        );
      case NavEntry.seerr:
        final seerrPrefs = GetIt.instance<SeerrPreferences>();
        return _BottomNavAction(
          iconBuilder: (size, color) => SeerrIcon(size: size, color: color),
          label: seerrPrefs.labelOrDefault(l10n.seerr),
          isActive: _isActive(Destinations.seerrDiscover),
          onTap: () {
            if (_isActive(Destinations.seerrDiscover)) return;
            context.navigateTopLevel(Destinations.seerrDiscover);
          },
        );
      case NavEntry.libraries:
        final activeRoute = widget.activeRoute ?? '';
        return _BottomNavAction(
          iconBuilder: (size, color) => Image.asset(
            'assets/icons/clapperboard.png',
            width: size,
            height: size,
            color: color,
            fit: BoxFit.contain,
          ),
          label: l10n.libraries,
          isActive:
              activeRoute.startsWith('/library') ||
              activeRoute.startsWith('/music'),
          onTap: () => _showLibrariesSheet(context),
        );
      // Pinned: these are appended by the caller, never ordered in with the
      // rest, so they are not drawn from here.
      case NavEntry.serverMessages:
      case NavEntry.settings:
        return null;
    }
  }

  /// The messages entry, or null when the user turned it off or the server has
  /// no messages.
  _BottomNavAction? _serverMessagesAction(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    if (!_prefs.get(UserPreferences.showServerMessagesButton)) return null;

    final service = GetIt.instance<ServerMessagesService>();
    if (service.messages.isEmpty) return null;

    return _BottomNavAction(
      icon: Icons.info_outline_rounded,
      label: l10n.serverMessages,
      isActive: false,
      badgeCount: service.unreadCount,
      onTap: () => showServerMessagesDialog(context),
    );
  }

  _BottomNavAction _settingsAction(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return _BottomNavAction(
      icon: Icons.settings_rounded,
      label: l10n.settings,
      isActive: false,
      onTap: () => SettingsPanel.open(context, const SettingsSidePanel()),
    );
  }

  void _navigateToLibrary(AggregatedLibrary lib) {
    if (lib.collectionType == 'music') {
      context.navigateTopLevel('/music/${lib.id}');
    } else if (lib.collectionType == 'books' ||
        lib.collectionType == 'audiobooks') {
      context.navigateTopLevel(
        Destinations.bookLibrary(lib.id, collectionType: lib.collectionType),
      );
    } else if (lib.collectionType == 'livetv') {
      context.navigateTopLevel(Destinations.liveTvGuide);
    } else {
      context.navigateTopLevel(
        gameOrLibraryRoute(
          lib.id,
          lib.collectionType,
          lib.name,
          serverId: lib.serverId,
        ),
      );
    }
  }

  Future<void> _showMoreSheet(
    BuildContext context,
    List<_BottomNavAction> overflow,
  ) async {
    final l10n = AppLocalizations.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final surface = _resolveBarColor(context, forSheet: true);

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) {
        return _SheetSurface(
          color: surface,
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSheetHandle(),
                _buildUserHeader(sheetContext),
                const Divider(height: 1),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    children: [
                      for (final action in overflow)
                        ListTile(
                          leading: _icon(
                            action,
                            color: action.isActive
                                ? accent
                                : Colors.white.withValues(alpha: 0.85),
                          ),
                          title: Text(
                            action.label,
                            style: TextStyle(
                              color: action.isActive ? accent : Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          onTap: () {
                            Navigator.of(sheetContext).pop();
                            action.onTap();
                          },
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: AppGlassButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    label: l10n.close,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showLibrariesSheet(BuildContext context) async {
    final surface = _resolveBarColor(context, forSheet: true);
    final l10n = AppLocalizations.of(context);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) {
        return _SheetSurface(
          color: surface,
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSheetHandle(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: Text(
                    l10n.libraries,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 8),
                    children: [
                      for (final lib in _libraries)
                        ListTile(
                          leading: Image.asset(
                            'assets/icons/clapperboard.png',
                            width: 22,
                            height: 22,
                            color: Colors.white.withValues(alpha: 0.85),
                            fit: BoxFit.contain,
                          ),
                          title: Text(
                            lib.name,
                            style: const TextStyle(color: Colors.white),
                          ),
                          onTap: () {
                            Navigator.of(sheetContext).pop();
                            _navigateToLibrary(lib);
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSheetHandle() {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 10, bottom: 6),
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.3),
          borderRadius: AppRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildUserHeader(BuildContext sheetContext, {bool inSheet = true}) {
    final user = _userRepo.currentUser;
    final initial = (user?.name.isNotEmpty == true)
        ? user!.name[0].toUpperCase()
        : '?';
    return ListTile(
      leading: SizedBox(
        width: 40,
        height: 40,
        child: ClipOval(
          child: _userImageUrl != null
              ? Image.network(
                  _userImageUrl!,
                  headers: serverImageHeaders,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => _avatarFallback(initial),
                )
              : _avatarFallback(initial),
        ),
      ),
      title: Text(
        user?.name ?? '',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: Colors.white.withValues(alpha: 0.6),
      ),
      onTap: () {
        if (inSheet) Navigator.of(sheetContext).pop();
        showUserMenu(context);
      },
    );
  }

  Widget _avatarFallback(String initial) {
    return Container(
      color: Colors.white.withValues(alpha: 0.1),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _overlayColor() {
    return OverlayColorPalette.resolveColor(
      _prefs.get(UserPreferences.navbarColor),
    );
  }

  double _overlayOpacity() {
    return (_prefs.get(UserPreferences.navbarOpacity) / 100.0).clamp(0.0, 1.0);
  }

  Color _resolveBarColor(BuildContext context, {bool forSheet = false}) {
    final overlay = _overlayColor();
    final opacity = _overlayOpacity();
    final baseColor = overlay.withValues(alpha: opacity);
    if (forSheet) {
      final base = Theme.of(context).colorScheme.surface;
      return Color.alphaBlend(baseColor.withValues(alpha: 0.98), base);
    }
    return baseColor;
  }

  Widget _icon(_BottomNavAction action, {required Color color}) {
    final icon = action.icon;
    return UnreadBadge(
      count: action.badgeCount,
      child:
          action.iconBuilder?.call(_kIconSize, color) ??
          (icon != null
              ? AdaptiveIcon(
                  icon,
                  size: _kIconSize,
                  color: color,
                  symbolName: tabBarSfSymbolFor(icon),
                )
              : const SizedBox.shrink()),
    );
  }

  Widget _buildTab(
    BuildContext context,
    _BottomNavAction action, {
    required int slot,
  }) {
    final accent = Theme.of(context).colorScheme.primary;
    final slotColor = AppColorScheme.navColorForSlot(slot);
    final baseColor = slotColor ?? accent;
    final color = action.isActive
        ? Color.lerp(baseColor, Colors.white, 0.30)!
        : (slotColor ?? Colors.white.withValues(alpha: 0.6));
    return Semantics(
      button: true,
      selected: action.isActive,
      label: action.label,
      child: InkResponse(
        onTap: action.onTap,
        radius: 40,
        containedInkWell: true,
        highlightShape: BoxShape.rectangle,
        child: Tooltip(
          message: action.label,
          preferBelow: false,
          child: SizedBox(
            width: 64,
            height: double.infinity,
            child: Center(
              child: AnimatedContainer(
                // At once under Reduce Motion (HIG audit H22).
                duration: systemReduceMotion(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: 56,
                height: 32,
                decoration: BoxDecoration(
                  color: action.isActive
                      ? baseColor.withValues(alpha: 0.16)
                      : Colors.transparent,
                  borderRadius: AppRadius.circular(16),
                  boxShadow: action.isActive
                      ? [
                          BoxShadow(
                            color: baseColor.withValues(alpha: 0.35),
                            blurRadius: 12,
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: _icon(action, color: color),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The labelled bar's tabs: Home, Guide, Recordings, Search and More, in
  /// that order, the same five on every phone (section 4.3). Without Live TV
  /// on the server, Guide and Recordings would be dead ends, so the viewer's
  /// own next entries take their places. Everything else, Live TV, the
  /// Schedule and the Recording Manager among it, is one tap away in More,
  /// which ends with Settings ("keep functionality the same", HIG Layout).
  List<_BottomNavAction> labelledTabs(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final availability = NavEntryAvailability(
      hasLiveTv: _hasLiveTv,
      hasLibraries: _libraries.isNotEmpty,
    );
    NavAvailabilityMemo.record(availability);
    final viewerOrder = visibleNavEntries(_prefs, availability)
        .where((e) => e != NavEntry.serverMessages && e != NavEntry.settings)
        .toList();
    final fixed = <NavEntry>[
      NavEntry.home,
      if (_hasLiveTv) NavEntry.liveTvGuide,
      if (_hasLiveTv) NavEntry.liveTvRecordings,
      NavEntry.search,
    ];
    final primaryEntries = [...fixed];
    for (final entry in viewerOrder) {
      if (primaryEntries.length >= 4) break;
      if (!primaryEntries.contains(entry)) primaryEntries.add(entry);
    }
    final primary = <_BottomNavAction>[
      for (final entry in primaryEntries)
        ?(entry == NavEntry.liveTvGuide
            ? _guideTabWithoutTuning(l10n)
            : _actionFor(entry, context, l10n)),
    ];
    final overflow = <_BottomNavAction>[
      for (final entry in viewerOrder)
        if (!primaryEntries.contains(entry)) ?_actionFor(entry, context, l10n),
      if (_hasLiveTv)
        _BottomNavAction(
          icon: Icons.event_note_rounded,
          label: l10n.schedule,
          isActive: false,
          onTap: () => context.navigateTopLevel(Destinations.liveTvSchedule),
        ),
      if (_hasLiveTv)
        _BottomNavAction(
          icon: Icons.playlist_add_check_rounded,
          label: l10n.recordingManager,
          isActive: _isActive(Destinations.liveTvWatchingFor),
          onTap: () => context.push(Destinations.liveTvWatchingFor),
        ),
      ?_serverMessagesAction(context, l10n),
      // Downloads (DOWNLOADS-2026-10-10 section 5): phone and tablet only.
      if (PlatformDetection.isIOS && PlatformDetection.supportsOfflineDownloads)
        _BottomNavAction(
          icon: Icons.download_for_offline_outlined,
          label: l10n.offlineBannerAction,
          isActive: _isActive(Destinations.downloads),
          onTap: () => context.push(Destinations.downloads),
        ),
      _settingsAction(context, l10n),
    ];
    _lastOverflow = overflow;
    return <_BottomNavAction>[
      ...primary,
      _BottomNavAction(
        icon: Icons.more_horiz_rounded,
        label: l10n.more,
        isActive: overflow.any((a) => a.isActive),
        badgeCount: overflow.fold(0, (sum, a) => sum + a.badgeCount),
        onTap: () => _showMoreSheet(context, overflow),
      ),
    ];
  }

  /// What the last [labelledTabs] put behind More; the sidebar lists it.
  List<_BottomNavAction> _lastOverflow = const [];

  /// The phone's Guide tab opens the guide and nothing else.
  ///
  /// On the television the Guide entry seats the last channel underneath the
  /// guide first, so Back from the guide lands on live TV (the owner, 2026-09-07;
  /// [NavigationX.navigateToGuide]). On a phone that means a tab that tunes a
  /// channel the viewer cannot see and did not ask for, holding a tuner the
  /// household may need: seen in the iPhone simulator on 2026-10-05, where
  /// the Guide tab tuned ION TV and the stream outlived the player. A tab is a
  /// place, not an action, so here it only goes to the guide.
  _BottomNavAction _guideTabWithoutTuning(AppLocalizations l10n) =>
      _BottomNavAction(
        icon: Icons.grid_view_rounded,
        label: l10n.guide,
        isActive: _isActive(Destinations.liveTvGuide),
        onTap: () {
          if (_isActive(Destinations.liveTvGuide)) return;
          context.navigateTopLevel(Destinations.liveTvGuide);
        },
      );

  /// The labelled tab text never grows past this: a tab bar is chrome, and
  /// past it five words stop fitting across a phone. iOS's own tab bar does
  /// not grow at all and shows the large content viewer instead.
  static const double _labelMaxTextScale = 1.5;
  static const double _labelFontSize = 12;

  double _labelledBarHeight(BuildContext context) {
    final scale = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: _labelMaxTextScale).scale(_labelFontSize);
    // Icon, gap, one line of label, and the padding above and below: never
    // under Apple's 44 pt target.
    // The theme's line height runs to about 1.5 of the font size.
    return math.max(56.0, 8 + _kIconSize + 4 + scale * 1.5 + 8);
  }

  /// The one label size every tab draws at.
  ///
  /// HIG audit H4: each label used to scale itself down to fit its own tab,
  /// so at the accessibility sizes the longest word ("Recordings") was drawn
  /// smaller than its four neighbours. HIG Typography lets tab titles stop
  /// growing, but not grow unevenly. The labels are measured at the clamped
  /// text size, and when the widest does not fit its tab all five shrink by
  /// the same factor.
  double _sharedLabelFontSize(
    BuildContext context,
    List<_BottomNavAction> tabs,
    double tabWidth,
  ) {
    final scaler = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: _labelMaxTextScale);
    final base = DefaultTextStyle.of(context).style.merge(
      const TextStyle(fontSize: _labelFontSize, fontWeight: FontWeight.w700),
    );
    var widest = 0.0;
    for (final tab in tabs) {
      final painter = TextPainter(
        text: TextSpan(text: tab.label, style: base),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      widest = math.max(widest, painter.width);
      painter.dispose();
    }
    // The tab's side padding, and a point of air so a label never touches
    // the next one.
    final room = tabWidth - 2 * _labelSidePadding - 2;
    if (widest <= 0 || widest <= room || room <= 0) return _labelFontSize;
    return _labelFontSize * room / widest;
  }

  static const double _labelSidePadding = 2;

  Widget _buildLabelledTab(
    BuildContext context,
    _BottomNavAction action, {
    required int slot,
    double labelFontSize = _labelFontSize,
  }) {
    final accent = Theme.of(context).colorScheme.primary;
    final slotColor = AppColorScheme.navColorForSlot(slot);
    final baseColor = slotColor ?? accent;
    final color = action.isActive
        ? Color.lerp(baseColor, Colors.white, 0.30)!
        : (slotColor ?? Colors.white.withValues(alpha: 0.72));
    return Semantics(
      button: true,
      selected: action.isActive,
      label: action.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: action.onTap,
        containedInkWell: true,
        highlightShape: BoxShape.rectangle,
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: _labelMaxTextScale,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _labelSidePadding,
              vertical: 8,
            ),
            // Scales down rather than overflowing if a font's line box runs
            // taller than the bar's arithmetic allows. The bar is one height,
            // so this would shrink every tab alike; the width is already
            // settled by [_sharedLabelFontSize].
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _icon(action, color: color),
                  const SizedBox(height: 4),
                  Text(
                    action.label,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      color: color,
                      fontSize: labelFontSize,
                      fontWeight: action.isActive
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabelledBar(BuildContext context, AppLocalizations l10n) {
    final tabs = labelledTabs(context, l10n);
    final row = Material(
      type: MaterialType.transparency,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fontSize = tabs.isEmpty || !constraints.hasBoundedWidth
              ? _labelFontSize
              : _sharedLabelFontSize(
                  context,
                  tabs,
                  constraints.maxWidth / tabs.length,
                );
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < tabs.length; i++)
                Expanded(
                  child: _buildLabelledTab(
                    context,
                    tabs[i],
                    slot: i,
                    labelFontSize: fontSize,
                  ),
                ),
            ],
          );
        },
      ),
    );
    return _buildFloatingGlassBar(
      context,
      row,
      height: _labelledBarHeight(context),
    );
  }

  // --- iPad, regular width (HIG audit H3) ---------------------------------

  /// The top bar's label size. iPadOS sets its tab titles larger than the
  /// phone's 10 pt under-icon captions, because they sit beside the icon.
  static const double _topLabelFontSize = 15;

  /// The top bar's height at the viewer's text size: never under Apple's
  /// 44 pt target plus a little air.
  double _topBarHeight(BuildContext context) => _topBarHeightFor(context);

  static double _topBarHeightFor(BuildContext context) {
    final line = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: _labelMaxTextScale).scale(_topLabelFontSize);
    return math.max(52.0, line * 1.5 + 16);
  }

  /// The button that turns the top bar into the sidebar and back. A plain
  /// 44 pt circle, named for VoiceOver by what it does next.
  Widget _sidebarToggle(BuildContext context, AppLocalizations l10n) {
    final shown = MobileBottomNavBar.sidebarShown.value;
    final label = shown ? l10n.hideSidebar : l10n.showSidebar;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        child: InkResponse(
          key: const ValueKey('ipad_sidebar_toggle'),
          onTap: () => MobileBottomNavBar.setSidebarShown(!shown),
          radius: 24,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: AdaptiveIcon(
                Icons.view_sidebar_outlined,
                size: 22,
                color: Colors.white.withValues(alpha: 0.9),
                symbolName: 'sidebar.left',
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The widths the top bar's tabs need at the viewer's text size: the
  /// words alone, and everything else (padding, gaps and, when drawn, the
  /// icons).
  ({double words, double rest}) _topTabsWidth(
    BuildContext context,
    List<_BottomNavAction> tabs, {
    required bool withIcons,
  }) {
    final scaler = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: _labelMaxTextScale);
    final style = DefaultTextStyle.of(context).style.merge(
      const TextStyle(fontSize: _topLabelFontSize, fontWeight: FontWeight.w700),
    );
    var words = 0.0;
    var rest = 8.0 + 2.0 * (tabs.length - 1);
    for (final tab in tabs) {
      final painter = TextPainter(
        text: TextSpan(text: tab.label, style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      words += painter.width;
      rest += 2 * _topTabSidePadding;
      if (withIcons) rest += _kIconSize + 8;
      painter.dispose();
    }
    return (words: words, rest: rest);
  }

  static const double _topTabSidePadding = 14;

  Widget _buildTopTab(
    BuildContext context,
    _BottomNavAction action, {
    required int slot,
    bool withIcon = true,
    double labelFontSize = _topLabelFontSize,
  }) {
    final accent = Theme.of(context).colorScheme.primary;
    final slotColor = AppColorScheme.navColorForSlot(slot);
    final baseColor = slotColor ?? accent;
    final color = action.isActive
        ? Color.lerp(baseColor, Colors.white, 0.30)!
        : (slotColor ?? Colors.white.withValues(alpha: 0.78));
    return Semantics(
      button: true,
      selected: action.isActive,
      label: action.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: action.onTap,
        containedInkWell: true,
        highlightShape: BoxShape.rectangle,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: _topTabSidePadding),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: action.isActive
                  ? baseColor.withValues(alpha: 0.18)
                  : Colors.transparent,
              borderRadius: AppRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (withIcon) ...[
                  _icon(action, color: color),
                  const SizedBox(width: 8),
                ],
                Text(
                  action.label,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    color: color,
                    fontSize: labelFontSize,
                    fontWeight: action.isActive
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The iPad's top bar: the sidebar toggle (and Back off a tab's root) at
  /// the leading edge, the same five labelled tabs as the phone in a glass
  /// capsule in the middle. When the window is too narrow for all five with
  /// their icons at the viewer's text size, the tabs are words alone, as
  /// iPadOS draws its own top tab bar; only if the words still do not fit
  /// does the capsule shrink, as one piece, so no label is smaller than
  /// another (H4) and none is cut (HIG Tab bars "Avoid overflow tabs").
  Widget _buildTopBar(BuildContext context, AppLocalizations l10n) {
    final leading = widget.leading;
    return LayoutBuilder(
      builder: (context, constraints) {
        // The room the capsule has: the window less the side padding, the
        // leading buttons and the balancing space on the other side.
        // A little slack for the glass's own edge and rounding.
        final reserved = 24 + 2 * (44 + (leading != null ? 48 : 0) + 8) + 12;
        final room = constraints.maxWidth - reserved;
        final tabs = labelledTabs(context, l10n);
        if (!constraints.hasBoundedWidth) {
          return _buildTopBarRow(context, l10n, tabs, withIcons: true);
        }
        final full = _topTabsWidth(context, tabs, withIcons: true);
        if (full.words + full.rest <= room) {
          return _buildTopBarRow(context, l10n, tabs, withIcons: true);
        }
        // Words alone; and if they still do not fit, all five words shrink
        // by one factor, never the targets round them.
        final bare = _topTabsWidth(context, tabs, withIcons: false);
        final fit = bare.words + bare.rest <= room || bare.words <= 0
            ? 1.0
            : math.max(0.5, 0.97 * (room - bare.rest) / bare.words);
        return _buildTopBarRow(
          context,
          l10n,
          tabs,
          withIcons: false,
          labelFontSize: _topLabelFontSize * fit,
        );
      },
    );
  }

  Widget _buildTopBarRow(
    BuildContext context,
    AppLocalizations l10n,
    List<_BottomNavAction> tabs, {
    required bool withIcons,
    double labelFontSize = _topLabelFontSize,
  }) {
    final height = _topBarHeight(context);
    final accent = Theme.of(context).colorScheme.primary;
    final capsule = adaptiveGlass(
      context: context,
      cornerRadius: _kFloatingRadius,
      blur: 28,
      tint: accent.withValues(alpha: 0.05),
      fallbackColor: _resolveBarColor(context, forSheet: true),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Material(
          type: MaterialType.transparency,
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: _labelMaxTextScale,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < tabs.length; i++) ...[
                  if (i > 0) const SizedBox(width: 2),
                  SizedBox(
                    height: height - 8,
                    child: _buildTopTab(
                      context,
                      tabs[i],
                      slot: i,
                      withIcon: withIcons,
                      labelFontSize: labelFontSize,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    final leading = widget.leading;
    return SafeArea(
      bottom: false,
      child: Padding(
        key: withIcons ? null : const ValueKey('ipad_top_bar_words_only'),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: SizedBox(
          height: height,
          child: Material(
            type: MaterialType.transparency,
            child: Row(
            children: [
              _sidebarToggle(context, l10n),
              if (leading != null) ...[const SizedBox(width: 4), leading],
              const SizedBox(width: 8),
              Expanded(
                child: Center(
                  child: FittedBox(fit: BoxFit.scaleDown, child: capsule),
                ),
              ),
              // Balances the leading buttons so the capsule sits in the
              // middle of the window, where iPadOS puts it.
              SizedBox(width: 44 + (leading != null ? 48 : 0) + 8),
            ],
          ),
          ),
        ),
      ),
    );
  }

  /// The sidebar: every place the top bar and its More list hold, in one
  /// labelled column, with the toggle that turns it back into the bar. The
  /// words follow the system size fully here (the owner, 2026-10-05: "text follows
  /// the system size fully"): a list can wrap where a tab bar cannot.
  Widget _buildSidebar(BuildContext context, AppLocalizations l10n) {
    final tabs = labelledTabs(context, l10n);
    final entries = <_BottomNavAction>[
      ...tabs.take(tabs.length - 1),
      ..._lastOverflow,
    ];
    final accent = Theme.of(context).colorScheme.primary;
    final width = math.min(360.0, MediaQuery.sizeOf(context).width * 0.4);
    return SizedBox(
      width: width,
      child: adaptiveGlass(
        context: context,
        cornerRadius: 0,
        blur: 28,
        tint: accent.withValues(alpha: 0.05),
        fallbackColor: _resolveBarColor(context, forSheet: true),
        child: SafeArea(
          right: false,
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                  child: Row(
                    children: [
                      _sidebarToggle(context, l10n),
                      if (widget.leading != null) ...[
                        const SizedBox(width: 4),
                        widget.leading!,
                      ],
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    key: const ValueKey('ipad_sidebar_list'),
                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
                    children: [
                      _buildUserHeader(context, inSheet: false),
                      const SizedBox(height: 4),
                      for (var i = 0; i < entries.length; i++)
                        _buildSidebarRow(context, entries[i]),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSidebarRow(BuildContext context, _BottomNavAction action) {
    final accent = Theme.of(context).colorScheme.primary;
    final color = action.isActive ? accent : Colors.white;
    return Semantics(
      button: true,
      selected: action.isActive,
      label: action.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: action.onTap,
        borderRadius: AppRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: action.isActive
                ? accent.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: AppRadius.circular(12),
          ),
          child: Row(
            children: [
              _icon(action, color: color.withValues(alpha: 0.9)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  action.label,
                  style: TextStyle(
                    color: color,
                    fontSize: 17,
                    fontWeight: action.isActive
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- iPad, regular width, landscape: the side rail -----------------------

  /// The rail's label size: a little over the phone's 12 pt caption, as the
  /// labels have a column of their own rather than a fifth of a phone.
  static const double _railLabelFontSize = 13;
  static const double _railMinWidth = 84;
  static const double _railMaxWidth = 136;
  static const double _railOuterPadding = 8;
  static const double _railTabSidePadding = 6;
  static const double _railTabGap = 4;

  /// The rail's width and its one label size at the viewer's text size.
  ///
  /// Dynamic Type, decided by Apple's rules for the thing the rail is: the
  /// tab bar, turned on its side (the same five tabs, in the same order, with
  /// the same toggle into the sidebar). HIG Typography lets tab bar titles
  /// stop growing at the accessibility sizes, and iOS's own tab bar does: it
  /// shows the large content viewer instead of growing. So the labels here
  /// follow the text size up to the bottom bar's own cap (1.5, the first AX
  /// size), the rail widens to fit the widest of them up to
  /// [_railMaxWidth] (an eighth of a landscape iPad Air), and past that all
  /// five shrink by one factor, never one word smaller than another (H4) and
  /// none cut (HIG Tab bars, "Avoid overflow tabs"). Every tab carries its
  /// name as a tooltip, which a pointer shows on hover and a long press shows
  /// on touch, in the large content viewer's place. The words that follow the
  /// system size fully are the sidebar's, one tap away on the toggle (the owner,
  /// 2026-10-05: "text follows the system size fully"; a list can wrap where
  /// a tab bar cannot). Dropping to icons alone was not chosen: HIG Tab bars
  /// asks for a title on every tab, and the household's eldest read the words.
  ({double width, double labelFontSize}) _railMetrics(
    BuildContext context,
    List<_BottomNavAction> tabs,
  ) {
    final scaler = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: _labelMaxTextScale);
    final style = DefaultTextStyle.of(context).style.merge(
      const TextStyle(fontSize: _railLabelFontSize, fontWeight: FontWeight.w700),
    );
    var widest = 0.0;
    for (final tab in tabs) {
      final painter = TextPainter(
        text: TextSpan(text: tab.label, style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      widest = math.max(widest, painter.width);
      painter.dispose();
    }
    // Padding round the column and round each tab, and two points of air.
    const chrome = 2 * _railOuterPadding + 2 * _railTabSidePadding + 2;
    final width = (widest + chrome).clamp(_railMinWidth, _railMaxWidth);
    final room = width - chrome;
    final fontSize = widest <= 0 || widest <= room
        ? _railLabelFontSize
        : _railLabelFontSize * room / widest;
    return (width: width.toDouble(), labelFontSize: fontSize);
  }

  /// One rail tab's height: icon, gap, one line of label and the padding
  /// above and below, never under Apple's 44 pt target.
  double _railTabHeight(BuildContext context) {
    final line = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: _labelMaxTextScale).scale(_railLabelFontSize);
    return math.max(56.0, 8 + _kIconSize + 4 + line * 1.5 + 8);
  }

  /// The iPad's rail in a landscape window: the sidebar toggle (and Back off
  /// a tab's root) at the top, then the same five labelled tabs as the phone
  /// and the top bar, each its icon over its word, in a narrow glass column
  /// at the leading edge (HIG Sidebars, iPadOS; HOME-REDESIGN section 9.4).
  /// The column scrolls only when a short window (Stage Manager) cannot hold
  /// it, so it never overflows and is otherwise not a scrollable at all.
  Widget _buildRail(BuildContext context, AppLocalizations l10n) {
    final tabs = labelledTabs(context, l10n);
    final metrics = _railMetrics(context, tabs);
    final tabHeight = _railTabHeight(context);
    final leading = widget.leading;
    final accent = Theme.of(context).colorScheme.primary;
    final leftInset = MediaQuery.paddingOf(context).left;
    final column = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: _sidebarToggle(context, l10n)),
        if (leading != null) ...[
          const SizedBox(height: 4),
          Center(child: leading),
        ],
        const SizedBox(height: 12),
        for (var i = 0; i < tabs.length; i++) ...[
          if (i > 0) const SizedBox(height: _railTabGap),
          SizedBox(
            height: tabHeight,
            child: _RailTab(
              key: ValueKey<String>('ipad_rail_tab_$i'),
              label: tabs[i].label,
              isActive: tabs[i].isActive,
              onTap: tabs[i].onTap,
              slot: i,
              labelFontSize: metrics.labelFontSize,
              iconBuilder: (color) => _icon(tabs[i], color: color),
            ),
          ),
        ],
      ],
    );
    final needed = 8 +
        44 +
        (leading != null ? 48 : 0) +
        12 +
        tabs.length * tabHeight +
        math.max(0, tabs.length - 1) * _railTabGap +
        16;
    return SizedBox(
      width: metrics.width + leftInset,
      child: adaptiveGlass(
        context: context,
        cornerRadius: 0,
        blur: 28,
        tint: accent.withValues(alpha: 0.05),
        fallbackColor: _resolveBarColor(context, forSheet: true),
        child: SafeArea(
          right: false,
          child: Material(
            type: MaterialType.transparency,
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: _labelMaxTextScale,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final padded = Padding(
                    padding: const EdgeInsets.fromLTRB(
                      _railOuterPadding,
                      8,
                      _railOuterPadding,
                      16,
                    ),
                    child: column,
                  );
                  if (!constraints.hasBoundedHeight ||
                      needed <= constraints.maxHeight) {
                    return Align(alignment: Alignment.topCenter, child: padded);
                  }
                  return SingleChildScrollView(
                    key: const ValueKey('ipad_rail_scroll'),
                    child: padded,
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (widget.labelled) {
      return switch (widget.placement) {
        TabBarPlacement.bottom => _buildLabelledBar(context, l10n),
        TabBarPlacement.top => _buildTopBar(context, l10n),
        TabBarPlacement.sidebar => _buildSidebar(context, l10n),
        TabBarPlacement.rail => _buildRail(context, l10n),
      };
    }
    final content = _contentActions(context, l10n);
    final messages = _serverMessagesAction(context, l10n);
    final settings = _settingsAction(context, l10n);
    final actions = <_BottomNavAction>[...content, ?messages, settings];

    const maxInline = 5;
    final List<_BottomNavAction> tabs;
    final bool fill;
    if (actions.length <= maxInline) {
      tabs = actions;
      fill = false;
    } else {
      final primary = actions.take(4).toList();
      final overflow = actions.skip(4).toList();
      tabs = <_BottomNavAction>[
        ...primary,
        _BottomNavAction(
          icon: Icons.more_horiz_rounded,
          label: l10n.more,
          isActive: overflow.any((a) => a.isActive),
          onTap: () => _showMoreSheet(context, overflow),
        ),
      ];
      fill = true;
    }

    final row = Material(
      type: MaterialType.transparency,
      child: Row(
        mainAxisAlignment: fill
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < tabs.length; i++)
            fill
                ? Expanded(child: _buildTab(context, tabs[i], slot: i))
                : _buildTab(context, tabs[i], slot: i),
        ],
      ),
    );

    return _buildFloatingGlassBar(context, row);
  }

  Widget _buildFloatingGlassBar(
    BuildContext context,
    Widget row, {
    double height = _kBarHeight,
  }) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final accent = Theme.of(context).colorScheme.primary;
    // An emergency alert's strip stands on the tab bar, never over it.
    return EmergencyAlertStripLift(child: Padding(
      padding: EdgeInsets.fromLTRB(
        _kFloatingInset,
        0,
        _kFloatingInset,
        bottomInset > 0 ? bottomInset : _kFloatingInset,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: AppRadius.circular(_kFloatingRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.45),
              blurRadius: 30,
              spreadRadius: -12,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: adaptiveGlass(
          context: context,
          cornerRadius: _kFloatingRadius,
          blur: 28,
          tint: accent.withValues(alpha: 0.05),
          fallbackColor: _resolveBarColor(context, forSheet: true),
          child: SizedBox(height: height, child: row),
        ),
      ),
    ));
  }
}

/// One tab of the iPad's rail: its icon over its word, a 44 pt target at
/// least, and a hover highlight for a pointer (HIG Pointing devices, iPadOS:
/// "the pointer ... highlights" a control it is over). The highlight is a
/// tint behind the tab and nothing else, so nothing moves when it comes and
/// goes. It is drawn only for a pointer that hovers (a trackpad, a mouse, a
/// hovering Pencil): [InkResponse.onHover] comes from a MouseRegion, which a
/// finger never enters, so touch alone never shows it.
class _RailTab extends StatefulWidget {
  const _RailTab({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.slot,
    required this.labelFontSize,
    required this.iconBuilder,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final int slot;
  final double labelFontSize;
  final Widget Function(Color color) iconBuilder;

  @override
  State<_RailTab> createState() => _RailTabState();
}

class _RailTabState extends State<_RailTab> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final slotColor = AppColorScheme.navColorForSlot(widget.slot);
    final baseColor = slotColor ?? accent;
    final color = widget.isActive
        ? Color.lerp(baseColor, Colors.white, 0.30)!
        : (slotColor ?? Colors.white.withValues(alpha: 0.78));
    final Color background;
    if (widget.isActive) {
      background = baseColor.withValues(alpha: _hovered ? 0.28 : 0.18);
    } else {
      background = _hovered
          ? MobileBottomNavBar.railHoverColor
          : Colors.transparent;
    }
    return Semantics(
      button: true,
      selected: widget.isActive,
      label: widget.label,
      excludeSemantics: true,
      child: Tooltip(
        message: widget.label,
        preferBelow: false,
        child: InkResponse(
          onTap: widget.onTap,
          onHover: (hovering) {
            if (hovering != _hovered) setState(() => _hovered = hovering);
          },
          containedInkWell: true,
          highlightShape: BoxShape.rectangle,
          borderRadius: AppRadius.circular(14),
          hoverColor: Colors.transparent,
          child: Container(
            key: ValueKey<String>('ipad_rail_tab_surface_${widget.slot}'),
            constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            padding: const EdgeInsets.symmetric(
              horizontal: _MobileBottomNavBarState._railTabSidePadding,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: background,
              borderRadius: AppRadius.circular(14),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  widget.iconBuilder(color),
                  const SizedBox(height: 4),
                  Text(
                    widget.label,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      color: color,
                      fontSize: widget.labelFontSize,
                      fontWeight: widget.isActive
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNavAction {
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  /// Unread count drawn as a small red circle on the icon. Zero draws nothing.
  final int badgeCount;

  const _BottomNavAction({
    this.icon,
    this.iconBuilder,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badgeCount = 0,
  });
}

class _SheetSurface extends StatelessWidget {
  final Color color;
  final Widget child;

  const _SheetSurface({required this.color, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: Material(color: color, child: child),
    );
  }
}
