import 'language_codes.dart';

/// The subtitle languages the app offers, everywhere subtitles are listed or
/// chosen: every picker on every screen and player, the automatic choice,
/// and what the server is asked to deliver.
///
/// WHY. A film can carry dozens of subtitle tracks. Every picker listed every
/// one, and on a server stream every externally delivered one was asked of
/// the server, which extracts each from the file before it can send it. The
/// household reads a few languages; the rest is a list too long to use and
/// work the server does for nothing.
///
/// THE RULE. A subtitle is offered when its language is in the set
/// ([UserPreferences.subtitleLanguages], English, French and Polish by
/// default) or its language is not known (no tag, or a tag meaning
/// undetermined), which the pickers label as such. Forced subtitles follow
/// the same rule as the rest. The subtitle on now is never hidden, whatever
/// its language ([visibleSubtitleStreams]'s keepIndex). The viewer's default
/// and fallback subtitle languages are always offered as well ([configure]'s
/// alsoOffer). An empty set offers every language ("Show all languages").
///
/// The setting is chosen in Settings, Subtitles, "Subtitle languages"
/// (lib/ui/screens/settings/subtitle_languages_screen.dart), using the
/// helpers at the bottom of this class.
class SubtitleLanguages {
  SubtitleLanguages._();

  /// The setting's default: ISO 639-2 codes, comma separated.
  static const String defaultSetting = 'eng,fre,pol';

  static Set<String> _allowed = parse(defaultSetting);

  /// The languages offered, as [canonical] codes. Empty offers every one.
  static Set<String> get allowed => _allowed;

  /// Applies the setting's value ([UserPreferences.subtitleLanguages]),
  /// plus [alsoOffer]: the viewer's default and fallback subtitle languages,
  /// which are always offered (empty or null entries are skipped). An empty
  /// setting stays "every language".
  static void configure(
    String setting, {
    Iterable<String?> alsoOffer = const <String?>[],
  }) {
    final chosen = parse(setting);
    _allowed = chosen.isEmpty
        ? chosen
        : {
            ...chosen,
            for (final extra in alsoOffer)
              if (canonical(extra) case final code when code.isNotEmpty) code,
          };
  }

  /// The setting's value as [canonical] codes: comma, semicolon or space
  /// separated, codes in any ISO 639 form or English names.
  static Set<String> parse(String setting) => {
        for (final part in setting.split(RegExp(r'[,;\s]+')))
          if (canonical(part) case final code when code.isNotEmpty) code,
      };

  /// Tags that say the language is not known.
  static const Set<String> _unknownTags = {
    'und',
    'unk',
    'mis',
    'zxx',
    'xxx',
    'unknown',
    'undetermined',
    'undefined',
  };

  static Map<String, String>? _byName;

  /// [raw] as one spelling per language, the ISO 639-2/T code ("fre", "fra",
  /// "fr", "fr-CA" and "French" are all "fra"), or empty when it names no
  /// language that is known.
  static String canonical(String? raw) {
    if (raw == null) return '';
    final lower = raw.trim().toLowerCase();
    if (lower.isEmpty) return '';
    final head = lower.split(RegExp(r'[-_]')).first;
    if (_unknownTags.contains(head) || _unknownTags.contains(lower)) return '';
    if (head.length == 2) return kIso6391To6392[head] ?? head;
    if (head.length == 3) return kIso6392BToT[head] ?? head;
    final names = _byName ??= {
      for (final e in kIso6392Languages.entries) e.value.toLowerCase(): e.key,
    };
    return names[lower] ?? lower;
  }

  /// Whether [stream]'s language is not known.
  static bool isUnknown(Map<String, dynamic> stream) =>
      canonical(stream['Language']?.toString()).isEmpty;

  // -- The setting's list, for Settings -----------------------------------

  /// The languages listed first, in this order.
  static const List<String> firstLanguages = ['eng', 'fra', 'pol'];

  /// The other common media languages, listed after [firstLanguages] in
  /// alphabetical order of their names (the common block of
  /// kIso6392Languages).
  static const List<String> commonLanguages = [
    'ara', 'zho', 'dan', 'nld', 'fin', 'deu', 'hin', 'ita', 'jpn', 'kor', //
    'nor', 'por', 'rus', 'spa', 'swe', 'tha', 'tur',
  ];

  /// Whether [setting] is "Show all languages".
  static bool showsAll(String setting) => parse(setting).isEmpty;

  /// The languages Settings lists, as [canonical] codes: [firstLanguages],
  /// [commonLanguages], then any other language [setting] holds, so a choice
  /// made elsewhere can still be turned off.
  static List<String> pickerLanguages(String setting) {
    final codes = <String>[...firstLanguages, ...commonLanguages];
    for (final code in parse(setting)) {
      if (!codes.contains(code)) codes.add(code);
    }
    return codes;
  }

  /// [code]'s English name ("fra" is "French"), or the code itself.
  static String displayName(String code) {
    final c = canonical(code);
    return kIso6392Languages[c] ?? c;
  }

  /// [setting] with [code] turned on or off, written in the list's order. The
  /// last language stays on: turning everything off is "Show all languages",
  /// which has its own row. "Show all languages" itself is left as it is.
  static String toggled(String setting, String code) {
    final chosen = parse(setting);
    if (chosen.isEmpty) return setting;
    final c = canonical(code);
    if (c.isEmpty) return setting;
    if (chosen.contains(c)) {
      if (chosen.length == 1) return setting;
      chosen.remove(c);
    } else {
      chosen.add(c);
    }
    return [
      for (final l in pickerLanguages(chosen.join(',')))
        if (chosen.contains(l)) l,
    ].join(',');
  }

  /// [setting] with "Show all languages" turned on (empty) or off (back to
  /// [defaultSetting] from all; a chosen set stays as it is).
  static String withAll(String setting, {required bool all}) {
    if (all) return '';
    return showsAll(setting) ? defaultSetting : setting;
  }

  /// Whether [stream] is offered (the rule above), the one on now aside.
  static bool offers(Map<String, dynamic> stream) {
    final allowed = _allowed;
    if (allowed.isEmpty) return true;
    final code = canonical(stream['Language']?.toString());
    return code.isEmpty || allowed.contains(code);
  }
}

/// [streams] (subtitle streams, in their order) cut to the ones offered
/// ([SubtitleLanguages.offers]), keeping the stream [keepIndex] (the one on
/// now) whatever its language. A negative or null [keepIndex] keeps none.
List<Map<String, dynamic>> visibleSubtitleStreams(
  List<Map<String, dynamic>> streams, {
  int? keepIndex,
}) {
  if (SubtitleLanguages.allowed.isEmpty) return streams;
  return [
    for (final s in streams)
      if ((keepIndex != null && keepIndex >= 0 && s['Index'] == keepIndex) ||
          SubtitleLanguages.offers(s))
        s,
  ];
}
