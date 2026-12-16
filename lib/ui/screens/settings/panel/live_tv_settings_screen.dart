part of '../settings_side_panel.dart';

/// Settings -> Playback -> Live TV. The keys TVOS-PLAYBACK-AND-GUIDE-SPEC.md §9
/// adds, the control-row switch, plus the Apple TV player-shell switch. Every
/// word is in app_en.arb (round 11, 2026-11-01).
class _LiveTvSettingsScreen extends StatelessWidget {
  const _LiveTvSettingsScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.liveTv)),
        body: ListView(
          children: _collapsible('live-tv', [
            // The guide's own picture modes work in every live player, but
            // "Preview by tuning behind the guide" needs the Apple TV's
            // focus dwell (the iPhone and iPad guide never asks for it), so
            // it is offered on the Apple TV only. The choice is kept per
            // person and per kind of device: every TV shares one, every
            // phone and tablet another (PersonScope.deviceClass), and the
            // description says so (settings audit 2026-11-21).
            _SectionHeader(l10n.liveTvSettingsWhileGuideOpen),
            adaptiveListSection(
              children: [
                EnumPreferenceTile<LiveTvGuideVideoMode>(
                  autofocus: true,
                  preference: UserPreferences.liveTvGuideVideoMode,
                  title: l10n.liveTvSettingsGuideVideo,
                  description:
                      l10n.liveTvSettingsGuideVideoDescription,
                  icon: Icons.picture_in_picture_alt_outlined,
                  values: [
                    for (final v in LiveTvGuideVideoMode.values)
                      if (PlatformDetection.isAppleTV ||
                          v != LiveTvGuideVideoMode.behindTuneOnDwell)
                        v,
                  ],
                  labelOf: (v) => switch (v) {
                    LiveTvGuideVideoMode.behind =>
                      l10n.liveTvSettingsGuideVideoBehind,
                    LiveTvGuideVideoMode.corner => l10n.liveTvSettingsGuideVideoCorner,
                    // Kept short on purpose: this label renders inside the
                    // ListTile's trailing bubble, which takes its intrinsic
                    // width and crushes the title/description when the label
                    // runs long (the bubble's own cap is computed from screen
                    // width, so it does nothing in a narrow settings panel).
                    LiveTvGuideVideoMode.behindWithPreview =>
                      l10n.liveTvSettingsGuideVideoPreviewCorner,
                    LiveTvGuideVideoMode.behindTuneOnDwell =>
                      l10n.liveTvSettingsGuideVideoPreviewTuning,
                  },
                ),
              ],
            ),
            // The Edit guide (the owner, 2026-09-26): which channels the household
            // sees, and this account's favorites. Right under the guide's own
            // setting because it is the guide it edits.
            _SectionHeader(l10n.channels),
            adaptiveListSection(
              children: [
                _TvSettingsListTile(
                  key: const ValueKey('live-tv-settings-channels'),
                  leading: const Icon(Icons.list_alt),
                  title: Text(l10n.channels),
                  subtitle: Text(
                    l10n.liveTvSettingsChannelsSubtitle,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.pushSettingsScreen(
                    const _LiveTvChannelsScreen(),
                  ),
                ),
              ],
            ),
            // Ship Watch's places (the owner, 2026-11-27): channel N.1's home, the
            // points boats are timed to and the ferry landings. Drawn only
            // for an administrator, and only when the server answers.
            const _ShipWatchPlacesRow(),
            // Plane Watch (channel N.3): as Ship Watch's row, for an
            // administrator, and only when the server answers.
            const _PlaneWatchRow(),
            // Space Watch (the owner, 2026-12-09): the northern lights tips to read
            // outside, and the quiet line. Drawn only where the server has it.
            const _SpaceWatchRow(),
            // The control row grew a Record button today and nothing in
            // settings mentioned it, so the row is named here in full. Only
            // Record gets a switch: Play/Pause is not optional, Back 10 s and
            // Live already follow what the player can do rather than taste,
            // and Guide is the only way to change channel from inside the
            // player, so hiding it would strand the viewer.
            _SectionHeader(l10n.liveTvSettingsDuringPlayback),
            adaptiveListSection(
              children: [
                // On the Apple TV the drawer is arranged on ONE screen (the owner,
                // 2026-11-22): how to bring the controls up, Record, the
                // Player Buttons and the order are all in Playback controls.
                if (PlatformDetection.isAppleTV)
                  _TvSettingsListTile(
                    key: const ValueKey<String>('live-tv-playback-controls'),
                    leading: const Icon(Icons.view_week_outlined),
                    title: Text(l10n.liveTvSettingsPlaybackControls),
                    subtitle: Text(
                      l10n.liveTvSettingsPlaybackControlsSubtitle,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.pushSettingsScreen(
                      const _PlaybackControlsScreen(),
                    ),
                  ),
                if (!PlatformDetection.isAppleTV)
                SwitchPreferenceTile(
                  preference: UserPreferences.liveTvShowRecordControl,
                  title: l10n.liveTvSettingsShowRecordButton,
                  subtitle:
                      l10n.liveTvSettingsShowRecordButtonSubtitle,
                  icon: Icons.fiber_manual_record_outlined,
                ),
              ],
            ),
            // Only the Apple TV's players read these (settings audit
            // 2026-11-21): the iPhone and iPad live player has its own touch
            // controls, so the section is not drawn there.
            if (!PlatformDetection.isIOS) ...[
            _SectionHeader(l10n.liveTvSettingsStatusBar),
            adaptiveListSection(
              children: [
                IntPickerPreferenceTile(
                  preference: UserPreferences.liveTvOverlayAutoHideSeconds,
                  title: l10n.liveTvSettingsHideStatusBarAfter,
                  // No "Never" since 2026-09-27 (the owner, OLED burn-in): a bar
                  // that never hides over a film is a static panel for the
                  // whole film. A stored 0 is read as 8 seconds.
                  description:
                      l10n.liveTvSettingsHideStatusBarDescription,
                  icon: Icons.timer_outlined,
                  options: {
                    3: l10n.liveTvSettingsSeconds3,
                    5: l10n.liveTvSettingsSeconds5,
                    8: l10n.liveTvSettingsSeconds8,
                  },
                ),
                // the owner, 2026-10-05 (HIG audit section 5 item 5): "Never" is
                // allowed ONLY while VoiceOver or Switch Control is running;
                // everyone else keeps the auto-hide above. So the switch is
                // shown only then, and the players honour it only then.
                if (systemAccessibleNavigation(context))
                  SwitchPreferenceTile(
                    preference: UserPreferences
                        .liveTvStatusBarNeverHidesForScreenReader,
                    title: l10n.liveTvSettingsNeverHideStatusBar,
                    subtitle:
                        l10n.liveTvSettingsNeverHideStatusBarSubtitle,
                    icon: Icons.visibility_outlined,
                  ),
                SwitchPreferenceTile(
                  preference: UserPreferences.liveTvLeftRightFlipsChannels,
                  title: l10n.liveTvSettingsLeftRightChannels,
                  subtitle:
                      l10n.liveTvSettingsLeftRightChannelsSubtitle,
                  icon: Icons.swap_horiz,
                ),
                // The sounds switch was here while the sounds were the
                // player's alone. They are app-wide now, so the switch is
                // under Personalization > Sounds.
              ],
            ),
            ],
            if (PlatformDetection.isAppleTV) ...[
              _SectionHeader(l10n.liveTvSettingsPlayer),
              adaptiveListSection(
                children: [
                  // A kids' (age-limited) profile always gets the player that
                  // can cover a withheld programme
                  // (AppleTvLiveTvOverlayHostScreen.isPreferred), so the
                  // choice would do nothing there and is not drawn (the owner,
                  // 2026-11-21).
                  if (!AgeScopeGuide.instance.applies)
                  EnumPreferenceTile<LiveTvOverlayStyle>(
                    preference: UserPreferences.liveTvOverlayStyle,
                    title: l10n.liveTvSettingsLivePlayer,
                    description:
                        l10n.liveTvSettingsLivePlayerDescription,
                    icon: Icons.live_tv,
                    labelOf: (v) => switch (v) {
                      LiveTvOverlayStyle.unified =>
                        l10n.liveTvSettingsLivePlayerUnified,
                      LiveTvOverlayStyle.native => l10n.liveTvSettingsLivePlayerSimple,
                    },
                  ),
                  // Playback controls is under "During playback" above since
                  // 2026-11-22 (the one screen that arranges the drawer).
                  // Apple audit D7. The Apple TV's Dim Flashing Lights is read
                  // (AppleTvSystemChannel.swift) but only the system player
                  // applies it. Antenna channels are MPEG-2, which the engine
                  // decodes and draws itself (VideoRoutingPolicy), and nothing
                  // dims those frames; recordings of them take the same road.
                  // Said here in plain words rather than left for a viewer
                  // who relies on the setting to find out. A note, not a
                  // control, like "The control row" above.
                  ListTile(
                    leading: Icon(Icons.flash_off_outlined),
                    title: Text(l10n.liveTvSettingsDimFlashingLights),
                    subtitle: Text(
                      l10n.liveTvSettingsDimFlashingLightsSubtitle,
                    ),
                  ),
                ],
              ),
            ],
            // What every remote button does (audit 2026-09-24, section 4).
            // Apple TV only: the remote-button layer is attached there and
            // nowhere else (`lib/app.dart`, `_attachRemoteCommands`), so on
            // any other device the page would describe buttons that do
            // nothing.
            if (PlatformDetection.isAppleTV) ...[
              _SectionHeader(l10n.remoteButtonsSectionHeader),
              adaptiveListSection(
                children: [
                  _TvSettingsListTile(
                    leading: const Icon(Icons.settings_remote_outlined),
                    title: Text(l10n.remoteButtonsTitle),
                    subtitle: Text(l10n.remoteButtonsSettingsSubtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.pushSettingsScreen(
                      const _RemoteButtonsScreen(),
                    ),
                  ),
                ],
              ),
            ],
            // The number on the app icon is emergency alerts only (the owner
            // 2026-11-19: "the icon badge counts ALERTS ONLY"). The old
            // "Show a number on the Moon TV icon when a recording finishes"
            // switch that lived here was removed, so the icon can never mix
            // recordings with alerts; the icon's choices are in Settings >
            // Emergency alerts > On other screens.
            // A second door to the suggestions screen. Its home is beside the
            // Recording Manager in Live TV, but "where do I change what this
            // thing does" sends people to Settings first, and a screen nobody
            // can find is the same as one that was never built.
            _SectionHeader(l10n.liveTvSettingsSuggestions),
            adaptiveListSection(
              children: [
                _TvSettingsListTile(
                  leading: const Icon(Icons.lightbulb_outline),
                  title: Text(l10n.learnedTasteTitle),
                  subtitle: Text(l10n.learnedTasteSettingsSubtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      context.navigateTopLevel(Destinations.liveTvLearnedTaste),
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}

/// Settings > Live TV > Plane Watch: the row, drawn only when this server lets
/// this account change the channel's settings. Asked once, when Live TV
/// settings opens.
class _PlaneWatchRow extends StatefulWidget {
  const _PlaneWatchRow();

  @override
  State<_PlaneWatchRow> createState() => _PlaneWatchRowState();
}

class _PlaneWatchRowState extends State<_PlaneWatchRow> {
  PlaneWatchApi? _api;
  PlaneWatchSettings? _settings;

  @override
  void initState() {
    super.initState();
    final isAdmin =
        GetIt.instance.isRegistered<UserRepository>() &&
        (GetIt.instance<UserRepository>().currentUser?.isAdministrator ??
            false);
    if (!isAdmin || !GetIt.instance.isRegistered<MediaServerClient>()) return;
    final unified = GetIt.instance<MediaServerClient>().unifiedSearchApi;
    if (unified is! PlaneWatchApi) return;
    _api = unified as PlaneWatchApi;
    unawaited(_ask());
  }

  Future<void> _ask() async {
    try {
      final s = await _api!.planeWatchSettings();
      if (mounted && s != null) setState(() => _settings = s);
    } catch (_) {
      // Not reachable now: no row, as for a server without Plane Watch.
    }
  }

  @override
  Widget build(BuildContext context) {
    final api = _api, settings = _settings;
    if (api == null || settings == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return adaptiveListSection(
      children: [
        _TvSettingsListTile(
          key: const ValueKey('live-tv-settings-plane-watch'),
          leading: const Icon(Icons.flight_outlined),
          title: Text(l10n.planeWatchTitle),
          subtitle: Text(l10n.planeWatchRowSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.pushSettingsScreen(
            PlaneWatchSettingsScreen(api: api, initial: settings),
          ),
        ),
      ],
    );
  }
}

/// Settings > Live TV > Space Watch: the row, for everyone on a server that
/// has the channel. Asked once, when Live TV settings opens.
class _SpaceWatchRow extends StatefulWidget {
  const _SpaceWatchRow();

  @override
  State<_SpaceWatchRow> createState() => _SpaceWatchRowState();
}

class _SpaceWatchRowState extends State<_SpaceWatchRow> {
  SpaceWatchApi? _api;
  SpaceWatchTips? _tips;

  @override
  void initState() {
    super.initState();
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
    try {
      final unified = GetIt.instance<MediaServerClient>().unifiedSearchApi;
      if (unified is! SpaceWatchApi) return;
      _api = unified as SpaceWatchApi;
    } catch (_) {
      return;
    }
    unawaited(_ask());
  }

  Future<void> _ask() async {
    try {
      final t = await _api!.spaceWatchTips();
      if (mounted && t != null) setState(() => _tips = t);
    } catch (_) {
      // Not reachable now: no row, as for a server without Space Watch.
    }
  }

  @override
  Widget build(BuildContext context) {
    final api = _api, tips = _tips;
    if (api == null || tips == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return adaptiveListSection(
      children: [
        _TvSettingsListTile(
          key: const ValueKey('live-tv-settings-space-watch'),
          leading: const Icon(Icons.nights_stay_outlined),
          title: Text(l10n.spaceWatchTitle),
          subtitle: Text(l10n.spaceWatchRowSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.pushSettingsScreen(
            SpaceWatchSettingsScreen(api: api, tips: tips),
          ),
        ),
      ],
    );
  }
}

/// Settings > Live TV > Ship Watch: the row, drawn only when this server lets
/// this account change Ship Watch's places (an administrator with no age
/// limit; ShipWatchPlacesApi answers null for anyone else, and for a server
/// without the route). Asked once, when Live TV settings opens.
class _ShipWatchPlacesRow extends StatefulWidget {
  const _ShipWatchPlacesRow();

  @override
  State<_ShipWatchPlacesRow> createState() => _ShipWatchPlacesRowState();
}

class _ShipWatchPlacesRowState extends State<_ShipWatchPlacesRow> {
  ShipWatchPlacesApi? _api;
  ShipWatchPlaces? _places;

  @override
  void initState() {
    super.initState();
    final isAdmin =
        GetIt.instance.isRegistered<UserRepository>() &&
        (GetIt.instance<UserRepository>().currentUser?.isAdministrator ??
            false);
    if (!isAdmin || !GetIt.instance.isRegistered<MediaServerClient>()) return;
    final unified = GetIt.instance<MediaServerClient>().unifiedSearchApi;
    if (unified is! ShipWatchPlacesApi) return;
    _api = unified as ShipWatchPlacesApi;
    unawaited(_ask());
  }

  Future<void> _ask() async {
    try {
      final p = await _api!.shipWatchPlaces();
      if (mounted && p != null) setState(() => _places = p);
    } catch (_) {
      // Not reachable now: no row, as for a server without Ship Watch.
    }
  }

  @override
  Widget build(BuildContext context) {
    final api = _api, places = _places;
    if (api == null || places == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return adaptiveListSection(
      children: [
        _TvSettingsListTile(
          key: const ValueKey('live-tv-settings-ship-watch'),
          leading: const Icon(Icons.sailing_outlined),
          title: Text(l10n.shipWatchTitle),
          subtitle: Text(l10n.shipWatchRowSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.pushSettingsScreen(
            ShipWatchPlacesScreen(api: api, initial: places),
          ),
        ),
      ],
    );
  }
}
