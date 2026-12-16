import '../../data/models/media_segment.dart';

/// The end of a file that will not play, failing at the same place again
/// (the owner 2026-11-18 22:35 local time, the A12 Apple TV: "in a loop at the end of a
/// Starport Deep").
///
/// WHAT HAPPENED. "First Shift" (S02E01) runs 2608 s by its runtime and by
/// the file's own duration, but every video packet from 2550 s to the end is
/// damaged (ffprobe: "Invalid NAL unit size" on each of them, no keyframe
/// after 2550 s). The engine's local route died at 2546 s
/// (failedToPlayToEndTime -19602), the server's transcode exited 183/139/69 on
/// the segment holding 2550 s (HTTP 500 for hls1/main/423, 849, 850), and the
/// picture stalled at 2549.9 s every time. The failure loop reopened at the
/// last place that moved less the resume rewind (2539.5 s), the picture came
/// back, played ten seconds of credits, and stalled at 2549.9 s again; the
/// quality service stepped down at each stall (8000, 4000, 2000, 1000
/// kbit/s). Retrying "forever" is right for a stream that may come back, but
/// the tail of a broken file never does, and nothing ever ended the episode.
///
/// THE RULE. A file's failure inside its END REGION, a second time at the
/// same place (no progress of more than [kSamePlace] past the furthest
/// failure there), ends the item as if it had reached its end: the next
/// episode when auto-play is on, otherwise out to the page it came from,
/// reported as watched. The first failure there still gets its retry, since
/// a network blip in the credits is not a broken file.
///
/// THE END REGION, for any series and any segment layout: from the start of
/// the end matter (an Outro or Preview segment that starts in the second
/// half, from any plugin) or the last [kTailPercent] percent of the runtime
/// capped at [kTailCap], whichever is earlier. The runtime is the larger of
/// the item's and the player's, so a file shorter than its runtime (the
/// stream ends early) still has its real end inside the region.
///
/// Pure Dart: [PlaybackFailureController] feeds it and acts on its answer.
class EndRegionLoopGuard {
  /// Failures in the end region, at the same place, that end the item.
  static const int kRepeats = 2;

  /// Progress past the furthest failure that makes a later one a new place:
  /// the picture got well past it, so whatever failed there was not the file.
  static const Duration kSamePlace = Duration(seconds: 30);

  /// The tail of a file with no end-matter segment: this share of the
  /// runtime ...
  static const int kTailPercent = 10;

  /// ... and never more than this (a two-hour film's last five minutes, a
  /// half-hour episode's last three).
  static const Duration kTailCap = Duration(minutes: 5);

  /// Where the end matter starts: the earliest Outro or Preview segment that
  /// starts in the second half of [runtime] (a Preview near the start is a
  /// "previously on", which is not the end). Null when there is none.
  static Duration? endMatterStartOf(
    Iterable<MediaSegment> segments, {
    Duration runtime = Duration.zero,
  }) {
    Duration? earliest;
    for (final segment in segments) {
      if (segment.type != MediaSegmentType.outro &&
          segment.type != MediaSegmentType.preview) {
        continue;
      }
      if (segment.end <= segment.start) continue;
      if (runtime > Duration.zero && segment.start * 2 < runtime) continue;
      if (earliest == null || segment.start < earliest) {
        earliest = segment.start;
      }
    }
    return earliest;
  }

  /// Where the end region of a file [runtime] long starts, or null when the
  /// runtime is not known (then nothing is ever ended early).
  static Duration? regionStart({
    required Duration runtime,
    Duration? endMatterStart,
  }) {
    if (runtime <= Duration.zero) return null;
    var tail = Duration(
      microseconds: runtime.inMicroseconds * kTailPercent ~/ 100,
    );
    if (tail > kTailCap) tail = kTailCap;
    var start = runtime - tail;
    final matter = endMatterStart;
    if (matter != null &&
        matter > Duration.zero &&
        matter * 2 >= runtime &&
        matter < start) {
      start = matter;
    }
    return start;
  }

  /// The last stretch of a file with no end-matter segment where the story
  /// is over: this much at most ...
  static const Duration kFinalStretch = Duration(minutes: 2);

  /// ... and never more than this share of the runtime (a half-hour
  /// episode's last 66 s, a sitcom's last minute).
  static const int kFinalStretchPercent = 5;

  /// Whether the story of a file [runtime] long is over at [position]: the
  /// credits are running (at or past [endMatterStart], an Outro or closing
  /// Preview in the second half, [endMatterStartOf]), or only the final
  /// stretch is left ([kFinalStretch], at most [kFinalStretchPercent] percent
  /// of the runtime).
  ///
  /// the owner 2026-11-19, every Starport Deep season 2 episode: "It stops,
  /// then goes back a minute or two then repeats". Every file of the season
  /// (one release) has a damaged last minute that no route can play, right
  /// where its Outro ends. A failure there is not worth a recovery: the
  /// engine's reload, the server transcode, a quality step-down and the
  /// failure loop's reopens each took a turn at it, each one put the picture
  /// back a few seconds and stalled at the same place, and the episode only
  /// ended (on the second failure the loop saw, [kRepeats]) after a minute
  /// or more of that. Past this point a failure ends the item at once, as
  /// its natural end would.
  ///
  /// False whenever the runtime or the position is unknown (zero).
  static bool storyOverAt({
    required Duration position,
    required Duration runtime,
    Duration? endMatterStart,
  }) {
    if (runtime <= Duration.zero || position <= Duration.zero) return false;
    final matter = endMatterStart;
    if (matter != null &&
        matter > Duration.zero &&
        matter * 2 >= runtime &&
        position >= matter) {
      return true;
    }
    var stretch = Duration(
      microseconds: runtime.inMicroseconds * kFinalStretchPercent ~/ 100,
    );
    if (stretch > kFinalStretch) stretch = kFinalStretch;
    return runtime - position <= stretch;
  }

  Object? _item;
  int _count = 0;
  Duration? _furthest;
  Duration? _lastRegionStart;

  /// Failures counted at the current place (for the log).
  int get count => _count;

  /// The end region the last [noteFailure] used (for the log).
  Duration? get lastRegionStart => _lastRegionStart;

  /// Forget everything: a new item, or the loop handed over.
  void forget() {
    _item = null;
    _count = 0;
    _furthest = null;
    _lastRegionStart = null;
  }

  /// A failed attempt of the picture of [item] at [position]. True when this
  /// is the end region failing again at the same place, and the item should
  /// end now instead of being tried again.
  ///
  /// With [storyOver] true (the host's [storyOverAt] reading for the item
  /// playing), the first failure there ends it.
  bool noteFailure({
    required Object? item,
    required Duration? position,
    required Duration runtime,
    Duration? endMatterStart,
    bool storyOver = false,
  }) {
    if (item != _item) {
      forget();
      _item = item;
    }
    final start = regionStart(runtime: runtime, endMatterStart: endMatterStart);
    _lastRegionStart = start;
    if (position == null || start == null || position < start) {
      _count = 0;
      _furthest = null;
      return false;
    }
    final furthest = _furthest;
    if (furthest != null && position > furthest + kSamePlace) {
      // The picture got well past the last failure: a new place.
      _count = 0;
    }
    _count++;
    _furthest = furthest == null || position > furthest || _count == 1
        ? position
        : furthest;
    return storyOver || _count >= kRepeats;
  }
}
