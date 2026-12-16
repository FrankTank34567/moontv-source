import 'package:flutter/foundation.dart';
import 'package:playback_core/playback_core.dart';

import '../preference/preference_constants.dart';
import '../util/language_matching.dart';
import '../util/subtitle_track_logic.dart';

/// Subtitles for the stretch the viewer just skipped back over.
///
/// the owner, 2026-09-24, after the tvOS 27 release notes: Apple TV's own player
/// has "Show on Skip Back", and there is no tvOS API for a third-party app to
/// read that setting (the adoption plan, faa106786), so the app offers its
/// own switch: Settings, Subtitles, "Show subtitles after skipping back",
/// on by default ([UserPreferences.subtitlesOnSkipBack]).
///
/// What counts as a skip back: Back 10 on the control row, the remote's skip
/// back, and Left over the picture (all ten seconds). Not a scrub, not a
/// rewind scan, not Start over: those are moving to somewhere else, not
/// asking to hear something again.
///
/// The rule, in [skippedBack] and [position]: when a skip back is made with
/// subtitles off and the item has some, they come on for the replayed
/// stretch (up to where the viewer was when they pressed) plus [margin], and
/// then go off again by themselves. Nothing happens when subtitles are
/// already on or there are none. A second skip back while they are showing
/// runs to the furthest point either was made from. The viewer choosing
/// subtitles themselves meanwhile ([viewerChose]) ends it, and whatever
/// they chose stays.
///
/// Positions are on whatever axis the host keeps stable for the item (the
/// film's own position; on live television the ring or the recording's
/// axis), so a figure here is only ever compared with another from the same
/// host.
class SkipBackSubtitles {
  /// The line being spoken when the viewer pressed is the one they missed,
  /// and it began before the press and is replayed; this lets it finish.
  /// Five seconds covers most of a subtitle cue's length (a cue is usually
  /// on screen for one to seven seconds, and the longest are split).
  static const Duration margin = Duration(seconds: 5);

  Duration? _until;

  /// True while subtitles are on because of a skip back.
  bool get isShowing => _until != null;

  /// Where they go off again, or null.
  Duration? get until => _until;

  /// A skip back made from [from]. Answers [SkipBackSubtitleAction.turnOn]
  /// when subtitles should come on now; the host does it.
  SkipBackSubtitleAction skippedBack({
    required Duration from,
    required bool enabled,
    required bool subtitlesOn,
    required bool hasSubtitles,
  }) {
    final until = _until;
    if (until != null) {
      final next = from + margin;
      if (next > until) _until = next;
      return SkipBackSubtitleAction.none;
    }
    if (!enabled || subtitlesOn || !hasSubtitles) {
      return SkipBackSubtitleAction.none;
    }
    _until = from + margin;
    return SkipBackSubtitleAction.turnOn;
  }

  /// A position tick. Answers [SkipBackSubtitleAction.turnOff] once, when the
  /// replayed stretch and its margin have played.
  SkipBackSubtitleAction position(Duration at) {
    final until = _until;
    if (until == null || at < until) return SkipBackSubtitleAction.none;
    _until = null;
    return SkipBackSubtitleAction.turnOff;
  }

  /// The viewer chose subtitles (on, off, another track) while these were
  /// showing: theirs stands, and nothing is turned off later.
  void viewerChose() => _until = null;

  /// The item or channel changed, or turning them on failed. Answers
  /// whether they were showing, so the host can drop what it holds for them.
  bool cancel() {
    final was = _until != null;
    _until = null;
    return was;
  }
}

enum SkipBackSubtitleAction { none, turnOn, turnOff }

/// Which subtitles a skip back turns on: a track the server listed, or
/// captions found inside the picture.
@immutable
class SkipBackSubtitleChoice {
  const SkipBackSubtitleChoice.stream(int this.streamIndex) : captionId = null;
  const SkipBackSubtitleChoice.caption(int this.captionId)
      : streamIndex = null;

  /// The server's stream `Index`, or null for captions.
  final int? streamIndex;

  /// The player's own id for captions in the picture, or null for a stream.
  final int? captionId;

  @override
  String toString() => streamIndex != null
      ? 'stream $streamIndex'
      : 'captions $captionId';
}

/// The best language match, the way the app picks subtitles when an item
/// starts with them always on ([computeEffectiveSubtitleIndex] in
/// [SubtitleMode.always], the viewer's default and fallback languages, SDH
/// preference and direct-play settings), among the server's tracks the
/// player can switch to where it stands ([canSwitchInPlace]); failing those,
/// captions in the picture in the viewer's language, else the first.
///
/// [canSwitchInPlace] keeps out any track whose selection would restart the
/// stream (a picture subtitle the player cannot draw, or anything on a
/// session the server is converting): a ten-second replay must never cost a
/// re-open.
///
/// Null when there is nothing to turn on.
SkipBackSubtitleChoice? skipBackSubtitleChoice({
  required List<Map<String, dynamic>> streams,
  required List<EmbeddedCaptionTrack> captions,
  required bool Function(Map<String, dynamic> stream) canSwitchInPlace,
  required String preferredLanguage,
  required String fallbackLanguage,
  required bool preferSdh,
  required bool pgsDirectPlay,
  required bool assDirectPlay,
}) {
  final usable = streams
      .where((s) => s['Index'] is int && canSwitchInPlace(s))
      .toList(growable: false);
  if (usable.isNotEmpty) {
    final index = computeEffectiveSubtitleIndex(
      subtitleStreams: usable,
      selectedSubtitleIndex: null,
      activePlaybackSubtitleIndex: null,
      subtitleMode: SubtitleMode.always,
      preferredLanguage: preferredLanguage,
      fallbackLanguage: fallbackLanguage,
      preferSdh: preferSdh,
      pgsDirectPlay: pgsDirectPlay,
      assDirectPlay: assDirectPlay,
      preferredAudioLanguage: '',
      activeAudioLanguage: null,
    );
    if (index != null && index >= 0) {
      return SkipBackSubtitleChoice.stream(index);
    }
  }
  if (captions.isEmpty) return null;
  bool matches(EmbeddedCaptionTrack track, String language) {
    final target = normalizeLanguage(language);
    if (target.isEmpty || target == 'none') return false;
    return languageMatchesPreferred(
      track.language,
      target,
      toIso3Language(target),
    );
  }

  for (final language in [preferredLanguage, fallbackLanguage]) {
    for (final track in captions) {
      if (matches(track, language)) {
        return SkipBackSubtitleChoice.caption(track.id);
      }
    }
  }
  return SkipBackSubtitleChoice.caption(captions.first.id);
}

/// A subtitle drawn as pictures rather than text (Blu-ray, DVD and broadcast
/// bitmap formats), which some players cannot draw in place.
bool isBitmapSubtitleCodec(String? codec) {
  final c = codec?.trim().toLowerCase() ?? '';
  return const {
    'pgs',
    'pgssub',
    'hdmv_pgs_subtitle',
    'dvdsub',
    'vobsub',
    'dvd_subtitle',
    'dvbsub',
    'dvb_subtitle',
    'xsub',
  }.contains(c);
}
