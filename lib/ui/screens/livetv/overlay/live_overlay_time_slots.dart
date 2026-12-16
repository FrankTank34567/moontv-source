import 'package:flutter/widgets.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../preference/preference_constants.dart';
import '../../../../util/clock_format.dart';
import '../../../../util/playback_time_label.dart';

/// The six configurable positions around a progress bar, as the viewer set
/// them in Settings -> Playback & SyncPlay -> Video Playback -> "Progress Bar
/// Time".
///
/// The Apple TV overlay used to ignore that section completely and hardcode
/// every time figure into one string on the right of the bar. Six preferences
/// deciding where the time text sits, and one screen that does not read them,
/// is the same mismatch the owner has been reporting all day: the Apple TV
/// screens not behaving like the rest of the app.
///
/// A null [LiveOverlayTimeSlots] on the overlay means the host has not
/// configured the section, and no slot rows are drawn at all. That is what
/// every host did before this existed, and it keeps the bar exactly as it was
/// for anything that has not opted in.
@immutable
class LiveOverlayTimeSlots {
  const LiveOverlayTimeSlots({
    this.aboveLeft = PlaybackTimeSlot.none,
    this.aboveCenter = PlaybackTimeSlot.none,
    this.aboveRight = PlaybackTimeSlot.none,
    this.belowLeft = PlaybackTimeSlot.none,
    this.belowCenter = PlaybackTimeSlot.none,
    this.belowRight = PlaybackTimeSlot.none,
  });

  final PlaybackTimeSlot aboveLeft;
  final PlaybackTimeSlot aboveCenter;
  final PlaybackTimeSlot aboveRight;
  final PlaybackTimeSlot belowLeft;
  final PlaybackTimeSlot belowCenter;
  final PlaybackTimeSlot belowRight;

  List<PlaybackTimeSlot> get above => [aboveLeft, aboveCenter, aboveRight];
  List<PlaybackTimeSlot> get below => [belowLeft, belowCenter, belowRight];
  List<PlaybackTimeSlot> get all => [...above, ...below];

  /// True when every slot is [PlaybackTimeSlot.none]: the viewer has asked
  /// for no time text, and the bar draws none.
  bool get isEmpty => all.every((s) => s == PlaybackTimeSlot.none);

  bool contains(PlaybackTimeSlot slot) => all.contains(slot);

  @override
  bool operator ==(Object other) =>
      other is LiveOverlayTimeSlots &&
      other.aboveLeft == aboveLeft &&
      other.aboveCenter == aboveCenter &&
      other.aboveRight == aboveRight &&
      other.belowLeft == belowLeft &&
      other.belowCenter == belowCenter &&
      other.belowRight == belowRight;

  @override
  int get hashCode => Object.hash(
      aboveLeft, aboveCenter, aboveRight, belowLeft, belowCenter, belowRight);
}

/// Which of the three bars the overlay is drawing. Each one means something
/// different by "how long is it", so each one answers the slots differently.
enum LiveTimelineShape {
  /// An in-progress recording, from where it started to the live edge. It is
  /// still being written, so it has no final length.
  recording,

  /// A file with a known runtime: a film, an episode, a finished recording.
  library,

  /// A live programme, drawn against its airing window.
  liveProgram,
}

/// Everything the six slots can be answered from, for whichever bar is up.
@immutable
class LiveTimelineTimeFacts {
  const LiveTimelineTimeFacts({
    required this.shape,
    required this.position,
    this.total,
    this.endsAtLocal,
  });

  final LiveTimelineShape shape;

  /// How far into the bar's span the figure of interest is. For a live
  /// programme that is now, not the playhead: "how much of this show is
  /// left" is a question about the broadcast, and spec §4.2 row 1 takes
  /// "N min left" from `EndDate - now`. Where the *picture* is has its own
  /// mark on the bar.
  final Duration position;

  /// The span's full length, or null when it has none yet.
  final Duration? total;

  /// When the thing on screen ends, as a scheduled fact rather than a sum.
  /// Live television knows this from the guide; a file does not, and its
  /// finish time is computed from what is left to play.
  final DateTime? endsAtLocal;
}

/// One slot's text, or an empty string when the slot cannot be answered
/// truthfully for this bar.
///
/// The refusals are deliberate and are listed on [LiveTimelineShape
/// .recording]: an in-progress recording has no total, no remaining and no
/// end, because it has not finished. Rendering a total for it would claim it
/// had. The recording bar's own test already bans a total and a remaining on
/// it (Design Principles §5, the four-dot status vocabulary: no finished
/// state, no spoilers).
String formatLiveOverlayTimeSlot(
  BuildContext context, {
  required PlaybackTimeSlot slot,
  required LiveTimelineTimeFacts facts,
  required bool use24Hour,
}) {
  if (slot == PlaybackTimeSlot.none) return '';

  final total = facts.total;

  switch (slot) {
    case PlaybackTimeSlot.none:
      return '';

    case PlaybackTimeSlot.elapsed:
      // Meaningful for all three: how far into this thing we are.
      return formatPlaybackDuration(facts.position);

    case PlaybackTimeSlot.totalDuration:
      // Refused for a recording still being written: it has no total.
      if (total == null || total <= Duration.zero) return '';
      return formatPlaybackDuration(total);

    case PlaybackTimeSlot.timeRemaining:
      // Refused for the same reason: nothing is "remaining" on something
      // that is still arriving.
      if (total == null || total <= Duration.zero) return '';
      final left = total - facts.position;
      return '-${formatPlaybackDuration(left.isNegative ? Duration.zero : left)}';

    case PlaybackTimeSlot.endsAt:
      final scheduled = facts.endsAtLocal;
      if (scheduled != null) {
        // Live television: the guide says when it ends, so use that rather
        // than adding what is left to the clock. A viewer sitting behind the
        // live edge would otherwise be told the show finishes late.
        return AppLocalizations.of(context)
            .endsAt(formatClockTime(scheduled, use24Hour: use24Hour));
      }
      if (total == null || total <= Duration.zero) return '';
      return formatPlaybackEndsAt(
        context,
        position: facts.position,
        duration: total,
        use24Hour: use24Hour,
      );
  }
}
