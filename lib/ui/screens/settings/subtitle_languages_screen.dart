import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/subtitle_language_filter.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import 'settings_app_bar.dart';

/// What the "Subtitle languages" row shows: "All languages", or up to three
/// names ("English, French, Polish"), with "and 2 more" past three.
String subtitleLanguagesSummary(String setting, AppLocalizations l10n) {
  if (SubtitleLanguages.showsAll(setting)) return l10n.subtitleLanguagesAll;
  final chosen = SubtitleLanguages.parse(setting);
  final names = [
    for (final code in SubtitleLanguages.pickerLanguages(setting))
      if (chosen.contains(code)) SubtitleLanguages.displayName(code),
  ];
  if (names.length <= 3) return names.join(', ');
  return l10n.subtitleLanguagesSummaryMore(
    names.take(3).join(', '),
    names.length - 3,
  );
}

/// Settings, Subtitles, "Subtitle languages": the languages the subtitle
/// menus list (lib/util/subtitle_language_filter.dart).
///
/// One row per language, a tick for each that is listed, each applied at
/// once. "Show all languages" comes first; while it is on, the language rows
/// stand aside (dimmed, and the remote passes over them). English, French and
/// Polish come next, then the other common languages, then any other
/// language the setting holds. The viewer's default and fallback subtitle
/// languages (set on the page before this one) are always listed, so their
/// rows are ticked and cannot be turned off here. The last language stays on:
/// turning everything off is what "Show all languages" is for.
class SubtitleLanguagesScreen extends StatelessWidget {
  const SubtitleLanguagesScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(child: _buildContent(context));

  Widget _buildContent(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.subtitleLanguages)),
        body: ListenableBuilder(
          listenable: prefs,
          builder: (context, _) {
            final setting = prefs.get(UserPreferences.subtitleLanguages);
            final all = SubtitleLanguages.showsAll(setting);
            final chosen = SubtitleLanguages.parse(setting);
            final locked = <String>{
              for (final raw in [
                prefs.get(UserPreferences.defaultSubtitleLanguage),
                prefs.get(UserPreferences.fallbackSubtitleLanguage),
              ])
                if (SubtitleLanguages.canonical(raw) case final c
                    when c.isNotEmpty)
                  c,
            };
            final codes = [
              ...SubtitleLanguages.pickerLanguages(setting),
              for (final c in locked)
                if (!SubtitleLanguages.pickerLanguages(setting).contains(c)) c,
            ];

            return ListView(
              padding: const EdgeInsets.only(bottom: 64.0),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Text(
                    l10n.subtitleLanguagesDescription,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                adaptiveListSection(
                  children: [
                    TvFocusHighlight(
                      builder: (context, focused) => CheckboxListTile(
                        autofocus: true,
                        controlAffinity: ListTileControlAffinity.trailing,
                        title: Text(l10n.subtitleLanguagesShowAll),
                        subtitle: Text(l10n.subtitleLanguagesShowAllSubtitle),
                        value: all,
                        onChanged: (on) => prefs.set(
                          UserPreferences.subtitleLanguages,
                          SubtitleLanguages.withAll(setting, all: on == true),
                        ),
                      ),
                    ),
                  ],
                ),
                adaptiveListSection(
                  children: [
                    for (final code in codes)
                      _LanguageRow(
                        name: SubtitleLanguages.displayName(code),
                        ticked: all ||
                            chosen.contains(code) ||
                            locked.contains(code),
                        locked: locked.contains(code),
                        enabled: !all && !locked.contains(code),
                        lockedNote: l10n.subtitleLanguagesAlwaysShown,
                        onToggle: () => prefs.set(
                          UserPreferences.subtitleLanguages,
                          SubtitleLanguages.toggled(setting, code),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.name,
    required this.ticked,
    required this.locked,
    required this.enabled,
    required this.lockedNote,
    required this.onToggle,
  });

  final String name;
  final bool ticked;
  final bool locked;
  final bool enabled;
  final String lockedNote;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => TvFocusHighlight(
        // A row that cannot change takes no focus, so the remote passes over
        // it rather than landing on a control that does nothing.
        enabled: enabled,
        builder: (context, focused) => CheckboxListTile(
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(name),
          subtitle: locked ? Text(lockedNote) : null,
          value: ticked,
          onChanged: enabled ? (_) => onToggle() : null,
        ),
      );
}
