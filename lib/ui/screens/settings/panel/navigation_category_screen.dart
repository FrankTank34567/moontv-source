part of '../settings_side_panel.dart';

class _NavigationCategoryScreen extends StatefulWidget {
  const _NavigationCategoryScreen();

  @override
  State<_NavigationCategoryScreen> createState() =>
      _NavigationCategoryScreenState();
}

class _NavigationCategoryScreenState extends State<_NavigationCategoryScreen> {
  late final PluginSyncService _syncService;
  bool _navbarNormalizeQueued = false;

  @override
  void initState() {
    super.initState();
    _syncService = GetIt.instance<PluginSyncService>();
    _syncService.addListener(_onSyncChanged);
    // The Discover switch waits for the server's answer for this profile;
    // ask for it here too, so the switch comes without a visit to Home
    // (the owner 2026-11-12: "it doesn't seem to work when toggled in settings").
    _discover = DiscoverAccess.maybeInstance;
    _discover?.addListener(_onSyncChanged);
    _discover?.askIfNeeded();
  }

  DiscoverAccess? _discover;

  @override
  void dispose() {
    _syncService.removeListener(_onSyncChanged);
    _discover?.removeListener(_onSyncChanged);
    super.dispose();
  }

  void _onSyncChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final availableNavbarPositions = NavigationLayout.availableNavbarPositions;
    final prefs = GetIt.instance<UserPreferences>();
    final currentNavbarPosition = prefs.get(UserPreferences.navbarPosition);
    if (!NavigationLayout.allowBottomNavbar &&
        currentNavbarPosition == NavbarPosition.bottom &&
        !_navbarNormalizeQueued) {
      _navbarNormalizeQueued = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _navbarNormalizeQueued = false;
        if (!mounted) return;
        prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        NavigationLayout.positionNotifier.value = NavbarPosition.top;
        _pushPersonalizationSync();
      });
    }
    // The iPhone and iPad draw their own labelled tab bars
    // (NavigationLayout.usesAnyTabBar), which take no style, colour,
    // opacity, label or Guide and Recordings switch (settings audit
    // 2026-11-21), so those rows are not drawn there.
    final tabBars = PlatformDetection.isIOS;
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.navigation)),
      body: ListView(
        children: [
          if (!tabBars) ...[
          _SectionHeader(l10n.appearance),
          adaptiveListSection(
            children: [
              EnumPreferenceTile<NavbarPosition>(
                preference: UserPreferences.navbarPosition,
                title: l10n.navigationStyle,
                icon: Icons.view_sidebar,
                values: availableNavbarPositions,
                labelOf: (v) => switch (v) {
                  NavbarPosition.top => l10n.topBar,
                  NavbarPosition.left => l10n.leftSidebar,
                  NavbarPosition.bottom => l10n.bottomBar,
                },
                onChanged: () {
                  final pos = GetIt.instance<UserPreferences>().get(
                    UserPreferences.navbarPosition,
                  );
                  NavigationLayout.positionNotifier.value = pos;
                  _pushPersonalizationSync();
                },
              ),
              // A theme whose bar is see-through (Glass, the default, and
              // Neon: transparentNavbarSurface) draws no bar colour, so
              // neither control changes anything under it (settings audit
              // 2026-11-21, B #6).
              if (!ThemeRegistry.active.transparentNavbarSurface) ...[
              _NavbarColorPickerTile(onChanged: _pushPersonalizationSync),
              SliderPreferenceTile(
                preference: UserPreferences.navbarOpacity,
                title: l10n.navbarOpacity,
                icon: Icons.opacity,
                min: 0,
                max: 100,
                divisions: 20,
                labelOf: (v) => '$v%',
              ),
              ],
            ],
          ),
          ],
          _SectionHeader(l10n.navButtons),
          adaptiveListSection(
            children: [
              // The order, and the same on and off switches, in one place.
              // The switches below stay exactly as they were: this is a second
              // door to them, not a replacement, and it is the only door to
              // the order.
              // TODO(l10n)
              ListTile(
                leading: const Icon(Icons.swap_vert),
                title: Text(AppLocalizations.of(context).navButtonOrder),
                subtitle: Text(
                  AppLocalizations.of(context).navButtonOrderSubtitle,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    context.pushSettingsScreen(const _NavbarOrderScreen()),
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.showShuffleButton,
                title: l10n.showShuffleButton,
                subtitle: l10n.settingsShowShuffleButtonInNavigation,
                icon: Icons.shuffle,
                onChanged: _pushPersonalizationSync,
              ),
              // The switch above writes through its own binding, so this watches
              // the preferences directly and shows the picker the moment it's on.
              ListenableBuilder(
                listenable: prefs,
                builder: (context, _) =>
                    prefs.get(UserPreferences.showShuffleButton)
                    ? _ShuffleContentTypePickerTile(
                        onChanged: _pushPersonalizationSync,
                      )
                    : const SizedBox.shrink(),
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.showGenresButton,
                title: l10n.showGenresButton,
                subtitle: l10n.settingsShowGenresButtonInNavigation,
                icon: Icons.theater_comedy,
                onChanged: _pushPersonalizationSync,
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.showFavoritesButton,
                title: l10n.showFavoritesButton,
                subtitle: l10n.settingsShowFavoritesButtonInNavigation,
                icon: Icons.favorite,
                onChanged: _pushPersonalizationSync,
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.showLibrariesInToolbar,
                title: l10n.showLibrariesInToolbar,
                subtitle: l10n.settingsShowLibrariesButtonInNavigation,
                icon: Icons.video_library,
                onChanged: _pushPersonalizationSync,
              ),
              // The three live TV nav entries. They are listed here whatever
              // the server serves, because the library list is loaded
              // asynchronously by the nav widgets and a switch that appears a
              // second late is worse than one that says when it applies. The
              // nav widgets keep the capability gate, so none of these can put
              // a dead button on a server without live TV.
              // TODO(l10n): plain English until a build can regenerate
              // AppLocalizations.
              SwitchPreferenceTile(
                preference: UserPreferences.showLiveTvButton,
                title: AppLocalizations.of(context).navShowLiveTv,
                subtitle:
                    AppLocalizations.of(context).navShowLiveTvSubtitle,
                icon: Icons.live_tv,
                onChanged: _pushPersonalizationSync,
              ),
              if (!tabBars)
              SwitchPreferenceTile(
                preference: UserPreferences.showLiveTvRecordingsButton,
                title: AppLocalizations.of(context).navShowRecordings,
                subtitle:
                    AppLocalizations.of(context).navShowRecordingsSubtitle,
                icon: recordingsIcon,
                onChanged: _pushPersonalizationSync,
              ),
              if (!tabBars)
              SwitchPreferenceTile(
                preference: UserPreferences.showLiveTvGuideButton,
                title: AppLocalizations.of(context).navShowGuide,
                subtitle:
                    AppLocalizations.of(context).navShowGuideSubtitle,
                icon: Icons.grid_view_rounded,
                onChanged: _pushPersonalizationSync,
              ),
              // "Always show menu words" is on Personalization's first screen
              // since 2026-11-22 (design drift review M3), where a household
              // looking for the menu's words finds it.
              SwitchPreferenceTile(
                preference: UserPreferences.enableFolderView,
                title: l10n.enableFolderView,
                subtitle: l10n.showFolderBrowsingOption,
                icon: Icons.folder,
                onChanged: _pushPersonalizationSync,
              ),
              // The Discover entry exists only for a profile the server
              // answered 200 for (2026-10-24), so its switch does too.
              if (DiscoverAccess.maybeInstance?.offered ?? false)
                SwitchPreferenceTile(
                  preference: UserPreferences.showSeerrButton,
                  title: l10n.showSeerrButton,
                  subtitle: l10n.settingsShowSeerrButtonInNavigation,
                  // The navigation bar's own Discover icon, not the service's
                  // logo (rule 13, plain-words pass 2026-09-25).
                  iconBuilder: (size, color) => Icon(
                    Icons.video_library_outlined,
                    size: size,
                    color: color,
                  ),
                  onChanged: _pushPersonalizationSync,
                ),
              SwitchPreferenceTile(
                preference: UserPreferences.showServerMessagesButton,
                title: l10n.serverMessagesShowButton,
                subtitle: l10n.serverMessagesShowButtonSubtitle,
                icon: Icons.info_outline_rounded,
                onChanged: _pushPersonalizationSync,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
