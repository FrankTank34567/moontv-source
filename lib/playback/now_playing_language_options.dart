/// The player's subtitle and audio choices as the system's Now Playing
/// language options, and a command from the system turned back into the
/// choice the player's own lists would make.
///
/// WHY. Viewers can say "Turn on closed captioning" or "Turn on French
/// subtitles" to Siri, tap CC on the iPhone and iPad Remote, or ask Apple
/// Watch to turn captions on (Apple TV User Guide; `.spec/APPLE-REMOTE-INPUT-
/// DOCS-2026-09-24.md` 1.8, 1.9). For a custom player Apple's one mechanism is
/// `MPNowPlayingInfoPropertyAvailableLanguageOptions` and
/// `...CurrentLanguageOptions` plus `enable/disableLanguageOptionCommand`
/// (`.spec/APPLE-SAMPLE-CODE-REVIEW-2026-09-24.md` item 6). The app published
/// none of it, so for this household's most-wanted feature the system's
/// controls did nothing.
///
/// THE SAME LISTS, THE SAME RULES. The subtitle group is the player's own
/// Subtitles list in its own order and words: the server's tracks (internal
/// first, as [sortedSubtitleStreams] orders them), then the captions the
/// engine found inside the picture, which is all a broadcast channel or an
/// antenna recording has. Off is the empty selection. A command resolves to a
/// ROW of that list ([SubtitleRowTarget]) and the host applies it with the
/// very function its list uses, so a choice from the phone is remembered,
/// forgotten and put back exactly as a choice in the list is (the per-item or
/// per-channel choice, the server's remembered track, what a skip back or a
/// muted set turned on). The audio group is the film host's Audio list; the
/// live host has no audio list, so it offers no audio group.
///
/// Identifiers name the track, not the row (`audio:<Index>`, `sub:<Index>`,
/// `cc:<id>`), so captions found part way through a channel, which add rows,
/// never make a command from the phone land on the wrong one.
library;

import 'package:playback_core/playback_core.dart';

import '../input/remote_language_option.dart';
import '../preference/user_preferences.dart';
import 'transport_skip.dart';
import '../util/language_codes.dart';
import '../util/language_matching.dart';
import '../util/subtitle_language_filter.dart';
import '../util/subtitle_track_logic.dart';

/// One choice in a group.
class NowPlayingLanguageOption {
  const NowPlayingLanguageOption({
    required this.identifier,
    required this.kind,
    required this.displayName,
    this.languageTag,
    this.traits = const <String>[],
    this.subtitleRow,
    this.audioStreamIndex,
  });

  final String identifier;
  final LanguageOptionKind kind;

  /// The words the player's own list shows for it.
  final String displayName;

  /// BCP 47, as short as it can be (`en`, not `eng`); null when the track
  /// does not say. Published as `und` then.
  final String? languageTag;

  /// Characteristics, by [LanguageOptionWire] name.
  final List<String> traits;

  /// For a subtitle: its row in the player's Subtitles list (1 is the first
  /// after Off). Not published; it is how a command is applied.
  final int? subtitleRow;

  /// For an audio track: the server's stream `Index`. Not published.
  final int? audioStreamIndex;

  Map<String, Object?> toMap() => <String, Object?>{
        LanguageOptionWire.identifier: identifier,
        LanguageOptionWire.kind: kind.name,
        LanguageOptionWire.displayName: displayName,
        LanguageOptionWire.languageTag: languageTag ?? 'und',
        LanguageOptionWire.traits: traits,
      };
}

/// A set of choices of which at most one is on: Apple's
/// `MPNowPlayingInfoLanguageOptionGroup`.
class NowPlayingLanguageGroup {
  const NowPlayingLanguageGroup({
    required this.kind,
    required this.options,
    required this.allowEmptySelection,
    this.defaultIdentifier,
  });

  final LanguageOptionKind kind;
  final List<NowPlayingLanguageOption> options;

  /// Subtitles can be off; a picture always has one sound.
  final bool allowEmptySelection;

  /// The option the item itself calls its default, when it names one.
  final String? defaultIdentifier;

  Map<String, Object?> toMap() => <String, Object?>{
        LanguageOptionWire.kind: kind.name,
        LanguageOptionWire.allowEmpty: allowEmptySelection,
        LanguageOptionWire.defaultOption: ?defaultIdentifier,
        LanguageOptionWire.options: [for (final o in options) o.toMap()],
      };
}

/// Everything the card offers, and what is on now.
class NowPlayingLanguageOptions {
  const NowPlayingLanguageOptions({
    this.groups = const <NowPlayingLanguageGroup>[],
    this.current = const <String>[],
  });

  static const NowPlayingLanguageOptions none = NowPlayingLanguageOptions();

  final List<NowPlayingLanguageGroup> groups;

  /// Identifiers of the options on now: at most one per group.
  final List<String> current;

  bool get isEmpty => groups.isEmpty;

  NowPlayingLanguageGroup? group(LanguageOptionKind kind) {
    for (final g in groups) {
      if (g.kind == kind) return g;
    }
    return null;
  }

  NowPlayingLanguageOption? byIdentifier(String identifier) {
    for (final g in groups) {
      for (final o in g.options) {
        if (o.identifier == identifier) return o;
      }
    }
    return null;
  }

  /// The option of [kind] that is on, or null.
  NowPlayingLanguageOption? currentOf(LanguageOptionKind kind) {
    for (final id in current) {
      final option = byIdentifier(id);
      if (option != null && option.kind == kind) return option;
    }
    return null;
  }

  Map<String, Object?> toMap() => <String, Object?>{
        LanguageOptionWire.groups: [for (final g in groups) g.toMap()],
        LanguageOptionWire.current: current,
      };

  /// Changes whenever anything the card would show changes: a track found or
  /// gone, a label, what is on. The hosts republish on a change of this.
  String get signature => toMap().toString();

  /// For the Dart probe line: counts and ids, never a display name.
  String describe() {
    final parts = [
      for (final g in groups) '${g.kind.name}=${g.options.length}',
    ];
    return '${parts.isEmpty ? 'none' : parts.join(' ')} '
        'current=${current.isEmpty ? '-' : current.join(',')}';
  }
}

/// The words a track row shows: the server's own display title, else its
/// title, else its language. Never the codec (rule 13).
String? nowPlayingTrackLabel(Map<String, dynamic> stream) =>
    _text(stream['DisplayTitle']) ??
    _text(stream['Title']) ??
    _text(stream['Language']);

/// The card's options for what is playing.
///
/// [subtitleStreams] must already be in the player's list order
/// ([sortedSubtitleStreams]); [subtitleRowOn] is the row of that list on now
/// (0 is Off), from the host's own [subtitleMenuSelectedRow]. [audioStreams]
/// empty means no audio group: the live host has no audio list to apply a
/// choice with. The three label functions give each row the words the
/// player's list gives it; [audioFallback] and [subtitleFallback] are asked
/// only for a track with none of its own, with its 1-based position.
NowPlayingLanguageOptions buildNowPlayingLanguageOptions({
  List<Map<String, dynamic>> audioStreams = const <Map<String, dynamic>>[],
  int? currentAudioIndex,
  List<Map<String, dynamic>> subtitleStreams = const <Map<String, dynamic>>[],
  List<EmbeddedCaptionTrack> captions = const <EmbeddedCaptionTrack>[],
  int subtitleRowOn = 0,
  String Function(int position)? audioFallback,
  String Function(int position)? subtitleFallback,
  String Function(EmbeddedCaptionTrack track, int position, int total)?
      captionLabel,
  String Function(Map<String, dynamic> stream)? unknownLanguageLabel,
}) {
  // English words when a caller has no translations to hand (a host mounted
  // without the app's localizations, which only a test does).
  final audioWord = audioFallback ?? _audioWord;
  final subtitleWord = subtitleFallback ?? _subtitleWord;
  final captionWord = captionLabel ?? _captionWord;
  final groups = <NowPlayingLanguageGroup>[];
  final current = <String>[];

  final audio = <NowPlayingLanguageOption>[];
  String? audioDefault;
  for (var i = 0; i < audioStreams.length; i++) {
    final s = audioStreams[i];
    final index = _toInt(s['Index']);
    if (index == null) continue;
    final commentary = s['IsCommentary'] == true ||
        isSpecialSubtitleStream(<String, dynamic>{
          'DisplayTitle': s['DisplayTitle'],
          'Title': s['Title'],
        });
    final option = NowPlayingLanguageOption(
      identifier: 'audio:$index',
      kind: LanguageOptionKind.audible,
      displayName: nowPlayingTrackLabel(s) ?? audioWord(i + 1),
      languageTag: nowPlayingLanguageTag(s['Language']?.toString()),
      traits: [
        commentary
            ? LanguageOptionWire.traitAuxiliary
            : LanguageOptionWire.traitMainProgram,
      ],
      audioStreamIndex: index,
    );
    audio.add(option);
    if (s['IsDefault'] == true) audioDefault ??= option.identifier;
    if (index == currentAudioIndex) current.add(option.identifier);
  }
  if (audio.isNotEmpty) {
    groups.add(NowPlayingLanguageGroup(
      kind: LanguageOptionKind.audible,
      options: List.unmodifiable(audio),
      allowEmptySelection: false,
      defaultIdentifier: audioDefault,
    ));
  }

  final legible = <NowPlayingLanguageOption>[];
  for (var i = 0; i < subtitleStreams.length; i++) {
    final s = subtitleStreams[i];
    final index = _toInt(s['Index']);
    // A row without an index cannot be selected by the list either; it keeps
    // its row number so the rows after it still line up with the list's.
    if (index == null) continue;
    legible.add(NowPlayingLanguageOption(
      identifier: 'sub:$index',
      kind: LanguageOptionKind.legible,
      // A subtitle of no known language reads as the player's list reads
      // it ("Unknown language", track_menus.dart), when the host passes the
      // words.
      displayName: (unknownLanguageLabel != null &&
                  SubtitleLanguages.isUnknown(s)
              ? unknownLanguageLabel(s)
              : null) ??
          nowPlayingTrackLabel(s) ??
          subtitleWord(i + 1),
      languageTag: nowPlayingLanguageTag(s['Language']?.toString()),
      traits: [
        if (s['IsForced'] == true) LanguageOptionWire.traitForcedOnly,
        if (isSdhSubtitleStream(s)) ...[
          LanguageOptionWire.traitTranscribesDialog,
          LanguageOptionWire.traitDescribesMusicAndSound,
        ],
      ],
      subtitleRow: i + 1,
    ));
  }
  for (var i = 0; i < captions.length; i++) {
    final c = captions[i];
    legible.add(NowPlayingLanguageOption(
      identifier: 'cc:${c.id}',
      kind: LanguageOptionKind.legible,
      displayName: captionWord(c, i, captions.length),
      languageTag: nowPlayingLanguageTag(c.language),
      // Closed captions carry the dialogue and the sounds: what Apple's
      // "closed captioning" means, so Siri's phrase can find them.
      traits: const [
        LanguageOptionWire.traitTranscribesDialog,
        LanguageOptionWire.traitDescribesMusicAndSound,
      ],
      subtitleRow: subtitleStreams.length + i + 1,
    ));
  }
  if (legible.isNotEmpty) {
    groups.add(NowPlayingLanguageGroup(
      kind: LanguageOptionKind.legible,
      options: List.unmodifiable(legible),
      allowEmptySelection: true,
    ));
    if (subtitleRowOn > 0) {
      for (final o in legible) {
        if (o.subtitleRow == subtitleRowOn) {
          current.add(o.identifier);
          break;
        }
      }
    }
  }

  return NowPlayingLanguageOptions(
    groups: List.unmodifiable(groups),
    current: List.unmodifiable(current),
  );
}

/// Where a command lands in the player's own lists.
sealed class LanguageOptionTarget {
  const LanguageOptionTarget();

  String describe();
}

/// Row [row] of the Subtitles list; 0 is Off.
class SubtitleRowTarget extends LanguageOptionTarget {
  const SubtitleRowTarget(this.row);
  final int row;

  @override
  String describe() => 'subtitleRow=$row';

  @override
  bool operator ==(Object other) =>
      other is SubtitleRowTarget && other.row == row;

  @override
  int get hashCode => row.hashCode;
}

/// The audio track with the server's stream `Index` [streamIndex].
class AudioStreamTarget extends LanguageOptionTarget {
  const AudioStreamTarget(this.streamIndex);
  final int streamIndex;

  @override
  String describe() => 'audioIndex=$streamIndex';

  @override
  bool operator ==(Object other) =>
      other is AudioStreamTarget && other.streamIndex == streamIndex;

  @override
  int get hashCode => streamIndex.hashCode;
}

/// Nothing to do, and why (for the probe line).
class NoLanguageTarget extends LanguageOptionTarget {
  const NoLanguageTarget(this.reason);
  final String reason;

  @override
  String describe() => 'none reason=$reason';

  @override
  bool operator ==(Object other) =>
      other is NoLanguageTarget && other.reason == reason;

  @override
  int get hashCode => reason.hashCode;
}

/// What [command] asks of the player, against the [options] it published.
///
/// Enable:
///  * one of ours by identifier: that track. An identifier of ours that is no
///    longer offered (the channel changed under the phone) does nothing.
///  * otherwise (Automatic, or an option the system made up): the first
///    choice in the list with the asked-for language, preferring closed
///    captions when the ask carries their characteristics; with no language,
///    the first choice after Off, which is what the Subtitles on or off
///    button turns on. A language nothing matches does nothing: "Turn on
///    French subtitles" must not put up English ones.
///  * the track already on: nothing.
/// Disable: subtitles go Off when the one asked about (or any, for an ask
/// with no identifier) is on. Audio cannot be turned off.
LanguageOptionTarget resolveLanguageOption(
  LanguageOptionCommand command,
  NowPlayingLanguageOptions options,
) {
  final kind = command.kind;
  final group = options.group(kind);
  if (group == null || group.options.isEmpty) {
    return NoLanguageTarget(
      kind == LanguageOptionKind.legible ? 'no-subtitles' : 'no-audio-list',
    );
  }
  final on = options.currentOf(kind);
  final id = command.identifier;
  final ours = id != null && _isOurIdentifier(id);

  if (!command.enable) {
    if (kind == LanguageOptionKind.audible) {
      return const NoLanguageTarget('audio-stays-on');
    }
    if (on == null) return const NoLanguageTarget('already-off');
    if (ours && id != on.identifier) return const NoLanguageTarget('not-on');
    return const SubtitleRowTarget(0);
  }

  NowPlayingLanguageOption? chosen;
  if (ours) {
    final match = options.byIdentifier(id);
    if (match == null || match.kind != kind) {
      return const NoLanguageTarget('stale');
    }
    chosen = match;
  } else {
    var candidates = group.options;
    final asked = _tagKey(command.languageTag);
    if (asked.isNotEmpty) {
      candidates = [
        for (final o in candidates)
          if (_tagKey(o.languageTag) == asked) o,
      ];
      if (candidates.isEmpty) return const NoLanguageTarget('no-match');
    }
    final wantsCaptions = command.traits
        .contains(LanguageOptionWire.traitDescribesMusicAndSound);
    if (wantsCaptions) {
      for (final o in candidates) {
        if (o.traits.contains(LanguageOptionWire.traitDescribesMusicAndSound)) {
          chosen = o;
          break;
        }
      }
    }
    chosen ??= candidates.first;
  }

  if (on != null && on.identifier == chosen.identifier) {
    return const NoLanguageTarget('already-on');
  }
  if (kind == LanguageOptionKind.audible) {
    final index = chosen.audioStreamIndex;
    return index == null
        ? const NoLanguageTarget('no-index')
        : AudioStreamTarget(index);
  }
  final row = chosen.subtitleRow;
  return row == null ? const NoLanguageTarget('no-row') : SubtitleRowTarget(row);
}

/// The skip lengths the system's skip commands are labelled with, as the
/// `nowPlaying` card fields: the ones both hosts actually skip by (Left and
/// Right over clean video, Back 10 s and Forward 10 s, a remote's skip
/// buttons). the owner: forward ten seconds; back is the app's own, also ten.
/// The native side used to take these only from the full-screen player
/// screen, which the film host and the live host never present, and the
/// native live screen sent 0, which the system was then told was 1 second.
///
/// Since 2026-11-21 the Apple TV's skips follow Skip Back and Skip Forward
/// Length (lib/playback/transport_skip.dart), so the card says those.
Map<String, Object?> nowPlayingSkipFields([UserPreferences? prefs]) =>
    <String, Object?>{
      LanguageOptionWire.skipForwardSeconds:
          transportSkipForward(prefs).inSeconds,
      LanguageOptionWire.skipBackSeconds: transportSkipBack(prefs).inSeconds,
    };

/// A track's language as a short BCP 47 tag: `en` for `eng` or `en-US`,
/// `fr` for Jellyfin's `fre`. Null for nothing, `und` and `none`.
String? nowPlayingLanguageTag(String? raw) {
  final base = normalizeLanguage(raw);
  if (base.isEmpty || base == 'und' || base == 'none') return null;
  if (base.length == 2) return base;
  return _iso3To1[base] ?? base;
}

// ---------------------------------------------------------------------------

bool _isOurIdentifier(String id) =>
    id.startsWith('audio:') || id.startsWith('sub:') || id.startsWith('cc:');

/// A comparable key for a language tag: `en`, `eng` and `en-GB` all agree.
String _tagKey(String? tag) {
  final base = normalizeLanguage(tag);
  if (base.isEmpty || base == 'und' || base == 'none' || base == 'auto') {
    return '';
  }
  final short = base.length == 2 ? base : (_iso3To1[base] ?? base);
  return short;
}

/// ISO 639-2 to 639-1, with the bibliographic codes Jellyfin writes (`fre`,
/// `ger`) as well as the terminological ones the table holds (`fra`, `deu`).
final Map<String, String> _iso3To1 = () {
  final map = <String, String>{
    for (final e in kIso6391To6392.entries) e.value: e.key,
  };
  const bibliographic = <String, String>{
    'alb': 'sq',
    'arm': 'hy',
    'baq': 'eu',
    'bur': 'my',
    'chi': 'zh',
    'cze': 'cs',
    'dut': 'nl',
    'fre': 'fr',
    'geo': 'ka',
    'ger': 'de',
    'gre': 'el',
    'ice': 'is',
    'mac': 'mk',
    'mao': 'mi',
    'may': 'ms',
    'per': 'fa',
    'rum': 'ro',
    'slo': 'sk',
    'tib': 'bo',
    'wel': 'cy',
  };
  for (final e in bibliographic.entries) {
    map.putIfAbsent(e.key, () => e.value);
  }
  return map;
}();

String? _text(Object? value) {
  final s = value?.toString().trim();
  return s == null || s.isEmpty ? null : s;
}

int? _toInt(Object? value) => switch (value) {
      final int v => v,
      final num v => v.toInt(),
      final String v => int.tryParse(v),
      _ => null,
    };

String _audioWord(int position) => 'Audio $position';
String _subtitleWord(int position) => 'Subtitle $position';
String _captionWord(EmbeddedCaptionTrack track, int position, int total) =>
    embeddedCaptionRowLabel(
      track,
      position: position,
      total: total,
      subtitlesWord: 'Subtitles',
    );
