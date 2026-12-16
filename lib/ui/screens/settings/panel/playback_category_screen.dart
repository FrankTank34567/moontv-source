part of '../settings_side_panel.dart';

class _PlaybackCategoryScreen extends StatelessWidget {
  const _PlaybackCategoryScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(
          context,
          Text(l10n.settingsPlaybackSyncplay),
        ),
        // Rebuild on preference changes so the Emulator Cores tile appears or
        // disappears the moment the emulator backend toggle flips.
        body: ListenableBuilder(
          listenable: GetIt.instance<UserPreferences>(),
          builder: (context, _) => ListView(
            children: [
              _SectionHeader(l10n.playback),
              adaptiveListSection(
                children: [
                  _TvSettingsListTile(
                    autofocus: true,
                    leading: const Icon(Icons.play_circle),
                    title: Text(l10n.settingsVideoPlaybackPreferences),
                    subtitle:
                        Text(l10n.settingsVideoPlaybackPreferencesSubtitle),
                    onTap: () =>
                        context.pushSettingsScreen(const _VideoPlaybackScreen()),
                  ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.volume_up),
                    title: Text(l10n.settingsAudioPreferences),
                    subtitle: Text(l10n.settingsAudioPreferencesSubtitle),
                    onTap: () => context.pushSettingsScreen(
                      const _AudioPreferencesScreen(),
                    ),
                  ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.subtitles),
                    title: Text(l10n.subtitlePreferences),
                    subtitle: Text(l10n.subtitlePreferencesDescription),
                    onTap: () => context.pushSettingsScreen(
                      const SubtitleSettingsScreen(),
                    ),
                  ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.live_tv),
                    title: Text(l10n.liveTv),
                    // What the page holds here: the status bar section is
                    // the Apple TV's only, and the sounds moved to
                    // Personalization (settings audit 2026-11-21).
                    subtitle: Text(
                      PlatformDetection.isIOS
                          ? l10n.liveTvCategorySubtitleTouch
                          : l10n.liveTvCategorySubtitleTv,
                    ),
                    onTap: () => context.pushSettingsScreen(
                      const _LiveTvSettingsScreen(),
                    ),
                  ),
                ],
              ),
              _SectionHeader(l10n.general),
              adaptiveListSection(
                children: [
                  _TvSettingsListTile(
                    leading: const Icon(Icons.queue_play_next),
                    title: Text(l10n.settingsAutomationAndQueue),
                    subtitle: Text(l10n.settingsAutomationAndQueueSubtitle),
                    onTap: () => context.pushSettingsScreen(
                      const _AutomationQueueScreen(),
                    ),
                  ),
                  if (PlatformDetection.supportsOfflineDownloads &&
                      !PlatformDetection.isWeb &&
                      // No downloads and no games in the demo (3.5).
                      !DemoMode.instance.isActive)
                    _TvSettingsListTile(
                      leading: const Icon(Icons.download),
                      title: Text(l10n.settingsOfflineDownloads),
                      subtitle: Text(l10n.settingsOfflineDownloadsSubtitle),
                      onTap: () => context.pushSettingsScreen(
                        const DownloadSettingsScreen(),
                      ),
                    ),
                  if (canToggleGameBackend && !DemoMode.instance.isActive)
                    SwitchPreferenceTile(
                      preference: UserPreferences.useNativeEmulator,
                      title: l10n.useNativeEmulator,
                      subtitle: l10n.useNativeEmulatorSubtitle,
                      icon: Icons.sports_esports,
                    ),
                  if (supportsCoreDownloads &&
                      usesNativeGameBackend &&
                      !DemoMode.instance.isActive)
                    _TvSettingsListTile(
                      leading: const Icon(Icons.videogame_asset),
                      title: Text(l10n.emulatorCores),
                      subtitle: Text(l10n.emulatorCoresSubtitle),
                      onTap: () => context.pushSettingsScreen(
                        const EmulatorCoresScreen(),
                      ),
                    ),
                  if (usesNativeGameBackend && !DemoMode.instance.isActive)
                    _TvSettingsListTile(
                      leading: const Icon(Icons.sd_storage),
                      title: Text(l10n.downloadedGames),
                      subtitle: Text(l10n.downloadedGamesSubtitle),
                      onTap: () => context.pushSettingsScreen(
                        const DownloadedGamesScreen(),
                      ),
                    ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.groups),
                    title: Text(l10n.syncPlay),
                    subtitle: Text(l10n.settingsSyncplaySubtitle),
                    onTap: () => context.pushSettingsScreen(
                      const _SyncPlaySettingsScreen(),
                    ),
                  ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.settings),
                    title: Text(l10n.advancedOptions),
                    subtitle: Text(l10n.settingsAdvancedOptionsSubtitle),
                    onTap: () => context.pushSettingsScreen(
                      const _AdvancedOptionsScreen(),
                    ),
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
