part of '../settings_side_panel.dart';

class _IntegrationsScreen extends StatefulWidget {
  const _IntegrationsScreen();

  @override
  State<_IntegrationsScreen> createState() => _IntegrationsScreenState();
}

class _IntegrationsScreenState extends State<_IntegrationsScreen> {
  final _integrationsScope = NamedFocusScopeNode(
    debugLabel: 'IntegrationsSettingsScope',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );

  @override
  void dispose() {
    _integrationsScope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Named for what it does, so it no longer reads as search's Discover
    // (the owner, 2026-11-21).
    final seerrLabel = l10n.requestsScreenTitle;
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.integrations)),
        body: FocusScope(
          node: _integrationsScope,
          autofocus: true,
          child: ListView(
            children: [
              _SectionHeader(l10n.general),
              adaptiveListSection(
                children: [
                  // Not offered on a server that said it has no such plugin
                  // (a plain Jellyfin): the page could only say so, in words
                  // about the server's insides (2026-11-14).
                  if (!GetIt.instance<PluginSyncService>().pluginKnownAbsent)
                  _TvSettingsListTile(
                    autofocus: true,
                    leading: Image.asset(
                      'assets/icons/app_icon.png',
                      width: 30,
                      height: 30,
                    ),
                    title: Text(l10n.pluginLabel),
                    subtitle: Text(l10n.serverSyncAndPluginStatus),
                    onTap: () =>
                        context.pushSettingsScreen(const _PluginScreen()),
                  ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.star, color: Color(0xFFFFC107)),
                    title: Text(l10n.settingsMetadataAndRatings),
                    subtitle: Text(l10n.mdbListTmdbRatingSources),
                    onTap: () => context.pushSettingsScreen(
                      const _MetadataRatingsScreen(),
                    ),
                  ),
                  // Moonbase's own request-service link, off at every house on
                  // purpose (it would bypass the age limits). Discover itself
                  // comes from Unified Search and needs nothing here.
                  // the owner, 2026-11-21: reachable wherever the plugin is. Where
                  // the home has requests off (both houses today) the page
                  // says so on its one row instead of offering a switch.
                  if (GetIt.instance<PluginSyncService>().pluginAvailable)
                  _TvSettingsListTile(
                    // The navigation bar's own Discover icon, not the
                    // service's logo (rule 13, plain-words pass 2026-09-25).
                    leading: const Icon(Icons.video_library_outlined),
                    title: Text(seerrLabel),
                    subtitle: Text(l10n.mediaRequestIntegration),
                    onTap: () =>
                        context.pushSettingsScreen(const SeerrConfigScreen()),
                  ),
                  // Moonbase alone serves IMDb and custom rows (2026-10-17);
                  // the Discover rows inside keep their own gate.
                  if (GetIt.instance<PluginSyncService>().pluginAvailable)
                    _TvSettingsListTile(
                      leading: const Icon(Icons.list_alt),
                      title: Text(l10n.externalLists),
                      subtitle: Text(l10n.extListsTileSubtitle),
                      onTap: () => context.pushSettingsScreen(
                        const _ExternalListsScreen(),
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
