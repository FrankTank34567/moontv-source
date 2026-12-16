part of '../settings_side_panel.dart';

class _AutomationQueueScreen extends StatefulWidget {
  const _AutomationQueueScreen();

  @override
  State<_AutomationQueueScreen> createState() => _AutomationQueueScreenState();
}

class _AutomationQueueScreenState extends State<_AutomationQueueScreen> {
  late final UserPreferences _prefs;

  /// Whether there is any Calm to play. Null when nothing has registered the
  /// service, which is every test that does not care, and which reads as
  /// [CalmAvailability.unknown] rather than as "there is none".
  CalmLibraryService? _calm;

  @override
  void initState() {
    super.initState();
    _prefs = GetIt.instance<UserPreferences>();
    _prefs.addListener(_onPreferencesChanged);
    if (GetIt.instance.isRegistered<CalmLibraryService>()) {
      final calm = GetIt.instance<CalmLibraryService>();
      _calm = calm;
      calm.addListener(_onPreferencesChanged);
      // One request, on opening the screen, so the row can be honest about
      // whether it can work. Nothing about a break depends on this landing.
      unawaited(calm.ensureLoaded());
    }
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPreferencesChanged);
    _calm?.removeListener(_onPreferencesChanged);
    super.dispose();
  }

  void _onPreferencesChanged() {
    if (!mounted) return;
    setState(() {});
  }

  /// The three choices for one kind of marked stretch, each carrying the
  /// whole preference value.
  ///
  /// The selected action maps back to [current] verbatim rather than to a
  /// freshly serialised string, so the picker still marks it as selected
  /// when the stored value lists its types in some other order.
  ///
  /// Off, then Ask me, then Skip automatically: least surprising first, which
  /// is also the order of how much the machine is being allowed to decide.
  /// The words come from [skipActionLabel], not from the upstream strings,
  /// which read "Prompt User" and "Do Nothing" (standing rule 13).
  Map<String, String> _segmentActionOptions(
    String current,
    Map<MediaSegmentType, MediaSegmentAction> actions,
    MediaSegmentType type,
  ) {
    final selected = actions[type] ?? MediaSegmentAction.nothing;
    String valueFor(MediaSegmentAction action) => action == selected
        ? current
        : withMediaSegmentAction(current, type, action);
    return {
      valueFor(MediaSegmentAction.nothing):
          skipActionLabel(MediaSegmentAction.nothing),
      valueFor(MediaSegmentAction.askToSkip):
          skipActionLabel(MediaSegmentAction.askToSkip),
      valueFor(MediaSegmentAction.skip):
          skipActionLabel(MediaSegmentAction.skip),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final nextUpBehavior = _prefs.get(UserPreferences.nextUpBehavior);
    final mediaSegmentActions = _prefs.get(UserPreferences.mediaSegmentActions);
    // The same reading playback uses, so the picker shows what will happen.
    // A kind the stored value never mentions is on the shipped default, and
    // the tile must say so rather than "Off"; picking Off writes it out as
    // doNothing, so from then on it is stated and stays Off.
    final segmentActions = effectiveMediaSegmentActions(mediaSegmentActions);
    final calmAvailability = _calm?.availability ?? CalmAvailability.unknown;
    // The override only bites while there is something to play. If the
    // vistas go away, the adverts row goes back to working rather than
    // leaving the household with two rows that both do nothing.
    // CALM! plays on the Apple TV only (its film and live hosts are the
    // only readers; settings audit 2026-11-21). Elsewhere none of its rows
    // is drawn and the adverts row stays a control whatever the synced
    // choice says.
    final calmHere = PlatformDetection.isAppleTV;
    final calmOverridesAdverts = calmHere &&
        !calmAvailability.knownUnplayable &&
        _prefs.get(UserPreferences.calmAdvertReplacement) ==
            CalmAdvertReplacement.always;
    final promptsForAnySegment = segmentActions.values.any(
      (action) => action == MediaSegmentAction.askToSkip,
    );
    final showNextUpOptions = nextUpBehavior != NextUpBehavior.disabled;
    // Gated on the outro, since this replaces the Skip Outro button.
    final showReplaceSkipOutroWithNextUp =
        showNextUpOptions &&
        segmentActions[MediaSegmentType.outro] == MediaSegmentAction.askToSkip;

    return Scaffold(
      appBar: buildSettingsAppBar(
        context,
        Text(l10n.settingsAutomationAndQueue),
      ),
      body: ListView(
        children: [
          _SectionHeader(l10n.playbackEnhancements),
          adaptiveListSection(
            children: [
              SwitchPreferenceTile(
                preference: UserPreferences.cinemaModeEnabled,
                title: l10n.settingsCinemaMode,
                subtitle: l10n.settingsCinemaModeSubtitle,
                icon: Icons.movie_filter,
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.cinemaModeEpisodesEnabled,
                title: l10n.settingsCinemaModeEpisodes,
                subtitle: l10n.settingsCinemaModeEpisodesSubtitle,
                icon: Icons.live_tv,
              ),
            ],
          ),
          // Skipping gets a section of its own rather than sitting among the
          // enhancements. There are five rows of it, they are the settings
          // this household will actually open, and a heading in the viewer's
          // own words is how they find them.
          _SectionHeader(l10n.automationSkipping),
          adaptiveListSection(
            children: [
              // Every type writes to the one preference, so each tile is
              // keyed on the current value. The tiles seed their notifier in
              // initState, so without the key a tile left over from the
              // previous value would keep showing it and overwrite a
              // sibling's change on the next pick.
              for (final type in configurableMediaSegmentTypes) ...[
                if (type == MediaSegmentType.commercial &&
                    calmOverridesAdverts)
                  // Calm has taken this row over, so it stops being a
                  // control: none of its three answers would happen, and a
                  // control that does nothing is worse than no control.
                  ListTile(
                    leading: const Icon(Icons.content_cut),
                    title: Text(skipSettingTitle(type)),
                    subtitle: Text(calmOverridesSkippingNote()),
                  )
                else
                  StringPickerPreferenceTile(
                    key: ValueKey(
                      'segmentAction_${type.name}_$mediaSegmentActions',
                    ),
                    preference: UserPreferences.mediaSegmentActions,
                    title: skipSettingTitle(type),
                    description: skipSettingDescription(type),
                    icon: Icons.content_cut,
                    options: _segmentActionOptions(
                      mediaSegmentActions,
                      segmentActions,
                      type,
                    ),
                  ),
                // CALM!'s own rows moved to their own screen, CALM! on the
                // first settings level (the owner, 2026-11-22, design drift review
                // M8). This row still says, while CALM! is "Yes, always", why
                // it is not a control.
              ],
              if (promptsForAnySegment || showNextUpOptions)
                EnumPreferenceTile<MediaSegmentCountdown>(
                  preference: UserPreferences.mediaSegmentCountdown,
                  title: l10n.automationSegmentCountdown,
                  description:
                      'What the offer to skip shows about how long the part '
                      'it is offering to skip still has to run.',
                  icon: Icons.timer_outlined,
                  labelOf: (v) => switch (v) {
                    MediaSegmentCountdown.progressBar => 'A ring',
                    MediaSegmentCountdown.timer => 'The time left',
                    MediaSegmentCountdown.both => 'Both',
                    MediaSegmentCountdown.none => 'Neither',
                  },
                ),
              if (promptsForAnySegment)
                EnumPreferenceTile<MediaSegmentAutoHide>(
                  preference: UserPreferences.mediaSegmentAutoHide,
                  title: l10n.automationSegmentAutoHide,
                  description: l10n.automationSegmentAutoHideDescription,
                  icon: Icons.visibility_off_outlined,
                  labelOf: (v) => switch (v) {
                    MediaSegmentAutoHide.off => l10n.off,
                    _ => l10n.secondsValue(v.seconds),
                  },
                ),
            ],
          ),
          _SectionHeader(l10n.automaticQueuing),
          adaptiveListSection(
            children: [
              ListTile(
                leading: const Icon(Icons.queue),
                title: Text(l10n.mediaQueuing),
                subtitle: Text(l10n.alwaysOn),
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.autoplayNextEpisode,
                title: l10n.autoplayNextEpisode,
                subtitle: l10n.autoplayNextEpisodeSubtitle,
                icon: Icons.play_circle,
              ),
              EnumPreferenceTile<NextUpBehavior>(
                preference: UserPreferences.nextUpBehavior,
                title: l10n.nextUpDisplay,
                description: l10n.settingsNextUpDisplayDescription,
                icon: Icons.skip_next,
                labelOf: (v) => switch (v) {
                  NextUpBehavior.extended => l10n.extended,
                  NextUpBehavior.minimal => l10n.minimal,
                  NextUpBehavior.disabled => l10n.disabled,
                },
              ),
              if (showNextUpOptions)
                SliderPreferenceTile(
                  preference: UserPreferences.nextUpTimeout,
                  title: l10n.nextUpTimeout,
                  icon: Icons.timer,
                  min: 0,
                  max: 30000,
                  divisions: 30,
                  // 0 shows Up Next with no countdown (settings audit
                  // 2026-11-21: it read "0 seconds", as if it started at once).
                  labelOf: (v) => v <= 0
                      ? l10n.nextUpTimeoutNoCountdown
                      : l10n.secondsValue((v / 1000).round()),
                ),
              if (showReplaceSkipOutroWithNextUp)
                SwitchPreferenceTile(
                  preference: UserPreferences.replaceSkipOutroWithNextUp,
                  title: l10n.replaceSkipOutroWithNextUpDisplay,
                  subtitle: l10n.replaceSkipOutroWithNextUpDisplaySubtitle,
                  icon: Icons.skip_next,
                ),
              EnumPreferenceTile<StillWatchingBehavior>(
                preference: UserPreferences.stillWatchingBehavior,
                title: l10n.stillWatchingPrompt,
                description: l10n.stillWatchingPromptDescription,
                icon: Icons.visibility,
                labelOf: (v) => switch (v) {
                  StillWatchingBehavior.short_ => '2 episodes',
                  StillWatchingBehavior.medium => '3 episodes',
                  StillWatchingBehavior.long_ => '5 episodes',
                  StillWatchingBehavior.veryLong => '8 episodes',
                  StillWatchingBehavior.disabled => 'Off',
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
