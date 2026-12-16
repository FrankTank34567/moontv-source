part of '../settings_side_panel.dart';

/// Height of the wordmark lockup at the top of the About screen.
const _kAboutBrandMarkHeight = 72.0;

class _AboutCategoryScreen extends StatelessWidget {
  const _AboutCategoryScreen();

  @override
  Widget build(BuildContext context) {
    // The version with the build's release tag or commit (build_release.dart).
    final appVersion =
        versionWithRelease(GetIt.instance<DeviceInfo>().appVersion);
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.aboutTitle)),
      body: ListView(
        children: [
          const SizedBox(height: AppSpacing.spaceXl),
          const Center(child: BrandMark(height: _kAboutBrandMarkHeight)),
          const SizedBox(height: AppSpacing.spaceSm),
          Center(
            child: Text(
              l10n.versionValue(appVersion),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
          _SectionHeader(l10n.settingsAppInfo),
          adaptiveListSection(
            children: [
              _TvSettingsListTile(
                autofocus: true,
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.version),
                subtitle: Text(appVersion),
                trailing: const SizedBox.shrink(),
                onTap: () {},
              ),
              // Both tiles stay hidden while the build has no release feed.
              // Showing them would promise a check that cannot happen, and the
              // toggle would gate a request that is never made.
              if (AppDistribution.supportsInAppUpdates &&
                  AppUpdateService.isConfigured) ...[
                const _CheckForUpdatesTile(),
                // TODO(l10n): plain English until a release feed exists.
                SwitchPreferenceTile(
                  preference: UserPreferences.updateNotificationsEnabled,
                  title: AppLocalizations.of(context).aboutCheckUpdatesAutomatically,
                  subtitle:
                      AppLocalizations.of(context).aboutCheckUpdatesAutomaticallySubtitle,
                  icon: Icons.system_update_alt,
                ),
              ],
              // The licence is shown from what is bundled in the app, and the
              // notice names the public source repository (kSourceCodeUrl in
              // util/source_code.dart, one tag per App Store build; the owner,
              // 2026-11-16). Upstream linked both to its own GitHub, which is
              // not where this app's source is (see support_dialog.dart).
              // TODO(l10n): plain English subtitle until these strings are redone.
              _TvSettingsListTile(
                leading: const Icon(Icons.code),
                title: Text(l10n.sourceCode),
                subtitle: Text(AppLocalizations.of(context).aboutSourceCodeSubtitle),
                onTap: () => showSourceAvailabilityDialog(context),
              ),
              _TvSettingsListTile(
                leading: const Icon(Icons.troubleshoot),
                title: Text(AppLocalizations.of(context).aboutDiagnosticsAndLogging),
                subtitle: Text(
                  AppLocalizations.of(context).aboutDiagnosticsSubtitle,
                ),
                onTap: () => context.pushSettingsScreen(
                  const DiagnosticsSettingsScreen(),
                ),
              ),
              _TvSettingsListTile(
                leading: const Icon(Icons.auto_awesome),
                title: Text(l10n.runSetupAgain),
                // Asking again on purpose says more than the stored answers do,
                // so a deliberate re-run offers every question back.
                onTap: () {
                  GetIt.instance<SetupWizardGate>().beginRerun();
                  context.navigateTopLevel(Destinations.setup);
                },
              ),
              // A new household on an iPhone, an iPad or an Apple TV is not
              // asked the setup questions any more, so the tour that closed
              // them lives here (HIG audit H21; the owner 2026-10-05, the TV in
              // batch E).
              if (!SetupWizardGate.asksQuestionsOnNewHousehold)
                _TvSettingsListTile(
                  leading: const Icon(Icons.tour_outlined),
                  title: Text(l10n.takeTheTour),
                  subtitle: Text(l10n.takeTheTourSubtitle),
                  onTap: () {
                    GetIt.instance<SetupWizardGate>().beginTour();
                    context.navigateTopLevel(Destinations.setup);
                  },
                ),
              // "Join Discord" (upstream's community server) and "Support
              // Moonfin" (upstream's donation page) were removed, not renamed.
              // Neither belongs to this fork, and a household member following
              // either would land somewhere that has never heard of Moon TV.
            ],
          ),
          _SectionHeader(l10n.settingsLegal),
          adaptiveListSection(
            children: [
              if (DemoMode.instance.catalogue != null)
                _TvSettingsListTile(
                  leading: const Icon(Icons.movie_filter_outlined),
                  title: const Text(DemoWords.creditsTitle),
                  subtitle: const Text(DemoWords.creditsSubtitle),
                  onTap: () => context.pushSettingsScreen(
                    const _DemoCreditsScreen(),
                  ),
                ),
              _TvSettingsListTile(
                leading: const Icon(Icons.dataset_outlined),
                title: const Text(DataSourcesWords.title),
                subtitle: const Text(DataSourcesWords.subtitle),
                onTap: () => context.pushSettingsScreen(
                  const _DataSourcesScreen(),
                ),
              ),
              _TvSettingsListTile(
                leading: const Icon(Icons.description),
                title: Text(l10n.settingsLicenses),
                subtitle: Text(l10n.settingsOpenSourceLicenseNotices),
                // The app already carries every licence, its own included, in
                // LicenseRegistry, and has a screen for them. Linking out to a
                // web page for what is already on the device was the one thing
                // on this screen that needed the internet.
                onTap: () =>
                    context.pushSettingsScreen(const _LicensesScreen()),
              ),
              _TvSettingsListTile(
                leading: const Icon(Icons.privacy_tip),
                title: Text(l10n.settingsPrivacyPolicy),
                subtitle: Text(l10n.settingsPrivacyPolicySubtitle),
                // App Review 5.1.1(i): the policy, easy to reach. iPhone and
                // iPad open the published page (kPrivacyPolicyUrl); the Apple
                // TV has no browser and shows the same words here, as does
                // any device that could not open the page.
                onTap: () async {
                  if (privacyPolicyOpensPage && await openPrivacyPolicyPage()) {
                    return;
                  }
                  if (!context.mounted) return;
                  context.pushSettingsScreen(const _PrivacyPolicyScreen());
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CheckForUpdatesTile extends StatefulWidget {
  const _CheckForUpdatesTile();

  @override
  State<_CheckForUpdatesTile> createState() => _CheckForUpdatesTileState();
}

class _CheckForUpdatesTileState extends State<_CheckForUpdatesTile> {
  bool _checking = false;

  Future<void> _check() async {
    setState(() => _checking = true);
    await checkAndShowUpdateResult(context);
    if (!mounted) return;
    setState(() => _checking = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _TvSettingsListTile(
      leading: _checking
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.system_update_alt),
      title: Text(l10n.settingsCheckForUpdates),
      subtitle: Text(l10n.settingsCheckForUpdatesSubtitle),
      onTap: _checking ? null : _check,
    );
  }
}
