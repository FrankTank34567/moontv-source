part of '../settings_side_panel.dart';

class _SeasonalEffectsScreen extends StatefulWidget {
  const _SeasonalEffectsScreen();

  @override
  State<_SeasonalEffectsScreen> createState() => _SeasonalEffectsScreenState();
}

class _SeasonalEffectsScreenState extends State<_SeasonalEffectsScreen> {
  late final PreferenceBinding<String> _choice;

  @override
  void initState() {
    super.initState();
    _choice = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      UserPreferences.seasonalSurprise,
    );
  }

  @override
  void dispose() {
    _choice.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // TODO(l10n): move 'Automatic' to app_en.arb once a build can regenerate
    // AppLocalizations.
    final labels = <String, String>{
      'none': l10n.none,
      SeasonalEffectSchedule.auto: 'Automatic',
      'snow': l10n.snow,
      'fireworks': l10n.fireworks,
      'confetti': l10n.confetti,
      'leaves': l10n.fallingLeaves,
    };

    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.seasonalEffects)),
      body: ValueListenableBuilder<String>(
        valueListenable: _choice,
        builder: (context, choice, _) {
          final now = DateTime.now();
          final chosen = SeasonalEffectSchedule.effectFor(now);
          final reason = SeasonalEffectSchedule.reasonFor(now);
          final nothing = chosen == SeasonalEffectSchedule.none;
          return ListView(
            children: [
              _SectionHeader(l10n.seasonalEffects),
              adaptiveListSection(
                children: [
                  StringPickerPreferenceTile(
                    preference: UserPreferences.seasonalSurprise,
                    title: l10n.settingsSeasonalSurprise,
                    icon: Icons.auto_awesome,
                    options: labels,
                  ),
                  // Automatic is a guess, so it shows its reasoning in place
                  // rather than leaving the viewer to wonder what it picked
                  // (Design Principles §4).
                  if (choice == SeasonalEffectSchedule.auto)
                    ListTile(
                      leading: const Icon(Icons.calendar_today),
                      title: Text(
                        nothing
                            ? 'Nothing right now'
                            : 'Right now: ${labels[chosen] ?? chosen}',
                      ),
                      subtitle: Text(
                        nothing
                            ? 'It is $reason, which has no effect of its own.'
                            : 'Because it is $reason. Snow in winter, falling '
                                'leaves in autumn, fireworks at New Year and '
                                'on the 4th.',
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
