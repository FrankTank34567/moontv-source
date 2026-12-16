import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../data/services/log_service.dart';
import '../ui/screens/livetv/overlay/live_sound_cues.dart';
import '../util/mtv_probe.dart';

import 'commercial_marks.dart';
import 'timeshift_travel.dart';

/// What the player can do for a transport surface, independent of the item:
/// a live channel's rewind ring or a film's full duration look the same here.
abstract class TransportTarget {
  /// Current playhead on the item's own axis (session time for live).
  Duration get position;

  /// Earliest reachable position (ring start for live, zero for a file), or
  /// null while nothing is seekable yet.
  Duration? get seekableStart;

  /// Latest reachable position (live edge for live, duration for a file), or
  /// null while nothing is seekable yet.
  Duration? get seekableEnd;

  /// True for a live source, where [seekableEnd] keeps advancing and reaching
  /// it means "back at live".
  bool get isLive;

  /// The engine is within its own live-edge tolerance.
  bool get atLiveEdge;

  /// Wall-clock notifier for the values above; the scanner listens to it so
  /// its edge and start checks use fresh figures.
  Listenable get changes;

  Future<void> seekTo(Duration position);
  Future<void> seekToEnd();
  Future<void> pause();
  Future<void> resume();

  /// Real playback rate. The engine clamps to what the route can play
  /// (2x for video on this engine); the scanner only asks for rates within
  /// [maxRealRate].
  Future<void> setRate(double rate);

  /// Largest forward rate the engine will really play (2.0 on this engine's
  /// video routes, measured from `maxSupportedRate`).
  double get maxRealRate;

  /// True when a stepped scan should HOLD the picture still instead of
  /// seeking to every landing.
  ///
  /// Seeking every half second looked like the cheaper option and is not. On
  /// this engine a backward seek into the live buffer is a producer restart,
  /// and its own `RestartCoalescer` collapses a burst of them to "one in
  /// flight plus one pending, newest wins" (engine source, read 2026-09-13).
  /// So the landings arrive whenever a restart happens to finish, not on the
  /// cadence that asked for them, which is precisely the judder the owner
  /// reported on N.1. Holding the picture and moving a preview still instead
  /// costs no restarts at all, and it is what a TiVo and YouTube TV both do.
  ///
  /// Defaults to false, which keeps the seek-per-step behaviour for any
  /// target that has no cheaper way to show where the scan has got to.
  bool get holdsPictureForScan => false;
}

/// Direction of a scan: negative is rewind, positive is fast forward.
enum ScanDirection { rewind, none, forward }

/// The transport state a control row draws from.
@immutable
class ScanState {
  const ScanState({
    this.direction = ScanDirection.none,
    this.speed = 1,
    this.byStepping = false,
    this.stoppedAtEdge = false,
    this.stoppedAtStart = false,
    this.position,
    this.isTravel = false,
  });

  /// Which way, or [ScanDirection.none] at normal play or pause.
  final ScanDirection direction;

  /// Nominal multiplier the viewer chose (1, 2, 4, 8, 16, 32). At 1 with
  /// [direction] none the transport is in normal play.
  final double speed;

  /// True when the picture is being moved by timed seeks rather than by the
  /// engine playing at that rate (all rewind speeds, forward above the
  /// engine's real cap). Audio is muted by pause in that mode.
  final bool byStepping;

  /// Set for one publication when a forward scan met the live edge or the
  /// end of the item and dropped back to normal play.
  final bool stoppedAtEdge;

  /// Set for one publication when a rewind met the earliest retained point
  /// and dropped back to normal play from there.
  final bool stoppedAtStart;

  /// Where the viewer is being SHOWN, while the picture is held still and the
  /// engine has not been moved there yet. Non-null means exactly that: hold
  /// the frame, draw the timeline here, and ask for a preview still here.
  /// Null at normal play, at pause, and during a real-rate forward scan,
  /// where the picture is already the truth.
  final Duration? position;

  /// True for the brief eased run a Back 10 s or Forward 10 s makes on its
  /// way to the target. Not a scan: [isScanning] stays false, the speed
  /// ladder is untouched, and no wording is owed to it, because the picture
  /// and the moving marker are the feedback.
  final bool isTravel;

  bool get isScanning => direction != ScanDirection.none;

  /// The LEVEL this scan is at, which is what the viewer is told and what the
  /// cues announce, as distinct from [speed], which is what the picture
  /// actually moves at.
  ///
  /// They came apart on 2026-09-14. the owner: *"isnt the apple tv accepted way when
  /// holding the arrow to make it look like the progress bar was 'grabbed' and
  /// it scubs along faster and faster?"* He is right that this is the platform
  /// convention, and holding it against what he asked for an hour earlier --
  /// *"no way to get to any level of fast forwarding or rewinding and leave it
  /// there"* -- his answer was *"apples grab but latches, holds tivos audio
  /// cues as scrubing levels change"*.
  ///
  /// So the motion is continuous, the way Apple's is, and the LABELS and CUES
  /// stay TiVo's discrete levels (six since 2026-09-26). A readout that climbed through 17.4x
  /// and 23.9x would be worse than useless to this household: numbers that
  /// never settle cannot be read at ten feet, and there would be nothing for a
  /// cue to mark. Rounding to the rung the ramp has reached gives a figure
  /// that holds still long enough to read and a moment worth making a sound
  /// about, over a picture that never steps.
  double get rung => TransportScanner.rungFor(speed);

  /// True whenever the picture should be held still and [position] drawn
  /// instead of the playhead: during a stepped scan on a holding target, and
  /// throughout a travel.
  bool get holdsPicture => position != null;

  ScanState copyWith({
    ScanDirection? direction,
    double? speed,
    bool? byStepping,
    bool? stoppedAtEdge,
    bool? stoppedAtStart,
    Duration? position,
    bool? isTravel,
  }) =>
      ScanState(
        direction: direction ?? this.direction,
        speed: speed ?? this.speed,
        byStepping: byStepping ?? this.byStepping,
        stoppedAtEdge: stoppedAtEdge ?? false,
        stoppedAtStart: stoppedAtStart ?? false,
        position: position ?? this.position,
        isTravel: isTravel ?? this.isTravel,
      );

  @override
  String toString() =>
      'ScanState(${direction.name} ${speed}x stepping=$byStepping '
      'edge=$stoppedAtEdge start=$stoppedAtStart '
      'at=${position?.inSeconds} travel=$isTravel)';
}

/// Stepped rewind and fast-forward over any [TransportTarget].
///
/// tvOS transport convention: each press of the same direction steps the
/// speed up the ladder (2, 4, 8, 32, 128, 256), a press of the opposite direction
/// steps it down, and Play returns to 1x. Where the engine can really play
/// the rate (forward at or below [TransportTarget.maxRealRate]) that is what
/// happens, with sound. Everywhere else, all rewind speeds and forward above
/// the cap, playback is paused and the scan is stepped.
///
/// A stepped scan takes one of two forms, and which one is the target's to
/// say ([TransportTarget.holdsPictureForScan]):
///
///  * HELD (Apple TV live and VOD). The picture stops dead on the frame the
///    scan started from and does not move again until the scan ends. What
///    moves is [ScanState.position] and, behind it, a preview still the host
///    fetches from the player's own buffer. One real seek happens, at the
///    stop. This is the YouTube TV and TiVo behaviour, and it exists because
///    seeking per step does not work here: every backward seek is a producer
///    restart and the engine's restart coalescer drops all but the newest,
///    so the landings arrive irregularly and the picture judders.
///  * SEEKING (the default, and any target with no still source). A timed
///    seek every [stepCadence], each landing a still keyframe. Kept because
///    with no way to show the frames in between there is nothing better to
///    do, not because it looks good.
///
/// Neither form is playback running backwards. This engine has no reverse
/// decode.
///
/// Stops are clean: a forward scan that reaches the live edge (or the end of
/// a file) drops to 1x at the edge; a rewind that reaches the earliest
/// retained point drops to 1x playing forward from there, which is how a
/// TiVo behaves at the back of its buffer, rather than snapping to live.
class TransportScanner {
  TransportScanner(this._target, {this.snapBack = defaultSnapBack}) {
    _target.changes.addListener(_onTargetChanged);
    state.addListener(_syncAudioLink);
  }

  /// A stepped scan pauses the programme, so for its whole length the only
  /// sound reaching the television is the ladder's own cues. Hold the audio
  /// connection awake for exactly that long (see
  /// [LiveSoundCues.holdAudioLink]: without it every cue that lands a
  /// second or more into the silence, 32x and up, was lost; the owner 2026-10-17).
  ///
  /// Read off the published state rather than set at each call site, so
  /// every way a scan ends (release and Select, Play, an edge, a mark jump,
  /// a step down into real 2x, a reset) lets go without one being missed.
  void _syncAudioLink() =>
      LiveSoundCues.holdAudioLink(this, !_disposed && _s.byStepping);

  final TransportTarget _target;

  /// How long a person takes to react, which is what the landing compensates
  /// for. **Not** a distance: the distance is this multiplied by the rung.
  ///
  /// 250 ms, taken from TiVo's own production trick play. Their Shaka Player
  /// fork carries `REACTION_TIME_MS_ = 250` in
  /// `lib/media/seek_based_trick_play_controller.js`
  /// (github.com/TiVo/shaka-player, branch
  /// `tivo/custom-fixes/v5.2.x/i-frame-seek-based-vtp`, commit 2e5c19f), where
  /// it drives `getOvershootCorrectionPosition()`. They enable the correction
  /// by default. Since this project exists to replace a TiVo for people who
  /// have used one for twenty years, matching the number they shipped is worth
  /// more than a number I would otherwise have guessed.
  static const Duration reactionTime = Duration(milliseconds: 250);

  /// Never land further than this from where the marker was left, whatever the
  /// rung.
  ///
  /// **Was 18 s, and that was wrong on this app even though the arithmetic came
  /// from TiVo.** the owner, 2026-09-14: *"once using the fast forward or rewind,
  /// letting go of the button stops where you are at, like its triggering a
  /// skip."* At 32x the rung-scaled offset was 8 seconds of programme and at
  /// 128x it hit this clamp at 18. Releasing threw the viewer most of a scene
  /// backwards, which reads as a skip because it IS one.
  ///
  /// TiVo can afford their number because they render 2 to 10 pictures a second
  /// throughout a scan, so jumping back "one frame you saw a quarter second
  /// ago" lands somewhere the viewer recognises even when it is seven seconds
  /// of programme. This app showed a frozen frame until today, so the same
  /// distance lands somewhere nobody has seen. Copying their constant without
  /// their frame rate copied the wrong half.
  ///
  /// 1.5 s keeps the compensation meaningful where the ladder is precise (half
  /// a second at 2x, one at 4x, one and a half from 8x up) and stops it being a
  /// jump anywhere. Revisit if and when a scan really does show moving
  /// pictures: the two numbers are linked.
  static const Duration maxSnapBack = Duration(milliseconds: 1500);

  /// How far back playback lands when a scan stops, relative to where the
  /// marker was left.
  ///
  /// This is the single most-named thing about TiVo's transport, and it was
  /// missing here: [stop] used to seek to exactly the virtual position, on the
  /// stated reasoning that "the picture comes back exactly where the viewer
  /// left the marker". That is correct about the marker and wrong about the
  /// person. Nobody releases a button at the instant they decide to; by the
  /// time the thumb lifts, the programme has moved on by roughly a reaction
  /// time, so landing exactly on the marker lands consistently late and the
  /// first second of what you were scanning towards is already gone.
  ///
  /// A small constant offset fixes it and, more importantly, is LEARNABLE: it
  /// is the same distance whatever rung you were on, so a household adjusts to
  /// it once rather than guessing per speed. That is the same reasoning the
  /// guide's settle glide already uses.
  ///
  /// Applies in both directions. Scanning backwards and landing a moment early
  /// is the same courtesy: you see the run-up to the thing you stopped at.
  final Duration snapBack;

  /// The fallback when a rung is unknown: one reaction time at 1x.
  ///
  /// **Superseded as the main mechanism on 2026-09-14, and the reason matters.**
  /// This used to be a flat 500 ms of CONTENT time at every rung, which is
  /// wrong in a way that gets worse the faster you scan. A reaction time is
  /// constant in WALL CLOCK, so the content it covers scales with the rung: at
  /// 2x a quarter second of hesitation costs half a second of programme, and at
  /// 128x it costs thirty-two seconds. A fixed content offset compensates
  /// correctly at exactly one speed and undercompensates everywhere above it,
  /// which is precisely where overshoot hurts most.
  ///
  /// TiVo does not do it that way. Their controller keeps a ring of the last
  /// fifteen positions it actually rendered and jumps back
  /// `round(250 ms / frameInterval)` of them, so the landing is always a frame
  /// the viewer really saw about a quarter second ago, whatever the rate. We
  /// hold no such ring, because nothing is rendered during our scan, but
  /// `reactionTime * rung` reaches the same place arithmetically.
  static const Duration defaultSnapBack = reactionTime;

  /// Speed ladder in the order repeated presses step through it.
  ///
  /// Was 2, 4, 8, 16, 32 until 2026-09-13. The top rung was held at 32 on
  /// purpose while the scan was still seeking per step, because 32x was
  /// delivering 8x to 14x (see `scan_rate_truth_test.dart`) and there was no
  /// point choosing rungs against a number that was not being reached. The
  /// hold made the label true, the owner judged a real 32x on the device
  /// ("rewind and fast forward works good. 32 doesnt seem like enough"), and
  /// these are the rungs chosen from that.
  ///
  /// What each rung costs and buys, with [holdCadence] at 200 ms, where a
  /// rung of `s` covers `s` seconds of programme per second of wall clock and
  /// lands every `0.2 * s` seconds:
  ///
  ///   rung   30 min programme   3 h game    landing grid
  ///      2      15 min            90 min       0.4 s
  ///      4       7 min 30 s       45 min       0.8 s
  ///      8       3 min 45 s       22 min 30 s  1.6 s
  ///     32          56 s           5 min 38 s  6.4 s
  ///    128          14 s           1 min 24 s   25.6 s
  ///    256           7 s              42 s      51.2 s
  ///
  /// 16 is dropped rather than 4: nobody can tell 16x from 32x on a screen,
  /// while 4x is the rung that lands on a scene, and the fine end of the
  /// ladder is where accuracy is worth a press.
  ///
  /// 256 WAS ADDED 2026-09-26, and it overrules the reasoning that stood
  /// here. the owner: *"One more rewind/fast forward speed would be great make a
  /// sound too"*. This used to say 128 is the top because one landing plus a
  /// person's reaction is about a minute there, and 256 would put that past
  /// two minutes. That arithmetic still holds, and it is why 256 is a rung
  /// for CROSSING (the far end of a film, a whole game, the start of the live
  /// ring) rather than for stopping on a scene: one press of the opposite
  /// direction lands on 128x, whose grid is fine enough to stop on, and that
  /// step down now has its own falling cue. It is the next doubling rather
  /// than a jump to 512 so the overshoot stays one correction away.
  ///
  /// None of it costs the engine anything: a held scan moves a position and
  /// a preview still, seeks once at the stop, and asks for stills at the same
  /// five a second whatever the rung, so 256x plays no rate the engine cannot
  /// (real playback stops at [TransportTarget.maxRealRate], 2x). On live
  /// television the ring is 30 minutes; 256x crosses it in about 7 s and the
  /// scan still stops cleanly at its start or at the live edge.
  static const List<double> ladder = <double>[2, 4, 8, 32, 128, 256];

  /// How often a stepped scan seeks. Half a second lands every step on a
  /// fresh keyframe for a broadcast GOP (about 0.5 s) at every ladder speed,
  /// and keeps the picture visibly moving.
  static const Duration stepCadence = Duration(milliseconds: 500);

  /// How often a HELD scan moves ([TransportTarget.holdsPictureForScan]).
  /// Nothing is seeked on these ticks, so the cadence is free to be finer;
  /// five a second is what makes the marker read as travelling rather than
  /// hopping. The distance covered per tick is scaled by the same speed, so
  /// the ladder means exactly what it meant before.
  static const Duration holdCadence = Duration(milliseconds: 200);

  /// Where a grab starts. The bottom rung, so the first moment of a hold is
  /// already useful rather than spent crawling.
  static const double rampFrom = 2.0;

  /// How long the grab takes to double its speed.
  ///
  /// Was 600 ms until 2026-09-19. 2x to 128x is six doublings, so that was
  /// 3.6 s from taking hold to the top, and the grab does not even begin
  /// until the OS delivers its first key repeat about 400 ms after the button
  /// goes down. Four seconds of holding to hear the top cue is not a gesture
  /// anybody makes, and the owner reported it three times from the television as
  /// the cues not all playing: *"only the first couple play when holding
  /// left/right"*, then *"holding for transport control still doesnt play all
  /// the cues"*.
  ///
  /// 400 ms puts the whole ladder inside a hold a person actually performs:
  ///
  ///   from button down   0.4 s  2x   0.8 s  4x   1.2 s  8x
  ///                      2.0 s  32x  2.8 s  128x  3.2 s  256x (since
  ///                      2026-09-26, one doubling more)
  ///
  /// THE FIRST REPEAT CANNOT BE SKIPPED to save that 400 ms, and that is not
  /// laziness. It is the only thing separating a TAP from a HOLD: a tap of
  /// Left or Right over clean video is the 10 second skip, and starting a
  /// scan on key-down would take that away.
  ///
  /// THE OTHER CEILING IS CONTENT, AND THIS ONLY EASES IT. The ramp travels
  /// while it climbs, so reaching a rung costs programme as well as time:
  /// roughly 15 s of content before the 32x cue, 65 s before the 128x cue
  /// and about 2 min 20 s before the 256x cue at this setting (32x and 128x
  /// were about 23 s and 97 s at 600 ms). Run out
  /// of buffer or reach the end of the item first and `_step` stops the scan
  /// (see the `edge-stop` and `start-stop` probes), so on a short recording
  /// or a shallow live buffer the top rungs stay unreachable however long
  /// the button is held. Lowering the top of [ladder] is the only thing that
  /// fixes that, and it is the owner's call, not mine.
  static const Duration rampDoubling = Duration(milliseconds: 400);

  /// A forward scan ends this close to the live edge; matches the engine's
  /// own 2 s edge tolerance with headroom for one more step.
  static const Duration edgeStopMargin = Duration(seconds: 3);

  final ValueNotifier<ScanState> state = ValueNotifier<ScanState>(
    const ScanState(),
  );

  Timer? _stepTimer;
  Duration? _virtualPosition;
  bool _busy = false;
  bool _disposed = false;

  /// True while an arrow or a transport control is HELD DOWN and the speed is
  /// still climbing. Goes false on release, and the scan carries on at
  /// whatever it had reached: that is the latch.
  bool _ramping = false;

  /// How long the current grab has been climbing. Not wall clock: it is
  /// advanced by the step timer, so a scanner driven by a fake clock in a test
  /// ramps exactly as it does on the device, and a tick the app missed does
  /// not silently accelerate the scan.
  Duration _rampElapsed = Duration.zero;

  /// The last level a cue was fired for, so a ramp crossing a threshold makes
  /// exactly one sound however many ticks it spends above it.
  double _announcedRung = 0;

  bool get isRamping => _ramping;

  Timer? _travelTimer;
  List<Duration> _travelFrames = const <Duration>[];
  Duration? _travelTarget;

  /// The place this scanner last sent the engine to, until the engine says
  /// it is there ([landingTolerance]) or has had [landingGraceTicks] state
  /// ticks to say so.
  ///
  /// Why it exists, measured on the Apple TV 2026-09-24 08:00:41 to 08:00:47
  /// (Handy House S07E02): six Back 10 s presses 0.85 s apart. The
  /// first five extended one travel and landed at 342.36 s (seek#4). The
  /// sixth arrived after that seek was issued and before the engine's next
  /// 0.25 s state tick reported it, so [jumpBy] read `_target.position`,
  /// still 392.48 s from before the travel, and started a fresh travel from
  /// there; the seventh extended it, and the landing was seek#5 at 372.48 s,
  /// thirty seconds FORWARD of where the viewer had just been put by their
  /// own presses. The engine's position is the truth once it has caught up
  /// with the seek and a lie in between; this remembers the seek so the
  /// next move starts from where the viewer was really sent.
  Duration? _landing;
  int _landingTicks = 0;

  /// The engine has reached a landing when it reports within this of it.
  /// The engine's own live-edge tolerance is 2 s and a DVR seek lands on
  /// the target itself (`seek#4 programmatic landed rendered=342.36
  /// target=342.36`), so this is generous.
  static const Duration landingTolerance = Duration(seconds: 2);

  /// How many state ticks (0.25 s each on this engine) a landing is kept
  /// when the engine never confirms it, which happens when the engine
  /// clamped the seek. Three seconds.
  static const int landingGraceTicks = 12;

  ScanState get _s => state.value;

  /// Where the viewer really is, for a move to start from: the engine's
  /// position, unless this scanner has just sent the engine somewhere the
  /// engine has not yet reported (see [_landing]).
  Duration get _referencePosition {
    final landing = _landing;
    final engine = _target.position;
    if (landing == null) return engine;
    if ((engine - landing).abs() <= landingTolerance) return engine;
    return landing;
  }

  /// One real seek by this scanner, remembered as the landing until the
  /// engine reports it.
  Future<void> _commit(Duration target) async {
    _landing = target;
    _landingTicks = 0;
    await _target.seekTo(target);
  }

  /// Category playback, debug: the decisions a device log would otherwise
  /// not show. Never a URL or a token; positions and rates only.
  static void _log(String message) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().playback(message);
  }

  /// One line per transport state change, for the verification harness.
  ///
  /// `tools/verify/mtv-verify.py` drives a real hold against the simulator and
  /// reads these back to decide whether the grab really accelerated and really
  /// latched. Nothing else can answer that from outside: a screenshot shows a
  /// label, and the label is the RUNG, which is by design the one number that
  /// does NOT move continuously.
  ///
  /// Guarded rather than a plain [mtvProbe] call because this is hot: five a
  /// second throughout every scan. In a release build [mtvProbes] is a
  /// compile-time false and the whole statement, interpolation included, folds
  /// away.
  void _probe(String what) {
    if (!mtvProbes) return;
    final s = _s;
    debugPrint(
      'MTV-SCAN $what dir=${s.direction.name} speed=${s.speed.toStringAsFixed(2)} '
      'rung=${s.rung.toInt()} ramping=$_ramping stepping=${s.byStepping} '
      'pos=${s.position?.inMilliseconds ?? -1}',
    );
  }

  /// One press of the rewind or fast-forward control.
  ///
  /// [resumeAfter] is the rung a scan that has just ended was running at, and
  /// it makes this press carry on from there instead of restarting at the
  /// bottom. Only the press-and-hold arrows pass it: letting go of the arrow
  /// is what ends their scan, so a second hold straight afterwards is the
  /// viewer asking for more speed, not for 2x again. A press of the Rewind or
  /// Fast forward control never passes it, so those keep the plain ladder the
  /// system player has.
  Future<void> press(ScanDirection direction, {double? resumeAfter}) async {
    if (_disposed || direction == ScanDirection.none) return;
    // A Rewind or Fast forward press during a Back 10 s glide takes over from
    // it: land the glide where it stands, then scan on from there.
    if (_travelTimer != null) await _finishTravel(resume: false);
    final current = _s;
    // A tap ends any ramp: the viewer has let go and is now asking for a
    // named level rather than for more of whatever they were holding.
    _ramping = false;
    // The opposite direction while scanning steps down instead of reversing
    // at full speed, the way the system player behaves.
    if (current.isScanning && current.direction != direction) {
      final below = rungBelow(current.speed);
      if (below != null) {
        // FORGET WHAT WAS ANNOUNCED, so this press is always heard.
        //
        // Found by the adversary, 2026-09-19, and it is why the owner reported
        // "only the first and last step of audio feedback play". A hold
        // latches at a speed that is almost never exactly on the ladder,
        // 23.4x say, and the ramp will have announced rungFor(23.4) = 8.
        // rungBelow(23.4) is ALSO 8, because it is the first rung strictly
        // below. So the press asks to move to a rung whose number is already
        // in _announcedRung, the "same rung, stay silent" guard in
        // _announceRung fires, and the viewer presses a button and hears
        // nothing at all.
        //
        // That guard exists to stop a CONTINUOUS RAMP chattering five times
        // a second, which is right. It was never meant to silence a
        // deliberate press. Clearing the record here says "this is a fresh
        // decision by the viewer", and the cue sounds. The rung arrived at
        // is unchanged, so the correct falling cue is still chosen.
        _announcedRung = 0;
        await _apply(current.direction, below);
        return;
      }
      await stop();
      return;
    }
    // [rungAbove] rather than an index lookup, because after a grab the speed
    // is very unlikely to BE a rung: latching at 23.4x used to fall through
    // `ladder.indexOf` to -1 and throw the viewer back to 2x on the next tap,
    // which reads as the button doing the opposite of what it says.
    final double nextSpeed;
    if (!current.isScanning) {
      nextSpeed = resumeAfter == null ? ladder.first : rungAfter(resumeAfter);
    } else {
      nextSpeed = rungAbove(current.speed);
    }
    await _apply(direction, nextSpeed);
    _probe('press');
  }

  /// The ladder's own voice: rising cues climbing it, a falling one coming
  /// back down. Silent when the rung has not actually changed, so holding a
  /// button at the top rung does not chatter.
  void _announceRung(ScanDirection direction, double speed) {
    final was = _s;
    final changedDirection = was.direction != direction;
    // Levels, not speeds. On a continuous ramp `speed` changes five times a
    // second and every one of those would otherwise be a sound.
    final rung = rungFor(speed);
    if (changedDirection) _announcedRung = 0;
    if (!changedDirection && rung == _announcedRung) return;
    final wasRung = _announcedRung == 0 ? was.rung : _announcedRung;
    _announcedRung = rung;
    final index = ladder.indexOf(rung);
    if (index < 0) return;
    // A fresh scan, or a faster rung in the same direction, climbs. Anything
    // that lowers the rung is the step-down, including the one that happens
    // when the opposite direction is pressed mid-scan.
    final climbing = changedDirection || rung > wasRung;
    _probe('cue rung=${rung.toInt()} index=$index was=${wasRung.toInt()} '
        'climbing=$climbing dir=${direction.name}');
    if (climbing) {
      LiveSoundCues.speedUp(index);
    } else {
      // The rung being ARRIVED at, not a single generic "slower" noise.
      // the owner, 2026-09-19: "moving out of a max speed towards a slower speed
      // should play the cues in reverse for the user." Passing the index
      // makes the descent walk the ladder backwards.
      LiveSoundCues.slowDown(index);
    }
  }

  /// The rung above [speed], or the top rung when there is none above it.
  /// A speed that is not on the ladder (1x, or a rung from an older build)
  /// starts the ladder again from the bottom.
  static double rungAfter(double speed) {
    final i = ladder.indexOf(speed);
    if (i < 0) return ladder.first;
    return i + 1 >= ladder.length ? ladder.last : ladder[i + 1];
  }

  /// The level a continuous speed reads as: the highest rung it has reached.
  ///
  /// Deliberately floors rather than rounds. A ramp that has got to 30x has
  /// NOT got to 32x, and a cue that fires before the thing it announces has
  /// happened is a lie the viewer can hear against the picture.
  static double rungFor(double speed) {
    var best = ladder.first;
    for (final rung in ladder) {
      if (speed + 1e-9 >= rung) best = rung;
    }
    return best;
  }

  /// The first rung STRICTLY above a continuous speed, for a tap that asks for
  /// more while a grab is latched between two of them.
  static double rungAbove(double speed) {
    for (final rung in ladder) {
      if (rung > speed + 1e-9) return rung;
    }
    return ladder.last;
  }

  /// The first rung strictly below, for a tap of the opposite direction.
  /// Null when there is nothing below, which is the caller's cue to stop.
  static double? rungBelow(double speed) {
    double? best;
    for (final rung in ladder) {
      if (rung < speed - 1e-9) best = rung;
    }
    return best;
  }

  /// Where on the ramp a given speed sits, so a fresh grab on a scan that is
  /// already latched picks up from there instead of dropping back to 2x.
  static Duration rampElapsedFor(double speed) {
    if (speed <= rampFrom) return Duration.zero;
    final doublings = math.log(speed / rampFrom) / math.ln2;
    return Duration(
      microseconds: (rampDoubling.inMicroseconds * doublings).round(),
    );
  }

  /// The speed a grab has reached after [elapsed] of holding.
  static double rampSpeedAt(Duration elapsed) {
    final doublings = elapsed.inMicroseconds / rampDoubling.inMicroseconds;
    final speed = rampFrom * math.pow(2.0, doublings).toDouble();
    return speed >= ladder.last ? ladder.last : speed;
  }

  /// Take hold. The speed climbs for as long as the control is held and keeps
  /// whatever it reached when [releaseGrab] is called.
  ///
  /// A grab in the direction a scan is already running CONTINUES it: the ramp
  /// resumes from the speed on screen rather than restarting at 2x, so taking
  /// hold again is always "more", never "less". A grab the other way is a new
  /// gesture and starts from the bottom, because that is what the viewer just
  /// said they wanted.
  Future<void> grab(ScanDirection direction) async {
    if (_disposed || direction == ScanDirection.none) return;
    if (_travelTimer != null) await _finishTravel(resume: false);
    final current = _s;
    final continuing = current.isScanning && current.direction == direction;
    _rampElapsed = continuing ? rampElapsedFor(current.speed) : Duration.zero;
    if (!continuing) _announcedRung = 0;
    _ramping = true;
    await _apply(direction, rampSpeedAt(_rampElapsed));
    _probe('grab');
  }

  /// The control came up. The scan does NOT stop: it holds the speed it had
  /// reached. the owner, 2026-09-14: *"letting go of the fast forward button still
  /// stops it when the tray isnt up, so theres no way to get to any level of
  /// fast forwarding or rewinding and leave it there."*
  void releaseGrab() {
    _ramping = false;
    _probe('release');
  }

  /// Back to normal play from wherever the scan is.
  ///
  /// The rate is forced to 1 FIRST, before any resume: the engine's software
  /// host keeps the last non-zero rate across a pause and re-applies it on
  /// play and on every seek's clock re-anchor, so a 2x left behind would
  /// otherwise come back after Play, after Live, and after the next tune
  /// (measured 2026-09-12: "still trying to fast forward").
  /// [commit] false abandons the held position instead of seeking to it: for
  /// a caller that is about to seek somewhere else anyway (Live), where
  /// committing first would cost a second producer restart for a picture
  /// nobody sees.
  /// Apply [snapBack] against the direction of travel, clamped to zero so a
  /// scan stopped near the start of a programme cannot land at a negative
  /// position.
  ///
  /// A forward scan lands earlier, a backward scan lands later: both mean "a
  /// little before the thing you stopped at, in the direction you were
  /// reading".
  ///
  /// **Branch on DIRECTION, not on speed.** The first version of this took
  /// `speed` and tested `speed > 0`, which is always true: `ScanState.speed`
  /// is only ever set from [ladder] and every rung is positive, while
  /// direction lives in [ScanDirection]. So a rewind took the forward branch
  /// and landed 500 ms FURTHER BACK, the opposite of what the sentence above
  /// promises. Nobody could see it while the picture was frozen during a
  /// scan, because there was no reference to judge the landing against; the
  /// moment the picture moves it becomes a visible backwards hop at the end
  /// of every rewind. Found by an adversarial review 2026-09-14, hours after
  /// the feature shipped.
  Duration _withSnapBack(
    Duration position,
    ScanDirection direction,
    double speed, {
    Duration? override,
  }) {
    final base = override ?? snapBack;
    if (base == Duration.zero || direction == ScanDirection.none) {
      return position;
    }
    // Scale by the rung: the hesitation is a fixed slice of wall clock, so the
    // programme it covers is that slice times how fast the programme was
    // going past. Clamped so the top of the ladder cannot throw the viewer a
    // long way from where they stopped.
    final rung = speed <= 0 ? 1.0 : speed;
    var offsetMicros = (base.inMicroseconds * rung).round();
    if (offsetMicros > maxSnapBack.inMicroseconds) {
      offsetMicros = maxSnapBack.inMicroseconds;
    }
    final offset = Duration(microseconds: offsetMicros);
    final adjusted = direction == ScanDirection.forward
        ? position - offset
        : position + offset;
    final floor = _floor;
    return adjusted < floor ? floor : adjusted;
  }

  /// The lowest position the scanner will ever ask for: zero, or the
  /// target's earliest reachable position when that is before zero. Only a
  /// recording joined from a channel tune reaches before its ring's first
  /// frame (`RecordingReach` in appletv_backend.dart); every other target
  /// starts at zero or later, so for them this is the zero it always was.
  Duration get _floor {
    final start = _target.seekableStart;
    return start != null && start < Duration.zero ? start : Duration.zero;
  }

  /// Stop the scan and land EXACTLY where the marker is, with no snap-back.
  ///
  /// This is what Select means during a scan, and it is deliberately different
  /// from letting go of the button.
  ///
  /// Releasing a held arrow is an event that happens a reaction time after the
  /// decision, which is why [stop] lands [snapBack] short. Pressing Select is
  /// the decision itself: the viewer has looked at the picture, decided this is
  /// the place, and pressed a button to say so. Compensating for hesitation
  /// they did not have would put them somewhere they did not choose.
  ///
  /// It also gives an older hand a stop button instead of a timed release,
  /// which is the point: the household this is built for reaches for a control
  /// rather than timing a let-go against a 250 ms window.
  Future<void> stopHere({bool resume = true}) => stop(
        resume: resume,
        commit: true,
        snapBackThisTime: Duration.zero,
      );

  /// Select during a scan, TiVo style: jump to the next commercial mark in
  /// the scan's direction and play from there, or, with no mark that way,
  /// exactly what Select did before marks existed ([stopHere]).
  ///
  /// the owner, 2026-09-26: *"the junk to the next commercial, yes ... on a TiVo
  /// that works by fast forwarding, then skipping while fast forwarding"*.
  /// Fast forward and a click: outside a break that lands on the next
  /// break's start, inside one on its end (both are the next mark ahead,
  /// see `CommercialMarks`). Rewind and a click: the previous mark.
  ///
  /// [marks] are on this target's own axis and sorted. The host supplies
  /// them; an empty list (live television, a recording nobody has analysed
  /// yet) is today's click, unchanged: no jump, no extra sound.
  ///
  /// Returns true when it jumped.
  Future<bool> selectDuringScan(List<Duration> marks) async {
    if (_disposed) return false;
    final s = _s;
    final target = s.isScanning ? _markFor(s, marks) : null;
    if (target == null) {
      await stopHere();
      return false;
    }
    final forward = s.direction == ScanDirection.forward;
    _probe('mark-jump to=${target.inMilliseconds}ms');
    _log('Scan: Select jumped to the ${forward ? 'next' : 'previous'} '
        'commercial mark at ${target.inMilliseconds}ms '
        '(from ${(s.position ?? _referencePosition).inMilliseconds}ms)');
    _ramping = false;
    _cancelStepping();
    final wasStepping = s.byStepping;
    // The same family as the ladder: the brightest pair, rising for a jump
    // ahead and falling for a jump back. See LiveSoundCues.markJump.
    LiveSoundCues.markJump(forward: forward);
    // One last scanning publication AT the mark, so the timeline and the
    // tracking timer land where the picture is about to be, not where the
    // scan was (both hosts read the last scanning position as the landing).
    state.value = s.copyWith(position: target);
    state.value = const ScanState();
    await _target.setRate(1);
    await _commit(target);
    if (wasStepping) await _target.resume();
    return true;
  }

  /// The mark a click would jump to, or null for none: ahead of the scan's
  /// position when fast-forwarding, behind it when rewinding, and only where
  /// the transport can go (inside the seekable range, and short of the live
  /// edge or the end of the file by [edgeStopMargin], where a scan stops by
  /// itself anyway).
  Duration? _markFor(ScanState s, List<Duration> marks) {
    if (marks.isEmpty || s.direction == ScanDirection.none) return null;
    final start = _target.seekableStart;
    final end = _target.seekableEnd;
    if (start == null || end == null) return null;
    return CommercialMarks.next(
      marks,
      from: s.position ?? _referencePosition,
      forward: s.direction == ScanDirection.forward,
      earliest: start,
      latest: end - edgeStopMargin,
    );
  }

  Future<void> stop({
    bool resume = true,
    bool commit = true,
    Duration? snapBackThisTime,
  }) async {
    if (_disposed) return;
    if (_travelTimer != null) {
      await _finishTravel(resume: resume, commit: commit);
      return;
    }
    _probe('stop');
    _ramping = false;
    _cancelStepping();
    final wasStepping = _s.byStepping;
    // A held scan never moved the engine: it only moved a position and a
    // preview still. This is where the one real seek of the whole scan
    // happens, so the picture comes back where the viewer meant to leave the
    // marker instead of wherever the last coalesced restart happened to land.
    //
    // "Where they meant to" is [snapBack] short of where the marker actually
    // sits, because the release happens a reaction time after the decision.
    final virtual = _virtualPosition;
    final commitTo = (commit && _s.holdsPicture && virtual != null)
        ? _withSnapBack(
            virtual,
            _s.direction,
            _s.speed,
            override: snapBackThisTime,
          )
        : null;
    state.value = const ScanState();
    await _target.setRate(1);
    if (commitTo != null) await _commit(commitTo);
    if (wasStepping && resume) {
      // The picture is parked on the last landing; play on from it at 1x.
      await _target.resume();
    }
  }

  /// Forget any scan without touching the engine: for a new session, whose
  /// fresh host starts at 1x anyway.
  void reset() {
    _cancelStepping();
    _cancelTravel();
    _virtualPosition = null;
    _travelTarget = null;
    _landing = null;
    if (!_disposed) state.value = const ScanState();
  }

  // --- Back 10 s / Forward 10 s -------------------------------------------

  /// Move by [delta] and let the viewer SEE the move.
  ///
  /// A plain seek cuts from one frame to another ten seconds away with
  /// nothing in between, which is the teleport the owner reported: "going
  /// back 10s should smoothly roll the picture back ten seconds using frames
  /// in between so the user sees the picture travel back."
  ///
  /// What this actually does, stated plainly: it pauses, walks an eased run
  /// of about half a dozen STILL pictures back over the ten seconds while the
  /// timeline marker slides with them, then issues one real seek and plays
  /// on. It is stepped, not smooth, and it is not reverse playback. The
  /// engine has no reverse decode, its real rate cap is 2.0 forward, and a
  /// burst of small backward seeks is collapsed by its own restart coalescer
  /// to the first and the last, so a run of seeks would show fewer pictures
  /// than this does, not more.
  ///
  /// Repeated presses (the control repeats every 250 ms while held) extend
  /// the target and re-ease toward it from wherever the glide has got to, so
  /// holding the button is one continuous backward run rather than a stutter
  /// of restarts.
  ///
  /// On a target that cannot hold its picture ([TransportTarget
  /// .holdsPictureForScan] false) this is exactly the old single seek, which
  /// is the honest fallback: with no way to show the frames in between there
  /// is nothing to animate.
  Future<void> jumpBy(Duration delta) async {
    if (_disposed || delta == Duration.zero) return;
    if (_s.isScanning) await stop(resume: false);

    final extending = _travelTimer != null && _travelTarget != null;
    // Where the run RESTARTS from is where the picture currently is: mid-glide
    // that is the frame on screen, not the old target. Reading the old target
    // here would snap the viewer ten seconds back the instant they pressed
    // again, which is the very cut this exists to remove.
    //
    // Not mid-glide, it is where the viewer was last SENT, which is the
    // engine's position except in the tick or two after this scanner's own
    // seek, when the engine still reports the frame it left ([_landing]).
    // A press in that gap used to restart from the stale figure and undo
    // the presses before it (device, 2026-09-24 08:00:45: seek#5 to 372.48 s
    // after five presses had landed at 342.36 s).
    final engine = _target.position;
    final reference = _referencePosition;
    if (!extending && reference != engine) {
      _log('Jump ${delta.inSeconds}s: engine still reports '
          '${engine.inMilliseconds}ms, starting from the landing at '
          '${reference.inMilliseconds}ms');
    }
    final from = extending ? (_virtualPosition ?? reference) : reference;
    // Where it is HEADED extends from the previous target, so two presses
    // really do mean twenty seconds.
    var target = (extending ? _travelTarget! : reference) + delta;

    final start = _target.seekableStart;
    final end = _target.seekableEnd;
    if (start != null && target < start) target = start;
    if (end != null && target > end - edgeStopMargin) {
      target = _target.isLive ? end - edgeStopMargin : end;
    }
    final floor = _floor;
    if (target < floor) target = floor;

    if (!_target.holdsPictureForScan) {
      _travelTarget = null;
      await _commit(target);
      return;
    }

    _travelTarget = target;
    _travelFrames = TimeshiftTravel.positions(from, target);
    _virtualPosition = from;
    if (extending) return;

    await _target.setRate(1);
    await _target.pause();
    state.value = ScanState(isTravel: true, position: from);
    _travelTimer = Timer.periodic(
      TimeshiftTravel.frameInterval,
      (_) => unawaited(_travelTick()),
    );
  }

  Future<void> _travelTick() async {
    if (_disposed || _travelTimer == null) return;
    if (_travelFrames.isEmpty) {
      await _finishTravel(resume: true);
      return;
    }
    final next = _travelFrames.first;
    _travelFrames = _travelFrames.sublist(1);
    _virtualPosition = next;
    state.value = ScanState(isTravel: true, position: next);
  }

  /// Land the glide: one real seek to where the marker stopped, then play on.
  Future<void> _finishTravel({required bool resume, bool commit = true}) async {
    _cancelTravel();
    final target = _travelTarget ?? _virtualPosition;
    _travelTarget = null;
    _travelFrames = const <Duration>[];
    if (_disposed) return;
    state.value = const ScanState();
    if (target == null || !commit) return;
    _virtualPosition = target;
    await _commit(target);
    // A press that arrived while that seek was in flight has started a new
    // travel or scan and paused the picture for it. Playing on here would
    // run the engine underneath a held picture; the new move plays on when
    // it lands.
    if (_disposed || _travelTimer != null || _s.isScanning) return;
    if (resume) await _target.resume();
  }

  void _cancelTravel() {
    _travelTimer?.cancel();
    _travelTimer = null;
  }

  Future<void> _apply(ScanDirection direction, double speed) async {
    // A GRAB is a scrub and is always stepped, even at a speed the engine
    // could really play. Apple's scrub is silent and so is this: handing the
    // first half second of a hold to real 2x playback with audio, then
    // yanking it away the moment the ramp passes `maxRealRate`, would put an
    // audio dropout and a mode change inside one continuous gesture. A TAP to
    // 2x still gets real playback with sound, which is where it belongs.
    final canPlayReal = !_ramping &&
        direction == ScanDirection.forward &&
        speed <= _target.maxRealRate;
    // Say out loud which rung this is, before anything else happens.
    //
    // TiVo gives the ladder four sounds of its own: a cue per step up and one
    // for stepping down (HME resource ids 34, 35, 36 and 33). This ladder has
    // six rungs (five until 2026-09-26) and, until 2026-09-14, no feedback
    // but a label changing --
    // which at ten feet, on a television, for this audience, is no feedback.
    //
    // Fired here rather than at the two call sites so both hosts get it from
    // one place and cannot drift apart. Fired on the PRESS, which is the
    // honest approximation available today: nothing reports an achieved
    // cadence back yet, so a rung the decoder cannot sustain still makes its
    // sound. See LiveSoundCues.speedUp.
    _announceRung(direction, speed);
    _cancelStepping();
    if (canPlayReal) {
      // Real playback at that rate, with sound, until the edge.
      //
      // LEAVING A HELD SCAN COMMITS THE PREVIEW FIRST. A held scan parks the
      // engine on the frame it started from and moves only a position and a
      // still; stepping the ladder down into a rate the engine can really
      // play (128x, 32x, 8x, 4x, then 2x, one press of the opposite arrow
      // each) used to drop that position on the floor and play on at 2x
      // from the parked frame. Measured on the Apple TV 2026-09-24 08:00:
      // the preview had reached 1831 s, the engine was parked at 390.27 s,
      // and `MTV-RATE asked=2.0 ... pos=391056ms` shows the viewer put back
      // at 391 s, the whole fast-forward lost. Release, Select and Play all
      // went through [stop], which commits; this was the one way out of a
      // hold that did not. No snap-back: the ladder is being stepped, not
      // released, so the picture carries on from the marker itself.
      final held = _s.holdsPicture ? _virtualPosition : null;
      _virtualPosition = null;
      if (held != null) {
        _log('Scan: leaving the held picture for a real ${speed}x, '
            'committing the preview at ${held.inMilliseconds}ms first '
            '(engine parked at ${_target.position.inMilliseconds}ms)');
        await _commit(held);
      }
      await _target.resume();
      await _target.setRate(speed);
      state.value = ScanState(direction: direction, speed: speed);
      return;
    }
    // Stepped scan: pause (silence, still landings) and seek on a cadence.
    // Rate back to 1 before the pause, so the parked host's remembered rate
    // is 1 when it re-anchors the clock on each seek and on the resume.
    final hold = _target.holdsPictureForScan;
    // Stepping the speed mid-scan must not move the viewer. While holding,
    // the engine is still parked where the scan STARTED, so re-reading its
    // position here would throw the scrub back to the beginning on every
    // ladder change. Carry the held position instead. A fresh scan starts
    // from where the viewer was last sent, which is the engine's position
    // unless a seek of this scanner's own is still unreported ([_landing]).
    final wasHolding = hold && _s.holdsPicture;
    _virtualPosition = wasHolding
        ? (_virtualPosition ?? _referencePosition)
        : _referencePosition;
    await _target.setRate(1);
    await _target.pause();
    state.value = ScanState(
      direction: direction,
      speed: speed,
      byStepping: true,
      position: hold ? _virtualPosition : null,
    );
    _stepTimer = Timer.periodic(
      hold ? holdCadence : stepCadence,
      (_) => unawaited(_step()),
    );
  }

  Future<void> _step() async {
    if (_disposed || _busy || !_s.byStepping) return;
    _busy = true;
    try {
      var s = _s;
      final hold = s.holdsPicture;
      final from = _virtualPosition ?? _target.position;
      final cadence = hold ? holdCadence : stepCadence;
      if (_ramping) {
        // The grab climbing. Advanced by the tick rather than by wall clock
        // so the ramp is identical under a fake clock, and so a frame the app
        // failed to service does not silently become extra speed.
        _rampElapsed += cadence;
        final next = rampSpeedAt(_rampElapsed);
        if (next != s.speed) {
          _announceRung(s.direction, next);
          s = s.copyWith(speed: next);
          state.value = s;
          _probe('ramp');
        }
      }
      final delta = Duration(
        microseconds: (cadence.inMicroseconds * s.speed).round(),
      );
      var to = s.direction == ScanDirection.forward ? from + delta : from - delta;
      final start = _target.seekableStart;
      final end = _target.seekableEnd;
      if (s.direction == ScanDirection.rewind) {
        if (start != null && to <= start) {
          // The scan ENDS here, and until 2026-09-19 it ended invisibly: the
          // MTV-SCAN lines simply stopped mid-climb with no line saying why,
          // so "the cues stopped" and "the scan ran out of programme" looked
          // identical in the log. They are not the same thing and only one
          // of them is a defect.
          _probe('start-stop');
          _ramping = false;
          _cancelStepping();
          await _commit(start);
          state.value = const ScanState(stoppedAtStart: true);
          await _target.resume();
          state.value = const ScanState();
          return;
        }
      } else if (end != null && to >= end - edgeStopMargin) {
        // See 'start-stop' above: the far edge kills the scan just as
        // silently, and on a short item it is reached long before the top
        // rungs, which is why a 390 s vista can never announce 128x.
        _probe('edge-stop');
        _ramping = false;
        _cancelStepping();
        if (_target.isLive) {
          _landing = end;
          _landingTicks = 0;
          await _target.seekToEnd();
        } else {
          await _commit(end);
        }
        state.value = const ScanState(stoppedAtEdge: true);
        await _target.resume();
        state.value = const ScanState();
        return;
      }
      final floor = _floor;
      if (to < floor) to = floor;
      _virtualPosition = to;
      if (hold) {
        // Nothing is seeked here. The picture stays on the frame the scan
        // started from and the host draws `position`: the marker moves, a
        // cache-backed still follows it, and the engine is left alone until
        // `stop` commits one seek. This is stepped still pictures, not
        // playback running backwards; there is no reverse decode to use.
        state.value = s.copyWith(position: to);
      } else {
        await _commit(to);
      }
    } finally {
      _busy = false;
    }
  }

  /// Real-rate forward play must not run through the live edge: the engine
  /// would stall against it. Drop to 1x at the edge and say so once.
  void _onTargetChanged() {
    _ageLanding();
    final s = _s;
    if (!s.isScanning || s.byStepping || s.direction != ScanDirection.forward) {
      return;
    }
    final end = _target.seekableEnd;
    if (end == null) return;
    final reached = _target.atLiveEdge ||
        end - _target.position <= edgeStopMargin;
    if (!reached) return;
    unawaited(() async {
      await _target.setRate(1);
      state.value = const ScanState(stoppedAtEdge: true);
      state.value = const ScanState();
    }());
  }

  /// One state tick against [_landing]: the engine has either reported the
  /// landing (within [landingTolerance]), and its position is the truth
  /// again, or it has had [landingGraceTicks] to and the landing is let go.
  void _ageLanding() {
    final landing = _landing;
    if (landing == null) return;
    if ((_target.position - landing).abs() <= landingTolerance ||
        ++_landingTicks >= landingGraceTicks) {
      _landing = null;
      _landingTicks = 0;
    }
  }

  void _cancelStepping() {
    _stepTimer?.cancel();
    _stepTimer = null;
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _cancelStepping();
    _cancelTravel();
    _target.changes.removeListener(_onTargetChanged);
    state.removeListener(_syncAudioLink);
    LiveSoundCues.holdAudioLink(this, false);
    state.dispose();
  }
}
