import 'dart:async';
import 'dart:math' show min;

import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../data/services/log_service.dart';
import '../../data/services/socket_handler.dart';
import '../adaptive_quality_service.dart';
import '../source_slow_notice.dart';
import 'apple_tv_cannot_play.dart';
import 'end_region_loop_guard.dart';

/// What the failure card says. [none] is the picture.
///
/// `channelDown` is the answer to a card that used to lie. An internet channel
/// that will not play was shown "Internet connection lost." whatever the cause,
/// because the old provisional card was set the moment the stream stalled and
/// nothing ever took it back down. the owner, 2026-09-20: "the internet connection
/// lost test card on IPTV channels may be a misnomer. im trying to play 3131,
/// but my connection is fine". `channelDown` is what the app knows once both
/// probes have answered: the house is fine and this one channel is not coming
/// through.
///
/// `serverLost` and `stalled` are the answer to the next one (the owner,
/// 2026-10-24): the remote site's Jellyfin was restarted on purpose while he
/// watched a LIBRARY episode of Starport Harbor, and the card said "Signal
/// lost. Check the antenna." A file from the library has nothing to do with
/// the antenna. Every source was given the same card for a file that stalled,
/// and only a definite "unreachable" from the probe ever changed it. Now:
///
///  * [stalled] is the plain card for a picture that stopped where nothing
///    more specific is known: the moment a failure is seen, while the server
///    is being asked (at most [PlaybackFailureController.kProbeTimeout]),
///    and for a film, an episode or a finished recording whose server answers.
///  * [serverLost] is the TV server itself gone (no answer from
///    `/System/Info/Public`, a refused or closed connection, a 5xx), for any
///    source. It has its own loop: the server is asked again on a short
///    backoff and the picture is brought back the moment it answers.
///  * [signalLost] is said only when the antenna can be the cause: an antenna
///    channel, or a recording still being made off the antenna, and only once
///    the server has answered, so the stream the tuner was feeding is what
///    broke.
enum PlaybackFailureState {
  none,
  stalled,
  signalLost,
  serverLost,
  channelDown,
  dataLimit,

  /// The television itself cannot play (`AppleTvCannotPlay`): the picture
  /// froze on its first frame with the engine at rate 1 and sound queued, or
  /// two plays died at the first frame with CoreMedia 'nope'. No reopen will
  /// change it, so nothing is retried; the card says what to do.
  deviceCannotPlay,

  /// THE PICTURE DROPPED OUT WHILE THE SOUND PLAYS ON (2026-11-26, the A19
  /// on KCCC: the station's own stream broke up overnight, the picture went
  /// to blocks and then black for 40 minutes while the sound played, and the
  /// kick could do nothing more). No new frame for
  /// [PlaybackFailureController.kPictureLostAfter] while the clock moved,
  /// and [PlaybackFailureController.kPictureLostReopens] reopens on this
  /// tune did not bring frames back. A quiet notice with Try again and a way
  /// to another channel; nothing is retried behind it, and a frame that
  /// comes back by itself takes it down.
  pictureLost,
}

/// Where the stream comes from, which decides what a stall means.
///
///  * [aerial]: a live antenna channel (a dotted number).
///  * [internet]: a live channel from the internet (IPTV, Pluto).
///  * [local]: a live channel made in the house (CALM! TV, anything tagged
///    `moontv:local`): no internet and no data budget.
///  * [recording]: a recording's file, finished, or made off the internet.
///  * [aerialRecording]: a recording still being made off the antenna, where
///    a stall at the edge can be the tuner losing the signal.
///  * [library]: a film or an episode from the library.
enum PlaybackSourceKind {
  aerial,
  internet,
  local,
  recording,
  aerialRecording,
  library;

  /// A file on the server: the longer stall threshold, and no data budget.
  bool get isFile =>
      this == recording || this == aerialRecording || this == library;

  /// Whether a stall with the server answering can be the antenna.
  bool get offTheAntenna => this == aerial || this == aerialRecording;
}

/// Thrown by a host's reopen closure when the stream could not be opened, so
/// the loop moves straight to its next delay instead of waiting out the proof
/// window.
class PlaybackReopenFailed implements Exception {
  const PlaybackReopenFailed();
  @override
  String toString() => 'PlaybackReopenFailed';
}

/// Decides when a running stream has failed, what the viewer is told, and
/// keeps trying to bring the picture back until it does.
///
/// Pure Dart: no widgets, `dart:async` timers only, so a test drives it under
/// `fakeAsync`. A host feeds it what the player reports ([noteBuffering],
/// [notePosition], [notePlaying], [notePlayerError], [noteBringup]), what
/// the viewer did ([noteViewerPaused]) and what the app itself did
/// ([noteAppBackgrounded]); it answers with [state].
///
/// Three rules decide that a stream has failed, all of them after a first
/// frame has been seen for this tune (bring-up has its own failure path in
/// every host and is not this controller's business):
///
///  * STALL: buffering, and the position has not moved for
///    [kLiveStallThreshold] (live) or [kRecordingStallThreshold] (a file).
///    "A first frame has been seen" means literally that for this rule --
///    see the doc comment on [_sawGenuinePicture], the field STALL actually
///    reads. The engine calling itself "playing" is not enough.
///  * ENDED: not playing, not buffering, no pause the viewer asked for, no
///    pause the app itself made on its way to the background, and the
///    position still for [kEndedThreshold]. For a recording only when
///    more than [kEndedRemainingFloor] of it is left, so the real end of a
///    film is never a failure.
///  * ERROR: a player error that cannot be recovered fails at once; one the
///    engine says it can recover from gets [kErrorGrace] to prove it by
///    moving the position, and fails if it does not.
///
/// Which card is shown: the plain [PlaybackFailureState.stalled] at once,
/// then the server is asked whether it answers, for EVERY source. No answer
/// is [PlaybackFailureState.serverLost], whatever was playing. With an
/// answer, the source decides: an antenna channel (or a recording still being
/// made off the antenna) has lost its signal; an internet channel is asked
/// whether the household's data budget still allows internet television (no,
/// and the reading is fresh: the budget is the reason) and otherwise is the
/// channel not answering; a channel made in the house is the channel not
/// coming through; a film, an episode or a finished recording stays the plain
/// card. The words for each pair are in `playback_failure_wording.dart`.
///
/// The server going away has its own loop ([PlaybackFailureState.serverLost]):
/// the server is asked again on [serverProbeDelayFor] (2, 3, 5, 8, then every
/// 10 s), and the moment it answers the host's reopen runs: a film, episode or
/// recording at the last position that moved, a channel re-tuned. After
/// [kServerLostChoicesAfter] without an answer [choicesOffered] goes true and
/// the host shows "Try again" ([tryAgainNow]) and "Back"; the loop keeps going
/// underneath. A reopen that fails with the server answering again is
/// classified by the source rule above, so the card never goes on blaming a
/// server that is back.
///
/// [serverLossOnly] is the phone's mode: the phone's players have their own
/// handling for everything else, so a stall or an error is only ever turned
/// into a card when the server does not answer.
///
/// Recovery is the loop: [retryDelayFor] seconds after a failure the host's
/// reopen closure is called, and if the position then advances by
/// [kProofAdvance] within [kProofWindow] (extended once by [kProofExtension])
/// the card clears and the picture is back with no button pressed. Otherwise
/// the next delay is waited, forever, capped at [kRetryCap]. The data-limit
/// state schedules nothing, because the answer will not change before the
/// date on the card.
///
/// The same proof runs the whole time the card is up, not only after a
/// reopen: a source that recovers on its own inside the backoff window takes
/// the card down at once and cancels the pending retry, so a programme that
/// had already come back is not torn down and re-tuned. The attempt count is
/// still held across it, so a source that flaps does not win a fresh
/// two-second delay out of a two-second recovery.
class PlaybackFailureController extends ChangeNotifier {
  static const Duration kLiveStallThreshold = Duration(seconds: 8);
  static const Duration kRecordingStallThreshold = Duration(seconds: 15);
  static const Duration kEndedThreshold = Duration(seconds: 5);
  static const Duration kEndedRemainingFloor = Duration(seconds: 5);
  static const Duration kErrorGrace = Duration(seconds: 12);

  /// FROZEN (the owner 2026-11-06 19:46 local time): an antenna channel on the software
  /// route, `[SWDiag] clk` frozen from the first frame, dclk 0.00, aLead
  /// 4.00 (sound queued), nothing enqueued, read or decoded, rate 1, no
  /// error; restarting the Apple TV and the receiver fixed it. The engine
  /// said playing, so no rule here fired and the picture sat still for good.
  ///
  /// The rule: the engine says playing, not buffering, no pause by the viewer
  /// or the app, and the position has NEVER moved on this tune, for this
  /// long since playing was first reported. Thirty seconds: an antenna tune
  /// shows its first frame within a few seconds of the engine saying
  /// playing, and the slowest cold join measured (an ErsatzTV seam, 18 s to
  /// the first byte) shows up as buffering or as a load still in flight, not
  /// as playing with a still clock; a channel marked slow to join keeps
  /// [kSlowJoinStallHold] instead. A live underrun is buffering, which
  /// disarms this. After a genuine picture the STALL and ENDED rules own a
  /// freeze, as before.
  static const Duration kFrozenThreshold = Duration(seconds: 30);

  /// WHAT MAKES A FROZEN PICTURE THE TELEVISION'S FAULT (review 2026-11-07,
  /// engine finding E-1, verified against the 11-06 report the same day).
  /// On the software route the engine holds its own clock for seconds (a
  /// live-edge underrun, the preroll after a seek or a resume); since engine
  /// 5941ed31 a hold that lasts a second is published as buffering, which
  /// disarms this rule. So a picture that is "playing, not buffering, still"
  /// for the whole window is one of two things: the box's clock not
  /// advancing, or a source that has not yet delivered enough to arm the
  /// clock. Nothing on this side tells them apart. In the 11-06 report the
  /// source delivered the whole time (the live edge went 120 s to 146 s
  /// while the position sat at 0 ms), so a moving edge or a growing queue is
  /// NOT a wait, and a rule that deferred on them could never raise the
  /// notice for the one wedge it was written for. The engine can tell: its
  /// clock armed and told to run, no hold, sound queued ahead of it, the
  /// renderer fine, and the clock still for 3 s is its wedge level
  /// ([noteClockWedgeSuspected], `AetherEngine.softwareClockWedgeSuspected`),
  /// the exact 11-06 reading (rate 1, aLead 4.00, nothing moving). That
  /// level at the end of the window is the notice; without it (the clock
  /// never armed: a starved start) it is the ordinary card and its reopen
  /// loop ([_fail]). A host that never feeds the level can therefore never
  /// raise the notice from this rule, only the card. The level alone is
  /// never enough: a system audio interruption reads the same to the engine,
  /// so the window, the position never having moved on this tune, and no
  /// pause or background stand between it and the notice. The queue
  /// ([noteBufferedAhead]) and the edge are logged beside the decision.

  /// STOPPED (the owner 2026-11-14, the A19 on 4fabce4d3: "live tv
  /// antenna pause without thinking it's paused when full screen I have to
  /// pause play to get it going again"; the same day two antenna pictures of
  /// four froze while two converted ones played on).
  ///
  /// The gap: every rule above that reads a still picture is either before
  /// the first genuine picture (FROZEN) or needs the engine to say buffering
  /// (STALL) or not playing (ENDED). A picture that had played and then
  /// stopped with the engine still saying "playing, not buffering" fell
  /// between all three, so nothing noticed and no card went up. The engine
  /// did know: on the software route its clock wedge level
  /// ([noteClockWedgeSuspected]) rose three seconds in (the 11-14 report,
  /// `[SWHost] clock wedge ... 3.80s of audio queued`, g1 at 08:51:01), and
  /// the level was read only by FROZEN, which a played picture never arms.
  ///
  /// Why the viewer's pause and play brought it back: the software route's
  /// master clock is an AVSampleBufferRenderSynchronizer, whose header says
  /// its rate "can also change at any time, without any action by the
  /// client". The engine's `pause()` stops it and its `play()` sets the
  /// rate again (`SoftwarePlaybackHost.play`, `audioOutput.setRate(lastRate)`
  /// inside `if pausedByHost`); a plain `play()` with no pause before it
  /// sets nothing, which is why only the pair revives it.
  ///
  /// The rule, only for a host that gives a [kick] (the two live hosts) and
  /// never in [serverLossOnly]: after a genuine picture, the engine saying
  /// playing and not buffering, no pause by the viewer or the app, no hold
  /// the host names ([heldOnPurpose]: LIVE CALM, a yielded tuner, the age
  /// card, the paused still), no quality restart waiting, and either the
  /// engine's clock wedge level rising, the position still for
  /// [kStoppedThreshold], or (where the engine counts the frames it shows,
  /// [noteFramesEnqueued]) no new frame for [kStoppedThreshold]. Then, in
  /// steps, each logged as an `MTV-STOP` line:
  ///  1. the kick: the viewer's pause and play, in place, with no card;
  ///     proved by the position moving on by [kProofAdvance] (and a new
  ///     frame, where frames are counted) within [kKickProofWindow];
  ///  2. a kick that did not prove, or a second stop within
  ///     [kStoppedAgainWithin] of the last step: the channel opened again
  ///     ([reopenAfterStop], the failure loop's own reopen by default), still
  ///     with no card, proved within [kStoppedReopenProofWindow];
  ///  3. a reopen that failed or did not prove, or a third stop inside the
  ///     window: the ordinary card and its loop ([_fail]).
  static const Duration kStoppedThreshold = Duration(seconds: 6);

  /// A PICTURE WHOSE CLOCK IS MOVING IS NOT DOWN (the owner 2026-11-14, the grid
  /// with BTN as one picture: "The sound stays on when I get the reconnecting
  /// messages, maybe it's just the overlay?"). The position is the playing
  /// stream's clock (on the box's own route the sound's clock itself), so
  /// while it has moved within this window no card goes up, whatever asked
  /// for one: a server probe that timed out on a busy server, a buffering
  /// report, a recoverable error, a bring-up that failed underneath. The
  /// failure is held, and goes up only if the clock then stands still for the
  /// window; a picture that goes on moving never shows it.
  static const Duration kStillMovingWindow = Duration(seconds: 3);
  static const Duration kKickProofWindow = Duration(seconds: 5);
  static const Duration kStoppedReopenProofWindow = Duration(seconds: 25);
  static const Duration kStoppedAgainWithin = Duration(minutes: 2);

  /// PICTURE LOST (2026-11-26, the A19 on KCCC at 04:34: blocks, then black
  /// with the sound playing for 40 minutes, the kick every two minutes
  /// "brought no new frame; the sound plays on, so nothing more"). A moving
  /// clock is still not a failure (see [kStillMovingWindow]), but frames
  /// that stay still this long while it moves are: the picture is gone, not
  /// paused. Then the channel is opened again, at most [kPictureLostReopens]
  /// times on one tune, each proved only by a NEW FRAME within
  /// [kStoppedReopenProofWindow] (the sound moving proves nothing here), and
  /// after that the [PlaybackFailureState.pictureLost] notice, with nothing
  /// retried behind it. Read only where frames are counted (the software
  /// route; Apple's player reports none) and never for a sound-only source,
  /// whose engine sends no frame count at all.
  static const Duration kPictureLostAfter = Duration(seconds: 60);
  static const int kPictureLostReopens = 2;

  /// BROKEN TIMELINE. The engine's live window says how far the playhead is
  /// behind live and how much the rewind buffer spans. A playhead further
  /// behind than the buffer spans, by more than this, is not a viewer who
  /// paused or rewound: the live edge leapt (a damaged timestamp read as the
  /// newest), the buffer behind it is empty, and a kick, a clamp to the
  /// buffer's start, a skip or Live all land in that hole. When the picture
  /// stops under such a window the channel is opened again at once, at live,
  /// with no kick first: through PICTURE LOST's reopens (proved by a new
  /// frame) while the sound plays, through STOPPED's reopen when the clock
  /// stood still too.
  static const Duration kBrokenTimelineSlack = Duration(minutes: 2);

  /// Pure decision for [kBrokenTimelineSlack]: false while either reading is
  /// unknown (a live session without a rewind buffer, a tick not seen yet).
  static bool liveTimelineBroken({
    required Duration? behind,
    required Duration? seekableSpan,
  }) {
    if (behind == null || seekableSpan == null) return false;
    return behind > seekableSpan + kBrokenTimelineSlack;
  }

  /// r7 (2026-10-30): a live STALL while the source is still delivering is a
  /// buffer wait, not a failure. "Still delivering" is the engine's live
  /// edge moving on by at least [kLiveEdgeAdvance] since the stall timer was
  /// armed: new segments are being made, so the picture is coming. The stall
  /// timer is re-armed instead of failing, at most [kLiveBufferWaitMaxRearms]
  /// times (8 s + 5 x 8 s = 48 s), after which the stall is a stall again.
  ///
  /// Why: the card's retry is a full re-tune (a new Jellyfin stream, a new
  /// upstream session, the live edge). On 10-27 a channel whose origin
  /// hiccupped was re-tuned every few minutes for an hour, and each re-tune
  /// threw away the engine's own in-place recovery that was already working.
  static const Duration kLiveEdgeAdvance = Duration(seconds: 1);
  static const int kLiveBufferWaitMaxRearms = 5;

  /// A live STALL while the slow-source card is up ([SourceSlowNotice]: the
  /// server says the channel's own source sends slower than it plays) waits
  /// on instead of reopening, at most this many more times (8 s + 4 x 8 s =
  /// 40 s), with the card saying why. Fable review 2026-11-14: Big Ten
  /// Network was reopened 22 times in 35 minutes; each reopen restarts the
  /// server's conversion and throws away the lead it had built, and the
  /// source was no faster for it.
  static const int kSlowSourceMaxRearms = 4;

  /// r7 pure decision for the stall timer: wait on, or fail.
  static bool liveStallIsBufferWait({
    required bool live,
    required Duration? edgeAtArm,
    required Duration? edgeNow,
    required int rearms,
  }) {
    if (!live || edgeAtArm == null || edgeNow == null) return false;
    if (rearms >= kLiveBufferWaitMaxRearms) return false;
    return edgeNow - edgeAtArm >= kLiveEdgeAdvance;
  }
  static const Duration kProofWindow = Duration(seconds: 10);
  static const Duration kProofAdvance = Duration(seconds: 1);

  /// How much longer a reopen that RETURNED (the server accepted the open)
  /// gets when its [kProofWindow] runs out with no picture, once per attempt:
  /// 25 s in all before the attempt counts as failed.
  ///
  /// DIAG-LIVE-STUTTER-CALM-BLACKOUT-2026-10-16, A2. A fresh ErsatzTV client
  /// joined just after a seam delivers its first byte 18 s or more after the
  /// open (measured on the wire). With ten seconds the first reopen was
  /// scored failed and torn down eight seconds before its picture would have
  /// arrived, and a second reopen was needed: the 11 s open/reopen pairs in
  /// Jellyfin's log, and a ~22 s blackout behind the card instead of one
  /// reopen. Nothing on screen changes for the extension; a stall card over a
  /// stream that is only late to start is the cold-join trap [_slowJoinHold]
  /// already records.
  static const Duration kProofExtension = Duration(seconds: 15);
  static const Duration kAttemptResetHold = Duration(seconds: 60);
  static const Duration kBudgetFreshness = Duration(seconds: 60);
  static const Duration kProbeTimeout = Duration(seconds: 4);
  static const Duration kRetryCap = Duration(seconds: 30);

  /// How long the STALL rule is held off after a tune on a slow channel
  /// ([setSlowJoin]). See [_slowJoinHold].
  static const Duration kSlowJoinStallHold = Duration(seconds: 60);

  /// The STALL rule's threshold for a restart the picture-quality service
  /// made ([noteQualityRestart]) until the restarted stream shows its first
  /// picture; then the ordinary threshold again.
  ///
  /// the owner 2026-11-07, the iPhone away on the antenna: every step up tore the
  /// old conversion down and opened a new one, and the 8-s rule fired before
  /// the new one could show anything (load at 20:59:35.1, the old encoding's
  /// delete back at 36.7, the playlist loaded at 45.6, STALL at 43.3). A
  /// restart is that slow by design, not broken: the manager waits up to
  /// 3 s for the old job to be stopped, and away a live conversion answers
  /// only with three 3-second segments made (about 9 s, plus the start of
  /// the encoder), then the playlist and the first segments cross a link
  /// with 170-210 ms round trips. The 11-07 restart needed 10.5 s to its
  /// playlist; twenty seconds is about twice that, still well short of the
  /// slow channel's [kSlowJoinStallHold], and only for this one restart: an
  /// ordinary tune keeps [kLiveStallThreshold].
  static const Duration kQualityRestartStallHold = Duration(seconds: 20);

  /// A step of the position larger than this while a quality restart waits
  /// for its picture is the new stream being placed (its start position),
  /// not a picture playing; the count starts again from there.
  static const Duration kQualityRestartPlaceJump = Duration(seconds: 3);

  /// 2, 4, 8, 16, 30, 30, 30 ... seconds.
  static Duration retryDelayFor(int attempt) {
    final raw = attempt < 6 ? (2 << attempt) : 1 << 30;
    return Duration(seconds: min(raw, kRetryCap.inSeconds));
  }

  /// How long the server-lost card stands before "Try again" and "Back" are
  /// offered (the owner, 2026-10-24: "after about 2 minutes").
  static const Duration kServerLostChoicesAfter = Duration(minutes: 2);

  /// The server-lost loop's own backoff: 2, 3, 5, 8, then every 10 seconds.
  /// Shorter than [retryDelayFor], because what is repeated is one small
  /// request, not a tune: a restart of the server takes about a minute, and
  /// the picture should be back within seconds of it answering, not up to
  /// thirty.
  static Duration serverProbeDelayFor(int attempt) {
    const steps = [2, 3, 5, 8, 10];
    return Duration(seconds: steps[min(attempt, steps.length - 1)]);
  }

  /// Stands in for the server in a host's widget test, where registering a
  /// whole client would change what the host does. Null in the app.
  @visibleForTesting
  static Future<bool> Function()? debugServerReachableOverride;

  /// One request to `/System/Info/Public`, bounded. True when the server
  /// answered; false when it refused, reset or closed the connection, sent a
  /// 5xx (Jellyfin answers 503 while it starts), or did not answer in time.
  /// Anything else (no client registered: a test) is thrown, which reads as
  /// "could not tell".
  static Future<bool> defaultServerReachable() async {
    final override = debugServerReachableOverride;
    if (override != null) return override();
    final client = GetIt.instance<MediaServerClient>();
    try {
      await client.systemApi.getPublicSystemInfo().timeout(kProbeTimeout);
      return true;
    } on DioException {
      return false;
    } on TimeoutException {
      return false;
    }
  }

  /// The session websocket's drops, when the app has one: a closed socket is
  /// the first thing a server restart does, before any player notices.
  static Stream<void>? defaultServerDrops() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<SocketHandler>()) return null;
    return getIt<SocketHandler>().drops;
  }

  /// The picture-quality service's restarts, when the app has one
  /// ([AdaptiveQualityService.restarts]).
  static Stream<void>? defaultQualityRestarts() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<AdaptiveQualityService>()) return null;
    return getIt<AdaptiveQualityService>().restarts;
  }

  /// Where a genuine picture is told (PLAY-12, review 2026-11-09): the
  /// picture-quality service, when the app has one, so Automatic at home
  /// counts no stall before this start's first picture
  /// ([AdaptiveQualityPolicy.notePicture]).
  static void Function()? defaultPictureSink() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<AdaptiveQualityService>()) return null;
    return getIt<AdaptiveQualityService>().notePicture;
  }

  /// The app's diagnostic log, when one is registered (A3, 2026-10-16: a
  /// report must say what this controller decided, and when, or a blackout
  /// behind the card cannot be told from a slow channel).
  static void defaultLog(String line) {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<LogService>()) return;
    getIt<LogService>().playback(line);
  }

  final Future<void> Function() _reopen;

  /// STOPPED's in-place kick (the viewer's pause and play), its reopen and
  /// the host's own holds (see [kStoppedThreshold]). The rule is off without
  /// a kick.
  final Future<void> Function()? _kick;
  final Future<void> Function()? _reopenAfterStop;
  final bool Function()? _heldOnPurpose;
  final Future<bool> Function() _serverReachable;
  final Future<DataBudgetReading?> Function() _dataBudget;
  final void Function(String line) _logSink;

  /// Told each time the picture is genuinely moving ([sawGenuinePicture]'s
  /// own evidence): every position step on an ordinary play, a quality
  /// restart's own picture once its hold ends (and not before, so the old
  /// stream's last frames never count for the new one), and a recovery's
  /// proof. Null when nobody listens.
  final void Function()? _pictureSink;

  /// See the class comment: true on the phone.
  final bool serverLossOnly;

  StreamSubscription<void>? _dropsSub;
  StreamSubscription<void>? _qualityRestartSub;

  /// The end of a file that will not play (the owner 2026-11-18, "in a loop at
  /// the end of a Starport Deep"): see [EndRegionLoopGuard]. Told when a
  /// film's, an episode's or a recording's end region has failed again at the
  /// same place; the loop has stood down and the card is down, and the host
  /// ends the item as if it had reached its end. Null (a live host, the
  /// phone): the loop retries as it always has.
  final void Function(String why)? _onEndUnplayable;

  /// Which item is playing, so a count never carries from one episode into
  /// the next. Read only when [_onEndUnplayable] is set.
  final Object? Function()? _currentItemKey;

  /// Where the item's end matter starts ([EndRegionLoopGuard.endMatterStartOf]
  /// over its media segments), or null. Read only when [_onEndUnplayable] is
  /// set.
  final Duration? Function()? _endMatterStart;

  /// True: a failure where the item's story is over
  /// ([EndRegionLoopGuard.storyOverAt]: in its credits, or its last stretch)
  /// ends the item at the FIRST failure there (the owner 2026-11-19, "It stops,
  /// then goes back a minute or two then repeats"). False: the end region's
  /// second failure does, as before. Used only when [_onEndUnplayable] is
  /// set.
  final bool _storyOverEndsAtOnce;

  final EndRegionLoopGuard _endGuard = EndRegionLoopGuard();

  /// The last runtime above zero: a reopen's stop resets the player's to
  /// zero for a moment, and the end region is measured against the item's.
  Duration _knownRuntime = Duration.zero;

  PlaybackFailureController({
    required Future<void> Function() reopen,
    Future<bool> Function()? serverReachable,
    required Future<DataBudgetReading?> Function() dataBudget,
    void Function(String line)? log,
    this.serverLossOnly = false,
    Stream<void>? serverDrops,
    Stream<void>? qualityRestarts,
    void Function()? onGenuinePicture,
    Future<void> Function()? kick,
    Future<void> Function()? reopenAfterStop,
    bool Function()? heldOnPurpose,
    void Function(String why)? onEndUnplayable,
    Object? Function()? currentItemKey,
    Duration? Function()? endMatterStart,
    bool storyOverEndsAtOnce = false,
  })  : _reopen = reopen,
        _onEndUnplayable = onEndUnplayable,
        _currentItemKey = currentItemKey,
        _endMatterStart = endMatterStart,
        _storyOverEndsAtOnce = storyOverEndsAtOnce,
        _kick = kick,
        _reopenAfterStop = reopenAfterStop,
        _heldOnPurpose = heldOnPurpose,
        _serverReachable = serverReachable ?? defaultServerReachable,
        _dataBudget = dataBudget,
        _logSink = log ?? defaultLog,
        _pictureSink = onGenuinePicture ?? defaultPictureSink() {
    final drops = serverDrops ?? defaultServerDrops();
    _dropsSub = drops?.listen(
      (_) => noteServerTrouble('the server socket closed'),
      onError: (Object _) {},
    );
    final restarts = qualityRestarts ?? defaultQualityRestarts();
    _qualityRestartSub = restarts?.listen(
      (_) => noteQualityRestart(),
      onError: (Object _) {},
    );
  }

  void _log(String what) {
    try {
      _logSink('[PlaybackFailureController] $what '
          '(source=${_sourceKind.name} attempt=$_attempt)');
    } catch (_) {
      // A log line must never become a playback failure of its own.
    }
  }

  final ValueNotifier<PlaybackFailureState> _state =
      ValueNotifier<PlaybackFailureState>(PlaybackFailureState.none);

  /// The card to show. Listen to this or to the controller; both fire.
  ValueListenable<PlaybackFailureState> get state => _state;

  bool get isFailing => _state.value != PlaybackFailureState.none;

  /// True once the server-lost card has stood for [kServerLostChoicesAfter]:
  /// the host offers "Try again" and "Back" under the words. False again the
  /// moment the card changes or [tryAgainNow] starts a fresh wait.
  ValueListenable<bool> get choicesOffered => _choicesOffered;
  final ValueNotifier<bool> _choicesOffered = ValueNotifier<bool>(false);
  Timer? _choicesTimer;

  /// Server probes made by the server-lost loop since it began.
  int _serverProbeAttempt = 0;

  /// Phone mode: a failure is being checked against the server with no card
  /// up ([serverLossOnly]).
  bool _quietProbe = false;

  /// A probe asked by [noteServerTrouble] is out.
  bool _troubleProbeInFlight = false;

  /// The server was found not answering while the picture still moved off
  /// its buffer: the next buffering is the failure, not eight or fifteen
  /// seconds of it. Cleared by a new tune and by the server answering.
  bool _serverGoneSeen = false;

  /// The date the budget comes back, from the last reading; null when the
  /// server never said.
  DateTime? get resetsOn => _budget?.resetsOn;

  /// Reopen attempts since the last proven recovery.
  int get attempt => _attempt;
  int _attempt = 0;

  /// True while the host's reopen closure is running. Listeners are notified
  /// when an attempt has failed and the next delay begins, so a host that
  /// had to present something for the attempt can take it down again.
  bool get reopenInFlight => _reopenInFlight;

  /// The last position that was seen to move, for a recording's reopen.
  Duration? get lastAdvancedPosition => _lastAdvanced;
  Duration? _lastAdvanced;

  PlaybackSourceKind _fixedSourceKind = PlaybackSourceKind.aerial;
  PlaybackSourceKind Function()? _readSourceKind;

  /// Read when a failure is classified and when the card is drawn, so a
  /// source that changes under the same tune (a recording that finished
  /// being made) is judged as it is now.
  PlaybackSourceKind get _sourceKind {
    final read = _readSourceKind;
    if (read == null) return _fixedSourceKind;
    try {
      return read();
    } catch (_) {
      return _fixedSourceKind;
    }
  }

  PlaybackSourceKind get sourceKind => _sourceKind;

  /// Whether the channel being tuned is one the household has accepted is
  /// slow to come up (`GuideChannel.isSlowToTune`: CALM! TV, or anything
  /// tagged `moontv:slow`). Set by the host with [setSlowJoin].
  bool _slowJoin = false;
  bool get isSlowJoin => _slowJoin;

  /// Running for [kSlowJoinStallHold] from the tune of a slow channel; while
  /// it runs, the STALL rule does not arm.
  ///
  /// CALM-STUTTER-2026-09-24.md, candidate 2 and fix C3. CALM! TV's origin
  /// delivers at exactly real time and starves in the first minutes of a
  /// session: measured on the server, one cold join had a 13 s hole at 19 s
  /// and then 1 to 4 s holes every 10 to 30 s for 150 s, while a warm session
  /// has a 1.4 s hole about every 70 s. Any hole longer than the cushion the
  /// player started with parks the position with the engine buffering, and
  /// eight seconds of that is this controller's STALL rule: the card goes up
  /// and the loop re-tunes, which throws the cushion away and starts the join
  /// over (8 to 20 s of tune each time, 2/4/8/16 s backoff between), so the
  /// first minute of a slow channel could be spent re-tuning a stream that
  /// was only late. For the first minute the engine's own stall ladder
  /// (nudge, reload, source reset) and its recoverable-error grace
  /// ([notePlayerError]) are left to do the recovering; after that the rule
  /// is back, and a stream still buffering when the hold ends is timed from
  /// then.
  ///
  /// Only the STALL rule. ENDED needs the engine to say it is neither playing
  /// nor buffering, which a late source does not produce, and ERROR is a real
  /// report from the engine; both keep their thresholds.
  Timer? _slowJoinHold;

  int _generation = 0;

  /// Bumped every time a card goes up. The two classifiers capture it with
  /// [_generation] before their awaits and drop an answer that comes back
  /// after the card they were refining is gone: a self-recovery does not
  /// change the generation (only a new tune does), so the generation alone
  /// let a late budget or probe answer put a card over a picture that was
  /// moving again, or re-tune it (A1, defects 1 and 2, measured 2026-09-19).
  int _failureSeq = 0;
  bool _disposed = false;

  // --- what the player has said about the tune in hand ---
  bool _sawFirstFrame = false;

  /// TASK #86, 2026-09-22, the app-side half of "CALM is ultra stuttery" and
  /// "takes three minutes to reach smooth playback" (the other half is the
  /// server's sparse keyframes, investigated separately).
  ///
  /// The live overlay host's OWN tuning card already learned this lesson
  /// this same session: `_showTuningCard` used to come down on `_tuning`,
  /// the bring-up stream's in-progress flag, until it was found that
  /// bring-up finishes and the engine starts calling itself "playing" long
  /// before CALM has an actual picture -- a freshly spawned, readrate-limited
  /// transcode with a real 13-60 Mbps 4K HEVC buffer to fill, three minutes
  /// by the owner's own measurement. The fix there was to gate the card on
  /// [_pictureMoving]-equivalent proof: the POSITION has to have actually
  /// moved, because that is the one thing buffering cannot fake. See
  /// `appletv_livetv_overlay_host_screen.dart`, the doc comment on
  /// `_showTuningCard`.
  ///
  /// This controller had the identical bug and nobody had found it yet.
  /// [_armStall] used to arm off [_sawFirstFrame], which [notePlaying] sets
  /// the instant `playing` goes true -- exactly the same weak signal the
  /// tuning card used to trust. On an ordinary channel that is harmless,
  /// because playing and a moved position arrive within the same second or
  /// two. On CALM the engine reports playing AND buffering for the whole of
  /// the three-minute fill (same host doc comment), so eight seconds into a
  /// perfectly healthy, perfectly ordinary buffer fill the stall timer fired,
  /// [_fail] tore the tune down, and the backoff loop's reopen
  /// (`_reopenForFailure` -> `_playCurrentChannel(quiet: true)`) started a
  /// brand new bring-up on the SAME channel: a fresh
  /// [PlaybackBringupPhase.stoppingPrevious] through `opening`, a fresh
  /// engine attach, all while the stream that was torn down was not stalled
  /// at all. Repeat that on every retry (2, 4, 8, 16, 30 s ...) and the
  /// picture never gets a chance to settle, and every restart is a visible
  /// glitch on a channel that was never actually broken.
  ///
  /// So [_armStall]'s two call sites read THIS flag, not [_sawFirstFrame].
  /// [_sawFirstFrame] keeps its broader meaning for its other three readers,
  /// none of which this investigation found reachable by the same race:
  /// [_looksEnded] is already gated on `!_buffering`, so CALM's continuous
  /// buffering keeps it out of the ENDED rule regardless of which flag is
  /// used; the recoverable-error grace timer in [notePlayerError] is a
  /// different sensor entirely (an actual reported engine error, not routine
  /// buffering); and [noteBringup]'s failed-phase gate reacts to the engine
  /// declaring bring-up itself dead, which is not this race.
  ///
  /// Set only by genuine position movement -- the normal branch of
  /// [notePosition] and the proof branch's [_prove] -- never by [notePlaying]
  /// alone.
  bool _sawGenuinePicture = false;
  bool _buffering = false;
  bool _playing = false;
  bool _viewerPaused = false;

  /// Set when the app itself is put away (the TV button, another app on
  /// top), and deliberately NOT cleared by coming back. The app pauses
  /// playback for the background (app.dart's
  /// `_maybePausePlaybackForBackground`) and nothing resumes it on the way
  /// in, so a stopped stream on the other side of that is the app's own
  /// pause, not a programme that ended. Cleared by the first sign of life
  /// instead: a position that moves, the engine saying it plays, or the
  /// viewer asking for play.
  bool _appPaused = false;
  Duration? _lastPosition;
  Duration _duration = Duration.zero;

  Timer? _stallTimer;
  Timer? _endedTimer;

  /// r7: the engine's live edge as last reported ([noteLiveEdge]), where it
  /// stood when the stall timer was last armed, and how many times a stall
  /// was waited on because the edge kept moving.
  Duration? _liveEdge;
  Duration? _liveEdgeAtStallArm;
  int _bufferWaitRearms = 0;
  int _slowSourceRearms = 0;

  /// The slow-source card's state ([kSlowSourceMaxRearms]); the app's own
  /// unless a test hands one in.
  @visibleForTesting
  SourceSlowNotice sourceSlow = SourceSlowNotice.instance;
  Timer? _graceTimer;

  // --- the loop ---
  Timer? _retryTimer;
  Timer? _proofTimer;
  Timer? _attemptResetTimer;
  bool _reopenInFlight = false;
  bool _attemptFailedInFlight = false;
  bool _proofArmed = false;
  bool _proofExtended = false;
  bool _sawPlayingSinceReopen = false;
  Duration? _proofBase;

  // --- the budget ---
  DataBudgetReading? _budget;
  bool _budgetFresh = false;
  Timer? _budgetFreshTimer;

  Duration get _stallThreshold {
    final ordinary =
        _sourceKind.isFile ? kRecordingStallThreshold : kLiveStallThreshold;
    if (!_qualityRestartHold) return ordinary;
    return ordinary > kQualityRestartStallHold
        ? ordinary
        : kQualityRestartStallHold;
  }

  /// A restart the picture-quality service made is waiting for its first
  /// picture: the STALL rule waits [kQualityRestartStallHold]. Set by
  /// [noteQualityRestart]; ended by the restarted stream's position moving
  /// on by [kProofAdvance] in steps no larger than
  /// [kQualityRestartPlaceJump] (counted from [_qualityRestartBase]), by a
  /// failure, and by a new tune ([reset]).
  bool _qualityRestartHold = false;
  Duration? _qualityRestartBase;

  // -------------------------------------------------------------------------
  // Host inputs
  // -------------------------------------------------------------------------

  void setSourceKind(PlaybackSourceKind kind) {
    _fixedSourceKind = kind;
    _readSourceKind = null;
  }

  /// The source, asked of [read] each time it matters; [fallback] when
  /// [read] throws. A later [setSourceKind] replaces it.
  void setSourceKindFrom(
    PlaybackSourceKind Function() read, {
    PlaybackSourceKind fallback = PlaybackSourceKind.recording,
  }) {
    _fixedSourceKind = fallback;
    _readSourceKind = read;
  }

  /// Whether the channel about to be tuned is slow to come up
  /// (`GuideChannel.isSlowToTune`). Call it where [setSourceKind] is called,
  /// before [reset]: the hold on the STALL rule ([_slowJoinHold]) starts at
  /// the tune, which is [reset]. Called after [reset] on a tune that has not
  /// shown a picture yet, it starts the hold there instead. Setting it false
  /// ends a running hold at once.
  void setSlowJoin(bool slow) {
    if (_disposed) return;
    _slowJoin = slow;
    if (!slow) {
      _endSlowJoinHold();
      return;
    }
    if (_slowJoinHold == null && !_sawGenuinePicture && !isFailing) {
      _startSlowJoinHold();
    }
  }

  /// The picture-quality service is restarting what plays at a new size (a
  /// step of Automatic's, or the viewer's choice): the same programme at the
  /// same place, through a conversion the server is opening now while it
  /// tears the old one down. Until the restarted stream shows a picture the
  /// STALL rule waits [kQualityRestartStallHold], not [kLiveStallThreshold];
  /// a stall timer already running is timed again from now at that length.
  /// The other rules are unchanged, and nothing at all changes for a tune.
  void noteQualityRestart() {
    if (_disposed || isFailing) return;
    _qualityRestartHold = true;
    _qualityRestartBase = null;
    _log('a quality restart: the stall rule waits '
        '${kQualityRestartStallHold.inSeconds} s for its first picture');
    if (_stallTimer != null) _armStall();
    if (_endedTimer != null) {
      _endedTimer!.cancel();
      _endedTimer = null;
      _maybeArmEnded();
    }
  }

  void _endQualityRestartHold() {
    _qualityRestartHold = false;
    _qualityRestartBase = null;
  }

  /// While a quality restart waits: whether [position] after [last] is its
  /// picture. A step back (the old stream stopped) or a jump (the new one
  /// placed at its start) is not, and the count starts again from it.
  void _noteQualityRestartProgress(Duration last, Duration position) {
    final step = position - last;
    if (step <= Duration.zero || step > kQualityRestartPlaceJump) {
      _qualityRestartBase = position;
      return;
    }
    final base = _qualityRestartBase ??= last;
    if (position - base < kProofAdvance) return;
    _endQualityRestartHold();
    _log('the quality restart shows its picture at $position; the stall '
        'rule is the ordinary one again');
    _tellPicture();
  }

  void _tellPicture() {
    final sink = _pictureSink;
    if (sink == null) return;
    try {
      sink();
    } catch (_) {
      // The quality service's trouble is never a playback failure.
    }
  }

  Object? _itemKey;

  /// The item playing, for a host that plays a queue with one controller (a
  /// film host, the phone's player). A DIFFERENT item is a new tune
  /// ([reset]): without this the next episode failed with the last one's
  /// facts, was reopened at the last one's final minute, or was ended
  /// unplayed by the end rule (Fable review 2026-11-29, V-H1). The same item
  /// again changes nothing, and neither does no item: a reopen clears the
  /// queue and sets the same item back, and the loop must outlive that.
  ///
  /// Returns whether the item changed. [reset] forgets the length and the
  /// viewer's pause, so the caller notes those again when it did.
  bool noteItem(Object? key) {
    if (_disposed || key == null) return false;
    final was = _itemKey;
    _itemKey = key;
    if (was == null || was == key) return false;
    _log('another item: a new tune');
    reset();
    return true;
  }

  /// A new tune. Everything about the old stream and the old loop is dropped;
  /// a reopen still in flight from before this is ignored when it returns.
  void reset() {
    if (_disposed) return;
    _generation++;
    _cancelSensors();
    _cancelLoop();
    _sawFirstFrame = false;
    _sawGenuinePicture = false;
    _buffering = false;
    _playing = false;
    _viewerPaused = false;
    _appPaused = false;
    _lastPosition = null;
    _lastAdvanced = null;
    _duration = Duration.zero;
    _knownRuntime = Duration.zero;
    _endGuard.forget();
    _bufferedAhead = null;
    _clockWedgeSuspected = false;
    _forgetFrames();
    _endStopSteps();
    _movingTimer?.cancel();
    _movingTimer = null;
    _dropHeldFailure();
    _attempt = 0;
    _reopenInFlight = false;
    _attemptFailedInFlight = false;
    _quietProbe = false;
    _serverGoneSeen = false;
    _serverProbeAttempt = 0;
    _slowJoinHold?.cancel();
    _slowJoinHold = null;
    if (_slowJoin) _startSlowJoinHold();
    _endQualityRestartHold();
    _setState(PlaybackFailureState.none);
  }

  void noteBuffering(bool buffering) {
    if (_disposed) return;
    _buffering = buffering;
    if (isFailing) return;
    if (buffering) {
      _endedTimer?.cancel();
      _endedTimer = null;
      // A buffer wait (a live underrun, a slow join) is not a frozen
      // picture; the count starts again once the engine is playing.
      _frozenTimer?.cancel();
      _frozenTimer = null;
      _disarmStopped();
      // The server was already found gone while the picture played off its
      // buffer: this is the buffer running dry, and the card goes up now.
      if (_serverGoneSeen &&
          _sawGenuinePicture &&
          !_viewerPaused &&
          !_appPaused &&
          !_quietProbe) {
        _fail('buffering after the server stopped answering');
        return;
      }
      // _sawGenuinePicture, NOT _sawFirstFrame. See its doc comment: this is
      // the exact call site task #86 found firing on CALM's ordinary,
      // three-minute buffer fill.
      if (_sawGenuinePicture) _armStall();
    } else {
      _stallTimer?.cancel();
      _stallTimer = null;
      _bufferWaitRearms = 0;
      _slowSourceRearms = 0;
      _maybeArmEnded();
      _armFrozen();
      _armStopped();
    }
  }

  /// r7: the live edge the engine reports (AVPlayer's seekable end). It
  /// moves while the source delivers, even with the picture stopped.
  ///
  /// [behind] and the seekable range are the same tick's, for
  /// [liveTimelineBroken]; a host that does not pass them leaves the rule off.
  void noteLiveEdge(
    Duration edge, {
    Duration? behind,
    Duration? seekableStart,
    Duration? seekableEnd,
  }) {
    if (_disposed) return;
    _liveEdge = edge;
    _behindLive = behind;
    _seekableSpan = seekableStart != null &&
            seekableEnd != null &&
            seekableEnd >= seekableStart
        ? seekableEnd - seekableStart
        : null;
  }

  /// How much the engine holds demuxed ahead of the playhead right now
  /// (`AppleTvBackend.bufferedAhead`), logged beside the FROZEN decision.
  /// Null until fed; a host that cannot read it leaves it null.
  Duration? _bufferedAhead;

  void noteBufferedAhead(Duration ahead) {
    if (_disposed) return;
    _bufferedAhead = ahead;
  }

  /// The engine's own word that its clock is wedged
  /// (`AppleTvBackend.clockWedgeSuspected`): a level, true while its clock
  /// is armed and told to run with no hold, sound queued ahead of it and the
  /// renderer fine, and has not moved for 3 s; false the tick it moves. The
  /// FROZEN rule's evidence for the notice (see [kFrozenThreshold]), never a
  /// trigger on its own: the engine reads a system audio interruption the
  /// same way and resumes from it itself.
  bool _clockWedgeSuspected = false;

  void noteClockWedgeSuspected(bool suspected) {
    if (_disposed) return;
    // The level comes with every state tick; only its rise is news.
    final rose = suspected && !_clockWedgeSuspected;
    _clockWedgeSuspected = suspected;
    // STOPPED: after a genuine picture the rise is the stop itself (three
    // seconds still with sound queued), so it does not wait out the
    // position's own [kStoppedThreshold].
    if (rose && _looksStopped && !_heldNow) {
      _onStopped('the engine says its clock is still with sound queued');
    }
  }

  /// How many frames the engine has handed its renderer this session
  /// (`AppleTvBackend.framesEnqueued`). Counted on the software route only:
  /// elsewhere it stays 0, so the STOPPED rule reads it only once it has
  /// been seen to grow on this tune ([_framesCounted]), and a count that
  /// goes down (a new engine session, a reroute) has to grow again first.
  int? _frames;
  bool _framesCounted = false;
  Timer? _framesStillTimer;

  /// When the current stretch of still frames began while the clock moved
  /// (PICTURE LOST, see [kPictureLostAfter]). A new frame, a new engine
  /// session, a reopen or a hold of the host's own end the run; a pause or a
  /// buffer wait only ends the stretch, banked in [_pictureStillBanked], so
  /// only time a picture is seen to stay stopped with the sound playing is
  /// counted, however many keys are pressed meanwhile.
  DateTime? _pictureStillSince;

  /// Still time from earlier stretches of the same run. The viewer's own
  /// presses (pause and play, a skip, Live) and the buffer waits they cause
  /// pause the run and do not end it: while no new frame comes, pressing
  /// keys must not keep the minute from ever running out. Only time spent
  /// playing with no new frame counts; a paused picture is still on purpose.
  Duration _pictureStillBanked = Duration.zero;

  /// The shortest look [_armFramesStill] takes when the minute is nearly
  /// used up.
  static const Duration _kPictureStillMinLook = Duration(seconds: 1);

  /// The engine's live window, for [liveTimelineBroken]; null when unknown.
  Duration? _behindLive;
  Duration? _seekableSpan;

  /// The reopens PICTURE LOST has made on this tune; only a new tune
  /// ([reset]) clears it, so the reopens can never cycle.
  int _pictureReopens = 0;

  void noteFramesEnqueued(int frames) {
    if (_disposed) return;
    final last = _frames;
    _frames = frames;
    if (last == null || frames == last) return;
    if (frames < last) {
      _framesCounted = false;
      _endPictureStillRun();
      _framesStillTimer?.cancel();
      _framesStillTimer = null;
      return;
    }
    _framesCounted = true;
    _endPictureStillRun();
    if (_state.value == PlaybackFailureState.pictureLost) {
      // The source sends pictures again by itself: the notice comes down
      // and the picture is watched as before. The reopens stay spent.
      _stopLog('a new frame after the picture was lost; the notice comes '
          'down');
      _setState(PlaybackFailureState.none);
      _armStopped();
      return;
    }
    if (_stopProofTimer != null) {
      _noteStopProof();
      return;
    }
    _armFramesStill();
  }

  void _forgetFrames() {
    _frames = null;
    _framesCounted = false;
    _endPictureStillRun();
    _framesStillTimer?.cancel();
    _framesStillTimer = null;
    // A new session: its live window is read again before it is judged.
    _behindLive = null;
    _seekableSpan = null;
  }

  /// A new frame, a new session or a hold of the host's own: the run is
  /// over, and the next one starts from nothing.
  void _endPictureStillRun() {
    _pictureStillSince = null;
    _pictureStillBanked = Duration.zero;
  }

  /// A pause, a buffer wait or a step of our own: the run so far is kept.
  void _suspendPictureStillRun() {
    final since = _pictureStillSince;
    if (since == null) return;
    _pictureStillBanked += clock.now().difference(since);
    _pictureStillSince = null;
  }

  /// Why the live timeline is broken, or null when it is not.
  String? get _brokenTimelineWhy {
    if (!liveTimelineBroken(behind: _behindLive, seekableSpan: _seekableSpan)) {
      return null;
    }
    return 'the live timeline is broken: ${_behindLive!.inSeconds} s behind '
        'live with a buffer of ${_seekableSpan!.inSeconds} s';
  }
  void notePosition(Duration position) {
    if (_disposed) return;
    final last = _lastPosition;
    _lastPosition = position;
    if (isFailing) {
      // While failed, every position is the reopened stream's: the first one
      // seen is the base the proof is measured from, even when nothing was
      // ever seen before the failure.
      if (last != position && position > Duration.zero) {
        _lastAdvanced = position;
      }
      _noteProofProgress(position);
      return;
    }
    if (last == null || last == position) return;
    if (_qualityRestartHold) _noteQualityRestartProgress(last, position);
    // The position moved.
    if (position > Duration.zero) _lastAdvanced = position;
    _sawFirstFrame = true;
    _sawGenuinePicture = true;
    _noteClockMoved();
    // While a quality restart waits for its picture, only its own counts
    // (told by [_noteQualityRestartProgress] when the hold ends).
    if (!_qualityRestartHold) _tellPicture();
    // A moving picture clears the television's own refusal to play.
    AppleTvCannotPlay.instance.noteFirstFrame();
    // A picture that is moving is a picture nobody put away.
    _appPaused = false;
    _graceTimer?.cancel();
    _graceTimer = null;
    _bufferWaitRearms = 0;
    _slowSourceRearms = 0;
    if (_buffering) _armStall();
    _endedTimer?.cancel();
    _endedTimer = null;
    _maybeArmEnded();
    // STOPPED: a step's proof, or the still-position clock from here.
    if (_stopProofTimer != null) {
      _noteStopProof();
    } else {
      _armPositionStill();
    }
  }

  void notePlaying(bool playing) {
    if (_disposed) return;
    _playing = playing;
    if (isFailing) {
      if (_proofArmed) {
        _sawPlayingSinceReopen = playing;
        _proofBase = null;
      }
      return;
    }
    if (playing) {
      _sawFirstFrame = true;
      _appPaused = false;
      _endedTimer?.cancel();
      _endedTimer = null;
      _armFrozen();
      _armStopped();
      return;
    }
    _frozenTimer?.cancel();
    _frozenTimer = null;
    _disarmStopped();
    _maybeArmEnded();
  }

  Timer? _frozenTimer;

  /// Arms FROZEN (see [kFrozenThreshold]) when its conditions hold and it is
  /// not already armed; a timer already running keeps its own start.
  void _armFrozen() {
    if (_frozenTimer != null) return;
    // The phone's mode: no card unless the server is gone, and the notice
    // this rule ends in names the Apple TV. The phone's players keep their
    // own handling for a picture that does not start.
    if (serverLossOnly) return;
    if (!_playing ||
        _buffering ||
        _viewerPaused ||
        _appPaused ||
        _sawGenuinePicture ||
        isFailing) {
      return;
    }
    final wait = _slowJoin ? kSlowJoinStallHold : kFrozenThreshold;
    _frozenTimer = Timer(wait, () {
      _frozenTimer = null;
      if (_disposed || isFailing) return;
      if (!_playing || _buffering || _viewerPaused || _appPaused) return;
      if (_sawGenuinePicture) return;
      final figures = 'queued ${_bufferedAhead?.inMilliseconds ?? '-'} ms, '
          'edge ${_liveEdge?.inMilliseconds ?? '-'} ms';
      if (!_clockWedgeSuspected) {
        // The engine does not say its clock is the thing standing still
        // (not armed yet, or armed and moving): a source that has not
        // delivered enough, whatever the queue and the edge read. The card
        // and its loop, never a notice that blames the television.
        _fail('FROZEN: playing for ${wait.inSeconds} s with the position '
            'never moved and the engine not reporting its clock still '
            '($figures)');
        return;
      }
      _log('FROZEN: playing for ${wait.inSeconds} s with the position never '
          'moved and the engine reporting its clock armed, running and '
          'still ($figures); the television cannot play');
      _deviceCannotPlay('the picture froze on its first frame');
    });
  }

  /// The television's own failure: the card goes up and nothing is retried
  /// (`AppleTvCannotPlay` tells every host, whose notices read it).
  void _deviceCannotPlay(String why) {
    if (_disposed || _quietProbe) return;
    _cancelSensors();
    _cancelLoop();
    _attemptResetTimer?.cancel();
    _attemptResetTimer = null;
    AppleTvCannotPlay.instance.trip(why);
    _setState(PlaybackFailureState.deviceCannotPlay);
  }

  /// The HOST took the stream down itself while the card is up. The native
  /// live host does this: it releases at once so a dead tune holds nothing,
  /// and it dismisses the native player, so there is no picture behind the
  /// card for a recovery to appear in. Anything the released engine still
  /// reports after this is not a recovery, and must not take the card down
  /// over a black screen. The proof re-arms at the next reopen.
  void noteStreamReleased() {
    if (_disposed) return;
    _proofArmed = false;
    _sawPlayingSinceReopen = false;
    _proofBase = null;
  }

  void noteDuration(Duration duration) {
    if (_disposed) return;
    _duration = duration;
    if (duration > Duration.zero) _knownRuntime = duration;
  }

  /// A pause the VIEWER asked for, or a transport hold (a held scan) that is
  /// theirs. A stream that stops on its own is never one of these.
  void noteViewerPaused(bool paused) {
    if (_disposed) return;
    _viewerPaused = paused;
    if (paused) {
      _stallTimer?.cancel();
      _stallTimer = null;
      _endedTimer?.cancel();
      _endedTimer = null;
      _frozenTimer?.cancel();
      _frozenTimer = null;
      _attemptResetTimer?.cancel();
      _attemptResetTimer = null;
      // The viewer has the transport: a step in flight stands down (its
      // memory stays, so a stop soon after the play is still a second one).
      _disarmStopped();
      _cancelStopProof();
      _dropHeldFailure();
      return;
    }
    // Asking for play is the viewer being here, which ends any hold the app
    // put on while it was away.
    _appPaused = false;
    if (!isFailing) {
      // The hold is over: a stream that is still buffering is a stall again
      // from now, not from when the hold began. _sawGenuinePicture, same
      // reason as the other _armStall call site.
      if (_buffering && _sawGenuinePicture) _armStall();
      _maybeArmEnded();
      _armFrozen();
      _armStopped();
      if (_attempt > 0 && _attemptResetTimer == null) _armAttemptReset();
    }
  }

  /// The APP went away or came back: the television button, or another app
  /// taking the screen. Not the viewer pausing, and not the stream dying.
  ///
  /// Going away holds both inferred sensors, because the app pauses playback
  /// on its way out and a paused picture is not a failed one. Coming back
  /// releases nothing on its own: the picture is still paused at that moment
  /// and would read as ended five seconds later. The hold ends at the first
  /// sign of life (see [_appPaused]).
  void noteAppBackgrounded(bool away) {
    if (_disposed) return;
    if (!away) return;
    _appPaused = true;
    _stallTimer?.cancel();
    _stallTimer = null;
    _endedTimer?.cancel();
    _endedTimer = null;
    _frozenTimer?.cancel();
    _frozenTimer = null;
    _disarmStopped();
    _cancelStopProof();
    _dropHeldFailure();
  }

  /// A player error. Returns true when this controller has taken it (the
  /// card is, or is about to be, the thing on screen), false when the host
  /// should carry on with its own handling.
  ///
  /// Not taken: a format the television cannot play. Trying again will not
  /// change a codec, and the host's notice can say why while this card could
  /// only say "signal lost" and loop.
  bool notePlayerError(Map<String, dynamic> event) {
    if (_disposed) return false;
    if (isFailing) return true;
    final kind = event['kind']?.toString() ?? '';
    // A transport failure (the engine's `network`: the connection refused,
    // reset or closed, or a 5xx) is a question for the server before it is
    // anything else.
    if (_sawFirstFrame && isServerTroubleError(event)) {
      noteServerTrouble('player error "$kind"');
    }
    final recoverable =
        event['recoverable'] == true || kind == 'live_source_reset';
    if (recoverable) {
      if (!_sawFirstFrame) return false;
      _graceTimer ??= Timer(kErrorGrace, () {
        _graceTimer = null;
        _fail('ERROR: recoverable "$kind" did not recover in '
            '${kErrorGrace.inSeconds} s');
      });
      return true;
    }
    if (kind.startsWith('unsupported_')) return false;
    _fail('ERROR: "$kind"', terminal: true);
    return true;
  }

  void noteBringup(PlaybackBringupState bringup) {
    if (_disposed) return;
    if (bringup.phase != PlaybackBringupPhase.failed) return;
    if (isFailing) {
      _attemptFailed();
      return;
    }
    if (_sawFirstFrame) _fail('bring-up failed', terminal: true);
  }

  /// The tune itself was refused. For an internet channel the budget is asked
  /// first, because a refusal by the budget gate reaches the app looking like
  /// any other failed tune, and the card for it is a different card. Enters
  /// [PlaybackFailureState.dataLimit] or changes nothing.
  /// A tune that never opened a stream at all.
  ///
  /// ADDED 2026-09-19. the owner, tuning a dead antenna channel on the television:
  /// *"it doesnt even come up with a no signal screen, its just black."* He
  /// was right, and the gap was that NOTHING raised a card on this path. The
  /// host only called [noteTuneRefused] for channels that are NOT over the
  /// air, and [noteTuneRefused] then returns immediately for anything that is
  /// not an internet source, so an aerial channel with no signal fell through
  /// both and the host simply marked the stream stopped. A black screen with
  /// no words on it is the one outcome the whole 2.1 failure-screen work
  /// exists to prevent.
  ///
  /// Measured on the server the same night, channel N.1 through the
  /// HDHomeRun: the tuner accepts the connection and sends nothing, and ten
  /// seconds later Jellyfin logs `Zero bytes copied from stream
  /// SharedHttpStream`, `Error opening tuner`, and
  /// `LiveTvConflictException: Unable to find host to play channel`. That is
  /// a genuine dead channel and it deserves the signal-lost card.
  ///
  /// [_fail] already routes by source kind: aerial gets signal lost and a
  /// backoff retry, internet gets the provisional card and the budget
  /// classification. So this simply lets a failed OPEN reach the same place a
  /// stall already does.
  void noteOpenFailed() {
    if (_disposed || isFailing) return;
    _fail('the open failed', terminal: true);
  }

  Future<void> noteTuneRefused() async {
    if (_disposed || isFailing) return;
    if (_sourceKind != PlaybackSourceKind.internet) return;
    final generation = _generation;
    final reading = await _refreshBudget();
    if (_disposed || generation != _generation) return;
    if (reading?.refusesInternetTv == true) _enterDataLimit();
  }

  // -------------------------------------------------------------------------
  // Sensors
  // -------------------------------------------------------------------------

  void _armStall() {
    _stallTimer?.cancel();
    _stallTimer = null;
    // A held scan parks the position with the engine buffering, and the app
    // being away parks everything. Neither is a stall, and the reopen a
    // stall brings would drop the time-shift buffer the hold exists to use.
    // The ended sensor has always honoured the hold; this is the same hold.
    if (_viewerPaused || _appPaused) return;
    // A slow channel's first minute. [_onSlowJoinHoldEnded] arms it then if
    // the stream is still buffering.
    if (_slowJoinHold != null) return;
    // A STOPPED step is in flight: its own proof window decides, and a
    // reopen's bring-up buffers by design.
    if (_stopInFlight) return;
    _liveEdgeAtStallArm = _liveEdge;
    _stallTimer = Timer(_stallThreshold, () {
      _stallTimer = null;
      if (_buffering && !isFailing) {
        if (liveStallIsBufferWait(
          live: !_sourceKind.isFile,
          edgeAtArm: _liveEdgeAtStallArm,
          edgeNow: _liveEdge,
          rearms: _bufferWaitRearms,
        )) {
          _bufferWaitRearms++;
          _log('buffer wait $_bufferWaitRearms/$kLiveBufferWaitMaxRearms: '
              'position still at $_lastPosition but the live edge moved '
              '${_liveEdgeAtStallArm?.inMilliseconds}->'
              '${_liveEdge?.inMilliseconds} ms; the source is delivering');
          _armStall();
          return;
        }
        if (!_sourceKind.isFile &&
            sourceSlow.showing &&
            _slowSourceRearms < kSlowSourceMaxRearms) {
          _slowSourceRearms++;
          _log('slow source wait $_slowSourceRearms/$kSlowSourceMaxRearms: '
              'the channel\'s source is the slow link; no reopen');
          _armStall();
          return;
        }
        _fail('STALL: buffering, position still for '
            '${_stallThreshold.inSeconds} s at $_lastPosition');
      }
    });
  }

  bool get _looksEnded {
    // The phone's players say when a file ends and have their own handling
    // for a stop; there, only a stall, an error or the server's socket asks.
    if (serverLossOnly) return false;
    if (!_sawFirstFrame ||
        _playing ||
        _buffering ||
        _viewerPaused ||
        _appPaused) {
      return false;
    }
    final position = _lastPosition;
    if (_duration > Duration.zero && position != null) {
      // Inside the last few seconds the file simply finished.
      if (_duration - position <= kEndedRemainingFloor) return false;
    }
    return true;
  }

  void _maybeArmEnded() {
    // A STOPPED kick is a pause by this controller, and a reopen stops the
    // old stream: neither is the programme ending.
    if (isFailing || !_looksEnded || _stopInFlight) {
      _endedTimer?.cancel();
      _endedTimer = null;
      return;
    }
    // A quality restart that has not shown its picture yet is a stream still
    // coming up, not one that ended (the owner 2026-11-14, BTN in the grid: the
    // restarted stream sat ready and paused at 0:00, and five seconds later
    // ENDED put the channel-down card over it): it gets the restart's own
    // wait.
    final wait = _qualityRestartHold ? kQualityRestartStallHold : kEndedThreshold;
    _endedTimer ??= Timer(wait, () {
      _endedTimer = null;
      if (!isFailing && _looksEnded) {
        _fail('ENDED: not playing for ${wait.inSeconds} s at '
            '$_lastPosition');
      }
    });
  }

  void _startSlowJoinHold() {
    _slowJoinHold?.cancel();
    _slowJoinHold = Timer(kSlowJoinStallHold, _onSlowJoinHoldEnded);
  }

  void _onSlowJoinHoldEnded() {
    _slowJoinHold = null;
    if (_disposed || isFailing) return;
    // Same condition as every other _armStall call site: a stall is only a
    // stall once there has been a genuine picture.
    if (_buffering && _sawGenuinePicture) _armStall();
  }

  void _endSlowJoinHold() {
    if (_slowJoinHold == null) return;
    _slowJoinHold!.cancel();
    _onSlowJoinHoldEnded();
  }

  void _cancelSensors() {
    _stallTimer?.cancel();
    _stallTimer = null;
    _endedTimer?.cancel();
    _endedTimer = null;
    _graceTimer?.cancel();
    _graceTimer = null;
    _frozenTimer?.cancel();
    _frozenTimer = null;
    _disarmStopped();
    _cancelStopProof();
  }

  // -------------------------------------------------------------------------
  // STOPPED (see [kStoppedThreshold])
  // -------------------------------------------------------------------------

  /// 0: no step taken lately; 1: kicked; 2: reopened. Kept for
  /// [kStoppedAgainWithin] after the last step, so a stop that comes back
  /// soon goes one step further.
  int _stopStep = 0;
  Timer? _stopMemoryTimer;

  /// Running while the clock has moved within [kStillMovingWindow].
  Timer? _movingTimer;
  bool get _clockMoving => _movingTimer != null;

  /// A failure asked for while the clock was moving, and its server answer.
  String? _heldFailure;
  bool? _heldReachable;

  void _noteClockMoved() {
    _movingTimer?.cancel();
    _movingTimer = Timer(kStillMovingWindow, _onClockSettled);
  }

  void _onClockSettled() {
    _movingTimer = null;
    final why = _heldFailure;
    final reachable = _heldReachable;
    _heldFailure = null;
    _heldReachable = null;
    if (why == null || _disposed || isFailing) return;
    if (_viewerPaused || _appPaused) return;
    _log('the clock stood still for ${kStillMovingWindow.inSeconds} s after '
        'a held failure: $why');
    _fail(why, reachable: reachable);
  }

  void _dropHeldFailure() {
    _heldFailure = null;
    _heldReachable = null;
  }

  /// One quiet reopen per tune, ever (2026-11-14): once STOPPED has reopened
  /// this tune, a later stop is the card, however long the reopened stream
  /// played first. Only a new tune ([reset]) clears it, so the ladder can
  /// never cycle kick, reopen, kick, reopen.
  bool _stopReopenedThisTune = false;

  /// A kick or a reopen is running, or waiting for its proof.
  bool _stopInFlight = false;

  /// Bumped whenever a step stands down, so its late completion is ignored.
  int _stopSeq = 0;
  Timer? _positionStillTimer;
  Timer? _stopProofTimer;
  Duration? _stopProofPositionBase;
  int? _stopProofFramesBase;

  /// The step waiting for its proof needs a NEW FRAME, not only the clock
  /// moving on (PICTURE LOST's reopen: the sound moved all along).
  bool _stopProofNeedsFrame = false;
  String _stopProofLabel = '';

  bool get _looksStopped {
    if (_kick == null || serverLossOnly || _disposed) return false;
    if (!_sawGenuinePicture ||
        !_playing ||
        _buffering ||
        _viewerPaused ||
        _appPaused ||
        _quietProbe ||
        _qualityRestartHold ||
        _stopInFlight ||
        isFailing) {
      return false;
    }
    // Inside the last few seconds of a file the file simply finished.
    final position = _lastPosition;
    if (_duration > Duration.zero &&
        position != null &&
        _duration - position <= kEndedRemainingFloor) {
      return false;
    }
    return true;
  }

  /// The host's own deliberate holds (LIVE CALM, a yielded tuner, the age
  /// card, the paused still). A throwing predicate is no hold.
  bool get _heldNow {
    final held = _heldOnPurpose;
    if (held == null) return false;
    try {
      return held();
    } catch (_) {
      return false;
    }
  }

  /// Both still clocks, from now unless one is already running: playing,
  /// buffering and the like come with every state tick, and only a moving
  /// position or a new frame may start its clock again.
  void _armStopped() {
    _armPositionStill(restart: false);
    _armFramesStill(restart: false);
  }

  void _disarmStopped() {
    _suspendPictureStillRun();
    _positionStillTimer?.cancel();
    _positionStillTimer = null;
    _framesStillTimer?.cancel();
    _framesStillTimer = null;
  }

  void _armPositionStill({bool restart = true}) {
    if (!restart && _positionStillTimer != null) return;
    _positionStillTimer?.cancel();
    _positionStillTimer = null;
    if (!_looksStopped) return;
    _positionStillTimer = Timer(kStoppedThreshold, () {
      _positionStillTimer = null;
      if (!_looksStopped) return;
      // A hold of the host's own: look again a threshold later, so a stop
      // under it is still caught once the hold ends.
      if (_heldNow) {
        _armPositionStill();
        return;
      }
      _onStopped(
        'the position still for ${kStoppedThreshold.inSeconds} s '
        'at $_lastPosition',
      );
    });
  }

  void _armFramesStill({bool restart = true}) {
    if (!restart && _framesStillTimer != null) return;
    _framesStillTimer?.cancel();
    _framesStillTimer = null;
    if (!_framesCounted || !_looksStopped) return;
    // The stretch of still frames runs from here (a new frame has just
    // ended the last run, or a pause of the viewer's has just ended),
    // unless one is already running.
    _pictureStillSince ??= clock.now();
    // Once the minute is nearly used up, look again when it runs out rather
    // than a whole threshold later: a viewer pressing keys every few seconds
    // would otherwise cancel every look before it came.
    final left = kPictureLostAfter - _pictureStillBanked;
    final wait = left >= kStoppedThreshold
        ? kStoppedThreshold
        : (left > _kPictureStillMinLook ? left : _kPictureStillMinLook);
    _framesStillTimer = Timer(wait, () {
      _framesStillTimer = null;
      if (!_framesCounted || !_looksStopped) return;
      if (_heldNow) {
        _endPictureStillRun();
        _armFramesStill();
        return;
      }
      final why = 'no new frame for ${wait.inSeconds} s '
          '(${_frames ?? '-'} shown) at $_lastPosition';
      if (_clockMoving) {
        // BROKEN TIMELINE (see [kBrokenTimelineSlack]): open again at live
        // now; the kick and the minute would only play into the hole.
        final broken = _brokenTimelineWhy;
        if (broken != null) {
          _onPictureLost('$broken; $why while the sound plays');
          return;
        }
        // PICTURE LOST (see [kPictureLostAfter]): this run of still frames
        // began a threshold ago, the first time it was seen, plus what it
        // ran before a pause or a buffer wait of the viewer's.
        final now = clock.now();
        final since = _pictureStillSince ??= now.subtract(wait);
        final lost = _pictureStillBanked + now.difference(since);
        if (lost >= kPictureLostAfter) {
          _onPictureLost(
            'no new frame for ${lost.inSeconds} s '
            '(${_frames ?? '-'} shown) while the sound plays',
          );
          return;
        }
        // The sound plays on (see [kStillMovingWindow]): the viewer's pause
        // and play once, never a reopen or a card for frames alone.
        if (_stopStep == 0) {
          _stopKick(why, escalate: false);
        } else {
          _stopLog('$why while the clock moves; no step (kicked lately)');
          _armFramesStill();
        }
        return;
      }
      _onStopped(why);
    });
  }

  void _onStopped(String why) {
    _disarmStopped();
    // BROKEN TIMELINE (see [kBrokenTimelineSlack]): straight to the reopen.
    final broken = _brokenTimelineWhy;
    if (broken != null && _stopStep < 2 && !_stopReopenedThisTune) {
      _stopReopen('$broken ($why)');
      return;
    }
    if (_stopStep >= 2) {
      _stopLog(
        'step 3: stopped again soon after a kick and a reopen '
        '($why); the card',
      );
      _fail('STOPPED: $why, again after a kick and a reopen');
      return;
    }
    if (_stopStep == 1) {
      _stopReopen('stopped again soon after the kick ($why)');
      return;
    }
    _stopKick(why);
  }

  void _stopKick(String why, {bool escalate = true}) {
    final kick = _kick;
    if (kick == null) return;
    _stopStep = 1;
    _rememberStopStep();
    _stopInFlight = true;
    final seq = ++_stopSeq;
    final generation = _generation;
    _stopLog('step 1: playing but stopped ($why); pause and play in place');
    unawaited(
      _runStep(kick).then((ok) {
        if (!_stepStillCurrent(seq, generation)) return;
        if (!escalate) {
          // Frames alone, the sound moving: the kick and nothing more.
          if (!ok) {
            _stopInFlight = false;
            return;
          }
          _armStopProof(
            kKickProofWindow,
            'the kick',
            onUnproved: () {
              _stopInFlight = false;
              _stopLog('the kick brought no new frame; the sound plays on, '
                  'so nothing more');
              _armStopped();
            },
          );
          return;
        }
        if (!ok) {
          _stopReopen('the kick could not be made');
          return;
        }
        _armStopProof(
          kKickProofWindow,
          'the kick',
          onUnproved: () {
            _stopReopen(
              'the kick did not move the picture in '
              '${kKickProofWindow.inSeconds} s',
            );
          },
        );
      }),
    );
  }

  void _stopReopen(String why) {
    _cancelStopProof();
    if (_stopReopenedThisTune) {
      _stopLog('step 3: $why, and this tune was reopened once already; '
          'the card');
      _fail('STOPPED: $why, after this tune was reopened once');
      return;
    }
    _stopReopenedThisTune = true;
    _stopStep = 2;
    _rememberStopStep();
    _stopInFlight = true;
    final seq = ++_stopSeq;
    final generation = _generation;
    _stopLog('step 2: $why; the channel opened again');
    // The reopened stream is a new session: its frame count starts again
    // and has to be seen to grow before it is read.
    _forgetFrames();
    unawaited(
      _runStep(_reopenAfterStop ?? _reopen).then((ok) {
        if (!_stepStillCurrent(seq, generation)) return;
        if (!ok) {
          _stopInFlight = false;
          _stopLog('step 3: the reopen did not open; the card');
          _fail('STOPPED: $why, and the reopen did not open');
          return;
        }
        _armStopProof(
          kStoppedReopenProofWindow,
          'the reopen',
          onUnproved: () {
            _stopInFlight = false;
            _stopLog(
              'step 3: the reopened stream did not move in '
              '${kStoppedReopenProofWindow.inSeconds} s; the card',
            );
            _fail('STOPPED: $why, and the reopened stream did not move');
          },
        );
      }),
    );
  }

  /// PICTURE LOST (see [kPictureLostAfter]): the channel opened again while
  /// reopens are left on this tune, otherwise the notice.
  void _onPictureLost(String why) {
    if (_pictureReopens >= kPictureLostReopens) {
      _pictureLostNotice(why);
      return;
    }
    _pictureReopen(why);
  }

  void _pictureReopen(String why) {
    _cancelStopProof();
    _disarmStopped();
    _pictureReopens++;
    _stopInFlight = true;
    final seq = ++_stopSeq;
    final generation = _generation;
    _stopLog('picture lost: $why; the channel opened again '
        '($_pictureReopens of $kPictureLostReopens)');
    // A new session: its frames start again and must be seen to grow.
    _forgetFrames();
    unawaited(
      _runStep(_reopenAfterStop ?? _reopen).then((ok) {
        if (!_stepStillCurrent(seq, generation)) return;
        if (!ok) {
          _stopInFlight = false;
          _onPictureLost('the reopen did not open');
          return;
        }
        _armStopProof(
          kStoppedReopenProofWindow,
          'the reopen for the lost picture',
          needsFrame: true,
          onUnproved: () {
            _stopInFlight = false;
            _onPictureLost('the reopened stream showed no new frame in '
                '${kStoppedReopenProofWindow.inSeconds} s');
          },
        );
      }),
    );
  }

  /// The notice: nothing is retried behind it (never a loop); Try again
  /// ([tryAgainNow]) opens the channel once more, and a frame that comes
  /// back by itself takes it down ([noteFramesEnqueued]).
  void _pictureLostNotice(String why) {
    if (_disposed || isFailing || _quietProbe) return;
    _cancelSensors();
    _cancelLoop();
    _stopLog('picture lost: $why, after $_pictureReopens reopens on this '
        'tune; the notice, and nothing more is tried');
    _setState(PlaybackFailureState.pictureLost);
  }

  Future<bool> _runStep(Future<void> Function() step) async {
    try {
      await step();
      return true;
    } catch (e) {
      _stopLog('the step failed: $e');
      return false;
    }
  }

  bool _stepStillCurrent(int seq, int generation) =>
      !_disposed &&
      seq == _stopSeq &&
      generation == _generation &&
      _stopInFlight &&
      !isFailing;

  void _armStopProof(
    Duration window,
    String label, {
    required void Function() onUnproved,
    bool needsFrame = false,
  }) {
    _stopProofTimer?.cancel();
    _stopProofPositionBase = null;
    _stopProofFramesBase = null;
    _stopProofNeedsFrame = needsFrame;
    _stopProofLabel = label;
    final seq = _stopSeq;
    _stopProofTimer = Timer(window, () {
      _stopProofTimer = null;
      if (_disposed || seq != _stopSeq || isFailing) return;
      onUnproved();
    });
  }

  /// A position or a frame count while a step waits for its proof: the
  /// first of each after the step is the base; the position on by
  /// [kProofAdvance], and a new frame where frames are counted, is the
  /// picture back.
  void _noteStopProof() {
    final position = _lastPosition;
    if (position == null) return;
    final base = _stopProofPositionBase;
    if (base == null || position < base) {
      _stopProofPositionBase = position;
      _stopProofFramesBase = _frames;
      return;
    }
    if (position - base < kProofAdvance) return;
    if (_framesCounted || _stopProofNeedsFrame) {
      final framesBase = _stopProofFramesBase;
      final frames = _frames;
      if (framesBase == null || frames == null || frames <= framesBase) {
        _stopProofFramesBase ??= frames;
        return;
      }
    }
    _stopLog(
      'the picture moves again after $_stopProofLabel '
      '(at $position)',
    );
    _cancelStopProof();
    _armStopped();
  }

  void _cancelStopProof() {
    _stopProofTimer?.cancel();
    _stopProofTimer = null;
    _stopProofPositionBase = null;
    _stopProofFramesBase = null;
    _stopProofNeedsFrame = false;
    if (_stopInFlight) {
      _stopInFlight = false;
      _stopSeq++;
    }
  }

  void _rememberStopStep() {
    _stopMemoryTimer?.cancel();
    _stopMemoryTimer = Timer(kStoppedAgainWithin, () {
      _stopMemoryTimer = null;
      if (_stopInFlight) {
        // Measured from the step's own end instead.
        _rememberStopStep();
        return;
      }
      _stopStep = 0;
    });
  }

  /// A new tune: no step in flight and none remembered.
  void _endStopSteps() {
    _disarmStopped();
    _cancelStopProof();
    _stopMemoryTimer?.cancel();
    _stopMemoryTimer = null;
    _stopStep = 0;
    _stopReopenedThisTune = false;
    _pictureReopens = 0;
    _endPictureStillRun();
  }

  void _stopLog(String what) {
    try {
      _logSink(
        'MTV-STOP $what (source=${_sourceKind.name} '
        'position=${_lastPosition?.inMilliseconds ?? '-'}ms '
        'wedge=${_clockWedgeSuspected ? 1 : 0} '
        'frames=${_framesCounted ? _frames : '-'})',
      );
    } catch (_) {}
  }

  // -------------------------------------------------------------------------
  // Failure and its classification
  // -------------------------------------------------------------------------

  /// [reachable] is a server answer the caller already has (false from
  /// [noteServerTrouble]); null asks the server.
  ///
  /// [terminal]: the player or the server SAID the stream is over (an error
  /// it cannot recover from, a failed bring-up or open), so the card goes up
  /// at once. Everything else is this controller's reading of a still picture
  /// or a missed probe, and is held while the clock moves
  /// ([kStillMovingWindow]).
  void _fail(String why, {bool? reachable, bool terminal = false}) {
    if (_disposed || isFailing || _quietProbe) return;
    if (_clockMoving && !terminal && !serverLossOnly) {
      // See [kStillMovingWindow].
      if (_heldFailure == null) {
        _log('not failing while the picture\'s clock moves: $why');
      }
      _heldFailure = why;
      _heldReachable = reachable;
      return;
    }
    if (serverLossOnly) {
      _failQuietly(why, reachable);
      return;
    }
    _log('failed: $why');
    _endQualityRestartHold();
    _cancelSensors();
    _attemptResetTimer?.cancel();
    _attemptResetTimer = null;
    // Watch the picture from the moment the card goes up, not only from the
    // first reopen. A source that comes back BY ITSELF inside the backoff
    // window is then seen at once instead of sitting under a card that is
    // lying about a moving picture.
    _armProof();
    final generation = _generation;
    final seq = ++_failureSeq;
    // Provisional at once, so there is never a frozen picture with no words
    // on it, and plain, because nothing is known yet: the old provisional
    // cards ("Signal lost.", "Lost the connection.") were each wrong for
    // some source until the probe answered, and for a recording the probe's
    // answer never took "Signal lost." down (the owner, 2026-10-24).
    _setState(PlaybackFailureState.stalled);
    unawaited(_classify(generation, seq, reachable));
  }

  /// Phone mode ([serverLossOnly]): no card unless the server is gone.
  void _failQuietly(String why, bool? known) {
    _log('stopped: $why; asking the server');
    _endQualityRestartHold();
    _cancelSensors();
    _quietProbe = true;
    final generation = _generation;
    unawaited(() async {
      final reachable = known ?? await _probeReachable();
      _quietProbe = false;
      if (_disposed || generation != _generation || isFailing) return;
      if (reachable == false) {
        _attemptResetTimer?.cancel();
        _attemptResetTimer = null;
        _armProof();
        ++_failureSeq;
        _enterServerLost();
        return;
      }
      _log('the server answers; the player is left to its own handling');
      _serverGoneSeen = false;
      // The sensors go back on: a stall that goes on is asked about again.
      if (_buffering && _sawGenuinePicture) _armStall();
    }());
  }

  /// True when a probe answer belongs to a card that is no longer up: a new
  /// tune, a later card, or no card at all because the picture came back on
  /// its own while the probe was out. Nothing is decided on such an answer.
  bool _classificationStale(int generation, int seq) =>
      _disposed ||
      generation != _generation ||
      seq != _failureSeq ||
      !isFailing;

  /// The server first, for every source; then the source's own rule.
  Future<void> _classify(int generation, int seq, bool? known) async {
    final reachable = known ?? await _probeReachable();
    if (_classificationStale(generation, seq)) return;
    if (reachable == false) {
      _enterServerLost();
      return;
    }
    // True, or "could not tell" (the probe itself broke, which is not the
    // server failing to answer): the server is not blamed.
    if (reachable == true) _serverGoneSeen = false;
    await _classifyBySource(generation, seq);
  }

  /// What a failure means with the server answering. Leaves the server-lost
  /// card if it was up.
  Future<void> _classifyBySource(int generation, int seq) async {
    if (serverLossOnly) {
      // The phone shows only the plain card once the server is back and the
      // picture still is not.
      _setState(PlaybackFailureState.stalled);
      _scheduleRetry();
      return;
    }
    switch (_sourceKind) {
      case PlaybackSourceKind.aerial:
      case PlaybackSourceKind.aerialRecording:
        // The server answers and the stream the tuner was feeding broke: the
        // antenna side is the likely cause, and the only one that says so.
        _setState(PlaybackFailureState.signalLost);
        _scheduleRetry();
      case PlaybackSourceKind.internet:
        final reading = await _refreshBudget();
        if (_classificationStale(generation, seq)) return;
        if (reading?.refusesInternetTv == true) {
          _enterDataLimit();
          return;
        }
        // BOTH PROBES CAME BACK CLEAN: the server answered and the allowance
        // is not refusing internet television; what is left is the channel.
        // Saying so is not cosmetic: a viewer told their internet
        // has gone will get up and reset a router that was never the problem.
        _setState(PlaybackFailureState.channelDown);
        _scheduleRetry();
      case PlaybackSourceKind.local:
        _setState(PlaybackFailureState.channelDown);
        _scheduleRetry();
      case PlaybackSourceKind.recording:
      case PlaybackSourceKind.library:
        _setState(PlaybackFailureState.stalled);
        _scheduleRetry();
    }
  }

  /// True, false, or null when the probe threw. A probe that does not answer
  /// within [kProbeTimeout] is a server that did not answer: false.
  Future<bool?> _probeReachable() async {
    try {
      return await _serverReachable().timeout(kProbeTimeout);
    } on TimeoutException {
      return false;
    } catch (_) {
      return null;
    }
  }

  // -------------------------------------------------------------------------
  // The server going away
  // -------------------------------------------------------------------------

  /// Whether a player error is the transport failing rather than the stream:
  /// the engine's `network` (NSURLErrorDomain: refused, reset, timed out, a
  /// bad server response), or any error that names a 5xx status.
  static bool isServerTroubleError(Map<String, dynamic> event) {
    final kind = event['kind']?.toString() ?? '';
    if (kind == 'network') return true;
    final status = event['status'] ?? event['httpStatus'];
    final code = status is int ? status : int.tryParse('${status ?? ''}');
    if (code != null && code >= 500 && code < 600) return true;
    final message = event['message']?.toString() ?? '';
    return RegExp(r'\b(HTTP|status)\D{0,3}5\d\d\b', caseSensitive: false)
        .hasMatch(message);
  }

  /// Evidence that the server may be going away: its websocket closed, or a
  /// transport error from the player. The server is asked at once. Gone, and
  /// the picture has stopped: the server-lost card goes up now, without
  /// waiting out the stall threshold. Gone while the picture still plays off
  /// its buffer: nothing is shown yet, and the buffer running dry is the
  /// failure ([noteBuffering]). A card already up for another reason is
  /// re-asked, so a server that went away under it is said.
  void noteServerTrouble(String why) {
    if (_disposed) return;
    final state = _state.value;
    if (isFailing) {
      if (state == PlaybackFailureState.serverLost ||
          state == PlaybackFailureState.dataLimit) {
        return;
      }
      if (_troubleProbeInFlight) return;
      _troubleProbeInFlight = true;
      final generation = _generation;
      final seq = _failureSeq;
      unawaited(() async {
        final reachable = await _probeReachable();
        _troubleProbeInFlight = false;
        if (_classificationStale(generation, seq)) return;
        if (_state.value == PlaybackFailureState.serverLost) return;
        if (reachable == false) {
          _log('server trouble under the card: $why');
          _enterServerLost();
        }
      }());
      return;
    }
    if (!_sawFirstFrame || _viewerPaused || _appPaused || _quietProbe) return;
    if (_troubleProbeInFlight) return;
    _troubleProbeInFlight = true;
    final generation = _generation;
    unawaited(() async {
      final reachable = await _probeReachable();
      _troubleProbeInFlight = false;
      if (_disposed || generation != _generation || isFailing) return;
      if (reachable != false) return;
      if (_viewerPaused || _appPaused) return;
      _log('server not answering after $why');
      if ((_playing && !_buffering) || (serverLossOnly && !_buffering)) {
        // Still moving off the buffer; or, on the phone, not waiting on the
        // server at all (a pause there is not told to this controller).
        _serverGoneSeen = true;
        return;
      }
      _fail('server not answering after $why', reachable: false);
    }());
  }

  void _enterServerLost() {
    if (_disposed) return;
    _retryTimer?.cancel();
    _retryTimer = null;
    _proofTimer?.cancel();
    _proofTimer = null;
    _serverGoneSeen = true;
    if (_state.value != PlaybackFailureState.serverLost) {
      _serverProbeAttempt = 0;
    }
    _setState(PlaybackFailureState.serverLost);
    _scheduleServerProbe();
  }

  void _scheduleServerProbe() {
    if (_disposed || _state.value != PlaybackFailureState.serverLost) return;
    if (_retryTimer != null) return;
    final delay = serverProbeDelayFor(_serverProbeAttempt);
    _log('server probe in ${delay.inSeconds} s');
    _retryTimer = Timer(delay, () {
      _retryTimer = null;
      unawaited(_runServerProbe());
    });
    notifyListeners();
  }

  Future<void> _runServerProbe() async {
    if (_disposed || _state.value != PlaybackFailureState.serverLost) return;
    if (_reopenInFlight) return;
    final generation = _generation;
    final seq = _failureSeq;
    _serverProbeAttempt++;
    final reachable = await _probeReachable();
    if (_classificationStale(generation, seq)) return;
    if (_state.value != PlaybackFailureState.serverLost) return;
    if (reachable == false) {
      _scheduleServerProbe();
      return;
    }
    _log('the server answers again; bringing the picture back');
    _serverGoneSeen = false;
    // The card stays up through the reopen ("Reconnecting..."): the picture
    // proving itself is what takes it down, as for every other card.
    await _runRetry();
  }

  /// "Try again" on the server-lost card: ask now, and start the two minutes
  /// again before the choices come back.
  void tryAgainNow() {
    if (_disposed) return;
    if (_state.value == PlaybackFailureState.pictureLost) {
      // One more reopen, proved by a new frame; the notice again if not.
      _log('try again pressed on the lost picture');
      _pictureReopens = kPictureLostReopens - 1;
      _setState(PlaybackFailureState.none);
      _pictureReopen('try again pressed');
      return;
    }
    if (_state.value != PlaybackFailureState.serverLost) return;
    _log('try again pressed');
    _startChoicesTimer();
    _retryTimer?.cancel();
    _retryTimer = null;
    _serverProbeAttempt = 0;
    unawaited(_runServerProbe());
  }

  void _startChoicesTimer() {
    _choicesTimer?.cancel();
    _choicesOffered.value = false;
    _choicesTimer = Timer(kServerLostChoicesAfter, () {
      _choicesTimer = null;
      if (_disposed || _state.value != PlaybackFailureState.serverLost) return;
      _log('server lost for ${kServerLostChoicesAfter.inSeconds} s; '
          'offering Try again and Back');
      _choicesOffered.value = true;
      notifyListeners();
    });
  }

  void _stopChoicesTimer() {
    _choicesTimer?.cancel();
    _choicesTimer = null;
    if (!_notifierDisposed) _choicesOffered.value = false;
  }

  Future<DataBudgetReading?> _refreshBudget() async {
    if (_budgetFresh) return _budget;
    try {
      final reading = await _dataBudget().timeout(kProbeTimeout);
      _budget = reading;
      _budgetFresh = true;
      _budgetFreshTimer?.cancel();
      _budgetFreshTimer = Timer(kBudgetFreshness, () {
        _budgetFreshTimer = null;
        _budgetFresh = false;
      });
      return reading;
    } catch (_) {
      return null;
    }
  }

  void _enterDataLimit() {
    _cancelLoop();
    _setState(PlaybackFailureState.dataLimit);
  }

  // -------------------------------------------------------------------------
  // The loop
  // -------------------------------------------------------------------------

  void _scheduleRetry() {
    if (_disposed || !isFailing) return;
    if (_state.value == PlaybackFailureState.dataLimit ||
        _state.value == PlaybackFailureState.deviceCannotPlay ||
        _state.value == PlaybackFailureState.pictureLost) {
      return;
    }
    if (_state.value == PlaybackFailureState.serverLost) {
      // An attempt made under the server-lost card failed. The server is
      // asked again: still gone, its own loop goes on; answering, the card
      // is the source's, so it never goes on blaming a server that is back.
      unawaited(_reclassifyAfterServerLost());
      return;
    }
    if (_retryTimer != null) return;
    if (_endsHereInstead()) return;
    _log('retry in ${retryDelayFor(_attempt).inSeconds} s');
    _retryTimer = Timer(retryDelayFor(_attempt), () {
      _retryTimer = null;
      unawaited(_runRetry());
    });
    notifyListeners();
  }

  Future<void> _runRetry() async {
    if (_disposed || !isFailing) return;
    if (_state.value == PlaybackFailureState.dataLimit ||
        _state.value == PlaybackFailureState.deviceCannotPlay ||
        _state.value == PlaybackFailureState.pictureLost) {
      return;
    }
    // One reopen at a time. A reopen that is still talking to the server is
    // not helped by a second one racing it for the same tuner.
    if (_reopenInFlight) return;
    final generation = _generation;
    if (_sourceKind == PlaybackSourceKind.internet && !_budgetFresh) {
      // The budget can run out while the loop is running; ask before every
      // reopen once the last answer is a minute old.
      final reading = await _refreshBudget();
      if (_disposed || generation != _generation || !isFailing) return;
      if (reading?.refusesInternetTv == true) {
        _enterDataLimit();
        return;
      }
    }
    _attempt++;
    _log('reopen');
    _reopenInFlight = true;
    _attemptFailedInFlight = false;
    // The proof is armed now, so a picture that arrives while the reopen is
    // still returning counts; the WINDOW is not started until it has
    // returned (below).
    _armProof();
    _proofTimer?.cancel();
    _proofTimer = null;
    var threw = false;
    try {
      await _reopen();
    } catch (_) {
      threw = true;
    }
    if (_disposed || generation != _generation) return;
    _reopenInFlight = false;
    if (!isFailing || _state.value == PlaybackFailureState.dataLimit) return;
    if (threw || _attemptFailedInFlight) {
      _log(threw ? 'reopen failed' : 'reopen returned after a failed bring-up');
      _attemptFailedInFlight = false;
      _scheduleRetry();
      return;
    }
    // LT-5 (BEST-PRACTICES-AUDIT-2026-09-24). The window used to be armed
    // BEFORE the reopen, and a host's reopen is a release (up to 3 s) plus a
    // tune (8 to 20 s on an aerial channel), so any successful reopen slower
    // than ten seconds came back to find its window already spent, was
    // scored as failed, and the stream it had just opened was torn down and
    // tuned again as soon as the next delay ran out: a black blip and a
    // fresh tuner claim per slow attempt. The stream cannot prove itself
    // before it exists, so the ten seconds start here.
    _log('reopen returned; proof window ${kProofWindow.inSeconds} s');
    _proofExtended = false;
    _proofTimer = Timer(kProofWindow, _onProofTimeout);
  }

  /// Every failed attempt on a file passes here on its way to the next
  /// retry: the first failure once the server has answered, a reopen that
  /// threw or came back failed, a proof window that ran out. Inside the end
  /// region, a second one at the same place ends the item instead
  /// ([EndRegionLoopGuard]). Only for a film, an episode or a finished
  /// recording, only on the plain card (the server answered), and only when
  /// the host can end the item.
  bool _endsHereInstead() {
    final finish = _onEndUnplayable;
    if (finish == null) return false;
    if (_sourceKind != PlaybackSourceKind.library &&
        _sourceKind != PlaybackSourceKind.recording) {
      return false;
    }
    if (_state.value != PlaybackFailureState.stalled) return false;
    final position = _lastAdvanced ?? _lastPosition;
    final runtime = _duration > _knownRuntime ? _duration : _knownRuntime;
    Object? item;
    Duration? matter;
    try {
      item = _currentItemKey?.call();
      matter = _endMatterStart?.call();
    } catch (_) {
      // The host's answer is a refinement; without it the tail rule stands.
    }
    final storyOver = _storyOverEndsAtOnce &&
        position != null &&
        EndRegionLoopGuard.storyOverAt(
          position: position,
          runtime: runtime,
          endMatterStart: matter,
        );
    final ends = _endGuard.noteFailure(
      item: item,
      position: position,
      runtime: runtime,
      endMatterStart: matter,
      storyOver: storyOver,
    );
    final regionStart = _endGuard.lastRegionStart;
    if (!ends) {
      if (_endGuard.count > 0) {
        _log('end region: failure ${_endGuard.count} of '
            '${EndRegionLoopGuard.kRepeats} at $position (the region starts '
            'at $regionStart of $runtime)');
      }
      return false;
    }
    final why = storyOver
        ? 'failed at $position, past the story (the credits or the last '
            'stretch of $runtime)'
        : 'failed ${_endGuard.count} times at $position, inside the '
            'end (from $regionStart of $runtime)';
    _log('the end will not play: $why; the item ends here instead of '
        'another reopen');
    _endGuard.forget();
    _endQualityRestartHold();
    _cancelSensors();
    _cancelLoop();
    _attempt = 0;
    _setState(PlaybackFailureState.none);
    try {
      finish(why);
    } catch (_) {
      // The host's end is its own business; the loop has already stood down.
    }
    return true;
  }

  void _onProofTimeout() {
    _proofTimer = null;
    if (_disposed || !isFailing) return;
    // A2 (2026-10-16): the open was accepted and nothing has said it failed;
    // a stream that is late to deliver gets [kProofExtension] once more
    // before it is torn down and tuned again. See [kProofExtension].
    if (!_proofExtended) {
      _proofExtended = true;
      _log('no picture in ${kProofWindow.inSeconds} s; proof window '
          'extended by ${kProofExtension.inSeconds} s');
      _proofTimer = Timer(kProofExtension, _onProofTimeout);
      return;
    }
    _log('no picture in the proof window; next attempt');
    _scheduleRetry();
  }

  void _attemptFailed() {
    _proofTimer?.cancel();
    _proofTimer = null;
    if (_reopenInFlight) {
      _attemptFailedInFlight = true;
      return;
    }
    _scheduleRetry();
  }

  /// Arm the position-advance proof, measured from the next position seen.
  /// Armed when the card goes up (a source that recovers on its own) and
  /// again at every reopen (the attempt proving itself); the same proof
  /// either way, so there is only one way for the card to come down.
  void _armProof() {
    _proofArmed = true;
    _sawPlayingSinceReopen = _playing;
    _proofBase = null;
  }

  void _noteProofProgress(Duration position) {
    if (!_proofArmed || !_sawPlayingSinceReopen) return;
    final base = _proofBase;
    if (base == null || position < base) {
      _proofBase = position;
      return;
    }
    if (position - base >= kProofAdvance) _prove();
  }

  void _prove() {
    _log('picture proven');
    _proofArmed = false;
    _proofTimer?.cancel();
    _proofTimer = null;
    // The pending retry is cancelled, never left to fire: re-tuning a stream
    // that is already delivering tears down a programme that had come back.
    _retryTimer?.cancel();
    _retryTimer = null;
    // A reopen already in flight is LET COMPLETE rather than cancelled. By
    // the time it is in flight it has already released the old stream, so
    // abandoning it half way leaves nothing playing; letting it finish ends
    // with a stream on screen. [_runRetry] sees the cleared state when it
    // returns and schedules nothing more.
    _sawFirstFrame = true;
    // [_noteProofProgress] only calls this after a full [kProofAdvance] of
    // real position movement, so this IS the genuine proof _sawGenuinePicture
    // exists for; [notePosition] cannot set it itself here because it
    // returns early into [_noteProofProgress] while isFailing is true.
    _sawGenuinePicture = true;
    _setState(PlaybackFailureState.none);
    _tellPicture();
    // The count is held, not cleared: a source that comes back for a moment
    // and drops again continues from its last delay rather than hammering
    // the tuner at two-second intervals.
    _armAttemptReset();
    // THE SENSORS GO BACK ON HERE (A1, defect 3). [_fail] cancelled them
    // when the card went up, and the position that proved this recovery
    // returned into [_noteProofProgress] without ever reaching the branch
    // of [notePosition] that re-arms them. A one-second burst of picture
    // inside the backoff, followed by a freeze with the engine still
    // buffering, therefore ended as a frozen picture with no card and no
    // loop, for good: measured 2026-09-19, state none, zero reopens after
    // a hundred seconds. The picture that took the card down is watched from
    // this moment like any other. (Only the stall sensor needs arming here:
    // the proof required the engine to say it plays, so the ended rule
    // cannot hold yet and arms itself at the next "not playing".)
    if (_buffering) _armStall();
  }

  void _armAttemptReset() {
    _attemptResetTimer?.cancel();
    _attemptResetTimer = Timer(kAttemptResetHold, () {
      _attemptResetTimer = null;
      if (!isFailing) _attempt = 0;
    });
  }

  void _cancelLoop() {
    _retryTimer?.cancel();
    _retryTimer = null;
    _proofTimer?.cancel();
    _proofTimer = null;
    _attemptResetTimer?.cancel();
    _attemptResetTimer = null;
    _proofArmed = false;
    _sawPlayingSinceReopen = false;
    _proofBase = null;
  }

  bool _reclassifying = false;

  Future<void> _reclassifyAfterServerLost() async {
    if (_retryTimer != null || _reclassifying) return;
    final generation = _generation;
    final seq = _failureSeq;
    _reclassifying = true;
    final bool? reachable;
    try {
      reachable = await _probeReachable();
    } finally {
      _reclassifying = false;
    }
    if (_classificationStale(generation, seq)) return;
    if (_state.value != PlaybackFailureState.serverLost) return;
    if (reachable == false) {
      _scheduleServerProbe();
      return;
    }
    _log('the server answers but the picture did not come back');
    _serverGoneSeen = false;
    await _classifyBySource(generation, seq);
  }

  /// Whether the engine has said it plays on this tune. Set the instant
  /// `playing` goes true, which the engine reports on `play()`, before any
  /// frame (see [_sawGenuinePicture]).
  bool get sawFirstFrame => _sawFirstFrame;

  /// Whether this tune has shown a picture: the position has moved. The
  /// Apple TV's own refusal to play (`AppleTvCannotPlay`) counts only
  /// failures before one. [sawFirstFrame] is not that: on 2026-11-02 every
  /// play reached ready and the engine said playing before AVPlayer failed
  /// it at the first frame, so a rule read off [sawFirstFrame] never counted
  /// a single one of those plays.
  bool get sawGenuinePicture => _sawGenuinePicture;

  /// The loop stands down for good and the card comes off: the failure is
  /// the television's, not the stream's (`AppleTvCannotPlay`), and no
  /// reopen will change that. Like [retire], after which nothing the engine
  /// reports can raise a card or reopen the stream.
  void giveUp(String why) {
    if (_disposed) return;
    _log('giving up: $why');
    retire();
    if (_notifierDisposed || _state.value == PlaybackFailureState.none) return;
    _stopChoicesTimer();
    _state.value = PlaybackFailureState.none;
    notifyListeners();
  }

  void _setState(PlaybackFailureState next) {
    if (_disposed || _state.value == next) return;
    _log('state ${_state.value.name} -> ${next.name}');
    final was = _state.value;
    if (next == PlaybackFailureState.serverLost) {
      _startChoicesTimer();
    } else if (was == PlaybackFailureState.serverLost) {
      _stopChoicesTimer();
    }
    _state.value = next;
    notifyListeners();
  }

  /// Ends every sensor and the loop for good, without disposing the notifier.
  ///
  /// For a host whose ROUTE HAS BEEN LEFT (replaced by `go`, a deep link, a
  /// Top Shelf tile) while its widgets may still be in the tree: for the one
  /// frame the Navigator takes to remove them, or for the rest of the process
  /// if that frame's teardown is interrupted and the host's own `dispose` never
  /// runs. Measured on the television 2026-09-25: eight seconds after
  /// `go('/home')` this loop's reopen brought the film back on an invisible,
  /// unreachable host, because nothing had told the loop the film was over.
  /// After this nothing the engine reports can raise a card or reopen the
  /// stream, a reopen already in flight is ignored when it returns, and
  /// [dispose] still releases the notifier. Safe to call more than once.
  void retire() {
    if (_disposed) return;
    _disposed = true;
    _cancelSensors();
    _cancelLoop();
    _stopMemoryTimer?.cancel();
    _stopMemoryTimer = null;
    _movingTimer?.cancel();
    _movingTimer = null;
    _slowJoinHold?.cancel();
    _slowJoinHold = null;
    _budgetFreshTimer?.cancel();
    _budgetFreshTimer = null;
    _choicesTimer?.cancel();
    _choicesTimer = null;
    unawaited(_dropsSub?.cancel());
    _dropsSub = null;
    unawaited(_qualityRestartSub?.cancel());
    _qualityRestartSub = null;
  }

  bool _notifierDisposed = false;

  @override
  void dispose() {
    retire();
    // A host that retired this on the way out disposes it again from its own
    // dispose; the notifier goes once.
    if (_notifierDisposed) return;
    _notifierDisposed = true;
    _state.dispose();
    _choicesOffered.dispose();
    super.dispose();
  }
}
