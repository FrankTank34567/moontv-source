/// The soundtracks of a live channel, as the player itself found them.
///
/// WHY NOT THE SERVER'S LIST. On live television the server's `MediaStreams`
/// is not the stream's: measured 2026-10-04 on every antenna channel opened
/// that night, Jellyfin's probe of the live stream lists one audio stream with
/// no language, even for KAAA N.1 and KDDD-HD N.1, whose multiplexes carry an
/// English 5.1 main and a Spanish 2.0 service. The player reads the whole
/// programme map, so its list is the true one, and it arrives with the
/// `tracksChanged` event the captions already ride on.
///
/// The words a viewer reads are built by [liveAudioTrackLabels] from the
/// language and the service flags, never from a codec (rule 13), through the
/// same helper the film host's Audio list uses, so a Spanish SAP reads
/// "Spanish, Stereo" and a described-video service "English, describes the
/// picture" on both.
library;

import '../l10n/app_localizations.dart';
import '../preference/user_preferences.dart';
import '../util/language_matching.dart';
import '../util/spoken_track_labels.dart';

/// Payload key a live start carries when the household chose a soundtrack
/// language for this channel before (`PlaybackManager.livePayloadExtras`);
/// `AppleTvBackend.play` hands it to the engine as the language to open with.
const String liveAudioLanguagePayloadKey = 'liveAudioLanguage';

class LiveAudioTrack {
  const LiveAudioTrack({
    required this.id,
    this.language,
    this.channels = 0,
    this.isDefault = false,
    this.hearingImpaired = false,
    this.visualImpaired = false,
    this.commentary = false,
    this.hasCentre = false,
  });

  /// The player's own number for the track (1 is its first), which
  /// `AppleTvBackend.setAudioTrack` takes. Meaningful only for the stream it
  /// came from: a channel change starts a new list.
  final int id;

  /// ISO 639 code as the broadcaster declared it (`eng`, `spa`); null when the
  /// service carries no language descriptor, which real multiplexes do send
  /// (KDDD-L N.5's second service, 2026-10-04).
  final String? language;

  /// 2 for stereo, 6 for 5.1; 0 when unknown.
  final int channels;

  final bool isDefault;

  /// ATSC audio_type 2 / 3 and the commentary disposition: the associated
  /// services a viewer picks for what they are rather than by language.
  final bool hearingImpaired;
  final bool visualImpaired;
  final bool commentary;

  /// The track has a centre speaker the player can route on its own (5.1,
  /// 7.1; never stereo), as the player says (`hasCentre`). The Sound row is
  /// offered only then (lib/playback/live_sound.dart). False from an older
  /// native build that does not say.
  final bool hasCentre;

  /// Reads the player's `audioTracks` list off the `tracksChanged` event. A
  /// row without a usable id is dropped rather than offered as a choice that
  /// cannot be made.
  static List<LiveAudioTrack> listFromWire(dynamic value) {
    if (value is! List) return const [];
    final tracks = <LiveAudioTrack>[];
    for (final entry in value) {
      if (entry is! Map) continue;
      final id = entry['id'];
      if (id is! int || id <= 0) continue;
      final language = entry['language']?.toString().trim().toLowerCase();
      final channels = entry['channels'];
      tracks.add(
        LiveAudioTrack(
          id: id,
          language: language == null || language.isEmpty || language == 'und'
              ? null
              : language,
          channels: channels is int ? channels : 0,
          isDefault: entry['isDefault'] == true,
          hearingImpaired: entry['hearingImpaired'] == true,
          visualImpaired: entry['visualImpaired'] == true,
          commentary: entry['commentary'] == true,
          hasCentre: entry['hasCentre'] == true,
        ),
      );
    }
    return List.unmodifiable(tracks);
  }

  /// The track as a server-style stream map, so the film host's label and
  /// Now Playing helpers (which read `Index`, `Language`, `Channels` and the
  /// service flags) can be used unchanged. `Index` is the player's id.
  Map<String, dynamic> asStream() => <String, dynamic>{
        'Index': id,
        'Type': 'Audio',
        if (language != null) 'Language': language,
        if (channels > 0) 'Channels': channels,
        'IsDefault': isDefault,
        'IsCommentary': commentary,
        'IsAudioDescription': visualImpaired,
        'IsHearingImpaired': hearingImpaired,
      };

  @override
  bool operator ==(Object other) =>
      other is LiveAudioTrack &&
      other.id == id &&
      other.language == language &&
      other.channels == channels &&
      other.isDefault == isDefault &&
      other.hearingImpaired == hearingImpaired &&
      other.visualImpaired == visualImpaired &&
      other.commentary == commentary &&
      other.hasCentre == hasCentre;

  @override
  int get hashCode => Object.hash(
      id, language, channels, isDefault, hearingImpaired, visualImpaired,
      commentary, hasCentre);

  @override
  String toString() => 'LiveAudioTrack($id ${language ?? 'und'} ${channels}ch'
      '${visualImpaired ? ' dv' : ''}${hearingImpaired ? ' hi' : ''}'
      '${commentary ? ' comm' : ''})';
}

/// Every row of a live channel's Audio list, in the player's order, in the
/// words the film host uses ("English, 5.1", "Spanish, Stereo", "English,
/// describes the picture"), with any two rows that would read the same told
/// apart.
List<String> liveAudioTrackLabels(
  List<LiveAudioTrack> tracks,
  AppLocalizations l10n,
) =>
    spokenAudioTrackLabels([for (final t in tracks) t.asStream()], l10n);

/// What is remembered for a channel once the viewer picks a soundtrack on it.
///
/// A language when the track has one (`spa`): the next tune of the channel
/// opens straight on that language, whatever number the broadcaster gives it
/// that day. The player's own number (`track:2`) only for a service with no
/// language, which is all there is to remember about it; it is put back once
/// the new stream's list arrives. Nothing when the choice is the household's
/// own language, so clearing a change needs no separate "forget".
class LiveChannelAudioChoice {
  const LiveChannelAudioChoice._(this.language, this.trackId);

  /// `spa`, or null for a track without a language.
  final String? language;

  /// The player's number, only when [language] is null.
  final int? trackId;

  static const String _trackPrefix = 'track:';

  /// The choice to remember for picking [track]; null when it is the
  /// household's language ([householdLanguage], ISO 639 or `auto`), which is
  /// what the player opens with anyway.
  static LiveChannelAudioChoice? forTrack(
    LiveAudioTrack track, {
    required String householdLanguage,
  }) {
    final language = track.language;
    if (language == null) return LiveChannelAudioChoice._(null, track.id);
    if (languagesMatch(language, householdLanguage)) return null;
    return LiveChannelAudioChoice._(language, null);
  }

  /// The stored spelling: `spa` or `track:2`.
  String toRawString() => language ?? '$_trackPrefix$trackId';

  /// Reads a stored spelling; null for nothing stored or nonsense.
  static LiveChannelAudioChoice? fromRawString(String? raw) {
    final value = raw?.trim().toLowerCase() ?? '';
    if (value.isEmpty) return null;
    if (value.startsWith(_trackPrefix)) {
      final id = int.tryParse(value.substring(_trackPrefix.length));
      return id == null || id <= 0 ? null : LiveChannelAudioChoice._(null, id);
    }
    return LiveChannelAudioChoice._(value, null);
  }

  /// The row of [tracks] this choice names, or null when the new stream has
  /// no such track (a language gone from the multiplex, a number past the
  /// end). A language choice is matched by language, so the player, which
  /// opened on it already, and this agree.
  LiveAudioTrack? resolve(List<LiveAudioTrack> tracks) {
    final language = this.language;
    if (language != null) {
      for (final t in tracks) {
        if (t.language != null && languagesMatch(t.language!, language)) {
          return t;
        }
      }
      return null;
    }
    for (final t in tracks) {
      if (t.id == trackId) return t;
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is LiveChannelAudioChoice &&
      other.language == language &&
      other.trackId == trackId;

  @override
  int get hashCode => Object.hash(language, trackId);

  @override
  String toString() => 'LiveChannelAudioChoice(${toRawString()})';
}

/// What a live start of the channel [raw] (a guide item, `Id` and all) adds
/// to the player payload for its remembered soundtrack: the language under
/// [liveAudioLanguagePayloadKey], or nothing when none was chosen or the
/// choice names a service with no language (that one is put back by the live
/// host once the stream's list arrives). `PlaybackManager.livePayloadExtras`.
Map<String, Object?> liveAudioLanguageExtrasFor(
  Map<String, dynamic> raw,
  UserPreferences prefs,
) {
  final id = raw['Id']?.toString() ?? '';
  if (id.isEmpty) return const <String, Object?>{};
  final choice = LiveChannelAudioChoice.fromRawString(
    prefs.getLiveChannelAudioChoice(id),
  );
  final language = choice?.language;
  if (language == null) return const <String, Object?>{};
  return <String, Object?>{liveAudioLanguagePayloadKey: language};
}

/// `eng` and `en` and `English` name the same language; `auto` and empty
/// match nothing, so a household with no preference never has its choice
/// swallowed as "the default".
bool languagesMatch(String a, String b) {
  final x = normalizeLanguage(a);
  final y = normalizeLanguage(b);
  if (x.isEmpty || y.isEmpty || x == 'auto' || y == 'auto') return false;
  return toIso3Language(x) == toIso3Language(y);
}
