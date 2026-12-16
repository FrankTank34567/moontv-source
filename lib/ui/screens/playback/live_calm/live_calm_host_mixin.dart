/// CALM! over the commercials of live television (TODO #67), the live host's
/// half: reading the marks the server publishes while a recording is being
/// written, noticing the viewer reach a break, putting a Calm clip on the one
/// engine, and getting the programme back.
///
/// Kept out of `appletv_livetv_overlay_host_screen.dart` so the hooks in that
/// host stay a few lines each, every one marked `LIVE CALM`:
///  * `with LiveCalmHostMixin` and the members under "What the host gives";
///  * [attachLiveCalm] in initState and [detachLiveCalm] in dispose;
///  * [liveCalmNotePosition] on every position tick, BEFORE the host's own
///    listeners, which return early while [liveCalmHolding];
///  * [liveCalmKey] at the top of the root key handler after Back, and
///    [liveCalmBack] first in its Back handling;
///  * [liveCalmOverlay] over the picture;
///  * [liveCalmHeldPosition] in the host's own "where is the viewer on the
///    recording" getter, so nothing files the clip's position as the
///    programme's.
///
/// THE SAME CALM AS A RECORDING, ON PURPOSE. Clip choice ([CalmSelector]),
/// the payload and its loudness gain ([calmClipPayload],
/// [calmLoudnessMatch]), the controller that ends a break four independent
/// ways ([CalmInterludeController]), the mark and the control on screen
/// ([CalmBreakOverlay]) and what the remote does during a break
/// ([calmBreakKeyFor]) are all the recording host's own. What is different
/// is only what live television forces:
///
///  1. THE MARKS GROW. A break is published while it is still running and its
///     end moves later as more commercials arrive, so a running Calm is
///     extended ([CalmInterludeController.extendTo]) and a break that grows
///     after Calm has ended may be filled again from there
///     ([LiveCalmBreaks]).
///  2. THE RETURN IS A REOPEN, NOT A REPLAY. The recording's growing file is
///     played through a ring the engine fills as it reads, and putting a
///     clip on the engine throws that ring away. So the programme is put
///     back by the host's own reach ([liveCalmReturnTo]): the same reopen a
///     Rewind before the ring or a jump past its edge makes, with its own
///     tuning card, its own failure card, and, for a channel's recording that
///     will not open, the channel live. That path is exercised every time a
///     viewer rewinds; a replay of the payload would be a new one.
///  3. NO FIGURE FOR THE PROGRAMME'S LOUDNESS. A recording is measured after
///     it is finished, so a live one uses the broadcast target
///     ([kLiveCalmAssumedProgrammeLufs]) unless its item carries a figure.
///  4. NO CONTROL ON THE SCREEN (the owner, 2026-11-23: "Drop the control (only for
///     live calm)"). A recording's break offers "Go to the program", which
///     goes past the commercials; live television has nothing past them to
///     go to. So over live the break draws the card and the ring and no
///     control, whatever the CALM! setting offers a recording, and Back is
///     the only way out: the first Back ends the break and shows the
///     commercials ("Press Back to watch them"), a second opens the guide.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/calm/calm_break_plan.dart';
import '../../../../data/calm/calm_clip.dart';
import '../../../../data/calm/calm_library_service.dart';
import '../../../../data/calm/calm_selection_engine.dart';
import '../../../../playback/appletv_backend.dart';
import '../../../../playback/calm_crossfade.dart';
import '../../../../playback/calm_fade.dart';
import '../../../../playback/calm_interlude.dart';
import '../../../../playback/calm_loudness.dart';
import '../../../../playback/commercial_marks.dart';
import '../../../../playback/in_progress_recording.dart';
import '../../../../playback/live_buffer.dart';
import '../../../../playback/live_calm.dart';
import '../../../../playback/live_calm_pictures.dart';
import '../../../../playback/live_recording_source.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/mtv_probe.dart';
import '../../../widgets/playback/calm_break_overlay.dart';
import '../../livetv/overlay/live_sound_cues.dart';

mixin LiveCalmHostMixin<T extends StatefulWidget> on State<T> {
  // -------------------------------------------------------------------
  // What the host gives
  // -------------------------------------------------------------------

  AppleTvBackend? get liveCalmBackend;
  PlaybackManager get liveCalmManager;
  MediaServerClient get liveCalmClient;
  UserPreferences get liveCalmPrefs;

  /// The recording being played (joined from a channel tune, or opened from
  /// Home or its item page), or null for a channel's own stream.
  LiveRecordingSource? get liveCalmRecording;

  /// The viewer's place on the recording's axis, or null before the first
  /// frame. The host's own getter, which returns [liveCalmHeldPosition]
  /// while a break is being filled.
  Duration? get liveCalmPosition;

  /// Whether the host can reopen the recording at a place of its choosing
  /// right now (its reach is armed). No reopen, no Calm: the one hard gate,
  /// as in a recording, is "can we get back".
  bool get liveCalmCanReturn;

  /// The hidden buffer the house is keeping for the channel on screen
  /// (`LiveBufferSession`), or null: none yet, refused, a recording opened
  /// from Recordings or Home, or the switch off. EVERY CHANNEL, not only one
  /// being recorded (TODO #67, design 2026-11-21).
  LiveBufferHandle? get liveCalmBuffer;

  /// How far behind the channel's own live edge the viewer is, while the
  /// channel's own stream plays (before the first return into the buffer);
  /// null at every other moment.
  Duration? get liveCalmChannelBehind;

  /// The buffer stopped answering: the host's session forgets it.
  void liveCalmBufferGone(String why);

  /// A stream that gives one event once the programme Calm put back is
  /// moving at the place it was put back to (null: the host cannot tell, and
  /// its first frame is taken for it). Subscribed after the reopen is made.
  /// The clip stays over the programme until then, and the dark through
  /// which a box without the crossfade returns holds until then (the owner
  /// 2026-11-24: no still and no cut).
  Stream<Object?>? liveCalmProgrammeAtPlace() => null;

  /// Whether the viewer's place on the file is known, not estimated: false
  /// while a file just opened is placed by its size, until the reader has
  /// caught up and the axis is anchored ([liveCalmPlaceKnown]). No break is
  /// decided before then.
  bool get liveCalmPlaceIsKnown => true;

  /// The break held back for the axis, logged once.
  Duration? _liveCalmHeldForAxis;

  bool _breakMayBeDecided(CommercialBreak brk) {
    if (liveCalmPlaceIsKnown) {
      _liveCalmHeldForAxis = null;
      return true;
    }
    if (_liveCalmHeldForAxis != brk.start) {
      _liveCalmHeldForAxis = brk.start;
      mtvProbe('MTV-CALM break ${brk.start.inSeconds}s held: the file\'s axis '
          'is not anchored yet (the place is an estimate)');
    }
    return false;
  }

  /// Something else owns the screen or the picture: the guide, a sheet or a
  /// panel, a scan, a pause, a tune in progress, the failure card, two
  /// pictures, the host leaving. A break reached then plays as it is.
  bool get liveCalmBlocked;

  /// Reopen the recording at [recordingTarget] (its own axis), exactly as a
  /// Rewind before the ring would; null is live. With the channel's own
  /// stream on screen and a buffer held, the reopen is into the buffer
  /// ([liveCalmBufferRaw] is its item): from then on the channel plays off
  /// the house's file, which is what keeps it a few minutes behind and every
  /// later break reachable. Completes when the tune has finished, whatever
  /// its outcome; a buffer that will not open plays the channel live.
  Future<void> liveCalmReturnTo(Duration? recordingTarget);

  /// A Calm clip is about to go on the engine: hide the bar, stop anything
  /// that would move the picture, mute the failure card's sensors, take the
  /// reach off the backend.
  void liveCalmWillStart();

  /// The programme is back (or its reopen has finished either way): let the
  /// host's own sensors believe the engine again.
  void liveCalmDidEnd();

  bool get liveCalmTopMenuOpen;
  void liveCalmOpenTopMenu();

  /// Where focus goes when the break ends (not while the top menu is down).
  void liveCalmReturnFocus();

  // --- More than one picture (the owner 2026-11-23, live_calm_pictures.dart) ---

  /// Which pictures are on the screen now. One, unless the host says.
  LiveCalmPictures get liveCalmPictures => LiveCalmPictures.one;

  /// Whether the host's picture has the sound (no other picture was given
  /// it).
  bool get liveCalmHostHeard => true;

  /// The host's sound as it should be with no sound rule over it: what the
  /// fades ease back to. The host's own level, never the engine's reading,
  /// which the sound rule has lowered.
  double get liveCalmFullVolume {
    try {
      return liveCalmBackend?.volume ?? 100;
    } catch (_) {
      return 100;
    }
  }

  /// Writes the host's sound again: its own level times [liveQuietLevel].
  void liveCalmApplyVolume() {}

  /// The channels the other pictures show (at live), so a later tune to one
  /// of them (a swap, Full screen) is known to have been watched at live a
  /// moment ago and is not put three minutes back into it.
  Iterable<String> get liveCalmOtherChannelIds => const <String>[];

  /// Whether the box has room for a CALM! clip in the big picture beside
  /// the others ([liveCalmBesidePicturesRoom]).
  Future<bool> liveCalmRoomBesidePictures() async {
    if (liveCalmClipFailedBesidePictures) {
      mtvProbe('MTV-CALM beside pictures: a clip drew nothing here earlier '
          'this session, the sound rule');
      return false;
    }
    return liveCalmBesidePicturesRoom();
  }

  // -------------------------------------------------------------------
  // State
  // -------------------------------------------------------------------

  CalmLibraryService? _liveCalmLibrary;
  final CalmSelector _liveCalmSelector = CalmSelector();
  final LiveCalmProgrammeGaps _liveCalmGaps = LiveCalmProgrammeGaps();
  final LiveCalmBreaks _liveCalmBreaks =
      LiveCalmBreaks(forgetAheadOnlyAfterViewerMove: true);

  /// The viewer pressed something that may move the playhead: a break
  /// answered ahead of where they land is theirs to have again (only their
  /// own move forgets it, [LiveCalmBreaks.forgetAheadOnlyAfterViewerMove]).
  void liveCalmNoteViewerMove() {
    _liveCalmBreaks.noteViewerMove();
    _liveQuiet.noteViewerMove();
  }
  CalmInterludeController? _liveCalmInterlude;
  Timer? _liveCalmPoll;
  bool _liveCalmPolling = false;

  /// The marks published on the recording being played, and whose they are.
  CommercialMarks _liveCalmMarks = CommercialMarks.empty;

  /// The buffer's snapped starts ([liveCalmSnappedStartsFromItem]), read
  /// with its marks.
  Set<Duration> _liveCalmSnapped = const <Duration>{};

  /// The buffer's item as last read, for its analysed-through stamp
  /// ([liveCalmAnalysedThroughFromItem]), judged fresh at each decision.
  Map<String, dynamic>? _liveCalmThroughRaw;

  /// Starts of the breaks whose end grew on the latest read
  /// (liveCalmGrowingBreaks): still on the screen at live.
  Set<Duration> _liveCalmGrowing = const <Duration>{};

  /// The buffer a detect-mode start-behind was made on (once per buffer).
  String? _liveCalmStartedBehindOn;

  /// The buffer the server clock's offset was last logged for.
  String? _liveCalmClockLoggedFor;
  String? _liveCalmMarksItemId;

  /// The recording's item as last read, for its loudness figure.
  Map<String, dynamic>? _liveCalmItemRaw;

  /// The buffer's item as last read, for the host's reopen into it, or null.
  Map<String, dynamic>? get liveCalmBufferRaw {
    final buffer = liveCalmBuffer;
    if (buffer == null || buffer.itemId != _liveCalmMarksItemId) return null;
    return _liveCalmItemRaw;
  }

  /// Reads of the buffer's item that failed in a row, while the channel's
  /// own stream plays. Two in a row is a buffer that is gone.
  int _liveCalmBufferMisses = 0;

  /// The buffer's stamp was seen on its item; its clearing means Record was
  /// pressed and it is a recording now.
  bool _liveCalmSawStamp = false;

  /// The Calm now covering a buffer's break: where the viewer was when it
  /// began, what had been written, whether the break's end was still open,
  /// and the mode its marks come by. Null for a recording's break.
  ({
    Duration calmFrom,
    Duration recordedAtStart,
    bool startedOpen,
    LiveBufferMode mode,
  })? _liveCalmBufferBreak;

  /// When the running buffer break was first seen taken back while Calm
  /// waits to hear whether it is a break after all ([liveCalmHoldTakenBack]),
  /// or null.
  DateTime? _liveCalmTakenBackAt;

  /// The programme is put back at live rather than at [_liveCalmReturnTo].
  bool _liveCalmReturnLive = false;

  /// Ticks of [_liveCalmTick] since the marks were last read, for the
  /// slower comskip cadence.
  int _liveCalmTicksSincePoll = 0;

  /// 5 s, for the at-live read of a detect buffer
  /// ([kLiveCalmMarksPollAtLive]); everything else the tick does runs every
  /// [_liveCalmWorkTicks] ticks, every 10 s as it always has.
  static const Duration _liveCalmTick = Duration(seconds: 5);
  static const int _liveCalmWorkTicks = 2;
  int _liveCalmTickCount = 0;

  /// Ticks since the last FULL read of the item. Between full reads, the
  /// at-live reads ask for ProviderIds only ([kLiveCalmLeanItemFields]) and
  /// are laid over the last full item ([liveCalmMergeLeanItem]).
  int _liveCalmTicksSinceFullRead = 0;

  /// Reads of the marks that failed in a row: each doubles the wait before
  /// the next ([liveCalmMarksPollAfterFailures]).
  int _liveCalmPollFailures = 0;

  /// The break being filled: where on the recording it started, the place
  /// Calm began (for extension arithmetic) and the break itself.
  CommercialBreak? _liveCalmBreak;
  Duration _liveCalmPlayFrom = Duration.zero;

  /// True from the moment a clip is put on the engine until the programme's
  /// reopen has finished: the host's own listeners stand aside for all of
  /// it. Longer lived than [liveCalmShowing].
  bool _liveCalmHolding = false;
  bool _liveCalmShowing = false;
  Duration _liveCalmReturnTo = Duration.zero;
  Timer? _liveCalmHoldTimeout;

  StreamSubscription<Object?>? _liveCalmClipPositionSub;
  StreamSubscription<bool>? _liveCalmClipCompletedSub;
  StreamSubscription<Map<String, dynamic>>? _liveCalmClipErrorSub;

  /// How long the host's sensors are held off while the programme is being
  /// reopened, at most. The reopen has its own budget and its own failure
  /// card; this only makes sure a reopen that never completes cannot leave
  /// the host deaf.
  static const Duration _holdCeiling = Duration(seconds: 45);

  /// the owner's fades (2026-11-22): the sound eases and the picture dims into
  /// Calm and back. The host draws [CalmFade.dark] as a black layer.
  ///
  /// Both fades write through the sound rule's level ([liveQuietLevel]) and
  /// ease back to the host's own level ([liveCalmFullVolume]), so a clip
  /// that hands a break to the sound rule brings the commercials back
  /// silent, and one that takes a break from it starts from silence.
  late final CalmFade liveCalmFade = CalmFade(
    setVolume: (v) async {
      try {
        await liveCalmBackend?.setVolume(v * liveQuietLevel);
      } catch (_) {}
    },
    volume: () => liveQuietLevel >= 1 ? _engineVolume() : liveCalmFullVolume,
    // Read at the fade back: the sound may have moved to or from this
    // picture while the clip played (several pictures, the owner 2026-11-23).
    restoreLevel: () => liveCalmFullVolume,
  );

  double _engineVolume() {
    try {
      return liveCalmBackend?.volume ?? 100;
    } catch (_) {
      return 100;
    }
  }

  /// The true crossfade (the owner 2026-11-22), on a box that can afford a
  /// second decode for the second it takes (never the A12): see
  /// [CalmCrossfade]. Short of that, [liveCalmFade].
  late final CalmCrossfade liveCalmCrossfade = CalmCrossfade(
    setMainVolume: (v) async {
      try {
        await liveCalmBackend?.setVolume(v * liveQuietLevel);
      } catch (_) {}
    },
    mainVolume: () =>
        liveQuietLevel >= 1 ? _engineVolume() : liveCalmFullVolume,
    mayCrossfade: () async =>
        !liveCalmSecondPictureUp && await calmCrossfadeRoom(),
  );

  /// True while another second picture is up (two pictures, the grid): the
  /// crossfade never makes a third.
  bool get liveCalmSecondPictureUp => false;

  // -------------------------------------------------------------------
  // The sound rule over the host's own picture (live_calm_pictures.dart)
  // -------------------------------------------------------------------

  final LiveQuietTracker _liveQuiet = LiveQuietTracker();
  late final LiveQuietFade _liveQuietFade = LiveQuietFade(
    apply: (_) {
      if (!_liveCalmGone) liveCalmApplyVolume();
    },
  );

  /// 1 (the host's sound as it is) down to 0 (its commercials' sound gone).
  /// The host multiplies its volume by this.
  double get liveQuietLevel => _liveQuietFade.level;

  /// True while the sound rule holds the host's commercials' sound down: the
  /// host draws the card ([kLiveQuietCueText]) on its picture.
  bool get liveQuietShowing => _liveQuiet.isQuiet;

  /// When the latest read of the marks was made, and what had been written
  /// then (the sound rule judges growth and freshness by the read).
  DateTime? _liveCalmReadAt;
  Duration? _liveCalmRecordedAtRead;

  /// The box's answer about room for a clip beside other pictures, and
  /// whether it is being asked.
  ({bool ok, DateTime at})? _liveCalmRoom;
  bool _liveCalmRoomAsking = false;
  LiveCalmPictures? _liveCalmPicturesSeen;

  /// A clip is handing its break to the sound rule: the commercials come
  /// back silent, and the rule takes over when the reopen has finished.
  CommercialBreak? _liveQuietAfterReturn;

  /// The break whose clip failed beside other pictures: the sound rule takes
  /// its rest once the programme is back.
  CommercialBreak? _liveQuietAfterFail;
  bool _liveQuietAfterReturnOpen = false;

  /// True once Calm's clip has been handed to the engine (the fades keep
  /// the programme on it for a second or two first).
  bool _liveCalmClipOnEngine = true;

  /// What counts as the clip being on the screen: a frame drawn on the
  /// surface where the engine says so, else its positions.
  Stream<Object?> _clipProofStream(AppleTvBackend backend) {
    bool drawn;
    try {
      drawn = calmProofIsDrawnFrame(surfaceMode: backend.surfaceMode);
    } catch (_) {
      drawn = false;
    }
    if (drawn) {
      mtvProbe('MTV-CALM proof of life: the first drawn frame, '
          '${kCalmClipFrameGrace.inSeconds} s at most');
      return backend.firstFrameStream.map<Object?>((_) => true);
    }
    return backend.positionStream.map<Object?>((p) => p);
  }

  Duration _clipFrameGrace(AppleTvBackend backend) {
    try {
      return calmProofIsDrawnFrame(surfaceMode: backend.surfaceMode)
          ? kCalmClipFrameGrace
          : const Duration(seconds: 12);
    } catch (_) {
      return const Duration(seconds: 12);
    }
  }

  /// The clip on the engine now, for the crossfade back.
  String? _liveCalmClipUrl;
  double? _liveCalmClipGainDb;

  /// The fades' layers over the picture (under the card and every menu):
  /// the crossfade's clip, then the black. Nothing at all while clear.
  Widget liveCalmFadeLayer() => Positioned.fill(
        child: IgnorePointer(
          child: Stack(
            fit: StackFit.expand,
            children: [
              CalmCrossfadeLayer(crossfade: liveCalmCrossfade),
              ValueListenableBuilder<double>(
                valueListenable: liveCalmFade.dark,
                builder: (context, dark, _) => dark <= 0
                    ? const SizedBox.shrink()
                    : ColoredBox(
                        color: const Color(0xFF000000).withValues(alpha: dark),
                      ),
              ),
            ],
          ),
        ),
      );

  /// Calm's clip onto the engine: crossfaded where the box can afford it,
  /// else through dark.
  Future<void> _playCalmClip(
    AppleTvBackend backend,
    String url,
    double? gainDb,
    Duration offset,
  ) async {
    _liveCalmClipUrl = url;
    _liveCalmClipGainDb = gainDb;
    // The fade down in front of the clip takes a second or more. A break
    // that ended in it (Back at once, a tune, the host retired) must not
    // have its clip put on the engine afterwards: the viewer saw the clip
    // pop up with sound over the return, or over the channel just tuned
    // (Fable review 2026-11-29, C-L1). The dark is then the return's, or
    // the abandon's, to lift.
    bool wanted() =>
        !_liveCalmGone && (_liveCalmInterlude?.isRunning ?? false);
    Future<void> playMain(Duration at) async {
      if (!wanted()) return;
      // A drawn frame can only be the clip's once it is asked for, and it may
      // come before play() returns: armed first. Positions (test doubles)
      // only after, so the programme's last ones never count.
      final drawn = _clipFrameGrace(backend) == kCalmClipFrameGrace;
      if (drawn) _liveCalmClipOnEngine = true;
      await backend.play(
        calmClipPayload(url: url, gainDb: gainDb),
        startPosition: at,
      );
      _liveCalmClipOnEngine = true;
    }
    if (liveQuietLevel < 1) {
      // A break the sound rule had: the commercials are silent already. No
      // crossfade (its blend would be from silence); through dark, and the
      // clip's own sound eases in.
      await liveCalmFade.out();
      if (!wanted()) return;
      _liveQuietFade.setSilently(1);
      await playMain(offset);
      if (!wanted()) return;
      liveCalmFade.intoAtFirstFrame(backend.positionStream);
      return;
    }
    final crossed = await liveCalmCrossfade.into(
      url: url,
      offset: offset,
      level: calmCrossfadeLevel(calmEngineVolume(() => backend.volume), gainDb),
      playMain: playMain,
      mainPositions: backend.positionStream,
    );
    if (crossed || !wanted()) return;
    await liveCalmFade.out();
    if (!wanted()) return;
    await playMain(offset);
    if (!wanted()) return;
    liveCalmFade.intoAtFirstFrame(backend.positionStream);
  }

  bool get liveCalmHolding => _liveCalmHolding;
  bool get liveCalmShowing => _liveCalmShowing;

  /// The place the viewer is owed while a break is being filled.
  Duration get liveCalmHeldPosition => _liveCalmReturnTo;

  /// Whether Calm over live TV is switched on (both settings).
  bool get liveCalmOn => liveCalmEnabled(liveCalmPrefs);

  /// The live marks for the recording being played, for the host's bar and
  /// its TiVo jump when the recording has no finished analysis.
  CommercialMarks get liveCalmMarks {
    final id = _liveCalmMarksSource;
    if (!liveCalmOn || id == null || id != _liveCalmMarksItemId) {
      return CommercialMarks.empty;
    }
    return _liveCalmMarks;
  }

  // -------------------------------------------------------------------
  // Lifecycle
  // -------------------------------------------------------------------

  /// What holds this host's picture from an automatic reopen (the A12,
  /// 2026-11-27): a CALM! clip standing in, its return under way, or the
  /// sound rule holding the commercials' sound down. Asked by the manager
  /// each time ([PlaybackManager.automaticReopenHold]): Automatic's moves
  /// wait for it, and the manager's own error recovery ends it properly
  /// first ([liveCalmEndForRestart]).
  String? liveCalmReopenHeldWhy() {
    if (_liveCalmGone) return null;
    if (_liveCalmHolding) {
      return (_liveCalmInterlude?.isRunning ?? false)
          ? 'a CALM! interlude'
          : 'CALM!\'s return';
    }
    if (_liveQuiet.isQuiet) return 'the sound rule\'s quiet hold';
    return null;
  }

  /// A restart of the picture that cannot wait ([why]): the hold ends
  /// properly first. A running CALM! interlude ends as its own end would
  /// (the card down, the programme back at the break's end, the fades
  /// cleared by the return), and that return IS the restart: true. A
  /// return already under way is left to finish, and the restart goes on
  /// (it is the programme's). The sound rule's hold ends at once, its sound
  /// back, and the restart goes on: false.
  bool liveCalmEndForRestart(String why) {
    if (_liveCalmGone) return false;
    final controller = _liveCalmInterlude;
    if (_liveCalmHolding && controller != null && controller.isRunning) {
      controller.endForRestart(why);
      return true;
    }
    if (_liveQuiet.isQuiet) {
      mtvProbe('MTV-CALM quiet big: ends for a restart that cannot wait '
          '($why)');
      _endHostQuiet(LiveQuietEnd.gone, ease: false, path: 'restart: $why');
    }
    return false;
  }

  late final AutomaticReopenHold _liveCalmReopenHold = AutomaticReopenHold(
    heldWhy: liveCalmReopenHeldWhy,
    endForRestart: liveCalmEndForRestart,
  );

  void attachLiveCalm() {
    try {
      liveCalmManager.addAutomaticReopenHold(this, _liveCalmReopenHold);
    } catch (_) {
      // A stand-in manager (the widget tests' mocks): nothing to hold.
    }
    // Every 10 s: a buffer whose source marks its own breaks is read that
    // often; a recording, and a buffer comskip marks, every 30 s
    // ([liveCalmBufferPoll]). A running Calm over a buffer's break is
    // retimed on every tick, because whether its end has settled moves with
    // the clock as well as with the marks.
    _liveCalmPoll = Timer.periodic(_liveCalmTick, (_) {
      _liveCalmTicksSinceFullRead++;
      if (++_liveCalmTickCount % _liveCalmWorkTicks == 0) {
        // The other pictures play at live: a tune to one of them later (a
        // swap, Full screen) is not put three minutes back into what was
        // just seen in it (review m9's rule, for every picture on the
        // screen).
        for (final id in liveCalmOtherChannelIds) {
          LiveCalmRecentLive.note(id);
        }
        _retimeBufferBreak();
      }
      final buffer = _bufferInPlay;
      final every = liveCalmMarksPollAfterFailures(
        buffer != null
            ? liveCalmBufferPoll(buffer.mode, behindLive: _bufferBehindLive())
            : kLiveCalmMarksPoll,
        _liveCalmPollFailures,
      );
      // Counted in ticks, not read off the wall clock, so the cadence is the
      // timer's own (and a test's fake time moves it).
      final ticks = every.inSeconds ~/ _liveCalmTick.inSeconds;
      if (++_liveCalmTicksSincePoll < (ticks < 1 ? 1 : ticks)) return;
      unawaited(liveCalmPollMarks());
    });
    if (liveCalmOn) _ensureLibrary();
  }

  /// The buffer, when it is what the host is playing or would return into:
  /// the channel's own stream is on screen, or the buffer has been joined.
  /// Null while a real recording plays (its own marks, its own rules).
  LiveBufferHandle? get _bufferInPlay {
    final buffer = liveCalmBuffer;
    if (buffer == null) return null;
    final recording = liveCalmRecording;
    if (recording == null || recording.itemId == buffer.itemId) return buffer;
    return null;
  }

  /// The item whose marks matter now: the recording playing, else the
  /// buffer the channel's own stream would return into.
  String? get _liveCalmMarksSource =>
      liveCalmRecording?.itemId ?? _bufferInPlay?.itemId;

  /// From the host's dispose. A break being filled is given up, not put
  /// back, and deliberately NOT unfrozen: the host stops the manager next,
  /// and the frozen place (the break's end) is the one that stop must report,
  /// not the clip's.
  void detachLiveCalm() {
    _liveCalmGone = true;
    try {
      liveCalmManager.removeAutomaticReopenHold(this);
    } catch (_) {}
    _liveCalmPoll?.cancel();
    _liveCalmPoll = null;
    _liveCalmHoldTimeout?.cancel();
    _liveCalmHoldTimeout = null;
    _liveCalmInterlude?.abandon();
    _liveCalmInterlude?.dispose();
    _liveCalmInterlude = null;
    _cancelClipListeners();
    _liveCalmHolding = false;
    _liveCalmShowing = false;
    liveCalmFade.dispose();
    liveCalmCrossfade.dispose();
    _liveQuietFade.dispose();
  }

  /// True once the host is being disposed: nothing may be redrawn, and the
  /// host's own sensors are already gone.
  bool _liveCalmGone = false;

  /// The host stays mounted but will never be seen or act again (the live
  /// host retired under a programme chosen in a panel): the marks are not
  /// read again and the reopen hold goes back to the manager, which now
  /// belongs to the programme chosen. The animations stay for the dispose
  /// that follows ([detachLiveCalm]).
  ///
  /// A TV, 2026-11-28: a retired host read its joined buffer's
  /// marks every 30 s for twelve hours after the buffer was gone (404,
  /// "3037 in a row").
  void liveCalmRetire() {
    if (_liveCalmGone) return;
    _liveCalmGone = true;
    _liveCalmReturnSeq++;
    try {
      liveCalmManager.removeAutomaticReopenHold(this);
    } catch (_) {}
    _liveCalmPoll?.cancel();
    _liveCalmPoll = null;
    _liveCalmHoldTimeout?.cancel();
    _liveCalmHoldTimeout = null;
    // A clip that was filling a break: its timers stop, and its listeners on
    // the engine (which now plays the programme chosen) go, so its end or
    // error never reaches this host. Not abandoned: that would tell the
    // host, and the manager is no longer this host's.
    _liveCalmInterlude?.dispose();
    _liveCalmInterlude = null;
    _cancelClipListeners();
    _liveCalmHolding = false;
    _liveCalmShowing = false;
    // The engine is the chosen programme's from here. A return caught part
    // way would otherwise keep the clip's texture up and heard until its
    // 35 s patience ran out (the "programme at its place" proof never comes
    // to a retired host), then ramp the film's volume; and a sound eased
    // down would wait for a dispose that may never come (Fable review
    // 2026-11-29, C-M3). Both end now. A fade never used does nothing.
    unawaited(liveCalmFade.clear());
    unawaited(liveCalmCrossfade.clear());
    // A fade of the sound rule under way writes no more volume.
    _liveQuietFade.dispose();
    mtvProbe('MTV-CALM live: the host retired; marks are not read again');
  }

  /// Whether the marks are still being read, for a test.
  @visibleForTesting
  bool get liveCalmPolls => _liveCalmPoll != null && !_liveCalmGone;

  /// The breaks answered so far, for a test.
  @visibleForTesting
  LiveCalmBreaks get liveCalmAnsweredForTest => _liveCalmBreaks;

  /// An item the server answered "not found" (404) for
  /// [kLiveCalmMarksGiveUpAfter] reads in a row: it is not read again while
  /// it is the item whose marks matter (a new item, a new tune, is read as
  /// usual). A deleted buffer answers 404 for ever; the reads of it used to
  /// go on for as long as the host lived. Any other failure (no network, a
  /// timeout, a server restarting) never counts: the reads go on, slower.
  String? _liveCalmDeadItemId;
  String? _liveCalmFailingItemId;
  int _liveCalmItemFailures = 0;

  void _ensureLibrary() {
    if (_liveCalmLibrary != null) return;
    try {
      _liveCalmLibrary = GetIt.instance<CalmLibraryService>();
    } catch (_) {
      return;
    }
    unawaited(_liveCalmLibrary!.ensureLoaded().catchError((_) {}));
  }

  /// Reads the recording's item for new marks. Every [kLiveCalmMarksPoll]
  /// while a recording plays with the setting on, and once at once when the
  /// host opens a recording. Nothing at all with the setting off.
  Future<void> liveCalmPollMarks() async {
    final id = _liveCalmMarksSource;
    if (id == null ||
        !liveCalmOn ||
        _liveCalmPolling ||
        _liveCalmGone ||
        !mounted ||
        id == _liveCalmDeadItemId) {
      return;
    }
    _ensureLibrary();
    final buffer = _bufferInPlay;
    final onChannelStream = buffer != null && liveCalmRecording == null;
    // A full read for a new item, with nothing kept, or every
    // [kLiveCalmMarksPoll]; the at-live reads between ask for ProviderIds.
    final full = id != _liveCalmMarksItemId ||
        _liveCalmItemRaw == null ||
        _liveCalmTicksSinceFullRead * _liveCalmTick.inSeconds >=
            kLiveCalmMarksPoll.inSeconds;
    _liveCalmPolling = true;
    _liveCalmTicksSincePoll = 0;
    if (full) _liveCalmTicksSinceFullRead = 0;
    try {
      final answer = full
          ? await liveCalmClient.itemsApi.getItem(id)
          : await liveCalmClient.itemsApi
              .getItem(id, fields: kLiveCalmLeanItemFields);
      if (!mounted || _liveCalmGone || _liveCalmMarksSource != id) return;
      final raw =
          full ? answer : liveCalmMergeLeanItem(_liveCalmItemRaw, answer);
      _liveCalmPollFailures = 0;
      _liveCalmBufferMisses = 0;
      _liveCalmItemFailures = 0;
      _liveCalmFailingItemId = null;
      if (buffer != null && buffer.itemId == id) _noteBufferStamp(raw);
      // Never across a gap the remote site published as programme (see
      // LiveCalmProgrammeGaps).
      final marks = _liveCalmGaps.apply(id, liveCalmMarksFromItem(raw));
      _liveCalmItemRaw = raw;
      final readAt = DateTime.now();
      _liveCalmReadAt = readAt;
      _liveCalmRecordedAtRead =
          InProgressRecording.recordedSoFar(raw, now: readAt);
      final changed = id != _liveCalmMarksItemId ||
          !_sameBreaks(marks, _liveCalmMarks);
      if (id != _liveCalmMarksItemId) {
        _liveCalmBreaks.clear();
        // Another file: a sound rule over the last one is over, and its
        // sound comes back at once.
        if (_liveQuiet.isQuiet) {
          _endHostQuiet(LiveQuietEnd.gone, ease: false, path: 'another file');
        }
        _liveQuiet.clear();
      }
      _liveCalmGrowing = id == _liveCalmMarksItemId
          ? liveCalmGrowingBreaks(_liveCalmMarks, marks)
          : const <Duration>{};
      _liveCalmMarks = marks;
      _liveCalmSnapped = liveCalmSnappedStartsFromItem(raw);
      _liveCalmThroughRaw = raw;
      _liveCalmMarksItemId = id;
      if (changed) {
        mtvProbe('MTV-CALM live marks item=$id '
            '${marks.breaks.map((b) => '${b.start.inSeconds}-${b.end.inSeconds}').join(',')}');
        _extendRunningBreak();
        _retimeBufferBreak();
        setState(() {});
      }
    } catch (e) {
      // No marks is live television as it always was.
      _liveCalmPollFailures++;
      mtvProbe('MTV-CALM live marks could not be read: ${e.runtimeType} '
          '(${full ? 'full' : 'lean'}, $_liveCalmPollFailures in a row)');
      if (_liveCalmFailingItemId != id || !liveCalmItemNotFound(e)) {
        _liveCalmFailingItemId = id;
        _liveCalmItemFailures = 0;
      }
      if (liveCalmItemNotFound(e) &&
          ++_liveCalmItemFailures >= kLiveCalmMarksGiveUpAfter) {
        _liveCalmDeadItemId = id;
        mtvProbe('MTV-CALM live marks: item=$id failed '
            '$_liveCalmItemFailures times in a row; not read again');
      }
      // Only the full reads count toward a buffer that has gone: the faster
      // at-live reads must not end a buffer sooner on a network blip.
      if (full && onChannelStream && ++_liveCalmBufferMisses >= 2) {
        _liveCalmBufferMisses = 0;
        liveCalmBufferGone('its item could not be read twice');
      }
    } finally {
      _liveCalmPolling = false;
    }
  }

  /// Record pressed turns the buffer into a recording: the server clears
  /// its stamp, and from then on it shows everywhere like any recording.
  void _noteBufferStamp(Map<String, dynamic>? raw) {
    final stamped = liveBufferStamped(raw);
    if (stamped) {
      _liveCalmSawStamp = true;
      return;
    }
    if (_liveCalmSawStamp) {
      _liveCalmSawStamp = false;
      final buffer = liveCalmBuffer;
      if (buffer != null) {
        LiveBufferItems.forget(buffer.itemId, timerId: buffer.timerId);
        mtvProbe('MTV-BUFFER ${buffer.itemId} is a recording now; shown');
      }
    }
  }

  static bool _sameBreaks(CommercialMarks a, CommercialMarks b) {
    if (a.breaks.length != b.breaks.length) return false;
    for (var i = 0; i < a.breaks.length; i++) {
      if (a.breaks[i] != b.breaks[i]) return false;
    }
    return true;
  }

  // -------------------------------------------------------------------
  // The break
  // -------------------------------------------------------------------

  /// One position tick. Starts Calm when the viewer is in a published break
  /// with enough of it left and nothing else owns the picture. [playing] is
  /// the engine's own word; a paused picture is never swapped.
  void liveCalmNotePosition({required bool playing}) {
    if (_liveCalmHolding || !playing || !liveCalmOn) return;
    final buffer = _bufferInPlay;
    if (buffer != null) {
      _noteBufferPosition(buffer);
      return;
    }
    final recording = liveCalmRecording;
    final position = liveCalmPosition;
    if (recording == null ||
        position == null ||
        recording.itemId != _liveCalmMarksItemId) {
      return;
    }
    if (_liveQuiet.isQuiet) {
      _stepHostQuiet(
        position: position,
        mode: LiveBufferMode.detect,
        recorded: InProgressRecording.recordedSoFar(_liveCalmItemRaw) ??
            position,
      );
      return;
    }
    final brk = _liveCalmBreaks.breakToFill(_liveCalmMarks, position);
    if (brk == null) return;
    // A recording's marks are comskip's too: never at their start.
    if (!liveCalmBreakStarted(brk,
        position: position, mode: LiveBufferMode.detect)) {
      return;
    }
    if (liveCalmBlocked) return;
    if (!_breakMayBeDecided(brk)) return;
    switch (_breakAction()) {
      case LiveCalmBreakAction.clip:
        _startBreak(brk, position);
      case LiveCalmBreakAction.askRoom:
        _askRoom();
      case LiveCalmBreakAction.quiet:
        _beginHostQuiet(
          brk,
          position: position,
          recorded:
              InProgressRecording.recordedSoFar(_liveCalmItemRaw) ?? position,
          mode: LiveBufferMode.detect,
        );
      case LiveCalmBreakAction.leave:
        break;
    }
  }

  /// True when a clip is on its way.
  bool _startBreak(CommercialBreak brk, Duration at) {
    final backend = liveCalmBackend;
    final library = _liveCalmLibrary;
    final recording = liveCalmRecording;
    if (backend == null || library == null || recording == null) return false;

    final plan = liveCalmPlan(liveCalmPrefs, calmAvailable: library.hasClips);
    // Answered either way, so a break the settings leave alone is not asked
    // about again on every tick.
    _liveCalmBreaks.noteFilled(brk, brk.end);
    if (!plan.playsCalm) {
      mtvProbe('MTV-CALM live break left to play, plan=${plan.name}');
      return false;
    }
    final remaining = calmBreakRemaining(
      breakStart: brk.start,
      breakEnd: brk.end,
      playFrom: at,
    );
    final canReturn = liveCalmCanReturn;
    CalmCue? cue;
    if (canReturn && remaining >= kCalmMinimumBreak) {
      final selection = _liveCalmSelector.select(
        CalmSelectionRequest(
          clips: library.clips,
          now: DateTime.now(),
          breakLength: remaining,
          programmeId: recording.itemId,
        ),
      );
      if (selection is CalmChosen) cue = selection.cue;
    }
    final url = cue == null
        ? null
        : calmClipStreamUrl(
            baseUrl: liveCalmClient.baseUrl,
            accessToken: liveCalmClient.accessToken,
            // Diagnostic builds only: a chosen clip for the engine probe.
            clipId: liveCalmDiagForceClipId ?? cue.clipId,
          );
    final refusal = calmInterludeRefusal(
      planPlaysCalm: true,
      haveClip: cue != null,
      haveClipUrl: url != null,
      programmeIsReplayable: canReturn,
      alreadyRunning: _liveCalmShowing || _liveCalmHolding,
      breakStart: brk.start,
      breakEnd: brk.end,
      playFrom: at,
      // A recording being written has no length yet; zero is "unknown".
      programmeDuration: Duration.zero,
    );
    if (refusal != CalmInterludeRefusal.none) {
      mtvProbe('MTV-CALM live break declined: ${refusal.name} '
          'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s '
          'pos=${at.inSeconds}s left=${remaining.inSeconds}s '
          'clips=${library.clips.length}');
      return false;
    }
    final chosen = cue!;
    final clipUrl = url!;
    final returnTo = Duration(
      milliseconds: (brk.end.inMicroseconds + 999) ~/ 1000,
    );
    final loudness = _loudnessFor(chosen.clipId);
    _liveCalmSelector.notePlayed(chosen);

    final controller = CalmInterludeController(
      firstFrameGrace: _clipFrameGrace(backend),
      playClip: (offset) =>
          _playCalmClip(backend, clipUrl, loudness.gainDb, offset),
      // Issued, not awaited: the reopen is a whole tune with its own budget
      // (far longer than the controller's six second retry), and it has its
      // own failure handling. A second attempt racing the first would be two
      // tunes at once. The hold ends when it finishes ([_onReturnIssued]).
      restoreProgramme: (to) async => _returnHome(to),
      nextVista: _nextVista,
      onChanged: _onInterludeChanged,
    );
    _liveCalmInterlude = controller;
    _liveCalmBreak = brk;
    _liveCalmPlayFrom = at;
    _liveCalmReturnTo = returnTo;
    _liveCalmHolding = true;

    // Continue Watching and the resume point must not hear the clip.
    try {
      liveCalmManager.freezeReporting(liveCalmManager.state.position);
    } catch (_) {}
    liveCalmWillStart();

    _liveCalmClipOnEngine = false;
    _liveCalmClipPositionSub = _clipProofStream(backend).listen((_) {
      // Proof of life is the clip's (a frame drawn, [calmProofIsDrawnFrame]),
      // not the programme's last positions while the fades run.
      if (_liveCalmClipOnEngine) _liveCalmInterlude?.noteClipFrame();
    });
    _liveCalmClipCompletedSub = backend.completedStream.listen((done) {
      if (done) _liveCalmInterlude?.noteClipEnded();
    });
    _liveCalmClipErrorSub = backend.errorStream.listen(
      (event) => _liveCalmInterlude?.noteClipFailed(event['message']),
    );

    mtvProbe(
      'MTV-CALM live filling break at ${at.inSeconds}s for '
      '${remaining.inSeconds}s, return ${returnTo.inSeconds}s, '
      'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s '
      'item=${recording.itemId} clip=${chosen.clipId} '
      'offset=${chosen.startOffset.inSeconds}s loop=${chosen.loop} '
      'control=no pool=${chosen.poolSize} ${loudness.probe}',
    );
    controller.start(
      playFor: remaining,
      returnTo: returnTo,
      startOffset: chosen.startOffset,
      loop: chosen.loop,
      // No control over live (the owner 2026-11-23, point 4 of this file's notes).
      offerSkip: false,
    );
    // HOUSE SYNC: a leader's break is the house's.
    liveCalmHouseEntered?.call(start: brk.start, end: brk.end, from: at);
    return true;
  }

  /// What has been written to the buffer so far, on its own axis.
  Duration? _bufferRecorded() =>
      InProgressRecording.recordedSoFar(liveCalmBufferRaw);

  /// How far behind what has been written the viewer is on the buffer in
  /// play; null when either is not known.
  Duration? _bufferBehindLive() {
    final recorded = _bufferRecorded();
    final position = _bufferPosition();
    if (recorded == null || position == null) return null;
    final behind = recorded - position;
    return behind.isNegative ? Duration.zero : behind;
  }

  /// The viewer's place on the buffer's axis: the joined file's own
  /// position, or, on the channel's own stream, what has been written less
  /// how far behind the channel's live edge they are. The two streams are
  /// the same Jellyfin live stream (the recorder is its second consumer), so
  /// their live edges are the same moment to within the source's own
  /// delivery; the server shrinks every mark by its measured mapping error,
  /// so a second off shows a sliver of advert rather than hiding programme.
  ///
  /// With [beforeStart], a viewer further behind on the channel's stream
  /// than the buffer has been written is NEGATIVE (before the file's start)
  /// rather than at its start: house sync must not take a place the file
  /// does not hold for one it does (2026-11-27, the A19 7 min behind on a
  /// buffer 3.5 min old told the A12 "0 ms").
  Duration? _bufferPosition({bool beforeStart = false}) {
    if (liveCalmRecording != null) return liveCalmPosition;
    final recorded = _bufferRecorded();
    final behind = liveCalmChannelBehind;
    if (recorded == null || behind == null) return null;
    final at = recorded - behind;
    return at.isNegative && !beforeStart ? Duration.zero : at;
  }

  void _noteBufferPosition(LiveBufferHandle buffer) {
    if (buffer.itemId != _liveCalmMarksItemId) return;
    if (_liveCalmClockLoggedFor != buffer.itemId) {
      _liveCalmClockLoggedFor = buffer.itemId;
      // Review I6: what the TV's clock is off the remote site's by, once a buffer.
      mtvProbe('MTV-CALM server clock offset='
          '${ServerClock.offset.inMilliseconds}ms '
          'samples=${ServerClock.sampleCount} item=${buffer.itemId}');
    }
    final position = _bufferPosition();
    final recorded = _bufferRecorded();
    if (position == null || recorded == null) return;
    // the owner 2026-11-22, antenna (detect) channels: a buffer that already holds
    // three minutes starts the viewer three minutes behind, quietly, so the
    // breaks comskip finds are ahead of them. Once per buffer, on the
    // channel's own stream only.
    final channelBehind = liveCalmChannelBehind;
    final now = DateTime.now();
    // Not when this TV was itself at live on the channel a moment ago (review
    // m9, 2026-11-22: a viewer who was at live, left and came back while
    // another TV held the buffer was put 180 s back into what they had just
    // watched).
    final seenAtLive = LiveCalmRecentLive.seenWithin(
      buffer.channelId,
      now: now,
    );
    if (buffer.existing &&
        liveCalmRecording == null &&
        channelBehind != null &&
        _liveCalmStartedBehindOn != buffer.itemId &&
        !seenAtLive &&
        // The big picture keeps the three minutes behind; a picture that
        // can have no clip (side by side, four equal, a small square) plays
        // at live, as the others beside it do.
        liveCalmClipAllowedIn(liveCalmPictures) &&
        !liveCalmBlocked) {
      final to = liveCalmDetectStartBehind(
        mode: buffer.mode,
        recorded: recorded,
        channelBehind: channelBehind,
        staysBehind: liveCalmStaysBehind(liveCalmPrefs),
      );
      if (to != null && liveCalmBufferRaw != null) {
        _liveCalmStartedBehindOn = buffer.itemId;
        mtvProbe('MTV-CALM live detect start behind: ${to.inSeconds}s of '
            '${recorded.inSeconds}s recorded item=${buffer.itemId}');
        unawaited(liveCalmReturnTo(to));
        return;
      }
    }
    if (liveCalmRecording == null &&
        channelBehind != null &&
        channelBehind <= kLiveCalmAtLiveTolerance) {
      LiveCalmRecentLive.note(buffer.channelId, now: now);
    }
    if (_liveQuiet.isQuiet) {
      _stepHostQuiet(position: position, mode: buffer.mode, recorded: recorded);
      return;
    }
    final brk = liveCalmBufferBreakToFill(
      _liveCalmBreaks,
      _liveCalmMarks,
      position: position,
      recorded: recorded,
      mode: buffer.mode,
      growing: _liveCalmGrowing,
      snapped: _liveCalmSnapped,
      analysedThrough:
          liveCalmAnalysedThroughFromItem(_liveCalmThroughRaw, DateTime.now()),
    );
    if (brk == null) return;
    if (liveCalmBlocked) return;
    if (!_breakMayBeDecided(brk)) return;
    switch (_breakAction()) {
      case LiveCalmBreakAction.clip:
        _startBufferBreak(brk, position, recorded, buffer);
      case LiveCalmBreakAction.askRoom:
        _askRoom();
      case LiveCalmBreakAction.quiet:
        _beginHostQuiet(
          brk,
          position: position,
          recorded: recorded,
          mode: buffer.mode,
        );
      case LiveCalmBreakAction.leave:
        break;
    }
  }

  // -------------------------------------------------------------------
  // More than one picture: the clip's room, the sound rule, the hand-overs
  // -------------------------------------------------------------------

  LiveCalmBreakAction _breakAction() => liveCalmBreakAction(
        pictures: liveCalmPictures,
        room: _roomAnswer(),
        hostHeard: liveCalmHostHeard,
      );

  bool? _roomAnswer() {
    final r = _liveCalmRoom;
    if (r == null) return null;
    if (DateTime.now().difference(r.at) > kLiveCalmRoomAnswerAge) return null;
    return r.ok;
  }

  /// Asks the box once for room for a clip beside the other pictures; the
  /// next tick (or [then]) decides with the answer.
  void _askRoom({VoidCallback? then}) {
    if (_liveCalmRoomAsking || _liveCalmGone) return;
    _liveCalmRoomAsking = true;
    final pictures = liveCalmPictures;
    unawaited(() async {
      var ok = false;
      try {
        ok = await liveCalmRoomBesidePictures();
      } catch (_) {
        ok = false;
      }
      _liveCalmRoomAsking = false;
      if (_liveCalmGone || !mounted) return;
      // Asked for one screen; a screen that changed meanwhile is asked
      // again.
      if (liveCalmPictures != pictures) return;
      _liveCalmRoom = (ok: ok, at: DateTime.now());
      mtvProbe('MTV-CALM beside pictures (${pictures.name}): '
          '${ok ? 'room for a clip' : 'no room, the sound rule'}');
      then?.call();
    }());
  }

  /// The sound rule takes [brk] on the host's picture, when its own entry
  /// rule agrees (an open break must be growing or still ahead of the
  /// viewer's place; [LiveQuietTracker.toQuiet]).
  void _beginHostQuiet(
    CommercialBreak brk, {
    required Duration position,
    required Duration recorded,
    required LiveBufferMode mode,
  }) {
    if (_liveQuiet.isQuiet) return;
    final b = _liveQuiet.toQuiet(
      marks: _liveCalmMarks,
      growing: _liveCalmGrowing,
      position: position,
      recorded: recorded,
      mode: mode,
      snapped: _liveCalmSnapped,
      analysedThrough:
          liveCalmAnalysedThroughFromItem(_liveCalmThroughRaw, DateTime.now()),
    );
    if (b == null || (b.start - brk.start).abs() > LiveCalmBreaks.sameBreakWithin) {
      return;
    }
    final open = liveCalmBreakOpen(b, recorded: recorded, mode: mode);
    _liveQuiet.begin(b, open: open, now: DateTime.now());
    mtvProbe('MTV-CALM quiet big: sound away for break '
        '${b.start.inSeconds}-${b.end.inSeconds}s at ${position.inSeconds}s '
        'open=$open mode=${mode.name} pictures=${liveCalmPictures.name} '
        'item=${_liveCalmMarksItemId ?? '-'}');
    _liveQuietFade.fadeOut();
    if (mounted) setState(() {});
  }

  void _stepHostQuiet({
    required Duration position,
    required Duration recorded,
    required LiveBufferMode mode,
  }) {
    final end = _liveQuiet.step(
      marks: _liveCalmMarks,
      growing: _liveCalmGrowing,
      readAt: _liveCalmReadAt,
      position: position,
      recorded: recorded,
      recordedAtRead: _liveCalmRecordedAtRead ?? recorded,
      mode: mode,
      now: DateTime.now(),
      marksAreThisPictures: _liveCalmMarksItemId == _liveCalmMarksSource,
      analysedThrough: liveCalmAnalysedThroughFromItem(
        _liveCalmThroughRaw,
        DateTime.now(),
      ),
    );
    if (end != null) _endHostQuiet(end, ease: true);
  }

  /// What ended the sound rule's last hold over this host, and when: the
  /// path, so a later give-up that finds nothing held can say which path
  /// got there first ([liveQuietAbandon]).
  ({String path, DateTime at})? _liveQuietLastEnd;

  /// The host's sound comes back for [why]: eased, or at once. [path] names
  /// which of the paths that end it for the same reason this is (the log
  /// alone could not tell a hand-over's from the pictures' own, 2026-11-27).
  void _endHostQuiet(LiveQuietEnd why, {required bool ease, String? path}) {
    if (_liveQuiet.isQuiet) {
      _liveQuietLastEnd = (path: path ?? why.name, at: DateTime.now());
    }
    final b = _liveQuiet.end(why);
    if (b != null) {
      switch (why) {
        case LiveQuietEnd.back:
        case LiveQuietEnd.gone:
        case LiveQuietEnd.takenBack:
          // The commercials were chosen (or the picture lost the sound):
          // no clip covers that break later either.
          _liveCalmBreaks.noteLeft(b);
        case LiveQuietEnd.programme:
          // One pod, one answer (the owner 2026-11-28): no clip for its next spots.
          _liveCalmBreaks.noteReleased(b);
        case LiveQuietEnd.ceiling:
          _liveCalmBreaks.noteFilled(b, b.end);
        case LiveQuietEnd.rewound:
        case LiveQuietEnd.toCalm:
          break;
      }
    }
    mtvProbe('MTV-CALM quiet big: sound back (${why.name}'
        '${path == null ? '' : ', $path'})'
        '${b == null ? '' : ' break ${b.start.inSeconds}-${b.end.inSeconds}s'}');
    if (why != LiveQuietEnd.toCalm) {
      if (ease) {
        _liveQuietFade.fadeBack();
      } else {
        _liveQuietFade.setNow(1);
      }
    }
    if (mounted && !_liveCalmGone) setState(() {});
  }

  /// Back on the host's picture while the sound rule holds its commercials'
  /// sound: it comes back, and that break is not faded (or covered) again.
  /// True when it did. Not for a CALM! clip ([liveCalmBack]).
  bool liveQuietBack() {
    if (!_liveQuiet.isQuiet) return false;
    LiveSoundCues.back();
    _endHostQuiet(LiveQuietEnd.back, ease: true);
    return true;
  }

  /// A tune that takes the engine (another channel): the sound rule's hold
  /// ends at once, so the new channel never starts silent.
  ///
  /// When another path already ended the hold a moment before (a hand-over
  /// changes the pictures first, and [liveCalmPicturesChanged] gives the
  /// sound back when this picture loses it; the A19, 2026-11-27, 0.4 s
  /// before the adoption's own give-up), the line still says so and names
  /// that path, so the log never looks like the give-up was skipped.
  void liveQuietAbandon(String why) {
    if (_liveQuiet.isQuiet) {
      mtvProbe('MTV-CALM quiet big: given up ($why)');
      _endHostQuiet(LiveQuietEnd.gone, ease: false, path: why);
    } else {
      final last = _liveQuietLastEnd;
      if (last != null &&
          DateTime.now().difference(last.at) <= kLiveQuietRecentEnd) {
        final ms = DateTime.now().difference(last.at).inMilliseconds;
        mtvProbe('MTV-CALM quiet big: given up ($why): already ended '
            '${(ms / 1000).toStringAsFixed(1)} s before by ${last.path}');
      }
      if (liveQuietLevel < 1) _liveQuietFade.setNow(1);
    }
    _liveQuietAfterReturn = null;
  }

  /// How recent an end of the sound rule's hold [liveQuietAbandon] names.
  static const Duration kLiveQuietRecentEnd = Duration(seconds: 5);

  /// The pictures on the screen changed, or the sound moved (the host calls
  /// this from its two pictures, grid and Picture in Picture listeners).
  ///
  ///  * A clip running over a break: kept where a clip may still play (with
  ///    room, beside other pictures); else the break goes to the sound rule
  ///    (the commercials come back silent, with the card) when the host's
  ///    picture has the sound, or plays as it is when it has not.
  ///  * The sound rule over the host's picture: ends at once when the host
  ///    lost the sound or went into Apple's window; hands the rest of the
  ///    break to a clip when the screen became one where a clip may play.
  void liveCalmPicturesChanged() {
    if (_liveCalmGone) return;
    final pictures = liveCalmPictures;
    if (pictures != _liveCalmPicturesSeen) {
      // Another screen is another box's worth of memory: ask again.
      _liveCalmPicturesSeen = pictures;
      _liveCalmRoom = null;
    }
    final controller = _liveCalmInterlude;
    if (_liveCalmShowing && controller != null && controller.isRunning) {
      switch (liveCalmOnPicturesChange(
        now: pictures,
        room: _roomAnswer(),
        hostHeard: liveCalmHostHeard,
      )) {
        case LiveCalmChange.keep:
          break;
        case LiveCalmChange.askRoom:
          _askRoom(then: liveCalmPicturesChanged);
        case LiveCalmChange.toQuiet:
          _clipToProgramme(quiet: true);
        case LiveCalmChange.toProgramme:
          _clipToProgramme(quiet: false);
      }
      return;
    }
    if (!_liveQuiet.isQuiet) return;
    if (!liveCalmHostHeard || pictures == LiveCalmPictures.appleWindow) {
      // Silent now (another picture has the sound), or not on this screen:
      // nothing to ease back, and never silent when it is heard again.
      _endHostQuiet(
        LiveQuietEnd.gone,
        ease: false,
        path: 'the pictures changed: ${pictures.name}'
            '${liveCalmHostHeard ? '' : ', this picture not heard'}',
      );
      return;
    }
    if (!liveCalmClipAllowedIn(pictures) || liveCalmBlocked) return;
    switch (_breakAction()) {
      case LiveCalmBreakAction.clip:
        _quietToClip();
      case LiveCalmBreakAction.askRoom:
        _askRoom(then: liveCalmPicturesChanged);
      case LiveCalmBreakAction.quiet:
      case LiveCalmBreakAction.leave:
        break;
    }
  }

  /// A clip ends because the screen changed under it: the programme comes
  /// back where the viewer is (the override's place, the commercials still
  /// running), and with [quiet] their sound stays down and the sound rule
  /// takes the rest of the break.
  void _clipToProgramme({required bool quiet}) {
    final controller = _liveCalmInterlude;
    final brk = _liveCalmBreak;
    final at = controller?.startedAt;
    if (controller == null || at == null || brk == null) return;
    final started = _liveCalmBufferBreak;
    final from = started?.calmFrom ?? _liveCalmPlayFrom;
    final elapsed = DateTime.now().difference(at);
    final target = liveCalmOverrideTarget(
      calmFrom: from,
      elapsed: elapsed,
      recordedAtStart: started?.recordedAtStart,
      startedOpen: started?.startedOpen ?? false,
    );
    mtvProbe('MTV-CALM clip ends, the pictures changed '
        '(${liveCalmPictures.name}): break=${brk.start.inSeconds}-'
        '${brk.end.inSeconds}s to=${target == null ? 'live' : '${target.inSeconds}s'} '
        '${quiet ? 'the sound rule takes the rest' : 'the commercials play'}');
    if (quiet) {
      _liveQuietAfterReturn = brk;
      _liveQuietAfterReturnOpen = started?.startedOpen ?? false;
    }
    if (target == null) {
      _liveCalmReturnLive = true;
      controller.viewerAsked();
    } else {
      _liveCalmReturnTo = target;
      controller.viewerOverride(target);
    }
  }

  /// The sound rule hands the rest of its break to a clip (the screen
  /// became one big picture). The sound is already down, so the clip comes
  /// up from silence; if the clip will not start, the sound rule goes on.
  void _quietToClip() {
    final b = _liveQuiet.quietBreak;
    final buffer = _bufferInPlay;
    final position = buffer != null ? _bufferPosition() : liveCalmPosition;
    if (b == null || position == null) return;
    var started = false;
    if (buffer != null) {
      final recorded = _bufferRecorded();
      if (recorded == null) return;
      started = _startBufferBreak(b, position, recorded, buffer);
    } else {
      started = _startBreak(b, position);
    }
    if (started) _endHostQuiet(LiveQuietEnd.toCalm, ease: false);
  }

  /// A Calm over one of the buffer's breaks: [_startBreak]'s steps, with the
  /// return worked out by [liveCalmBufferReturn] and retimed as the marks
  /// grow and the clock runs ([_retimeBufferBreak]).
  bool _startBufferBreak(
    CommercialBreak brk,
    Duration at,
    Duration recorded,
    LiveBufferHandle buffer,
  ) {
    final backend = liveCalmBackend;
    final library = _liveCalmLibrary;
    if (backend == null || library == null) return false;
    final plan = liveCalmPlan(liveCalmPrefs, calmAvailable: library.hasClips);
    final open = liveCalmBreakOpen(brk, recorded: recorded, mode: buffer.mode);
    _liveCalmBreaks.noteFilled(brk, brk.end);
    if (!plan.playsCalm) {
      mtvProbe('MTV-CALM live break left to play, plan=${plan.name}');
      return false;
    }
    final staysBehind = liveCalmStaysBehind(liveCalmPrefs);
    final ret = liveCalmBufferReturn(
      breakEnd: brk.end,
      calmFrom: at,
      recordedAtStart: recorded,
      elapsed: Duration.zero,
      mode: buffer.mode,
      staysBehind: staysBehind,
      startedOpen: open,
      breakStart: brk.start,
    );
    // The programme is put back from the buffer: joined, the host's own
    // reach; on the channel's own stream, a reopen into the buffer's file,
    // which needs the item as read (its Path).
    final canReturn = liveCalmRecording != null
        ? liveCalmCanReturn
        : liveCalmBufferRaw != null;
    // An open break's remaining length is not known; the clip chooser is
    // asked for the ceiling's worth and the refusal rules for at least a
    // minute, so a break first seen at live is not "too short".
    final lengthFor = ret.playFor < const Duration(minutes: 1)
        ? const Duration(minutes: 1)
        : ret.playFor;
    final refusalEnd = open && brk.end < at + lengthFor ? at + lengthFor : brk.end;
    CalmCue? cue;
    if (canReturn) {
      final selection = _liveCalmSelector.select(
        CalmSelectionRequest(
          clips: library.clips,
          now: DateTime.now(),
          breakLength: lengthFor,
          programmeId: buffer.itemId,
        ),
      );
      if (selection is CalmChosen) cue = selection.cue;
    }
    final url = cue == null
        ? null
        : calmClipStreamUrl(
            baseUrl: liveCalmClient.baseUrl,
            accessToken: liveCalmClient.accessToken,
            // Diagnostic builds only: a chosen clip for the engine probe.
            clipId: liveCalmDiagForceClipId ?? cue.clipId,
          );
    final refusal = calmInterludeRefusal(
      planPlaysCalm: true,
      haveClip: cue != null,
      haveClipUrl: url != null,
      programmeIsReplayable: canReturn,
      alreadyRunning: _liveCalmShowing || _liveCalmHolding,
      breakStart: brk.start,
      breakEnd: refusalEnd,
      playFrom: at,
      programmeDuration: Duration.zero,
    );
    if (refusal != CalmInterludeRefusal.none) {
      mtvProbe('MTV-CALM live buffer break declined: ${refusal.name} '
          'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s '
          'pos=${at.inSeconds}s recorded=${recorded.inSeconds}s '
          'open=$open clips=${library.clips.length}');
      return false;
    }
    final chosen = cue!;
    final clipUrl = url!;
    final loudness = _loudnessFor(chosen.clipId);
    _liveCalmSelector.notePlayed(chosen);

    final controller = CalmInterludeController(
      firstFrameGrace: _clipFrameGrace(backend),
      playClip: (offset) =>
          _playCalmClip(backend, clipUrl, loudness.gainDb, offset),
      restoreProgramme: (to) async => _returnHome(to),
      nextVista: _nextVista,
      onChanged: _onInterludeChanged,
    );
    final returnTo = ret.returnTo ?? brk.end;
    _liveCalmInterlude = controller;
    _liveCalmBreak = brk;
    _liveCalmPlayFrom = at;
    _liveCalmReturnTo = returnTo;
    _liveCalmReturnLive = ret.returnTo == null;
    _liveCalmTakenBackAt = null;
    _liveCalmBufferBreak = (
      calmFrom: at,
      recordedAtStart: recorded,
      startedOpen: open,
      mode: buffer.mode,
    );
    _liveCalmHolding = true;

    try {
      liveCalmManager.freezeReporting(liveCalmManager.state.position);
    } catch (_) {}
    liveCalmWillStart();

    _liveCalmClipOnEngine = false;
    _liveCalmClipPositionSub = _clipProofStream(backend).listen((_) {
      // Proof of life is the clip's (a frame drawn, [calmProofIsDrawnFrame]),
      // not the programme's last positions while the fades run.
      if (_liveCalmClipOnEngine) _liveCalmInterlude?.noteClipFrame();
    });
    _liveCalmClipCompletedSub = backend.completedStream.listen((done) {
      if (done) _liveCalmInterlude?.noteClipEnded();
    });
    _liveCalmClipErrorSub = backend.errorStream.listen(
      (event) => _liveCalmInterlude?.noteClipFailed(event['message']),
    );

    mtvProbe(
      'MTV-CALM live buffer filling break at ${at.inSeconds}s '
      '(${liveCalmRecording == null ? 'channel stream' : 'buffer joined'}) '
      'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s '
      'recorded=${recorded.inSeconds}s open=$open mode=${buffer.mode.name} '
      'stayBehind=$staysBehind $ret item=${buffer.itemId} '
      'clip=${chosen.clipId} offset=${chosen.startOffset.inSeconds}s '
      'control=no ${loudness.probe}',
    );
    controller.start(
      playFor: ret.playFor,
      returnTo: returnTo,
      startOffset: chosen.startOffset,
      loop: chosen.loop,
      // No control over live (the owner 2026-11-23, point 4 of this file's notes).
      offerSkip: false,
      endKnown: ret.endKnown,
    );
    // HOUSE SYNC: a leader's break is the house's.
    liveCalmHouseEntered?.call(
      start: brk.start,
      end: open ? null : brk.end,
      from: at,
    );
    return true;
  }

  /// The running Calm over a buffer's break, worked out again: a later end
  /// in the marks, or an end that has now settled with the clock.
  void _retimeBufferBreak() {
    final controller = _liveCalmInterlude;
    final brk = _liveCalmBreak;
    final started = _liveCalmBufferBreak;
    final at = controller?.startedAt;
    if (controller == null ||
        brk == null ||
        started == null ||
        at == null ||
        !controller.isRunning) {
      return;
    }
    // HOUSE SYNC: the group's break is the leader's to end.
    if (_liveCalmHouseBreak) return;
    // The same break in the marks as now read: its start within the
    // server's wobble, or the place Calm began inside it. Its end may have
    // moved later (still running) or EARLIER (review I3: the server cut it
    // short); a break no longer in the buffer's own marks was taken back,
    // and the programme comes back where the viewer was, at once.
    // A mark starting at or after this break's end is another break, never
    // this one (server review M-1): see [liveCalmSameRunningBreak].
    final found = liveCalmSameRunningBreak(_liveCalmMarks.breaks, brk);
    final marksAreTheBuffers =
        _liveCalmMarksItemId != null &&
        _liveCalmMarksItemId == _bufferInPlay?.itemId;
    if (found == null && marksAreTheBuffers) {
      // A first word taken back while the remote site may still name the break:
      // Calm waits, its return set to where the viewer was
      // ([liveCalmHoldTakenBack]; the owner 2026-11-27, the flicker).
      final now = DateTime.now();
      final firstSeen = _liveCalmTakenBackAt ?? now;
      final itemId = _liveCalmMarksItemId!;
      final hold = liveCalmHoldTakenBack(
        takenBack: brk,
        mode: started.mode,
        startedOpen: started.startedOpen,
        heldFor: now.difference(firstSeen),
        marks: _liveCalmMarks.breaks,
        analysedThrough:
            liveCalmAnalysedThroughFromItem(_liveCalmThroughRaw, now),
        insidePublishedProgramme: _liveCalmGaps.covers(itemId, brk.start) ||
            _liveCalmGaps.covers(itemId, started.calmFrom),
      );
      if (hold) {
        final waitUntil = firstSeen.add(kLiveCalmTakeBackHold);
        if (_liveCalmTakenBackAt == null) {
          _liveCalmTakenBackAt = firstSeen;
          mtvProbe('MTV-CALM live break taken back '
              'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s while the '
              'server may still name it: Calm waits up to '
              '${kLiveCalmTakeBackHold.inSeconds}s, its return '
              '${started.calmFrom.inSeconds}s');
        }
        // An end already known cannot be held open: back now, as before.
        if (!controller.endKnown) {
          if (controller.retime(
            playFor: waitUntil.difference(at),
            returnTo: started.calmFrom,
            endKnown: false,
            now: now,
          )) {
            _liveCalmReturnTo = started.calmFrom;
            _liveCalmReturnLive = false;
            if (mounted) setState(() {});
          }
          return;
        }
      }
      mtvProbe('MTV-CALM live break taken back '
          'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s: back to '
          '${started.calmFrom.inSeconds}s'
          '${_liveCalmTakenBackAt == null ? '' : ' (waited ${now.difference(firstSeen).inSeconds}s)'}');
      if (controller.shortenTo(
        playFor: Duration.zero,
        returnTo: started.calmFrom,
      )) {
        _liveCalmReturnTo = started.calmFrom;
        _liveCalmReturnLive = false;
        if (mounted) setState(() {});
      }
      return;
    }
    if (found != null && _liveCalmTakenBackAt != null) {
      mtvProbe('MTV-CALM live break back in the marks '
          'seg=${found.start.inSeconds}-${found.end.inSeconds}s after '
          '${DateTime.now().difference(_liveCalmTakenBackAt!).inSeconds}s: '
          'Calm carries on');
      _liveCalmTakenBackAt = null;
    }
    final end = found?.end ?? brk.end;
    final ret = liveCalmBufferReturn(
      breakEnd: end,
      calmFrom: started.calmFrom,
      recordedAtStart: started.recordedAtStart,
      elapsed: DateTime.now().difference(at),
      mode: started.mode,
      staysBehind: liveCalmStaysBehind(liveCalmPrefs),
      startedOpen: started.startedOpen,
      breakStart: found?.start ?? brk.start,
    );
    final returnTo = ret.returnTo ?? end;
    final shrunk = end < brk.end;
    if (shrunk) {
      mtvProbe('MTV-CALM live break shortened '
          'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s now ends '
          '${end.inSeconds}s');
    }
    if (shrunk
        ? controller.shortenTo(playFor: ret.playFor, returnTo: returnTo)
        : controller.retime(
            playFor: ret.playFor,
            returnTo: returnTo,
            endKnown: ret.endKnown,
          )) {
      _liveCalmBreak = CommercialBreak(brk.start, end);
      _liveCalmReturnTo = returnTo;
      _liveCalmReturnLive = ret.returnTo == null;
      if (mounted) setState(() {});
    }
  }

  /// A later read says the break being filled goes on longer: hold the Calm.
  void _extendRunningBreak() {
    // A buffer's break has its own arithmetic ([_retimeBufferBreak]).
    if (_liveCalmBufferBreak != null) return;
    // HOUSE SYNC: the group's break is the leader's to end.
    if (_liveCalmHouseBreak) return;
    final controller = _liveCalmInterlude;
    final brk = _liveCalmBreak;
    if (controller == null || brk == null || !controller.isRunning) return;
    // The remote site's detector also takes a break back, or cuts its end short
    // (server-live-comskip: the pod gate, the programme it has published,
    // the transition rule), on a recording exactly as on a buffer. Until
    // 2026-12-12 only a buffer's break heard that ([_retimeBufferBreak]);
    // over a recording Calm ran on to the end it was first given, over
    // programme. the owner's rule: CALM! ends the instant the ads end, and when in
    // doubt never covers programme. Only on marks that are this recording's.
    final recordingId = liveCalmRecording?.itemId;
    if (recordingId != null && _liveCalmMarksItemId == recordingId) {
      final change = liveCalmRecordingBreakChange(
        _liveCalmMarks.breaks,
        running: brk,
        playFrom: _liveCalmPlayFrom,
      );
      if (change != null) {
        mtvProbe('MTV-CALM live break '
            '${change.takenBack ? 'taken back' : 'shortened'} '
            'seg=${brk.start.inSeconds}-${brk.end.inSeconds}s: back to '
            '${change.returnTo.inSeconds}s');
        if (controller.shortenTo(
          playFor: change.playFor,
          returnTo: change.returnTo,
        )) {
          _liveCalmReturnTo = change.returnTo;
          if (!change.takenBack) {
            _liveCalmBreak = CommercialBreak(brk.start, change.returnTo);
          }
          if (mounted) setState(() {});
        }
        return;
      }
    }
    final end = LiveCalmBreaks.extensionFor(
      _liveCalmMarks,
      runningStart: brk.start,
      returnTo: controller.returnTo,
    );
    if (end == null) return;
    final returnTo = Duration(milliseconds: (end.inMicroseconds + 999) ~/ 1000);
    final playFor = calmBreakRemaining(
      breakStart: brk.start,
      breakEnd: returnTo,
      playFrom: _liveCalmPlayFrom,
    );
    if (controller.extendTo(playFor: playFor, returnTo: returnTo)) {
      _liveCalmReturnTo = returnTo;
      _liveCalmBreak = CommercialBreak(brk.start, returnTo);
      if (mounted) setState(() {});
    }
  }

  /// A fresh vista for what is left of the break; the recording host's
  /// `_nextCalmVista`, on this host's selector and library.
  ///
  /// On the channel's own stream too (2026-11-27, the A19 on a fresh KAAA
  /// buffer): a break covered from the channel's stream has no recording
  /// open, and this asked for one, so a clip that ran out five minutes into
  /// a growing break was "nothing fresh to play, wrapping the last vista"
  /// with 78 clips in the library. The programme is the buffer's then, as
  /// when the break began ([_startBufferBreak]).
  Future<bool> _nextVista(Duration remaining) async {
    final backend = liveCalmBackend;
    final library = _liveCalmLibrary;
    final programmeId = liveCalmRecording?.itemId ?? _bufferInPlay?.itemId;
    if (backend == null || library == null || programmeId == null || !mounted) {
      final String why = backend == null
          ? 'no engine'
          : library == null
              ? 'no library'
              : programmeId == null
                  ? 'no program'
                  : 'gone';
      mtvProbe('MTV-CALM live fresh vista: none to ask for ($why)');
      return false;
    }
    if (remaining < kCalmMinimumBreak) return false;
    final selection = _liveCalmSelector.select(
      CalmSelectionRequest(
        clips: library.clips,
        now: DateTime.now(),
        breakLength: remaining,
        programmeId: programmeId,
      ),
    );
    if (selection is! CalmChosen) return false;
    final cue = selection.cue;
    final url = calmClipStreamUrl(
      baseUrl: liveCalmClient.baseUrl,
      accessToken: liveCalmClient.accessToken,
      clipId: cue.clipId,
    );
    if (url == null) return false;
    final loudness = _loudnessFor(cue.clipId);
    try {
      await backend.play(
        calmClipPayload(url: url, gainDb: loudness.gainDb),
        startPosition: cue.startOffset,
      );
    } catch (e) {
      mtvProbe('MTV-CALM live fresh vista refused: $e');
      return false;
    }
    _liveCalmSelector.notePlayed(cue);
    _liveCalmClipUrl = url;
    _liveCalmClipGainDb = loudness.gainDb;
    mtvProbe('MTV-CALM live fresh vista ${cue.clipId} at '
        '${cue.startOffset.inSeconds}s, ${remaining.inSeconds}s of break left '
        '${loudness.probe}');
    return true;
  }

  CalmLoudnessMatch _loudnessFor(String clipId) {
    double? clipLufs;
    for (final clip in _liveCalmLibrary?.clips ?? const <CalmClip>[]) {
      if (clip.id == clipId) {
        clipLufs = clip.loudnessLufs;
        break;
      }
    }
    return calmLoudnessMatch(
      // Fresh only (MoonTvLufsAt: at most 10 minutes old, 120 s of
      // programme measured); else the A/85 figure as before.
      programLufs:
          liveProgrammeLoudnessLufs(_liveCalmItemRaw, DateTime.now()) ??
              kLiveCalmAssumedProgrammeLufs,
      clipLufs: clipLufs,
    );
  }

  void _onInterludeChanged() {
    if (_liveCalmGone) return;
    final showing = _liveCalmInterlude?.isRunning ?? false;
    if (showing == _liveCalmShowing) {
      // An extension: the same break, a later end; the ring redraws.
      if (mounted) setState(() {});
      return;
    }
    if (!mounted) {
      _liveCalmShowing = showing;
      return;
    }
    setState(() => _liveCalmShowing = showing);
    // No control over live to take the ring: the host's root keeps it, and
    // its key handler sends Back to [liveCalmBack].
    if (showing) return;
    _cancelClipListeners();
    final held = _liveCalmBreak;
    // A group's break with no end named was put up under a stand-in end ten
    // minutes on ([liveCalmHouseEnter]). Filed like that, this screen would
    // count every break of the next ten minutes as already answered once it
    // decides for itself again (Fable review 2026-11-29, C-L4). It is filed
    // to where the programme came back.
    final brk = held != null && _liveCalmEndIsStandIn
        ? CommercialBreak(
            held.start,
            _liveCalmReturnTo > held.start
                ? _liveCalmReturnTo
                : held.start + const Duration(seconds: 1),
          )
        : held;
    if (brk != null) {
      final reason = _liveCalmInterlude?.lastReason;
      if (reason == CalmReturnReason.viewerAsked) {
        _liveCalmBreaks.noteLeft(brk);
      } else if (reason == CalmReturnReason.clipFailed) {
        // A clip that drew nothing (or failed outright) is never tried again
        // on this break: retrying put the A19 into black, programme, black,
        // every 20 s (2026-11-23, a 4K clip beside a small picture). Beside
        // other pictures the sound rule takes the rest, and no clip is tried
        // beside pictures again this session.
        _liveCalmBreaks.noteLeft(brk);
        if (liveCalmPictures != LiveCalmPictures.one) {
          liveCalmClipFailedBesidePictures = true;
          // The break as it was held: the sound rule works to its end.
          _liveQuietAfterFail = held;
          mtvProbe('MTV-CALM clip failed beside pictures: the sound rule '
              'takes the rest of ${brk.start.inSeconds}-${brk.end.inSeconds}s, '
              'and no clip beside pictures again this session');
        }
      } else {
        _liveCalmBreaks.noteFilled(brk, _liveCalmReturnTo);
        // One pod, one answer (the owner 2026-11-28, "jumping all over the
        // place"): the programme is back; a stretch the pod grows by after
        // this return, or its next spot as a mark of its own, is played, not
        // covered again by a second Calm and a second return.
        _liveCalmBreaks.noteReleased(brk);
      }
    }
    if (!liveCalmTopMenuOpen) liveCalmReturnFocus();
  }

  // -------------------------------------------------------------------
  // HOUSE SYNC (lib/house_sync; the server scripts
  // the design notes section 5): in a sync on live TV the
  // leader's CALM! decides for every screen. The host sets the two hooks; a
  // follower's own CALM! is blocked by the host's [liveCalmBlocked] and puts
  // up the group's break with [liveCalmHouseEnter], ending it only at
  // [liveCalmHouseExit].
  // -------------------------------------------------------------------

  /// A break began on this screen (its own decision, or the group's).
  void Function({required Duration start, Duration? end, required Duration from})?
      liveCalmHouseEntered;

  /// This screen's break is about to end at [to] (or live): completes at
  /// the moment the house returns together (at once when not leading).
  Future<void> Function(Duration to, bool live)? liveCalmHouseExiting;

  /// The viewer's place on the buffer's axis (the same reading the breaks
  /// are decided on).
  Duration? get liveCalmBufferPlace => _bufferPosition();

  /// As [liveCalmBufferPlace], but negative while the viewer is further
  /// behind on the channel's own stream than the buffer reaches (before the
  /// file's start), for house sync's place on the group's axis.
  Duration? get liveCalmBufferPlaceOrBefore =>
      _bufferPosition(beforeStart: true);

  /// The group's break, put up on this screen: its own clip, its own fade.
  /// It never ends by itself (retimed to the open ceiling); the group's
  /// exit ends it. False when no clip could be put up (the commercials then
  /// play here, in step).
  bool liveCalmHouseEnter({
    required Duration start,
    Duration? end,
    required Duration from,
  }) {
    if (_liveCalmShowing || _liveCalmHolding || !liveCalmOn) return false;
    final brk = CommercialBreak(start, end ?? from + kLiveCalmOpenCeiling);
    final buffer = _bufferInPlay;
    final bool ok;
    if (buffer != null) {
      ok = _startBufferBreak(brk, from, _bufferRecorded() ?? from, buffer);
    } else if (liveCalmRecording != null) {
      ok = _startBreak(brk, from);
    } else {
      ok = false;
    }
    if (ok) {
      _liveCalmHouseBreak = true;
      _liveCalmEndIsStandIn = end == null;
      // Until the group says where it returns ([liveCalmHouseExit]), the
      // place to come back to is the end the leader named, else where this
      // screen was. Never the stand-in end above (from + the ceiling): a
      // clip that would not draw, or the ceiling itself, "returned" there
      // before 2026-11-27, ten minutes past anything recorded.
      final returnTo = end ?? from;
      _liveCalmReturnTo = returnTo;
      _liveCalmReturnLive = false;
      _liveCalmInterlude?.retime(
        playFor: kLiveCalmOpenCeiling,
        returnTo: returnTo,
        endKnown: false,
      );
    }
    mtvProbe('MTV-HOUSE calm enter ${start.inSeconds}s from ${from.inSeconds}s '
        '${ok ? 'put up' : 'not put up'}');
    return ok;
  }

  /// True while the break on screen is the GROUP's ([liveCalmHouseEnter]):
  /// its length is the leader's to say, so this screen's own reading of the
  /// marks neither retimes it nor takes it back. Before 2026-11-27 the next
  /// 10 s tick worked it out again from this screen's marks
  /// ([_retimeBufferBreak]): a follower whose last read did not hold the
  /// break yet (the leader reads every 5 s at live and enters at once) took
  /// it for "taken back" and left the group's break alone, and one that did
  /// hold it returned on its own arithmetic instead of with the house.
  bool _liveCalmHouseBreak = false;

  /// The break on screen was put up with no end named: its end is the
  /// stand-in, never a place in the programme.
  bool _liveCalmEndIsStandIn = false;

  /// This screen follows the house no longer (the sync ended, or it became
  /// the leader): a group's break still up is its own again, and its own
  /// marks decide the rest of it from the next tick.
  void liveCalmHouseLeft() {
    if (!_liveCalmHouseBreak) return;
    _liveCalmHouseBreak = false;
    mtvProbe('MTV-HOUSE calm: the break on screen is this screen\'s own again');
  }

  /// The group's break ends here now: the programme back at [to] on the
  /// buffer's axis, or at live.
  void liveCalmHouseExit(Duration? to, {required bool live}) {
    final controller = _liveCalmInterlude;
    if (controller == null || !controller.isRunning) return;
    mtvProbe('MTV-HOUSE calm exit to ${live || to == null ? 'live' : '${to.inSeconds}s'}');
    if (live || to == null) {
      _liveCalmReturnLive = true;
      controller.viewerAsked();
      return;
    }
    _liveCalmReturnLive = false;
    _liveCalmReturnTo = to;
    controller.viewerOverride(to);
  }

  /// Puts the programme back: the host's reach reopens the recording at
  /// [to]. The hold lasts until that tune has finished, with a ceiling. In a
  /// sync it waits first for the moment the house returns together.
  void _returnHome(Duration to) {
    final exiting = liveCalmHouseExiting;
    if (exiting == null) {
      _returnHomeNow(to);
      return;
    }
    unawaited(exiting(to, _liveCalmReturnLive)
        .catchError((Object _) {})
        .whenComplete(() {
      if (!_liveCalmGone && _liveCalmHolding) _returnHomeNow(to);
    }));
  }

  /// Counts returns, and every way a return is overtaken (the hold finished,
  /// the host retired). A return's steps come after waits (a fade of a
  /// second or more, the crossfade's texture opening); a step that finds
  /// another number, or no hold, stands down. Without it a channel change
  /// inside the fade-out was followed by Calm's own reopen: a second tune,
  /// the veil raised over the new channel, and the old break's return place
  /// handed to it (Fable review 2026-11-29, C-M1).
  int _liveCalmReturnSeq = 0;

  bool _returnStale(int seq) =>
      _liveCalmGone || !_liveCalmHolding || seq != _liveCalmReturnSeq;

  /// The return whose hold ran out at [_holdCeiling] while its tune was
  /// still under way (a slow tune may take 90 s). That return is stale, but
  /// nobody else has the engine: the fade it put down is still its own to
  /// lift, or the programme comes back black and silent (independent review
  /// of e64c27fcd, 2026-11-30). Any later bump (a newer return, an abandon,
  /// the retire) takes that away.
  int? _liveCalmOutlivedSeq;

  bool _returnOutlivedHold(int seq) =>
      !_liveCalmGone &&
      _liveCalmOutlivedSeq == seq &&
      _liveCalmReturnSeq == seq + 1;

  void _returnHomeNow(Duration to) {
    final seq = ++_liveCalmReturnSeq;
    final live = _liveCalmReturnLive;
    mtvProbe('MTV-CALM live returning to '
        '${live ? 'live' : '${to.inSeconds}s of the recording'} '
        '(reason=${_liveCalmInterlude?.lastReason?.name}'
        '${_liveCalmBufferBreak != null ? ', from the buffer' : ''})');
    _liveCalmHoldTimeout?.cancel();
    _liveCalmHoldTimeout = Timer(_holdCeiling, () => _finishHold('timeout'));
    final backend = liveCalmBackend;
    final clipUrl = _liveCalmClipUrl;
    if (backend != null && clipUrl != null && _liveQuietAfterReturn == null) {
      unawaited(() async {
        bool crossed;
        try {
          crossed = await liveCalmCrossfade.outOf(
            url: clipUrl,
            // The texture takes a moment to open: it starts that far on.
            clipAt: calmEnginePosition(() => backend.position) +
                const Duration(milliseconds: 800),
            level: calmCrossfadeLevel(calmEngineVolume(() => backend.volume), _liveCalmClipGainDb),
            reopenMain: () async {
              if (_returnStale(seq)) return;
              await liveCalmReturnTo(live ? null : to);
              if (_returnStale(seq)) return;
              _finishHold('reopened');
            },
            mainPositions: backend.positionStream,
            mainAtPlace: liveCalmProgrammeAtPlace(),
          );
        } catch (e) {
          if (!_returnStale(seq)) _finishHold('reopen threw ${e.runtimeType}');
          return;
        }
        if (!crossed && !_returnStale(seq)) {
          _returnThroughDark(backend, live, to, seq);
        }
      }());
      return;
    }
    _returnThroughDark(backend, live, to, seq);
  }

  void _returnThroughDark(
    AppleTvBackend? backend,
    bool live,
    Duration to,
    int seq,
  ) {
    unawaited(
      liveCalmFade
          .out()
          .then((_) {
            // Overtaken during the fade: whoever took the engine has it.
            if (_returnStale(seq)) {
              // Unless only the hold's ceiling overtook it: then nobody
              // reopens, and the dark goes.
              if (_returnOutlivedHold(seq)) unawaited(liveCalmFade.clear());
              return null;
            }
            // Handing the break to the sound rule: the commercials come back
            // silent (the fade in eases them in at the sound rule's level).
            if (_liveQuietAfterReturn != null) _liveQuietFade.setSilently(0);
            return liveCalmReturnTo(live ? null : to);
          })
          .then(
            (_) {
              // Overtaken: the fade and the hold are no longer this
              // return's to end (the abandon or the retire cleared them).
              // Only the hold's ceiling: the hold is over, but the fade is
              // still this return's, and the programme it tuned comes up.
              final outlived = _returnOutlivedHold(seq);
              if (_returnStale(seq) && !outlived) return;
              if (outlived) {
                mtvProbe('MTV-CALM live return landed after its hold ran '
                    'out; the fade lifts');
              }
              if (backend != null) {
                // Dark, never a still, until the programme moves at its
                // place; then it fades up from dark.
                final atPlace = liveCalmProgrammeAtPlace();
                liveCalmFade.intoAtFirstFrame(
                  atPlace ?? backend.positionStream,
                  max: atPlace == null
                      ? const Duration(seconds: 6)
                      : const Duration(seconds: 35),
                );
              } else {
                unawaited(liveCalmFade.clear());
              }
              if (!outlived) _finishHold('reopened');
            },
            onError: (Object e) {
              final outlived = _returnOutlivedHold(seq);
              if (_returnStale(seq) && !outlived) return;
              unawaited(liveCalmFade.clear());
              if (!outlived) _finishHold('reopen threw ${e.runtimeType}');
            },
          ),
    );
  }

  void _finishHold(String why) {
    if (!_liveCalmHolding || _liveCalmGone) return;
    _liveCalmHolding = false;
    // A return still on its way finds the hold over. Only the ceiling leaves
    // it its fade to lift ([_returnOutlivedHold]).
    _liveCalmOutlivedSeq = why == 'timeout' ? _liveCalmReturnSeq : null;
    _liveCalmReturnSeq++;
    _liveCalmHoldTimeout?.cancel();
    _liveCalmHoldTimeout = null;
    _cancelClipListeners();
    _liveCalmInterlude = null;
    _liveCalmBreak = null;
    _liveCalmBufferBreak = null;
    _liveCalmTakenBackAt = null;
    _liveCalmHouseBreak = false;
    _liveCalmEndIsStandIn = false;
    _liveCalmReturnLive = false;
    // The reopen's own stop has already let go of the freeze
    // (`_stopAndReportCurrent`); this is for the ceiling and for a reopen that
    // never reached the manager.
    try {
      liveCalmManager.unfreezeReporting(_liveCalmReturnTo);
    } catch (_) {}
    liveCalmDidEnd();
    mtvProbe('MTV-CALM live back in the programme at '
        '${_liveCalmReturnTo.inSeconds}s ($why)');
    final failed = _liveQuietAfterFail;
    _liveQuietAfterFail = null;
    if (failed != null &&
        _liveQuietAfterReturn == null &&
        liveCalmHostHeard &&
        liveCalmPictures != LiveCalmPictures.one) {
      _liveQuiet.begin(failed, open: true, now: DateTime.now());
    }
    final quietOver = _liveQuietAfterReturn;
    _liveQuietAfterReturn = null;
    if (quietOver != null) {
      if (why == 'reopened' && liveCalmHostHeard) {
        _liveQuiet.begin(
          quietOver,
          open: _liveQuietAfterReturnOpen,
          now: DateTime.now(),
        );
        // Silent already ([_returnThroughDark]); written once more in case
        // the reopen's own open put the sound up.
        _liveQuietFade.setNow(0);
        liveCalmApplyVolume();
        mtvProbe('MTV-CALM quiet big: the sound rule takes break '
            '${quietOver.start.inSeconds}-${quietOver.end.inSeconds}s '
            'from the clip');
      } else {
        _liveQuietFade.setNow(1);
      }
    }
    if (mounted) setState(() {});
  }

  void _cancelClipListeners() {
    _liveCalmClipPositionSub?.cancel();
    _liveCalmClipPositionSub = null;
    _liveCalmClipCompletedSub?.cancel();
    _liveCalmClipCompletedSub = null;
    _liveCalmClipErrorSub?.cancel();
    _liveCalmClipErrorSub = null;
  }

  /// The programme back, the same call the break's own end makes. Over live
  /// there is no control (point 4 above), so this is reached from Back
  /// ([liveCalmBack]) when the break's start is not known.
  ///
  /// Over a buffer's break whose end is not settled yet, the programme
  /// comes back where the viewer was (design section 5, Select in state C):
  /// at live when Calm began at live, else at the place it began; the
  /// commercials may still be running, and that break is not covered again.
  void liveCalmResume() {
    final controller = _liveCalmInterlude;
    final started = _liveCalmBufferBreak;
    if (controller != null &&
        started != null &&
        controller.isRunning &&
        !controller.endKnown) {
      // Live only when Calm began AT live, as Back decides it
      // ([liveCalmOverrideTarget]; review m2, 2026-11-22: Select here used
      // "the break was open" alone, so an open break reached behind live
      // went to live, the fault run 6 fixed for Back).
      final at = controller.startedAt;
      final atLive = liveCalmOverrideTarget(
            calmFrom: started.calmFrom,
            elapsed: at == null ? Duration.zero : DateTime.now().difference(at),
            recordedAtStart: started.recordedAtStart,
            startedOpen: started.startedOpen,
          ) ==
          null;
      _liveCalmReturnLive = atLive;
      final back = atLive ? controller.returnTo : started.calmFrom;
      _liveCalmReturnTo = back;
      controller.retime(
        playFor: _elapsedCeiling(controller),
        returnTo: back,
        endKnown: false,
      );
    }
    _liveCalmInterlude?.viewerAsked();
  }

  /// Live during a break (design section 5, Live in state C): Calm ends and
  /// the programme comes back at live. True when a break was showing.
  bool liveCalmGoLive() {
    final controller = _liveCalmInterlude;
    if (!_liveCalmShowing || controller == null) return false;
    _liveCalmReturnLive = true;
    controller.viewerAsked();
    return true;
  }

  static Duration _elapsedCeiling(CalmInterludeController c) {
    final at = c.startedAt;
    if (at == null) return kLiveCalmOpenCeiling;
    final gone = DateTime.now().difference(at) + const Duration(seconds: 1);
    return gone > kLiveCalmOpenCeiling ? kLiveCalmOpenCeiling : gone;
  }

  /// Something else has taken the engine (the viewer chose another channel,
  /// the host is leaving): the programme is NOT put back, because that would
  /// be a second tune racing the one already under way.
  void liveCalmAbandon() {
    unawaited(liveCalmFade.clear());
    unawaited(liveCalmCrossfade.clear());
    _liveCalmInterlude?.abandon();
    _cancelClipListeners();
    if (_liveCalmHolding) {
      _finishHold('abandoned');
    } else {
      // A return that outlived its hold is overtaken too: the engine is the
      // viewer's tune now, and that return lifts nothing.
      _liveCalmReturnSeq++;
    }
  }

  // -------------------------------------------------------------------
  // The remote and the screen
  // -------------------------------------------------------------------

  /// Back during a break: the programme comes back. True when it did.
  bool liveCalmBack() {
    if (!_liveCalmShowing) return false;
    LiveSoundCues.back();
    // The manual override (the owner 2026-11-21): back to the commercials at the
    // place that belongs to now, the same distance behind live; that break
    // is not covered again ([LiveCalmBreaks.noteLeft]), the next one is.
    final controller = _liveCalmInterlude;
    final started = _liveCalmBufferBreak;
    final brk = _liveCalmBreak;
    final at = controller?.startedAt;
    if (controller == null || at == null) {
      liveCalmResume();
      return true;
    }
    final elapsed = DateTime.now().difference(at);
    final from = started?.calmFrom ?? _liveCalmPlayFrom;
    // Live only when Calm began AT live; an open break reached behind live
    // comes back at its own place (run 6, 2026-11-22: a break reached 148 s
    // behind, still open, went to live).
    final target = liveCalmOverrideTarget(
      calmFrom: from,
      elapsed: elapsed,
      recordedAtStart: started?.recordedAtStart,
      startedOpen: started?.startedOpen ?? false,
    );
    final openAtLive = target == null;
    final point = target ?? from + elapsed;
    final span = brk == null
        ? '-'
        : '${brk.start.inSeconds}-${brk.end.inSeconds}s';
    final item = liveCalmRecording?.itemId ?? liveCalmBufferRaw?['Id'] ?? '-';
    mtvProbe('MTV-CALM override back break=$span '
        'calmFrom=${from.inSeconds}s elapsed=${elapsed.inSeconds}s '
        'to=${openAtLive ? 'live' : '${point.inSeconds}s'} item=$item');
    if (openAtLive) {
      _liveCalmReturnLive = true;
      controller.viewerAsked();
    } else {
      _liveCalmReturnTo = point;
      controller.viewerOverride(point);
    }
    return true;
  }

  /// Every key but Back during a break ([calmBreakKeyFor], the recording
  /// host's table): Up brings the top menu down, the arrows and the
  /// transport are refused with a click, nothing reaches the engine. Null
  /// when no break is showing.
  KeyEventResult? liveCalmKey(KeyEvent event) {
    if (!_liveCalmShowing) return null;
    if (event is KeyDownEvent) {
      switch (calmBreakKeyFor(event.logicalKey)) {
        case CalmBreakKey.openTopMenu:
          liveCalmOpenTopMenu();
        case CalmBreakKey.refuse:
          LiveSoundCues.edge();
        case CalmBreakKey.resume:
        case CalmBreakKey.passToHost:
        case CalmBreakKey.swallow:
          break;
      }
    }
    return KeyEventResult.handled;
  }

  /// The ring over the vista, and never a control (point 4 above: Back is
  /// the only way out of a break on live television).
  Widget liveCalmOverlay() => CalmBreakOverlay(
        visible: true,
        offerSkip: false,
        startedAt: _liveCalmInterlude?.startedAt,
        endsAt: _liveCalmInterlude?.endsAt,
        onResume: liveCalmResume,
        onUp: liveCalmOpenTopMenu,
        // The host draws the card itself (it stands aside for the drawer,
        // the guide and the menus).
        card: null,
      );
}
