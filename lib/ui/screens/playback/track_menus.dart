/// The Subtitles and Audio lists as the Apple TV draws them, in one place,
/// so the television's drawer and the iPhone and iPad players offer the same
/// rows in the same order with the same words and mark the same row on.
///
/// the owner, 2026-11-01: "find a way to mirror the Apple TV playback controls,
/// there's no way to control audio or subtitles on the iPhone". Until then
/// each player built its own list: the TV hosts one way (plain names, Off
/// first, the captions found inside the picture last), the phone another
/// (numbered rows, the codec and "Embedded" under each, which is machinery a
/// viewer never asked for). These builders are the TV's code, moved here
/// unchanged; the TV hosts and the phone players both call them. What a row
/// DOES stays with each host (the hosts own their caption bookkeeping), but
/// what a row IS comes from here only: [SubtitleMenu.targetOf] and
/// [LiveAudioMenu.trackAt] say which stream, caption or soundtrack a chosen
/// row names.
///
/// Pure: no widgets, no player. The words come in as [AppLocalizations].
library;

import 'package:playback_core/playback_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../playback/live_audio_track.dart';
import '../../../playback/live_sound.dart';
import '../../../util/subtitle_language_filter.dart';
import '../../../util/subtitle_track_logic.dart';
import '../../widgets/track_selector_dialog.dart';

/// The Subtitles list: Off, then the tracks the server listed with the item
/// (internal first, external last, [sortedSubtitleStreams]), then whatever
/// the player found inside the picture, which is all a broadcast recording or
/// a live channel ever has. The captions come last because they arrive part
/// way through playback and must not renumber rows the viewer has already
/// been choosing from.
class SubtitleMenu {
  SubtitleMenu._({
    required this.streams,
    required this.captions,
    required this.options,
    required this.selectedRow,
  });

  /// Builds the list. [subtitleStreams] are the item's `Subtitle` streams in
  /// any order; [currentStreamIndex] is the server stream playing (null or
  /// negative for none); [captionTrackId] the caption the host put on, and
  /// [captionApplied] whether it is on now.
  factory SubtitleMenu.build(
    AppLocalizations l10n, {
    required List<Map<String, dynamic>> subtitleStreams,
    required List<EmbeddedCaptionTrack> captions,
    required int? currentStreamIndex,
    required int? captionTrackId,
    required bool captionApplied,
  }) {
    // One row for one set of captions (SUBTITLES 6.2): when the player found
    // the captions inside the picture, the server's "(CC)" sidecar of the
    // same words is not offered beside them, unless it is the one on now.
    // Only the languages chosen in Settings, and subtitles of no known
    // language, are offered; the one on now always is
    // (subtitle_language_filter.dart).
    final streams = sortedSubtitleStreams([
      for (final s in visibleSubtitleStreams(
        subtitleStreams,
        keepIndex: currentStreamIndex,
      ))
        if (captions.isEmpty ||
            !isCaptionSidecarStream(s) ||
            (currentStreamIndex != null &&
                currentStreamIndex >= 0 &&
                s['Index'] == currentStreamIndex))
          s,
    ]);
    final options = <TrackOption>[
      TrackOption(label: l10n.off),
      for (final s in streams)
        TrackOption(
          label: SubtitleLanguages.isUnknown(s)
              ? unknownLanguageSubtitleLabel(s, l10n)
              : (s['DisplayTitle'] as String?) ??
                  (s['Title'] as String?) ??
                  (s['Language'] as String?) ??
                  l10n.streamTypeFallback('Subtitle', streams.indexOf(s) + 1),
        ),
      for (var i = 0; i < captions.length; i++)
        TrackOption(
          label: embeddedCaptionRowLabel(
            captions[i],
            position: i,
            total: captions.length,
            subtitlesWord: l10n.subtitles,
          ),
        ),
    ];
    return SubtitleMenu._(
      streams: streams,
      captions: captions,
      options: options,
      selectedRow: subtitleRowOn(
        streams: streams,
        captions: captions,
        currentStreamIndex: currentStreamIndex,
        captionTrackId: captionTrackId,
        captionApplied: captionApplied,
      ),
    );
  }

  /// The row of the list that is on now: 0 is Off. [streams] are already in
  /// the list's order ([sortedSubtitleStreams]).
  static int subtitleRowOn({
    required List<Map<String, dynamic>> streams,
    required List<EmbeddedCaptionTrack> captions,
    required int? currentStreamIndex,
    required int? captionTrackId,
    required bool captionApplied,
  }) {
    final selectedStream = currentStreamIndex == null || currentStreamIndex < 0
        ? -1
        : streams.indexWhere((s) => s['Index'] == currentStreamIndex);
    final selectedCaption = captions.indexWhere(
      (track) => track.id == captionTrackId,
    );
    return subtitleMenuSelectedRow(
      streamPosition: selectedStream,
      captionPosition: captionApplied ? selectedCaption : -1,
      streamCount: streams.length,
    );
  }

  /// The server's subtitle streams, in the list's order.
  final List<Map<String, dynamic>> streams;

  /// The captions found inside the picture, in the player's order.
  final List<EmbeddedCaptionTrack> captions;

  /// The rows, Off first.
  final List<TrackOption> options;

  /// The row on now; 0 is Off.
  final int selectedRow;

  /// Whether anything is on.
  bool get isOn => selectedRow > 0;

  /// How many rows there are after Off.
  int get choices => streams.length + captions.length;

  /// Where row [row] points: a stream, a caption, or neither (Off).
  ({int? streamPosition, int? captionPosition}) targetOf(int row) =>
      subtitleMenuRowTarget(
        row: row,
        streamCount: streams.length,
        captionCount: captions.length,
      );

  /// The server's own number for the stream row [row] names, or null when
  /// the row is not a stream row (Off, a caption) or the stream has none.
  int? streamIndexAt(int row) {
    final position = targetOf(row).streamPosition;
    if (position == null) return null;
    return streams[position]['Index'] as int?;
  }

  /// The caption row [row] names, or null.
  EmbeddedCaptionTrack? captionAt(int row) {
    final position = targetOf(row).captionPosition;
    return position == null ? null : captions[position];
  }
}

/// The row of a subtitle whose language is not known: "Unknown language",
/// or the stream's own title with that after it when it has one ("Signs,
/// unknown language"). The server's display title for such a stream is a
/// code and a format ("Und - SUBRIP"), which says nothing a viewer can use.
String unknownLanguageSubtitleLabel(
  Map<String, dynamic> stream,
  AppLocalizations l10n,
) {
  final title = (stream['Title'] as String?)?.trim() ?? '';
  return title.isEmpty
      ? l10n.subtitlesLanguageUnknown
      : l10n.subtitlesLanguageUnknownNamed(title);
}

/// A film's or an episode's Audio list, from the tracks the server listed
/// with the item: the server's own display title, a language name when it
/// has none, never the codec (rule 13).
class ServerAudioMenu {
  ServerAudioMenu._({
    required this.streams,
    required this.options,
    required this.selectedIndex,
  });

  /// Builds the list from every stream of the item ([allStreams], any type)
  /// and the server stream playing ([currentIndex]).
  factory ServerAudioMenu.build(
    AppLocalizations l10n, {
    required List<Map<String, dynamic>> allStreams,
    required int? currentIndex,
  }) {
    final optionStreams = allStreams.where((s) => s['Type'] == 'Audio').toList();
    final options = [
      for (final s in optionStreams)
        TrackOption(
          label: (s['DisplayTitle'] as String?) ??
              (s['Title'] as String?) ??
              (s['Language'] as String?) ??
              l10n.streamTypeFallback('Audio', optionStreams.indexOf(s) + 1),
        ),
    ];
    final idx = optionStreams.indexWhere((s) => s['Index'] == currentIndex);
    return ServerAudioMenu._(
      streams: optionStreams,
      options: options,
      selectedIndex: idx >= 0 ? idx : null,
    );
  }

  /// The item's audio streams, in the server's order.
  final List<Map<String, dynamic>> streams;

  final List<TrackOption> options;

  /// The row playing now, or null when the player has not said.
  final int? selectedIndex;

  /// Whether there is a choice to make: two tracks or more.
  bool get hasChoice => streams.length > 1;

  /// The server's number for row [row], or null.
  int? streamIndexAt(int row) {
    if (row < 0 || row >= streams.length) return null;
    return streams[row]['Index'] as int?;
  }
}

/// A live channel's Audio list: every soundtrack the player found in the
/// stream, in the film host's words ("English, 5.1", "Spanish, Stereo",
/// "English, describes the picture"; [liveAudioTrackLabels], which tells two
/// rows that would read the same apart), the one playing marked, and the
/// Sound row under them when the soundtrack playing has a centre speaker.
///
/// The server's list is not used on live television: it lists one track with
/// no language for a multiplex that carries an English 5.1 main and a
/// Spanish service (lib/playback/live_audio_track.dart).
class LiveAudioMenu {
  LiveAudioMenu._({
    required this.tracks,
    required this.options,
    required this.selectedIndex,
    required this.hasSoundRow,
  });

  /// Builds the list. [sound] is the channel's Sound session when the Sound
  /// row is offered ([liveSoundRowOffered]), null otherwise.
  factory LiveAudioMenu.build(
    AppLocalizations l10n, {
    required List<LiveAudioTrack> tracks,
    required int? playingTrackId,
    required LiveSoundSession? sound,
  }) {
    final labels = liveAudioTrackLabels(tracks, l10n);
    final on = tracks.indexWhere((t) => t.id == playingTrackId);
    return LiveAudioMenu._(
      tracks: tracks,
      options: [
        for (final label in labels) TrackOption(label: label),
        // The Sound row, under the soundtracks, saying what plays now.
        if (sound != null)
          TrackOption(
            label: LiveSoundWords.sound,
            subtitle: LiveSoundWords.current(
              sound.choice ?? LiveSoundChoice.automatic,
              sound.mode,
            ),
          ),
      ],
      selectedIndex: on >= 0 ? on : null,
      hasSoundRow: sound != null,
    );
  }

  final List<LiveAudioTrack> tracks;
  final List<TrackOption> options;

  /// The soundtrack playing, or null when the player has not said.
  final int? selectedIndex;

  /// Whether the last row is the Sound row.
  final bool hasSoundRow;

  /// One soundtrack is no soundtrack choice: the control is there for the
  /// Sound row alone, and opens the Sound list directly.
  bool get opensSoundDirectly => tracks.length < 2;

  /// Whether [row] is the Sound row.
  bool isSoundRow(int row) => hasSoundRow && row == tracks.length;

  /// The soundtrack row [row] names, or null (the Sound row, past the end).
  LiveAudioTrack? trackAt(int row) =>
      row >= 0 && row < tracks.length ? tracks[row] : null;
}
