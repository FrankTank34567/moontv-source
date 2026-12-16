part of '../settings_side_panel.dart';

class _HomeScreenCategoryScreen extends StatefulWidget {
  const _HomeScreenCategoryScreen();

  @override
  State<_HomeScreenCategoryScreen> createState() =>
      _HomeScreenCategoryScreenState();
}

class _HomeScreenCategoryScreenState extends State<_HomeScreenCategoryScreen> {
  final _prefs = GetIt.instance<UserPreferences>();

  String _rowsStyleLabel(AppLocalizations l10n, HomeRowsStyle style) =>
      switch (style) {
        HomeRowsStyle.v1 => l10n.homeRowsStyleClassic,
        HomeRowsStyle.v2 => l10n.homeRowsStyleModern,
      };

  void _reloadHomeRows() {
    if (!GetIt.instance.isRegistered<HomeViewModel>()) return;
    GetIt.instance<HomeViewModel>().load(preserveExisting: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rowsStyle = _prefs.get(UserPreferences.homeRowsStyle);
    final isMobileUi = PlatformDetection.useMobileUi;
    final isFullScreenRows =
        !isMobileUi &&
        _prefs.get(UserPreferences.fullScreenRows);
    final isInfoOverlayOn =
        !isMobileUi &&
        rowsStyle == HomeRowsStyle.v1 &&
        _prefs.get(UserPreferences.homeRowInfoOverlay);
    final isPaddingEnabled = !isFullScreenRows && !isInfoOverlayOn;
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.homeScreen)),
      body: ListView(
        children: [
          _SectionHeader(l10n.homeRowDisplay),
          adaptiveListSection(
            children: [
              EnumPreferenceTile<HomeRowsStyle>(
                preference: UserPreferences.homeRowsStyle,
                title: l10n.rowsType,
                description: l10n.rowsTypeDescription,
                icon: Icons.view_carousel,
                labelOf: (style) => _rowsStyleLabel(l10n, style),
                // No home reload here. Classic and Modern draw the same rows,
                // and the home screen already drops its layout caches on the
                // preference notification. A reload with preserveExisting
                // re-inserted a loading placeholder for every section whose
                // rows were momentarily absent, and two paths in the view
                // model could leave that placeholder in place, so the switch
                // showed spinning skeleton rows that never filled in.
                onChanged: () {
                  _pushPersonalizationSync();
                  if (!mounted) return;
                  setState(() {});
                },
              ),
              EnumPreferenceTile<PosterSize>(
                preference: UserPreferences.posterSize,
                title: l10n.cardSize,
                icon: Icons.photo_size_select_large,
                labelOf: (v) => switch (v) {
                  PosterSize.small => l10n.small,
                  PosterSize.medium => l10n.medium,
                  PosterSize.large => l10n.large,
                  PosterSize.extraLarge => l10n.extraLarge,
                },
                onChanged: _pushPersonalizationSync,
              ),
              SliderPreferenceTile(
                preference: rowsStyle == HomeRowsStyle.v2
                    ? UserPreferences.modernHomeRowsPadding
                    : UserPreferences.classicHomeRowsPadding,
                title: l10n.homeRowsPadding,
                description: l10n.homeRowsPaddingDescription,
                icon: Icons.unfold_more,
                // Modern starts at the Compact level (the owner, 2026-10-23:
                // "more condensed spacing between rows"; HomeRowDensity).
                min: rowsStyle == HomeRowsStyle.v2
                    ? HomeRowDensity.compact.toDouble()
                    : 10,
                max: rowsStyle == HomeRowsStyle.v2
                    ? HomeRowDensity.modernMax.toDouble()
                    : 130,
                divisions: rowsStyle == HomeRowsStyle.v2
                    ? HomeRowDensity.modernDivisions
                    : 6,
                enabled: isPaddingEnabled,
                onChangeEnd: _pushPersonalizationSync,
              ),
              if (!PlatformDetection.useMobileUi)
                SwitchPreferenceTile(
                  preference: UserPreferences.fullScreenRows,
                  title: l10n.fullScreenRows,
                  subtitle: l10n.fullScreenRowsDescription,
                  icon: Icons.image_aspect_ratio,
                  onChanged: () {
                    _pushPersonalizationSync();
                    if (!mounted) return;
                    setState(() {});
                  },
                ),
              // Home's "Tonight for you" line (tonight_line.dart). Not with
              // full screen rows, which give every row the whole screen and
              // draw no line, so the switch would do nothing there. Kept on
              // this device only.
              if (!isFullScreenRows)
                SwitchPreferenceTile(
                  preference: UserPreferences.homeTonightLine,
                  title: l10n.homeTonightSetting,
                  subtitle: l10n.homeTonightSettingSubtitle,
                  icon: Icons.nights_stay,
                ),
            ],
          ),

          _SectionHeader(l10n.continueWatchingAndNextUpHeader),
          adaptiveListSection(
            children: [
              SwitchPreferenceTile(
                preference: UserPreferences.mergeContinueWatchingNextUp,
                title: l10n.mergeContinueWatchingAndNextUp,
                subtitle: l10n.combineBothRows,
                icon: Icons.merge_type,
                onChanged: _pushPersonalizationSync,
              ),
              IntPickerPreferenceTile(
                preference: UserPreferences.nextUpMaxDays,
                title: l10n.nextUpMaxDays,
                description: l10n.nextUpMaxDaysDescription,
                icon: Icons.event_busy,
                options: {
                  0: l10n.noLimit,
                  30: l10n.daysValue(30),
                  90: l10n.daysValue(90),
                  180: l10n.daysValue(180),
                  365: l10n.daysValue(365),
                  730: l10n.daysValue(730),
                },
                onChanged: () {
                  _pushPersonalizationSync();
                  _reloadHomeRows();
                },
              ),
            ],
          ),

          _SectionHeader(l10n.mediaDetailsAndSpoilers),
          adaptiveListSection(
            children: [
              SwitchPreferenceTile(
                preference: UserPreferences.seriesThumbnailsEnabled,
                title: l10n.seriesThumbnails,
                subtitle: l10n.seriesThumbnailsDescription,
                icon: Icons.image_aspect_ratio,
                onChanged: _pushPersonalizationSync,
              ),
              if (rowsStyle == HomeRowsStyle.v1 && !isMobileUi)
                SwitchPreferenceTile(
                  preference: UserPreferences.homeRowInfoOverlay,
                  title: l10n.homeRowInfoOverlay,
                  subtitle: l10n.showTitleMetadataOnHomeRows,
                  icon: Icons.info_outline,
                  onChanged: () {
                    _pushPersonalizationSync();
                    if (!mounted) return;
                    setState(() {});
                  },
                ),
              SwitchPreferenceTile(
                preference: UserPreferences.hideHomeMediaDescription,
                title: l10n.hideHomeMediaDescription,
                subtitle: l10n.hideHomeMediaDescriptionSubtitle,
                icon: Icons.description_outlined,
                onChanged: _pushPersonalizationSync,
              ),
            ],
          ),

          _SectionHeader(l10n.homeRowSections),
          adaptiveListSection(
            children: [
              _TvSettingsListTile(
                autofocus: true,
                leading: const Icon(Icons.list),
                title: Text(l10n.homeSections),
                subtitle: Text(l10n.reorderToggleHomeRows),
                onTap: () => context.pushSettingsScreen(
                  const HomeSectionsScreen(showGeneralOptions: false),
                ),
              ),
              _TvSettingsListTile(
                leading: const Icon(Icons.tune),
                title: Text(l10n.homeRowToggles),
                subtitle: Text(l10n.homeRowTogglesSubtitle),
                onTap: () =>
                    context.pushSettingsScreen(const HomeRowTogglesScreen()),
              ),
              if (rowsStyle == HomeRowsStyle.v1)
                _TvSettingsListTile(
                  leading: const Icon(Icons.image_outlined),
                  title: Text(l10n.perRowImageTypeSelection),
                  subtitle: Text(l10n.configureImageTypeForEachRow),
                  onTap: () => context.pushSettingsScreen(
                    const HomeRowsImageTypeScreen(),
                  ),
                ),
              // The server plugin, not Discover (2026-10-17): IMDb lists and the
              // custom rows come from Moonbase alone, and gating them on Discover
              // hid working rows from every household that has Discover off.
              if (GetIt.instance<PluginSyncService>().pluginAvailable)
                _TvSettingsListTile(
                  leading: const Icon(Icons.link),
                  title: Text(AppLocalizations.of(context).homeExternalRows),
                  // Rule 13 (2026-09-25): Discover, not the service behind it.
                  subtitle: Text(AppLocalizations.of(context).homeExternalRowsSubtitle),
                  onTap: () =>
                      context.pushSettingsScreen(const _ExternalListsScreen()),
                ),
            ],
          ),
          const SizedBox(height: 32),
          // the owner, 2026-10-17: Home is an overlay over whatever is playing, and
          // an item's artwork takes the background over when focus rests on
          // it. "All configurable in settings", once per person (his answer
          // 3 that day). The television only: a phone or an iPad stops
          // playback when it goes to Home ("Phone treated different for
          // conservation of battery and data").
          if (PlatformDetection.isAppleTV) ...[
            _SectionHeader(AppLocalizations.of(context).homeBackground),
            adaptiveListSection(
              children: [
                EnumPreferenceTile<BehindHomeSource>(
                  preference: UserPreferences.behindHomeSource,
                  title: AppLocalizations.of(context).homeBehindSource,
                  description:
                      AppLocalizations.of(context).homeBehindSourceDescription,
                  icon: Icons.layers_outlined,
                  labelOf: (v) => switch (v) {
                    BehindHomeSource.lastChannel => AppLocalizations.of(context).homeBehindLastChannel,
                    BehindHomeSource.whateverWasPlaying =>
                      AppLocalizations.of(context).homeBehindWhateverWasPlaying,
                    BehindHomeSource.nothing => AppLocalizations.of(context).homeBehindNothing,
                  },
                  dialogSubtitleOf: (v) => switch (v) {
                    BehindHomeSource.lastChannel =>
                      AppLocalizations.of(context).homeBehindLastChannelDetail,
                    BehindHomeSource.whateverWasPlaying =>
                      AppLocalizations.of(context).homeBehindWhateverDetail,
                    BehindHomeSource.nothing =>
                      AppLocalizations.of(context).homeBehindNothingDetail,
                  },
                  onChangedValue: (v) => unawaited(ScreenViewModes.instance
                      .setSetting(PersonSetting.behindHomeSource, v)),
                ),
                EnumPreferenceTile<BehindHomeBrightness>(
                  preference: UserPreferences.behindHomeBrightness,
                  title: AppLocalizations.of(context).homeBehindBrightness,
                  icon: Icons.brightness_6_outlined,
                  labelOf: (v) => switch (v) {
                    BehindHomeBrightness.dim => AppLocalizations.of(context).homeBehindDim,
                    BehindHomeBrightness.medium => AppLocalizations.of(context).medium,
                    BehindHomeBrightness.bright => AppLocalizations.of(context).homeBehindBright,
                  },
                  onChangedValue: (v) => unawaited(ScreenViewModes.instance
                      .setSetting(PersonSetting.behindHomeBrightness, v)),
                ),
                EnumPreferenceTile<BehindHomeSound>(
                  preference: UserPreferences.behindHomeSound,
                  title: AppLocalizations.of(context).homeBehindSound,
                  icon: Icons.volume_down_outlined,
                  labelOf: (v) => switch (v) {
                    BehindHomeSound.off => AppLocalizations.of(context).off,
                    BehindHomeSound.low => AppLocalizations.of(context).homeBehindLow,
                  },
                  onChangedValue: (v) => unawaited(ScreenViewModes.instance
                      .setSetting(PersonSetting.behindHomeSound, v)),
                ),
                EnumPreferenceTile<BehindHomeTakeover>(
                  preference: UserPreferences.behindHomeTakeover,
                  title: AppLocalizations.of(context).homeTakeoverAfter,
                  description:
                      AppLocalizations.of(context).homeTakeoverDescription,
                  icon: Icons.photo_outlined,
                  labelOf: (v) => switch (v) {
                    BehindHomeTakeover.off => AppLocalizations.of(context).off,
                    BehindHomeTakeover.s2 => AppLocalizations.of(context).homeSeconds2,
                    BehindHomeTakeover.s4 => AppLocalizations.of(context).homeSeconds4,
                    BehindHomeTakeover.s8 => AppLocalizations.of(context).liveTvSettingsSeconds8,
                  },
                  onChangedValue: (v) => unawaited(ScreenViewModes.instance
                      .setSetting(PersonSetting.behindHomeTakeover, v)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
