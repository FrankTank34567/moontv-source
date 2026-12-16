part of '../settings_side_panel.dart';

class _CustomizationCategoryScreen extends StatelessWidget {
  const _CustomizationCategoryScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(
          context,
          Text(l10n.settingsPersonalization),
        ),
        body: ListView(
          children: [
            _SectionHeader(l10n.appearance),
            adaptiveListSection(
              children: [
                _TvSettingsListTile(
                  autofocus: true,
                  leading: const Icon(Icons.style),
                  title: Text(l10n.settingsGeneralStyle),
                  subtitle: Text(l10n.settingsGeneralStyleSubtitle),
                  onTap: () =>
                      context.pushSettingsScreen(const _GeneralStyleScreen()),
                ),
                _TvSettingsListTile(
                  leading: const Icon(Icons.article_outlined),
                  title: Text(l10n.settingsDetailsScreen),
                  subtitle: Text(l10n.settingsDetailsScreenSubtitle),
                  onTap: () => context.pushSettingsScreen(
                    const _DetailsScreenSettingsScreen(),
                  ),
                ),
                // The top menu's words (the owner, 2026-11-22, design drift review
                // M3: "They expand to words with a setting in the settings").
                // Off, the entry under the ring shows its word; on, every
                // entry does, on Home and over the picture alike. Here, on
                // the first screen of Personalization, rather than inside
                // Navigation, so it is found. iPhone and iPad draw tab bars,
                // which always have their words.
                if (!PlatformDetection.isIOS)
                  SwitchPreferenceTile(
                    preference: UserPreferences.navbarAlwaysExpanded,
                    title: l10n.navbarAlwaysExpanded,
                    subtitle: l10n.settingsAlwaysExpandNavbarLabels,
                    icon: Icons.short_text,
                    onChanged: _pushPersonalizationSync,
                  ),
                _TvSettingsListTile(
                  leading: const Icon(Icons.view_sidebar),
                  title: Text(l10n.navigation),
                  subtitle: Text(l10n.navbarStyleToolbarAppearance),
                  onTap: () => context.pushSettingsScreen(
                    const _NavigationCategoryScreen(),
                  ),
                ),
                if (PlatformDetection.isTV)
                  _TvSettingsListTile(
                    leading: const Icon(Icons.wallpaper),
                    title: Text(l10n.screensaver),
                    subtitle: Text(l10n.enableBuiltInScreensaver),
                    onTap: () => context.pushSettingsScreen(
                      const ScreensaverSettingsScreen(),
                    ),
                  ),
              ],
            ),
            // One switch for every sound the app makes. The rule for when a
            // sound plays is written down in lib/ui/sound/app_sounds.dart.
            _SectionHeader(l10n.personalizationSounds),
            adaptiveListSection(
              children: [
                SwitchPreferenceTile(
                  preference: UserPreferences.soundCues,
                  // One key with the settings search (round 12).
                  title: l10n.personalizationSounds,
                  subtitle: l10n.personalizationSoundsSubtitle,
                  icon: Icons.volume_up_outlined,
                  // A synced setting, like its neighbours here: pushed so the
                  // server's copy, pulled again at launch, agrees.
                  onChanged: _pushPersonalizationSync,
                ),
              ],
            ),
            _SectionHeader(l10n.layout),
            adaptiveListSection(
              children: [
                _TvSettingsListTile(
                  leading: const Icon(Icons.home),
                  title: Text(l10n.homeScreen),
                  subtitle: Text(l10n.settingsHomePageSubtitle),
                  onTap: () => context.pushSettingsScreen(
                    const _HomeScreenCategoryScreen(),
                  ),
                ),
                _TvSettingsListTile(
                  leading: const Icon(Icons.video_library),
                  title: Text(l10n.libraries),
                  subtitle: Text(l10n.settingsLibrariesSubtitle),
                  onTap: () => context.pushSettingsScreen(
                    const _LibrariesCategoryScreen(),
                  ),
                ),
              ],
            ),
            _SectionHeader(l10n.extras),
            adaptiveListSection(
              children: [
                _TvSettingsListTile(
                  leading: const Icon(Icons.featured_play_list),
                  title: Text(l10n.mediaBar),
                  subtitle: Text(l10n.featuredContentAppearance),
                  onTap: () =>
                      context.pushSettingsScreen(const MediaBarSettingsScreen()),
                ),
                _TvSettingsListTile(
                  leading: const Icon(Icons.preview),
                  title: Text(l10n.localPreviews),
                  subtitle: Text(l10n.localPreviewsDescription),
                  onTap: () => context.pushSettingsScreen(
                    const LocalPreviewsSettingsScreen(),
                  ),
                ),
                _TvSettingsListTile(
                  leading: const Icon(Icons.auto_awesome),
                  title: Text(l10n.seasonalEffects),
                  subtitle: Text(l10n.seasonalEffectsDescription),
                  onTap: () =>
                      context.pushSettingsScreen(const _SeasonalEffectsScreen()),
                ),
                _TvSettingsListTile(
                  leading: const Icon(Icons.music_note),
                  title: Text(l10n.themeMusic),
                  subtitle: Text(l10n.themeMusicSettingsSubtitle),
                  onTap: () =>
                      context.pushSettingsScreen(const _ThemeMusicScreen()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void _pushPersonalizationSync() {
  final syncService = GetIt.instance<PluginSyncService>();
  if (syncService.pluginAvailable) {
    syncService.pushSettings(GetIt.instance<MediaServerClient>());
  }
}
