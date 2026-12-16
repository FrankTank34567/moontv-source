part of '../settings_side_panel.dart';

/// Settings > About > Data sources: TMDB's logo and required notice, and
/// Open Library's courtesy line (lib/legal/data_sources.dart). Each row is
/// focusable so the remote can reach it; selecting one opens the source's
/// site, or on the Apple TV shows it as a code to scan.
class _DataSourcesScreen extends StatelessWidget {
  const _DataSourcesScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildSettingsAppBar(context, const Text(DataSourcesWords.title)),
      body: ListView(
        children: [
          const SizedBox(height: AppSpacing.spaceSm),
          adaptiveListSection(
            children: [
              _TvSettingsListTile(
                autofocus: true,
                leading: Image.asset(
                  kTmdbLogoAsset,
                  height: kTmdbLogoHeight,
                  width: kTmdbLogoHeight,
                  fit: BoxFit.contain,
                  semanticLabel: DataSourcesWords.tmdbName,
                ),
                title: const Text(DataSourcesWords.tmdbName),
                subtitle: const Text(DataSourcesWords.tmdbNotice),
                onTap: () => showQrOrLaunch(
                  context,
                  url: DataSourcesWords.tmdbUrl,
                  title: DataSourcesWords.tmdbName,
                ),
              ),
              _TvSettingsListTile(
                leading: const Icon(Icons.menu_book_outlined),
                title: const Text(DataSourcesWords.openLibraryName),
                subtitle: const Text(
                  '${DataSourcesWords.openLibraryCourtesy}\n'
                  'openlibrary.org',
                ),
                onTap: () => showQrOrLaunch(
                  context,
                  url: DataSourcesWords.openLibraryUrl,
                  title: DataSourcesWords.openLibraryName,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
