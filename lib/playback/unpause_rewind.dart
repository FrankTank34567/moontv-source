/// Unpause Rewind on the Apple TV's live and recording player.
///
/// the owner, 2026-11-21: "make it work on live TV and recordings on the TV too:
/// resuming goes back the set seconds, within what is recorded. Respect the
/// CALM! rules: never land inside a marked break." Until then only the film
/// host (appletv_player_host_screen.dart, `_snapBackBeforeResume`) read it.
library;

import 'commercial_marks.dart' show CommercialBreak;
import 'live_calm.dart' show kLiveCalmSkipBeforeBreak;

/// Where Play after a pause at [from] should resume, [rewind] earlier, or
/// null to resume where it is.
///
///  * never before [earliest] (what is recorded, or the ring the engine
///    still holds);
///  * a place inside one of [breaks] (on the same axis as [from]) becomes
///    [kLiveCalmSkipBeforeBreak] before that break's start, the rule a
///    backward skip already follows on the buffer (liveCalmSnapSkip); if
///    that is still inside a break or before [earliest], it resumes where
///    it is rather than in commercials;
///  * nothing to do for a rewind of zero, or when the target is not behind
///    [from].
Duration? unpauseRewindTarget({
  required Duration from,
  required Duration rewind,
  required Duration earliest,
  List<CommercialBreak> breaks = const [],
}) {
  if (rewind <= Duration.zero) return null;
  var at = from - rewind;
  if (at < earliest) at = earliest;
  bool inside(Duration t) => breaks.any((b) => t > b.start && t < b.end);
  for (final b in breaks) {
    if (at > b.start && at < b.end) {
      at = b.start - kLiveCalmSkipBeforeBreak;
      break;
    }
  }
  if (at < earliest || inside(at)) return null;
  if (at >= from) return null;
  return at;
}
