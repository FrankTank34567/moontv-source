import 'package:flutter/foundation.dart';

/// The frame positions a Back 10 s travels through on its way to the target.
///
/// WHAT THIS IS NOT: reverse playback. Read out of the engine source
/// 2026-09-13, not run (this agent could not build):
///
///  * `AetherEngine.maxSupportedRate` is 2.0 on every video route, and
///    `setRate` clamps with `min(rate, cap)`. Note what that does NOT do: it
///    does not clamp NEGATIVE rates, so a negative would reach
///    `avPlayer.rate` untouched. Whether anything would come of it is a
///    property of the item, not of this code -- AVFoundation offers reverse
///    only where `AVPlayerItem.canPlayFastReverse` is true, and live TV here
///    is an HLS playlist served by the engine's own loopback server, which is
///    the case AVFoundation does not offer it for. The engine already logs
///    `canPlayFastReverse=` once per session, so that claim is checkable on a
///    real tune without new instrumentation, and it is the one thing here
///    worth confirming on device before anyone tries a reverse rate.
///  * Every backward seek on a live session is a producer restart, and the
///    engine's own `RestartCoalescer` collapses a burst of them to "one in
///    flight plus one pending, newest wins". So a rapid run of small backward
///    seeks renders at most two pictures, the one you left and the one you
///    land on: exactly the teleport this is meant to cure.
///
/// WHAT THIS IS: a short, eased run of STILL pictures. Each position in
/// [positions] is a place to put the timeline marker and, when the host can
/// get one, a cache-backed still from the engine's own segment cache. The
/// viewer sees the picture walk backwards over about two thirds of a second
/// in a handful of steps, then one real seek lands playback at the target.
/// It is stepped, not smooth, and the doc comments here say so on purpose.
///
/// The easing is TIVO-DESIGN-PRINCIPLES section 0 principle 4 ("everything is
/// smooth and gentle") in its only achievable form here: the steps are big at
/// the start and small at the end, so the movement decelerates into the
/// landing instead of stopping dead.
@immutable
class TimeshiftTravel {
  const TimeshiftTravel._();

  /// How long one frame of the travel is held. Five frames a second is the
  /// most the still path can be asked for without queueing decodes behind
  /// each other (the engine decodes each still from resident segment bytes;
  /// the controller coalesces, so a slower decode drops frames rather than
  /// piling up).
  static const Duration frameInterval = Duration(milliseconds: 120);

  /// Fraction of the remaining distance each frame covers. 0.34 puts the
  /// whole of a 10 s travel inside about 0.7 s, which reads as movement
  /// rather than as an animation the viewer has to wait out.
  static const double easeFactor = 0.34;

  /// The smallest step that still reads as movement on a 4K panel three
  /// metres away. Without a floor the ease never arrives; with it the tail of
  /// the travel is a constant walk into the landing.
  static const Duration minStep = Duration(milliseconds: 900);

  /// A travel shorter than this is not worth animating: the marker would move
  /// less than its own width and the picture would not change. Seek straight
  /// there instead.
  static const Duration minTravel = Duration(milliseconds: 400);

  /// One frame's worth of movement from [current] toward [target].
  ///
  /// Never overshoots: when the remainder is at or inside [minStep] the
  /// answer is [target] itself, which is what ends a travel. Works in both
  /// directions, so a Forward 10 s uses the same body.
  static Duration advance(Duration current, Duration target) {
    final remaining = target - current;
    final remainingUs = remaining.inMicroseconds;
    if (remainingUs == 0) return target;
    final magnitude = remainingUs.abs();
    if (magnitude <= minStep.inMicroseconds) return target;
    final eased = (magnitude * easeFactor).round();
    final stepUs = eased < minStep.inMicroseconds ? minStep.inMicroseconds : eased;
    if (stepUs >= magnitude) return target;
    return current + Duration(microseconds: remainingUs.isNegative ? -stepUs : stepUs);
  }

  /// Every frame of a travel from [from] to [to], [to] included and [from]
  /// excluded (the picture is already showing [from]).
  ///
  /// Returns a single-element list for a travel shorter than [minTravel]:
  /// there is nothing to show on the way, so the host seeks straight there.
  /// The list is always finite and always ends exactly on [to] -- the
  /// [minStep] floor guarantees termination, and [maxFrames] is a belt on top
  /// of it so a pathological target can never spin the ticker.
  static List<Duration> positions(
    Duration from,
    Duration to, {
    int maxFrames = 24,
  }) {
    if (from == to) return <Duration>[to];
    final distance = to - from;
    if (distance.abs() < minTravel) return <Duration>[to];
    final frames = <Duration>[];
    var current = from;
    while (current != to && frames.length < maxFrames) {
      current = advance(current, to);
      frames.add(current);
    }
    if (frames.isEmpty || frames.last != to) frames.add(to);
    return frames;
  }

  /// How long the whole of [positions] takes to play out.
  static Duration durationOf(List<Duration> frames) =>
      frameInterval * frames.length;
}
