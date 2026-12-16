import '../home/home_row_density.dart';
import '../home/new_for_you_row.dart'
    show kNewForYouRowTitle, kNewForYouSettingsSubtitle;
import 'dart:async';
import 'dart:convert';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:path_provider/path_provider.dart';
import 'package:server_core/server_core.dart' hide ImageType;
import 'package:url_launcher/url_launcher.dart';

import '../../navigation/panel_over_picture.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../data/services/age_scope_guide.dart';
import '../../../data/services/discover_access.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../data/viewmodels/channel_lineup_editor.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../playback/live_tv_recent_channels.dart';
import '../livetv/channel_display_name.dart';
import '../livetv/guide/guide_jump_panel.dart';
import '../livetv/overlay/live_playback_overlay.dart' show LiveOverlayControl;
import '../livetv/overlay/live_sound_cues.dart';
import '../livetv/overlay/playback_control_order.dart';
import '../livetv/overlay/playback_control_vocabulary.dart';
import '../livetv/overlay/player_buttons_order.dart'
    show effectiveDrawerOrder, kPlayerButtonControls, playerButtonIdsInOrder;
import '../../widgets/live_tv/channel_logo_image.dart';
import '../../../data/services/screen_view_modes.dart';
import '../../../data/services/custom_external_lists_service.dart';
import '../../../data/calm/calm_library_service.dart';
import '../../../data/models/media_segment.dart';
import '../../../data/utils/media_segment_actions.dart';
import '../../../data/utils/media_segment_wording.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../di/providers.dart';
import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/build_release.dart';
import '../../../util/insecure_certificates.dart';
import '../../../util/server_certificate_trust.dart';
import '../../../platform/web_runtime_config.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/focus/gamepad/gamepad_navigation_scope.dart';
import '../../../util/language_codes.dart';
import '../../../util/locale_names.dart';
import '../../../util/screen_reader_announce.dart';
import '../../util/home_row_title_localizer.dart';
import '../../../util/overlay_color_palette.dart';
import '../../../util/game_cores.dart';
import '../../../util/platform_detection.dart';
import '../../../util/trailer_sources.dart' show trailerCaptionsApplyHere;
import '../../../playback/transport_skip.dart';
import '../../../util/system_motion.dart';
import '../../../util/focus/remote_button_map.dart';
import '../../../util/playback_time_label.dart';
import '../../../util/clock_format.dart';
import '../../../util/viewer_failure_log.dart';
import '../../../util/tv_image_cache_stub.dart'
    if (dart.library.io) '../../../util/tv_image_cache_io.dart';
import '../../../util/app_distribution.dart';
import '../../../util/seasonal_effect_schedule.dart';
import '../../../data/services/app_update_service.dart';
import '../../../input/back_press_echo.dart';
import '../../../input/remote_button_guide.dart';
import '../../../input/remote_colour_buttons.dart';
import '../../../input/remote_command.dart';
import '../../../input/remote_command_defaults.dart';
import '../../widgets/app_update_dialog.dart';

import '../../../auth/store/authentication_preferences.dart';
import '../../../auth/repositories/session_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/audio_capability_profile.dart';
import '../../../playback/audio_capability_probe.dart';
import '../../../platform/size_class_channel.dart';
import '../../../playback/video_start_delay.dart';
import '../../../playback/external_player_service.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../preference/seerr_row_config.dart';
import '../../navigation/destinations.dart';
import '../../navigation/app_router.dart';
import '../../../demo/demo_mode.dart';
import '../../../emergency_alerts/emergency_alert_service.dart';
import '../../../emergency_alerts/emergency_alert_words.dart';
import 'emergency_alerts_settings_screen.dart';
import 'ship_watch_settings_screen.dart';
import 'plane_watch_settings_screen.dart';
import 'space_watch_settings_screen.dart';
import '../../../legal/data_sources.dart';
import '../../../legal/privacy_policy.dart';
import '../../../demo/demo_words.dart';
import '../../navigation/nav_entries.dart';
import '../setup/setup_wizard_gate.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/collapsible_section.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/playback/playback_time_row.dart';
import '../../widgets/settings/preference_binding.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/button_layout_list.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/settings/settings_section_header.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/support_dialog.dart';
import '../../widgets/trickplay_settings_preview.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../home/home_view_model.dart';
import 'appearance_theme_screen.dart';
import 'diagnostics_settings_screen.dart';
import 'download_settings_screen.dart';
import 'pairing/connect_to_home_screen.dart';
import 'pairing/phones_and_tablets_screen.dart';
import '../../../data/services/app_tunnel_service.dart';
import 'saved_themes_screen.dart';
import 'theme_store_screen.dart';
import 'home_sections_screen.dart';
import 'home_row_toggles_screen.dart';
import 'home_rows_image_type_screen.dart';
import 'emulator_cores_screen.dart';
import 'downloaded_games_screen.dart';
import 'library_settings_screen.dart';
import 'media_bar_settings_screen.dart';
import 'screensaver_settings_screen.dart';
import 'local_previews_settings_screen.dart';
import 'parental_settings_screen.dart';
import 'pin_code_settings_screen.dart';
import 'plugin_settings_screen.dart';
import 'ratings_config_screen.dart';
import 'seerr_config_screen.dart';
import 'settings_app_bar.dart';
import 'subtitle_customization_screen.dart';
import 'subtitle_settings_screen.dart';
import '../detail/detail_buttons.dart';
import '../playback/osd_buttons.dart';
import '../syncplay/syncplay_screen.dart';
import '../../widgets/brand_mark.dart';
import '../../widgets/video_quality_labels.dart';
import 'package:playback_core/playback_core.dart' show VideoQuality;
import '../../../playback/adaptive_quality_service.dart';
// Prefixed: preference_constants.dart has an AppTheme of its own.
import '../../theme/app_theme.dart' as app_theme;
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/app_glass_button.dart';
import '../../../data/services/unified_search_presence.dart';

part 'panel/settings_panel_infra.dart';
part 'panel/settings_search_field.dart';
part 'panel/settings_search_index.dart';
part 'panel/authentication_category_screen.dart';
part 'panel/customization_category_screen.dart';
part 'panel/general_style_screen.dart';
part 'panel/details_screen_settings_screen.dart';
part 'panel/navigation_category_screen.dart';
part 'panel/navbar_order_screen.dart';
part 'panel/home_screen_category_screen.dart';
part 'panel/libraries_category_screen.dart';
part 'panel/seasonal_effects_screen.dart';
part 'panel/theme_music_screen.dart';
part 'panel/integrations_screen.dart';
part 'panel/external_lists_screen.dart';
part 'panel/plugin_screen.dart';
part 'panel/metadata_ratings_screen.dart';
part 'panel/about_category_screen.dart';
part 'panel/demo_credits_screen.dart';
part 'panel/data_sources_screen.dart';
part 'panel/licenses_screen.dart';
part 'panel/privacy_policy_screen.dart';
part 'panel/playback_category_screen.dart';
part 'panel/video_playback_screen.dart';
part 'panel/live_tv_settings_screen.dart';
part 'panel/remote_buttons_screen.dart';
part 'panel/playback_controls_screen.dart';
part 'panel/live_tv_channels_screen.dart';
part 'panel/playback_time_layout_screen.dart';
part 'panel/osd_buttons_screen.dart';
part 'panel/detail_buttons_screen.dart';
part 'panel/audio_preferences_screen.dart';
part 'panel/automation_queue_screen.dart';
part 'panel/calm_settings_screen.dart';
part 'panel/advanced_options_screen.dart';
part 'panel/syncplay_settings_screen.dart';
part 'panel/settings_panel_tiles.dart';

class SettingsSidePanel extends ConsumerStatefulWidget {
  const SettingsSidePanel({super.key});

  /// Every screen this panel can push, keyed by class name without the
  /// leading underscore. The screens are private to this library, so the
  /// settings matrix under test/settings_matrix cannot construct them any
  /// other way; this is the one door in and it is for tests only.
  @visibleForTesting
  static final Map<String, WidgetBuilder> debugPanelScreens =
      <String, WidgetBuilder>{
    'AuthenticationCategoryScreen': (_) => const _AuthenticationCategoryScreen(),
    'CustomizationCategoryScreen': (_) => const _CustomizationCategoryScreen(),
    'GeneralStyleScreen': (_) => const _GeneralStyleScreen(),
    'DetailsScreenSettingsScreen': (_) => const _DetailsScreenSettingsScreen(),
    'NavigationCategoryScreen': (_) => const _NavigationCategoryScreen(),
    'NavbarOrderScreen': (_) => const _NavbarOrderScreen(),
    'HomeScreenCategoryScreen': (_) => const _HomeScreenCategoryScreen(),
    'LibrariesCategoryScreen': (_) => const _LibrariesCategoryScreen(),
    'SeasonalEffectsScreen': (_) => const _SeasonalEffectsScreen(),
    'ThemeMusicScreen': (_) => const _ThemeMusicScreen(),
    'IntegrationsScreen': (_) => const _IntegrationsScreen(),
    'ExternalListsScreen': (_) => const _ExternalListsScreen(),
    'ImdbListsScreen': (_) => const _ImdbListsScreen(),
    'TmdbListsScreen': (_) => const _TmdbListsScreen(),
    'UpcomingCalendarsScreen': (_) => const _UpcomingCalendarsScreen(),
    'SeerrListsScreen': (_) => const _SeerrListsScreen(),
    'CustomListsScreen': (_) => const _CustomListsScreen(),
    'PluginScreen': (_) => const _PluginScreen(),
    'MetadataRatingsScreen': (_) => const _MetadataRatingsScreen(),
    'AboutCategoryScreen': (_) => const _AboutCategoryScreen(),
    'LicensesScreen': (_) => const _LicensesScreen(),
    'PrivacyPolicyScreen': (_) => const _PrivacyPolicyScreen(),
    'PlaybackCategoryScreen': (_) => const _PlaybackCategoryScreen(),
    'VideoPlaybackScreen': (_) => const _VideoPlaybackScreen(),
    'LiveTvSettingsScreen': (_) => const _LiveTvSettingsScreen(),
    'RemoteButtonsScreen': (_) => const _RemoteButtonsScreen(),
    'PlaybackControlsScreen': (_) => const _PlaybackControlsScreen(),
    'LiveTvChannelsScreen': (_) => const _LiveTvChannelsScreen(),
    'PlaybackTimeLayoutScreen': (_) => const _PlaybackTimeLayoutScreen(),
    'OsdButtonsScreen': (_) => const _OsdButtonsScreen(),
    'DetailButtonsScreen': (_) => const _DetailButtonsScreen(),
    'AudioPreferencesScreen': (_) => const _AudioPreferencesScreen(),
    'AutomationQueueScreen': (_) => const _AutomationQueueScreen(),
    'CalmSettingsScreen': (_) => const _CalmSettingsScreen(),
    'AdvancedOptionsScreen': (_) => const _AdvancedOptionsScreen(),
    'SyncPlaySettingsScreen': (_) => const _SyncPlaySettingsScreen(),
  };

  /// The Remote buttons page's own wording, for its test: a button's name,
  /// and the lines drawn under it. Private to this library otherwise.
  @visibleForTesting
  static String debugRemoteButtonName(
    AppLocalizations l10n,
    RemoteButton button,
  ) => _buttonName(l10n, button);

  @visibleForTesting
  static List<String> debugRemoteButtonLines(
    AppLocalizations l10n,
    RemoteButton button,
  ) => _RemoteButtonTile.linesFor(l10n, button);

  /// The ids of what the settings search finds for [query], best first, for
  /// tests of the search index. Private to this library otherwise.
  @visibleForTesting
  static List<String> debugSearchIds(AppLocalizations l10n, String query) {
    final index = _buildSettingsSearchIndex(
      l10n: l10n,
      showAdmin: false,
      showThemeEditor: false,
      push: (_) {},
      openAdmin: () {},
      openThemeEditor: () {},
    );
    return [for (final e in _filterSettingsIndex(index, query)) e.id];
  }

  /// Every id in the settings search, in order, for tests that check what
  /// search offers on a device. Private to this library otherwise.
  @visibleForTesting
  static List<String> debugAllSearchIds(AppLocalizations l10n) => [
    for (final e in _buildSettingsSearchIndex(
      l10n: l10n,
      showAdmin: false,
      showThemeEditor: false,
      push: (_) {},
      openAdmin: () {},
      openThemeEditor: () {},
    ))
      e.id,
  ];

  @override
  ConsumerState<SettingsSidePanel> createState() => _SettingsSidePanelState();
}

class _SettingsSidePanelState extends ConsumerState<SettingsSidePanel> {
  final _firstFocusNode = NamedFocusNode(debugLabel: 'TvSettingsPanelFirstItem');
  final _searchController = TextEditingController();
  final _searchFieldFocus = NamedFocusNode(debugLabel: 'SettingsSearchField');
  final _searchTvFieldKey = GlobalKey<CustomTVTextFieldState>();
  String _query = '';

  /// Whether this server has any CALM! to play, for the CALM! row. Null when
  /// nothing registered the service, or off the Apple TV (no row there).
  CalmLibraryService? _calm;

  void _onCalmChanged() {
    if (mounted) setState(() {});
  }

  bool get _showThemeEditorEntry =>
      PlatformDetection.isWeb && webRuntimeConfig.pluginMode;

  Uri _resolveThemeEditorUri() {
    final base = Uri.base;
    final path = base.path;
    final markerIndex = path.toLowerCase().indexOf('/moonfin/web');

    final prefix = markerIndex >= 0 ? path.substring(0, markerIndex) : '';

    return Uri(
      scheme: base.scheme,
      userInfo: base.userInfo,
      host: base.host,
      port: base.hasPort ? base.port : null,
      path: '$prefix/Moonfin/Web/theme/index.html',
    );
  }

  Future<void> _openThemeEditor() async {
    final uri = _resolveThemeEditorUri();
    final ok = await launchUrl(
      uri,
      mode: PlatformDetection.isWeb
          ? LaunchMode.platformDefault
          : LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );

    if (!ok && mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.adminCouldNotOpenUrl('$uri'))),
      );
    }
  }

  void _closeSettingsPanel() {
    final rootNavigator = Navigator.of(context, rootNavigator: true);
    if (rootNavigator.canPop()) {
      rootNavigator.pop();
    }
  }

  /// Ends the demo (its server, its profile, every preference it wrote) and
  /// returns to the first sign-in screen.
  Future<void> _leaveDemo() async {
    _closeSettingsPanel();
    await DemoMode.instance.end();
    appRouter.go(Destinations.serverSelect);
  }

  void _requestInitialFocus({int attempt = 0}) {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final focusScope = FocusScope.of(context);
      if (_firstFocusNode.context == null && attempt < 10) {
        Future<void>.delayed(const Duration(milliseconds: 16), () {
          _requestInitialFocus(attempt: attempt + 1);
        });
        return;
      }
      _firstFocusNode.requestFocus();
      focusScope.requestFocus(_firstFocusNode);
    });
  }

  @override
  void initState() {
    super.initState();
    if (!PlatformDetection.useMobileUi) {
      _requestInitialFocus();
    }
    _searchController.addListener(_onSearchChanged);
    if (PlatformDetection.isAppleTV &&
        GetIt.instance.isRegistered<CalmLibraryService>()) {
      final calm = GetIt.instance<CalmLibraryService>();
      _calm = calm;
      calm.addListener(_onCalmChanged);
      // Answered at once when CALM! is already loaded; otherwise one request,
      // so the row can say whether CALM! can work here.
      unawaited(calm.ensureLoaded());
    }
    if (PlatformDetection.useDesktopUi) {
      // Attached to the node so it runs before the text field consumes the
      // key. Down leaves the field for the list, left and right stay caret
      // moves.
      _searchFieldFocus.onKeyEvent = _onDesktopSearchKey;
    }
  }

  @override
  void dispose() {
    _calm?.removeListener(_onCalmChanged);
    _firstFocusNode.dispose();
    _searchController.dispose();
    _searchFieldFocus.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    if (query == _query) return;
    setState(() => _query = query);
    if (PlatformDetection.useMobileUi) return;
    // If the focused result just filtered away, fall back to the field so the
    // d-pad is never stranded on a dead node. Skipped while the TV keyboard
    // is up so it cannot pull key events away from the keyboard grid.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (CustomTVTextField.isKeyboardVisibleNotifier.value) return;
      final primary = FocusManager.instance.primaryFocus;
      if (primary == null || primary.context == null) {
        _searchFieldFocus.requestFocus();
      }
    });
  }

  KeyEventResult _onDesktopSearchKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isDownKey) {
      return node.focusInDirection(TraversalDirection.down)
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showAdmin = !PlatformDetection.isTV && ref.watch(isAdminProvider);
    final enablePanelAutofocus = !PlatformDetection.useMobileUi;
    // In the demo: "Leave the demo" first, and nothing that pairs a phone or
    // reaches for a household's home (the release notes).
    final inDemo = DemoMode.instance.isActive;
    // A server without CALM! (the owner, 2026-11-23: "greyed out"): the row is
    // shown and greyed out, with one plain sentence saying why, the
    // 2026-09-19 pattern of the CALM! switch on its own screen. Never hidden.
    final calmAvailability = _calm?.availability ?? CalmAvailability.unknown;
    final calmGreyed = calmAvailability.knownUnplayable;
    final entries = <_PanelEntry>[
      if (inDemo)
        _PanelEntry(
          icon: Icons.logout,
          title: DemoWords.leave,
          subtitle: DemoWords.leaveSubtitle,
          focusNode: enablePanelAutofocus ? _firstFocusNode : null,
          onTap: () => unawaited(_leaveDemo()),
        ),
      if (showAdmin)
        _PanelEntry(
          icon: Icons.admin_panel_settings,
          title: l10n.administration,
          subtitle: l10n.settingsAdministrationSubtitle,
          focusNode: enablePanelAutofocus ? _firstFocusNode : null,
          onTap: () {
            _closeSettingsPanel();
            context.navigateTopLevel(Destinations.admin);
          },
        ),
      _PanelEntry(
        icon: Icons.lock,
        title: l10n.settingsAccountSecurity,
        subtitle: l10n.settingsAccountSecuritySubtitle,
        focusNode: (!showAdmin && !inDemo && enablePanelAutofocus)
            ? _firstFocusNode
            : null,
        onTap: () =>
            context.pushSettingsScreen(const _AuthenticationCategoryScreen()),
      ),
      _PanelEntry(
        icon: Icons.palette,
        title: l10n.settingsPersonalization,
        subtitle: l10n.settingsPersonalizationSubtitle,
        onTap: () =>
            context.pushSettingsScreen(const _CustomizationCategoryScreen()),
      ),
      _PanelEntry(
        icon: Icons.play_circle,
        title: l10n.settingsPlaybackSyncplay,
        subtitle: l10n.settingsPlaybackSyncplaySubtitle,
        onTap: () =>
            context.pushSettingsScreen(const _PlaybackCategoryScreen()),
      ),
      // CALM! by its own name (the owner, 2026-11-22, design drift review M8): its
      // switches had sat under Playback > Automation and Queue. The Apple TV
      // only, where its film and live hosts are (settings audit 2026-11-21).
      if (PlatformDetection.isAppleTV)
        _PanelEntry(
          icon: Icons.landscape_outlined,
          title: kCalmName,
          subtitle: calmGreyed
              ? calmUnavailableReason(calmAvailability)
              : calmSettingsRowSubtitle(),
          enabled: !calmGreyed,
          onTap: () => context.pushSettingsScreen(const _CalmSettingsScreen()),
        ),
      // Emergency alerts (the owner, 2026-11-17). The household's own feature: not
      // offered where the server has said it has none of it; the demo shows
      // the page for its samples.
      if (UnifiedSearchPresence.activeOffered || inDemo)
        _PanelEntry(
          icon: Icons.campaign_outlined,
          title: EmergencyAlertWords.title,
          subtitle: EmergencyAlertWords.subtitle,
          onTap: () => context
              .pushSettingsScreen(const EmergencyAlertsSettingsScreen()),
        ),
      // the owner 2026-10-17: "a pairing page in Settings with simple instructions
      // and a corresponding page for the phone app to pair" (the server scripts
      // the design notes 6.1). The television adds and
      // removes phones; a phone with the way home connects to one.
      // Pairing is the household server's; a plain Jellyfin cannot pair a
      // phone this way, so the entry is not offered there (2026-11-14).
      if (PlatformDetection.isTV &&
          !inDemo &&
          UnifiedSearchPresence.activeOffered)
        _PanelEntry(
          icon: Icons.phonelink,
          title: PhonesAndTabletsWords.of(context).title,
          subtitle: PhonesAndTabletsWords.of(context).subtitle,
          onTap: () =>
              context.pushSettingsScreen(const PhonesAndTabletsScreen()),
        ),
      if (!PlatformDetection.isTV && AppTunnelService.enabled && !inDemo)
        _PanelEntry(
          icon: Icons.home_work_outlined,
          title: ConnectToHomeWords.title,
          subtitle: ConnectToHomeWords.subtitle,
          onTap: () => context.pushSettingsScreen(const ConnectToHomeScreen()),
        ),
      _PanelEntry(
        icon: Icons.hub,
        title: l10n.integrations,
        subtitle: l10n.settingsIntegrationsSubtitle,
        onTap: () => context.pushSettingsScreen(const _IntegrationsScreen()),
      ),
      if (_showThemeEditorEntry)
        _PanelEntry(
          icon: Icons.brush,
          title: l10n.themeEditor,
          subtitle: l10n.themeEditorSubtitle,
          onTap: () => unawaited(_openThemeEditor()),
        ),
      _PanelEntry(
        icon: Icons.info_outline,
        title: l10n.aboutTitle,
        subtitle: l10n.settingsAboutSubtitle,
        onTap: () => context.pushSettingsScreen(const _AboutCategoryScreen()),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: PlatformDetection.isTV
            ? null
            : Center(
                child: AppGlassButton.icon(
                  onPressed: _closeSettingsPanel,
                  label: l10n.close,
                  icon: Icons.close,
                ),
              ),
        automaticallyImplyLeading: false,
        title: Text(l10n.settings),
        // Opened over a paused programme: "Back to the program" at the end
        // of the title bar, where the panel's floating one would have sat on
        // the title and the search field (the owner, 2026-10-05, HIG audit
        // section 5 item 4).
        actions: [
          if (PanelOverPicture.backButtonFor(context) case final back?)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(child: back),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: _SettingsSearchField(
              controller: _searchController,
              focusNode: _searchFieldFocus,
              tvFieldKey: _searchTvFieldKey,
              hint: l10n.settingsSearchHint,
              onClear: _searchController.clear,
            ),
          ),
          Expanded(
            child: _query.isEmpty
                ? ListView(
                    children: [
                      adaptiveListSection(
                        children: [
                          for (final entry in entries)
                            _PanelEntryTile(entry: entry),
                        ],
                      ),
                    ],
                  )
                : _buildSearchResults(context, l10n, showAdmin),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    AppLocalizations l10n,
    bool showAdmin,
  ) {
    final index = _buildSettingsSearchIndex(
      l10n: l10n,
      showAdmin: showAdmin,
      showThemeEditor: _showThemeEditorEntry,
      push: (screen) => context.pushSettingsScreen(screen),
      openAdmin: () {
        _closeSettingsPanel();
        context.navigateTopLevel(Destinations.admin);
      },
      openThemeEditor: () => unawaited(_openThemeEditor()),
    );
    final results = _filterSettingsIndex(index, _query);
    if (results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l10n.noResultsForQuery(_query)),
        ),
      );
    }
    return ListView(
      children: [
        adaptiveListSection(
          children: [
            for (final result in results)
              _TvSettingsListTile(
                key: ValueKey(result.id),
                leading: Icon(result.icon),
                title: Text(result.title),
                subtitle: result.subtitle.isEmpty
                    ? null
                    : Text(result.subtitle),
                onTap: () {
                  if (PlatformDetection.useMobileUi) {
                    _searchFieldFocus.unfocus();
                  }
                  result.onOpen();
                },
              ),
          ],
        ),
      ],
    );
  }
}
