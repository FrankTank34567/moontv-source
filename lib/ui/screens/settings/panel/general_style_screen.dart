part of '../settings_side_panel.dart';

/// iPhone and iPad: the settings that only mean something on a television
/// or a desktop are not offered (HIG audit H11). The Apple TV, desktops and
/// Android keep them.
bool get _hidesTvOnlySettings => PlatformDetection.isIOS;

class _GeneralStyleScreen extends StatefulWidget {
  const _GeneralStyleScreen();

  @override
  State<_GeneralStyleScreen> createState() => _GeneralStyleScreenState();
}

class _GeneralStyleScreenState extends State<_GeneralStyleScreen> {
  final _generalStyleScope = NamedFocusScopeNode(
    debugLabel: 'GeneralStyleSettingsScope',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );

  @override
  void dispose() {
    _generalStyleScope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = PlatformDetection.isTV ? 96.0 : 24.0;
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.settingsGeneralStyle)),
      body: FocusScope(
        node: _generalStyleScope,
        // Rebuild on preference changes so the Glass Quality tile appears or
        // disappears the moment the glass theme is selected or replaced.
        child: ListenableBuilder(
          listenable: GetIt.instance<UserPreferences>(),
          builder: (context, _) => ListView(
            padding: EdgeInsets.only(bottom: bottomPad),
            children: _collapsible('general-style', [
              _SectionHeader(l10n.theme),
              adaptiveListSection(
                children: [
                  EnumPreferenceTile<InterfaceStyle>(
                    autofocus: true,
                    preference: UserPreferences.interfaceStyle,
                    title: l10n.interfaceStyle,
                    description: l10n.interfaceStyleSubtitle,
                    icon: Icons.devices_outlined,
                    labelOf: (v) => switch (v) {
                      InterfaceStyle.automatic => l10n.interfaceStyleAutomatic,
                      InterfaceStyle.apple => l10n.interfaceStyleApple,
                      InterfaceStyle.material => l10n.interfaceStyleMaterial,
                    },
                  ),
                  if (PlatformDetection.canOverrideInterfaceLayout)
                    EnumPreferenceTile<InterfaceLayout>(
                      preference: UserPreferences.interfaceLayout,
                      title: l10n.interfaceLayout,
                      description: l10n.interfaceLayoutSubtitle,
                      icon: Icons.tv_outlined,
                      // Only the layouts this platform reaches on its own,
                      // since the other pairings have never run.
                      values: [
                        InterfaceLayout.automatic,
                        InterfaceLayout.tv,
                        if (PlatformDetection.isDesktop)
                          InterfaceLayout.desktop,
                        if (PlatformDetection.isAndroid) InterfaceLayout.phone,
                      ],
                      labelOf: (v) => switch (v) {
                        InterfaceLayout.automatic =>
                          l10n.interfaceLayoutAutomatic,
                        InterfaceLayout.tv => l10n.interfaceLayoutTv,
                        InterfaceLayout.desktop => l10n.interfaceLayoutDesktop,
                        InterfaceLayout.phone => l10n.interfaceLayoutPhone,
                      },
                    ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: Text(l10n.settingsAppearanceTheme),
                    subtitle: Text(l10n.settingsAppearanceThemeSubtitle),
                    onTap: () => context.pushSettingsScreen(
                      const AppearanceThemeScreen(),
                    ),
                  ),
                  if (AppColorScheme.isGlass)
                    EnumPreferenceTile<GlassQualityMode>(
                      preference: UserPreferences.glassQuality,
                      title: l10n.glassQuality,
                      description: l10n.glassQualitySubtitle,
                      icon: Icons.blur_on,
                      labelOf: (v) => switch (v) {
                        GlassQualityMode.auto => l10n.glassQualityAuto,
                        GlassQualityMode.full => l10n.glassQualityFull,
                        GlassQualityMode.reduced => l10n.glassQualityReduced,
                      },
                    ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.storefront_outlined),
                    title: Text(l10n.themeStore),
                    subtitle: Text(l10n.themeStoreSubtitle),
                    onTap: () =>
                        context.pushSettingsScreen(const ThemeStoreScreen()),
                  ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.download_outlined),
                    title: Text(l10n.savedThemesTitle),
                    subtitle: Text(l10n.savedThemesManageSubtitle),
                    onTap: () =>
                        context.pushSettingsScreen(const SavedThemesScreen()),
                  ),
                  // Focus Border Colour and Focus Outline are the
                  // television's: a finger has no focus to outline, and the
                  // outline's own description is about the Apple TV. Hidden
                  // on iPhone and iPad (HIG audit H11; HIG Settings,
                  // "Minimize the number of settings you offer"; the owner,
                  // 2026-10-05: hide them there).
                  if (!_hidesTvOnlySettings)
                  EnumPreferenceTile<AppTheme>(
                    preference: UserPreferences.focusColor,
                    title: l10n.focusBorderColor,
                    icon: Icons.border_color,
                    labelOf: (v) => _formatCamelCaseLabel(v.name),
                  ),
                  // tvOS keeps Focus Style to itself: no API reports it, so
                  // the app cannot follow the system switch. This is the
                  // household's own way to ask for the outline.
                  if (!_hidesTvOnlySettings)
                  EnumPreferenceTile<FocusOutlineMode>(
                    preference: UserPreferences.focusOutline,
                    title: l10n.focusOutline,
                    description: l10n.focusOutlineDescription,
                    icon: Icons.crop_square,
                    labelOf: (v) => switch (v) {
                      FocusOutlineMode.auto => l10n.focusOutlineAuto,
                      FocusOutlineMode.always => l10n.focusOutlineAlways,
                      FocusOutlineMode.never => l10n.focusOutlineNever,
                    },
                  ),
                ],
              ),
              if (PlatformDetection.isTV) ...[
                _SectionHeader(l10n.keyboard),
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      preference: UserPreferences.preferSystemImeKeyboard,
                      title: l10n.keyboardPreferSystemIme,
                      subtitle: l10n.keyboardPreferSystemImeDescription,
                      icon: Icons.keyboard_alt_outlined,
                    ),
                  ],
                ),
              ],
              if (GamepadNavigationScope.isConfigurable) ...[
                _SectionHeader(l10n.controller),
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      preference: UserPreferences.gamepadNavigationEnabled,
                      title: l10n.gamepadNavigation,
                      subtitle: l10n.gamepadNavigationDescription,
                      icon: Icons.sports_esports_outlined,
                    ),
                  ],
                ),
              ],
              _SectionHeader(l10n.clock),
              adaptiveListSection(
                children: [
                  // One switch (the owner, 2026-11-21): the clock in the menu bar
                  // shows or it does not; "Always" and "In menus" drew the
                  // same, so both read as on and on writes Always. Not on
                  // iPhone or iPad, which draw no clock (their tab bars).
                  if (!PlatformDetection.isIOS)
                  EnumSwitchPreferenceTile<ClockBehavior>(
                    preference: UserPreferences.clockBehavior,
                    title: l10n.clockDisplay,
                    subtitle: l10n.clockDisplaySubtitle,
                    icon: Icons.access_time,
                    isOn: (v) => v != ClockBehavior.never,
                    onValue: ClockBehavior.always,
                    offValue: ClockBehavior.never,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.use24HourClock,
                    title: l10n.settingsTwentyFourHourClock,
                    subtitle: l10n.settingsTwentyFourHourClockSubtitle,
                    icon: Icons.schedule,
                  ),
                ],
              ),
              _SectionHeader(l10n.display),
              if (!PlatformDetection.useMobileUi)
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      preference: UserPreferences.cardFocusExpansion,
                      title: l10n.focusExpansionAnimation,
                      subtitle: l10n.scaleFocusedCards,
                      icon: Icons.zoom_in,
                    ),
                  ],
                ),
              adaptiveListSection(
                children: [
                  // UI Scaling multiplies the system text size; on iPhone and
                  // iPad that is Dynamic Type's job alone (H11; HIG Settings,
                  // "avoid including redundant versions" of systemwide
                  // settings), and lib/app.dart ignores a stored value there.
                  if (!_hidesTvOnlySettings)
                  EnumPreferenceTile<DesktopUiScale>(
                    preference: UserPreferences.desktopUiScale,
                    title: l10n.desktopUiScale,
                    icon: Icons.zoom_out_map,
                    labelOf: (v) => switch (v) {
                      DesktopUiScale.smaller => l10n.small,
                      DesktopUiScale.medium => l10n.medium,
                      DesktopUiScale.large => l10n.large,
                      DesktopUiScale.extraLarge => l10n.extraLarge,
                    },
                    onChanged: _pushPersonalizationSync,
                  ),
                  if (PlatformDetection.useDesktopUi)
                    SliderPreferenceTile(
                      preference: UserPreferences.desktopScrollSensitivity,
                      title: l10n.scrollSensitivity,
                      description: l10n.scrollSensitivitySubtitle,
                      icon: Icons.mouse,
                      min: 50,
                      max: 300,
                      divisions: 25,
                      labelOf: (v) => '${(v / 100).toStringAsFixed(1)}x',
                      onChangeEnd: _pushPersonalizationSync,
                    ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.backdropEnabled,
                    title: l10n.backgroundBackdrops,
                    subtitle: l10n.showBackdropImages,
                    icon: Icons.photo,
                    onChanged: _pushPersonalizationSync,
                  ),
                  EnumPreferenceTile<OledMode>(
                    preference: UserPreferences.oledMode,
                    title: l10n.oledMode,
                    description: l10n.oledModeSubtitle,
                    icon: Icons.contrast,
                    labelOf: (v) => switch (v) {
                      OledMode.off => l10n.off,
                      OledMode.subtle => l10n.oledModeSubtle,
                      OledMode.vivid => l10n.oledModeVivid,
                    },
                    onChanged: _pushPersonalizationSync,
                  ),
                  // the owner, 2026-09-27: on by default, the household's
                  // televisions are OLED. One key with the settings search
                  // (round 12).
                  SwitchPreferenceTile(
                    preference: UserPreferences.oledProtection,
                    title: l10n.styleOledProtection,
                    subtitle: l10n.styleOledProtectionSubtitle,
                    icon: Icons.grid_on_outlined,
                    onChanged: _pushPersonalizationSync,
                  ),
                  SliderPreferenceTile(
                    preference: UserPreferences.browsingBackgroundBlurAmount,
                    title: l10n.browsingBackgroundBlur,
                    icon: Icons.blur_circular,
                    min: 0,
                    max: 25,
                    divisions: 25,
                    labelOf: (v) => '$v',
                    onChangeEnd: _pushPersonalizationSync,
                  ),
                  EnumPreferenceTile<WatchedIndicatorBehavior>(
                    preference: UserPreferences.watchedIndicatorBehavior,
                    title: l10n.watchedIndicators,
                    icon: Icons.check_circle,
                    labelOf: (v) => switch (v) {
                      WatchedIndicatorBehavior.always => l10n.always,
                      WatchedIndicatorBehavior.hideUnwatched =>
                        l10n.hideUnwatched,
                      WatchedIndicatorBehavior.episodesOnly =>
                        l10n.episodesOnly,
                      WatchedIndicatorBehavior.never => l10n.never,
                    },
                  ),
                ],
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
