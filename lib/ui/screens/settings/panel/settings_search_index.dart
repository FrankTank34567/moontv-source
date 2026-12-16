part of '../settings_side_panel.dart';

/// One thing the settings search can surface: a screen or a single setting.
/// Opening a leaf lands on the screen that holds it, so [subtitle] carries the
/// breadcrumb that tells the user where they are about to go.
class _SettingsSearchEntry {
  _SettingsSearchEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onOpen,
    required String matchText,
  }) : titleLower = title.toLowerCase(),
       haystack = matchText.toLowerCase();

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onOpen;
  final String titleLower;
  final String haystack;
}

/// One source screen worth of entries. Every setting on a screen shares its
/// breadcrumb and the screen it opens, so declaring the screen once keeps
/// each setting below down to a title and a few keywords.
class _SearchSection {
  _SearchSection({
    required this.slug,
    required this.path,
    required this.icon,
    required this.open,
  });

  final String slug;

  /// Breadcrumb segments ending with this screen's own title.
  final List<String> path;
  final IconData icon;
  final VoidCallback open;

  _SettingsSearchEntry screen({List<String> keywords = const []}) =>
      _SettingsSearchEntry(
        id: slug,
        title: path.last,
        subtitle: path.length > 1
            ? path.sublist(0, path.length - 1).join(' › ')
            : '',
        icon: icon,
        onOpen: open,
        matchText: [...path, ...keywords].join(' '),
      );

  /// [header] is the section header the setting sits under, worth passing
  /// when a screen uses the same title twice so the results can be told apart.
  _SettingsSearchEntry leaf(
    String id,
    String title, {
    String? subtitle,
    List<String> keywords = const [],
    String? header,
  }) => _SettingsSearchEntry(
    id: '$slug.$id',
    title: title,
    subtitle: header == null
        ? path.join(' › ')
        : '${path.join(' › ')} › $header',
    icon: icon,
    onOpen: open,
    matchText: [title, ?subtitle, ...keywords, ...path].join(' '),
  );
}

/// Ranks [index] against [query]. Every word has to appear somewhere in an
/// entry, and entries whose title starts with or contains the whole query
/// outrank keyword only hits. Ties keep the order the panel lists things in.
List<_SettingsSearchEntry> _filterSettingsIndex(
  List<_SettingsSearchEntry> index,
  String query,
) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return const [];
  final tokens = q.split(RegExp(r'\s+'));

  final scored = <({int score, int order, _SettingsSearchEntry entry})>[];
  for (var i = 0; i < index.length; i++) {
    final entry = index[i];
    if (!tokens.every(entry.haystack.contains)) continue;
    final score = entry.titleLower.startsWith(q)
        ? 3
        : entry.titleLower.contains(q)
        ? 2
        : 1;
    scored.add((score: score, order: i, entry: entry));
  }
  scored.sort((a, b) {
    final byScore = b.score.compareTo(a.score);
    return byScore != 0 ? byScore : a.order.compareTo(b.order);
  });
  return [for (final match in scored.take(30)) match.entry];
}

/// The whole settings tree flattened for search. It is built fresh each time
/// so titles follow the language and the gates follow the device, matching
/// what the source screens themselves check. Gates that depend on another
/// preference are left out on purpose. The setting still exists either way,
/// and the screen it lives on decides whether to draw it.
List<_SettingsSearchEntry> _buildSettingsSearchIndex({
  required AppLocalizations l10n,
  required bool showAdmin,
  required bool showThemeEditor,
  required void Function(Widget screen) push,
  required VoidCallback openAdmin,
  required VoidCallback openThemeEditor,
}) {
  final seerrAvailable = GetIt.instance<PluginSyncService>().seerrAvailable;
  final discoverOffered = DiscoverAccess.maybeInstance?.offered ?? false;
  final tmdbAvailable = GetIt.instance<PluginSyncService>().tmdbAvailable;
  final pluginAvailable = GetIt.instance<PluginSyncService>().pluginAvailable;
  final pluginKnownAbsent =
      GetIt.instance<PluginSyncService>().pluginKnownAbsent;
  final prefs = GetIt.instance<UserPreferences>();
  // The CALM! rows its own screen draws under its first row
  // (calm_settings_screen.dart).
  final calmLiveOffered = prefs.get(UserPreferences.calmAdvertReplacement) !=
      CalmAdvertReplacement.off;

  final account = _SearchSection(
    slug: 'account',
    path: [l10n.settingsAccountSecurity],
    icon: Icons.lock,
    open: () => push(const _AuthenticationCategoryScreen()),
  );
  final personalization = _SearchSection(
    slug: 'personalization',
    path: [l10n.settingsPersonalization],
    icon: Icons.palette,
    open: () => push(const _CustomizationCategoryScreen()),
  );
  final playback = _SearchSection(
    slug: 'playback',
    path: [l10n.settingsPlaybackSyncplay],
    icon: Icons.play_circle,
    open: () => push(const _PlaybackCategoryScreen()),
  );
  final integrations = _SearchSection(
    slug: 'integrations',
    path: [l10n.integrations],
    icon: Icons.hub,
    open: () => push(const _IntegrationsScreen()),
  );
  final pin = _SearchSection(
    slug: 'pin',
    path: [l10n.settingsAccountSecurity, l10n.pinCode],
    icon: Icons.pin,
    open: () => push(const PinCodeSettingsScreen()),
  );
  final parental = _SearchSection(
    slug: 'parental',
    path: [l10n.settingsAccountSecurity, l10n.settingsBlockedRatings],
    icon: Icons.shield,
    open: () => push(const ParentalSettingsScreen()),
  );
  final style = _SearchSection(
    slug: 'style',
    path: [l10n.settingsPersonalization, l10n.settingsGeneralStyle],
    icon: Icons.style,
    open: () => push(const _GeneralStyleScreen()),
  );
  final themes = _SearchSection(
    slug: 'themes',
    path: [
      l10n.settingsPersonalization,
      l10n.settingsGeneralStyle,
      l10n.settingsAppearanceTheme,
    ],
    icon: Icons.color_lens,
    open: () => push(const AppearanceThemeScreen()),
  );
  final themeStore = _SearchSection(
    slug: 'theme-store',
    path: [
      l10n.settingsPersonalization,
      l10n.settingsGeneralStyle,
      l10n.themeStore,
    ],
    icon: Icons.storefront,
    open: () => push(const ThemeStoreScreen()),
  );
  final savedThemes = _SearchSection(
    slug: 'saved-themes',
    path: [
      l10n.settingsPersonalization,
      l10n.settingsGeneralStyle,
      l10n.savedThemesTitle,
    ],
    icon: Icons.bookmark,
    open: () => push(const SavedThemesScreen()),
  );
  final details = _SearchSection(
    slug: 'details',
    path: [l10n.settingsPersonalization, l10n.settingsDetailsScreen],
    icon: Icons.article,
    open: () => push(const _DetailsScreenSettingsScreen()),
  );
  final detailButtons = _SearchSection(
    slug: 'detail-buttons',
    path: [
      l10n.settingsPersonalization,
      l10n.settingsDetailsScreen,
      l10n.detailButtons,
    ],
    icon: Icons.smart_button,
    open: () => push(const _DetailButtonsScreen()),
  );
  final navigation = _SearchSection(
    slug: 'navigation',
    path: [l10n.settingsPersonalization, l10n.navigation],
    icon: Icons.navigation,
    open: () => push(const _NavigationCategoryScreen()),
  );
  final navbarOrder = _SearchSection(
    slug: 'navbar-order',
    path: [l10n.settingsPersonalization, l10n.navigation, l10n.navButtonOrder],
    icon: Icons.swap_vert,
    open: () => push(const _NavbarOrderScreen()),
  );
  final emergencyAlerts = _SearchSection(
    slug: 'emergency-alerts',
    path: [EmergencyAlertWords.title],
    icon: Icons.campaign_outlined,
    open: () => push(const EmergencyAlertsSettingsScreen()),
  );
  final screensaver = _SearchSection(
    slug: 'screensaver',
    path: [l10n.settingsPersonalization, l10n.screensaver],
    icon: Icons.wallpaper,
    open: () => push(const ScreensaverSettingsScreen()),
  );
  final home = _SearchSection(
    slug: 'home',
    path: [l10n.settingsPersonalization, l10n.homeScreen],
    icon: Icons.home,
    open: () => push(const _HomeScreenCategoryScreen()),
  );
  final homeSections = _SearchSection(
    slug: 'home-sections',
    path: [l10n.settingsPersonalization, l10n.homeScreen, l10n.homeSections],
    icon: Icons.reorder,
    open: () => push(const HomeSectionsScreen(showGeneralOptions: false)),
  );
  final rowToggles = _SearchSection(
    slug: 'row-toggles',
    path: [l10n.settingsPersonalization, l10n.homeScreen, l10n.homeRowToggles],
    icon: Icons.toggle_on,
    open: () => push(const HomeRowTogglesScreen()),
  );
  final rowImages = _SearchSection(
    slug: 'row-images',
    path: [
      l10n.settingsPersonalization,
      l10n.homeScreen,
      l10n.perRowImageTypeSelection,
    ],
    icon: Icons.image,
    open: () => push(const HomeRowsImageTypeScreen()),
  );
  final externalLists = _SearchSection(
    slug: 'external-lists',
    path: [l10n.integrations, l10n.externalLists],
    icon: Icons.playlist_add,
    open: () => push(const _ExternalListsScreen()),
  );
  final imdbLists = _SearchSection(
    slug: 'imdb',
    path: [l10n.integrations, l10n.externalLists, l10n.extListsImdb],
    icon: Icons.list_alt,
    open: () => push(const _ImdbListsScreen()),
  );
  final tmdbLists = _SearchSection(
    slug: 'tmdb',
    path: [l10n.integrations, l10n.externalLists, l10n.extListsTmdb],
    icon: Icons.list_alt,
    open: () => push(const _TmdbListsScreen()),
  );
  final calendars = _SearchSection(
    slug: 'calendars',
    path: [l10n.integrations, l10n.externalLists, l10n.extListsUpcoming],
    icon: Icons.calendar_month,
    open: () => push(const _UpcomingCalendarsScreen()),
  );
  final seerrLists = _SearchSection(
    slug: 'seerr-lists',
    // Must match the tile's own title in external_lists_screen.dart (was
    // 'Seerr Lists'; rule 13, 2026-09-25).
    path: [l10n.integrations, l10n.externalLists, l10n.extListsDiscover],
    icon: Icons.list_alt,
    open: () => push(const _SeerrListsScreen()),
  );
  final customRows = _SearchSection(
    slug: 'custom-rows',
    path: [l10n.integrations, l10n.externalLists, l10n.extListsWizard],
    icon: Icons.dashboard_customize,
    open: () => push(const _CustomListsScreen()),
  );
  final libraries = _SearchSection(
    slug: 'libraries',
    path: [l10n.settingsPersonalization, l10n.libraries],
    icon: Icons.video_library,
    open: () => push(const _LibrariesCategoryScreen()),
  );
  final libraryVisibility = _SearchSection(
    slug: 'library-visibility',
    path: [
      l10n.settingsPersonalization,
      l10n.libraries,
      l10n.libraryVisibility,
    ],
    icon: Icons.visibility,
    open: () => push(const LibraryVisibilityScreen()),
  );
  final mediaBar = _SearchSection(
    slug: 'media-bar',
    path: [l10n.settingsPersonalization, l10n.mediaBar],
    icon: Icons.featured_video,
    open: () => push(const MediaBarSettingsScreen()),
  );
  final previews = _SearchSection(
    slug: 'previews',
    path: [l10n.settingsPersonalization, l10n.localPreviews],
    icon: Icons.preview,
    open: () => push(const LocalPreviewsSettingsScreen()),
  );
  final seasonal = _SearchSection(
    slug: 'seasonal',
    path: [l10n.settingsPersonalization, l10n.seasonalEffects],
    icon: Icons.celebration,
    open: () => push(const _SeasonalEffectsScreen()),
  );
  final themeMusic = _SearchSection(
    slug: 'theme-music',
    path: [l10n.settingsPersonalization, l10n.themeMusic],
    icon: Icons.music_note,
    open: () => push(const _ThemeMusicScreen()),
  );
  final video = _SearchSection(
    slug: 'video',
    path: [
      l10n.settingsPlaybackSyncplay,
      l10n.settingsVideoPlaybackPreferences,
    ],
    icon: Icons.play_circle_outline,
    open: () => push(const _VideoPlaybackScreen()),
  );
  final liveTvSection = _SearchSection(
    slug: 'live-tv',
    path: [l10n.settingsPlaybackSyncplay, l10n.liveTv],
    icon: Icons.live_tv,
    open: () => push(const _LiveTvSettingsScreen()),
  );
  final liveTvChannels = _SearchSection(
    slug: 'live-tv-channels',
    path: [l10n.settingsPlaybackSyncplay, l10n.liveTv, l10n.channels],
    icon: Icons.list_alt,
    open: () => push(const _LiveTvChannelsScreen()),
  );
  final remoteButtons = _SearchSection(
    slug: 'remote-buttons',
    path: [l10n.settingsPlaybackSyncplay, l10n.liveTv, l10n.remoteButtonsTitle],
    icon: Icons.settings_remote_outlined,
    open: () => push(const _RemoteButtonsScreen()),
  );
  final playbackControls = _SearchSection(
    slug: 'playback-controls',
    path: [l10n.settingsPlaybackSyncplay, l10n.liveTv, l10n.liveTvSettingsPlaybackControls],
    icon: Icons.view_week_outlined,
    open: () => push(const _PlaybackControlsScreen()),
  );
  final playbackTime = _SearchSection(
    slug: 'playback-time',
    path: [
      l10n.settingsPlaybackSyncplay,
      l10n.settingsVideoPlaybackPreferences,
      l10n.playbackTimeDisplay,
    ],
    icon: Icons.timer_outlined,
    open: () => push(const _PlaybackTimeLayoutScreen()),
  );
  final osdButtons = _SearchSection(
    slug: 'osd-buttons',
    path: [
      l10n.settingsPlaybackSyncplay,
      l10n.settingsVideoPlaybackPreferences,
      l10n.osdButtons,
    ],
    icon: Icons.smart_button,
    // The Apple TV's Player Buttons are on the one drawer screen (2026-11-22).
    open: () => push(
      PlatformDetection.isAppleTV
          ? const _PlaybackControlsScreen()
          : const _OsdButtonsScreen(),
    ),
  );
  final audio = _SearchSection(
    slug: 'audio',
    path: [l10n.settingsPlaybackSyncplay, l10n.settingsAudioPreferences],
    icon: Icons.audiotrack,
    open: () => push(const _AudioPreferencesScreen()),
  );
  final subtitles = _SearchSection(
    slug: 'subtitles',
    path: [l10n.settingsPlaybackSyncplay, l10n.subtitlePreferences],
    icon: Icons.subtitles,
    open: () => push(const SubtitleSettingsScreen()),
  );
  final subtitleStyle = _SearchSection(
    slug: 'subtitle-style',
    path: [
      l10n.settingsPlaybackSyncplay,
      l10n.subtitlePreferences,
      l10n.subtitleCustomization,
    ],
    icon: Icons.format_color_text,
    open: () => push(const SubtitleCustomizationScreen()),
  );
  final automation = _SearchSection(
    slug: 'automation',
    path: [l10n.settingsPlaybackSyncplay, l10n.settingsAutomationAndQueue],
    icon: Icons.queue_play_next,
    open: () => push(const _AutomationQueueScreen()),
  );
  // CALM!'s own screen, on the first settings level (the owner, 2026-11-22).
  final calm = _SearchSection(
    slug: 'calm',
    path: [kCalmName],
    icon: Icons.landscape_outlined,
    open: () => push(const _CalmSettingsScreen()),
  );
  final downloads = _SearchSection(
    slug: 'downloads',
    path: [l10n.settingsPlaybackSyncplay, l10n.settingsOfflineDownloads],
    icon: Icons.download,
    open: () => push(const DownloadSettingsScreen()),
  );
  final emulatorCores = _SearchSection(
    slug: 'emulator-cores',
    path: [l10n.settingsPlaybackSyncplay, l10n.emulatorCores],
    icon: Icons.videogame_asset,
    open: () => push(const EmulatorCoresScreen()),
  );
  final downloadedGames = _SearchSection(
    slug: 'downloaded-games',
    path: [l10n.settingsPlaybackSyncplay, l10n.downloadedGames],
    icon: Icons.videogame_asset,
    open: () => push(const DownloadedGamesScreen()),
  );
  final syncplay = _SearchSection(
    slug: 'syncplay',
    path: [l10n.settingsPlaybackSyncplay, l10n.syncPlay],
    icon: Icons.groups,
    open: () => push(const _SyncPlaySettingsScreen()),
  );
  final advanced = _SearchSection(
    slug: 'advanced',
    path: [l10n.settingsPlaybackSyncplay, l10n.advancedOptions],
    icon: Icons.tune,
    open: () => push(const _AdvancedOptionsScreen()),
  );
  final plugin = _SearchSection(
    slug: 'plugin',
    path: [l10n.integrations, l10n.pluginLabel],
    icon: Icons.extension,
    open: () => push(const _PluginScreen()),
  );
  final metadata = _SearchSection(
    slug: 'metadata',
    path: [l10n.integrations, l10n.settingsMetadataAndRatings],
    icon: Icons.star,
    open: () => push(const _MetadataRatingsScreen()),
  );
  final ratingSources = _SearchSection(
    slug: 'rating-sources',
    path: [
      l10n.integrations,
      l10n.settingsMetadataAndRatings,
      l10n.ratingSources,
    ],
    icon: Icons.star_half,
    open: () => push(const RatingsConfigScreen()),
  );
  final seerr = _SearchSection(
    slug: 'seerr',
    path: [l10n.integrations, l10n.requestsScreenTitle],
    icon: Icons.movie_filter,
    open: () => push(const SeerrConfigScreen()),
  );
  final about = _SearchSection(
    slug: 'about',
    path: [l10n.aboutTitle],
    icon: Icons.info_outline,
    open: () => push(const _AboutCategoryScreen()),
  );
  final diagnostics = _SearchSection(
    slug: 'diagnostics',
    path: [l10n.aboutTitle, l10n.aboutDiagnosticsAndLogging],
    icon: Icons.bug_report,
    open: () => push(const DiagnosticsSettingsScreen()),
  );

  // Match-only synonyms for the admin entry (see the note on keywords above
  // [entries]).
  const adminKeywords = ['server', 'dashboard', 'users'];

  // Every title, subtitle, header and breadcrumb below is the settings
  // screen's own ARB key, so a search result reads exactly as the tile it
  // opens (round 12 settings search sweep, 2026-11-01). The `keywords:` lists
  // stay English on purpose: they are match-only synonyms a viewer never
  // reads, typed words that should still find the row (the retired "home
  // page" and "adverts", product names such as "jellyseerr" and "exoplayer",
  // codec names), which the ARB's own guards keep out of any string a
  // household meets. A keyword is matched, never shown.
  final entries = <_SettingsSearchEntry>[
    if (showAdmin)
      _SettingsSearchEntry(
        id: 'admin',
        title: l10n.administration,
        subtitle: l10n.settingsAdministrationSubtitle,
        icon: Icons.admin_panel_settings,
        onOpen: openAdmin,
        matchText: [
          l10n.administration,
          l10n.settingsAdministrationSubtitle,
          ...adminKeywords,
        ].join(' '),
      ),
    if (showThemeEditor)
      _SettingsSearchEntry(
        id: 'theme-editor',
        title: l10n.themeEditor,
        subtitle: l10n.themeEditorSubtitle,
        icon: Icons.brush,
        onOpen: openThemeEditor,
        matchText: '${l10n.themeEditor} ${l10n.themeEditorSubtitle}',
      ),

    account.screen(keywords: ['login', 'password', 'server']),
    account.leaf('pref_auto_login_behavior', l10n.autoLogin, keywords: [
      'startup',
      'remember',
    ]),
    account.leaf(
      'pref_whos_watching_pin',
      l10n.whosWatchingPinTitle,
      subtitle: l10n.whosWatchingPinDescription,
      keywords: ['pin', 'profile', 'who is watching', 'kids', 'password'],
    ),
    account.leaf(
      'pref_always_authenticate',
      l10n.alwaysAuthenticate,
      subtitle: l10n.requirePasswordWithToken,
      keywords: ['password'],
    ),
    account.leaf('pref_language_override', l10n.interfaceLanguage, keywords: [
      'locale',
      'translation',
    ]),
    if (!PlatformDetection.isWeb) ...[
      account.leaf('pref_user_sort_by', l10n.settingsSortServersBy, keywords: [
        'server order',
      ]),
      // Hidden on Apple TV along with the tile it points at: Back at the home
      // screen leaves the app there and nothing asks first.
      // Nor the iPhone or iPad: an iOS app cannot quit itself.
      if (RemoteButtonMap.interceptsBackAtRoot && !PlatformDetection.isIOS)
        account.leaf(
          'confirm_exit',
          l10n.confirmExit,
          subtitle: l10n.showConfirmationBeforeExiting,
          keywords: ['quit', 'close'],
        ),
      account.leaf(
        'pref_allow_self_signed_certs',
        l10n.settingsAllowSelfSignedCerts,
        // The words the screen shows (pinned certificates), not the old
        // "every connection" ones (settings audit 2026-11-21).
        subtitle: l10n.settingsAllowSelfSignedCertsPinnedSubtitle,
        keywords: ['certificate', 'ssl', 'https', 'insecure'],
      ),
    ],
    pin.screen(keywords: ['lock', 'passcode']),
    pin.leaf(
      'enable',
      l10n.enablePinCode,
      subtitle: l10n.requirePinToAccess,
      keywords: ['lock', 'passcode'],
    ),
    pin.leaf('change', l10n.changePin, subtitle: l10n.setNewPinCode),
    pin.leaf('remove', l10n.removePin, subtitle: l10n.removePinProtection),
    parental.screen(keywords: [
      'parental controls',
      'age',
      'content rating',
      'block',
      'kids',
    ]),

    personalization.screen(keywords: ['appearance', 'customization', 'theme']),
    // The top menu's words, on Personalization's first screen (2026-11-22).
    if (!PlatformDetection.isIOS)
    personalization.leaf(
      'pref_navbar_always_expanded',
      l10n.navbarAlwaysExpanded,
      subtitle: l10n.settingsAlwaysExpandNavbarLabels,
      header: l10n.appearance,
      keywords: [
        'labels',
        'words',
        'names',
        'text',
        'menu',
        'top menu',
        'navbar',
        'navigation',
        'icons',
      ],
    ),
    // The one sounds switch, app-wide since 2026-09-26 (it was under Live TV).
    personalization.leaf(
      'liveTvSoundCues',
      l10n.personalizationSounds,
      subtitle: l10n.personalizationSoundsSubtitle,
      header: l10n.personalizationSounds,
      keywords: ['sound', 'sounds', 'tone', 'click', 'beep', 'audio cues'],
    ),
    style.screen(keywords: ['appearance', 'look']),
    style.leaf('pref_interface_style', l10n.interfaceStyle, keywords: [
      'classic',
      'modern',
    ]),
    if (PlatformDetection.canOverrideInterfaceLayout)
      style.leaf('pref_interface_layout', l10n.interfaceLayout, keywords: [
        'tv mode',
        'leanback',
        'force',
      ]),
    themes.screen(keywords: ['theme', 'color scheme', 'glass', 'neon']),
    if (AppColorScheme.isGlass)
      style.leaf('pref_glass_quality', l10n.glassQuality, keywords: [
        'blur',
        'performance',
      ]),
    themeStore.screen(keywords: ['download themes', 'community']),
    savedThemes.screen(keywords: ['custom themes', 'manage']),
    // Not offered on iPhone and iPad (HIG audit H11), so not found there.
    if (!PlatformDetection.isIOS)
      style.leaf('focus_color', l10n.focusBorderColor, keywords: [
        'highlight',
        'accent',
      ]),
    if (PlatformDetection.isTV)
      style.leaf(
        'pref_prefer_system_ime_keyboard',
        l10n.keyboardPreferSystemIme,
        subtitle: l10n.keyboardPreferSystemImeDescription,
        keywords: ['keyboard', 'input'],
      ),
    if (GamepadNavigationScope.isConfigurable)
      style.leaf(
        'pref_gamepad_navigation_enabled',
        l10n.gamepadNavigation,
        subtitle: l10n.gamepadNavigationDescription,
        keywords: ['gamepad', 'controller', 'input'],
      ),
    if (!PlatformDetection.isIOS)
    style.leaf('pref_clock_behavior', l10n.clockDisplay, keywords: ['time']),
    style.leaf(
      'pref_use_24_hour_clock',
      l10n.settingsTwentyFourHourClock,
      subtitle: l10n.settingsTwentyFourHourClockSubtitle,
      keywords: ['time format', 'am pm'],
    ),
    if (!PlatformDetection.useMobileUi)
      style.leaf(
        'pref_card_focus_expansion',
        l10n.focusExpansionAnimation,
        subtitle: l10n.scaleFocusedCards,
        keywords: ['zoom', 'cards'],
      ),
    if (!PlatformDetection.isIOS)
      style.leaf('pref_desktop_ui_scale', l10n.desktopUiScale, keywords: [
        'size',
        'zoom',
        'scaling',
      ]),
    // Drawn only with a mouse (general_style_screen: useDesktopUi).
    if (PlatformDetection.useDesktopUi)
    style.leaf(
      'pref_desktop_scroll_sensitivity',
      l10n.scrollSensitivity,
      subtitle: l10n.scrollSensitivitySubtitle,
      keywords: ['mouse', 'wheel', 'speed', 'scrolling'],
    ),
    style.leaf(
      'pref_show_backdrop',
      l10n.backgroundBackdrops,
      subtitle: l10n.showBackdropImages,
      keywords: ['background images'],
    ),
    style.leaf(
      'pref_oled_mode',
      l10n.oledMode,
      subtitle: l10n.oledModeSubtitle,
      keywords: [
        'oled',
        'amoled',
        'true black',
        'pure black',
        'vibrance',
        'saturation',
        'contrast',
      ],
    ),
    style.leaf(
      'pref_oled_protection',
      l10n.styleOledProtection,
      subtitle: l10n.styleOledProtectionSubtitle,
      keywords: ['oled', 'burn in', 'burn-in', 'image retention', 'pixel shift'],
    ),
    style.leaf(
      'browsingBackgroundBlurAmount',
      l10n.browsingBackgroundBlur,
      keywords: ['backdrop'],
    ),
    style.leaf(
      'pref_watched_indicator_behavior',
      l10n.watchedIndicators,
      keywords: ['checkmark', 'seen', 'badge'],
    ),

    details.screen(keywords: ['movie page', 'show page', 'item page']),
    details.leaf('pref_detail_screen_style', l10n.detailScreenStyle, keywords: [
      'classic',
      'modern',
    ]),
    details.leaf('detailsBackgroundBlurAmount', l10n.detailsBackgroundBlur),
    details.leaf(
      'pref_detail_expanded_tabs',
      l10n.expandedTabs,
      subtitle: l10n.expandedTabsSubtitle,
    ),
    details.leaf(
      'pref_detail_show_technical_details',
      l10n.showTechnicalDetails,
      subtitle: l10n.showTechnicalDetailsSubtitle,
      keywords: ['codec', 'bitrate info'],
    ),
    details.leaf(
      'pref_detail_trailers_external',
      l10n.openTrailersExternally,
      subtitle: l10n.openTrailersExternallySubtitle,
      keywords: ['youtube', 'trailer', 'external app'],
    ),
    details.leaf(
      'pref_hide_details_media_description',
      l10n.hideDetailsMediaDescription,
      subtitle: l10n.hideDetailsMediaDescriptionSubtitle,
      keywords: ['spoiler', 'description', 'overview'],
    ),
    details.leaf(
      'pref_detail_use_series_thumbnails',
      l10n.detailUseSeriesThumbnails,
      subtitle: l10n.detailUseSeriesThumbnailsSubtitle,
      keywords: ['spoiler', 'thumbnails', 'series artwork'],
    ),
    details.leaf(
      'pref_recommendation_system_source',
      l10n.recommendationSystem,
      keywords: ['similar', 'suggestions'],
    ),
    details.leaf(
      'pref_recommendations_apply_parental_rating_cap',
      l10n.recommendationsApplyParentalRatingCap,
      subtitle: l10n.recommendationsApplyParentalRatingCapSubtitle,
    ),
    detailButtons.screen(keywords: [
      'action buttons',
      'hide',
      'reorder',
      'shuffle',
      'trailer',
      'favorite',
      'playlist',
    ]),

    navigation.screen(keywords: ['navbar', 'toolbar', 'sidebar']),
    navbarOrder.screen(keywords: [
      'order',
      'reorder',
      'arrange',
      'rearrange',
      'move buttons',
      'navbar',
      'toolbar',
      'sidebar',
    ]),
    // Not on the iPhone or iPad, as their rows are not (their tab bars take
    // none of these; settings audit 2026-11-21).
    if (!PlatformDetection.isIOS)
    navigation.leaf('pref_navbar_position', l10n.navigationStyle, keywords: [
      'navbar position',
      'top',
      'left',
      'bottom',
    ]),
    if (!PlatformDetection.isIOS &&
        !ThemeRegistry.active.transparentNavbarSurface)
    navigation.leaf('navbarColor', l10n.navbarColor),
    if (!PlatformDetection.isIOS &&
        !ThemeRegistry.active.transparentNavbarSurface)
    navigation.leaf('navbarOpacity', l10n.navbarOpacity, keywords: [
      'transparency',
    ]),
    navigation.leaf(
      'pref_show_shuffle_button',
      l10n.showShuffleButton,
      subtitle: l10n.settingsShowShuffleButtonInNavigation,
      keywords: ['random'],
    ),
    navigation.leaf(
      'pref_shuffle_content_type',
      l10n.settingsShuffleContentTypeFilter,
      keywords: ['movies', 'shows'],
    ),
    navigation.leaf(
      'pref_show_genres_button',
      l10n.showGenresButton,
      subtitle: l10n.settingsShowGenresButtonInNavigation,
    ),
    navigation.leaf(
      'pref_show_favorites_button',
      l10n.showFavoritesButton,
      subtitle: l10n.settingsShowFavoritesButtonInNavigation,
    ),
    navigation.leaf(
      'pref_show_libraries_in_toolbar',
      l10n.showLibrariesInToolbar,
      subtitle: l10n.settingsShowLibrariesButtonInNavigation,
    ),
    // The Navigation screen's own keys, so these match its tiles.
    navigation.leaf(
      'pref_show_live_tv_button',
      l10n.navShowLiveTv,
      subtitle: l10n.navShowLiveTvSubtitle,
      keywords: ['live tv', 'nav', 'toolbar', 'sidebar', 'button', 'hide'],
    ),
    if (!PlatformDetection.isIOS)
    navigation.leaf(
      'pref_show_live_tv_recordings_button',
      l10n.navShowRecordings,
      subtitle: l10n.navShowRecordingsSubtitle,
      keywords: [
        'live tv',
        'recordings',
        'dvr',
        'nav',
        'toolbar',
        'sidebar',
        'button',
        'hide',
      ],
    ),
    if (!PlatformDetection.isIOS)
    navigation.leaf(
      'pref_show_live_tv_guide_button',
      l10n.navShowGuide,
      subtitle: l10n.navShowGuideSubtitle,
      keywords: [
        'live tv',
        'guide',
        'epg',
        'channels',
        'grid',
        'nav',
        'toolbar',
        'sidebar',
        'button',
      ],
    ),
    navigation.leaf(
      'enable_folder_view',
      l10n.enableFolderView,
      subtitle: l10n.showFolderBrowsingOption,
      keywords: ['directories'],
    ),
    if (discoverOffered)
      navigation.leaf(
        'pref_show_seerr_button',
        l10n.showSeerrButton,
        subtitle: l10n.settingsShowSeerrButtonInNavigation,
        keywords: ['requests'],
      ),

    if (UnifiedSearchPresence.activeOffered || DemoMode.instance.isActive)
      emergencyAlerts.screen(keywords: [
        'weather',
        'warning',
        'tornado',
        'emergency',
        'amber',
        'eas',
        'location',
        'county',
        'zip',
        // The home's own names for its kinds of alert (its catalog).
        for (final t in EmergencyAlertService.instance.catalog.types)
          t.name.toLowerCase(),
      ]),
    if (PlatformDetection.isTV) ...[
      screensaver.screen(keywords: ['idle', 'dim', 'burn in']),
      screensaver.leaf(
        'pref_screensaver_enabled',
        l10n.inAppScreensaver,
        subtitle: l10n.enableBuiltInScreensaver,
      ),
      screensaver.leaf('pref_screensaver_timeout', l10n.timeout, keywords: [
        'screensaver delay',
      ]),
      screensaver.leaf(
        'pref_screensaver_dimming',
        l10n.dimmingLevel,
        keywords: ['brightness'],
      ),
      screensaver.leaf(
        'pref_screensaver_clock_mode',
        l10n.showClock,
        keywords: ['screensaver clock'],
      ),
    ],

    home.screen(keywords: ['home page', 'rows']),
    home.leaf('pref_home_rows_style', l10n.rowsType, keywords: [
      'classic',
      'modern rows',
    ]),
    home.leaf(
      'pref_merge_continue_watching_next_up',
      l10n.mergeContinueWatchingAndNextUp,
      subtitle: l10n.combineBothRows,
      keywords: ['continue watching', 'next up'],
    ),
    home.leaf(
      'pref_next_up_max_days',
      l10n.nextUpMaxDays,
      subtitle: l10n.nextUpMaxDaysDescription,
      keywords: ['next up', 'days', 'cutoff'],
    ),
    home.leaf(
      'pref_enable_series_thumbnails',
      l10n.seriesThumbnails,
      subtitle: l10n.seriesThumbnailsDescription,
      keywords: ['episode images'],
    ),
    if (!PlatformDetection.useMobileUi)
      home.leaf(
        'pref_home_rows_fullscreen',
        l10n.fullScreenRows,
        subtitle: l10n.fullScreenRowsDescription,
        keywords: ['immersive'],
      ),
    if (!PlatformDetection.useMobileUi)
      home.leaf(
        'pref_home_row_info_overlay',
        l10n.homeRowInfoOverlay,
        subtitle: l10n.showTitleMetadataOnHomeRows,
      ),
    home.leaf(
      'pref_home_tonight_line',
      l10n.homeTonightSetting,
      subtitle: l10n.homeTonightSettingSubtitle,
      keywords: ['tonight', 'summary', 'what is on', 'new recordings'],
    ),
    home.leaf(
      'pref_hide_home_media_description',
      l10n.hideHomeMediaDescription,
      subtitle: l10n.hideHomeMediaDescriptionSubtitle,
      keywords: ['spoiler', 'description', 'overview'],
    ),
    home.leaf('home_rows_padding', l10n.homeRowsPadding, keywords: [
      'spacing',
      'gap',
    ]),
    home.leaf('poster_size', l10n.cardSize, keywords: ['poster size']),
    homeSections.screen(keywords: [
      'reorder rows',
      'toggle rows',
      'hide rows',
      'continue watching',
      'next up',
      'recently added',
    ]),
    // "New for you" (the owner, 2026-11-23): "ensure the settings has it in the
    // Personalization section". Its switch and its place are in Home rows.
    homeSections.leaf(
      'new_for_you',
      kNewForYouRowTitle,
      subtitle: kNewForYouSettingsSubtitle,
      keywords: [
        'recordings',
        'recorded',
        'recently added',
        'just arrived',
        'new',
        'latest',
      ],
    ),
    rowToggles.screen(keywords: [
      'audio rows',
      'collections',
      'favorites',
      'genres',
      'playlists',
      'rewatch',
      'since you watched',
    ]),
    rowToggles.leaf(
      'pref_display_audio_rows',
      l10n.displayAudioRows,
      subtitle: l10n.displayAudioRowsSubtitle,
      keywords: ['music'],
    ),
    rowToggles.leaf(
      'pref_display_collections_rows',
      l10n.displayCollectionsRows,
      subtitle: l10n.displayCollectionsRowsSubtitle,
    ),
    rowToggles.leaf(
      'pref_display_favorites_rows',
      l10n.displayFavoritesRows,
      subtitle: l10n.displayFavoritesRowsSubtitle,
    ),
    rowToggles.leaf(
      'pref_display_genres_rows',
      l10n.displayGenresRows,
      subtitle: l10n.displayGenresRowsSubtitle,
    ),
    rowToggles.leaf(
      'pref_display_playlists_rows',
      l10n.displayPlaylistsRows,
      subtitle: l10n.displayPlaylistsRowsSubtitle,
    ),
    rowToggles.leaf(
      'pref_display_rewatch_row',
      l10n.homeRowsDisplayRewatchRow,
      subtitle: l10n.homeRowsDisplayRewatchRowSubtitle,
      keywords: ['watch again'],
    ),
    rowToggles.leaf(
      'pref_display_since_you_watched_rows',
      l10n.homeRowsDisplaySinceYouWatched,
      subtitle: l10n.homeRowsDisplaySinceYouWatchedSubtitle,
      keywords: ['recommendations'],
    ),
    rowImages.screen(keywords: ['poster', 'thumbnail', 'banner']),
    // External Lists is drawn wherever the plugin is (integrations and Home
    // both gate it on pluginAvailable since 2026-10-17); the calendars and
    // the Discover lists inside it need the request link as well (settings
    // audit 2026-11-21, B #8).
    if (pluginAvailable) ...[
      externalLists.screen(keywords: [
        'external home rows',
        'imdb',
        'tmdb',
        'letterboxd',
      ]),
      imdbLists.screen(keywords: ['top 250', 'popular', 'charts']),
      imdbLists.leaf('imdb_top_250_movies_enabled', l10n.imdbTop250Movies),
      imdbLists.leaf('imdb_top_250_tv_shows_enabled', l10n.imdbTop250TvShows),
      imdbLists.leaf(
        'imdb_most_popular_movies_enabled',
        l10n.imdbMostPopularMovies,
      ),
      imdbLists.leaf(
        'imdb_most_popular_tv_shows_enabled',
        l10n.imdbMostPopularTvShows,
      ),
      imdbLists.leaf(
        'imdb_lowest_rated_movies_enabled',
        l10n.imdbLowestRatedMovies,
      ),
      imdbLists.leaf(
        'imdb_top_english_movies_enabled',
        l10n.imdbTopEnglishMovies,
      ),
      if (tmdbAvailable) ...[
        tmdbLists.screen(keywords: ['popular', 'top rated', 'trending']),
        tmdbLists.leaf('tmdb_popular_movies_enabled', l10n.extListsPopularMovies),
        tmdbLists.leaf('tmdb_top_rated_movies_enabled', l10n.extListsTopRatedMovies),
        tmdbLists.leaf('tmdb_now_playing_movies_enabled', l10n.extListsNowPlayingMovies),
        tmdbLists.leaf('tmdb_upcoming_movies_enabled', l10n.extListsUpcomingMovies),
        tmdbLists.leaf('tmdb_popular_tv_enabled', l10n.extListsPopularTv),
        tmdbLists.leaf('tmdb_top_rated_tv_enabled', l10n.extListsTopRatedTv),
        tmdbLists.leaf('tmdb_airing_today_tv_enabled', l10n.extListsAiringTodayTv),
        tmdbLists.leaf('tmdb_on_the_air_tv_enabled', l10n.extListsOnTheAirTv),
        tmdbLists.leaf(
          'tmdb_trending_movie_daily_enabled',
          l10n.extListsTrendingMoviesDaily,
        ),
        tmdbLists.leaf(
          'tmdb_trending_movie_weekly_enabled',
          l10n.extListsTrendingMoviesWeekly,
        ),
        tmdbLists.leaf('tmdb_trending_tv_daily_enabled', l10n.extListsTrendingTvDaily),
        tmdbLists.leaf(
          'tmdb_trending_tv_weekly_enabled',
          l10n.extListsTrendingTvWeekly,
        ),
        tmdbLists.leaf(
          'tmdb_trending_all_weekly_enabled',
          l10n.extListsTrendingAllWeekly,
        ),
      ],
      if (seerrAvailable) ...[
      calendars.screen(keywords: ['radarr', 'sonarr', 'upcoming releases']),
      calendars.leaf(
        'merge_radarr_sonarr_calendars',
        l10n.extListsMergeCalendars,
      ),
      calendars.leaf(
        'enable_radarr_calendar',
        l10n.extListsEnableRadarr,
        keywords: ['movies'],
      ),
      calendars.leaf(
        'radarr_calendar_show_cinema',
        l10n.extListsCinemaReleases,
        header: 'Radarr',
      ),
      calendars.leaf(
        'radarr_calendar_show_digital',
        l10n.extListsDigitalReleases,
        header: 'Radarr',
      ),
      calendars.leaf(
        'radarr_calendar_show_physical',
        l10n.extListsPhysicalReleases,
        header: 'Radarr',
      ),
      calendars.leaf(
        'radarr_calendar_show_date',
        l10n.extListsShowReleaseDate,
        header: 'Radarr',
      ),
      calendars.leaf(
        'enable_sonarr_calendar',
        l10n.extListsEnableSonarr,
        keywords: ['shows', 'episodes'],
      ),
      calendars.leaf(
        'sonarr_calendar_show_episode_info',
        l10n.extListsEpisodeInfo,
        header: 'Sonarr',
      ),
      calendars.leaf(
        'sonarr_calendar_show_date',
        l10n.extListsShowReleaseDate,
        header: 'Sonarr',
      ),
      seerrLists.screen(keywords: ['discovery rows', 'watchlist', 'trending']),
      ],
      customRows.screen(keywords: ['letterboxd', 'mdblist', 'tmdb', 'custom']),
    ],

    libraries.screen(keywords: ['media folders']),
    libraryVisibility.screen(keywords: [
      'hide library',
      'show in navigation',
      'latest media',
    ]),
    libraries.leaf(
      'enable_multi_server_libraries',
      l10n.multiServerLibraries,
      subtitle: l10n.showLibrariesFromAllServers,
    ),
    libraries.leaf(
      'pref_merge_recent_rows_by_type',
      l10n.mergeRecentRowsByType,
      subtitle: l10n.mergeRecentRowsByTypeDescription,
      keywords: ['combine', 'homepage', 'rows', 'recent', 'released'],
    ),
    libraries.leaf(
      'genre_rows_mode',
      l10n.genreRows,
      subtitle: l10n.genreRowsDescription,
      // A household hunting for this will not type "group by". They will
      // type what they are looking at, or what they want back.
      //
      // "recordings" WAS IN THIS LIST AND IS NOT ANY MORE. This setting does
      // not touch the Recordings tab and never did, so leading a household
      // who typed that word to this tile walked them to a control that could
      // not answer them. See GenreRowsMode.
      keywords: [
        'genre',
        'genres',
        'rows',
        'row',
        'shelves',
        'categories',
        'grid',
        'arrangement',
        'layout',
      ],
    ),
    libraries.leaf(
      'pref_group_items_into_collections',
      l10n.groupItemsIntoCollections,
      subtitle: l10n.hideCollectionAssociatedItems,
      keywords: ['boxsets'],
    ),
    libraries.leaf(
      'pref_show_media_details_on_library_page',
      l10n.showMediaDetailsOnLibraryPage,
      subtitle: l10n.showMediaDetailsOnLibraryPageDescription,
    ),
    libraries.leaf(
      'pref_use_detailed_sub_headings',
      l10n.useDetailedSubHeadings,
      subtitle: l10n.useDetailedSubHeadingsDescription,
    ),
    if (!PlatformDetection.useMobileUi)
    libraries.leaf(
      'pref_hide_backdrops_in_libraries',
      l10n.hideBackdropsInLibraries,
      keywords: ['background'],
    ),

    mediaBar.screen(keywords: ['featured', 'carousel', 'banner', 'hero']),
    mediaBar.leaf('mediaBarMode', l10n.mediaBarMode),
    mediaBar.leaf('mediaBarContentType', l10n.contentType, keywords: [
      'movies',
      'shows',
    ]),
    mediaBar.leaf('mediaBarSourceType', l10n.mediaBarSourceType, keywords: [
      'random',
      'recently added',
      'recently released',
      'newest',
    ]),
    mediaBar.leaf('mediaBarItemCount', l10n.itemCount),
    mediaBar.leaf('mediaBarLibraryIds', l10n.sourceLibraries),
    mediaBar.leaf('mediaBarCollectionIds', l10n.sourceCollections),
    mediaBar.leaf('mediaBarExcludedGenres', l10n.excludedGenres),
    mediaBar.leaf(
      'mediaBarAutoAdvance',
      l10n.autoAdvance,
      subtitle: l10n.autoAdvanceSlides,
      keywords: ['rotate', 'slideshow'],
    ),
    mediaBar.leaf('mediaBarIntervalMs', l10n.autoAdvanceInterval),

    previews.screen(keywords: ['trailers', 'autoplay']),
    // Off by default for a safety reason, so it has to be reachable by the
    // words someone would actually search: flashing, flicker, strobe.
    // Keywords are match-only synonyms (see the note above [entries]).
    previews.leaf(
      'mediaBarTrailerPreview',
      l10n.trailerPreview,
      subtitle: l10n.autoPlayTrailers,
      keywords: [
        'off by default',
        'flashing',
        'flicker',
        'strobe',
        'photosensitive',
        'autoplay',
      ],
    ),
    previews.leaf(
      'mediaBarTrailerAudio',
      l10n.trailerAudio,
      subtitle: l10n.enableTrailerAudio,
      keywords: ['mute'],
    ),
    if (trailerCaptionsApplyHere)
    previews.leaf(
      'mediaBarTrailerCaptions',
      l10n.trailerCaptions,
      subtitle: l10n.trailerCaptionsDescription,
      keywords: ['subtitles'],
    ),
    if (!PlatformDetection.useMobileUi) ...[
    previews.leaf(
      'episodePreviewEnabled',
      l10n.mediaPreview,
      subtitle: l10n.mediaPreviewDescription,
    ),
    previews.leaf(
      'previewAudioEnabled',
      l10n.previewAudio,
      subtitle: l10n.enablePreviewAudio,
      keywords: ['mute'],
    ),
    ],

    seasonal.screen(keywords: [
      'snow',
      'fireworks',
      'confetti',
      'falling leaves',
      'holiday',
    ]),
    // 'auto' is a value of this one preference, not a separate switch, so it
    // has to be findable by name here or nobody looking for it will land on
    // the screen that offers it.
    // The keyword list is match-only synonyms (see the note above
    // [entries]); the title and subtitle are localised.
    seasonal.leaf(
      'seasonal_surprise',
      l10n.settingsSeasonalSurprise,
      subtitle: l10n.seasonalSurpriseSearchSubtitle,
      keywords: [
        'automatic',
        'auto',
        'seasonal',
        'snow',
        'fireworks',
        'confetti',
        'falling leaves',
        'holiday',
        'winter',
        'autumn',
        'new year',
      ],
    ),
    themeMusic.screen(keywords: ['soundtrack']),
    themeMusic.leaf(
      'themeMusicEnabled',
      l10n.themeMusic,
      subtitle: l10n.playThemeMusicOnDetailPages,
    ),
    themeMusic.leaf('themeMusicVolume', l10n.themeMusicVolume),
    if (!PlatformDetection.isMobile)
      themeMusic.leaf(
        'themeMusicOnHomeRows',
        l10n.themeMusicOnHomeRows,
        subtitle: l10n.playWhenBrowsingHomeScreen,
      ),
    themeMusic.leaf(
      'themeMusicLoop',
      l10n.loopThemeMusic,
      subtitle: l10n.loopThemeMusicSubtitle,
      keywords: ['repeat'],
    ),

    playback.screen(keywords: ['video', 'audio', 'subtitles', 'player']),
    video.screen(keywords: ['player', 'playback']),
    if (!PlatformDetection.isAppleTV)
      video.leaf(
        'showDescriptionOnPause',
        l10n.showDescriptionOnPause,
        subtitle: l10n.dimVideoShowOverview,
      ),
    video.leaf('player_zoom_mode', l10n.playerZoomMode, keywords: [
      'aspect ratio',
      'crop',
      'stretch',
    ]),
    playbackTime.screen(keywords: [
      'time left',
      'time remaining',
      'ends at',
      'duration',
      'progress bar',
    ]),
    playbackTime.leaf(
      'playback_time_above_left',
      l10n.playbackTimeAboveBarLeft,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_above_center',
      l10n.playbackTimeAboveBarCenter,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_above_right',
      l10n.playbackTimeAboveBarRight,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_below_left',
      l10n.playbackTimeBelowBarLeft,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_below_center',
      l10n.playbackTimeBelowBarCenter,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_below_right',
      l10n.playbackTimeBelowBarRight,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'music_playback_time_display',
      l10n.playbackTimeMusicSection,
      subtitle: l10n.settingsMusicPlaybackTimeDescription,
      keywords: ['music', 'song', 'track'],
    ),
    video.leaf(
      'trickplay_mode',
      l10n.trickPlay,
      subtitle: l10n.showPreviewThumbnailsWhenSeeking,
      keywords: [
        'scrubbing',
        'seek thumbnails',
        'preview size',
        'distance from seekbar',
        'follow scrub',
      ],
    ),
    if (PlatformDetection.useDesktopUi)
      video.leaf(
        'desktop_scroll_wheel_action',
        l10n.settingsScrollWheelAction,
        keywords: ['mouse', 'volume'],
      ),
    video.leaf('pref_resume_preroll', l10n.resumeRewind, keywords: [
      'rewind on resume',
    ]),
    video.leaf('unpauseRewindDuration', l10n.unpauseRewind),
    video.leaf('skipBackLength', l10n.skipBackLength, keywords: ['seek back']),
    video.leaf('skipForwardLength', l10n.skipForwardLength, keywords: [
      'seek forward',
    ]),
    if (PlatformDetection.useMobileUi) ...[
      video.leaf(
        'osdLockEnabled',
        l10n.osdLockButton,
        subtitle: l10n.osdLockButtonDescription,
        keywords: ['lock controls'],
      ),
      video.leaf(
        'playerSwipeGestures',
        l10n.playerSwipeGestures,
        subtitle: l10n.playerSwipeGesturesDescription,
        keywords: ['swipe', 'gestures', 'volume', 'brightness'],
      ),
    ],
    osdButtons.screen(keywords: [
      'player buttons',
      'hide',
      'reorder',
      'quality',
      'zoom',
      'speed',
    ]),
    if (PlatformDetection.isAndroid)
      video.leaf(
        'playback_engine_preference',
        l10n.settingsPlaybackEngineAndroidTv,
        keywords: ['exoplayer', 'mpv', 'media3', 'engine'],
      ),
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) ...[
      video.leaf(
        'dolby_vision_fallback_behavior',
        l10n.settingsDolbyVisionFallback,
        keywords: ['hdr'],
      ),
      video.leaf(
        'dolby_vision_profile7_direct_play_behavior',
        l10n.settingsDolbyVisionProfile7DirectPlay,
        keywords: ['hdr', 'profile 7'],
      ),
      video.leaf(
        'refresh_rate_switching_behavior',
        l10n.refreshRateSwitching,
        keywords: ['frame rate', 'hz', '24p'],
      ),
    ],
    if (!PlatformDetection.isWeb &&
        !PlatformDetection.isAppleTV &&
        !PlatformDetection.isIOS)
      video.leaf(
        'hardware_decoding',
        l10n.hardwareDecoding,
        subtitle: l10n.hardwareDecodingSubtitle,
        keywords: ['gpu', 'acceleration'],
      ),
    if (PlatformDetection.isWindows)
      video.leaf('auto_hdr_switching_behavior', l10n.autoHdrSwitching),
    if (PlatformDetection.supportsNativeHdrWindow)
      video.leaf(
        'native_hdr_output',
        l10n.nativeHdrOutput,
        subtitle: l10n.nativeHdrOutputDescription,
        keywords: ['hdr10', 'passthrough', 'tone mapping'],
      ),
    if (PlatformDetection.isAppleTV)
      video.leaf(
        'sharper_picture_mode',
        l10n.sharperPicture,
        subtitle: l10n.sharperPictureDescription,
        keywords: [
          'upscale',
          'upscaling',
          'resolution',
          'sharpness',
          'picture quality',
          'super resolution',
        ],
      ),
    if (!PlatformDetection.isAppleTV)
    video.leaf(
      'pref_live_direct',
      l10n.settingsLiveTvDirect,
      subtitle: l10n.settingsLiveTvDirectSubtitle,
      keywords: ['live tv'],
    ),
    liveTvSection.leaf(
      'liveTvGuideVideoMode',
      l10n.liveTvSettingsGuideVideo,
      subtitle: l10n.liveTvSettingsGuideVideoDescription,
      keywords: [
        'live tv',
        'guide',
        'epg',
        'picture',
        'corner',
        'behind',
        'preview',
      ],
    ),
    // The Edit guide (the owner, 2026-09-26). Found by what a TiVo owner would
    // call it as well as by what this app calls it.
    liveTvChannels.screen(keywords: [
      'channels',
      'channel list',
      'edit guide',
      'edit channels',
      'hide channel',
      'hide channels',
      'show channel',
      'hidden channels',
      'lineup',
      'favorite channels',
      'favorites',
      'guide',
      'live tv',
      'rescan',
      'rescan antenna',
      'scan channels',
      'channel scan',
      'find channels',
      'new channels',
    ]),
    // On the Apple TV the Record switch is on Playback controls (2026-11-22).
    (PlatformDetection.isAppleTV ? playbackControls : liveTvSection).leaf(
      'liveTvShowRecordControl',
      l10n.liveTvSettingsShowRecordButton,
      subtitle: l10n.liveTvSettingsShowRecordButtonSubtitle,
      header: PlatformDetection.isAppleTV
          ? null
          : l10n.liveTvSettingsDuringPlayback,
      keywords: [
        'live tv',
        'record',
        'recording',
        'dvr',
        'control row',
        'buttons',
        'playback',
        'hide',
      ],
    ),
    // Not on the iPhone or iPad, as their rows are not (settings audit).
    if (!PlatformDetection.isIOS)
    liveTvSection.leaf(
      'liveTvOverlayAutoHideSeconds',
      l10n.liveTvSettingsHideStatusBarAfter,
      keywords: ['live tv', 'overlay', 'status bar', 'auto hide'],
    ),
    if (!PlatformDetection.isIOS)
    liveTvSection.leaf(
      'liveTvLeftRightFlipsChannels',
      l10n.liveTvSettingsLeftRightChannels,
      keywords: ['live tv', 'channel', 'flip', 'skip', 'clickpad'],
    ),
    // Apple TV only, as its row in Live TV settings is.
    if (PlatformDetection.isAppleTV)
      remoteButtons.screen(keywords: [
        'remote',
        'buttons',
        'universal remote',
        'guide button',
        'channel',
        'keyboard',
        'harmony',
        'color buttons',
        'red button',
        'green button',
        'yellow button',
        'blue button',
      ]),
    // Apple TV only, as its row in Live TV settings is: the drawer is the
    // Apple TV players' own.
    if (PlatformDetection.isAppleTV)
      playbackControls.screen(keywords: [
        'playback controls',
        'controls',
        'buttons',
        'order',
        'drawer',
        'subtitles',
        'audio',
        'record',
        'rewind',
        'move',
        'more',
        'player buttons',
        'control row',
        'speed',
        'chapters',
      ]),
    // Not on an age-limited profile, whose live TV always uses the player
    // that can cover a withheld programme (the owner, 2026-11-21).
    if (PlatformDetection.isAppleTV && !AgeScopeGuide.instance.applies)
      liveTvSection.leaf(
        'liveTvOverlayStyle',
        l10n.liveTvSettingsLivePlayer,
        subtitle: l10n.liveTvSettingsLivePlayerDescription,
        keywords: ['live tv', 'player', 'overlay', 'record'],
      ),
    // The note under it: Dim Flashing Lights does not reach antenna channels.
    if (PlatformDetection.isAppleTV)
      liveTvSection.leaf(
        'dimFlashingLightsNote',
        l10n.liveTvSettingsDimFlashingLights,
        subtitle: l10n.liveTvSettingsDimFlashingLightsSubtitle,
        keywords: [
          'flashing',
          'flashes',
          'strobe',
          'photosensitive',
          'seizure',
          'accessibility',
          'antenna',
        ],
      ),
    video.leaf('pref_video_quality', l10n.videoQualityTitle, keywords: [
      'quality',
      'bitrate',
      'bandwidth',
      'resolution',
      'data',
      'automatic',
      '1080p',
      '720p',
      '480p',
      'transcode',
    ]),

    audio.screen(keywords: ['sound']),
    if (PlatformDetection.isAppleTV || PlatformDetection.isIOS)
      audio.leaf(
        'audio_night_mode',
        l10n.nightMode,
        subtitle: l10n.nightModeSubtitle,
        keywords: ['loudness', 'volume leveling', 'quiet', 'dialogue'],
      ),
    audio.leaf(
      'pref_audio_language',
      l10n.defaultAudioLanguage,
      keywords: ['track'],
    ),
    audio.leaf('pref_fallback_audio_language', l10n.fallbackAudioLanguage),
    audio.leaf(
      'pref_prefer_default_audio_track',
      l10n.preferDefaultAudioTrack,
      subtitle: l10n.preferDefaultAudioTrackDescription,
    ),
    audio.leaf(
      'pref_prefer_audio_description',
      l10n.preferAudioDescription,
      subtitle: l10n.preferAudioDescriptionDescription,
      keywords: ['accessibility'],
    ),
    // Not on an Apple TV, iPhone or iPad, as the screen does not draw them
    // there (the owner, 2026-11-21).
    if (!PlatformDetection.isWeb &&
        !PlatformDetection.isAppleTV &&
        !PlatformDetection.isIOS) ...[
      audio.leaf(
        'pref_audio_passthrough_mode',
        l10n.settingsAudioPassthroughMode,
        keywords: ['passthrough', 'bitstream', 'receiver', 'output'],
      ),
      audio.leaf(
        'pref_downmix_to_stereo',
        l10n.downmixToStereo,
        keywords: ['stereo', 'downmix', '2.0'],
      ),
      audio.leaf(
        'pref_max_audio_channels',
        l10n.settingsMaxAudioChannels,
        keywords: ['5.1', '7.1', 'stereo'],
      ),
    ],
    if (!PlatformDetection.isWeb)
      audio.leaf('audio_fallback_codec', l10n.settingsAudioFallbackCodec),
    if (!PlatformDetection.isWeb) ...[
      // The per-codec switches only where the audio screen draws them
      // (_showPassthroughToggles): never on an Apple device (settings audit
      // 2026-11-21: search offered five rows the screen never showed).
      if (!PlatformDetection.useMobileUi &&
          ((PlatformDetection.isAndroid && PlatformDetection.isTV) ||
              PlatformDetection.isDesktop)) ...[
      audio.leaf(
        'pref_passthrough_ac3',
        l10n.ac3Passthrough,
        keywords: ['dolby digital', 'bitstream'],
      ),
      audio.leaf(
        'pref_passthrough_eac3',
        l10n.settingsAudioEac3Passthrough,
        keywords: ['dolby digital plus', 'atmos', 'bitstream'],
      ),
      audio.leaf(
        'pref_passthrough_dts_core',
        l10n.settingsAudioDtsCorePassthrough,
        keywords: ['dts', 'bitstream'],
      ),
      audio.leaf(
        'pref_passthrough_dts_hd',
        l10n.settingsAudioDtsHdPassthrough,
        keywords: ['dts', 'dts:x', 'bitstream'],
      ),
      audio.leaf(
        'pref_passthrough_truehd',
        l10n.settingsAudioTrueHdPassthrough,
        keywords: ['truehd', 'atmos', 'bitstream'],
      ),
      ],
    ],

    subtitles.screen(keywords: ['captions', 'cc']),
    subtitles.leaf('pref_subtitle_mode', l10n.subtitleMode, keywords: [
      'always',
      'forced',
      'none',
    ]),
    if (PlatformDetection.isAppleTV)
      subtitles.leaf(
        'subtitles_on_skip_back',
        l10n.subtitlesOnSkipBack,
        subtitle: l10n.subtitlesOnSkipBackSubtitle,
        keywords: ['skip back', 'replay', 'captions', 'missed'],
      ),
    if (PlatformDetection.isAppleTV)
      subtitles.leaf(
        'subtitles_when_muted',
        l10n.subtitlesWhenMuted,
        subtitle: l10n.subtitlesWhenMutedSubtitle,
        keywords: ['mute', 'muted', 'silent', 'sound off', 'captions'],
      ),
    subtitles.leaf(
      'pref_subtitle_languages',
      l10n.subtitleLanguages,
      subtitle: l10n.subtitleLanguagesDescription,
      keywords: ['languages', 'subtitle list', 'show all', 'captions'],
    ),
    subtitles.leaf('pref_subtitle_language', l10n.defaultSubtitleLanguage),
    subtitles.leaf(
      'pref_fallback_subtitle_language',
      l10n.fallbackSubtitleLanguage,
    ),
    subtitles.leaf(
      'prefer_sdh_subtitles',
      l10n.preferSdhSubtitles,
      subtitle: l10n.preferSdhSubtitlesSubtitle,
      keywords: ['hearing impaired', 'accessibility'],
    ),
    subtitles.leaf(
      'pgs_enabled',
      l10n.pgsDirectPlay,
      subtitle: l10n.directPlayPgsSubtitles,
    ),
    subtitles.leaf(
      'ass_enabled',
      l10n.assSsaDirectPlay,
      subtitle: l10n.directPlayAssSsaSubtitles,
      keywords: ['anime'],
    ),
    subtitleStyle.screen(keywords: [
      'subtitle size',
      'subtitle color',
      'font',
      'position',
    ]),
    // Where the rows are on the Subtitle appearance screen: the switch on
    // Apple TV, iPhone and iPad (HIG audit H5), the style picker on Apple TV
    // only. The style picker row shows only while the switch is on; the search
    // lands on the screen either way, where the switch is.
    if (PlatformDetection.isAppleTV)
      subtitleStyle.leaf(
        'subtitles_follow_system_style',
        l10n.subtitlesFollowSystemStyle,
        subtitle: l10n.subtitlesFollowSystemStyleSubtitle,
        keywords: ['closed captions', 'sdh', 'accessibility', 'caption style'],
      ),
    if (PlatformDetection.isIOS)
      subtitleStyle.leaf(
        'subtitles_follow_system_style',
        // The device's own name, as the row says it (an iPad is not an
        // iPhone; settings audit 2026-11-21).
        l10n.subtitlesFollowDeviceStyle(_searchDeviceName()),
        subtitle: l10n.subtitlesFollowDeviceStyleSubtitle(_searchDeviceName()),
        keywords: ['closed captions', 'sdh', 'accessibility', 'caption style'],
      ),
    if (PlatformDetection.isAppleTV)
      subtitleStyle.leaf(
        'system_caption_style',
        l10n.systemCaptionStyles,
        subtitle: l10n.systemCaptionStylesSubtitle,
        keywords: ['caption style', 'large text', 'captions', 'accessibility'],
      ),
    subtitleStyle.leaf('subtitles_text_color', l10n.textFillColor),
    subtitleStyle.leaf(
      'subtitles_text_stroke_color',
      l10n.textStrokeColor,
      keywords: ['outline'],
    ),
    subtitleStyle.leaf('subtitles_background_color', l10n.backgroundColor),
    subtitleStyle.leaf('subtitles_text_size', l10n.subtitleSize, keywords: [
      'font size',
    ]),
    subtitleStyle.leaf(
      'subtitles_offset_position',
      l10n.verticalOffset,
      keywords: ['position', 'height'],
    ),
    subtitleStyle.leaf(
      'subtitles_hdr_separate',
      l10n.subtitleHdrSeparate,
      subtitle: l10n.subtitleHdrSeparateSubtitle,
      keywords: ['hdr', 'brightness', 'grey'],
    ),

    automation.screen(
      keywords: [
        'skip intro',
        'skip adverts',
        'commercials',
        'autoplay',
        'queue',
      ],
    ),
    automation.leaf(
      'pref_enable_cinema_mode',
      l10n.settingsCinemaMode,
      subtitle: l10n.settingsCinemaModeSubtitle,
      keywords: ['trailers before movie'],
    ),
    // One row per kind, under the heading the screen gives them, with the
    // words a viewer might reach for instead of the one the owner chose. Somebody
    // searching "commercials" or "ads" has to land on "Skip the adverts".
    for (final type in configurableMediaSegmentTypes)
      automation.leaf(
        'media_segment_actions_${type.name}',
        skipSettingTitle(type),
        subtitle: skipSettingDescription(type),
        keywords: ['skip', ...skipSearchKeywords(type)],
        header: l10n.automationSkipping,
      ),
    // CALM!'s rows, on the Apple TV only, as its own screen draws them, and
    // each only while its row is drawn: "CALM! on live TV too" while CALM!
    // says yes, "Stay 3 minutes behind live" while that is on too
    // (settings audit 2026-11-21, A2 #10 and #11). Their own screen since
    // 2026-11-22 (design drift review M8).
    if (PlatformDetection.isAppleTV)
    calm.screen(keywords: calmSearchKeywords()),
    if (PlatformDetection.isAppleTV)
    calm.leaf(
      'pref_calm_advert_replacement',
      calmReplacementTitle(),
      subtitle: calmReplacementDescription(),
      keywords: calmSearchKeywords(),
    ),
    if (PlatformDetection.isAppleTV && calmLiveOffered)
    calm.leaf(
      'pref_calm_over_live_tv',
      calmLiveTvTitle(),
      subtitle: calmLiveTvDescription(),
      keywords: [...calmSearchKeywords(), 'live', 'live tv', 'channel'],
    ),
    if (PlatformDetection.isAppleTV &&
        calmLiveOffered &&
        prefs.get(UserPreferences.calmOverLiveTv))
    calm.leaf(
      'pref_calm_live_start_behind',
      calmLiveStartBehindTitle(l10n),
      subtitle: calmLiveStartBehindDescription(l10n),
      keywords: ['behind', 'delay', 'live', 'calm', 'commercials'],
    ),
    automation.leaf(
      'pref_media_segment_countdown',
      l10n.automationSegmentCountdown,
      keywords: ['skip', 'countdown', 'timer', 'ring', 'how long'],
      header: l10n.automationSkipping,
    ),
    automation.leaf(
      'pref_media_segment_auto_hide',
      l10n.automationSegmentAutoHide,
      subtitle: l10n.automationSegmentAutoHideDescription,
      keywords: ['skip', 'auto dismiss', 'hide', 'adverts', 'intro'],
      header: l10n.automationSkipping,
    ),
    automation.leaf(
      'pref_autoplay_next_episode',
      l10n.autoplayNextEpisode,
      subtitle: l10n.autoplayNextEpisodeSubtitle,
      keywords: ['binge'],
    ),
    automation.leaf('next_up_behavior', l10n.nextUpDisplay, keywords: [
      'next episode prompt',
    ]),
    automation.leaf('next_up_timeout', l10n.nextUpTimeout),
    automation.leaf(
      'replace_skip_outro_with_next_up',
      l10n.replaceSkipOutroWithNextUpDisplay,
      subtitle: l10n.replaceSkipOutroWithNextUpDisplaySubtitle,
    ),
    automation.leaf(
      'enable_still_watching',
      l10n.stillWatchingPrompt,
      subtitle: l10n.stillWatchingPromptDescription,
      keywords: ['are you still watching'],
    ),

    // No downloads and no games in the demo (the release notes).
    if (PlatformDetection.supportsOfflineDownloads &&
        !PlatformDetection.isWeb &&
        !DemoMode.instance.isActive) ...[
      downloads.screen(keywords: ['offline', 'storage']),
      downloads.leaf(
        'download_default_quality',
        l10n.defaultDownloadQuality,
        keywords: ['offline quality'],
      ),
      downloads.leaf(
        'download_wifi_only',
        l10n.wifiOnlyDownloads,
        subtitle: l10n.onlyDownloadOnWifi,
        keywords: ['cellular', 'data'],
      ),
      downloads.leaf(
        'download_concurrent_count',
        l10n.settingsConcurrentDownloads,
        subtitle: l10n.settingsConcurrentDownloadsDescription,
        keywords: ['parallel', 'simultaneous'],
      ),
      downloads.leaf('download_storage_limit_mb', l10n.storageLimit),
      // Where the screen draws it (download_settings_screen.dart): never on
      // an iPhone or iPad (settings audit 2026-11-21).
      if (PlatformDetection.useDesktopUi || PlatformDetection.isAndroid)
      downloads.leaf('download_custom_path', l10n.downloadLocation, keywords: [
        'folder',
        'path',
      ]),
      downloads.leaf(
        'clear_all_downloads',
        l10n.clearAllDownloads,
        keywords: ['delete downloads'],
      ),
    ],

    if (canToggleGameBackend && !DemoMode.instance.isActive)
      playback.leaf(
        'pref_use_native_emulator',
        l10n.useNativeEmulator,
        subtitle: l10n.useNativeEmulatorSubtitle,
        keywords: ['games', 'retroarch'],
      ),
    if (supportsCoreDownloads &&
        usesNativeGameBackend &&
        !DemoMode.instance.isActive)
      emulatorCores.screen(keywords: ['retroarch', 'games', 'systems']),
    if (usesNativeGameBackend && !DemoMode.instance.isActive)
      downloadedGames.screen(keywords: ['roms', 'storage']),

    syncplay.screen(keywords: ['watch together', 'group', 'sync']),
    syncplay.leaf(
      'pref_syncplay_enabled',
      l10n.settingsSyncplayEnabled,
      subtitle: l10n.settingsSyncplayEnabledSubtitle,
    ),
    syncplay.leaf(
      'pref_show_syncplay_button',
      l10n.settingsSyncplayButton,
      subtitle: l10n.settingsSyncplayButtonSubtitle,
    ),
    // HOUSE SYNC (the owner 2026-11-26).
    syncplay.leaf(
      'pref_show_house_sync_button',
      l10n.houseSyncButtonSetting,
      subtitle: l10n.houseSyncButtonSettingSubtitle,
      keywords: ['house sync', 'sync screens', 'watch together', 'game'],
    ),

    advanced.screen(keywords: ['mpv', 'cache', 'tuning']),
    if (PlatformDetection.isAppleTV || PlatformDetection.isIOS)
      advanced.leaf(
        'video_start_delay',
        l10n.settingsVideoStartDelay,
        subtitle: l10n.settingsVideoStartDelaySubtitle,
        keywords: ['wait', 'receiver'],
      ),
    if (PlatformDetection.isAndroid)
      advanced.leaf('pref_performance_mode', l10n.performanceMode, keywords: [
        'memory',
        'low ram',
        'trailers',
        'previews',
        'slow',
      ]),
    if (!PlatformDetection.isWeb) ...[
      advanced.leaf('image_cache_limit_mb', l10n.imageCacheLimit, keywords: [
        'storage',
        'disk',
      ]),
      advanced.leaf('clear_image_cache', l10n.clearImageCache),
    ],
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) ...[
      advanced.leaf(
        'exoplayer_prefer_ffmpeg',
        l10n.preferSoftwareDecoders,
        subtitle: l10n.preferSoftwareDecodersSubtitle,
        keywords: ['ffmpeg'],
      ),
      advanced.leaf(
        'media3_tunneling_disabled',
        l10n.enableTunnelingTitle,
        subtitle: l10n.enableTunnelingSubtitle,
      ),
    ],
    if (PlatformDetection.isAndroid) ...[
      advanced.leaf(
        'external_player',
        l10n.useExternalPlayer,
        subtitle: l10n.useExternalPlayerSubtitle,
        keywords: ['vlc', 'just player'],
      ),
    ],
    if (!PlatformDetection.isTV &&
        !PlatformDetection.isIOS &&
        !PlatformDetection.isWeb)
      advanced.leaf(
        'custom_mpv_conf_enabled',
        l10n.enableCustomMpvConf,
        subtitle: l10n.applyMpvConfBeforePlayback,
        keywords: ['mpv config'],
      ),

    integrations.screen(keywords: ['plugin', 'seerr', 'ratings']),
    // Neither is drawn on a server that said it has no plugin (integrations
    // and metadata screens: pluginKnownAbsent).
    if (!pluginKnownAbsent)
    plugin.screen(keywords: ['moonbase', 'server sync', 'status']),
    metadata.screen(keywords: ['ratings', 'mdblist', 'tmdb']),
    if (!pluginKnownAbsent)
    metadata.leaf(
      'enableAdditionalRatings',
      l10n.additionalRatings,
      subtitle: l10n.showMdbListAndTmdbRatings,
      keywords: ['imdb', 'rotten tomatoes'],
    ),
    if (!pluginKnownAbsent)
    metadata.leaf(
      'enableEpisodeRatings',
      l10n.episodeRatings,
      subtitle: l10n.episodeRatingsNeedsAdditional,
    ),
    metadata.leaf(
      'showRatingLabels',
      l10n.ratingLabels,
      subtitle: l10n.showLabelsNextToIcons,
    ),
    metadata.leaf(
      'showRatingBadges',
      l10n.ratingBadges,
      subtitle: l10n.showDecorativeBadges,
    ),
    ratingSources.screen(keywords: [
      'rotten tomatoes',
      'imdb',
      'metacritic',
      'trakt',
      'letterboxd',
      'reorder',
    ]),
    // Reachable wherever the plugin is (the owner, 2026-11-21), as its row in
    // Integrations is; the page itself says when requests are not on here.
    if (pluginAvailable)
      seerr.screen(keywords: [
        'requests',
        'jellyseerr',
        'overseerr',
        'discover',
        'nsfw',
        'notifications',
      ]),

    // No 'discord' keyword: upstream's community link was removed from the
    // About screen along with the rest of the links pointing at a project that
    // did not write this code, so searching for it would open a screen that no
    // longer mentions it.
    about.screen(
      keywords: ['version', 'update', 'license', 'privacy', 'data sources', 'tmdb', 'open library'],
    ),
    // Matches the About screen: with no release feed configured the tile is
    // not rendered, so surfacing it in search would lead nowhere.
    if (AppDistribution.supportsInAppUpdates && AppUpdateService.isConfigured)
      about.leaf(
        'check_updates',
        l10n.settingsCheckForUpdates,
        subtitle: l10n.settingsCheckForUpdatesSubtitle,
      ),
    about.leaf(
      'run_setup_again',
      l10n.runSetupAgain,
      keywords: ['setup', 'wizard', 'first run', 'onboarding', 'quick start'],
    ),
    diagnostics.screen(keywords: ['logs', 'report', 'debug']),
    diagnostics.leaf(
      'pref_crash_reports_enabled',
      l10n.diagnosticsSendCrashReports,
      keywords: ['error', 'bug', 'crashes'],
    ),
  ];

  assert(() {
    final ids = <String>{};
    for (final entry in entries) {
      if (!ids.add(entry.id)) {
        throw StateError('duplicate settings search id: ${entry.id}');
      }
    }
    return true;
  }());

  return entries;
}

/// iPad or iPhone, read as the subtitle screen reads it, for the search row.
String _searchDeviceName() {
  final pad = SizeClassChannel.current.value?.isPad;
  if (pad != null) return pad ? 'iPad' : 'iPhone';
  final view = WidgetsBinding.instance.platformDispatcher.implicitView;
  if (view == null) return 'iPhone';
  final size = view.physicalSize / view.devicePixelRatio;
  return size.shortestSide >= 600 ? 'iPad' : 'iPhone';
}
