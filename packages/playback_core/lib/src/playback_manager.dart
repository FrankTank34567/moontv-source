import 'dart:async';

import 'package:clock/clock.dart';

import 'adaptive_quality.dart';
import 'media_stream_resolver.dart';
import 'playback_arbiter.dart';
import 'player_backend.dart';
import 'player_service.dart';
import 'player_state.dart';
import 'queue_service.dart';
import 'server_track_memory.dart';
import 'stream_resolution_result.dart';
import 'track_ordinal_mapper.dart';

class _ProgressGeneration {
  _ProgressGeneration({
    required this.item,
    required this.resolution,
    required this.service,
  });

  final dynamic item;
  final StreamResolutionResult resolution;
  final PlayerService? service;
  bool ended = false;
  Duration stopPosition = Duration.zero;

  /// Its stream went on under another picture of this device
  /// ([PlaybackManager.exchangeRunningPicture]): every stop it sends, the
  /// second one after a late progress report included, is the hand-off's,
  /// naming neither the live stream nor the play session.
  bool handedOff = false;
}

/// How far a confirmed position may sit from the seek target. Streams land
/// on a keyframe, not the exact frame asked for.
const seekConfirmTolerance = Duration(seconds: 10);

/// Whether a seek actually landed. The player reports the seek target as its
/// position while the seek is still in flight, and a seek issued early in a
/// file's life can quietly fail and fall back to the start, so a single read
/// proves nothing. The position has to hold near the target across
/// consecutive reads before the seek counts.
Future<bool> confirmSeekHeld(
  Duration target,
  Duration Function() positionOf, {
  Duration probeInterval = const Duration(milliseconds: 150),
}) async {
  const probes = 12;
  const requiredHolds = 3;
  var held = 0;
  for (var i = 0; i < probes; i++) {
    await Future.delayed(probeInterval);
    held = (positionOf() - target).abs() < seekConfirmTolerance ? held + 1 : 0;
    if (held >= requiredHolds) {
      return true;
    }
  }
  return false;
}

/// Removes [vetoedCodecs] from every audio codec list in [profile], so the
/// server neither direct plays nor copies a codec this device has proven it
/// can't decode. An entry whose audio codec list empties is dropped outright,
/// since a missing list reads as no restriction at all.
void stripVetoedAudioCodecs(
  Map<String, dynamic> profile,
  Set<String> vetoedCodecs,
) {
  if (vetoedCodecs.isEmpty) return;
  final lowered = vetoedCodecs.map((c) => c.toLowerCase()).toSet();
  for (final key in const ['DirectPlayProfiles', 'TranscodingProfiles']) {
    final entries = profile[key];
    if (entries is! List) continue;
    entries.removeWhere((entry) {
      if (entry is! Map) return false;
      final codecs = entry['AudioCodec'];
      if (codecs is! String || codecs.isEmpty) return false;
      final kept = codecs
          .split(',')
          .where((c) => !lowered.contains(c.trim().toLowerCase()))
          .toList();
      if (kept.isEmpty) return true;
      entry['AudioCodec'] = kept.join(',');
      return false;
    });
  }
}

class PlaybackManager implements AudioOwnable {
  static const _mediaReadyPollInterval = Duration(milliseconds: 100);
  static const _defaultMediaReadyTimeout = Duration(seconds: 60);

  /// How long a release-before-acquire waits for the server to have the
  /// Stopped report and transcode stop before the next tune may ask.
  static const Duration serverReleaseTimeout = Duration(seconds: 3);
  static const _onlineStartupReadyTimeout = Duration(seconds: 15);

  /// A live start still loading at [_onlineStartupReadyTimeout] (the player
  /// is buffering, not failed) gets until this before it counts as a failed
  /// start. From afar a remux open is ~10 s of PlaybackInfo and then three
  /// segments over a slow link (2026-10-31: the antenna was ready to play at
  /// 17.3 s on cellular); cutting it at 15 s threw away a start that was
  /// arriving.
  static const _liveStartupProgressTimeout = Duration(seconds: 40);

  PlayerBackend? _backend;
  MediaStreamResolver? _resolver;
  PlayerService? _service;
  Future<void> Function(dynamic item)? _resolverConfigurator;
  bool Function(List<dynamic> items)? _externalPlaybackDecider;
  Future<List<dynamic>> Function(
    dynamic completedItem,
    List<dynamic> queueItems,
    int completedIndex,
  )?
  _nextSeasonItemsProvider;
  PlayerBackend Function(
    StreamResolutionResult resolution,
    PlayerBackend currentBackend,
  )?
  _backendSelector;
  bool Function(StreamResolutionResult resolution)? _transcodeSelector;
  Duration Function(dynamic item, Duration startPosition)?
  _startPositionAdjuster;
  Future<PlaybackStartupRecoveryDecision> Function(
    PlaybackStartupFailureContext context,
  )?
  _startupRecoveryDecider;
  void Function(PlaybackDecisionContext context)? _playbackDecisionLogger;
  int? Function(List<Map<String, dynamic>> audioStreams, int? explicitIndex)? audioTrackSelector;
  int? Function(List<Map<String, dynamic>> subtitleStreams, List<Map<String, dynamic>> audioStreams, int? explicitIndex)? subtitleTrackSelector;

  /// Whether the server's default tracks for [item] are somebody's per-item
  /// choice rather than its language rules, so a start that asked for no
  /// particular track plays them as if the viewer had picked them.
  ///
  /// Handoff spec (.spec/HANDOFF-SHARED-STATE-2026-09-25.md, section 2):
  /// Jellyfin keeps one audio and one subtitle choice per user and item
  /// (UserData.AudioStreamIndex / SubtitleStreamIndex, written from every
  /// client's progress reports by SessionManager.UpdatePlaybackSettings while
  /// the user's RememberAudioSelections / RememberSubtitleSelections are on)
  /// and hands them back as MediaSourceInfo.DefaultAudioStreamIndex /
  /// DefaultSubtitleStreamIndex (MediaSourceManager.SetDefaultAudioStreamIndex).
  /// The same fields carry the language default when nothing was remembered,
  /// and the two cannot be told apart, so the app decides from the item:
  /// see ServerTrackMemory.applies. Null keeps the old behaviour.
  bool Function(dynamic item)? serverTrackMemoryApplies;

  /// True while the subtitle on screen was put up or taken down with
  /// `remember: false` (see [changeSubtitleTrack]), for example the Apple TV
  /// hosts' "Show subtitles after skipping back". The server hears the
  /// viewer's own choice meanwhile, [_subtitleChoiceBeforeTemporary]: a
  /// progress report is how Jellyfin learns the item's subtitle choice
  /// (handoff spec section 2), and a stop during the replayed stretch used to
  /// leave the temporary track as the choice another device resumes with.
  bool _subtitleShownWithoutChoice = false;
  int? _subtitleChoiceBeforeTemporary;

  int? get _subtitleIndexForReports => _subtitleShownWithoutChoice
      ? _subtitleChoiceBeforeTemporary
      : _subtitleStreamIndex;

  void _noteSubtitleChange(int? previous, {required bool remember}) {
    if (remember) {
      _subtitleShownWithoutChoice = false;
    } else if (!_subtitleShownWithoutChoice) {
      _subtitleShownWithoutChoice = true;
      _subtitleChoiceBeforeTemporary = previous;
    }
  }
  final QueueService queueService = QueueService();
  final PlayerState state = PlayerState();
  final Set<PlayerBackend> _retainedBackends = <PlayerBackend>{};
  final List<StreamSubscription> _streamSubs = [];
  Timer? _progressTimer;
  _ProgressGeneration? _progressGeneration;

  /// The session whose stop was sent because the app left the screen
  /// ([reportStopForBackground]), until it reports again or ends. Its stop is
  /// not sent a second time when the session is finally torn down.
  _ProgressGeneration? _stoppedForBackground;

  /// Fires when [resumeReportingAfterBackground] found that the stop sent on
  /// the way to the background let a live stream go, so the session it would
  /// pick up again has no stream behind it. The live host re-tunes on it
  /// (audit 2026-10-11, A-3). Nullable so a test's mock manager, which
  /// answers null to what it was not told about, is simply "no such signal".
  Stream<void>? get liveStreamLetGoInBackground =>
      _liveStreamLetGoInBackground.stream;
  final StreamController<void> _liveStreamLetGoInBackground =
      StreamController<void>.broadcast();

  /// The resolution whose start was last reported to the server. A stop for
  /// any other resolution belongs to a session that never showed a frame (its
  /// bring-up was abandoned or failed before the start report), and says so
  /// with `failed` so the server records no play.
  StreamResolutionResult? _startReportedResolution;
  StreamResolutionResult? _currentResolution;
  dynamic _lastPlaybackItem;
  StreamResolutionResult? _lastPlaybackResolution;
  bool _reResolvingForTrackMatch = false;
  int? _audioStreamIndex;
  int? _subtitleStreamIndex;
  bool _audioSelectionExplicit = false;
  bool _subtitleSelectionExplicit = false;
  bool _pendingItemAudioSelectionExplicit = false;
  bool _pendingItemSubtitleSelectionExplicit = false;
  String? _mediaSourceId;
  String? _pendingItemOverrideId;
  int? _pendingItemAudioStreamIndex;
  int? _pendingItemSubtitleStreamIndex;
  String? _pendingItemMediaSourceId;
  String? _lastItemId;
  String? _lastExplicitAudioLanguage;
  int? _lastExplicitAudioIndex;
  String? _lastExplicitAudioTitle;
  String? _lastExplicitSubtitleLanguage;
  bool? _lastExplicitSubtitleEnabled;
  Duration _lastKnownPosition = Duration.zero;
  Duration _itemKnownDuration = Duration.zero;

  /// BOUNDED RECOVERY from a container or video failure the player calls
  /// recoverable (the owner 2026-11-14, a recording being written: "it insists on
  /// being in a playback loop"). Each failure re-resolved with direct play
  /// off, the recording's source came back direct play all the same, and the
  /// same place failed the same way every 13 s for good. Now, per item and
  /// place: the first failure re-resolves as before, the second steps past the
  /// place by [containerRecoveryStepPast], and a third fails the bring-up, so
  /// the host's card says so. A failure more than
  /// [containerRecoveryForgetAfter] of media from the last one is a new place.
  static const Duration containerRecoveryStepPast = Duration(seconds: 30);
  static const Duration containerRecoveryForgetAfter = Duration(minutes: 2);
  static const int containerRecoveryAttempts = 2;
  String? _containerRecoveryKey;
  Duration? _containerRecoveryAt;
  int _containerRecoveries = 0;
  int? _maxBitrateOverrideMbps;

  /// Host supplied measurement of the link to the active server, in bits per
  /// second. Consulted when nothing else caps the stream, so Auto means a
  /// measured ceiling rather than no ceiling. Null answers keep the request
  /// uncapped.
  Future<int?> Function()? autoBitrateProvider;

  /// The picture size a start asks for (adaptive_quality.dart): null = no
  /// cap from quality. Not asked when the player's own bitrate override is
  /// set. A failure counts as no cap.
  Future<QualityCap?> Function(dynamic item)? qualityCapProvider;

  QualityCap? _activeQualityCap;

  /// The cap the current start asked for, null when none.
  QualityCap? get activeQualityCap => _activeQualityCap;

  /// Starts the current item again at its position so a changed quality (a
  /// step of Automatic, or a choice in the quality menu) takes effect.
  /// [resume] starts the re-resolved stream playing whatever the player was
  /// doing. Without it the restart follows the player (a viewer who paused
  /// and then changed quality stays paused). For a live channel's quality
  /// ladder that the server ended or that died ([onLiveLadderLost]) the
  /// player is stopped by then, and a restart that followed it came up
  /// paused (review 2026-11-09).
  ///
  /// Refused while [automaticReopenHold] holds the picture (a CALM! clip
  /// stands in for the programme, or the sound rule holds its commercials'
  /// sound down): the caller defers it, or, for a restart that cannot wait,
  /// calls [endAutomaticReopenHolds] first.
  Future<void> reapplyQuality({bool resume = false}) {
    final held = automaticReopenHold;
    if (held != null) {
      _holdLog('a quality restart refused: $held holds the picture');
      return Future<void>.value();
    }
    final futile = qualityRestartFutile;
    if (futile != null) {
      _holdLog('a quality restart not made: $futile');
      return Future<void>.value();
    }
    return _reResolveAtCurrentPosition(
      autoPlay: resume ? true : null,
      why: 'quality',
    );
  }

  /// Why a restart at another size cannot change what plays now, or null
  /// when it can. A recording still being written, played directly from its
  /// own file (`LiveRecordingSource`, "the recording is the buffer"), is the
  /// same file at every size: the cap only ever reaches a transcode's URL.
  ///
  /// the owner 2026-11-30 00:00 local time, Nanny Dearest on 1234 behind a CALM! return:
  /// "looping the same segment". Each of Automatic's moves (down on a stall
  /// at 21:54 local time, up again at 21:59) reopened the file at the byte its ring
  /// was first opened at; the engine cannot start such a session past what
  /// it has read, so the viewer landed at the ring's start (2667 s asked,
  /// 2298 s given; 2597 s asked, 2293 s given) and saw the same six minutes
  /// again, for nothing.
  String? get qualityRestartFutile {
    final resolution = _currentResolution;
    if (resolution != null &&
        resolution.isGrowingRecording &&
        resolution.playMethod == StreamPlayMethod.directPlay) {
      return "a recording's own file plays directly, the same at every size, "
          "and a reopen would put the viewer back where its ring opened";
    }
    // A channel read straight from the house (Ship Watch in the device's
    // palette, [StreamResolutionResult.houseLiveStream]): no cap is ever
    // written into its URL and the server has no transcode of it to ask for
    // (the capNeedsTranscode rule leaves it out), so every reopen is the
    // same address again. Automatic's moves would only drop the live
    // cushion the player holds and tune the same picture once more (review
    // of e0722b19e, 2026-12-03).
    if (resolution != null && resolution.houseLiveStream) {
      return 'a channel made in the house is read straight from the house, '
          'the same address at every size';
    }
    return null;
  }

  // -------------------------------------------------------------------
  // Automatic reopens held (the A12, 2026-11-27)
  // -------------------------------------------------------------------
  //
  // A CALM! interlude started for an antenna break; three minutes in,
  // Automatic's step up ("Quality: up to 2000 kbit/s 480p") called
  // [reapplyQuality], which re-resolved the PROGRAMME at the engine's
  // position -- the CLIP's (startMs=663334, the clip's offset plus what it
  // had played) -- and played it over the clip. The interlude never heard:
  // its card stayed up over real commercials with their sound, then over the
  // programme, and Back later "returned" the viewer into the break again.
  //
  // So a host that stands something in for the programme, or holds its
  // sound down, says so here, and nothing automatic re-opens the picture
  // while it does: Automatic's moves wait ([AdaptiveQualityService]), and
  // this manager's own error recoveries ask the holder to end its hold
  // properly first (the card down, the programme back at its place, the
  // sound rule cleared) and make no reopen of their own when that end is
  // itself the programme's reopen (a CALM! return).

  final Map<Object, AutomaticReopenHold> _reopenHolds = {};

  /// LIVE SOURCE RESET, BOUNDED (the A12 Apple TV, 2026-11-30 23:39 to
  /// 2026-12-01 00:42 local time). Channel 1.2 (NOAA Weather Radio) was stopped and
  /// opened again every ~18.5 s for an hour, 161 times, the position running
  /// on through every one: the engine's first-frame watchdog (r10, armed on a
  /// live loopback session that is ready and playing with no picture
  /// presented) re-anchors after one deadline and publishes
  /// `liveSourceReset` after the second, and every reset re-resolved the
  /// session here (a Stopped, a new PlaybackInfo and a Started within 0.1 s,
  /// exactly the server's log). The fresh session meets the same watchdog,
  /// so the loop never ends. The weather radio's picture is a still card at
  /// 10 fps; a channel whose sound plays while its picture never comes up
  /// (that one, a channel behind Home or a panel, any stream like it) is
  /// not a dead source, and opening it again changes nothing.
  ///
  /// So a reset re-resolves at most [liveSourceResetBudget] times for one
  /// item within [liveSourceResetWindow]; past that it is logged and left.
  /// A source that is really dead does not depend on this: the failure
  /// controller's sensors (a still position, a stall) own that, with the
  /// card and its own bounded loop.
  static const int liveSourceResetBudget = 2;
  static const Duration liveSourceResetWindow = Duration(minutes: 5);
  Object? _liveResetItem;
  final List<DateTime> _liveResetsAt = <DateTime>[];

  /// Why a live source reset must not re-resolve now, or null when it may
  /// (and it is counted).
  String? _liveSourceResetRefusal() {
    final item = queueService.currentItem;
    final now = clock.now();
    if (!identical(item, _liveResetItem)) {
      _liveResetItem = item;
      _liveResetsAt.clear();
    }
    _liveResetsAt
        .removeWhere((at) => now.difference(at) >= liveSourceResetWindow);
    if (_liveResetsAt.length >= liveSourceResetBudget) {
      return '${_liveResetsAt.length} already for this item in the last '
          '${liveSourceResetWindow.inMinutes} min; the session is left playing';
    }
    _liveResetsAt.add(now);
    return null;
  }

  /// Where the manager's hold decisions are written (the app's diagnostic
  /// log); null writes nothing.
  void Function(String line)? reopenHoldLog;

  void _holdLog(String line) {
    try {
      reopenHoldLog?.call('Reopen hold: $line');
    } catch (_) {}
  }

  /// [owner]'s hold, replacing any it had. Asked each time ([AutomaticReopenHold.heldWhy]),
  /// so the host never has to say when it starts or ends.
  void addAutomaticReopenHold(Object owner, AutomaticReopenHold hold) {
    _reopenHolds[owner] = hold;
  }

  void removeAutomaticReopenHold(Object owner) {
    _reopenHolds.remove(owner);
  }

  /// What holds the picture now (the first holder that says so), or null.
  /// A holder that throws holds nothing.
  String? get automaticReopenHold {
    for (final hold in _reopenHolds.values.toList()) {
      String? why;
      try {
        why = hold.heldWhy();
      } catch (_) {
        why = null;
      }
      if (why != null) return why;
    }
    return null;
  }

  bool get automaticReopensHeld => automaticReopenHold != null;

  /// A restart that cannot wait ([why]): every holder holding now ends its
  /// hold properly. True when one of them puts the programme back itself
  /// (a CALM! return is a reopen of its own), and the caller then makes no
  /// reopen of its own; false when the caller's reopen should go ahead.
  bool endAutomaticReopenHolds(String why) {
    var reopened = false;
    for (final hold in _reopenHolds.values.toList()) {
      String? held;
      try {
        held = hold.heldWhy();
      } catch (_) {
        held = null;
      }
      if (held == null) continue;
      var own = false;
      try {
        own = hold.endForRestart?.call(why) ?? false;
      } catch (_) {
        own = false;
      }
      _holdLog('$held ended for $why'
          '${own ? ' (its own return reopens the programme)' : ''}');
      reopened = reopened || own;
    }
    return reopened;
  }
  DateTime? _playbackStartTime;
  bool _waitingForMedia = false;
  SubtitleRendererMode _subtitleRendererMode = SubtitleRendererMode.native;
  bool _isAutoNexting = false;
  bool _isManualNexting = false;
  bool suppressAutoNext = false;
  bool autoAdvanceEnabled = true;

  /// The host's reading that the film, episode or recording playing is past
  /// its story where it is now: in its credits, or its last stretch
  /// (`EndRegionLoopGuard.storyOverAt`). Null, or a host that says false:
  /// every failure is recovered as before.
  ///
  /// the owner 2026-11-19, every Starport Deep season 2 episode: "It stops,
  /// then goes back a minute or two then repeats". The last minute of each
  /// file is damaged; the engine's reload, the transcode this manager falls
  /// back to, the quality step-down and the host's failure loop each took a
  /// turn at it before anything ended the episode.
  bool Function()? storyIsOver;

  /// Told, INSTEAD of a recovery, when the player fails while [storyIsOver]
  /// is true: the host ends the item as its natural end would
  /// ([finishCurrentItem], or the end-of-show question).
  void Function(String why)? onFailureAfterStory;

  /// [storyIsOver] for an on-demand item, false for anything live, for a
  /// host that has not said, and when the host's reading throws.
  bool get storyIsOverNow {
    final over = storyIsOver;
    if (over == null) return false;
    if ((_currentResolution ?? _lastPlaybackResolution)?.startsLive == true) {
      return false;
    }
    try {
      return over();
    } catch (_) {
      return false;
    }
  }

  /// Whether the player has reported a place since the last stop. A host's
  /// reading of where the item is comes from those reports, and until the
  /// item now playing has made one it is still the LAST item's place: the
  /// next episode failing to open must not be read as failing in the
  /// previous one's credits.
  bool _placeSinceStop = false;

  /// A player failure past the story: handed to [onFailureAfterStory] and
  /// true, so no recovery runs; false otherwise.
  bool _endsAfterStory(String why) {
    final tell = onFailureAfterStory;
    if (tell == null || !_placeSinceStop || !storyIsOverNow) return false;
    try {
      tell(why);
    } catch (_) {
      // The host's end is its own business; no recovery runs either way.
    }
    return true;
  }

  /// Where the current item really is, while something else is on the
  /// player. Null the rest of the time, which is almost always.
  ///
  /// See [freezeReporting].
  Duration? _reportingFrozenAt;

  /// Set by [finishCurrentItem] for the one stop that follows: the item is
  /// reported stopped at its end, as an item that played to its end is, not
  /// at the place its unplayable tail stalled.
  Duration? _finishedReportAt;
  bool _isOfflinePlayback = false;
  bool _forceTranscodeForQueue = false;
  bool _backendSelectionLockedForSession = false;
  PlayerBackend? _sessionLockedBackend;
  Future<void> Function()? _onOfflineStop;
  Future<void> Function(String url)? _onOfflineAutoNext;
  Map<String, Map<String, dynamic>> _offlineMetadataByUrl = {};
  Future<bool>? _stopInFlight;
  int _playbackSessionToken = 0;
  Future<void>? _externalSubsLoaded;
  Duration _deferredStartPosition = Duration.zero;
  bool _deferPlaybackToExternalPlayer = false;
  bool _skipExternalRoutingOnce = false;
  bool _forceExternalPlayerOnce = false;
  bool _forceExternalChooserOnce = false;
  bool _unsupportedAudioRecoveryInFlight = false;
  final Set<String> _vetoedAudioCodecs = <String>{};
  bool _suppressNextGenericBackendError = false;
  bool _teardownForReResolve = false;
  DateTime? _lastTrackSwitchReResolveAt;
  bool _transcodeSwitchRecoveryConsumed = false;
  Future<void>? _reResolveQueue;
  final _backendChangedController = StreamController<PlayerBackend>.broadcast();
  final _bringupStateController =
      StreamController<PlaybackBringupState>.broadcast();
  final _sessionEndedController = StreamController<void>.broadcast();
  final _runningPictureAdoptedController =
      StreamController<RunningPictureAdoption>.broadcast(sync: true);

  /// The current session moved onto another picture's running engine
  /// ([adoptRunningPicture], [exchangeRunningPicture]): the big picture is
  /// that engine now, started by no [qualityCapProvider] ask, and the one
  /// it replaced is stopped or, with [RunningPictureAdoption.handedBack],
  /// goes on running in the hand-back place. Synchronous, so a listener's
  /// state for the big picture is right before anything else reads it.
  Stream<RunningPictureAdoption> get runningPictureAdoptions =>
      _runningPictureAdoptedController.stream;

  void _noteAdopted(RunningPictureAdoption adoption) {
    if (_runningPictureAdoptedController.isClosed) return;
    _runningPictureAdoptedController.add(adoption);
  }

  PlaybackBringupState _bringupState = const PlaybackBringupState.idle();

  PlayerBackend? get backend => _backend;
  Duration get currentPlaybackPosition {
    // While a second video is on the player, the player's own position
    // belongs to that video and is often LARGER than the current item's:
    // a break eight minutes into a programme filled with a clip seeked to
    // its tenth minute would take the max below and report it against the
    // programme. The held position is the only true answer here.
    final frozen = _reportingFrozenAt;
    if (frozen != null) return frozen;
    final backendPos = _backend?.position ?? Duration.zero;
    return Duration(
      microseconds: [
        backendPos.inMicroseconds,
        state.position.inMicroseconds,
        _lastKnownPosition.inMicroseconds,
      ].reduce((a, b) => a > b ? a : b),
    );
  }
  Stream<PlayerBackend> get backendChangedStream =>
      _backendChangedController.stream;
  PlaybackBringupState get bringupState => _bringupState;
  dynamic _lastPlayedItem;
  dynamic get lastPlayedItem => _lastPlayedItem;

  void Function(String itemId, int? subtitleStreamIndex)? onSubtitleTrackChanged;
  void Function(String itemId, int? audioStreamIndex)? onAudioTrackChanged;

  /// Fired only when the viewer picks a track, unlike the changed callbacks
  /// above which also report the automatic pick for a new item and the reset
  /// when one finishes. The index arrives raw, so -1 still reads as subtitles
  /// off rather than as no choice at all.
  void Function(String itemId, int subtitleStreamIndex)? onSubtitleTrackSelected;
  void Function(String itemId, int audioStreamIndex)? onAudioTrackSelected;

  /// Extra keys for a LIVE start's backend payload, worked out by the app from
  /// the item being played. The app knows things about a channel this package
  /// does not: that CALM! TV's origin delivers at exactly real time and wants
  /// a deeper startup cushion, say. Called once per live start, only when the
  /// resolution is live; a key the manager already sets is never overwritten,
  /// and a hook that throws is ignored rather than failing the start.
  Map<String, Object?> Function(dynamic item)? livePayloadExtras;

  /// Told when a live quality ladder session
  /// ([StreamResolutionResult.liveLadder], Moon TV away viewing 2026-11-08)
  /// is lost. For [LiveLadderLoss.ended], true means the app has taken it
  /// over (it asks the server again and restarts the channel), and the
  /// manager does nothing more for that end or error; false or no hook keeps
  /// what the manager always did. For [LiveLadderLoss.startFailed] the answer
  /// is not read: the manager's own retry follows. A hook that throws counts
  /// as false.
  bool Function(StreamResolutionResult resolution, LiveLadderLoss loss)?
  onLiveLadderLost;

  bool _tellLiveLadderLost(
    StreamResolutionResult? resolution,
    LiveLadderLoss loss,
  ) {
    if (resolution == null || !resolution.liveLadder) return false;
    final hook = onLiveLadderLost;
    if (hook == null) return false;
    try {
      return hook(resolution, loss);
    } catch (_) {
      return false;
    }
  }

  Stream<PlaybackBringupState> get bringupStateStream =>
      _bringupStateController.stream;
  Stream<void> get sessionEndedStream => _sessionEndedController.stream;
  StreamResolutionResult? get currentResolution => _currentResolution;

  /// Item that gained a stream on the server after this session resolved. The
  /// resolution still lists what the item had at play time, so a selector
  /// reading it would leave the new track out.
  String? _streamsOutdatedItemId;

  bool streamsOutdatedFor(String itemId) => _streamsOutdatedItemId == itemId;

  void markStreamsOutdated(String itemId) => _streamsOutdatedItemId = itemId;
  int? get audioStreamIndex => _audioStreamIndex;
  int? get subtitleStreamIndex {
    if (_subtitleStreamIndex != null) {
      return _subtitleStreamIndex;
    }
    final activeId = _backend?.activeSubtitleTrackIndex;
    if (activeId == -1) {
      return -1;
    }
    if (activeId != null && activeId > 0) {
      return _streamIndexForMpvTrackId(activeId, 'Subtitle');
    }
    return null;
  }

  Future<int?> getSubtitleStreamIndexAsync() async {
    if (_subtitleStreamIndex != null) {
      return _subtitleStreamIndex;
    }
    final activeId = await _backend?.getActiveSubtitleTrackIndexAsync();
    if (activeId == -1) {
      return -1;
    }
    if (activeId != null && activeId > 0) {
      return _streamIndexForMpvTrackId(activeId, 'Subtitle');
    }
    return null;
  }

  int? get pendingAudioStreamIndex => _pendingItemAudioStreamIndex;
  int? get pendingSubtitleStreamIndex => _pendingItemSubtitleStreamIndex;
  String? get pendingMediaSourceId => _mediaSourceId;
  bool get audioSelectionExplicit => _audioSelectionExplicit;
  bool get subtitleSelectionExplicit => _subtitleSelectionExplicit;
  String? get lastExplicitAudioLanguage => _lastExplicitAudioLanguage;
  int? get lastExplicitAudioIndex => _lastExplicitAudioIndex;
  String? get lastExplicitAudioTitle => _lastExplicitAudioTitle;
  String? get lastExplicitSubtitleLanguage => _lastExplicitSubtitleLanguage;
  bool? get lastExplicitSubtitleEnabled => _lastExplicitSubtitleEnabled;
  bool get playbackDeferredToExternalPlayer => _deferPlaybackToExternalPlayer;

  /// Marks the work that happens before [playItems] can take ownership of the
  /// queue. Player routes use this to render launch feedback while item
  /// hydration, prompts, and queue construction are still in progress.
  void beginPlaybackPreparation() {
    _setBringupState(
      const PlaybackBringupState(phase: PlaybackBringupPhase.preparing),
    );
  }

  /// Clears an abandoned preparation without overwriting a newer playback
  /// phase that may already have taken ownership.
  void cancelPlaybackPreparation() {
    if (_bringupState.phase == PlaybackBringupPhase.preparing) {
      _setBringupState(const PlaybackBringupState.idle());
    }
  }

  bool consumeSkipExternalRoutingOnce() {
    final shouldSkip = _skipExternalRoutingOnce;
    _skipExternalRoutingOnce = false;
    return shouldSkip;
  }

  void skipExternalRoutingOnce() {
    _skipExternalRoutingOnce = true;
  }

  void forceExternalPlayerOnce() {
    _forceExternalPlayerOnce = true;
  }

  void forceExternalChooserOnce() {
    _forceExternalChooserOnce = true;
  }

  bool consumeForceExternalChooserOnce() {
    final shouldForce = _forceExternalChooserOnce;
    _forceExternalChooserOnce = false;
    return shouldForce;
  }

  void setBitrateOverride(int? mbps) {
    _maxBitrateOverrideMbps = mbps;
  }

  int? get maxBitrateOverrideMbps => _maxBitrateOverrideMbps;
  bool get isOfflinePlayback => _isOfflinePlayback;

  /// Completes when any in-flight stop operation (including the offline
  /// tracker's DB write) finishes.  Returns `null` when no stop is pending.
  Future<void>? get pendingStop => _stopInFlight;
  Duration consumeDeferredStartPosition() {
    final value = _deferredStartPosition;
    _deferredStartPosition = Duration.zero;
    return value;
  }

  Map<String, dynamic>? get currentOfflineMetadata {
    final url = queueService.currentItem;
    if (url is! String) return null;
    return _offlineMetadataByUrl[url];
  }

  void setOfflineMetadataByUrl(Map<String, Map<String, dynamic>> metadata) {
    _offlineMetadataByUrl = metadata;
  }

  void setPendingItemOverrides({
    required String itemId,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
  }) {
    final normalizedItemId = itemId.trim();
    if (normalizedItemId.isEmpty) {
      _clearPendingItemOverrides();
      return;
    }

    _pendingItemOverrideId = normalizedItemId;
    _pendingItemAudioStreamIndex = audioStreamIndex;
    _pendingItemSubtitleStreamIndex = subtitleStreamIndex;
    _pendingItemMediaSourceId = mediaSourceId == null || mediaSourceId.isEmpty
        ? null
        : mediaSourceId;
    _pendingItemAudioSelectionExplicit = audioSelectionExplicit;
    _pendingItemSubtitleSelectionExplicit = subtitleSelectionExplicit;
  }

  List<Map<String, dynamic>> get _currentMediaStreams {
    final resStreams = _currentResolution?.mediaStreams;
    if (resStreams != null) return resStreams;
    final url = queueService.currentItem;
    if (url is! String) return const [];
    final meta = _offlineMetadataByUrl[url];
    return (meta?['MediaStreams'] as List?)?.cast<Map<String, dynamic>>() ??
        const [];
  }

  Map<String, dynamic>? _defaultAudioStream(
    List<Map<String, dynamic>> mediaStreams,
  ) {
    final audio = mediaStreams.where((s) => s['Type'] == 'Audio').toList();
    if (audio.isEmpty) return null;
    return audio.firstWhere(
      (s) => s['IsDefault'] == true,
      orElse: () => audio.first,
    );
  }

  Map<String, dynamic> _buildBackendMediaPayload({
    required String url,
    List<Map<String, dynamic>> mediaStreams = const [],
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? container,
    String? videoRangeType,
    String? mediaType,
    Map<String, String> headers = const {},
    double? normalizationGainDb,
    String? hybridAudioUrl,
    bool isLive = false,
    bool autoPlay = true,
  }) {
    final resolvedMediaType = mediaType?.trim().toLowerCase();

    final Map<String, dynamic>? audioStream;
    if (audioStreamIndex != null) {
      final match = mediaStreams.firstWhere(
        (s) => s['Type'] == 'Audio' && s['Index'] == audioStreamIndex,
        orElse: () => const <String, dynamic>{},
      );
      audioStream = match.isNotEmpty
          ? match
          : _defaultAudioStream(mediaStreams);
    } else {
      audioStream = _defaultAudioStream(mediaStreams);
    }

    final Map<String, dynamic>? subtitleStream;
    if (subtitleStreamIndex != null && subtitleStreamIndex != -1) {
      final match = mediaStreams.firstWhere(
        (s) => s['Type'] == 'Subtitle' && s['Index'] == subtitleStreamIndex,
        orElse: () => const <String, dynamic>{},
      );
      subtitleStream = match.isNotEmpty ? match : null;
    } else {
      subtitleStream = null;
    }

    final videoStream = mediaStreams
        .where((s) => s['Type'] == 'Video')
        .firstOrNull;

    // Some servers report only the average, so it stands in when the real
    // rate is missing.
    final realRate = videoStream?['RealFrameRate'];
    final averageRate = videoStream?['AverageFrameRate'];
    final videoFrameRate = realRate is num
        ? realRate.toDouble()
        : averageRate is num
        ? averageRate.toDouble()
        : null;

    final audioStreamLang = _extractLanguage(audioStream);
    final subtitleStreamLang = _extractLanguage(subtitleStream);

    // Lets the player open a chosen track straight away instead of starting on
    // the container default and switching once the selection catches up. Only
    // for a real selection, since without one the player's own language
    // preference should decide, and not for the stripped streams where the
    // server already picked.
    final audioTrackOrdinal =
        _embeddedTracksStripped || audioStreamIndex == null
        ? null
        : TrackOrdinalMapper.mpvTrackIdForStream(
            streamIndex: audioStreamIndex,
            type: 'Audio',
            mediaStreams: mediaStreams,
            externalSubtitles: null,
            embeddedStripped: false,
          );

    return <String, dynamic>{
      'url': url,
      'autoPlay': autoPlay,
      if (container != null && container.isNotEmpty) 'container': container,
      if (videoRangeType != null && videoRangeType.isNotEmpty)
        'videoRangeType': videoRangeType,
      if (audioStream != null) ...{
        'audioCodec': (audioStream['Codec'] ?? '').toString(),
        'audioProfile': (audioStream['Profile'] ?? '').toString(),
        if (audioStream['Channels'] is int) 'audioChannels': audioStream['Channels'],
        if (audioStream['Index'] is int) 'audioStreamIndex': audioStream['Index'],
      },
      if (audioTrackOrdinal != null) 'audioTrackOrdinal': audioTrackOrdinal,
      if (audioStreamLang != null) 'preferredAudioLanguage': audioStreamLang,
      if (subtitleStreamLang != null)
        'preferredTextLanguage': subtitleStreamLang,
      if (videoStream != null && videoStream['DvProfile'] is int)
        'videoDvProfile': videoStream['DvProfile'],
      if (videoFrameRate != null) 'videoFrameRate': videoFrameRate,
      if (videoStream != null && videoStream['Width'] is int)
        'videoWidth': videoStream['Width'],
      if (videoStream != null && videoStream['Height'] is int)
        'videoHeight': videoStream['Height'],
      if (headers.isNotEmpty) 'headers': headers,
      if (hybridAudioUrl != null && hybridAudioUrl.isNotEmpty)
        'hybridAudioUrl': hybridAudioUrl,
      'isLive': isLive,
      'mediaType':
          (resolvedMediaType == 'audio' || resolvedMediaType == 'video')
          ? resolvedMediaType
          : MediaStreamResolver.detectMediaType(mediaStreams, fallbackUrl: url),
      'normalizationGainDb':
          normalizationGainDb ??
          MediaStreamResolver.extractNormalizationGainDb(mediaStreams),
    };
  }

  void _mergeLivePayloadExtras(Map<String, dynamic> payload, dynamic item) {
    final hook = livePayloadExtras;
    if (hook == null) return;
    final Map<String, Object?> extras;
    try {
      extras = hook(item);
    } catch (_) {
      return;
    }
    for (final entry in extras.entries) {
      if (entry.value == null) continue;
      payload.putIfAbsent(entry.key, () => entry.value);
    }
  }

  String _traceItemId(dynamic item) {
    try {
      final dynamic dyn = item;
      final id = dyn.id?.toString();
      if (id != null && id.isNotEmpty) {
        return id;
      }
    } catch (_) {}

    if (item is Map) {
      final id = item['Id'] ?? item['id'];
      if (id != null) {
        return id.toString();
      }
    }

    return item.runtimeType.toString();
  }

  String _traceBackendName(PlayerBackend? backend) {
    return backend?.runtimeType.toString() ?? 'none';
  }

  bool _hasNoActivePlayback(PlayerBackend? backend) {
    final noBackendActivity =
        backend == null ||
        (!backend.isPlaying &&
            !backend.isBuffering &&
            backend.position <= Duration.zero &&
            backend.buffer <= Duration.zero &&
            backend.duration <= Duration.zero);

    return !_isOfflinePlayback &&
        queueService.currentItem == null &&
        _currentResolution == null &&
        _lastPlaybackResolution == null &&
        _lastPlaybackItem == null &&
        _playbackStartTime == null &&
        noBackendActivity;
  }

  void _setBringupState(PlaybackBringupState state) {
    _bringupState = state;
    _bringupStateController.add(state);
  }

  void setBackend(PlayerBackend backend, {bool disposePrevious = true}) {
    if (identical(_backend, backend)) {
      return;
    }
    final previous = _backend;
    _unsupportedAudioRecoveryInFlight = false;
    _suppressNextGenericBackendError = false;
    _disposeStreamSubs();
    _backend = backend;
    _retainedBackends.add(backend);
    _bindStreams(backend);
    _subtitleRendererMode = SubtitleRendererMode.native;
    if (previous != null && !identical(previous, backend)) {
      unawaited(previous.stop().catchError((_) {}));
    }
    _backendChangedController.add(backend);
    if (previous != null && disposePrevious) {
      _retainedBackends.remove(previous);
      previous.dispose();
    }
  }

  void setResolver(MediaStreamResolver resolver) {
    _resolver = resolver;
  }

  void setPlayerService(PlayerService service) {
    _service = service;
  }

  void setResolverConfigurator(
    Future<void> Function(dynamic item) configurator,
  ) {
    _resolverConfigurator = configurator;
  }

  void setExternalPlaybackDecider(bool Function(List<dynamic> items)? decider) {
    _externalPlaybackDecider = decider;
  }

  void setNextSeasonItemsProvider(
    Future<List<dynamic>> Function(
      dynamic completedItem,
      List<dynamic> queueItems,
      int completedIndex,
    )?
    provider,
  ) {
    _nextSeasonItemsProvider = provider;
  }

  Future<void> configureResolverForItem(dynamic item) async {
    if (_resolverConfigurator == null) return;
    await _resolverConfigurator!(item);
  }

  void setBackendSelector(
    PlayerBackend Function(
      StreamResolutionResult resolution,
      PlayerBackend currentBackend,
    )?
    selector,
  ) {
    _backendSelector = selector;
  }

  PlaybackArbiter? _arbiter;

  void setAudioArbiter(PlaybackArbiter arbiter) {
    _arbiter = arbiter;
    arbiter.register(this);
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.mainPlayback;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    if (reason == RevokeReason.background) {
      final item = queueService.currentItem;
      bool isAudio = false;
      try {
        isAudio = item?.isAudioLike == true;
      } catch (_) {}
      if (!isAudio && item is String) {
        try {
          final meta = currentOfflineMetadata;
          if (meta != null) {
            final type = meta['Type']?.toString();
            final mediaType = meta['MediaType']?.toString();
            isAudio = type == 'Audio' || type == 'AudioBook' || mediaType == 'Audio';
          }
        } catch (_) {}
      }
      if (isAudio) return;
      await pause();
    } else {
      await stop(userInitiated: false);
    }
  }

  void setTranscodeSelector(
    bool Function(StreamResolutionResult resolution)? selector,
  ) {
    _transcodeSelector = selector;
  }

  void setStartPositionAdjuster(
    Duration Function(dynamic item, Duration startPosition)? adjuster,
  ) {
    _startPositionAdjuster = adjuster;
  }

  void setStartupRecoveryDecider(
    Future<PlaybackStartupRecoveryDecision> Function(
      PlaybackStartupFailureContext context,
    )?
    decider,
  ) {
    _startupRecoveryDecider = decider;
  }

  void setPlaybackDecisionLogger(
    void Function(PlaybackDecisionContext context)? logger,
  ) {
    _playbackDecisionLogger = logger;
  }

  void _resetBackendSelectionLock() {
    _backendSelectionLockedForSession = false;
    _sessionLockedBackend = null;
  }

  Future<bool> Function(TransportAction action, {Duration? position})?
  _transportInterceptor;

  void setTransportInterceptor(
    Future<bool> Function(TransportAction action, {Duration? position})?
    interceptor,
  ) {
    _transportInterceptor = interceptor;
  }

  /// Whether transport actions are being routed to a coordinator (SyncPlay)
  /// instead of reaching the player directly. Housekeeping that would seek
  /// or pause on its own initiative must stand down while this is set: the
  /// coordinator owns the position, and such a seek or pause would be sent
  /// to every member of the group as if the user had asked for it.
  bool get hasTransportInterceptor => _transportInterceptor != null;

  Future<bool> _maybeIntercept(
    TransportAction action, {
    Duration? position,
  }) async {
    final interceptor = _transportInterceptor;
    if (interceptor == null) return false;
    try {
      return await interceptor(action, position: position);
    } catch (_) {
      return false;
    }
  }

  void _bindStreams(PlayerBackend backend) {
    _streamSubs.addAll([
      backend.positionStream.listen((pos) {
        if (_reportingFrozenAt != null) return;
        state.setPosition(pos);
        if (pos > Duration.zero) {
          _lastKnownPosition = pos;
          _placeSinceStop = true;
        }
      }),
      backend.durationStream.listen((dur) {
        if (_reportingFrozenAt != null) return;
        if (_itemKnownDuration > Duration.zero &&
            dur.inMilliseconds < _itemKnownDuration.inMilliseconds * 9 ~/ 10) {
          state.setDuration(_itemKnownDuration);
        } else {
          state.setDuration(dur);
        }
      }),
      backend.bufferStream.listen(state.setBuffer),
      backend.playingStream.listen(state.setPlaying),
      backend.bufferingStream.listen(state.setBuffering),
      backend.completedStream.listen((completed) {
        // A second video reaching its own end is not this item ending, and
        // must never advance the queue.
        if (_reportingFrozenAt != null) return;
        _onTrackCompleted(completed);
      }),
    ]);

    if (backend is LinkThroughputReporter) {
      _streamSubs.add(
        (backend as LinkThroughputReporter).linkThroughputStream.listen((bps) {
          // A second video's reading is not this item's link.
          if (_reportingFrozenAt != null) return;
          state.noteLinkThroughput(bps);
        }, onError: (_) {}),
      );
    }

    final errorStream = backend.errorStream;
    if (errorStream != null) {
      _streamSubs.add(
        errorStream.listen(_onBackendErrorEvent, onError: (_) {}),
      );
    }
  }

  void _disposeStreamSubs() {
    for (final sub in _streamSubs) {
      sub.cancel();
    }
    _streamSubs.clear();
  }

  /// The highest bitrate any of [item]'s sources needs, or null when the item
  /// does not say. Read duck-typed like the rest of the item, so a queue entry
  /// that is only an id costs nothing.
  int? _sourceBitrate(dynamic item) {
    try {
      final mediaSources = item.mediaSources as List?;
      if (mediaSources == null) return null;
      var highest = 0;
      for (final source in mediaSources) {
        if (source is! Map) continue;
        final bitrate = source['Bitrate'];
        if (bitrate is num && bitrate > highest) highest = bitrate.toInt();
      }
      return highest > 0 ? highest : null;
    } catch (_) {
      return null;
    }
  }

  Duration _resolvedItemDuration(dynamic item, String? mediaSourceId) {
    if (mediaSourceId != null) {
      try {
        final mediaSources = item.mediaSources as List?;
        if (mediaSources != null) {
          for (final source in mediaSources) {
            if (source is! Map) continue;
            if (source['Id'] != mediaSourceId) continue;
            final ticks = source['RunTimeTicks'];
            if (ticks is int && ticks > 0) {
              return Duration(microseconds: ticks ~/ 10);
            }
            if (ticks is num && ticks > 0) {
              return Duration(microseconds: ticks.toInt() ~/ 10);
            }
            break;
          }
        }
      } catch (_) {}
    }

    try {
      final runtime = item.runtime as Duration?;
      if (runtime != null) {
        return runtime;
      }
    } catch (_) {}

    return Duration.zero;
  }

  void _onTrackCompleted(bool completed) {
    if (!completed) return;

    final completedItem = queueService.currentItem;
    if (completedItem != null) {
      final itemId = MediaStreamResolver.extractItemId(completedItem);
      onSubtitleTrackChanged?.call(itemId, null);
      onAudioTrackChanged?.call(itemId, null);
    }

    if (_waitingForMedia ||
        _isAutoNexting ||
        _isManualNexting ||
        suppressAutoNext) {
      return;
    }
    // A live channel's quality ladder that reached its end: the server ended
    // the channel (`#EXT-X-ENDLIST`). The app asks again; a live channel has
    // no next item to advance to either way.
    if (!_teardownForReResolve &&
        _tellLiveLadderLost(_currentResolution, LiveLadderLoss.ended)) {
      return;
    }
    if (!autoAdvanceEnabled && !_isPreroll(queueService.currentItem)) {
      _isAutoNexting = true;
      _mediaSourceId = null;
      _stopAndReportCurrent(skipQueueChange: true).whenComplete(() {
        _isAutoNexting = false;
        _notifySessionEnded();
      });
      return;
    }
    if (_playbackStartTime != null &&
        clock.now().difference(_playbackStartTime!).inSeconds < 5) {
      return;
    }
    final pos = _lastKnownPosition > state.position
        ? _lastKnownPosition
        : state.position;
    final backendDuration = _backend?.duration ?? Duration.zero;
    final effectiveDuration = _itemKnownDuration > Duration.zero
        ? _itemKnownDuration
        : (backendDuration > Duration.zero ? backendDuration : state.duration);

    if (effectiveDuration <= Duration.zero) {
      return;
    }

    final remaining = effectiveDuration - pos;
    if (remaining > const Duration(seconds: 5)) {
      return;
    }

    _isAutoNexting = true;
    // Nobody awaits this. A next episode that fails to start has already
    // published its failed bring-up state, which is what hosts act on; the
    // exception itself would only be an unhandled error in the log (PB-3).
    _autoNext()
        .catchError((_) {})
        .whenComplete(() => _isAutoNexting = false);
  }

  /// The current item is over although the engine never said it ended: its
  /// last part cannot be played (a damaged or short file, the server's
  /// transcode failing at the same place every time), and the host's failure
  /// loop has stood down on it (`EndRegionLoopGuard`, the owner 2026-11-18). Does
  /// what the item reaching its end does in [_onTrackCompleted], without the
  /// "five seconds from the end" test that exists to ignore a false end: the
  /// item is reported stopped at its end (watched), then the next item when
  /// auto-advance is on, else the session ends. Nothing when an advance or a
  /// stop is already under way, or nothing is playing.
  Future<void> finishCurrentItem() async {
    if (_isAutoNexting || _isManualNexting || _stopInFlight != null) return;
    final item = queueService.currentItem;
    if (item == null) return;
    final itemId = MediaStreamResolver.extractItemId(item);
    onSubtitleTrackChanged?.call(itemId, null);
    onAudioTrackChanged?.call(itemId, null);
    final backendDuration = _backend?.duration ?? Duration.zero;
    final end = _itemKnownDuration > Duration.zero
        ? _itemKnownDuration
        : (backendDuration > Duration.zero ? backendDuration : state.duration);
    _finishedReportAt = end > Duration.zero ? end : null;
    _isAutoNexting = true;
    try {
      if ((!autoAdvanceEnabled || suppressAutoNext) && !_isPreroll(item)) {
        _mediaSourceId = null;
        await _stopAndReportCurrent(skipQueueChange: true);
        _notifySessionEnded();
        return;
      }
      await _autoNext();
    } catch (_) {
      // As for a natural end: a next item that fails to start has published
      // its failed bring-up, which is what hosts act on.
    } finally {
      _isAutoNexting = false;
      _finishedReportAt = null;
    }
  }

  void _clearPendingItemOverrides() {
    _pendingItemOverrideId = null;
    _pendingItemAudioStreamIndex = null;
    _pendingItemSubtitleStreamIndex = null;
    _pendingItemMediaSourceId = null;
  }

  void _notifySessionEnded() {
    if (_sessionEndedController.isClosed) return;
    _sessionEndedController.add(null);
  }

  bool _applyPendingItemOverridesIfNeeded(String itemId) {
    final pendingItemId = _pendingItemOverrideId;
    if (pendingItemId == null || pendingItemId != itemId) {
      return false;
    }

    _audioStreamIndex = _pendingItemAudioStreamIndex;
    _subtitleStreamIndex = _pendingItemSubtitleStreamIndex;
    _subtitleShownWithoutChoice = false;
    _audioSelectionExplicit = _pendingItemAudioSelectionExplicit;
    _subtitleSelectionExplicit = _pendingItemSubtitleSelectionExplicit;
    _mediaSourceId = _pendingItemMediaSourceId;
    _clearPendingItemOverrides();
    return true;
  }

  String? _selectedAudioCodecOf(StreamResolutionResult resolution) {
    String? fallback;
    for (final stream in resolution.mediaStreams) {
      if ((stream['Type'] as String?) != 'Audio') continue;
      final codec = (stream['Codec'] as String?)?.toLowerCase();
      if (codec == null || codec.isEmpty) continue;
      fallback ??= codec;
      if (_audioStreamIndex != null && stream['Index'] == _audioStreamIndex) {
        return codec;
      }
      if (_audioStreamIndex == null && stream['IsDefault'] == true) {
        return codec;
      }
    }
    return fallback;
  }

  /// Records the playing audio codec as one this device can't decode, so the
  /// next resolve stops offering it. Returns whether anything new was
  /// learned, a retry without new information would just repeat the failure.
  bool _vetoSelectedAudioCodec(StreamResolutionResult resolution) {
    final codec = _selectedAudioCodecOf(resolution);
    if (codec == null || codec == 'raw' || codec.startsWith('pcm')) {
      return false;
    }
    var added = _vetoedAudioCodecs.add(codec);
    // The profile names DTS under both of its labels.
    if (codec == 'dts' || codec == 'dca') {
      final sibling = codec == 'dts' ? 'dca' : 'dts';
      added = _vetoedAudioCodecs.add(sibling) || added;
    }
    return added;
  }

  void _onBackendErrorEvent(Map<String, dynamic> event) {
    unawaited(_handleBackendErrorEvent(event));
  }

  Future<void> _handleBackendErrorEvent(Map<String, dynamic> event) async {
    final queueItem = queueService.currentItem;
    if (_isPreroll(queueItem)) {
      _suppressNextGenericBackendError = true;
      try {
        await _backend!.stop();
      } catch (_) {}
      await next();
      return;
    }

    // The old player is being stopped for a track-switch restart; its dying
    // error events are noise (the new stream's own failures still surface).
    if (_teardownForReResolve) {
      return;
    }

    // A picture held on purpose ([automaticReopenHold]): an error now is
    // first the holder's to end properly. A CALM! clip's error is the
    // clip's, and the interlude's return is the reopen; nothing here
    // re-resolves the programme at the clip's position. The sound rule's
    // hold ends (its sound back) and the recovery below goes on.
    if (automaticReopensHeld &&
        endAutomaticReopenHolds('a player error '
            '(${event['event'] ?? '-'} kind=${event['kind'] ?? '-'})')) {
      return;
    }

    final eventType = event['event']?.toString();
    final kind = event['kind']?.toString();
    final recoverable = event['recoverable'] == true;
    final resolution = _currentResolution ?? _lastPlaybackResolution;

    // Past the story (the credits, the last stretch): the item ends here, as
    // its natural end would, instead of a re-resolve at the same broken
    // place ([storyIsOver]). The trailing generic error of the same failure
    // is the one already consumed below, not a second end.
    if ((eventType == 'playerError' ||
            (eventType == 'error' && !_suppressNextGenericBackendError)) &&
        !_waitingForMedia &&
        _endsAfterStory('player ${eventType ?? 'error'} '
            'kind=${kind ?? 'unknown'} recoverable=$recoverable')) {
      _suppressNextGenericBackendError = eventType == 'playerError';
      return;
    }

    // The event is the raw map from the player, so its message is the
    // engine's or the OS's own wording. That goes in [detail] for the log;
    // [error] carries only a stable code, because at least one host paints
    // the field on the television (PB-2).
    void emitFailedBringupState(String code) {
      final message = event['message']?.toString().trim();
      _setBringupState(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.failed,
          sessionToken: _playbackSessionToken,
          itemId: queueItem == null ? null : _traceItemId(queueItem),
          backend: _traceBackendName(_backend),
          playMethod: resolution?.playMethod.name,
          error: code,
          detail: message != null && message.isNotEmpty ? message : null,
        ),
      );
    }

    // A transcoded stream that errors right after a user track switch gets
    // one silent re-resolve: the old encoder teardown can transiently break
    // the fresh manifest (shared hw-encoder slots, temp segment reaping).
    // The consumed flag is reset only by the next user-initiated re-resolve,
    // so this can never loop.
    bool canRetryTranscodeSwitch() =>
        resolution != null &&
        resolution.playMethod == StreamPlayMethod.transcode &&
        !_isOfflinePlayback &&
        !_waitingForMedia &&
        !_transcodeSwitchRecoveryConsumed &&
        _lastTrackSwitchReResolveAt != null &&
        clock.now().difference(_lastTrackSwitchReResolveAt!) <
            const Duration(seconds: 20);

    Future<void> retryTranscodeSwitch() async {
      _transcodeSwitchRecoveryConsumed = true;
      _suppressNextGenericBackendError = true;
      try {
        await _reResolveAtCurrentPosition(
          isErrorRecovery: true,
          why: 'transcode switch retry',
        );
      } catch (_) {
        // A recovery that dies quietly leaves the bring-up phase parked at
        // resolving and the player screen spinning with no way out.
        emitFailedBringupState('recoveryFailed');
      }
    }

    // A live channel's quality ladder that died under the viewer, after its
    // start: the app asks the server again (the server may have ended the
    // channel) rather than this failing the session.
    final terminal = eventType == 'error' ||
        (eventType == 'playerError' && !recoverable);
    if (terminal &&
        !_waitingForMedia &&
        !(eventType == 'error' && _suppressNextGenericBackendError) &&
        _tellLiveLadderLost(_currentResolution, LiveLadderLoss.ended)) {
      _suppressNextGenericBackendError = eventType == 'playerError';
      return;
    }

    if (eventType == 'error') {
      if (_suppressNextGenericBackendError) {
        _suppressNextGenericBackendError = false;
        return;
      }

      if (canRetryTranscodeSwitch()) {
        await retryTranscodeSwitch();
        return;
      }

      emitFailedBringupState('playerError');
      return;
    }

    if (eventType != 'playerError') {
      return;
    }

    if (!recoverable) {
      if (canRetryTranscodeSwitch()) {
        await retryTranscodeSwitch();
        return;
      }
      _suppressNextGenericBackendError = true;
      emitFailedBringupState('playerError');
      return;
    }

    // Every recovery below re-resolves against the server, and none of that
    // preserves a local file: re-resolving with direct play disabled skips
    // the downloaded copy and streams instead, or hangs when the server is
    // unreachable. An error on local media is a real failure the user should
    // see. Media3's in-player audio offload retry is the one recovery that
    // stays on the file, so it is left to run.
    if (resolution != null &&
        resolution.isLocalMedia &&
        event['audioOffloadRetryTriggered'] != true) {
      _suppressNextGenericBackendError = true;
      emitFailedBringupState('playerError');
      return;
    }

    bool canReResolve() =>
        resolution != null &&
        resolution.playMethod != StreamPlayMethod.transcode &&
        !_isOfflinePlayback &&
        !_waitingForMedia &&
        !_unsupportedAudioRecoveryInFlight;

    Future<void> recoverViaTranscode() async {
      _unsupportedAudioRecoveryInFlight = true;
      try {
        await _reResolveAtCurrentPosition(
          forceTranscode: true,
          isErrorRecovery: true,
          why: 'player error: transcode',
        );
      } catch (_) {
        emitFailedBringupState('recoveryFailed');
      } finally {
        _unsupportedAudioRecoveryInFlight = false;
      }
    }

    // A live source dropped or was reset upstream: re-resolve the stream at
    // the current position rather than forcing a transcode. The server hands
    // back a fresh session and the player rejoins at the edge.
    if (kind == 'live_source_reset') {
      if (resolution == null || _isOfflinePlayback || _waitingForMedia) {
        return;
      }
      final refused = _liveSourceResetRefusal();
      if (refused != null) {
        _holdLog('a live source reset not re-resolved: $refused');
        return;
      }
      _suppressNextGenericBackendError = true;
      try {
        await _reResolveAtCurrentPosition(
          isErrorRecovery: true,
          why: 'live source reset',
        );
      } catch (_) {
        emitFailedBringupState('recoveryFailed');
      }
      return;
    }

    // Container/source error (e.g. brand-less MP4 that no extractor could
    // read) or a video codec or profile the engine can't play (e.g. a DV
    // profile it can't route). Only suppress the trailing generic error event
    // and recover when we can actually re-resolve, otherwise let the failure
    // surface.
    if (kind == 'unsupported_container' || kind == 'unsupported_video') {
      if (!canReResolve()) {
        return;
      }
      _suppressNextGenericBackendError = true;
      final attempt = _noteContainerRecovery(resolution);
      if (attempt == 1) {
        await recoverViaTranscode();
        return;
      }
      if (attempt <= containerRecoveryAttempts) {
        // The same place failed again after its re-resolve: past it.
        _unsupportedAudioRecoveryInFlight = true;
        try {
          await _reResolveAtCurrentPosition(
            forceTranscode: true,
            isErrorRecovery: true,
            stepPast: containerRecoveryStepPast,
            why: 'player error: step past',
          );
        } catch (_) {
          emitFailedBringupState('recoveryFailed');
        } finally {
          _unsupportedAudioRecoveryInFlight = false;
        }
        return;
      }
      // Re-resolved and stepped past, and still failing: the card.
      emitFailedBringupState('recoveryFailed');
      return;
    }

    if (kind != 'unsupported_audio') {
      return;
    }

    _suppressNextGenericBackendError = true;

    if (event['audioOffloadRetryTriggered'] == true) {
      return;
    }

    // The device just proved it can't play this audio codec, so a retry has
    // to stop offering it or the server copies the same track into the next
    // stream and the failure repeats.
    final vetoAdded = resolution != null && _vetoSelectedAudioCodec(resolution);

    if (canReResolve()) {
      await recoverViaTranscode();
      return;
    }

    // Already transcoding. The failing codec got there because the profile
    // still allowed it, so a fresh veto makes one more resolve meaningful.
    if (vetoAdded &&
        resolution.playMethod == StreamPlayMethod.transcode &&
        !_isOfflinePlayback &&
        !_waitingForMedia &&
        !_unsupportedAudioRecoveryInFlight) {
      await recoverViaTranscode();
    }
  }

  Future<void> _autoNext() async {
    if (await _maybeIntercept(TransportAction.next)) return;
    _mediaSourceId = null;
    if (_isOfflinePlayback) {
      await _stopAndReportCurrent(skipQueueChange: true);
      final hadNext = queueService.next();
      if (hadNext) {
        final item = queueService.currentItem as String?;
        if (item != null) {
          await _onOfflineAutoNext?.call(item);
        }
      } else {
        _notifySessionEnded();
      }
      return;
    }
    // The stop below can be shared with a start the viewer makes meanwhile:
    // that start waits on the same stop, then takes the queue. From here on
    // the queue is only this advance's to move while the item that ended is
    // still its current item, and a session ending is only this advance's to
    // announce while nothing else has begun since (PB-5).
    final completedItem = queueService.currentItem;
    await _stopAndReportCurrent(skipQueueChange: true);
    if (!identical(queueService.currentItem, completedItem)) return;
    final token = _playbackSessionToken;
    _resetBackendSelectionLock();
    final hadNext = queueService.next();
    if (hadNext) {
      await _playCurrentItem();
      return;
    }

    final advancedToNextSeason = await _tryAutoAdvanceToNextSeason();
    if (advancedToNextSeason) return;
    if (token != _playbackSessionToken) return;
    _notifySessionEnded();
  }

  Future<bool> _tryAutoAdvanceToNextSeason() async {
    final provider = _nextSeasonItemsProvider;
    if (provider == null) return false;
    if (_isOfflinePlayback) return false;
    if (queueService.repeatMode != RepeatMode.none) return false;

    final completedItem = queueService.currentItem;
    final completedIndex = queueService.currentIndex;
    final queueSnapshot = queueService.items;
    if (completedItem == null || completedIndex < 0 || queueSnapshot.isEmpty) {
      return false;
    }
    if (completedIndex != queueSnapshot.length - 1) return false;

    List<dynamic> nextSeasonItems;
    try {
      nextSeasonItems = await provider(
        completedItem,
        queueSnapshot,
        completedIndex,
      );
    } catch (_) {
      return false;
    }

    if (nextSeasonItems.isEmpty) return false;

    // The provider was asked over the network. A start made meanwhile owns
    // the queue now; appending to it would play a season the viewer did not
    // pick (PB-5). Same check as the prefetch above.
    if (!identical(queueService.currentItem, completedItem) ||
        queueService.currentIndex != completedIndex ||
        queueService.items.length != queueSnapshot.length) {
      return false;
    }

    queueService.addItems(nextSeasonItems);
    if (!queueService.next()) return false;
    await _playCurrentItem();
    return true;
  }

  void _preFetchNextSeasonIfNeeded() async {
    final provider = _nextSeasonItemsProvider;
    if (provider == null) return;
    if (_isOfflinePlayback) return;
    if (queueService.repeatMode != RepeatMode.none) return;

    final currentItem = queueService.currentItem;
    final currentIndex = queueService.currentIndex;
    final queueSnapshot = queueService.items;
    if (currentItem == null || currentIndex < 0 || queueSnapshot.isEmpty) {
      return;
    }
    if (currentIndex != queueSnapshot.length - 1) return;

    try {
      final nextSeasonItems = await provider(
        currentItem,
        queueSnapshot,
        currentIndex,
      );
      if (nextSeasonItems.isNotEmpty) {
        if (queueService.currentItem == currentItem &&
            queueService.currentIndex == currentIndex &&
            queueService.items.length == queueSnapshot.length) {
          queueService.addItems(nextSeasonItems);
        }
      }
    } catch (_) {}
  }


  Future<void> playItems(
    List<dynamic> items, {
    int startIndex = 0,
    Duration startPosition = Duration.zero,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    // False loads the item and leaves it paused at [startPosition]: a
    // SyncPlay handshake wants the player at the group's position without a
    // frame of playback until the group's own Unpause.
    bool autoPlay = true,
  }) async {
    _clearPendingItemOverrides();
    _vetoedAudioCodecs.clear();
    _lastItemId = null;
    _lastExplicitAudioLanguage = null;
    _lastExplicitAudioIndex = null;
    _lastExplicitAudioTitle = null;
    _lastExplicitSubtitleLanguage = null;
    _lastExplicitSubtitleEnabled = null;
    _isAutoNexting = false;
    _isManualNexting = false;
    suppressAutoNext = false;
    dynamic pendingItem;
    if (items.isNotEmpty) {
      pendingItem = items[startIndex.clamp(0, items.length - 1)];
    }
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.stoppingPrevious,
        itemId: pendingItem == null ? null : _traceItemId(pendingItem),
        backend: _traceBackendName(_backend),
      ),
    );
    await _stopAndReportCurrent();
    _resetBackendSelectionLock();
    _audioStreamIndex = audioStreamIndex;
    _subtitleStreamIndex = subtitleStreamIndex;
    _subtitleShownWithoutChoice = false;
    _audioSelectionExplicit = audioSelectionExplicit;
    _subtitleSelectionExplicit = subtitleSelectionExplicit;
    _mediaSourceId = mediaSourceId;
    _forceTranscodeForQueue = !enableDirectPlay && !enableDirectStream;
    final adjuster = _startPositionAdjuster;
    if (adjuster != null && startPosition > Duration.zero && items.isNotEmpty) {
      final currentItem = items[startIndex.clamp(0, items.length - 1)];
      final adjusted = adjuster(currentItem, startPosition);
      startPosition = adjusted < Duration.zero ? Duration.zero : adjusted;
    }
    queueService.setQueue(items, startIndex: startIndex);

    final forceExternal = _forceExternalPlayerOnce;
    _forceExternalPlayerOnce = false;

    final externalDecider = _externalPlaybackDecider;
    if (forceExternal || (externalDecider != null && externalDecider(items))) {
      _deferredStartPosition = startPosition;
      _deferPlaybackToExternalPlayer = true;
      _setBringupState(const PlaybackBringupState.idle());
      return;
    }

    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    await _playCurrentItem(
      startPosition: startPosition,
      enableDirectPlay: enableDirectPlay,
      enableDirectStream: enableDirectStream,
      enableTranscoding: enableTranscoding,
      autoPlay: autoPlay,
    );
  }

  Future<void> startQueuedPlayback({
    Duration startPosition = Duration.zero,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    bool freshResolution = false,
  }) async {
    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    if (freshResolution) {
      // A background timeout has ended ownership of the old source. Do not
      // carry its selected source into the new PlaybackInfo request.
      _mediaSourceId = null;
    }
    await _playCurrentItem(
      startPosition: startPosition,
      enableDirectPlay: enableDirectPlay,
      enableDirectStream: enableDirectStream,
      enableTranscoding: enableTranscoding,
    );
  }

  bool _isPreroll(dynamic item) {
    if (item == null) return false;
    try {
      if (item is Map) {
        return item['__moonfinIsPreroll'] == true;
      }
      final dynamic dynItem = item;
      final rawData = dynItem.rawData;
      if (rawData is Map) {
        return rawData['__moonfinIsPreroll'] == true;
      }
    } catch (_) {}
    return false;
  }

  /// Starts the current queue item.
  ///
  /// [reuseLiveStreamOf] is the resolution of a start this one replaces
  /// before it ever played: a re-resolve for a track or a transcode, or the
  /// startup recovery. When it holds a live stream, that stream is handed
  /// down: the new `PlaybackInfo` names it ([MediaStreamResolver.resolve]'s
  /// `liveStreamId`) so the server answers from it and no second consumer
  /// is opened, and when the server answers with that same stream it is
  /// the new start's to close. When nothing takes it over (an error, a
  /// start that was replaced, a server that opened another stream) it is
  /// closed here, so every exit gives it back.
  ///
  /// WHY. Every `PlaybackInfo` on a channel is one consumer of the tuner and
  /// the server lets the tuner go only when every consumer has been closed.
  /// The re-resolve below asked again without naming the stream, the first
  /// answer was thrown away unclosed, and the stop closed only the second:
  /// 2026-10-05 23:36 local time the iPhone opened channel N.2 twice ("consumer
  /// count is now 2"), the stop took it to 1, and HDHomeRun tuner2 stayed
  /// held after the viewer left. Apple TV plays live TV direct, where the
  /// track re-resolve never fires, which is why it did not leak.
  Future<void> _playCurrentItem({
    Duration startPosition = Duration.zero,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    bool allowStartupRecovery = true,
    bool autoPlay = true,
    StreamResolutionResult? reuseLiveStreamOf,
  }) async {
    final heldId = reuseLiveStreamOf?.liveStreamId;
    final handover =
        reuseLiveStreamOf != null &&
            !reuseLiveStreamOf.isLocalMedia &&
            heldId != null &&
            heldId.isNotEmpty
        ? _LiveHandover(
            item: queueService.currentItem,
            resolution: reuseLiveStreamOf,
            startPosition: startPosition,
          )
        : null;
    try {
      await _startCurrentItem(
        startPosition: startPosition,
        enableDirectPlay: enableDirectPlay,
        enableDirectStream: enableDirectStream,
        enableTranscoding: enableTranscoding,
        allowStartupRecovery: allowStartupRecovery,
        autoPlay: autoPlay,
        handover: handover,
      );
    } finally {
      if (handover != null && !handover.taken) {
        handover.taken = true;
        _cleanupPreemptedSession(
          handover.item,
          handover.resolution,
          handover.startPosition,
        );
      }
    }
  }

  Future<void> _startCurrentItem({
    required Duration startPosition,
    required bool enableDirectPlay,
    required bool enableDirectStream,
    required bool enableTranscoding,
    required bool allowStartupRecovery,
    required bool autoPlay,
    _LiveHandover? handover,
  }) async {
    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;

    if (_forceTranscodeForQueue) {
      enableDirectPlay = false;
      enableDirectStream = false;
      enableTranscoding = true;
    }

    final item = queueService.currentItem;
    if (item == null || _backend == null) {
      _setBringupState(const PlaybackBringupState.idle());
      return;
    }

    final lockedBackend = _sessionLockedBackend;
    if (_backendSelectionLockedForSession &&
        lockedBackend != null &&
        !identical(_backend, lockedBackend)) {
      setBackend(lockedBackend, disposePrevious: false);
    }

    // Seed with where this session means to resume from, the way the offline
    // path does. If the backend never starts, every position source stays at
    // zero and the stop report tells the server the item was left at the very
    // beginning, wiping the resume point the user was about to return to.
    _lastKnownPosition = startPosition;
    _stoppedForBackground = null;
    final sessionToken = ++_playbackSessionToken;
    final itemId = _traceItemId(item);
    final appliedOverrides = _applyPendingItemOverridesIfNeeded(itemId);
    if (!appliedOverrides && _lastItemId != null && _lastItemId != itemId) {
      _translateTrackSelectionsForNewItem(item);
    }
    _lastItemId = itemId;
    _lastPlayedItem = item;
    _preFetchNextSeasonIfNeeded();

    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.resolving,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(_backend),
      ),
    );
    _externalSubsLoaded = null;

    // Anything that throws before the player is asked to open would leave
    // the bring-up parked at resolving, and hosts draw their card from that
    // state: a black surface with nothing said, and a spinner that never
    // ends on the next screen to look. Say failed first, with a stable code
    // and none of the server's wording, then let the caller have the
    // exception as before (PB-3). A session that has already been abandoned
    // says nothing; its state belongs to whoever took over.
    Future<T> resolveStep<T>(Future<T> Function() step) async {
      try {
        return await step();
      } catch (_) {
        if (sessionToken == _playbackSessionToken) {
          _setBringupState(
            PlaybackBringupState(
              phase: PlaybackBringupPhase.failed,
              sessionToken: sessionToken,
              itemId: itemId,
              backend: _traceBackendName(_backend),
              error: 'resolveFailed',
            ),
          );
        }
        rethrow;
      }
    }

    await resolveStep(_resetSubtitleRendererMode);
    if (sessionToken != _playbackSessionToken) return;

    if (_resolverConfigurator != null) {
      await resolveStep(() => _resolverConfigurator!(item));
      if (sessionToken != _playbackSessionToken) return;
    }

    final startTicks = startPosition > Duration.zero
        ? startPosition.inMicroseconds * 10
        : null;

    final forceTranscode = !enableDirectPlay && !enableDirectStream;
    final profile = _backend!.getDeviceProfile(
      useProgressiveTranscode: forceTranscode,
    );
    stripVetoedAudioCodecs(profile, _vetoedAudioCodecs);
    if (_maxBitrateOverrideMbps != null) {
      profile['MaxStreamingBitrate'] = _maxBitrateOverrideMbps! * 1000000;
    }
    _activeQualityCap = null;
    final capProvider = qualityCapProvider;
    if (_maxBitrateOverrideMbps == null && capProvider != null) {
      QualityCap? cap;
      try {
        cap = await capProvider(item);
      } catch (_) {
        cap = null;
      }
      if (sessionToken != _playbackSessionToken) return;
      if (cap != null) {
        final current = profile['MaxStreamingBitrate'] as int?;
        profile['MaxStreamingBitrate'] =
            current == null || current > cap.bitrateBps
                ? cap.bitrateBps
                : current;
        _activeQualityCap = cap;
        if (cap.away) {
          // Round 12 (DIAG-PHONE-CELLULAR 4.4, 4.6): away, AAC stereo only,
          // and a live channel in 3-s segments, three before it answers.
          final away = withAwayStreamRule(profile,
              live: MediaStreamResolver.isLiveTvChannel(item));
          profile
            ..clear()
            ..addAll(away);
        }
      }
    }
    var maxBitrate = profile['MaxStreamingBitrate'] as int?;
    if (maxBitrate == null && autoBitrateProvider != null) {
      final measured = await resolveStep(autoBitrateProvider!);
      if (sessionToken != _playbackSessionToken) return;
      if (measured != null && measured > 0) {
        // The measurement bounds how heavy a transcode the server is asked
        // for, but the server reads it as a ceiling on direct play too, and a
        // short sample under-reads a fast link. A source that outruns it keeps
        // the uncapped request rather than becoming a transcode nothing asked
        // for.
        final sourceBps = _sourceBitrate(item);
        final vetoesDirectPlay =
            enableDirectPlay && sourceBps != null && sourceBps > measured;
        if (!vetoesDirectPlay) {
          maxBitrate = measured;
          profile['MaxStreamingBitrate'] = measured;
        }
      }
    }

    // NEVER leave this null. Measured 2026-09-14: a request that carries no
    // bitrate does not mean "give me the best you have", it means the server
    // has nothing to size the picture from. It then advertises an HLS variant
    // whose BANDWIDTH is the audio bitrate alone and scales the video to match,
    // which put a 1280x720 broadcast recording on screen at 416x234. Every
    // transcode this project has ever produced did that: 28 of the server's
    // ffmpeg logs carry a scale directive and the width in every one is 416.
    //
    // It is worse than a small picture on a server doing hardware encoding. A
    // null here becomes `-b:v 0 -maxrate 0 -bufsize 0`, which VAAPI rejects
    // outright while libx264 quietly falls back to quality-based encoding. That
    // is the exact failure that made this household turn hardware encoding off
    // in September, blamed at the time on one film's odd dimensions.
    //
    // The source's own bitrate is the right floor. It is known here, it can
    // never ask for more than the material holds, and it is what a viewer means
    // by "play it as it was recorded".
    if (maxBitrate == null) {
      final sourceBps = _sourceBitrate(item);
      if (sourceBps != null && sourceBps > 0) {
        maxBitrate = sourceBps;
        profile['MaxStreamingBitrate'] = sourceBps;
      }
    }

    // What this start asks the server for. Only a start that asks for no
    // particular track gets the server's own pick back untouched, which is
    // when that pick can be the item's remembered choice (see
    // [serverTrackMemoryApplies]).
    final requestedAudioStreamIndex = _audioStreamIndex;
    final requestedSubtitleStreamIndex = _subtitleStreamIndex;
    final resolution = await resolveStep(() {
      final resolver = _resolver;
      if (resolver == null) {
        throw StateError('No MediaStreamResolver configured');
      }
      return resolver.resolve(
        item,
        deviceProfile: profile,
        maxStreamingBitrate: maxBitrate,
        audioStreamIndex: _audioStreamIndex,
        subtitleStreamIndex: _subtitleStreamIndex,
        startTimeTicks: startTicks,
        mediaSourceId: _mediaSourceId,
        enableDirectPlay: enableDirectPlay,
        enableDirectStream: enableDirectStream,
        enableTranscoding: enableTranscoding,
        liveStreamId: handover?.resolution.liveStreamId,
      );
    });

    // The server answered from the stream handed down: it is this start's
    // consumer now, and this start's stop (or cleanup) is its one close.
    if (handover != null &&
        resolution.liveStreamId == handover.resolution.liveStreamId) {
      handover.taken = true;
    }

    if (sessionToken != _playbackSessionToken) {
      _cleanupPreemptedSession(item, resolution, startPosition);
      return;
    }

    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.opening,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(_backend),
        playMethod: resolution.playMethod.name,
      ),
    );

    if (!_backendSelectionLockedForSession) {
      final selector = _backendSelector;
      if (selector != null && _backend != null) {
        final selectedBackend = selector(resolution, _backend!);
        if (!identical(selectedBackend, _backend)) {
          setBackend(selectedBackend, disposePrevious: false);
        }
      }

      _sessionLockedBackend = _backend;
      _backendSelectionLockedForSession = true;
    }

    final transcodeSelector = _transcodeSelector;
    // A capped live start that came back as the source itself (a direct
    // stream of the tuner's or the relay's stream) cannot be made smaller by
    // the player: ask the server for its transcode instead.
    // Not a live quality ladder: its sizes are the playlist's own. Not a
    // channel read straight from the house: the server has no transcode of
    // it to ask for.
    final capNeedsTranscode = _activeQualityCap != null &&
        resolution.startsLive &&
        !resolution.liveLadder &&
        !resolution.houseLiveStream &&
        !resolution.isLocalMedia;
    if ((transcodeSelector != null || capNeedsTranscode) &&
        enableDirectPlay &&
        enableDirectStream &&
        enableTranscoding &&
        resolution.playMethod != StreamPlayMethod.transcode &&
        (capNeedsTranscode || transcodeSelector!(resolution))) {
      await _playCurrentItem(
        startPosition: startPosition,
        enableDirectPlay: false,
        enableDirectStream: false,
        enableTranscoding: true,
        allowStartupRecovery: allowStartupRecovery,
        reuseLiveStreamOf: resolution,
      );
      return;
    }

    bool needsReResolve = false;

    final audioStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Audio').toList();
    final subtitleStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Subtitle').toList();

    // The item's remembered tracks, from whichever device last played it
    // (handoff spec section 2). They stand in for a viewer's pick on this
    // start only; nothing is marked explicit, so they do not carry to the
    // next item the way a pick made on this TV does.
    final serverMemory = !_audioSelectionExplicit || !_subtitleSelectionExplicit
        ? rememberedTracksFromServer(
            applies: serverTrackMemoryApplies?.call(item) ?? false,
            audioStreams: audioStreams,
            // A remembered subtitle in a language the app no longer offers
            // is not taken up (MediaStreamResolver.subtitleStreamFilter).
            subtitleStreams: subtitleStreams
                .where((s) => MediaStreamResolver.subtitleStreamOffered(s))
                .toList(),
            requestedAudioStreamIndex: requestedAudioStreamIndex,
            requestedSubtitleStreamIndex: requestedSubtitleStreamIndex,
            serverAudioStreamIndex: resolution.selectedAudioStreamIndex,
            serverSubtitleStreamIndex: resolution.selectedSubtitleStreamIndex,
          )
        : (audio: null, subtitle: null);
    final rememberedAudio =
        _audioSelectionExplicit ? null : serverMemory.audio;
    final rememberedSubtitle =
        _subtitleSelectionExplicit ? null : serverMemory.subtitle;

    // The server already delivers the remembered track (it is its own pick),
    // so taking it here also keeps a transcode from being re-resolved for it.
    if (rememberedAudio != null) _audioStreamIndex = rememberedAudio;
    if (audioTrackSelector != null) {
      final targetIdx = audioTrackSelector!(
        audioStreams,
        _audioSelectionExplicit ? _audioStreamIndex : rememberedAudio,
      );
      if (targetIdx != null && _audioStreamIndex != targetIdx) {
        _audioStreamIndex = targetIdx;
        if (resolution.playMethod == StreamPlayMethod.transcode) {
          needsReResolve = true;
        }
      }
    } else if (rememberedAudio == null) {
      if (_lastExplicitAudioLanguage != null) {
        final matchedIdx = _matchStreamIndexByLanguage(
          resolution.mediaStreams,
          _lastExplicitAudioLanguage,
          'Audio',
          preferredIndex: _lastExplicitAudioIndex,
          preferredTitle: _lastExplicitAudioTitle,
        );
        if (matchedIdx != null && _audioStreamIndex != matchedIdx) {
          _audioStreamIndex = matchedIdx;
          if (resolution.playMethod == StreamPlayMethod.transcode) {
            needsReResolve = true;
          }
        }
      }
    }

    if (rememberedSubtitle != null) _subtitleStreamIndex = rememberedSubtitle;
    if (subtitleTrackSelector != null) {
      final targetIdx = subtitleTrackSelector!(
        subtitleStreams,
        audioStreams,
        _subtitleSelectionExplicit ? _subtitleStreamIndex : rememberedSubtitle,
      );
      if (targetIdx != null && _subtitleStreamIndex != targetIdx) {
        _subtitleStreamIndex = targetIdx;
        if (resolution.playMethod == StreamPlayMethod.transcode) {
          needsReResolve = true;
        }
      }
    } else if (rememberedSubtitle == null) {
      if (_lastExplicitSubtitleEnabled == false) {
        if (_subtitleStreamIndex != -1) {
          _subtitleStreamIndex = -1;
          if (resolution.playMethod == StreamPlayMethod.transcode) {
            needsReResolve = true;
          }
        }
      } else if (_lastExplicitSubtitleLanguage != null) {
        final matchedIdx = _matchStreamIndexByLanguage(
          resolution.mediaStreams,
          _lastExplicitSubtitleLanguage,
          'Subtitle',
        );
        if (matchedIdx != null && _subtitleStreamIndex != matchedIdx) {
          _subtitleStreamIndex = matchedIdx;
          if (resolution.playMethod == StreamPlayMethod.transcode) {
            needsReResolve = true;
          }
        }
      }
    }

    if (needsReResolve && !_reResolvingForTrackMatch) {
      _reResolvingForTrackMatch = true;
      try {
        await _playCurrentItem(
          startPosition: startPosition,
          enableDirectPlay: enableDirectPlay,
          enableDirectStream: enableDirectStream,
          enableTranscoding: enableTranscoding,
          allowStartupRecovery: allowStartupRecovery,
          autoPlay: autoPlay,
          reuseLiveStreamOf: resolution,
        );
        return;
      } finally {
        _reResolvingForTrackMatch = false;
      }
    }

    _currentResolution = resolution;
    _streamsOutdatedItemId = null;
    _lastPlaybackItem = item;
    _lastPlaybackResolution = resolution;
    _mediaSourceId = resolution.mediaSourceId;
    _itemKnownDuration = _resolvedItemDuration(item, resolution.mediaSourceId);

    if (_audioStreamIndex != null && _audioSelectionExplicit) {
      final audioStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Audio').toList();
      final stream = audioStreams.firstWhere(
        (s) => s['Index'] == _audioStreamIndex,
        orElse: () => const <String, dynamic>{},
      );
      if (stream.isNotEmpty) {
        _lastExplicitAudioLanguage = _extractLanguage(stream);
        _lastExplicitAudioIndex = _audioStreamIndex;
        _lastExplicitAudioTitle = _extractTrackTitle(stream);
      }
    }

    if (_subtitleStreamIndex != null && _subtitleSelectionExplicit) {
      if (_subtitleStreamIndex == -1) {
        _lastExplicitSubtitleEnabled = false;
        _lastExplicitSubtitleLanguage = null;
      } else {
        _lastExplicitSubtitleEnabled = true;
        final subtitleStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Subtitle').toList();
        final stream = subtitleStreams.firstWhere(
          (s) => s['Index'] == _subtitleStreamIndex,
          orElse: () => const <String, dynamic>{},
        );
        if (stream.isNotEmpty) {
          _lastExplicitSubtitleLanguage = _extractLanguage(stream);
        }
      }
    }

    if (_audioStreamIndex == null) {
      // Keep the server-selected audio index for later re-resolves.
      // If it is missing, fall back to the file's default audio track.
      _audioStreamIndex = resolution.selectedAudioStreamIndex;
      if (_audioStreamIndex == null) {
        final audioStreams =
            resolution.mediaStreams.where((s) => s['Type'] == 'Audio').toList();
        if (audioStreams.isNotEmpty) {
          final defaultAudio = audioStreams.firstWhere(
            (s) => s['IsDefault'] == true,
            orElse: () => audioStreams.first,
          );
          _audioStreamIndex = defaultAudio['Index'] as int?;
        }
      }
    }

    if (_subtitleStreamIndex == null) {
      // Keep the server-selected subtitle index for later re-resolves.
      // If it is missing, fall back to the file's default subtitle track.
      _subtitleStreamIndex = resolution.selectedSubtitleStreamIndex;
      if (_subtitleStreamIndex == null) {
        // Only from the subtitles the app offers (its language setting,
        // MediaStreamResolver.subtitleStreamFilter): a file's default
        // subtitle in another language is not turned on by default.
        final subtitleStreams = resolution.mediaStreams
            .where((s) =>
                s['Type'] == 'Subtitle' &&
                MediaStreamResolver.subtitleStreamOffered(s))
            .toList();
        if (subtitleStreams.isNotEmpty) {
          final defaultSubtitle = subtitleStreams.firstWhere(
            (s) => s['IsDefault'] == true,
            orElse: () => subtitleStreams.first,
          );
          _subtitleStreamIndex = defaultSubtitle['Index'] as int?;
        }
      }
    }

    final playbackDecisionLogger = _playbackDecisionLogger;
    if (playbackDecisionLogger != null && _backend != null) {
      try {
        playbackDecisionLogger(
          PlaybackDecisionContext(
            mediaItem: item,
            resolution: resolution,
            backend: _backend!,
            deviceProfile: Map<String, dynamic>.from(profile),
            maxStreamingBitrate: maxBitrate,
            audioStreamIndex: _audioStreamIndex,
            subtitleStreamIndex: _subtitleStreamIndex,
          ),
        );
      } catch (_) {}
    }

    if (_itemKnownDuration > Duration.zero) {
      state.setDuration(_itemKnownDuration);
    }

    _playbackStartTime = clock.now();
    _unsupportedAudioRecoveryInFlight = false;
    _suppressNextGenericBackendError = false;
    _waitingForMedia = true;
    bool mediaReady = false;
    Object? startupError;
    StackTrace? startupStackTrace;
    final useNativeStart = startTicks != null;
    try {
      final backendMediaPayload = _buildBackendMediaPayload(
        url: _activeQualityCap != null &&
                resolution.playMethod == StreamPlayMethod.transcode &&
                !resolution.liveLadder
            ? withQualityCap(
                resolution.streamUrl,
                _activeQualityCap!,
                forceEncode: resolution.startsLive,
              )
            : resolution.streamUrl,
        mediaStreams: resolution.mediaStreams,
        audioStreamIndex: _audioStreamIndex,
        subtitleStreamIndex: _subtitleStreamIndex,
        container: resolution.container,
        videoRangeType: resolution.videoRangeType,
        mediaType: resolution.mediaType,
        headers: resolution.requestHeaders,
        normalizationGainDb: resolution.normalizationGainDb,
        hybridAudioUrl: resolution.hybridAudioUrl,
        // A live stream, or a recording still being written that is played
        // as one (StreamResolutionResult.isGrowingRecording).
        isLive: resolution.startsLive,
        autoPlay: autoPlay,
      );
      if (resolution.startsLive) {
        _mergeLivePayloadExtras(backendMediaPayload, item);
        // Away (round 12, DIAG-PHONE-CELLULAR 4.4 and the owner's "a minute out of
        // sync"): the weak-link hold, 9 s behind live to start, 30 s of
        // buffer, 15 s further back per stall up to 60 s, never pulled back
        // to the edge ([awayLiveHold]; the engine's native remote-HLS path).
        if (_activeQualityCap?.away ?? false) {
          for (final e in awayLiveHold.entries) {
            backendMediaPayload.putIfAbsent(e.key, () => e.value);
          }
        }
      }
      await _arbiter?.acquire(AudioProducer.mainPlayback);
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      await _backend!.play(
        backendMediaPayload,
        startPosition: useNativeStart ? startPosition : Duration.zero,
      );
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      await _syncBackendRepeatModeIfSupported();
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      if (_backend!.requiresStartupMediaReadyCheck) {
        _setBringupState(
          PlaybackBringupState(
            phase: PlaybackBringupPhase.waitingForReady,
            sessionToken: sessionToken,
            itemId: itemId,
            backend: _traceBackendName(_backend),
            playMethod: resolution.playMethod.name,
          ),
        );
        mediaReady = await _waitForMediaReady(
          isTranscode: resolution.playMethod == StreamPlayMethod.transcode,
          timeout: _onlineStartupReadyTimeout,
          extendWhileLoadingTo:
              resolution.startsLive ? _liveStartupProgressTimeout : null,
        );
      } else {
        mediaReady = true;
      }
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
    } catch (e, st) {
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      startupError = e;
      startupStackTrace = st;
    } finally {
      _waitingForMedia = false;
    }

    if (sessionToken != _playbackSessionToken) {
      _cleanupPreemptedSession(item, resolution, startPosition);
      return;
    }

    if (!mediaReady) {
      final backend = _backend!;
      if (backend.position > Duration.zero ||
          backend.buffer > Duration.zero ||
          backend.isPlaying) {
        mediaReady = true;
      }
    }

    if (!mediaReady) {
      _currentResolution = null;
      // The failed start never reported a start, so no stop will name it.
      _lastPlaybackItem = null;
      _lastPlaybackResolution = null;
      // Whatever ends this block gives the failed start's stream back,
      // unless the recovery below took it over.
      var handedDown = false;
      try {
        try {
          await _backend!.stop();
        } catch (_) {}

        if (_isPreroll(item)) {
          await next();
          return;
        }

        // A live quality ladder that never showed a picture: the app is told
        // first, so the retry below takes the usual path.
        _tellLiveLadderLost(resolution, LiveLadderLoss.startFailed);

        if (allowStartupRecovery) {
          // A transcode retry asks the server, which abandons a local file.
          final forceTranscodeFallback =
              enableTranscoding &&
              !resolution.isLocalMedia &&
              resolution.playMethod != StreamPlayMethod.transcode;
          if (forceTranscodeFallback) {
            var decision = PlaybackStartupRecoveryDecision.retryWithTranscode;
            final decider = _startupRecoveryDecider;
            if (decider != null) {
              try {
                decision = await decider(
                  PlaybackStartupFailureContext(
                    resolution: resolution,
                    startPosition: startPosition,
                    error: startupError,
                    stackTrace: startupStackTrace,
                  ),
                );
              } catch (_) {}
            }

            if (decision == PlaybackStartupRecoveryDecision.abortPlayback) {
              _setBringupState(
                PlaybackBringupState(
                  phase: PlaybackBringupPhase.failed,
                  sessionToken: sessionToken,
                  itemId: itemId,
                  backend: _traceBackendName(_backend),
                  playMethod: resolution.playMethod.name,
                  error: 'startupRecoveryAborted',
                ),
              );
              throw const PlaybackStartupRecoveryAbortedException();
            }
          }

          handedDown = true;
          await _playCurrentItem(
            startPosition: startPosition,
            enableDirectPlay: forceTranscodeFallback ? false : enableDirectPlay,
            enableDirectStream: forceTranscodeFallback
                ? false
                : enableDirectStream,
            enableTranscoding: forceTranscodeFallback ? true : enableTranscoding,
            allowStartupRecovery: false,
            autoPlay: autoPlay,
            reuseLiveStreamOf: resolution,
          );
          return;
        }

        if (startupError != null && startupStackTrace != null) {
          _setBringupState(
            PlaybackBringupState(
              phase: PlaybackBringupPhase.failed,
              sessionToken: sessionToken,
              itemId: itemId,
              backend: _traceBackendName(_backend),
              playMethod: resolution.playMethod.name,
              error: startupError.runtimeType.toString(),
            ),
          );
          Error.throwWithStackTrace(startupError, startupStackTrace);
        }
        _setBringupState(
          PlaybackBringupState(
            phase: PlaybackBringupPhase.failed,
            sessionToken: sessionToken,
            itemId: itemId,
            backend: _traceBackendName(_backend),
            playMethod: resolution.playMethod.name,
            error: 'mediaNotReady',
          ),
        );
        return;
      } finally {
        if (!handedDown) {
          _cleanupPreemptedSession(item, resolution, startPosition);
        }
      }
    }

    if (useNativeStart && !_backend!.nativelyHandlesStartPosition) {
      _setBringupState(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.seekingResume,
          sessionToken: sessionToken,
          itemId: itemId,
          backend: _traceBackendName(_backend),
          playMethod: resolution.playMethod.name,
        ),
      );
      await _seekWhilePausedAndMaybeResume(
        startPosition,
        resumeAfterSeek: autoPlay,
        sessionToken: sessionToken,
      );
      // The confirm above takes seconds. A start made inside that window
      // owns the player now; its PlaybackStart, progress timer and ready
      // state must not be overwritten by this one (PB-4).
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
    }

    if (resolution.externalSubtitles.isNotEmpty) {
      _waitAndAddExternalSubtitles(sessionToken, resolution);
    } else {
      _externalSubsLoaded = Future.value();
    }

    if (resolution.playMethod == StreamPlayMethod.directPlay ||
        resolution.playMethod == StreamPlayMethod.directStream) {
      final hasRequestedTrackSelection =
          _audioStreamIndex != null ||
          (_subtitleStreamIndex != null && _subtitleStreamIndex != -1);

      if (hasRequestedTrackSelection) {
        _waitAndApplyTrackSelections(
          sessionToken,
          restorePosition: useNativeStart ? startPosition : null,
        );
      }
      if (_subtitleStreamIndex == -1) {
        _waitAndDisableSubtitles(sessionToken);
      }
    } else if (resolution.playMethod == StreamPlayMethod.transcode) {
      if (_subtitleStreamIndex != null && _subtitleStreamIndex != -1) {
        final isBurnedIn = _subtitleIsBurnedIntoVideo(_subtitleStreamIndex);
        if (isBurnedIn) {
          _waitAndDisableSubtitles(sessionToken, force: true);
        } else if (_subtitleRendererModeForStream(_subtitleStreamIndex!) ==
            SubtitleRendererMode.assOverlay) {
          _waitAndApplyTrackSelections(
            sessionToken,
            restorePosition: useNativeStart ? startPosition : null,
          );
        } else {
          _waitAndApplyExternalSubtitle(sessionToken, resolution);
        }
      } else if (_subtitleStreamIndex == -1) {
        _waitAndDisableSubtitles(sessionToken);
      }
    }

    _startReportedResolution = resolution;
    // Marked BEFORE the start report: the stop (and a pending stop kept for
    // the next launch) must already know this session lets its stream go,
    // or one of them closes it a second time.
    final letGoAtStart = resolution.closesLiveStreamAtStart;
    if (letGoAtStart) resolution.markLiveStreamLetGoAtStart();
    // A start report the server never got is not the picture's failure and
    // must not surface as an unhandled error.
    unawaited(
      _service
              ?.onPlaybackStart(
                item,
                resolution,
                positionTicks: startTicks,
                audioStreamIndex: _audioStreamIndex,
                subtitleStreamIndex: _subtitleIndexForReports,
              )
              .catchError((_) {}) ??
          Future<void>.value(),
    );

    // Live TV played directly from an UPSTREAM URL no longer needs the
    // server's live-stream session; close it so only the client's connection
    // remains (providers often cap connections). Only then: direct play of
    // the server's own `/LiveTv/LiveStreamFiles/` remux reads that very
    // stream, and closing it ended the viewer's picture (or, with a second
    // viewer on the channel, took theirs). See
    // [StreamResolutionResult.closesLiveStreamAtStart]. The stop then sends
    // no second close ([StreamResolutionResult.liveStreamLetGoAtStart]).
    if (letGoAtStart) {
      // The raw service's close may throw now (audit A-1: the lease owes a
      // failed close instead of forgetting it). The app's registered service
      // routes this through the lease, which never throws; the guard is for
      // a bare service, where the close is best effort.
      final closeFuture = _service?.closeLiveStream(resolution.liveStreamId!);
      if (closeFuture != null) unawaited(closeFuture.catchError((_) {}));
    }

    _startProgressTimer();
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.ready,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(_backend),
        playMethod: resolution.playMethod.name,
      ),
    );
  }

  void _startProgressTimer() {
    _stopProgressTimer();
    final item = queueService.currentItem;
    final resolution = _currentResolution;
    if (item == null || resolution == null) return;

    var generation = _progressGeneration;
    if (generation == null ||
        generation.ended ||
        !identical(generation.item, item) ||
        !identical(generation.resolution, resolution)) {
      if (generation != null && !generation.ended) {
        _retireProgressGeneration(generation, currentPlaybackPosition);
        unawaited(_issuePlaybackStop(generation));
      }
      generation = _ProgressGeneration(
        item: item,
        resolution: resolution,
        service: _service,
      );
      _progressGeneration = generation;
    }

    final activeGeneration = generation;
    _progressTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (activeGeneration.ended ||
          !identical(_progressGeneration, activeGeneration)) {
        return;
      }
      Future<void>? progress;
      try {
        final frozen = _reportingFrozenAt;
        progress = activeGeneration.service?.onPlaybackProgress(
          activeGeneration.item,
          activeGeneration.resolution,
          frozen ?? state.position,
          // Frozen: something else (Calm) is being watched in its place.
          isPaused: frozen == null && !state.isPlaying,
          audioStreamIndex: _audioStreamIndex,
          subtitleStreamIndex: _subtitleIndexForReports,
        );
      } catch (_) {
        return;
      }
      if (progress == null) return;
      unawaited(
        progress.then<void>(
          (_) => _progressSettled(activeGeneration),
          onError: (Object _, StackTrace _) =>
              _progressSettled(activeGeneration),
        ),
      );
    });
  }

  void _progressSettled(_ProgressGeneration generation) {
    if (generation.ended) {
      // The request may have reached the server after the original stop. A
      // second stop, scoped to this generation's old PlaySessionId, ensures
      // that no late progress report can be the server's final state.
      unawaited(_issuePlaybackStop(generation));
    }
  }

  void _retireProgressGeneration(
    _ProgressGeneration generation,
    Duration position,
  ) {
    generation
      ..ended = true
      ..stopPosition = position;
    if (identical(_progressGeneration, generation)) {
      _progressGeneration = null;
    }
  }

  /// Sends the session's Stopped. Never throws; the future is the report's
  /// completion, for a caller that must wait for the server to have it.
  Future<void> _issuePlaybackStop(_ProgressGeneration generation) {
    final service = generation.service;
    if (service == null) return Future<void>.value();
    if (generation.handedOff) {
      if (service is! HandOffStopReporter) return Future<void>.value();
      try {
        return (service as HandOffStopReporter)
            .onPlaybackHandedOff(
              generation.item,
              generation.resolution,
              generation.stopPosition,
            )
            .catchError((_) {});
      } catch (_) {
        return Future<void>.value();
      }
    }
    try {
      return service
          .onPlaybackStop(
            generation.item,
            generation.resolution,
            generation.stopPosition,
          )
          .catchError((_) {});
    } catch (_) {
      return Future<void>.value();
    }
  }

  void _stopProgressTimer() {
    _progressTimer?.cancel();
    _progressTimer = null;
  }

  Future<void> resume() async {
    if (await _maybeIntercept(TransportAction.resume)) return;
    await _backend?.resume();
  }

  Future<void> pause() async {
    if (await _maybeIntercept(TransportAction.pause)) return;
    await _backend?.pause();
  }

  Future<bool> _waitForMediaReady({
    bool isTranscode = false,
    Duration timeout = _defaultMediaReadyTimeout,
    Duration? extendWhileLoadingTo,
  }) async {
    bool isReady() {
      if (_backend!.duration > Duration.zero) return true;

      if (_backend!.position > Duration.zero) return true;
      if (_backend!.buffer > Duration.zero) return true;
      if (_backend!.isPlaying) return true;

      if (isTranscode && !_backend!.isBuffering) return true;
      return false;
    }

    if (isReady()) {
      return true;
    }

    final attempts =
        timeout.inMilliseconds ~/ _mediaReadyPollInterval.inMilliseconds;
    for (var i = 0; i < attempts; i++) {
      await Future.delayed(_mediaReadyPollInterval);
      if (isReady()) {
        return true;
      }
    }
    // Still loading (buffering, no error): a slow start, not a dead one.
    final extendTo = extendWhileLoadingTo;
    if (extendTo != null && extendTo > timeout) {
      final more = (extendTo - timeout).inMilliseconds ~/
          _mediaReadyPollInterval.inMilliseconds;
      for (var i = 0; i < more; i++) {
        if (!_backend!.isBuffering) return false;
        await Future.delayed(_mediaReadyPollInterval);
        if (isReady()) return true;
      }
    }
    return false;
  }

  /// [sessionToken], when given, is the start this seek belongs to. Once the
  /// manager's token has moved on the player is someone else's and nothing
  /// here may seek or resume it.
  Future<void> _seekWhilePausedAndMaybeResume(
    Duration position, {
    bool resumeAfterSeek = true,
    int? sessionToken,
  }) async {
    bool preempted() =>
        sessionToken != null && sessionToken != _playbackSessionToken;

    for (var attempt = 0; attempt < 3; attempt++) {
      if (preempted()) return;
      await _backend!.seekTo(position);
      if (await confirmSeekHeld(position, () => _backend!.position)) {
        break;
      }
      if (preempted()) return;
      // A dropped seek falls back to the start of the file. Anywhere else
      // means something moved playback on purpose, so leave it alone.
      if (_backend!.position > seekConfirmTolerance) {
        break;
      }
    }

    if (preempted()) return;
    if (resumeAfterSeek) {
      await _backend!.resume();
    }
  }

  Future<void> stop({bool userInitiated = true}) async {
    if (userInitiated && await _maybeIntercept(TransportAction.stop)) return;
    await _stopAndReportCurrent();
  }

  /// Ends the current playback AND gives the server back what it was holding,
  /// then completes. Use it before starting something else that competes for the
  /// same scarce server-side resource.
  ///
  /// Plain [stop] deliberately leaves the transcode alone, which is right when
  /// the thing being stopped is a file: the server reaps it and nothing else was
  /// waiting on it. Live TV is not that. A transcode of a live channel pins the
  /// TUNER behind it, and a tuner is a physical device with a fixed count, so
  /// the outgoing channel must let go before the incoming one asks. Measured on
  /// a 4-tuner HDHomeRun on 2026-09-12: changing channel while the outgoing
  /// stream still had consumers left the device at its limit and it answered
  /// the next tune with a zero-length HTTP 503, which Jellyfin surfaces as
  /// "Zero bytes copied from stream SharedHttpStream" and then
  /// "Unable to find host to play channel".
  ///
  /// Awaiting this is the point. Fire-and-forget reintroduces the same race.
  Future<void> stopAndReleaseServerResources() async {
    await _stopAndReportCurrent(releaseServerResources: true);
  }

  /// Makes [item] current on a picture that is already playing it on
  /// another engine of this device ([picture]: a grid picture, or the small
  /// picture of "Two pictures"), from [resolution], the stream that picture
  /// reads. Nothing is resolved, opened or loaded: the backend takes the
  /// running engine ([RunningPictureAdopter.adoptRunning]) and this session
  /// starts on it, reported to the server from [position] (start, then
  /// progress) as a start through [playItems] is.
  ///
  /// the owner 2026-11-14: "Can we have it stay connected to move and resize the
  /// pictures around smoothly without noticeable drop out and reconnect".
  ///
  /// The session that was playing is stopped and reported first, its
  /// server resources given back as [stopAndReleaseServerResources] does,
  /// while its engine still draws (the hand-over stops it). False when the backend
  /// cannot adopt (not a [RunningPictureAdopter], or it answered false);
  /// then the engine that was playing has been stopped as that release
  /// would stop it, nothing is current, and the caller opens [item] the
  /// usual way. The stream behind [resolution] stays the caller's to let go
  /// on a false; on true it is this session's, let go by its stop report as
  /// any live start's is.
  Future<bool> adoptRunningPicture(
    dynamic item, {
    required StreamResolutionResult resolution,
    required RunningPicture picture,
    Duration position = Duration.zero,
  }) async {
    final backend = _backend;
    if (backend == null ||
        backend is! RunningPictureAdopter ||
        _isOfflinePlayback) {
      return false;
    }
    final adopter = backend as RunningPictureAdopter;
    _clearPendingItemOverrides();
    _vetoedAudioCodecs.clear();
    _lastExplicitAudioLanguage = null;
    _lastExplicitAudioIndex = null;
    _lastExplicitAudioTitle = null;
    _lastExplicitSubtitleLanguage = null;
    _lastExplicitSubtitleEnabled = null;
    _isAutoNexting = false;
    _isManualNexting = false;
    suppressAutoNext = false;
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.stoppingPrevious,
        itemId: _traceItemId(item),
        backend: _traceBackendName(backend),
      ),
    );
    await _stopAndReportCurrent(
      releaseServerResources: true,
      stopBackend: false,
    );
    _resetBackendSelectionLock();
    _forceTranscodeForQueue = false;
    _audioStreamIndex = resolution.selectedAudioStreamIndex;
    _subtitleStreamIndex = resolution.selectedSubtitleStreamIndex;
    _subtitleShownWithoutChoice = false;
    _audioSelectionExplicit = false;
    _subtitleSelectionExplicit = false;
    _mediaSourceId = resolution.mediaSourceId;
    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    _lastKnownPosition = position;
    _stoppedForBackground = null;
    final sessionToken = ++_playbackSessionToken;
    final itemId = _traceItemId(item);
    _lastItemId = itemId;
    _lastPlayedItem = item;
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.resolving,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(backend),
      ),
    );
    final payload = _buildBackendMediaPayload(
      url: resolution.streamUrl,
      mediaStreams: resolution.mediaStreams,
      audioStreamIndex: _audioStreamIndex,
      subtitleStreamIndex: _subtitleStreamIndex,
      container: resolution.container,
      videoRangeType: resolution.videoRangeType,
      mediaType: resolution.mediaType,
      headers: resolution.requestHeaders,
      normalizationGainDb: resolution.normalizationGainDb,
      hybridAudioUrl: resolution.hybridAudioUrl,
      isLive: resolution.startsLive,
    );
    if (resolution.startsLive) _mergeLivePayloadExtras(payload, item);
    var adopted = false;
    try {
      await _arbiter?.acquire(AudioProducer.mainPlayback);
      if (sessionToken == _playbackSessionToken) {
        adopted = (await adopter.adoptRunning(payload, picture: picture)).adopted;
      }
    } catch (_) {
      adopted = false;
    }
    if (!adopted || sessionToken != _playbackSessionToken) {
      // The engine that was playing stops as the release would have
      // stopped it; the caller opens the item the usual way.
      if (sessionToken == _playbackSessionToken) {
        try {
          await backend.stop();
        } catch (_) {}
        queueService.clear();
        state.reset();
        _setBringupState(const PlaybackBringupState.idle());
      }
      return false;
    }
    _beginAdoptedSession(
      item,
      resolution,
      position: position,
      sessionToken: sessionToken,
      backend: backend,
    );
    _noteAdopted(RunningPictureAdoption(
      item: item,
      resolution: resolution,
      picture: picture,
    ));
    return true;
  }

  /// The two-pictures swap and the big picture kept for "Back to N
  /// pictures" (the owner 2026-11-14, "stay connected"): [picture]'s running
  /// engine becomes the current session's, as [adoptRunningPicture] makes
  /// it, and the engine that was playing goes on RUNNING in [handBackTo]
  /// with its stream, instead of being stopped and let go.
  ///
  /// The native hand-over is asked FIRST, before anything here changes: a
  /// refusal ([RunningExchange.adopted] false) leaves the session as it was,
  /// and the caller goes on the usual way. On a hand-over:
  ///  - handed back: the old session's stop names neither its live stream
  ///    nor its play session ([HandOffStopReporter]), so the server ends
  ///    neither; it is awaited (bounded) before the new start so it cannot
  ///    land after it. The old item, resolution and place are returned: the
  ///    caller's picture reports its own session for them and lets the
  ///    stream go, once.
  ///  - not handed back (the old engine had not drawn): the old session is
  ///    stopped and given back as [stopAndReleaseServerResources] does.
  /// Without a [HandOffStopReporter] service nothing is handed back: the
  /// hand-over is then [adoptRunningPicture]'s.
  Future<RunningExchange> exchangeRunningPicture(
    dynamic item, {
    required StreamResolutionResult resolution,
    required RunningPicture picture,
    required RunningPicture handBackTo,
    Duration position = Duration.zero,
  }) async {
    final backend = _backend;
    final service = _service;
    final oldItem = queueService.currentItem;
    final oldResolution = _currentResolution;
    if (backend == null ||
        backend is! RunningPictureAdopter ||
        _isOfflinePlayback ||
        _stopInFlight != null ||
        service is! HandOffStopReporter ||
        !(service as HandOffStopReporter).handsOffStops ||
        oldItem == null ||
        oldResolution == null ||
        oldResolution.heldLiveStreamId == null) {
      final adopted = await adoptRunningPicture(
        item,
        resolution: resolution,
        picture: picture,
        position: position,
      );
      return RunningExchange(adopted: adopted);
    }
    final adopter = backend as RunningPictureAdopter;
    final payload = _buildBackendMediaPayload(
      url: resolution.streamUrl,
      mediaStreams: resolution.mediaStreams,
      audioStreamIndex: resolution.selectedAudioStreamIndex,
      subtitleStreamIndex: resolution.selectedSubtitleStreamIndex,
      container: resolution.container,
      videoRangeType: resolution.videoRangeType,
      mediaType: resolution.mediaType,
      headers: resolution.requestHeaders,
      normalizationGainDb: resolution.normalizationGainDb,
      hybridAudioUrl: resolution.hybridAudioUrl,
      isLive: resolution.startsLive,
    );
    if (resolution.startsLive) _mergeLivePayloadExtras(payload, item);
    final oldPosition = _reportingFrozenAt ?? currentPlaybackPosition;
    ({bool adopted, bool handedBack}) answer;
    try {
      answer = await adopter.adoptRunning(
        payload,
        picture: picture,
        handBackTo: handBackTo,
      );
    } catch (_) {
      answer = (adopted: false, handedBack: false);
    }
    if (!answer.adopted) return const RunningExchange(adopted: false);
    if (!answer.handedBack) {
      // The old engine was stopped natively: its session ends as a tune
      // ends it, the stream given back.
      await _stopAndReportCurrent(
        releaseServerResources: true,
        stopBackend: false,
      );
    } else {
      // The old session ends; its stream and conversion go on.
      _playbackSessionToken++;
      _placeSinceStop = false;
      _stopProgressTimer();
      final generation = _progressGeneration;
      Future<void> report;
      if (generation != null &&
          identical(generation.item, oldItem) &&
          identical(generation.resolution, oldResolution)) {
        generation.handedOff = true;
        _retireProgressGeneration(generation, oldPosition);
        report = _issuePlaybackStop(generation);
      } else {
        if (generation != null) {
          _retireProgressGeneration(generation, oldPosition);
          unawaited(_issuePlaybackStop(generation));
        }
        try {
          report = (service as HandOffStopReporter)
              .onPlaybackHandedOff(oldItem, oldResolution, oldPosition)
              .catchError((_) {});
        } catch (_) {
          report = Future<void>.value();
        }
      }
      _currentResolution = null;
      _lastPlaybackItem = null;
      _lastPlaybackResolution = null;
      _reportingFrozenAt = null;
      _playbackStartTime = null;
      _waitingForMedia = false;
      queueService.clear();
      state.reset();
      await report.timeout(serverReleaseTimeout, onTimeout: () {});
    }
    _clearPendingItemOverrides();
    _vetoedAudioCodecs.clear();
    _resetBackendSelectionLock();
    _forceTranscodeForQueue = false;
    _audioStreamIndex = resolution.selectedAudioStreamIndex;
    _subtitleStreamIndex = resolution.selectedSubtitleStreamIndex;
    _subtitleShownWithoutChoice = false;
    _audioSelectionExplicit = false;
    _subtitleSelectionExplicit = false;
    _mediaSourceId = resolution.mediaSourceId;
    _lastKnownPosition = position;
    _stoppedForBackground = null;
    final sessionToken = ++_playbackSessionToken;
    _lastItemId = _traceItemId(item);
    _lastPlayedItem = item;
    _beginAdoptedSession(
      item,
      resolution,
      position: position,
      sessionToken: sessionToken,
      backend: backend,
    );
    _noteAdopted(RunningPictureAdoption(
      item: item,
      resolution: resolution,
      picture: picture,
      handedBackResolution: answer.handedBack ? oldResolution : null,
      handBackTo: answer.handedBack ? handBackTo : null,
    ));
    if (!answer.handedBack) return const RunningExchange(adopted: true);
    return RunningExchange(
      adopted: true,
      handedBackItem: oldItem,
      handedBackResolution: oldResolution,
      handedBackPosition: oldPosition,
    );
  }

  /// The session on a picture just adopted: current, reported started, its
  /// progress running. Shared by [adoptRunningPicture] and
  /// [exchangeRunningPicture].
  void _beginAdoptedSession(
    dynamic item,
    StreamResolutionResult resolution, {
    required Duration position,
    required int sessionToken,
    required PlayerBackend backend,
  }) {
    final itemId = _traceItemId(item);
    queueService.setQueue([item]);
    _currentResolution = resolution;
    _streamsOutdatedItemId = null;
    _lastPlaybackItem = item;
    _lastPlaybackResolution = resolution;
    _itemKnownDuration = _resolvedItemDuration(item, resolution.mediaSourceId);
    _playbackStartTime = clock.now();
    _unsupportedAudioRecoveryInFlight = false;
    _suppressNextGenericBackendError = false;
    _waitingForMedia = false;
    _externalSubsLoaded = Future.value();
    _startReportedResolution = resolution;
    final positionTicks =
        position > Duration.zero ? position.inMicroseconds * 10 : null;
    // As a live start through [playItems]: a session played straight from
    // an upstream URL lets the server's copy go at once
    // ([StreamResolutionResult.closesLiveStreamAtStart]); marked before the
    // start report so the stop sends no second close.
    final letGoAtStart = resolution.closesLiveStreamAtStart &&
        !resolution.liveStreamLetGoAtStart;
    if (letGoAtStart) resolution.markLiveStreamLetGoAtStart();
    // A start report the server never got is not the picture's failure and
    // must not surface as an unhandled error.
    unawaited(
      _service
              ?.onPlaybackStart(
                item,
                resolution,
                positionTicks: positionTicks,
                audioStreamIndex: _audioStreamIndex,
                subtitleStreamIndex: _subtitleIndexForReports,
              )
              .catchError((_) {}) ??
          Future<void>.value(),
    );
    if (letGoAtStart) {
      final closeFuture = _service?.closeLiveStream(resolution.liveStreamId!);
      if (closeFuture != null) unawaited(closeFuture.catchError((_) {}));
    }
    _startProgressTimer();
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.ready,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(backend),
        playMethod: resolution.playMethod.name,
      ),
    );
  }

  /// The programme a host is holding paused behind a panel, whose stop must
  /// give the server back what it holds whoever asks for that stop.
  dynamic _releaseWhenStopped;

  /// Marks [item] (the current queue item, as a host holds it) so that the
  /// stop which ends it also releases its server resources, as
  /// [stopAndReleaseServerResources] does, whoever asks for that stop. Null
  /// clears the mark.
  ///
  /// Why. A live host that opens a top-menu screen as a panel over its paused
  /// channel keeps the channel, and the tuner behind it, while the viewer
  /// browses (.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md). When the
  /// viewer then chooses something to play inside the panel, the stop comes
  /// from [playItems] on its way to the new item, and a plain stop leaves the
  /// transcode, and with it the tuner, for the server to reap. The host
  /// cannot release it itself: by the time it hears of the new item, a
  /// release from it would end the new one. So the mark travels with the
  /// item and the one stop that ends it does both.
  ///
  /// Synchronous and forgetting: the mark is cleared by the stop it fires
  /// on, and by the host when the panel closes.
  void releaseServerResourcesWhenStopped(dynamic item) {
    _releaseWhenStopped = item;
  }

  /// Ends the server/backend ownership of a backgrounded video while keeping
  /// the expected queued item available for a fresh resolution on return.
  Future<bool> stopForBackground(dynamic expectedItem) async {
    if (_stopInFlight != null ||
        !identical(queueService.currentItem, expectedItem)) {
      return false;
    }
    return _stopAndReportCurrent(
      skipQueueChange: true,
      expectedItem: expectedItem,
      releaseServerResources: true,
    );
  }

  /// Tells the server the current session stopped, because the app is
  /// leaving the screen, and waits for the answer. Player and queue are left
  /// exactly as they are: this is a report, not a teardown.
  ///
  /// Why. tvOS suspends a backgrounded app within seconds, and a suspended or
  /// later killed process sends nothing. Without this the server holds the
  /// session "playing" until its idle sweep, five to ten minutes on, and any
  /// live stream behind it stays open (measured 2026-09-24). The native scene
  /// delegate asks for this inside a background task when the scene goes to
  /// the background; see `PlaybackBackgroundStop`.
  ///
  /// The stop goes out through the session's own progress generation, so a
  /// progress report still in flight is answered by the usual second stop.
  /// A live stream the session holds is let go with it (the Stopped names it,
  /// or one close follows), and [resumeReportingAfterBackground] does not
  /// pick that session up again: the stream is gone and the host's re-tune
  /// starts a new one.
  ///
  /// Returns false, having sent nothing, when no session is reporting.
  Future<bool> reportStopForBackground() async {
    if (_stopInFlight != null) return false;
    final generation = _progressGeneration;
    if (generation == null || generation.ended) return false;
    if (!identical(generation.item, queueService.currentItem)) return false;
    final service = generation.service;
    if (service == null) return false;
    _stopProgressTimer();
    _retireProgressGeneration(generation, currentPlaybackPosition);
    _stoppedForBackground = generation;
    try {
      await service.onPlaybackStop(
        generation.item,
        generation.resolution,
        generation.stopPosition,
      );
      return true;
    } catch (_) {
      // Not answered. The pending stop kept by the service carries it to the
      // next launch.
      return false;
    }
  }

  /// The app is back on screen after [reportStopForBackground]. When the same
  /// session is still loaded, and it held no live stream that the stop let
  /// go, the server is told it started again at the current position and
  /// progress reporting resumes. Returns whether it did.
  Future<bool> resumeReportingAfterBackground() async {
    final stopped = _stoppedForBackground;
    if (stopped == null) return false;
    if (_stopInFlight != null) return false;
    final item = queueService.currentItem;
    final resolution = _currentResolution;
    if (!identical(item, stopped.item) ||
        !identical(resolution, stopped.resolution) ||
        _progressGeneration != null) {
      return false;
    }
    // A live quality ladder too: its stop told the server's away service the
    // viewer left, and the last viewer's stop ends the channel at once.
    // And a channel read straight from the house (Ship Watch in the
    // device's palette): it holds no server stream to close, but it is live
    // television, and what the player held while the app was away is
    // minutes behind the house's real-time encoder, if the connection
    // survived the suspension at all. It is tuned afresh at the live edge,
    // as a ladder is (review of e0722b19e, 2026-12-03).
    if (stopped.resolution.heldLiveStreamId != null ||
        stopped.resolution.liveLadder ||
        stopped.resolution.houseLiveStream) {
      // The stream is gone with the stop; nothing here can bring it back.
      // The live host listens for this and re-tunes (audit 2026-10-11, A-3):
      // until it did, a viewer back from the Home screen pressed Play into
      // a dead URL and waited for the signal-lost card.
      if (!_liveStreamLetGoInBackground.isClosed) {
        _liveStreamLetGoInBackground.add(null);
      }
      return false;
    }
    _stoppedForBackground = null;
    final position = currentPlaybackPosition;
    try {
      unawaited(
        _service
                ?.onPlaybackStart(
                  item,
                  stopped.resolution,
                  positionTicks: position > Duration.zero
                      ? position.inMicroseconds * 10
                      : null,
                  audioStreamIndex: _audioStreamIndex,
                  subtitleStreamIndex: _subtitleIndexForReports,
                )
                .catchError((_) {}) ??
            Future<void>.value(),
      );
    } catch (_) {}
    _startProgressTimer();
    return true;
  }

  Future<void> seekTo(Duration position) async {
    if (await _maybeIntercept(TransportAction.seek, position: position)) return;
    _lastKnownPosition = position;
    await _backend?.seekTo(position);
  }

  /// True while the player is showing something that is not the current
  /// item, so nothing it reports may be believed about that item.
  bool get isReportingFrozen => _reportingFrozenAt != null;

  /// Stops this manager believing anything the player says about position,
  /// length or completion, and holds the current item at [position].
  ///
  /// THIS IS WHAT KEEPS CONTINUE WATCHING HONEST. There is one decoder on
  /// Apple TV, so playing a second video at all means re-pointing the same
  /// engine at it (see `lib/playback/calm_interlude.dart`). Everything this
  /// manager reports to the server is keyed on `queueService.currentItem`
  /// and fed from the player's own streams, so without this the five second
  /// progress tick would post the SECOND video's position against the FIRST
  /// video's id: a recording the viewer is forty minutes into would come
  /// back in Continue Watching at ninety seconds, and nobody would ever work
  /// out why. A completion would be worse still, because `_onTrackCompleted`
  /// would take it for the end of the programme and advance the queue.
  ///
  /// While frozen: progress is still posted every five seconds, at
  /// [position] and as playing (2026-11-21; before, the timer stopped and
  /// Jellyfin's idle sweep ended the session during a long Calm); the
  /// position, length and completion streams are ignored; and
  /// [currentPlaybackPosition] stays at [position], which is where the
  /// viewer actually is. A stop issued during a freeze -- leaving the
  /// screen, backgrounding the app, the process being killed -- therefore
  /// reports [position] and leaves the resume point exactly where it should
  /// be.
  ///
  /// Play and buffering are deliberately NOT frozen: the second video really
  /// is playing, and the screensaver and the wake lock hang off that.
  ///
  /// Idempotent. A second freeze does not move the held position.
  void freezeReporting(Duration position) {
    if (_reportingFrozenAt != null) return;
    _reportingFrozenAt = position;
    _lastKnownPosition = position;
    state.setPosition(position);
    // 2026-11-21 (CALM! over live TV, the A19): the reports go on while Calm
    // plays, at the frozen place and as playing. With none for five minutes
    // Jellyfin's own idle sweep reported the channel stopped while the viewer
    // watched Calm, and the house's idle checks then counted the television
    // as free. The place stays frozen, so Continue Watching and the resume
    // point still never hear the clip.
  }

  /// Lets the manager believe the player again, with the current item held
  /// at [position] until the player's own next tick.
  ///
  /// Reporting restarts on a fresh five second timer rather than firing at
  /// once, which is the margin the player has to finish getting back to
  /// [position] before anything it says is posted anywhere.
  void unfreezeReporting(Duration position) {
    if (_reportingFrozenAt == null) return;
    _reportingFrozenAt = null;
    _lastKnownPosition = position;
    state.setPosition(position);
    if (_currentResolution != null) _startProgressTimer();
  }

  /// A seek the player performed on its own, from a control the manager does
  /// not own (the native tvOS transport). The player has already moved, so
  /// only the interceptor sees it: whoever is coordinating playback, if
  /// anyone, gets the same notice a [seekTo] would have given.
  Future<void> notifyExternalSeek(Duration position) async {
    _lastKnownPosition = position;
    await _maybeIntercept(TransportAction.seek, position: position);
  }

  Future<void> setPlaybackSpeed(double speed) async {
    await _backend?.setPlaybackSpeed(speed);
    state.setPlaybackSpeed(speed);
  }

  Future<void> next() async {
    if (await _maybeIntercept(TransportAction.next)) return;
    if (_isManualNexting || _isAutoNexting) return;
    _isManualNexting = true;
    _mediaSourceId = null;
    try {
      await _stopAndReportCurrent(skipQueueChange: true);
      _resetBackendSelectionLock();
      final hadNext = queueService.next();
      if (hadNext) {
        await _playCurrentItem();
      }
    } finally {
      _isManualNexting = false;
    }
  }

  Future<void> previous() async {
    if (await _maybeIntercept(TransportAction.previous)) return;
    // A press this far in restarts the item, and so does one with nothing to
    // step back to.
    if (state.position.inSeconds > 3 || !queueService.hasPrevious) {
      await seekTo(Duration.zero);
      return;
    }
    _mediaSourceId = null;
    await _stopAndReportCurrent(skipQueueChange: true);
    _resetBackendSelectionLock();
    queueService.previous();
    await _playCurrentItem();
  }

  Future<void> playFromQueue(int index) async {
    _mediaSourceId = null;
    await _stopAndReportCurrent(skipQueueChange: true);
    _resetBackendSelectionLock();
    queueService.jumpTo(index);
    await _playCurrentItem();
  }

  void toggleRepeat() {
    queueService.toggleRepeat();
    state.setRepeatMode(queueService.repeatMode);
    unawaited(_syncBackendRepeatModeIfSupported());
  }

  Future<void> _syncBackendRepeatModeIfSupported() async {
    final dynamic backend = _backend;
    if (backend == null) return;
    try {
      await backend.setRepeatMode(queueService.repeatMode);
    } catch (_) {}
  }

  void toggleShuffle() {
    queueService.toggleShuffle();
    state.setShuffled(queueService.isShuffled);
  }

  /// Runs a track change with progress reporting paused, so a progress tick
  /// can't report the new selection against the old play session.
  Future<void> _withProgressPaused(Future<void> Function() action) async {
    _stopProgressTimer();
    try {
      await action();
    } finally {
      if (_progressTimer == null && _currentResolution != null) {
        _startProgressTimer();
      }
    }
  }

  Future<void> changeAudioTrack(
    int streamIndex, {
    bool userInitiated = true,
  }) => _withProgressPaused(() async {
    _audioStreamIndex = streamIndex;
    _audioSelectionExplicit = true;

    final currentItem = queueService.currentItem;
    if (currentItem != null) {
      final itemId = MediaStreamResolver.extractItemId(currentItem);
      onAudioTrackChanged?.call(itemId, streamIndex >= 0 ? streamIndex : null);
      if (userInitiated) onAudioTrackSelected?.call(itemId, streamIndex);
    }

    final streams = _currentMediaStreams;
    if (streams.isNotEmpty) {
      final selectedStream = streams.firstWhere(
        (s) => s['Type'] == 'Audio' && s['Index'] == streamIndex,
        orElse: () => const <String, dynamic>{},
      );
      if (selectedStream.isNotEmpty) {
        _lastExplicitAudioLanguage = _extractLanguage(selectedStream);
        _lastExplicitAudioIndex = streamIndex;
        _lastExplicitAudioTitle = _extractTrackTitle(selectedStream);
      }
    }

    if (_isOfflinePlayback) {
      final mpvId = _mpvTrackIdForStream(streamIndex, 'Audio');
      if (mpvId != null) {
        await _backend?.setAudioTrack(mpvId);
      } else {
        _waitAndApplyTrackSelections(_playbackSessionToken);
      }
    } else if (_currentResolution?.playMethod == StreamPlayMethod.directPlay &&
        (_backend?.supportsDirectPlayAudioSwitch ?? false)) {
      // Every embedded track is already in a direct-played stream, so a
      // re-resolve would tear the player down and rebuild it for a track it
      // already has. The next progress report carries the new index anyway.
      final ordinal = _mpvTrackIdForStream(streamIndex, 'Audio');
      if (ordinal != null) {
        await _backend?.setAudioTrack(ordinal);
      } else {
        await _reResolveAtCurrentPosition(why: 'audio track');
      }
    } else {
      await _reResolveAtCurrentPosition(why: 'audio track');
    }
  });

  static const _bitmapSubCodecs = {
    'pgs',
    'pgssub',
    'dvbsub',
    'dvdsub',
    'hdmv_pgs_subtitle',
    'dvd_subtitle',
    'dvb_subtitle',
    'xsub',
  };
  static const _assSubCodecs = {'ass', 'ssa'};

  bool _isSubtitleBitmap(int streamIndex) {
    final streams = _currentMediaStreams;
    if (streams.isEmpty) return false;
    final sub = streams
        .where((s) => s['Type'] == 'Subtitle')
        .firstWhere(
          (s) => s['Index'] == streamIndex,
          orElse: () => <String, dynamic>{},
        );
    final codec = ((sub['Codec'] as String?) ?? '').toLowerCase();
    return _bitmapSubCodecs.contains(codec);
  }

  /// Every way the picture can arrive with this subtitle already in it, so
  /// turning the track off in the player would leave it on screen. A bitmap
  /// subtitle the backend can't draw counts too, since asking for it is what
  /// made the server burn it in.
  bool _subtitleIsBurnedIntoVideo(int? streamIndex) =>
      (streamIndex != null &&
          streamIndex >= 0 &&
          _isSubtitleBitmap(streamIndex) &&
          !(_backend?.canRenderBitmapSubtitles ?? false)) ||
      _isSubtitleBurnedIn(streamIndex);

  /// Whether the server is painting [streamIndex] into the video itself.
  ///
  /// Not every server says so in the stream URL, so the delivery method the
  /// media source reports is asked as well. Missing it leaves the client
  /// drawing its own copy over the one already in the picture. Only a
  /// transcode can burn anything in, so that second answer is not worth
  /// reading on any other play method, where a stream can carry a delivery
  /// method describing what a transcode would have done.
  bool _isSubtitleBurnedIn(int? streamIndex) {
    if (streamIndex != null &&
        streamIndex >= 0 &&
        _currentResolution?.playMethod == StreamPlayMethod.transcode) {
      for (final s in _currentMediaStreams) {
        if (s['Type'] != 'Subtitle') continue;
        if (s['Index'] != streamIndex) continue;
        final method = (s['DeliveryMethod'] as String?)?.trim().toLowerCase();
        if (method == 'encode') return true;
        break;
      }
    }
    return _currentResolution?.streamUrl.toLowerCase().contains(
          'subtitlemethod=encode',
        ) ??
        false;
  }

  bool _isSubtitleExternal(int streamIndex) {
    final streams = _currentMediaStreams;
    if (streams.isEmpty) return false;
    for (final s in streams) {
      if (s['Type'] != 'Subtitle') continue;
      if (s['Index'] != streamIndex) continue;
      return s['IsExternal'] == true;
    }
    return false;
  }

  String? _subtitleCodecForStream(int streamIndex) {
    final streams = _currentMediaStreams;
    if (streams.isNotEmpty) {
      for (final stream in streams) {
        if (stream['Type'] != 'Subtitle') continue;
        if (stream['Index'] != streamIndex) continue;
        final codec = stream['Codec'] as String?;
        if (codec != null && codec.isNotEmpty) {
          return codec.toLowerCase();
        }
      }
    }

    final externals = _currentResolution?.externalSubtitles ?? const [];
    for (final sub in externals) {
      if (sub.streamIndex != streamIndex) continue;
      if (sub.codec.isNotEmpty) {
        return sub.codec.toLowerCase();
      }
    }

    return null;
  }

  String? _externalSubtitleUrlForStream(int streamIndex) {
    final externals = _currentResolution?.externalSubtitles ?? const [];
    for (final sub in externals) {
      if (sub.streamIndex != streamIndex) continue;
      if (sub.deliveryUrl.isNotEmpty) {
        return _ensureSubtitleApiKey(sub.deliveryUrl);
      }
    }

    final streams = _currentMediaStreams;
    for (final stream in streams) {
      if (stream['Type'] != 'Subtitle') continue;
      if (stream['Index'] != streamIndex) continue;

      final deliveryUrl = (stream['DeliveryUrl'] as String?)?.trim();
      if (deliveryUrl == null || deliveryUrl.isEmpty) {
        continue;
      }

      if (deliveryUrl.startsWith('http://') ||
          deliveryUrl.startsWith('https://')) {
        return deliveryUrl;
      }

      final streamUrl = _currentResolution?.streamUrl;
      if (streamUrl == null || streamUrl.isEmpty) {
        return deliveryUrl;
      }

      final baseUri = Uri.tryParse(streamUrl);
      if (baseUri == null) {
        return deliveryUrl;
      }

      return _ensureSubtitleApiKey(baseUri.resolve(deliveryUrl).toString());
    }

    return null;
  }

  String _ensureSubtitleApiKey(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return url;
    final hasApiKey = uri.queryParameters.keys.any(
      (k) => k.toLowerCase() == 'api_key',
    );
    if (hasApiKey) return url;
    final streamUrl = _currentResolution?.streamUrl;
    if (streamUrl == null || streamUrl.isEmpty) return url;
    final baseUri = Uri.tryParse(streamUrl);
    if (baseUri == null) return url;
    final tokenEntry = baseUri.queryParameters.entries.firstWhere(
      (entry) => entry.key.toLowerCase() == 'api_key',
      orElse: () => const MapEntry('', ''),
    );
    if (tokenEntry.key.isEmpty || tokenEntry.value.isEmpty) return url;
    final mergedParams = <String, String>{
      ...uri.queryParameters,
      tokenEntry.key: tokenEntry.value,
    };
    return uri.replace(queryParameters: mergedParams).toString();
  }

  SubtitleRendererMode _subtitleRendererModeForStream(int streamIndex) {
    final codec = _subtitleCodecForStream(streamIndex);
    if (codec != null && _assSubCodecs.contains(codec)) {
      return SubtitleRendererMode.assOverlay;
    }
    return SubtitleRendererMode.native;
  }

  Future<void> _applySubtitleRendererModeForStream(int streamIndex) async {
    final mode = _subtitleRendererModeForStream(streamIndex);
    if (_subtitleRendererMode == mode) {
      return;
    }
    await _backend?.setSubtitleRendererMode(mode);
    _subtitleRendererMode = mode;
  }

  Future<void> _resetSubtitleRendererMode() async {
    if (_subtitleRendererMode == SubtitleRendererMode.native) {
      return;
    }
    await _backend?.setSubtitleRendererMode(SubtitleRendererMode.native);
    _subtitleRendererMode = SubtitleRendererMode.native;
  }

  /// Pass `userInitiated: false` when reapplying the track already playing, so
  /// it isn't mistaken for the viewer choosing it.
  ///
  /// [refreshStreams] is for a subtitle added to the item after this session
  /// resolved, which the stream list this session carries has never seen.
  ///
  /// [remember] false shows the track without it being anybody's choice:
  /// nothing goes to the item's memory ([onSubtitleTrackChanged]), the
  /// series' ([onSubtitleTrackSelected]) or the next item's
  /// ([lastExplicitSubtitleEnabled], [lastExplicitSubtitleLanguage],
  /// [subtitleSelectionExplicit]). For subtitles a player screen puts up for
  /// a moment by itself (the Apple TV hosts after a skip back); they come
  /// down with [disableSubtitles] and the same flag.
  Future<void> changeSubtitleTrack(
    int streamIndex, {
    bool userInitiated = true,
    bool refreshStreams = false,
    bool remember = true,
  }) => _withProgressPaused(
    () => _changeSubtitleTrackInner(
      streamIndex,
      userInitiated: userInitiated,
      refreshStreams: refreshStreams,
      remember: remember,
    ),
  );

  Future<void> _changeSubtitleTrackInner(
    int streamIndex, {
    bool userInitiated = true,
    bool refreshStreams = false,
    bool remember = true,
  }) async {
    final previousSubtitleStreamIndex = _subtitleStreamIndex;
    final isBitmap = _isSubtitleBitmap(streamIndex);
    _noteSubtitleChange(previousSubtitleStreamIndex, remember: remember);
    _subtitleStreamIndex = streamIndex;

    final currentItem = queueService.currentItem;
    if (currentItem != null && remember) {
      final itemId = MediaStreamResolver.extractItemId(currentItem);
      onSubtitleTrackChanged?.call(itemId, streamIndex >= 0 ? streamIndex : null);
      if (userInitiated) onSubtitleTrackSelected?.call(itemId, streamIndex);
    }

    if (remember) {
      _subtitleSelectionExplicit = streamIndex >= 0;
      _lastExplicitSubtitleEnabled = streamIndex >= 0;
      if (streamIndex >= 0) {
        final streams = _currentMediaStreams;
        if (streams.isNotEmpty) {
          final selectedStream = streams.firstWhere(
            (s) => s['Type'] == 'Subtitle' && s['Index'] == streamIndex,
            orElse: () => const <String, dynamic>{},
          );
          if (selectedStream.isNotEmpty) {
            _lastExplicitSubtitleLanguage = _extractLanguage(selectedStream);
          }
        }
      } else {
        _lastExplicitSubtitleLanguage = null;
      }
    }

    await _applySubtitleRendererModeForStream(streamIndex);

    // Every branch below resolves the track through the stream list this
    // session was built from, so an index the server added since then finds
    // nothing and the selection quietly does nothing. Re-resolving rebuilds
    // the list first and carries the index into it.
    if (refreshStreams && !_isOfflinePlayback) {
      await _reResolveAtCurrentPosition(why: 'subtitle track');
      return;
    }

    if (!_isOfflinePlayback &&
        !(_backend?.supportsRuntimeTrackSelection ?? true)) {
      final canRenderBitmap = _backend?.canRenderBitmapSubtitles ?? false;
      await _reResolveAtCurrentPosition(
        forceTranscode: isBitmap && !canRenderBitmap,
        why: 'subtitle track',
      );
      return;
    }

    if (_currentResolution?.playMethod == StreamPlayMethod.directPlay ||
        _isOfflinePlayback) {
      final isExternal = _isSubtitleDeliveredExternally(streamIndex);
      if (isBitmap && !(_backend?.canRenderBitmapSubtitles ?? false)) {
        await _backend?.disableSubtitleTrack();
        if (!_isOfflinePlayback) {
          await _reResolveAtCurrentPosition(forceTranscode: true, why: 'subtitle track');
        }
        return;
      }
      if (isExternal) {
        _waitAndApplyTrackSelections(_playbackSessionToken);
        return;
      }
      final mpvId = _mpvTrackIdForStream(streamIndex, 'Subtitle');
      if (mpvId != null) {
        await _backend?.setSubtitleTrack(
          mpvId,
          isBitmapSubtitle: isBitmap,
          subtitleCodec: _subtitleCodecForStream(streamIndex),
          isExternalSubtitle: isExternal,
          externalSubtitleUrl: _externalSubtitleUrlForStream(streamIndex),
        );
      } else {
        _waitAndApplyTrackSelections(_playbackSessionToken);
      }
    } else if (_currentResolution?.playMethod == StreamPlayMethod.transcode ||
        _currentResolution?.playMethod == StreamPlayMethod.directStream) {
      final previousWasBurned = _subtitleIsBurnedIntoVideo(
        previousSubtitleStreamIndex,
      );
      if (previousWasBurned && !isBitmap) {
        await _backend?.disableSubtitleTrack();
        await _reResolveAtCurrentPosition(why: 'subtitle track');
        return;
      }
      if (isBitmap) {
        await _reResolveAtCurrentPosition(forceTranscode: true, why: 'subtitle track');
        return;
      }

      final shouldPreferRuntimeTrackSelection =
          _backend?.supportsRuntimeTrackSelection ?? false;
      if (shouldPreferRuntimeTrackSelection) {
        final mpvId = _mpvTrackIdForStream(streamIndex, 'Subtitle');
        if (mpvId != null) {
          await _backend?.setSubtitleTrack(
            mpvId,
            isBitmapSubtitle: isBitmap,
            subtitleCodec: _subtitleCodecForStream(streamIndex),
            isExternalSubtitle: _isSubtitleDeliveredExternally(streamIndex),
            externalSubtitleUrl: _externalSubtitleUrlForStream(streamIndex),
          );
          return;
        }
      }

      // Not selectable in the current stream (e.g. embedded sub the server
      // didn't re-deliver externally): restart with the sub burned in.
      await _reResolveAtCurrentPosition(forceTranscode: true, why: 'subtitle track');
    } else {
      await _reResolveAtCurrentPosition(why: 'subtitle track');
    }
  }

  /// [remember] false: see [changeSubtitleTrack]; nothing is remembered as
  /// the viewer turning subtitles off.
  Future<void> disableSubtitles({bool remember = true}) =>
      _withProgressPaused(() async {
    final previousWasBurned = _subtitleIsBurnedIntoVideo(_subtitleStreamIndex);
    _noteSubtitleChange(_subtitleStreamIndex, remember: remember);
    _subtitleStreamIndex = -1;
    if (remember) {
      _lastExplicitSubtitleEnabled = false;
      _lastExplicitSubtitleLanguage = null;
    }

    final currentItem = queueService.currentItem;
    if (currentItem != null && remember) {
      onSubtitleTrackSelected?.call(
        MediaStreamResolver.extractItemId(currentItem),
        -1,
      );
    }

    await _resetSubtitleRendererMode();
    if (previousWasBurned || (!_isOfflinePlayback &&
        !(_backend?.supportsRuntimeTrackSelection ?? true))) {
      await _reResolveAtCurrentPosition(why: 'subtitles off');
      return;
    }
    await _backend?.disableSubtitleTrack();
  });

  Future<void> changeBitrate(int? mbps) async {
    _maxBitrateOverrideMbps = mbps;
    await _reResolveAtCurrentPosition(
      forceTranscode: mbps != null,
      why: 'bitrate',
    );
  }

  /// Serializes re-resolves so rapid track switches can't tear down the same
  /// session twice or race two restarts.
  /// Counts a container or video failure toward [containerRecoveryAttempts]
  /// and returns which attempt this one is (1 for the first at a place).
  int _noteContainerRecovery(StreamResolutionResult? resolution) {
    final key = _lastItemId ?? resolution?.mediaSourceId ?? '';
    final positions = [
      _backend?.position ?? Duration.zero,
      state.position,
      _lastKnownPosition,
    ];
    final at = positions.reduce((a, b) => a > b ? a : b);
    final last = _containerRecoveryAt;
    final samePlace = key == _containerRecoveryKey &&
        last != null &&
        (at - last).abs() <= containerRecoveryForgetAfter;
    if (!samePlace) {
      _containerRecoveryKey = key;
      _containerRecoveries = 0;
    }
    _containerRecoveryAt = at;
    _containerRecoveries++;
    return _containerRecoveries;
  }

  Future<void> _reResolveAtCurrentPosition({
    bool forceTranscode = false,
    bool isErrorRecovery = false,
    bool? autoPlay,
    Duration stepPast = Duration.zero,
    String why = 'unnamed',
  }) {
    // Every re-resolve names its caller in the diagnostic log: a Stopped and
    // a Started in the server's log with nothing on the box to say why was
    // an hour of the A12's weather radio (2026-12-01).
    _holdLog('re-resolve at the current position ($why'
        '${forceTranscode ? ', transcode' : ''}'
        '${isErrorRecovery ? ', error recovery' : ''})');
    final previous = _reResolveQueue;

    final run = () async {
      if (previous != null) {
        try {
          await previous;
        } catch (_) {}
      }

      // [autoPlay] decides when given; otherwise an error recovery plays
      // and anything else follows the player as it is now.
      // A player that is buffering means to play: a step down of Automatic
      // comes exactly while a slow source holds the picture up, and a
      // restart that followed `isPlaying` then came up paused at 0:00 for
      // good (the owner 2026-11-14, BTN in the grid: "state paused at 0.00s"
      // after the restart, then ENDED and the card).
      final autoPlayAfterResolve = autoPlay ??
          (isErrorRecovery
              ? true
              : (_backend?.isPlaying ?? state.isPlaying) ||
                  (_backend?.isBuffering ?? state.isBuffering));

      await _reResolveNow(
        forceTranscode: forceTranscode,
        isErrorRecovery: isErrorRecovery,
        autoPlayAfterResolve: autoPlayAfterResolve,
        stepPast: stepPast,
      );
    }();

    _reResolveQueue = run;
    return run;
  }

  Future<void> _reResolveNow({
    required bool forceTranscode,
    required bool isErrorRecovery,
    required bool autoPlayAfterResolve,
    Duration stepPast = Duration.zero,
  }) async {
    final backendPos = _backend?.position ?? Duration.zero;
    final currentPos = Duration(
      microseconds: [
        backendPos.inMicroseconds,
        state.position.inMicroseconds,
        _lastKnownPosition.inMicroseconds,
      ].reduce((a, b) => a > b ? a : b),
    );
    _stopProgressTimer();
    final item = queueService.currentItem ?? _lastPlaybackItem;
    final resolution = _currentResolution ?? _lastPlaybackResolution;
    final progressGeneration = _progressGeneration;
    if (progressGeneration != null) {
      _retireProgressGeneration(progressGeneration, currentPos);
    }
    _currentResolution = null;

    // Stop the backend before tearing down the server session so the old
    // player can't fetch segments of a killed transcode and surface a
    // spurious source error. The flag stays set through the whole teardown
    // because the dying player's error events arrive asynchronously.
    _teardownForReResolve = true;
    try {
      await _backend?.stop();
    } catch (_) {}

    if (item != null && resolution != null) {
      final stopReport = _service?.onPlaybackStop(item, resolution, currentPos);
      if (resolution.playMethod == StreamPlayMethod.directPlay) {
        // No server-side job to tear down, so don't delay the restart.
        if (stopReport != null) {
          unawaited(stopReport.catchError((_) {}));
        }
      } else {
        // The server kills the old encoder job on the stop report. The
        // ActiveEncodings delete is the deterministic backstop, since the
        // stop report is skipped for audiobooks and can fail transiently.
        try {
          await Future.wait([
            if (stopReport != null) stopReport,
            if (_service != null) _service!.stopTranscoding(resolution),
          ]).timeout(const Duration(seconds: 3));
        } catch (_) {}
      }
    }

    if (!isErrorRecovery) {
      _lastTrackSwitchReResolveAt = clock.now();
      _transcodeSwitchRecoveryConsumed = false;
    }

    try {
      await _playCurrentItem(
        startPosition: currentPos + stepPast,
        enableDirectPlay: !forceTranscode,
        enableDirectStream: !forceTranscode,
        autoPlay: autoPlayAfterResolve,
      );
    } finally {
      _teardownForReResolve = false;
    }
  }

  Future<void> _applyStoredTrackSelections(
    int sessionToken, {
    Duration? restorePosition,
  }) async {
    if (sessionToken != _playbackSessionToken) return;
    final shouldRestore =
        restorePosition != null && restorePosition > Duration.zero;

    // Transcoded/remuxed streams carry only the server-selected audio track
    // (AudioStreamIndex is baked into the stream URL), so applying the
    // Jellyfin ordinal as a player track id would select a nonexistent track.
    if (_audioStreamIndex != null && !_embeddedTracksStripped) {
      final mpvId = _mpvTrackIdForStream(_audioStreamIndex!, 'Audio');
      if (mpvId != null && mpvId > 0) {
        await _backend?.setAudioTrack(mpvId);
        if (sessionToken != _playbackSessionToken) return;
      }
    }
    final isBurnedIn = _isSubtitleBurnedIn(_subtitleStreamIndex);
    if (isBurnedIn) {
      await _resetSubtitleRendererMode();
      await _backend?.disableSubtitleTrack();
    } else if (_subtitleStreamIndex != null && _subtitleStreamIndex! >= 0) {
      final isBitmap = _isSubtitleBitmap(_subtitleStreamIndex!);
      final canRenderBitmap = _backend?.canRenderBitmapSubtitles ?? false;
      if (isBitmap && !canRenderBitmap) {
        if (_subtitleSelectionExplicit &&
            _currentResolution?.playMethod == StreamPlayMethod.directPlay &&
            !_isOfflinePlayback) {
          await _reResolveAtCurrentPosition(
            forceTranscode: true,
            why: 'bitmap subtitles',
          );
        } else {
          await _resetSubtitleRendererMode();
          await _backend?.disableSubtitleTrack();
        }
      } else {
        await _applySubtitleRendererModeForStream(_subtitleStreamIndex!);
        if (sessionToken != _playbackSessionToken) return;
        final mpvId = _mpvTrackIdForStream(_subtitleStreamIndex!, 'Subtitle');
        if (mpvId != null) {
          await _backend?.setSubtitleTrack(
            mpvId,
            isBitmapSubtitle: isBitmap,
            subtitleCodec: _subtitleCodecForStream(_subtitleStreamIndex!),
            isExternalSubtitle: _isSubtitleDeliveredExternally(
              _subtitleStreamIndex!,
            ),
            externalSubtitleUrl: _externalSubtitleUrlForStream(
              _subtitleStreamIndex!,
            ),
          );
          if (sessionToken != _playbackSessionToken) return;
        }
      }
    } else if (_subtitleStreamIndex == -1) {
      await _resetSubtitleRendererMode();
      await _backend?.disableSubtitleTrack();
    }

    if (shouldRestore) {
      await Future.delayed(const Duration(milliseconds: 150));
      if (sessionToken != _playbackSessionToken) return;
      final pos = _backend?.position ?? state.position;
      final regressedBy = restorePosition - pos;
      if (regressedBy > const Duration(seconds: 2)) {
        await _backend?.seekTo(restorePosition);
      }
    }
  }

  // The three helpers below run after the start has returned, with nobody
  // awaiting them. A wait the player rejects, or a track call it refuses,
  // is that session's loss and nothing else's: it must not become an
  // unhandled error, and it must not leave anything pending (PB-6).

  void _waitAndApplyTrackSelections(
    int sessionToken, {
    Duration? restorePosition,
  }) {
    unawaited(
      _backend
          ?.waitForTracksReady()
          .then((_) async {
            if (sessionToken != _playbackSessionToken) return;

            // Always wait for external subtitles to load before setting
            // tracks to avoid auto-selection/re-prepare races.
            if (_currentResolution?.externalSubtitles.isNotEmpty ?? false) {
              await _externalSubsLoaded;
              if (sessionToken != _playbackSessionToken) return;
            }

            await _applyStoredTrackSelections(
              sessionToken,
              restorePosition: restorePosition,
            );
          })
          .catchError((_) {}),
    );
  }

  void _waitAndDisableSubtitles(int sessionToken, {bool force = false}) {
    unawaited(
      _backend
          ?.waitForTracksReady()
          .then((_) async {
            if (sessionToken != _playbackSessionToken) return;
            if (!force &&
                _subtitleStreamIndex != null &&
                _subtitleStreamIndex! >= 0) {
              return;
            }
            await _backend?.disableSubtitleTrack();
          })
          .catchError((_) {}),
    );
  }

  void _waitAndApplyExternalSubtitle(
    int sessionToken,
    StreamResolutionResult resolution,
  ) {
    unawaited(
      _waitForTracksAndExternals()
          .then((_) async {
            if (sessionToken != _playbackSessionToken) return;
            final streamIndex = _subtitleStreamIndex;
            if (streamIndex == null || streamIndex < 0) return;
            if (!_isSubtitleDeliveredExternally(streamIndex)) return;
            final mpvId = _mpvTrackIdForStream(streamIndex, 'Subtitle');
            if (mpvId == null) return;
            await _applySubtitleRendererModeForStream(streamIndex);
            if (sessionToken != _playbackSessionToken) return;
            await _backend?.setSubtitleTrack(
              mpvId,
              isBitmapSubtitle: _isSubtitleBitmap(streamIndex),
              subtitleCodec: _subtitleCodecForStream(streamIndex),
              isExternalSubtitle: true,
              externalSubtitleUrl: _externalSubtitleUrlForStream(streamIndex),
            );
          })
          .catchError((_) {}),
    );
  }

  void _waitAndAddExternalSubtitles(
    int sessionToken,
    StreamResolutionResult resolution,
  ) {
    final completer = Completer<void>();
    _externalSubsLoaded = completer.future;
    final backend = _backend;
    if (backend == null) {
      completer.complete();
      return;
    }

    final embeddedSubCount = TrackOrdinalMapper.embeddedSubtitleCount(
      mediaStreams: _currentMediaStreams,
      embeddedStripped: _embeddedSubtitlesUnavailable,
    );
    final subsToAdd = TrackOrdinalMapper.effectiveExternalSubtitles(
      mediaStreams: _currentMediaStreams,
      externalSubtitles: resolution.externalSubtitles,
      embeddedStripped: _embeddedSubtitlesUnavailable,
    );

    // The completer is what the stored track choices wait on, so it must
    // complete on every path: a wait the player rejects used to leave it
    // pending for ever, and with it every choice for the session (PB-6).
    unawaited(
      backend
          .waitForEmbeddedSubtitleCount(embeddedSubCount)
          .then((_) async {
            if (sessionToken != _playbackSessionToken) return;
            for (final sub in subsToAdd) {
              try {
                await backend.addExternalSubtitle(
                  _ensureSubtitleApiKey(sub.deliveryUrl),
                  title: sub.title,
                  language: sub.language,
                  codec: sub.codec,
                );
              } catch (_) {}
              if (sessionToken != _playbackSessionToken) break;
            }
          })
          .catchError((_) {})
          .whenComplete(completer.complete),
    );
  }

  Future<void> _waitForTracksAndExternals() async {
    await _backend?.waitForTracksReady();
    await _externalSubsLoaded;
  }

  /// Transcoded/remuxed streams don't carry the source's embedded subtitle
  /// tracks (and carry only the server-selected audio track).
  bool get _embeddedTracksStripped =>
      _currentResolution?.playMethod == StreamPlayMethod.transcode ||
      _currentResolution?.playMethod == StreamPlayMethod.directStream;

  /// Embedded subtitles the player will never see, either because the stream
  /// dropped them or because the player can't read them out of a container in
  /// the first place. Both cases mean the server's external copy is the only
  /// way to get the subtitle on screen.
  bool get _embeddedSubtitlesUnavailable =>
      _embeddedTracksStripped || !(_backend?.demuxesEmbeddedSubtitles ?? true);

  /// The external subtitles that actually get sub-added, in add order.
  List<ExternalSubtitle> get _effectiveExternalSubtitles {
    final resolution = _currentResolution;
    if (resolution == null) return const [];
    return TrackOrdinalMapper.effectiveExternalSubtitles(
      mediaStreams: _currentMediaStreams,
      externalSubtitles: resolution.externalSubtitles,
      embeddedStripped: _embeddedSubtitlesUnavailable,
    );
  }

  /// Whether the player sees this subtitle stream as a sub-added external
  /// file (includes embedded streams re-delivered externally under
  /// transcode/directStream), as opposed to a demuxed embedded track.
  bool _isSubtitleDeliveredExternally(int streamIndex) {
    if (_currentResolution == null) return _isSubtitleExternal(streamIndex);
    return _effectiveExternalSubtitles.any(
      (s) => s.streamIndex == streamIndex,
    );
  }

  int? _mpvTrackIdForStream(int streamIndex, String type) =>
      TrackOrdinalMapper.mpvTrackIdForStream(
        streamIndex: streamIndex,
        type: type,
        mediaStreams: _currentMediaStreams,
        externalSubtitles: _currentResolution?.externalSubtitles,
        embeddedStripped: _embeddedSubtitlesUnavailable,
      );

  int? _streamIndexForMpvTrackId(int mpvTrackId, String type) =>
      TrackOrdinalMapper.streamIndexForMpvTrackId(
        mpvTrackId: mpvTrackId,
        type: type,
        mediaStreams: _currentMediaStreams,
        externalSubtitles: _currentResolution?.externalSubtitles,
        embeddedStripped: _embeddedSubtitlesUnavailable,
      );

  Future<void> playOffline(
    String url, {
    Duration startPosition = Duration.zero,
    Duration itemDuration = Duration.zero,
    List<String> queueUrls = const [],
    int startIndex = 0,
    Future<void> Function()? onStop,
    Future<void> Function(String url)? onAutoNext,
  }) async {
    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    _lastItemId = null;
    _lastExplicitAudioLanguage = null;
    _lastExplicitAudioIndex = null;
    _lastExplicitAudioTitle = null;
    _lastExplicitSubtitleLanguage = null;
    _lastExplicitSubtitleEnabled = null;
    _audioStreamIndex = null;
    _subtitleStreamIndex = null;
    _isAutoNexting = false;
    _isManualNexting = false;
    suppressAutoNext = false;
    await _stopAndReportCurrent();
    _resetBackendSelectionLock();
    _isOfflinePlayback = true;
    _onOfflineStop = onStop;
    _onOfflineAutoNext = onAutoNext;
    _itemKnownDuration = itemDuration;
    _currentResolution = null;
    _lastKnownPosition = startPosition;

    if (queueUrls.isNotEmpty) {
      queueService.setQueue(queueUrls, startIndex: startIndex);
    } else {
      queueService.setQueue([url]);
    }

    if (itemDuration > Duration.zero) {
      state.setDuration(itemDuration);
    }

    _playbackStartTime = clock.now();
    _waitingForMedia = true;
    ++_playbackSessionToken;
    final offlineStreams =
        (_offlineMetadataByUrl[url]?['MediaStreams'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        const <Map<String, dynamic>>[];
    try {
      await _backend!.play(
        _buildBackendMediaPayload(
          url: url,
          mediaStreams: offlineStreams,
          audioStreamIndex: _audioStreamIndex,
          subtitleStreamIndex: _subtitleStreamIndex,
        ),
        startPosition: startPosition,
      );
      await _syncBackendRepeatModeIfSupported();
      await _waitForMediaReady(timeout: const Duration(seconds: 5));
    } finally {
      _waitingForMedia = false;
    }

    if (startPosition > Duration.zero) {
      await _seekWhilePausedAndMaybeResume(startPosition);
    }
  }

  Future<bool> _stopAndReportCurrent({
    bool skipQueueChange = false,
    dynamic expectedItem,
    bool releaseServerResources = false,
    bool stopBackend = true,
  }) async {
    final existingStop = _stopInFlight;
    if (existingStop != null) {
      await existingStop;
      return false;
    }

    final stopFuture = (() async {
      if (expectedItem != null &&
          !identical(queueService.currentItem, expectedItem)) {
        return false;
      }
      // Belongs to this stop only ([finishCurrentItem]).
      final finishedAt = _finishedReportAt;
      _finishedReportAt = null;
      _deferredStartPosition = Duration.zero;
      _deferPlaybackToExternalPlayer = false;
      _playbackSessionToken++;
      _placeSinceStop = false;
      _stopProgressTimer();
      final backend = _backend;
      if (_hasNoActivePlayback(backend)) {
        if (!skipQueueChange) {
          _forceTranscodeForQueue = false;
          _resetBackendSelectionLock();
          queueService.clear();
          state.reset();
          _setBringupState(const PlaybackBringupState.idle());
        }
        return true;
      }
      if (_isOfflinePlayback) {
        if (!skipQueueChange) {
          await _onOfflineStop?.call();
          _onOfflineStop = null;
          _onOfflineAutoNext = null;
        }
        // A backend whose stop rejects must not leave the queue uncleared
        // and idle unpublished, with the next start refused at
        // stoppingPrevious (PB-9). Same below.
        try {
          await _backend?.stop();
        } catch (_) {}
        _playbackStartTime = null;
        _waitingForMedia = false;
        if (!skipQueueChange) {
          _isOfflinePlayback = false;
          _forceTranscodeForQueue = false;
          _resetBackendSelectionLock();
          queueService.clear();
          state.reset();
          _setBringupState(const PlaybackBringupState.idle());
        }
        return true;
      }
      final item = queueService.currentItem;
      final resolution = _currentResolution ?? _lastPlaybackResolution;
      final reportItem = item ?? _lastPlaybackItem;
      final backendPos = _backend?.position ?? Duration.zero;
      // The held position wins outright while a second video is on the
      // player: see [freezeReporting]. This is the stop report that decides
      // the resume point, so it is the one place a wrong position is
      // permanent.
      final pos = _reportingFrozenAt ??
          finishedAt ??
          Duration(
            microseconds: [
              backendPos.inMicroseconds,
              state.position.inMicroseconds,
              _lastKnownPosition.inMicroseconds,
            ].reduce((a, b) => a > b ? a : b),
          );
      final progressGeneration = _progressGeneration;
      if (progressGeneration != null) {
        _retireProgressGeneration(progressGeneration, pos);
      }
      final stoppedForBackground = _stoppedForBackground;
      _stoppedForBackground = null;
      // The server-side part of the stop (the Stopped report that names the
      // live stream, the transcode stop). Fire-and-forget for a plain stop;
      // AWAITED, with a bound, when the caller asked for the server's
      // resources back or the session holds a live stream (audit A-2):
      // "release before acquire" promised the tuner was free when this
      // returned, but only the engine's stop was awaited, so the next
      // channel's PlaybackInfo raced the outgoing one's close and was
      // refused "busy" on a full box.
      final serverSide = <Future<void>>[];
      if (reportItem != null && resolution != null) {
        if (progressGeneration != null &&
            identical(progressGeneration.item, reportItem) &&
            identical(progressGeneration.resolution, resolution)) {
          serverSide.add(_issuePlaybackStop(progressGeneration));
        } else if (stoppedForBackground != null &&
            identical(stoppedForBackground.item, reportItem) &&
            identical(stoppedForBackground.resolution, resolution)) {
          // Already reported stopped on the way to the background, and not
          // picked up again since.
        } else {
          try {
            final report = _service?.onPlaybackStop(
              reportItem,
              resolution,
              pos,
              failed: !identical(_startReportedResolution, resolution),
            );
            if (report != null) serverSide.add(report.catchError((_) {}));
          } catch (_) {}
        }
        // A panel held this programme paused ([releaseServerResourcesWhenStopped])
        // and something else is replacing it: the tuner goes back with it.
        final releaseHeld = _releaseWhenStopped != null &&
            identical(_releaseWhenStopped, reportItem);
        if (releaseHeld) _releaseWhenStopped = null;
        if ((releaseServerResources || releaseHeld) &&
            resolution.playMethod != StreamPlayMethod.directPlay) {
          try {
            final transcodeStop = _service?.stopTranscoding(resolution);
            if (transcodeStop != null) {
              serverSide.add(transcodeStop.catchError((_) {}));
            }
          } catch (_) {}
        }
      }
      final awaitServerSide = serverSide.isNotEmpty &&
          (releaseServerResources || resolution?.heldLiveStreamId != null);
      _currentResolution = null;
      _lastPlaybackItem = null;
      _lastPlaybackResolution = null;
      // The item this freeze was protecting has just been reported and let
      // go. A freeze that outlived it would silence the next item's
      // reporting for as long as the app ran.
      _reportingFrozenAt = null;
      // [adoptRunningPicture]: the engine is stopped by the hand-over itself,
      // after the picture taking its place is on it.
      if (stopBackend) {
        try {
          await _backend?.stop();
        } catch (_) {}
      }
      if (awaitServerSide) {
        // Errors were already swallowed above; only time is bounded here.
        await Future.wait(serverSide).timeout(
          serverReleaseTimeout,
          onTimeout: () => const <void>[],
        );
      }
      _playbackStartTime = null;
      _waitingForMedia = false;
      if (!skipQueueChange) {
        _forceTranscodeForQueue = false;
        _resetBackendSelectionLock();
        queueService.clear();
        state.reset();
        _setBringupState(const PlaybackBringupState.idle());
      }
      return true;
    })();

    _stopInFlight = stopFuture;
    try {
      return await stopFuture;
    } finally {
      if (identical(_stopInFlight, stopFuture)) {
        _stopInFlight = null;
      }
    }
  }

  /// Tidies a session that lost the token before it reached ready: its
  /// PlaybackInfo or open landed after something else took over. The server
  /// still needs the stop so it lets go of the play session, the transcode
  /// and any live stream behind it, but the position in that report is
  /// permanent. A zero here tells the server the item was left at the very
  /// beginning and wipes the resume point the viewer had just chosen (PB-1).
  /// [startPosition] is where this session meant to begin, which is the only
  /// position it can honestly claim, since it never showed a frame.
  ///
  /// It is also a failed start as far as the server is concerned: `failed`
  /// makes Jellyfin skip the viewer's data altogether
  /// (`SessionManager.OnPlaybackStopped` returns before `UpdatePlayState`), so
  /// the abandoned session is not counted as a play at all.
  void _cleanupPreemptedSession(
    dynamic item,
    StreamResolutionResult? resolution,
    Duration startPosition,
  ) {
    if (item != null && resolution != null) {
      unawaited(
        _service
            ?.onPlaybackStop(item, resolution, startPosition, failed: true)
            .catchError((_) => null),
      );
    }
  }

  void dispose() {
    _arbiter?.unregister(this);
    _stopProgressTimer();
    _disposeStreamSubs();
    _liveStreamLetGoInBackground.close();
    _backendChangedController.close();
    _bringupStateController.close();
    _sessionEndedController.close();
    _runningPictureAdoptedController.close();
    for (final backend in _retainedBackends.toList()) {
      backend.dispose();
    }
    _retainedBackends.clear();
    _service?.dispose();
    queueService.dispose();
    state.dispose();
  }

  List<Map<String, dynamic>> _extractMediaStreams(dynamic item) {
    if (item is Map) {
      final streams = item['MediaStreams'] ?? item['mediaStreams'];
      if (streams is List) {
        return streams.cast<Map<String, dynamic>>();
      }
    }
    try {
      final dynamic dyn = item;
      final streams = dyn.mediaStreams;
      if (streams is List) {
        return streams.cast<Map<String, dynamic>>();
      }
    } catch (_) {}
    return const [];
  }

  void _translateTrackSelectionsForNewItem(dynamic item) {
    _subtitleShownWithoutChoice = false;
    final newStreams = _extractMediaStreams(item);
    if (newStreams.isEmpty) {
      _audioStreamIndex = null;
      if (_lastExplicitSubtitleEnabled == false) {
        _subtitleStreamIndex = -1;
      } else {
        _subtitleStreamIndex = null;
      }
      return;
    }

    if (_lastExplicitAudioLanguage != null) {
      _audioStreamIndex = _matchStreamIndexByLanguage(
        newStreams,
        _lastExplicitAudioLanguage,
        'Audio',
        preferredIndex: _lastExplicitAudioIndex,
        preferredTitle: _lastExplicitAudioTitle,
      );
    } else {
      _audioStreamIndex = null;
    }

    if (_lastExplicitSubtitleEnabled == false) {
      _subtitleStreamIndex = -1;
    } else if (_lastExplicitSubtitleLanguage != null) {
      _subtitleStreamIndex = _matchStreamIndexByLanguage(
        newStreams,
        _lastExplicitSubtitleLanguage,
        'Subtitle',
      );
    } else {
      _subtitleStreamIndex = null;
    }

    final itemId = MediaStreamResolver.extractItemId(item);
    if (itemId.isNotEmpty) {
      onSubtitleTrackChanged?.call(itemId, _subtitleStreamIndex != null && _subtitleStreamIndex! >= 0 ? _subtitleStreamIndex : null);
      onAudioTrackChanged?.call(itemId, _audioStreamIndex != null && _audioStreamIndex! >= 0 ? _audioStreamIndex : null);
    }
  }
}

enum TransportAction { resume, pause, seek, stop, next, previous }

enum PlaybackStartupRecoveryDecision { retryWithTranscode, abortPlayback }

class PlaybackDecisionContext {
  final dynamic mediaItem;
  final StreamResolutionResult resolution;
  final PlayerBackend backend;
  final Map<String, dynamic> deviceProfile;
  final int? maxStreamingBitrate;
  final int? audioStreamIndex;
  final int? subtitleStreamIndex;

  const PlaybackDecisionContext({
    required this.mediaItem,
    required this.resolution,
    required this.backend,
    required this.deviceProfile,
    required this.maxStreamingBitrate,
    this.audioStreamIndex,
    this.subtitleStreamIndex,
  });
}

class PlaybackStartupFailureContext {
  final StreamResolutionResult resolution;
  final Duration startPosition;
  final Object? error;
  final StackTrace? stackTrace;

  const PlaybackStartupFailureContext({
    required this.resolution,
    required this.startPosition,
    this.error,
    this.stackTrace,
  });
}

/// How a [StreamResolutionResult.liveLadder] session was lost
/// ([PlaybackManager.onLiveLadderLost]).
enum LiveLadderLoss {
  /// It never showed a picture. The manager's own one retry of the start
  /// follows at once; the app answers it with the usual path.
  startFailed,

  /// It played, then the player reached the playlist's end (the server ended
  /// the channel under the viewer: `#EXT-X-ENDLIST`) or died with a player
  /// error it cannot recover from.
  ended,
}

class PlaybackStartupRecoveryAbortedException implements Exception {
  const PlaybackStartupRecoveryAbortedException();

  @override
  String toString() =>
      'PlaybackStartupRecoveryAbortedException: startup fallback canceled by user';
}

enum PlaybackBringupPhase {
  idle,
  preparing,
  stoppingPrevious,
  resolving,
  opening,
  waitingForReady,
  seekingResume,
  ready,
  failed,
}

extension PlaybackBringupPhaseX on PlaybackBringupPhase {
  bool get isInProgress => switch (this) {
    PlaybackBringupPhase.preparing ||
    PlaybackBringupPhase.stoppingPrevious ||
    PlaybackBringupPhase.resolving ||
    PlaybackBringupPhase.opening ||
    PlaybackBringupPhase.waitingForReady ||
    PlaybackBringupPhase.seekingResume => true,
    PlaybackBringupPhase.idle ||
    PlaybackBringupPhase.ready ||
    PlaybackBringupPhase.failed => false,
  };
}

class PlaybackBringupState {
  final PlaybackBringupPhase phase;
  final int? sessionToken;
  final String? itemId;
  final String? backend;
  final String? playMethod;

  /// A stable code naming why a bring-up failed, for a host to map to its
  /// own plain sentence: `playerError` (the player reported an error),
  /// `recoveryFailed` (a re-resolve after such an error failed too),
  /// `resolveFailed`, `mediaNotReady`, `startupRecoveryAborted`, or an
  /// exception's type name from the open. Never wording from the player or
  /// the server, and never to be shown as is.
  final String? error;

  /// The player's or server's own wording behind [error], when it gave any.
  /// For the log only; it names components and codes a viewer should never
  /// meet (PB-2).
  final String? detail;

  const PlaybackBringupState({
    required this.phase,
    this.sessionToken,
    this.itemId,
    this.backend,
    this.playMethod,
    this.error,
    this.detail,
  });

  const PlaybackBringupState.idle()
    : phase = PlaybackBringupPhase.idle,
      sessionToken = null,
      itemId = null,
      backend = null,
      playMethod = null,
      error = null,
      detail = null;
}

bool _languagesMatch(Map? stream, String? targetLanguage) {
  if (stream == null || targetLanguage == null) return false;
  final candidateLang = _extractLanguage(stream);
  if (candidateLang == null) return false;

  final normCandidate = _normalizeLanguage(candidateLang);
  final normTarget = _normalizeLanguage(targetLanguage);
  if (normCandidate.isEmpty || normTarget.isEmpty) return false;
  if (normCandidate == 'und' || normTarget == 'und') return false;
  if (normCandidate == normTarget) return true;

  final iso3Candidate = _toIso3(normCandidate);
  final iso3Target = _toIso3(normTarget);
  return iso3Candidate.isNotEmpty && iso3Candidate == iso3Target;
}

int? _matchStreamIndexByLanguage(
  List<Map<String, dynamic>> streams,
  String? lang,
  String type, {
  int? preferredIndex,
  String? preferredTitle,
}) {
  final candidates = streams.where((s) => s['Type'] == type).toList();
  // Tier 1: exact index that also language-matches.
  if (preferredIndex != null) {
    final i = candidates.indexWhere(
      (s) => s['Index'] == preferredIndex && _languagesMatch(s, lang),
    );
    if (i >= 0) return candidates[i]['Index'] as int?;
  }
  // Tier 2: same track name that language-matches (handles track-number shifts).
  if (preferredTitle != null && preferredTitle.isNotEmpty) {
    final normTitle = preferredTitle.trim().toLowerCase();
    final i = candidates.indexWhere(
      (s) =>
          _languagesMatch(s, lang) &&
          _extractTrackTitle(s)?.trim().toLowerCase() == normTitle,
    );
    if (i >= 0) return candidates[i]['Index'] as int?;
  }
  // Tier 3: first stream that language-matches.
  final i = candidates.indexWhere((s) => _languagesMatch(s, lang));
  return i >= 0 ? candidates[i]['Index'] as int? : null;
}

String? _extractLanguage(Map? stream) {
  if (stream == null) return null;
  final lang = stream['Language']?.toString();
  if (lang != null && lang.isNotEmpty && lang.toLowerCase() != 'und') {
    return lang;
  }
  for (final field in const ['Title', 'DisplayTitle']) {
    final title = stream[field]?.toString().toLowerCase();
    if (title != null && title.isNotEmpty) {
      final tokens = title.split(RegExp(r'[^a-z]')).where((t) => t.isNotEmpty);
      for (final token in tokens) {
        if (_kLanguageKeywords.containsKey(token)) {
          return _kLanguageKeywords[token];
        }
      }
    }
  }
  return lang;
}

/// Returns the most descriptive non-empty title for an audio stream,
/// preferring [Title] over [DisplayTitle]. Used to match tracks that have
/// shifted position between episodes (e.g. an alternate-dub track that moved
/// from index 3 to index 4 because the server added another track).
String? _extractTrackTitle(Map<dynamic, dynamic>? stream) {
  if (stream == null) return null;
  final title = stream['Title']?.toString();
  if (title != null && title.isNotEmpty) return title;
  final display = stream['DisplayTitle']?.toString();
  if (display != null && display.isNotEmpty) return display;
  return null;
}

const Map<String, String> _kLanguageKeywords = {
  'arabic': 'ara',
  'ara': 'ara',
  'english': 'eng',
  'eng': 'eng',
  'french': 'fra',
  'fra': 'fra',
  'fre': 'fra',
  'german': 'deu',
  'deu': 'deu',
  'ger': 'deu',
  'spanish': 'spa',
  'spa': 'spa',
  'italian': 'ita',
  'ita': 'ita',
  'japanese': 'jpn',
  'jpn': 'jpn',
  'chinese': 'zho',
  'zho': 'zho',
  'chi': 'zho',
  'portuguese': 'por',
  'por': 'por',
  'russian': 'rus',
  'rus': 'rus',
  'korean': 'kor',
  'kor': 'kor',
  'dutch': 'nld',
  'nld': 'nld',
  'dut': 'nld',
  'swedish': 'swe',
  'swe': 'swe',
  'turkish': 'tur',
  'tur': 'tur',
  'vietnamese': 'vie',
  'vie': 'vie',
  'polish': 'pol',
  'pol': 'pol',
  'hebrew': 'heb',
  'heb': 'heb',
  'hindi': 'hin',
  'hin': 'hin',
};

String _normalizeLanguage(String? language) {
  if (language == null) return '';
  final normalized = language.trim().toLowerCase();
  if (normalized.isEmpty) return '';
  return normalized.split(RegExp(r'[-_]')).first;
}

String _toIso3(String language) {
  if (_kLanguageKeywords.containsKey(language)) return _kLanguageKeywords[language]!;
  if (language.length == 3) return language;
  return _kIso6391To6392[language] ?? language;
}

const Map<String, String> _kIso6391To6392 = {
  'aa': 'aar',
  'ab': 'abk',
  'af': 'afr',
  'ak': 'aka',
  'am': 'amh',
  'an': 'arg',
  'ar': 'ara',
  'as': 'asm',
  'av': 'ava',
  'ae': 'ave',
  'ay': 'aym',
  'az': 'aze',
  'ba': 'bak',
  'bm': 'bam',
  'be': 'bel',
  'bn': 'ben',
  'bh': 'bih',
  'bi': 'bis',
  'bo': 'bod',
  'bs': 'bos',
  'br': 'bre',
  'bg': 'bul',
  'ca': 'cat',
  'cs': 'ces',
  'ch': 'cha',
  'ce': 'che',
  'cu': 'chu',
  'cv': 'chv',
  'kw': 'cor',
  'co': 'cos',
  'cr': 'cre',
  'cy': 'cym',
  'da': 'dan',
  'de': 'deu',
  'dv': 'div',
  'dz': 'dzo',
  'el': 'ell',
  'en': 'eng',
  'eo': 'epo',
  'et': 'est',
  'eu': 'eus',
  'ee': 'ewe',
  'fo': 'fao',
  'fa': 'fas',
  'fj': 'fij',
  'fi': 'fin',
  'fr': 'fra',
  'fy': 'fry',
  'ff': 'ful',
  'gd': 'gla',
  'ga': 'gle',
  'gl': 'glg',
  'gv': 'glv',
  'gn': 'grn',
  'gu': 'guj',
  'ht': 'hat',
  'ha': 'hau',
  'he': 'heb',
  'hz': 'her',
  'hi': 'hin',
  'ho': 'hmo',
  'hr': 'hrv',
  'hu': 'hun',
  'hy': 'hye',
  'ig': 'ibo',
  'is': 'isl',
  'io': 'ido',
  'ii': 'iii',
  'iu': 'iku',
  'ie': 'ile',
  'ia': 'ina',
  'id': 'ind',
  'ik': 'ipk',
  'it': 'ita',
  'jv': 'jav',
  'ja': 'jpn',
  'kl': 'kal',
  'kn': 'kan',
  'ks': 'kas',
  'ka': 'kat',
  'kr': 'kau',
  'kk': 'kaz',
  'km': 'khm',
  'ki': 'kik',
  'rw': 'kin',
  'ky': 'kir',
  'kv': 'kom',
  'kg': 'kon',
  'ko': 'kor',
  'kj': 'kua',
  'ku': 'kur',
  'lo': 'lao',
  'la': 'lat',
  'lv': 'lav',
  'li': 'lim',
  'ln': 'lin',
  'lt': 'lit',
  'lb': 'ltz',
  'lu': 'lub',
  'lg': 'lug',
  'mh': 'mah',
  'ml': 'mal',
  'mr': 'mar',
  'mk': 'mkd',
  'mg': 'mlg',
  'mt': 'mlt',
  'mn': 'mon',
  'mi': 'mri',
  'ms': 'msa',
  'my': 'mya',
  'na': 'nau',
  'nv': 'nav',
  'nr': 'nbl',
  'nd': 'nde',
  'ng': 'ndo',
  'ne': 'nep',
  'nl': 'nld',
  'nn': 'nno',
  'nb': 'nob',
  'no': 'nor',
  'ny': 'nya',
  'oc': 'oci',
  'oj': 'oji',
  'or': 'ori',
  'om': 'orm',
  'os': 'oss',
  'pa': 'pan',
  'pi': 'pli',
  'pl': 'pol',
  'pt': 'por',
  'ps': 'pus',
  'qu': 'que',
  'rm': 'roh',
  'ro': 'ron',
  'rn': 'run',
  'ru': 'rus',
  'sg': 'sag',
  'sa': 'san',
  'sr': 'srp',
  'si': 'sin',
  'sk': 'slk',
  'sl': 'slv',
  'se': 'sme',
  'sm': 'smo',
  'sn': 'sna',
  'sd': 'snd',
  'so': 'som',
  'st': 'sot',
  'es': 'spa',
  'sq': 'sqi',
  'sc': 'srd',
  'ss': 'ssw',
  'su': 'sun',
  'sw': 'swa',
  'sv': 'swe',
  'ty': 'tah',
  'ta': 'tam',
  'tt': 'tat',
  'te': 'tel',
  'tg': 'tgk',
  'tl': 'tgl',
  'th': 'tha',
  'ti': 'tir',
  'to': 'ton',
  'tn': 'tsn',
  'ts': 'tso',
  'tk': 'tuk',
  'tr': 'tur',
  'tw': 'twi',
  'ug': 'uig',
  'uk': 'ukr',
  'ur': 'urd',
  'uz': 'uzb',
  've': 'ven',
  'vi': 'vie',
  'vo': 'vol',
  'wa': 'wln',
  'wo': 'wol',
  'xh': 'xho',
  'yi': 'yid',
  'yo': 'yor',
  'za': 'zha',
  'zh': 'zho',
  'zu': 'zul',
};

/// A live stream a replaced start hands to the start that replaces it
/// (see `PlaybackManager._playCurrentItem`). [taken] is set once something
/// owns its one close: the new start that the server answered from it, or
/// the cleanup that closed it.
class _LiveHandover {
  _LiveHandover({
    required this.item,
    required this.resolution,
    required this.startPosition,
  });

  final dynamic item;
  final StreamResolutionResult resolution;
  final Duration startPosition;
  bool taken = false;
}

/// The big picture is another picture's running engine now
/// ([PlaybackManager.runningPictureAdoptions]).
class RunningPictureAdoption {
  const RunningPictureAdoption({
    required this.item,
    required this.resolution,
    required this.picture,
    this.handedBackResolution,
    this.handBackTo,
  });

  /// What the big picture plays now, and the stream its engine reads.
  final dynamic item;
  final StreamResolutionResult resolution;

  /// Where that engine was running before: a grid picture, the small one.
  final RunningPicture picture;

  /// The big picture's engine before, when it goes on running in
  /// [handBackTo] with its stream (the two-pictures swap, the big picture
  /// kept for "Back to N pictures"); null when it was stopped.
  final StreamResolutionResult? handedBackResolution;
  final RunningPicture? handBackTo;

  bool get handedBack => handedBackResolution != null;
}

/// What [PlaybackManager.exchangeRunningPicture] did.
class RunningExchange {
  const RunningExchange({
    required this.adopted,
    this.handedBackItem,
    this.handedBackResolution,
    this.handedBackPosition = Duration.zero,
  });

  /// The picture's engine is the current session's.
  final bool adopted;

  /// The session that was current, now running in the hand-back place with
  /// its stream; null when nothing was handed back.
  final dynamic handedBackItem;
  final StreamResolutionResult? handedBackResolution;
  final Duration handedBackPosition;

  bool get handedBack => handedBackResolution != null;
}

/// A host's hold on automatic reopens ([PlaybackManager.addAutomaticReopenHold]).
class AutomaticReopenHold {
  const AutomaticReopenHold({required this.heldWhy, this.endForRestart});

  /// What holds the picture now ("a CALM! interlude", "the sound rule"), or
  /// null when nothing does.
  final String? Function() heldWhy;

  /// A restart that cannot wait: end the hold properly now (the card down,
  /// the programme back at its place, the sound rule cleared). True when
  /// that end itself reopens the programme, so the caller makes no reopen
  /// of its own. Null: nothing to end, and the caller goes ahead.
  final bool Function(String why)? endForRestart;
}
