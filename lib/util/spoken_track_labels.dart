/// Soundtrack and subtitle rows, in the words a household uses.
///
/// **WHY THIS EXISTS (rule 13).** The pickers used to read the codec straight
/// off the stream: "EAC3" under a soundtrack, "SUBRIP · Embedded" under a
/// subtitle, and on Apple TV "English - Dolby Digital · AC3", because the
/// native menu joins the row's label and its detail line with a middot.
/// A person holding the remote is choosing what they will hear or read. They
/// can picture "English, 5.1". They cannot picture "EAC3", and nothing in the
/// name of a codec helps them choose.
///
/// So the row is built here from the two things the viewer actually decides
/// between - the language, and how many speakers or what kind of subtitle -
/// and the codec is never consulted except by [spokenSoundLabelForStream],
/// which uses it only to spot Atmos.
///
/// **DO NOT go back to `DisplayTitle`.** It looks like the friendly field and
/// it is not: the server builds it as "English - Dolby Digital - 5.1" and
/// "Forced - English - Default - SUBRIP", so putting it on screen puts the
/// codec back on the television. Likewise `audioLabelFromProfileCodec` and
/// `resolutionFromStreams` are the older helpers, and both name codecs on
/// purpose for the diagnostics screens. Neither is viewer text.
library;

import '../l10n/app_localizations.dart';
import 'audio_track_logic.dart';
import 'language_codes.dart';
import 'language_matching.dart';
import 'stream_quality_labels.dart';
import 'subtitle_language_filter.dart';
import 'subtitle_track_logic.dart';

/// One soundtrack row, like "English, 5.1", "Spanish, Stereo",
/// "English, commentary", or just "Soundtrack" when the stream says nothing.
String spokenAudioTrackLabel(
  Map<String, dynamic> stream,
  AppLocalizations l10n,
) {
  final parts = <String>[_spokenLanguage(stream, l10n.soundtrackUnnamed)];

  // A commentary or a described-for-the-blind track is chosen for what it is,
  // not for how many speakers it uses, so the descriptor replaces the count
  // rather than queueing up behind it.
  if (isCommentaryAudioStream(stream)) {
    parts.add(l10n.trackCommentary);
  } else if (isAudioDescriptionAudioStream(stream)) {
    parts.add(l10n.trackDescribesThePicture);
  } else if (speakerGroupOfAudioStream(stream) case final group?) {
    // A recording's clean-language track, built from one speaker group of a
    // broadcast that carried two languages at once: "English, front speakers
    // only" says what it is beside the original "English, 5.1".
    parts.add(speakerGroupTrackWords(group));
  } else {
    final sound = spokenSoundLabelForStream(stream);
    if (sound != null) parts.add(sound);
  }

  return parts.join(', ');
}

/// One subtitle row, like "English", "English, with sounds described", or
/// "Spanish, for other languages".
///
/// Where the subtitle came from - embedded in the file, or a separate one
/// alongside it - is deliberately absent. It is true, and it is not something
/// a viewer can act on.
String spokenSubtitleTrackLabel(
  Map<String, dynamic> stream,
  AppLocalizations l10n,
) {
  // A subtitle whose language is not known says so: such subtitles are
  // offered beside the chosen languages (subtitle_language_filter.dart), and
  // the row tells the viewer why it is there.
  final parts = <String>[
    SubtitleLanguages.isUnknown(stream)
        ? l10n.subtitlesLanguageUnknown
        : _spokenLanguage(stream, l10n.subtitlesUnnamed),
  ];

  if (isSpecialSubtitleStream(stream)) {
    parts.add(l10n.trackCommentary);
  } else if (isSdhSubtitleStream(stream)) {
    parts.add(l10n.trackWithSoundsDescribed);
  } else if (stream['IsForced'] == true) {
    parts.add(l10n.trackForOtherLanguages);
  }

  return parts.join(', ');
}

/// The detail for a recording's clean-language track
/// ([speakerGroupOfAudioStream]), in the Sound list's own words
/// (lib/playback/live_sound.dart LiveSoundWords).
String speakerGroupTrackWords(String group) => switch (group) {
      'front' => 'front speakers only',
      'surround' => 'rear speakers only',
      _ => 'center speaker only',
    };

/// Every soundtrack row for a picker, with any two rows that would read the
/// same told apart.
List<String> spokenAudioTrackLabels(
  List<Map<String, dynamic>> streams,
  AppLocalizations l10n,
) => _numberRepeats([
  for (final s in streams) spokenAudioTrackLabel(s, l10n),
], l10n);

/// Every subtitle row for a picker, with any two rows that would read the
/// same told apart.
List<String> spokenSubtitleTrackLabels(
  List<Map<String, dynamic>> streams,
  AppLocalizations l10n,
) => _numberRepeats([
  for (final s in streams) spokenSubtitleTrackLabel(s, l10n),
], l10n);

/// A language code as a word a viewer reads: "eng" becomes "English". Null
/// when the field is missing, empty, or a code nobody has heard of - never
/// the raw code, which is the machinery's spelling and not a language name.
String? spokenLanguageName(Object? raw) {
  if (raw is! String) return null;

  final normalised = normalizeLanguage(raw);
  if (normalised.isEmpty) return null;

  // "und" is the server saying it does not know; "mis" and "zxx" are its
  // ways of saying uncategorised and no speech at all. None of the three is
  // a language a person could pick by name.
  if (normalised == 'und' || normalised == 'mis' || normalised == 'zxx') {
    return null;
  }

  final iso3 = toIso3Language(normalised);
  final named =
      kIso6392Languages[iso3] ?? kIso6392Languages[kIso6392BToT[iso3]];
  if (named != null) return named;

  // Some servers write the language out already ("English"). A word is worth
  // showing; an unrecognised code like "q1z" is not.
  final trimmed = raw.trim();
  if (trimmed.length > 3) {
    return '${trimmed[0].toUpperCase()}${trimmed.substring(1)}';
  }
  return null;
}

/// The stream's language in words, or [ifUnstated] when it has none.
String _spokenLanguage(Map<String, dynamic> stream, String ifUnstated) =>
    spokenLanguageName(stream['Language']) ?? ifUnstated;

/// Two rows that read identically are worse than no detail at all: the viewer
/// cannot tell which one they just chose. When that happens they are counted
/// off - "English (1)", "English (2)" - because a number is something anyone
/// can follow, and the codec that would otherwise have told them apart is the
/// one thing that must not come back.
List<String> _numberRepeats(List<String> labels, AppLocalizations l10n) {
  final totals = <String, int>{};
  for (final label in labels) {
    totals[label] = (totals[label] ?? 0) + 1;
  }
  if (totals.values.every((count) => count == 1)) return labels;

  final seen = <String, int>{};
  return [
    for (final label in labels)
      if (totals[label]! == 1)
        label
      else
        l10n.trackChoiceNumbered(label, seen[label] = (seen[label] ?? 0) + 1),
  ];
}
