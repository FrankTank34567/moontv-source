import 'package:flutter/foundation.dart';

/// Where the viewer came from when this picture started, which is the only
/// thing that decides where it starts playing.
///
/// TIVO-DESIGN-PRINCIPLES §1 ("one button that always means the same thing
/// everywhere") and §7 rule 2 ("video one press away at all times"): Select
/// does exactly one thing in each place, and it never stops to ask. So the
/// answer to "from the start or from live?" is not a question put to the
/// viewer, it is a property of the list they pressed Select in.
///
/// TVOS-PLAYBACK-AND-GUIDE-SPEC §1.4 on a programme airing now: "Watch isn't
/// the first option; it's the *only* thing Select does." The guide is about
/// what is on, so the guide joins live.
enum LiveJoinOrigin {
  /// Select on a programme airing now, in the guide. The guide is about what
  /// is on now, so this tunes and joins at the live edge.
  guide,

  /// Select in a recordings or active-recordings list. That list is about the
  /// recording, so this starts at the beginning of the recording, or at the
  /// viewer's saved position when they have watched some of it.
  recordingsList;

  /// True when playback should begin at the live edge rather than at the
  /// start of the recording.
  bool get joinsAtLiveEdge => this == LiveJoinOrigin.guide;
}

/// The span the live status bar draws, and how much of it the engine can
/// actually reach right now.
///
/// Two different ranges are deliberately kept apart here, because conflating
/// them is what made the old status bar mislead:
///
///  * [spanStart]..[spanEnd] is *the thing being watched* -- from where the
///    in-progress recording started to now. This is what the bar is drawn
///    against, so a viewer joining a game at half time can see that the whole
///    game is the subject, not the last half hour.
///  * [reachableStart]..[spanEnd] is *what the player is holding* -- the
///    engine's live ring. Everything before [reachableStart] is drawn, but
///    dimmed, and the label says how far back the transport will really go.
///  * [spanEnd]..[bookedEnd] is *what is still to come*: the rest of the
///    booked recording, when the host knows where it is booked to end. The
///    bar is drawn out to [barEnd] so the viewer can see how much of the
///    programme is still ahead of the live point, and the stretch past
///    [spanEnd] is the plain track: nothing is held there yet (spec
///    TIMESHIFT-PHASE1-BAR-SPEC 3.5 state 4).
///
/// [spanEnd] stays the live edge on purpose. The spec's wording is
/// "`spanEnd` = booked end with a separate `liveAt`"; that rename would move
/// [behindLive], [atLiveEdge] and [span] onto the booked axis too, and those
/// are the transport's figures, not the bar's. So the live edge keeps its
/// name and the booked end is added beside it. Everything the BAR draws
/// ([progress], [unreachableFraction], [recordedFraction]) is on the
/// [barEnd] axis, and with no [bookedEnd] that axis is exactly the old one.
///
/// Measured on the specimen (Lions at Saints, 2026-09-13): the programme
/// started 17:00:00Z, the capture's first frame landed at about 17:22Z, and
/// at 18:38Z the file held 4569 s and was growing at exactly one second per
/// second. So [spanStart] is the programme's start, which is what the viewer
/// means by "where it started", and it is NOT a promise that a frame exists
/// at that instant. Only [reachableStart] is a promise.
@immutable
class LiveSeekWindow {
  const LiveSeekWindow({
    required this.origin,
    required this.spanStart,
    required this.spanEnd,
    required this.reachableStart,
    required this.playhead,
    required this.spansRecording,
    this.bookedEnd,
    DateTime? reachableEnd,
  }) : _reachableEnd = reachableEnd;

  final DateTime? _reachableEnd;

  /// The latest instant the transport can actually land on: the ring's
  /// edge. [spanEnd] for a channel, where the ring's edge is the live point
  /// by definition. For a recording still being ingested it is earlier:
  /// the reader is still catching up with the file on disk, and everything
  /// between here and [spanEnd] is recorded but not yet held (measured
  /// 2026-09-24 13:57Z, the ring held 363 s of a recording 1625 s old).
  /// Never before [reachableStart] and never after [spanEnd].
  DateTime get reachableEnd => _reachableEnd ?? spanEnd;

  /// Which list the viewer pressed Select in.
  final LiveJoinOrigin origin;

  /// Left edge of the drawn bar: the recording's start when one is running,
  /// otherwise the earliest the engine is holding.
  final DateTime spanStart;

  /// The live edge, which is now. The right edge of the drawn bar too,
  /// unless [bookedEnd] carries it further (see [barEnd]).
  final DateTime spanEnd;

  /// Where the recording is booked to end, when the host knows: the
  /// programme's `EndDate` for a guide-tuned channel being recorded, and
  /// later a recording's own `EndDate` when one still being written is
  /// opened from Recordings (Design R). Null keeps the bar ending at live,
  /// which is how every window behaved before this existed.
  ///
  /// It is a scheduled fact from the guide, never a length the recording
  /// turned out to have: a game that overruns is still drawn to its booked
  /// end, and nothing on screen claims a total (TIVO-DESIGN-PRINCIPLES §5).
  final DateTime? bookedEnd;

  /// The earliest instant the transport can actually land on. Never before
  /// [spanStart] and never after [spanEnd].
  final DateTime reachableStart;

  /// Where the viewer is sitting inside the span.
  final DateTime playhead;

  /// True when an in-progress recording is what [spanStart] was taken from.
  /// False means the bar is only showing the engine's ring and nothing is
  /// being recorded on this channel.
  final bool spansRecording;

  /// Builds the window from what the live host knows.
  ///
  /// [position], [seekableStart] and [seekableEnd] are on the engine's session
  /// axis (0 = the first decoded frame of this tune, see [LiveWindowInfo]).
  /// The live edge is now, so every session position maps to a wall clock by
  /// subtracting its distance from [seekableEnd].
  ///
  /// [recordingStartLocal] is non-null only while the programme on this
  /// channel is being recorded (`TimerId` set and airing, which is
  /// `ProgramRecordingStatus.recordingNow`).
  static LiveSeekWindow resolve({
    required DateTime now,
    required LiveJoinOrigin origin,
    required Duration position,
    DateTime? recordingStartLocal,
    Duration? seekableStart,
    Duration? seekableEnd,
    DateTime? bookedEndLocal,
  }) {
    // With no ring the engine is holding exactly one instant: now.
    final edge = seekableEnd ?? position;
    DateTime wallClockOf(Duration p) => now.subtract(edge - p);

    var reachable = seekableStart == null ? now : wallClockOf(seekableStart);
    if (reachable.isAfter(now)) reachable = now;

    var playhead = wallClockOf(position);
    if (playhead.isAfter(now)) playhead = now;
    if (playhead.isBefore(reachable)) playhead = reachable;

    final spansRecording =
        recordingStartLocal != null && recordingStartLocal.isBefore(now);
    var start = spansRecording ? recordingStartLocal : reachable;
    // A ring that already reaches further back than the recording wins: the
    // bar must never hide buffer the viewer can use.
    if (reachable.isBefore(start)) start = reachable;
    if (!start.isBefore(now)) start = now.subtract(const Duration(seconds: 1));

    return LiveSeekWindow(
      origin: origin,
      spanStart: start,
      spanEnd: now,
      reachableStart: reachable,
      playhead: playhead,
      spansRecording: spansRecording,
      bookedEnd: bookedEndLocal,
    );
  }

  /// Builds the window for a recording still being written and played as a
  /// live session over its own growing file (timeshift Design R).
  ///
  /// Everything on the engine's axis maps to the recording's axis by
  /// ADDITION, not through the clock: session position 0 is the byte the
  /// reader opened the file at, which is [ringStart] into the recording
  /// (`LiveRecordingSource.ringStartAt`), so a session position `p` is
  /// `recordingStartLocal + ringStart + p`. That holds from the first frame,
  /// while the reader is still ingesting a file that was already on disk at
  /// 8x, and after it has caught up. [resolve]'s mapping, `now - (edge -
  /// p)`, is only right once it has caught up, and until then it put the
  /// playhead, the filed place and "behind" as far too late as the ring was
  /// short of the file: a viewer 181 s into a 1625 s old recording was
  /// filed at 1444 s (device, 2026-09-24 13:57Z).
  ///
  /// [now] is the live point on the recording's axis, which for a recording
  /// still being written is the clock and once it has stopped is the moment
  /// it stopped (the host's edge clock). So [spanEnd] is the true recorded
  /// extent, [reachableEnd] is the ring's edge on the same axis, and the
  /// stretch between them is recorded but not yet held.
  static LiveSeekWindow resolveRecording({
    required DateTime now,
    required LiveJoinOrigin origin,
    required Duration position,
    required DateTime recordingStartLocal,
    required Duration ringStart,
    Duration? seekableStart,
    Duration? seekableEnd,
    DateTime? bookedEndLocal,
  }) {
    DateTime wallClockOf(Duration p) => recordingStartLocal.add(ringStart + p);

    var reachable = wallClockOf(seekableStart ?? position);
    if (reachable.isAfter(now)) reachable = now;

    var held = wallClockOf(seekableEnd ?? position);
    if (held.isAfter(now)) held = now;
    if (held.isBefore(reachable)) held = reachable;

    var playhead = wallClockOf(position);
    if (playhead.isAfter(held)) playhead = held;
    if (playhead.isBefore(reachable)) playhead = reachable;

    var start = recordingStartLocal;
    // A ring that already reaches further back than the recording's stated
    // start wins: the bar must never hide buffer the viewer can use.
    if (reachable.isBefore(start)) start = reachable;
    if (!start.isBefore(now)) start = now.subtract(const Duration(seconds: 1));

    return LiveSeekWindow(
      origin: origin,
      spanStart: start,
      spanEnd: now,
      reachableStart: reachable,
      reachableEnd: held,
      playhead: playhead,
      spansRecording: true,
      bookedEnd: bookedEndLocal,
    );
  }

  /// This window with the bar carried out to [end], the booked end of the
  /// recording. Null, or an end that is not after the live edge, draws the
  /// bar to live exactly as before.
  LiveSeekWindow withBookedEnd(DateTime? end) => LiveSeekWindow(
        origin: origin,
        spanStart: spanStart,
        spanEnd: spanEnd,
        reachableStart: reachableStart,
        reachableEnd: _reachableEnd,
        playhead: playhead,
        spansRecording: spansRecording,
        bookedEnd: end,
      );

  /// Where playback begins for [origin], on the recording's own axis.
  ///
  /// null means the live edge, [Duration.zero] means the start of the
  /// recording, and anything else is the viewer's saved position. This is the
  /// whole of TIVO-DESIGN-PRINCIPLES §1 applied: the button does not ask,
  /// the list it was pressed in already answered.
  static Duration? startPositionFor({
    required LiveJoinOrigin origin,
    Duration? resumeFrom,
  }) {
    if (origin.joinsAtLiveEdge) return null;
    if (resumeFrom != null && resumeFrom > Duration.zero) return resumeFrom;
    return Duration.zero;
  }

  /// From the start to the live edge. Always positive.
  Duration get span => spanEnd.difference(spanStart);

  /// The right edge of the drawn bar: [bookedEnd] when it is still ahead of
  /// the live edge, otherwise the live edge itself. Once the booked end has
  /// passed, the bar ends at live and the underlay reaches its right end
  /// (spec 3.5 state 6).
  DateTime get barEnd {
    final booked = bookedEnd;
    return booked != null && booked.isAfter(spanEnd) ? booked : spanEnd;
  }

  /// The whole drawn range, start to [barEnd]. Always positive.
  Duration get barSpan => barEnd.difference(spanStart);

  /// True when the bar runs on past the live point, so the live point has
  /// to be marked ON the bar rather than being its right end.
  bool get extendsPastLive => barEnd.isAfter(spanEnd);

  /// How far into the drawn range the viewer is sitting.
  Duration get elapsed {
    final e = playhead.difference(spanStart);
    return e.isNegative ? Duration.zero : e;
  }

  /// How far behind the live edge the viewer is.
  Duration get behindLive {
    final b = spanEnd.difference(playhead);
    return b.isNegative ? Duration.zero : b;
  }

  /// 0..1 position of the wall-clock instant [at] along the drawn bar, on
  /// the same scale as [progress]. For a commercial break on a recording's
  /// own axis, [at] is the recording's start plus that position.
  double fractionAt(DateTime at) {
    final total = barSpan.inMilliseconds;
    if (total <= 0) return 0;
    final into = at.difference(spanStart).inMilliseconds;
    return (into / total).clamp(0.0, 1.0);
  }

  /// 0..1 playhead position along the drawn bar.
  double get progress {
    final total = barSpan.inMilliseconds;
    if (total <= 0) return 1;
    return (elapsed.inMilliseconds / total).clamp(0.0, 1.0);
  }

  /// 0..1 width of the leading stretch that is drawn but cannot be reached.
  /// Zero when the transport really can rewind to [spanStart], which is the
  /// state this feature is aiming at.
  double get unreachableFraction {
    final total = barSpan.inMilliseconds;
    if (total <= 0) return 0;
    final head = reachableStart.difference(spanStart).inMilliseconds;
    if (head <= 0) return 0;
    return (head / total).clamp(0.0, 1.0);
  }

  /// 0..1 position of the live edge along the drawn bar: the right end of
  /// what is held, and so of the thicker underlay. 1 when the bar ends at
  /// live, which is every window without a [bookedEnd] ahead of now.
  double get recordedFraction {
    final total = barSpan.inMilliseconds;
    if (total <= 0) return 1;
    return (span.inMilliseconds / total).clamp(0.0, 1.0);
  }

  /// 0..1 position of [reachableEnd] along the drawn bar: the right end of
  /// what the transport can reach, and so of the thicker underlay (spec
  /// TIMESHIFT-PHASE1-BAR-SPEC 3.5 state 5, "underlay = what the ring
  /// holds"). Equal to [recordedFraction] except while a recording is still
  /// being ingested, when the stretch between the two is recorded but not
  /// yet held and stays the plain track, the way the not-yet-recorded
  /// stretch past the live point does.
  double get heldFraction {
    final total = barSpan.inMilliseconds;
    if (total <= 0) return 1;
    final held = reachableEnd.difference(spanStart).inMilliseconds;
    if (held <= 0) return 0;
    return (held / total).clamp(0.0, 1.0);
  }

  /// True when rewinding all the way to [spanStart] would actually land on a
  /// frame. A minute of slack: the ring's start creeps forward continuously,
  /// so an exact comparison would flicker.
  bool get reachesStart =>
      reachableStart.difference(spanStart) <= const Duration(minutes: 1);

  /// True when the viewer is at the live edge, within the same 3 s slack the
  /// overlay's Live control uses.
  bool get atLiveEdge => behindLive <= const Duration(seconds: 3);

  @override
  bool operator ==(Object other) =>
      other is LiveSeekWindow &&
      other.origin == origin &&
      other.spanStart == spanStart &&
      other.spanEnd == spanEnd &&
      other.reachableStart == reachableStart &&
      other.reachableEnd == reachableEnd &&
      other.playhead == playhead &&
      other.spansRecording == spansRecording &&
      other.bookedEnd == bookedEnd;

  @override
  int get hashCode => Object.hash(
        origin,
        spanStart,
        spanEnd,
        reachableStart,
        reachableEnd,
        playhead,
        spansRecording,
        bookedEnd,
      );

  @override
  String toString() =>
      'LiveSeekWindow(${origin.name} span=${span.inSeconds}s '
      'elapsed=${elapsed.inSeconds}s behind=${behindLive.inSeconds}s '
      'unreachable=${unreachableFraction.toStringAsFixed(2)} '
      'held=${heldFraction.toStringAsFixed(2)} '
      'recording=$spansRecording '
      'booked=${bookedEnd == null ? '-' : barSpan.inSeconds}s)';
}
