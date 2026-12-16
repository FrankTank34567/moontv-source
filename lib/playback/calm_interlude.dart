/// Putting a Calm clip on the screen instead of an advert break, and, far
/// more importantly, getting the programme back afterwards.
///
/// WHAT THE PLAYBACK PATH HERE CAN ACTUALLY DO, measured 2026-09-19 before
/// any of this was designed. The main surface holds a single
/// `AetherPlayerWrapper` (`tvos/Runner/Playback/AppleTvVideoChannel.swift`,
/// `present`), and that wrapper drives a process-wide
/// `AetherPlayerWrapper.sharedEngine()`. `media_kit`'s Apple libraries are
/// deliberately excluded from this fork (pubspec.yaml, the comment above
/// `media_kit_libs_android_video`) and `video_player` is there for Tizen, so
/// that one shared engine is the only thing THIS screen can put a picture on.
///
/// CORRECTED 2026-09-20. This comment used to say Apple TV has exactly ONE
/// decoder and that a second player instance is impossible. THAT IS FALSE,
/// and shipped code disproves it: `AppleTvLivePreviewChannel`
/// (`tvos/Runner/AppleTvPreviewChannel.swift`) constructs its own
/// `AetherEngine()` for the guide's corner preview and decodes a second
/// channel alongside the one playing behind the guide. `AetherEngine.init()`
/// is public and nothing in it is a process singleton. So a second instance
/// IS available. What it costs is a full second software decode, which is why
/// the interlude does not take one, but anyone extending this file should
/// weigh that cost rather than assume the option away.
///
/// The mechanism this file is actually built on is `setSource`: the shared
/// wrapper is re-pointed at a new URL in place, and the `moonfin/aether_video`
/// platform view stays bound to the same engine throughout. So the picture
/// surface never goes away, the Flutter route never changes, and the overlay
/// keeps drawing over the top. Point the one engine at the clip, then point
/// it back.
///
/// WHICH MEANS THE RETURN IS THE FEATURE. Leaving is one method call and it
/// cannot really fail. Coming back is a second open of the programme's
/// stream, and if it does not happen a household has lost their show and
/// will not know why. Two decisions follow from that and neither is
/// negotiable:
///
///   1. The break is only taken when the programme can be put back with NO
///      server round trip: the same static URL the engine already has, at a
///      new start position. That is [CalmInterludeRefusal.programmeNotReplayable].
///      A transcoded or remuxed stream is positioned server side, so
///      replaying its URL would land the viewer somewhere else or on a
///      session the server has already reaped. Those breaks are left to the
///      skipping settings and the adverts play as recorded.
///   2. Four independent things return the viewer, listed on [start]. Not
///      one of them depends on the clip behaving. A vista ENDING is not one
///      of them and has not been since 2026-09-19: the answer to Calm
///      running out mid-break is a fresh vista, never the adverts the break
///      is still made of. See [CalmInterludeController.noteClipEnded].
///
/// NOTHING HERE IS REPORTED TO THE SERVER. The clip is played from a plain
/// static stream URL with no PlaybackInfo behind it, so there is no play
/// session, no start report, no progress report and no stop report naming
/// the clip. The server is never told a vista was watched, and cannot
/// leave a resume point on one. The programme's own reporting is frozen for
/// the length of the break (`PlaybackManager.freezeReporting`) so a tick
/// cannot write the clip's position against the programme either. See
/// `calm_interlude_test.dart`.
library;

import 'dart:async';

import '../util/mtv_probe.dart';

/// The shortest break worth filling.
///
/// A vista that appears and is gone again before the viewer has looked up is
/// worse than the advert it replaced: it reads as the television glitching.
/// The skipping path's own floors are one and three seconds, which are the
/// right numbers for a button appearing; they are the wrong numbers for
/// replacing the picture. A real advert break is ninety seconds and up, so
/// ten seconds excludes nothing real and excludes every mis-detection.
const Duration kCalmMinimumBreak = Duration(seconds: 10);

/// The longest break this will treat as real.
///
/// A commercial segment longer than this is a detection fault, not a break,
/// and filling it would take the programme off the screen for a quarter of
/// an hour. The adverts playing as recorded is the better wrong answer.
const Duration kCalmMaximumBreak = Duration(minutes: 15);

/// How close to the end of the programme a break may sit and still be filled.
///
/// Returning to a point at or past the end puts the player straight into
/// completion and the next episode, which is not what a break means.
const Duration kCalmEndOfProgrammeMargin = Duration(seconds: 2);

/// Why a break was left to the skipping settings rather than filled.
///
/// Every one of these is a normal answer that ends with the adverts playing
/// exactly as they were recorded. None of them is an error, and none of them
/// reaches the viewer in words. They are named separately so the probe line
/// can say which one happened, because "no Calm appeared" has nine causes
/// and from outside the app they look identical -- the same lesson
/// `MediaSegmentService` learned when its silent catch made "no skip button"
/// and "the server refused" the same event.
enum CalmInterludeRefusal {
  /// Nothing refused it.
  none,

  /// A break is already being filled. Cannot happen from one position
  /// stream, but a re-entrant tick must not start a second engine swap.
  alreadyRunning,

  /// The two settings, laid over each other, say the break is not ours.
  settingSaysNo,

  /// The selection engine returned [CalmNothingToPlay]. A normal answer.
  nothingChosen,

  /// The segment ends at or before it starts. Nothing to fill.
  breakBoundsUnusable,

  /// Shorter than [kCalmMinimumBreak].
  breakTooShort,

  /// Longer than [kCalmMaximumBreak].
  breakTooLong,

  /// The break runs to the end of the programme, so there is nothing to
  /// come back to.
  breakPastTheEnd,

  /// The programme's stream cannot be reopened at a new position without
  /// asking the server, so the return could fail. See the note at the top
  /// of this file.
  programmeNotReplayable,

  /// No playable address could be built for the chosen clip.
  noClipToPlay,
}

/// What put the viewer back in the programme.
enum CalmReturnReason {
  /// The break's own length elapsed. The ordinary case, and the one path
  /// that depends on nothing but a timer.
  breakEnded,

  /// The vista reached its own end IN THE LAST SECOND OF THE BREAK, and
  /// only then.
  ///
  /// A vista running out used to be a reason to put the programme back on,
  /// and the owner overruled that on 2026-09-19: "the vista ending shouldnt be
  /// one, shouldnt it just pull from a different one?" He is right. The
  /// break has not finished, so the programme's return would be early and
  /// the household would have been handed back into an advert break that is
  /// still running. The answer to a vista ending is MORE CALM: a fresh one,
  /// or failing that the same one round again. See [noteClipEnded].
  ///
  /// What is left here is the one case where more Calm would be worse than
  /// none: an end inside [_swapFloor] of the break's own deadline, where
  /// pointing the shared engine at a new clip would be a `setSource`
  /// racing the restore that is about to be issued. Ending at most a second
  /// early is under the resolution of anything on the screen; wedging the
  /// one engine this screen draws from is not.
  clipEnded,

  /// The clip errored, or never produced a frame.
  clipFailed,

  /// The viewer pressed the control, or pressed Back.
  viewerAsked,

  /// The screen is going away, or the programme changed underneath us.
  cancelled,

  /// A restart of the picture that could not wait (a player error, a live
  /// quality ladder lost; the A12, 2026-11-27): the break ends properly, the
  /// programme back at [CalmInterludeController.returnTo], and that return
  /// is the restart. Every restart that CAN wait waits for the break to end
  /// (`PlaybackManager.automaticReopenHold`).
  restartNeeded,
}

/// How much of the break is actually left to fill, from [playFrom].
///
/// A viewer who arrives in a break by seeking is halfway through it, and the
/// clip is cut out at the break's END, so what matters everywhere -- the
/// length asked of the selection engine, the length the clip is held for,
/// and the floor below which this is not worth doing -- is what remains, not
/// what the segment measures.
Duration calmBreakRemaining({
  required Duration breakStart,
  required Duration breakEnd,
  required Duration playFrom,
}) {
  final from = playFrom > breakStart ? playFrom : breakStart;
  final left = breakEnd - from;
  return left < Duration.zero ? Duration.zero : left;
}

/// Whether a break can be filled, decided from values alone.
///
/// Pure arithmetic over a handful of facts, so every refusal is pinned in a
/// unit test rather than inferred from a pumped widget.
CalmInterludeRefusal calmInterludeRefusal({
  required bool planPlaysCalm,
  required bool haveClip,
  required bool haveClipUrl,
  required bool programmeIsReplayable,
  required bool alreadyRunning,
  required Duration breakStart,
  required Duration breakEnd,
  required Duration playFrom,
  required Duration programmeDuration,
}) {
  if (alreadyRunning) return CalmInterludeRefusal.alreadyRunning;
  if (!planPlaysCalm) return CalmInterludeRefusal.settingSaysNo;
  if (breakEnd <= breakStart) return CalmInterludeRefusal.breakBoundsUnusable;

  final length = calmBreakRemaining(
    breakStart: breakStart,
    breakEnd: breakEnd,
    playFrom: playFrom,
  );
  if (length < kCalmMinimumBreak) return CalmInterludeRefusal.breakTooShort;
  if (breakEnd - breakStart > kCalmMaximumBreak) {
    return CalmInterludeRefusal.breakTooLong;
  }

  // Zero means the engine has not reported a length yet, which an
  // in-progress recording never does. Unknown is not "nothing there": that
  // conflation is the one written up on `offersStartOver`, and reading it
  // the other way here would switch the feature off for every recording.
  if (programmeDuration > Duration.zero &&
      breakEnd >= programmeDuration - kCalmEndOfProgrammeMargin) {
    return CalmInterludeRefusal.breakPastTheEnd;
  }

  if (!programmeIsReplayable) {
    return CalmInterludeRefusal.programmeNotReplayable;
  }
  if (!haveClip) return CalmInterludeRefusal.nothingChosen;
  if (!haveClipUrl) return CalmInterludeRefusal.noClipToPlay;
  return CalmInterludeRefusal.none;
}

/// The address the engine is given for a Calm clip, or null when one cannot
/// be built.
///
/// A PLAIN STATIC FILE, AND THAT IS THE POINT. This deliberately does not go
/// through PlaybackInfo. No PlaybackInfo means no play session, which means
/// there is no session for the server to attach a resume point to and
/// nothing that could ever mark a vista as watched. It is the same address
/// `DownloadService._buildStaticVideoStreamUrl` already uses for a file this
/// app fetches whole, so it is not a new way of talking to the server.
///
/// It also keeps the promise the library service makes: a break costs the
/// server one file read and no bookkeeping at all.
String? calmClipStreamUrl({
  required String baseUrl,
  required String? accessToken,
  required String clipId,
}) {
  if (baseUrl.isEmpty || clipId.isEmpty) return null;
  final token = accessToken;
  if (token == null || token.isEmpty) return null;
  final trimmed = baseUrl.endsWith('/')
      ? baseUrl.substring(0, baseUrl.length - 1)
      : baseUrl;
  final query = <String, String>{
    'Static': 'true',
    'ApiKey': token,
  }.entries
      .map((e) => '${e.key}=${Uri.encodeQueryComponent(e.value)}')
      .join('&');
  return '$trimmed/Videos/${Uri.encodeComponent(clipId)}/stream?$query';
}

/// Hands the engine the clip, seeked to [startOffset].
typedef CalmClipPlayer = Future<void> Function(Duration startOffset);

/// Puts the programme back on the engine at [at].
typedef CalmProgrammeRestorer = Future<void> Function(Duration at);

/// Asks for a FRESH vista to fill the [remaining] part of the break, and
/// puts it on the engine.
///
/// True means a different clip is now playing. False is a normal answer and
/// means the caller had nothing to offer -- an empty library, everything out
/// of its date window, no address, or an engine that refused the clip. It is
/// never an error and it never returns the viewer on its own: the caller of
/// this wraps the vista it already has instead.
typedef CalmNextVista = Future<bool> Function(Duration remaining);

/// Runs one Calm interlude and, above everything else, ends it.
///
/// Knows nothing about widgets, channels, servers or preferences: it is
/// given two functions and told how long the break is. That is what lets the
/// return paths be pinned with a fake clock instead of a television.
class CalmInterludeController {
  CalmInterludeController({
    required CalmClipPlayer playClip,
    required CalmProgrammeRestorer restoreProgramme,
    required void Function() onChanged,
    CalmNextVista? nextVista,
    void Function()? onRestoreIssued,
    void Function()? onReturnFailed,
    this.firstFrameGrace = const Duration(seconds: 12),
    this.returnTimeout = const Duration(seconds: 6),
  })  : _playClip = playClip,
        _restoreProgramme = restoreProgramme,
        _onChanged = onChanged,
        _nextVista = nextVista,
        _onRestoreIssued = onRestoreIssued,
        _onReturnFailed = onReturnFailed;

  final CalmClipPlayer _playClip;
  final CalmProgrammeRestorer _restoreProgramme;
  final void Function() _onChanged;

  /// Where a fresh vista comes from when the one playing runs out. Null
  /// means the caller cannot choose a second one, and a vista that ends is
  /// simply wrapped round to its own beginning.
  final CalmNextVista? _nextVista;

  /// The engine has been handed the programme back. NOT that it is playing
  /// it yet: proving that is the caller's job, because only the caller can
  /// see the engine's own position.
  final void Function()? _onRestoreIssued;

  final void Function()? _onReturnFailed;

  /// How long the clip has to produce its first frame before the interlude
  /// gives up on it. A clip whose file has moved or whose library the server
  /// will not serve never reports a position at all, and without this the
  /// viewer would sit in front of a black screen for the length of the
  /// break.
  final Duration firstFrameGrace;

  /// How long one attempt at the return may take before it is abandoned and
  /// retried. A method channel that never answers must not be the end of it,
  /// and without this a hung `setSource` would be the end of the programme.
  final Duration returnTimeout;

  /// How close to the break's own deadline a vista may end and still be
  /// answered with another one.
  ///
  /// Inside this, a `setSource` for a fresh vista would be racing the
  /// `setSource` that puts the programme back, on the one shared engine this
  /// screen draws from. Two source swaps in flight together is how a player
  /// ends up wedged, and a household with a wedged player has lost the
  /// programme, which is worse than any advert.
  static const Duration _swapFloor = Duration(seconds: 1);

  bool _running = false;
  bool _offersSkip = false;
  /// The selection engine's word for "this clip is shorter than the break".
  ///
  /// It no longer decides anything. It used to gate the wrap in
  /// [noteClipEnded]; since a clean end is always answered with more Calm
  /// there is no longer a question to gate, and wrapping is the fallback
  /// for every clip rather than only a short one. It is kept because a
  /// vista that was SAID to cover the break and ended anyway is a different
  /// fact from one that was always going to run out, and a probe line that
  /// confused the two would cost an hour of looking at the wrong library.
  bool _loop = false;
  bool _sawClipFrame = false;

  /// True while a fresh vista is being asked for and put on the engine.
  ///
  /// The completion stream is the engine's, not ours, and nothing promises
  /// it reports a clip's end exactly once. Two ends arriving together must
  /// not put two clips on the decoder.
  bool _swapping = false;
  Duration _returnTo = Duration.zero;
  DateTime? _startedAt;
  Duration _playFor = Duration.zero;
  CalmReturnReason? _lastReason;

  Timer? _breakTimer;
  Timer? _firstFrameTimer;

  /// True while a clip is on the engine in place of the programme.
  bool get isRunning => _running;

  /// True when a control out of the break is drawn. False is the owner's "Yes,
  /// always": deliberately nothing to press. Back still works either way,
  /// and that is the host's business, not this class's.
  bool get offersSkip => _offersSkip;

  /// Where the programme is being put back to.
  Duration get returnTo => _returnTo;

  /// When this interlude began, or null when none is running.
  ///
  /// With [endsAt] this is the whole of what the screen needs to draw how
  /// much longer: two absolute instants, fixed when the break started, from
  /// which the fraction left is pure arithmetic. Nothing about the clip is
  /// in it, which is the point -- a vista that ends and is replaced by a
  /// fresh one moves neither of them, so the ring the viewer is watching
  /// cannot restart when the picture changes.
  DateTime? get startedAt => _running ? _startedAt : null;

  /// The instant the break's own timer will fire, or null when no interlude
  /// is running.
  ///
  /// THE ONE HONEST DEADLINE, and the only thing on the screen may count
  /// down to it. It is derived from the very same two values [_breakTimer]
  /// was armed from, so it cannot drift from it: that timer is the path
  /// that depends on nothing but the clock, and the three other endings
  /// listed on [start] are all strictly EARLIER than it. That makes this a
  /// ceiling rather than a prediction, and anything drawn from it has to be
  /// honest about being one.
  DateTime? get endsAt {
    final started = _startedAt;
    if (!_running || started == null || !_endKnown) return null;
    return started.add(_playFor);
  }

  /// False while the break's end is not known yet (a break on live
  /// television found while it is still running, `live_calm.dart`): the
  /// timer is then a ceiling, not a promise, and no end time is shown
  /// ([endsAt] is null). [retime] may move it either way until the end is
  /// known; from then on only [extendTo]'s "never shorter" applies.
  bool get endKnown => _endKnown;
  bool _endKnown = true;

  /// What ended the last interlude, for the probe and for a test.
  CalmReturnReason? get lastReason => _lastReason;

  /// Starts the interlude. [playFor] is the break's length, [returnTo] the
  /// position in the programme the viewer is owed back.
  ///
  /// FOUR INDEPENDENT THINGS END THIS, and no two of them share a cause:
  ///
  ///   1. [_breakTimer], armed here for [playFor]. Depends on nothing but
  ///      the clock. If the clip never starts, never ends, never errors and
  ///      never reports anything at all, this still fires and the viewer is
  ///      back in the programme at the end of the break. It is the one that
  ///      cannot be starved, and it is the reason a clip that hangs for
  ///      ever is a break of black screen rather than a lost programme.
  ///   2. [noteClipFailed], from the engine's error stream, and from a clip
  ///      the engine refuses outright.
  ///   3. [firstFrameGrace], for the failure that arrives as silence rather
  ///      than as an error: a file that has moved, or a library the server
  ///      will not serve, reports nothing at all. RE-ARMED ON EVERY VISTA,
  ///      not only the first, so a fresh one that turns out to be dead is
  ///      caught exactly as the first one would have been.
  ///   4. [viewerAsked], from the control and from Back.
  ///
  /// THERE WERE FIVE UNTIL 2026-09-19 AND THE OWNER REMOVED ONE. A vista reaching
  /// its own end used to put the programme back on. It should not: the
  /// break is still running, so the viewer would be handed back into the
  /// adverts this feature exists to replace. [noteClipEnded] now answers a
  /// clean end with more Calm and never with the programme, bar the one
  /// second at the very end of the break where a source swap would race the
  /// restore. What is on the engine is no longer allowed to decide when the
  /// viewer goes home; only the clock, a real failure, and the viewer are.
  ///
  /// All four land on the same [_finish], which is idempotent, so two firing
  /// together cannot restore twice. [_restoreWithRetry] then takes over, and
  /// it has a timeout and a second attempt of its own, so a `setSource` that
  /// hangs or throws is not the end of it either.
  ///
  /// A FURTHER NET LIVES OUTSIDE THIS CLASS, in the host: it waits for the
  /// engine to be seen back at [returnTo], gives up after five seconds, and
  /// either way hands the programme to the shipped failure card, whose own
  /// stall and ended sensors already know how to reopen a recording. This
  /// class cannot see the engine, so it cannot do that job and does not
  /// pretend to.
  ///
  /// THERE WAS A SEVENTH AND IT WAS REMOVED. A watchdog armed for
  /// [playFor] plus a grace, meant to re-issue a return that never landed.
  /// The pin run on 2026-09-19 could not make a single test go red by
  /// deleting it, and reading it back showed why: every path it claimed to
  /// cover is already taken by the break timer or by the retry loop, and
  /// its one remaining branch was unreachable. A dead line in a safety path
  /// is worse than no line, because it reads as protection.
  void start({
    required Duration playFor,
    required Duration returnTo,
    required Duration startOffset,
    required bool loop,
    required bool offerSkip,
    bool endKnown = true,
    DateTime? now,
  }) {
    if (_running) return;
    _running = true;
    _endKnown = endKnown;
    _offersSkip = offerSkip;
    _loop = loop;
    _returnTo = returnTo;
    _playFor = playFor;
    _sawClipFrame = false;
    _lastReason = null;
    _startedAt = now ?? DateTime.now();

    mtvProbe(
      'MTV-CALM interlude start for=${playFor.inSeconds}s '
      'returnTo=${returnTo.inSeconds}s offset=${startOffset.inSeconds}s '
      'loop=$loop skip=$offerSkip',
    );

    _breakTimer = Timer(playFor, () => _finish(CalmReturnReason.breakEnded));
    _armFirstFrameGrace();

    _onChanged();
    unawaited(_issueClip(startOffset));
  }

  Future<void> _issueClip(Duration startOffset) async {
    try {
      await _playClip(startOffset);
    } catch (e) {
      mtvProbe('MTV-CALM clip refused: $e');
      _finish(CalmReturnReason.clipFailed);
    }
  }

  /// Gives the vista now being issued its own [firstFrameGrace].
  ///
  /// CALLED FOR EVERY VISTA AND NOT ONLY THE FIRST. Before 2026-09-19 a clip
  /// that wrapped round reset [_sawClipFrame] and never re-armed this, so a
  /// second lap that produced no frame was caught by nothing but the break
  /// timer and the household watched a black screen for the rest of the
  /// break. A fresh vista makes that far more likely, because it is a
  /// different file and a different thing the server may refuse.
  void _armFirstFrameGrace() {
    _firstFrameTimer?.cancel();
    _firstFrameTimer = Timer(firstFrameGrace, () {
      if (!_running || _sawClipFrame) return;
      mtvProbe('MTV-CALM no first frame within ${firstFrameGrace.inSeconds}s');
      _finish(CalmReturnReason.clipFailed);
    });
  }

  /// The engine reported a position inside the clip. Proof of life, and the
  /// only thing that disarms [firstFrameGrace].
  void noteClipFrame() {
    if (!_running || _sawClipFrame) return;
    _sawClipFrame = true;
    _firstFrameTimer?.cancel();
    _firstFrameTimer = null;
  }

  /// The vista reached its own end. THE ANSWER IS MORE CALM, NOT THE
  /// PROGRAMME.
  ///
  /// the owner, 2026-09-19: "the vista ending shouldnt be one, shouldnt it just
  /// pull from a different one?" The break is still running, so putting the
  /// programme back would hand the household into the adverts this whole
  /// feature exists to replace. So a clean end asks for a FRESH vista for
  /// what is left of the break, which is also more varied than the wrap
  /// that used to happen here and has no end-to-start seam in it at all.
  ///
  /// THE LADDER, AND EVERY RUNG OF IT IS REACHABLE:
  ///
  ///   1. A fresh vista, through [CalmNextVista]. The ordinary answer.
  ///   2. Failing that -- an empty library, everything out of its date
  ///      window, no address, an engine that refused it, or no chooser
  ///      wired at all -- the vista that just ended goes round again from
  ///      its own beginning, which is the seam its author minimised. Worse
  ///      than a fresh one, far better than the adverts.
  ///   3. Failing even that, [_issueClip] throws, and that is a real
  ///      failure: [CalmReturnReason.clipFailed], and the viewer goes home
  ///      rather than sitting in front of a black screen.
  ///
  /// The one end that still returns the viewer is one inside [_swapFloor]
  /// of the break's own deadline, where a swap would be a second
  /// `setSource` racing the restore on the single decoder this platform
  /// has. See [CalmReturnReason.clipEnded].
  ///
  /// EVERY OTHER RETURN PATH SURVIVES A SWAP. The break timer was never
  /// touched. The error stream is the engine's and is still subscribed.
  /// [_armFirstFrameGrace] is re-armed here, so a fresh vista that never
  /// produces a frame is caught in twelve seconds exactly as the first one
  /// would have been. And the viewer's control never stopped working.
  void noteClipEnded({DateTime? now}) {
    if (!_running || _swapping) return;
    final left = _remaining(now);
    if (left < _swapFloor) {
      _finish(CalmReturnReason.clipEnded);
      return;
    }
    unawaited(_swapVista(left));
  }

  /// A fresh vista for the rest of the break, or the last one round again.
  Future<void> _swapVista(Duration left) async {
    _swapping = true;
    // The new vista gets its own twelve seconds to show a frame, and it is
    // armed BEFORE the ask so a chooser that hangs is covered too.
    _sawClipFrame = false;
    _armFirstFrameGrace();
    var placed = false;
    try {
      placed = await (_nextVista?.call(left) ?? Future<bool>.value(false));
    } catch (e) {
      mtvProbe('MTV-CALM fresh vista threw: $e');
    }
    _swapping = false;
    // Something ended the break while we were asking. The engine is being
    // handed the programme; do not put a vista on top of it.
    if (!_running) return;
    if (placed) {
      mtvProbe('MTV-CALM fresh vista, ${left.inSeconds}s of break left '
          '(the last one was ${_loop ? 'short of' : 'said to cover'} it)');
      return;
    }
    mtvProbe('MTV-CALM nothing fresh to play, wrapping the last vista, '
        '${left.inSeconds}s left');
    unawaited(_issueClip(Duration.zero));
  }

  /// The break turned out LONGER than it was known to be when this
  /// interlude started: hold the Calm for [playFor] from the start instead,
  /// and put the programme back at [returnTo].
  ///
  /// Only live television needs this (`lib/playback/live_calm.dart`): a
  /// break there is found while it is still running, and its end moves
  /// later as more commercials arrive. A finished recording's breaks are
  /// fixed before it is opened, so nothing there calls it.
  ///
  /// NEVER SHORTER. A read that says the break ends sooner is ignored: the
  /// timer that is already armed is the promise the ring on screen is
  /// drawn from, and bringing the programme back into what may still be a
  /// commercial is the one mistake this feature exists to avoid. Returns
  /// true when the break was extended.
  ///
  /// The break timer is re-armed from the SAME start instant, so [endsAt]
  /// stays exactly the instant the timer will fire and the ring on screen
  /// simply has further to go.
  bool extendTo({
    required Duration playFor,
    required Duration returnTo,
    DateTime? now,
  }) {
    final started = _startedAt;
    if (!_running || started == null) return false;
    if (playFor <= _playFor || returnTo <= _returnTo) return false;
    _playFor = playFor;
    _returnTo = returnTo;
    _breakTimer?.cancel();
    final left = started.add(playFor).difference(now ?? DateTime.now());
    _breakTimer = Timer(
      left.isNegative ? Duration.zero : left,
      () => _finish(CalmReturnReason.breakEnded),
    );
    mtvProbe(
      'MTV-CALM interlude extended for=${playFor.inSeconds}s '
      'returnTo=${returnTo.inSeconds}s left=${left.inSeconds}s',
    );
    _onChanged();
    return true;
  }

  /// A break whose end was NOT known when this interlude started
  /// ([endKnown] false): the programme now comes back [playFor] after the
  /// start, at [returnTo], and with [endKnown] the countdown may be shown.
  ///
  /// Only live television over the hidden buffer needs this
  /// (`live_calm.dart`, [liveCalmBufferReturn]): the viewer reached a break
  /// at live, before its end existed, so the first timer is only a ceiling.
  /// Until the end is known the timer may move earlier as well as later;
  /// nothing on the screen was drawn from it. Once it is known, this is
  /// [extendTo]: never shorter. A [playFor] already past fires at once.
  /// Returns true when anything changed.
  bool retime({
    required Duration playFor,
    required Duration returnTo,
    required bool endKnown,
    DateTime? now,
  }) {
    final started = _startedAt;
    if (!_running || started == null) return false;
    if (_endKnown) {
      return extendTo(playFor: playFor, returnTo: returnTo, now: now);
    }
    if (playFor == _playFor && returnTo == _returnTo && !endKnown) {
      return false;
    }
    _playFor = playFor;
    _returnTo = returnTo;
    _endKnown = endKnown;
    _breakTimer?.cancel();
    final left = started.add(playFor).difference(now ?? DateTime.now());
    _breakTimer = Timer(
      left.isNegative ? Duration.zero : left,
      () => _finish(CalmReturnReason.breakEnded),
    );
    mtvProbe(
      'MTV-CALM interlude retimed for=${playFor.inSeconds}s '
      'returnTo=${returnTo.inSeconds}s left=${left.inSeconds}s '
      'endKnown=$endKnown',
    );
    _onChanged();
    return true;
  }

  /// The break being filled turned out SHORTER, or was taken back (review
  /// I3, 2026-11-22: a Pluto pod the proxy later ruled programme, a
  /// comskip break cut short): the programme comes back [playFor] after the
  /// start at [returnTo], earlier than before if need be, at once when that
  /// is already past. Unlike [retime], also once the end was known.
  bool shortenTo({
    required Duration playFor,
    required Duration returnTo,
    DateTime? now,
  }) {
    final started = _startedAt;
    if (!_running || started == null) return false;
    if (playFor >= _playFor && returnTo == _returnTo) return false;
    _playFor = playFor;
    _returnTo = returnTo;
    _endKnown = true;
    _breakTimer?.cancel();
    final left = started.add(playFor).difference(now ?? DateTime.now());
    _breakTimer = Timer(
      left.isNegative ? Duration.zero : left,
      () => _finish(CalmReturnReason.breakEnded),
    );
    mtvProbe(
      'MTV-CALM interlude shortened for=${playFor.inSeconds}s '
      'returnTo=${returnTo.inSeconds}s left=${left.inSeconds}s',
    );
    _onChanged();
    return true;
  }

  /// The engine could not play the clip.
  void noteClipFailed([Object? detail]) {
    if (!_running) return;
    mtvProbe('MTV-CALM clip failed: ${detail ?? 'no detail'}');
    _finish(CalmReturnReason.clipFailed);
  }

  /// The viewer pressed the control, or pressed Back.
  ///
  /// Deliberately the same [_finish] the break's own end uses, so the
  /// control does exactly what waiting would have done and cannot drift from
  /// it.
  void viewerAsked() {
    if (!_running) return;
    _finish(CalmReturnReason.viewerAsked);
  }

  /// A restart that cannot wait ([CalmReturnReason.restartNeeded]): the
  /// same [_finish] as the break's own end, so the card comes down and the
  /// programme is put back at [returnTo] exactly as waiting would have.
  void endForRestart(String why) {
    if (!_running) return;
    mtvProbe('MTV-CALM interlude ends for a restart that cannot wait: $why');
    _finish(CalmReturnReason.restartNeeded);
  }

  /// Back during a break, the manual override (the owner 2026-11-21: "pressing back
  /// easily gets out of each skipped commercial break and back to
  /// commercials, but doesn't turn off the feature"): Calm ends and the
  /// programme comes back at [at], the place that belongs to now (where the
  /// viewer would be had the break played), not at the break's end. That
  /// break is not covered again; the next one is.
  void viewerOverride(Duration at) {
    if (!_running) return;
    final began = _startedAt;
    final gone = began == null ? '-' : '${DateTime.now().difference(began).inSeconds}';
    mtvProbe('MTV-CALM override back: returnTo=${at.inSeconds}s '
        '(was ${_returnTo.inSeconds}s) after ${gone}s of Calm');
    _returnTo = at;
    _finish(CalmReturnReason.viewerAsked);
  }

  /// Gives up on the interlude WITHOUT putting the programme back.
  ///
  /// For the two cases where putting it back would be the wrong thing: the
  /// screen is being torn down, or a different item has started and the
  /// manager is already handing the engine something else. Restoring into
  /// either of those would be one source swap racing another, which is how
  /// a player ends up wedged.
  void abandon() {
    if (!_running) {
      _cancelTimers();
      return;
    }
    _running = false;
    _lastReason = CalmReturnReason.cancelled;
    _cancelTimers();
    mtvProbe('MTV-CALM interlude abandoned without restoring');
    _onChanged();
  }

  /// Drops the timers. For `dispose`.
  void dispose() {
    _running = false;
    _cancelTimers();
  }

  Duration _remaining(DateTime? now) {
    final started = _startedAt;
    if (started == null) return Duration.zero;
    final gone = (now ?? DateTime.now()).difference(started);
    final left = _playFor - gone;
    return left < Duration.zero ? Duration.zero : left;
  }

  void _cancelTimers() {
    _swapping = false;
    _breakTimer?.cancel();
    _breakTimer = null;
    _firstFrameTimer?.cancel();
    _firstFrameTimer = null;
  }

  void _finish(CalmReturnReason reason) {
    if (!_running) return;
    _running = false;
    _lastReason = reason;
    _cancelTimers();
    mtvProbe('MTV-CALM interlude end reason=${reason.name}');
    _onChanged();
    unawaited(_restoreWithRetry());
  }

  /// Puts the programme back, and will not take one failure for an answer.
  ///
  /// Reached from exactly one place, [_finish], which is guarded by
  /// [_running], so two returns can never race each other. There was a
  /// re-entrancy flag here for that; the pin run of 2026-09-19 could not
  /// make it matter and reading the call graph showed why, so it went the
  /// same way the watchdog did.
  Future<void> _restoreWithRetry() async {
    for (var attempt = 1; attempt <= 2; attempt++) {
      try {
        await _restoreProgramme(_returnTo).timeout(returnTimeout);
        _onRestoreIssued?.call();
        return;
      } catch (e) {
        mtvProbe('MTV-CALM return attempt $attempt failed: $e');
      }
    }
    mtvProbe('MTV-CALM RETURN FAILED TWICE at ${_returnTo.inSeconds}s');
    _onReturnFailed?.call();
  }
}

/// What proves a CALM! clip is on the screen (2026-11-23): a frame DRAWN on
/// the surface (the engine's first frame ready for display), never positions
/// alone. The A19, a clip beside a small picture: positions for minutes and
/// not one frame, the viewer looking at black with the card. Where the engine
/// cannot say (no surface, the widget suites' test doubles), positions, as
/// before. [kCalmClipFrameGrace] is how long a clip may take to draw.
bool calmProofIsDrawnFrame({required bool surfaceMode}) =>
    surfaceMode && !calmDrawnFrameProofOffForTests;

/// Widget suites whose engine doubles never draw (test/flutter_test_config).
bool calmDrawnFrameProofOffForTests = false;

/// A clip's first drawn frame normally comes 0.3 to 1 s after it is asked
/// for (A19 and A12 logs, 2026-11-22/23); with none in this long, Calm gives
/// way: alone, the programme comes back; beside pictures, the sound rule.
const Duration kCalmClipFrameGrace = Duration(seconds: 6);

