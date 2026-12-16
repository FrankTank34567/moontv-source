part of '../settings_side_panel.dart';

class _LibrariesCategoryScreen extends StatelessWidget {
  const _LibrariesCategoryScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.libraries)),
      body: ListView(
        children: [
          _SectionHeader(l10n.general),
          adaptiveListSection(
            children: [
              _TvSettingsListTile(
                leading: const Icon(Icons.visibility),
                title: Text(l10n.libraryVisibility),
                subtitle: Text(l10n.settingsLibraryVisibilitySubtitle),
                onTap: () =>
                    context.pushSettingsScreen(const LibraryVisibilityScreen()),
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.enableMultiServerLibraries,
                title: l10n.multiServerLibraries,
                subtitle: l10n.showLibrariesFromAllServers,
                icon: Icons.dns,
                onChanged: _pushPersonalizationSync,
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.mergeRecentRowsByType,
                title: l10n.mergeRecentRowsByType,
                subtitle: l10n.mergeRecentRowsByTypeDescription,
                icon: Icons.library_books,
                onChanged: _pushPersonalizationSync,
              ),
              EnumPreferenceTile<RecentlyReleasedSeriesType>(
                preference: UserPreferences.recentlyReleasedSeriesType,
                title: l10n.recentlyReleasedSeriesType,
                description: l10n.recentlyReleasedSeriesTypeDescription,
                icon: Icons.ondemand_video,
                labelOf: (v) => switch (v) {
                  RecentlyReleasedSeriesType.series => l10n.series,
                  RecentlyReleasedSeriesType.season => l10n.season,
                  RecentlyReleasedSeriesType.episode => l10n.episode,
                },
                onChanged: _pushPersonalizationSync,
              ),
            ],
          ),
          _SectionHeader(l10n.libraryView),
          adaptiveListSection(
            children: [
              // First under the header on purpose. This is the arrangement
              // the household sees the moment a library opens, and until
              // tonight the only way to change it was an unlabelled glyph in
              // a library's own toolbar.
              EnumPreferenceTile<GenreRowsMode>(
                preference: UserPreferences.genreRowsMode,
                title: l10n.genreRows,
                description: l10n.genreRowsDescription,
                icon: Icons.view_list,
                labelOf: (v) => switch (v) {
                  GenreRowsMode.moviesAndShows => l10n.genreRowsMoviesAndShows,
                  GenreRowsMode.off => l10n.off,
                },
                dialogSubtitleOf: (v) => switch (v) {
                  // Says out loud that Recordings are not in scope, which is
                  // the whole of what this setting promises now. See
                  // GenreRowsMode for why they are not.
                  GenreRowsMode.moviesAndShows =>
                    l10n.genreRowsMoviesAndShowsDetail,
                  GenreRowsMode.off => l10n.genreRowsOffDetail,
                },
                // Not a plain write: a library the household already
                // arranged by hand in a way this press contradicts would
                // otherwise outlive the choice they just made here, and this
                // control would appear to do nothing on it.
                // UserPreferences.setGenreRowsMode clears that much and no
                // more.
                onChangedValue: (value) {
                  unawaited(
                    GetIt.instance<UserPreferences>().setGenreRowsMode(value),
                  );
                  _pushPersonalizationSync();
                },
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.groupItemsIntoCollections,
                title: l10n.groupItemsIntoCollections,
                subtitle: l10n.hideCollectionAssociatedItems,
                icon: Icons.collections_bookmark,
                onChanged: () async {
                  _pushPersonalizationSync();
                  final prefs = GetIt.instance<PreferenceStore>();
                  final isEnabled = prefs.get(UserPreferences.groupItemsIntoCollections);
                  if (isEnabled) {
                    final client = GetIt.instance<MediaServerClient>();
                    try {
                      final config =
                          await client.adminSystemApi.getServerConfiguration();
                      final groupMovies =
                          (config['EnableGroupingMoviesIntoCollections'] as bool?) ??
                          (config['EnableGroupingIntoCollections'] as bool?) ??
                          false;
                      final groupShows =
                          (config['EnableGroupingShowsIntoCollections'] as bool?) ??
                          (config['EnableGroupingIntoCollections'] as bool?) ??
                          false;
                      if (groupMovies && groupShows) {
                        return;
                      }
                    } catch (_) {}

                    if (!context.mounted) return;
                    showFocusRestoringDialog(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: Text(l10n.groupItemsIntoCollectionsDialogTitle),
                        content: Text(l10n.groupItemsIntoCollectionsDialogMessage),
                        actions: [
                          AppGlassButton(
                            autofocus: true,
                            onPressed: () => Navigator.pop(dialogContext),
                            label: l10n.ok,
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.showMediaDetailsOnLibraryPage,
                title: l10n.showMediaDetailsOnLibraryPage,
                subtitle: l10n.showMediaDetailsOnLibraryPageDescription,
                icon: Icons.info_outline,
                onChanged: _pushPersonalizationSync,
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.useDetailedSubHeadings,
                title: l10n.useDetailedSubHeadings,
                subtitle: l10n.useDetailedSubHeadingsDescription,
                icon: Icons.subtitles,
                onChanged: _pushPersonalizationSync,
              ),
              // The library pages draw no backdrop on the phone and tablet
              // layout at all (their _isCompact checks), so the switch would
              // change nothing on an iPhone or iPad (settings audit
              // 2026-11-21, B #11).
              if (!PlatformDetection.useMobileUi)
              SwitchPreferenceTile(
                preference: UserPreferences.hideBackdropsInLibraries,
                title: l10n.hideBackdropsInLibraries,
                icon: Icons.hide_image_outlined,
                onChanged: _pushPersonalizationSync,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
