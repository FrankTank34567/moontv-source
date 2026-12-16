import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../data/services/log_service.dart';
import '../input/remote_command_map.dart';
import '../input/remote_command_router.dart';
import '../input/remote_language_option.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import '../util/server_certificate_trust.dart';

import 'device_profile_builder.dart';
import 'engine_volume.dart';
import 'scan_picture.dart';
import 'playing_quality.dart';
import 'sharper_picture_status.dart';
import 'scrub_still_source.dart';
import 'stage0_probe.dart';
import 'transport_scan.dart';
import 'video_start_delay.dart';
import 'known_defects.dart';
import 'live_audio_track.dart';
import 'live_delivery_offset.dart';
import 'server_transcode_capabilities.dart';
import '../util/debug_output_mute.dart';
import '../util/mtv_probe.dart';

/// The engine's view of a live session's time window, on the session axis
/// (0 = the first decoded frame of this tune), as published on every state
/// tick. [seekableStart]/[seekableEnd] are null for a live session without a
/// rewind buffer; the ring is empty right after a tune, so the range starts
/// as [0, 0] and its end advances with the live edge (the start follows once
/// the 30 minute window is full). Positions handed to `seekTo` are clamped by
/// the engine to this range, never rejected.
class LiveWindowInfo {
  const LiveWindowInfo({
    required this.isLive,
    required this.liveEdge,
    required this.behindLive,
    required this.atLiveEdge,
    this.seekableStart,
    this.seekableEnd,
    this.liveZone = Duration.zero,
    bool? engineAtLiveEdge,
  }) : _engineAtLiveEdge = engineAtLiveEdge;

  final bool isLive;
  final Duration liveEdge;

  /// How far behind [liveEdge] the playhead is, as the engine measures it.
  /// Never adjusted: "N min behind live" is read from this.
  final Duration behindLive;

  /// At live, as the viewer means it: the engine's own edge, or within
  /// [liveZone] of it on a channel whose source delivers in bursts and is
  /// held behind the edge to play smoothly (`LiveDeliveryOffset`).
  final bool atLiveEdge;
  final Duration? seekableStart;
  final Duration? seekableEnd;

  /// How far behind the edge still counts as Live. Zero on every channel
  /// that is not held (every antenna channel, and every internet channel
  /// that plays smoothly), where Live is the engine's edge as it always was.
  final Duration liveZone;

  final bool? _engineAtLiveEdge;

  /// The engine's own at-the-edge flag, whatever [liveZone] says: for the
  /// decisions that are about the recording's or the ring's real end.
  bool get engineAtLiveEdge => _engineAtLiveEdge ?? atLiveEdge;

  bool get canRewind => seekableStart != null && seekableEnd != null;

  @override
  String toString() =>
      'LiveWindowInfo(live=$isLive edge=${liveEdge.inSeconds}s '
      'behind=${behindLive.inSeconds}s atEdge=$atLiveEdge '
      'seekable=${seekableStart?.inSeconds}..${seekableEnd?.inSeconds}s'
      '${liveZone > Duration.zero ? ' liveZone=${liveZone.inSeconds}s' : ''})';
}

/// A recording joined from a channel tune reaches further back than the
/// engine's ring holds (timeshift Design R, `LiveRecordingJoin`).
///
/// The live host opens a joined recording half a minute before the live
/// point, because the engine's single reader can only grow the ring forwards
/// and opening at the start would keep the viewer off live for a seventh of
/// the recording's age. Everything before the ring is still in the file, so
/// the transport is allowed to aim there ([earliest], on the session axis,
/// negative before the ring), and a seek that lands there is handed to the
/// host ([reachBack]), which reopens the file at that place. [goLive] does
/// the same for the Live control while the reader is still catching up with
/// the file: it answers true when it reopened at live, false to let the
/// engine jump to the ring's edge as it always has.
///
/// Set by the live host only while a joined recording is playing, cleared on
/// every tune and when the host goes. Null on every other session, where
/// nothing below changes.
///
/// FORWARD, SINCE 2026-09-24: the joined recording's reader is held a few
/// minutes ahead of the viewer (`LiveRecordingJoin.readAhead`), so the ring's
/// edge is usually short of live. [latest] is the live point on the session
/// axis, which the transport may aim at, and a seek past the ring's edge is
/// handed to [reachForward], which reopens the file there (or lands on the
/// ring's edge when that already is live). Both null keeps the old
/// behaviour: the ring's edge is the end.
///
/// THE RING SERVES WHAT IT NEARLY HOLDS, SINCE 2026-10-16
/// (DIAG-TIMESHIFT-LOOP-2026-10-16, fault 1, fix steps 1, 2 and 4). A seek
/// up to [edgeTolerance] past the ring's edge is the engine's, which clamps
/// it to the edge while the reader fills the rest; so is any seek past the
/// edge when the edge is already within [edgeTolerance] of [latest] (the
/// ring reaches live, and a reopen could only land in the same place). And
/// while [settling] says a reopen has not landed yet, every seek is the
/// engine's and the scanner aims inside the ring: the window can still be
/// the last session's, and a place worked out on it would reopen the file
/// again at the wrong place.
class RecordingReach {
  const RecordingReach({
    required this.earliest,
    required this.reachBack,
    required this.goLive,
    this.latest,
    this.reachForward,
    this.settling,
  });

  /// How far past the ring's edge a seek still belongs to the ring. The
  /// same half minute as `LiveRecordingJoin.edgeTolerance` (pinned equal in
  /// test/playback/recording_reach_convergence_test.dart).
  static const Duration edgeTolerance = Duration(seconds: 30);

  final Duration Function() earliest;
  final Future<void> Function(Duration sessionTarget) reachBack;
  final Future<bool> Function() goLive;
  final Duration Function()? latest;
  final Future<void> Function(Duration sessionTarget)? reachForward;
  final bool Function()? settling;

  /// True while a reopen has not landed yet: the ring is the range.
  bool get isSettling => settling?.call() ?? false;
}

class AppleTvBackend
    implements PlayerBackend, PlayingFormatReporter, RunningPictureAdopter {
  AppleTvBackend(this._prefs) {
    _eventSub = _events.receiveBroadcastStream().listen(
      _handleEvent,
      onError: (_) {},
    );
    _prefs.addListener(_syncNativePreferences);
    ServerCertificateTrust.instance.revision.addListener(_syncAllowUntrustedTls);
    _syncNativePreferences();
    // The test remote's silent mode (diagnostic builds; only the test
    // remote switches it): the engine is sent 0 while it holds, and the asked level when
    // it ends. The app's one engine, so it is never removed.
    if (!kReleaseMode) {
      DebugOutputMute.addWire(
        () => unawaited(
          _invoke<void>('setVolume', {
            'volume': DebugOutputMute.volume(_volume),
          }),
        ),
      );
    }
  }

  static const _control = MethodChannel('moonfin/appletv_video_control');
  static const _events = EventChannel('moonfin/appletv_video_events');

  final UserPreferences _prefs;

  /// Bumped by every [play] and [stop], so a play still waiting out the
  /// Video Start Delay knows it was superseded.
  int _startGeneration = 0;

  StreamSubscription<dynamic>? _eventSub;

  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Duration _buffer = Duration.zero;

  /// What the engine holds demuxed ahead of the playhead (`bufferedAheadMs`
  /// in the state event). Unlike [buffer] it is meaningful on a live session.
  Duration _bufferedAhead = Duration.zero;

  /// The engine's own word that its clock is wedged (`clockWedgeSuspected`
  /// in the state event): armed and told to run, no hold, sound queued, the
  /// renderer fine, and still for 3 s. Evidence for the FROZEN rule's notice.
  bool _clockWedgeSuspected = false;

  /// Frames the engine has handed its renderer this session
  /// (`framesEnqueued` in the state event, the engine's
  /// `softwareHostFramesEnqueued`): grows on the software route only, 0 on
  /// Apple's player, and starts again at 0 with a new engine session. The
  /// failure controller's STOPPED rule reads it as "no new frame" once it
  /// has grown on a tune (`noteFramesEnqueued`). -1 until a state event has
  /// carried it (an older native side).
  int _framesEnqueued = -1;

  /// The source now playing has no picture (`mediaType: audio`). Its frame
  /// count is never sent on, so no rule that reads frames (STOPPED, PICTURE
  /// LOST) can take a sound-only programme for a picture that stopped.
  bool _playingAudioOnly = false;
  bool _isPlaying = false;
  bool _isBuffering = false;
  double _playbackSpeed = 1.0;
  double _volume = 100.0;
  double _audioDelaySeconds = 0.0;
  double _subtitleDelaySeconds = 0.0;
  bool _completed = false;
  SubtitleRendererMode _requestedSubtitleRendererMode =
      SubtitleRendererMode.native;

  int _textTrackCount = 0;
  bool _tracksKnown = false;
  int? _activeSubtitleTrackIndex;
  Completer<void>? _tracksReadyCompleter;
  List<EmbeddedCaptionTrack> _embeddedCaptionTracks = const [];
  List<LiveAudioTrack> _engineAudioTracks = const [];
  int? _engineAudioTrackId;
  String _engineSound = 'standard';
  bool _engineSoundRouting = false;
  final _tracksChangedController = StreamController<void>.broadcast();

  bool _disposed = false;

  /// What the native channel was last TOLD. Not the same thing as the
  /// preference: see [_syncEngineLogForwarding].
  bool? _engineLogForwarding;

  /// What `diagnosticLoggingEnabled` read on the last preference notification.
  /// Null until the constructor's own [_syncNativePreferences] seeds it.
  bool? _diagPrefLastSeen;
  String? _allowUntrustedTls;
  bool? _lookBehindSampler;
  bool _playerPresented = false;

  /// Latest live window from the engine, null until the first state tick of a
  /// live session (and reset to null when the session ends). Item-agnostic:
  /// any live source with a rewind ring reports here.
  final ValueNotifier<LiveWindowInfo?> liveWindow =
      ValueNotifier<LiveWindowInfo?>(null);

  /// Keeps an internet channel whose source delivers in bursts playing
  /// smoothly (the owner, 2026-09-27: the Air Force game stuttered every ten
  /// seconds). Fed every state tick; the live host starts a session on every
  /// tune and ends it when it goes. [LiveDeliveryOffset.shared] in the app;
  /// a test puts its own here.
  @visibleForTesting
  LiveDeliveryOffset liveOffset = LiveDeliveryOffset.shared;

  /// The wall clock [liveOffset] reads. A test puts a fake here.
  @visibleForTesting
  DateTime Function() liveOffsetClock = DateTime.now;

  /// What the engine's "Sharper picture" stage is doing for the open
  /// session, from the native `sharperPicture` event (every change of the
  /// engine's own status, so the detail line says what IS happening, not
  /// what the setting asked for). Null until the engine has said, and null
  /// again at teardown. See [SharperPictureStatus] and [sharperPictureLine].
  final ValueNotifier<SharperPictureStatus?> sharperPicture =
      ValueNotifier<SharperPictureStatus?>(null);

  /// What the engine has open: the picture that arrived, the range the
  /// screen shows, the soundtrack it opened (the native `playingFormat`
  /// event). Null while nothing is loaded. The library player's quality
  /// line reads it so it says what IS playing, not what the file could do
  /// (the owner, 2026-10-17; see [playingQualityLine]).
  @override
  final ValueNotifier<PlayingFormat?> playingFormat =
      ValueNotifier<PlayingFormat?>(null);

  /// Fires on every state tick (0.25 s, so 4 Hz) once position, duration and
  /// the live window have been updated. The scrubbing timeline and the
  /// transport scanner read the getters on each notification.
  final _TransportTicker _transportTicker = _TransportTicker();
  Listenable get transportChanges => _transportTicker;

  /// Stepped rewind / fast-forward over whatever is playing. Item-agnostic:
  /// live uses the ring, a file uses its duration. See [TransportScanner].
  late final TransportScanner scanner =
      TransportScanner(_AppleTvTransportTarget(this));

  /// See [RecordingReach]. Null except while the live host plays a
  /// recording it joined from a channel tune.
  RecordingReach? recordingReach;

  /// How far before the ring's start a seek has to be to leave the ring. A
  /// seek to the ring's start itself, or a hair before it after rounding, is
  /// the engine's to serve.
  static const Duration _reachSlack = Duration(seconds: 1);

  /// True when [position] is before what the engine's ring holds and the
  /// reach is not settling after a reopen ([RecordingReach.settling]).
  bool _beforeRing(Duration position) {
    if (recordingReach?.isSettling ?? false) return false;
    final start = liveWindow.value?.seekableStart;
    return start != null && position < start - _reachSlack;
  }

  /// True when [position] is past what the engine's ring holds and a joined
  /// recording's reach can take the viewer there ([RecordingReach.reachForward]).
  ///
  /// Not within [RecordingReach.edgeTolerance] of the edge (the reader fills
  /// that in seconds, and the engine clamps the seek to its edge meanwhile),
  /// not when the edge already reaches the reach's live point, and not while
  /// the reach is settling: each of those used to reopen the file at the
  /// edge of the small ring the last reopen gave back.
  bool _afterRing(Duration position) {
    final reach = recordingReach;
    if (reach?.reachForward == null || reach!.isSettling) return false;
    final end = liveWindow.value?.seekableEnd;
    if (end == null || position <= end + RecordingReach.edgeTolerance) {
      return false;
    }
    final latest = reach.latest?.call();
    return latest == null || latest - end > RecordingReach.edgeTolerance;
  }

  /// Classifies the engine lines Stage 0 needs out of the forwarded stream and
  /// re-emits them under `MTV-` prefixes. Needs this backend only for
  /// [maxRealRate] and [scanner]'s state; it is not given the method channel.
  late final Stage0Probe _stage0 = Stage0Probe(this);

  /// The engine's real forward-rate cap on its video routes
  /// (`maxSupportedRate`, 2.0 for video, 3.0 audio-only). Above it the
  /// scanner steps by seeks instead.
  static const double maxRealRate = 2.0;

  /// Stills for the scrub preview, drawn from the engine's own segment cache.
  late final AppleTvScrubStills scrubStills = AppleTvScrubStills(this);

  /// Whether the native session can serve cache-backed stills at all
  /// (`AetherEngine.supportsCacheBackedStills`). Refreshed on each state
  /// event so the overlay's preview affordance appears only once a native
  /// session is up, and disappears on a route that has no segment cache.
  bool _supportsScrubStills = false;
  bool get supportsScrubStills => _supportsScrubStills;

  /// One still from the buffer at [position] on the session axis, as JPEG
  /// bytes, or null when the buffer holds no picture there.
  ///
  /// This never seeks and never restarts the producer: the engine decodes
  /// from segment bytes already resident. A null is the ordinary "not
  /// available" answer for a stretch the cache has evicted or not yet
  /// produced, and callers must show the time alone rather than a
  /// placeholder.
  Future<Uint8List?> scrubStill(Duration position, {int maxWidth = 320}) async {
    if (!_supportsScrubStills) return null;
    // Before or past the ring (a joined recording's reach): nothing is held
    // there to decode, and the engine is not asked to guess.
    if (_beforeRing(position) || _afterRing(position)) return null;
    try {
      return await _control.invokeMethod<Uint8List>('scrubStill', {
        'positionMs': position.inMilliseconds,
        'maxWidth': maxWidth,
      });
    } catch (_) {
      return null;
    }
  }

  /// Real playback rate, clamped to what the route can play. 0 pauses the
  /// engine clock; prefer [pause] for that.
  Future<void> setRate(double rate) =>
      setPlaybackSpeed(rate.clamp(0.0, maxRealRate).toDouble());

  /// Jump forward by [by], never past the end: near the live edge this lands
  /// on the edge itself (so the engine re-joins live cleanly) and on a file
  /// it lands on the duration.
  Future<void> seekForward(Duration by) async {
    final w = liveWindow.value;
    final end = w?.seekableEnd ?? (duration > Duration.zero ? duration : null);
    final target = position + by;
    if (end != null && target >= end - TransportScanner.edgeStopMargin) {
      if (w?.isLive == true) {
        await seekToLiveEdge();
      } else {
        await seekTo(end);
      }
      return;
    }
    await seekTo(target);
  }

  /// Jump back by [by], never before the earliest retained point.
  Future<void> seekBackward(Duration by) async {
    final start = liveWindow.value?.seekableStart ?? Duration.zero;
    var target = position - by;
    if (target < start) target = start;
    await seekTo(target);
  }
  Timer? _audioDelayDebounce;

  final _positionStream = StreamController<Duration>.broadcast();
  final _durationStream = StreamController<Duration>.broadcast();
  final _bufferStream = StreamController<Duration>.broadcast();
  final _bufferedAheadStream = StreamController<Duration>.broadcast();
  final _clockWedgeSuspectedStream = StreamController<bool>.broadcast();
  final _framesEnqueuedStream = StreamController<int>.broadcast();
  final _playingStream = StreamController<bool>.broadcast();
  final _bufferingStream = StreamController<bool>.broadcast();
  final _completedStream = StreamController<bool>.broadcast();

  /// A frame of the source now loading is on the surface (surface mode only;
  /// the native `hasFirstFrameReadyForDisplay`, once per load).
  final _firstFrameStream = StreamController<void>.broadcast();
  Stream<void> get firstFrameStream => _firstFrameStream.stream;
  final _errorStream = StreamController<Map<String, dynamic>>.broadcast();
  final _userExitStream = StreamController<void>.broadcast();
  final _uiActionStream = StreamController<Map<String, dynamic>>.broadcast();

  @override
  Stream<Map<String, dynamic>> get errorStream => _errorStream.stream;

  Map<String, dynamic>? _lastSourcePayload;

  /// The payload [play] was last given, or null before the first one.
  ///
  /// Kept so the SAME source can be put back on the engine at a new
  /// position without asking the server for anything. Apple TV has one
  /// decoder, so showing anything else at all -- a Calm clip in place of an
  /// advert break -- means re-pointing this engine and then re-pointing it
  /// back, and the return must not depend on a PlaybackInfo round trip that
  /// can fail. See `lib/playback/calm_interlude.dart`.
  ///
  /// A copy, so a caller cannot edit what the engine was told.
  Map<String, dynamic>? get lastSourcePayload {
    final payload = _lastSourcePayload;
    return payload == null ? null : Map<String, dynamic>.from(payload);
  }

  /// Whether [replaySource] can honestly be expected to work.
  ///
  /// Only a plain static address qualifies. A transcode or remux URL is
  /// positioned on the server, so re-opening it at a different start lands
  /// the viewer somewhere else, or on a job the server has already reaped.
  /// A caller that cannot get back must not leave in the first place.
  bool get canReplaySource {
    final url = _lastSourcePayload?['url']?.toString() ?? '';
    if (url.isEmpty) return false;
    final lowered = url.toLowerCase();
    if (lowered.contains('.m3u8')) return false;
    if (lowered.contains('/master') || lowered.contains('/main.m3u8')) {
      return false;
    }
    return lowered.contains('static=true');
  }

  /// Puts [payload] back on the engine at [at], without touching anything
  /// the server holds.
  Future<void> replaySource(
    Map<String, dynamic> payload,
    Duration at,
  ) => play(payload, startPosition: at);

  Stream<void> get userExitStream => _userExitStream.stream;

  Stream<Map<String, dynamic>> get uiActionStream => _uiActionStream.stream;

  Future<T?> _invoke<T>(String method, [dynamic arguments]) async {
    if (_disposed) return null;
    try {
      return await _control.invokeMethod<T>(method, arguments);
    } on PlatformException catch (error) {
      _log(
        'Channel call $method failed code=${error.code}',
        level: LogLevel.error,
        error: error.message,
      );
      return null;
    } catch (error) {
      _log('Channel call $method failed', level: LogLevel.error, error: error);
      return null;
    }
  }

  void _log(String message, {LogLevel level = LogLevel.debug, Object? error}) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().playback(message, level: level, error: error);
  }

  /// The query carries the server token, so only the origin and path go in a
  /// report a user uploads.
  String _describeUrl(String url) {
    final parsed = Uri.tryParse(url);
    if (parsed == null) return 'unparsable url';
    final port = parsed.hasPort ? ':${parsed.port}' : '';
    return '${parsed.scheme}://${parsed.host}$port${parsed.path}';
  }

  /// When true, `present` creates the engine wrapper without presenting the
  /// full-screen player screen; the picture is then hosted by the
  /// `moonfin/aether_video` platform view wherever the Flutter tree puts it. The unified live TV
  /// overlay sets this before it tunes so its Flutter glass, pause info and
  /// guide draw over the same direct-play picture the player screen shows.
  /// Owned by whichever screen set it; reset it before handing playback to a
  /// screen that expects the player screen.
  bool surfaceMode = false;

  Future<void> _ensurePlayerPresented({bool audioOnly = false}) async {
    if (_disposed || _playerPresented) return;
    _playerPresented = true;
    await _invoke<void>('present', {
      'audioOnly': audioOnly,
      if (surfaceMode && !audioOnly) 'surface': true,
    });
  }


  Future<void> _dismissPlayer() async {
    if (!_playerPresented) return;
    _playerPresented = false;
    await _invoke<void>('dismiss');
  }

  Future<void> dismissPlayer() => _dismissPlayer();

  void _handleEvent(dynamic event) {
    if (_disposed || event is! Map) return;
    final map = event.map((k, v) => MapEntry(k.toString(), v));
    final eventType = map['event']?.toString();

    switch (eventType) {
      case 'state':
        _position = Duration(milliseconds: _toInt(map['positionMs']));
        _duration = Duration(milliseconds: _toInt(map['durationMs']));
        _buffer = Duration(milliseconds: _toInt(map['bufferedMs']));
        _bufferedAhead = Duration(milliseconds: _toInt(map['bufferedAheadMs']));
        _clockWedgeSuspected = map['clockWedgeSuspected'] == true;
        final frames = map['framesEnqueued'];
        _framesEnqueued = frames == null ? -1 : _toInt(frames);
        if (map['isLive'] == true) {
          final start = map['seekableStartMs'];
          final end = map['seekableEndMs'];
          final edge = Duration(milliseconds: _toInt(map['liveEdgeMs']));
          final behind = Duration(milliseconds: _toInt(map['behindLiveMs']));
          final seekableStart =
              start == null ? null : Duration(milliseconds: _toInt(start));
          final engineAtEdge = map['atLiveEdge'] != false;
          final scan = scanner.state.value;
          final step = liveOffset.onTick(LiveOffsetTick(
            now: liveOffsetClock(),
            edge: edge,
            position: _position,
            seekableStart: seekableStart,
            isBuffering: _toBool(map['isBuffering']),
            isPlaying: _toBool(map['isPlaying']),
            scanning: scan.isScanning || scan.isTravel,
            // THE CUSHION (LiveDeliveryOffset): what the engine holds past
            // the playhead, up to its newest data, on the two routes where
            // it says so ([_cushionRoute]).
            bufferedAhead: map.containsKey('bufferedAheadMs') && _cushionRoute
                ? _bufferedAhead
                : null,
          ));
          if (step != null) unawaited(_takeLiveOffsetStep(step));
          final zone = liveOffset.liveZone;
          liveWindow.value = LiveWindowInfo(
            isLive: true,
            liveEdge: edge,
            behindLive: behind,
            atLiveEdge:
                engineAtEdge || (zone > Duration.zero && behind <= zone),
            engineAtLiveEdge: engineAtEdge,
            liveZone: zone,
            seekableStart: seekableStart,
            seekableEnd:
                end == null ? null : Duration(milliseconds: _toInt(end)),
          );
        } else if (liveWindow.value != null) {
          liveWindow.value = null;
        }
        _isPlaying = _toBool(map['isPlaying']);
        _isBuffering = _toBool(map['isBuffering']);
        // Capability, not per-position availability: true once a native
        // session with a segment cache exists.
        _supportsScrubStills = _toBool(map['supportsScrubStills']);

        final completedNow =
            _duration > Duration.zero && _position >= _duration && !_isPlaying;
        if (completedNow != _completed) {
          _completed = completedNow;
          _completedStream.add(_completed);
        }

        _positionStream.add(_position);
        _durationStream.add(_duration);
        _bufferStream.add(_buffer);
        _bufferedAheadStream.add(_bufferedAhead);
        _clockWedgeSuspectedStream.add(_clockWedgeSuspected);
        if (_framesEnqueued >= 0 && !_playingAudioOnly) {
          _framesEnqueuedStream.add(_framesEnqueued);
        }
        _transportTicker.tick();
        _probeRate(map);
        _playingStream.add(_isPlaying);
        _bufferingStream.add(_isBuffering);
      case 'presented':
        _playerPresented = true;
      case 'firstFrame':
        _firstFrameStream.add(null);
      case 'dismissed':
        _playerPresented = false;
        _supportsScrubStills = false;
        liveWindow.value = null;
        _isPlaying = false;
        _isBuffering = false;
        _playingStream.add(false);
        _bufferingStream.add(false);
      case 'userExited':
        _userExitStream.add(null);
      // A Now Playing command whose meaning the screen decides: skip, fast
      // forward and rewind (begin and end), next and previous track, stop.
      // Sent by name since 2026-09-23 instead of as a native `seek` or
      // `next` (`.spec/REMOTE-COMMANDS-DESIGN.md` 4.6). Every screen reads
      // commands from the router, so this is their one way in; play, pause
      // and a scrubber position still arrive as the events below.
      case RemoteCommandWire.videoEvent:
        RemoteCommandRouter.instance.dispatchNative(map);
      // A Now Playing language option command: subtitles or audio on or off
      // from Siri, the iPhone and iPad Remote, or Control Center
      // (`lib/input/remote_language_option.dart`). The player on screen
      // applies it with its own Subtitles or Audio list.
      case LanguageOptionWire.videoEvent:
        RemoteCommandRouter.instance.dispatchLanguageOptionNative(map);
      case 'play':
      case 'pause':
        _uiActionStream.add(map.cast<String, dynamic>());
        // And to the router, as Now Playing commands. The film host keeps
        // answering these through [uiActionStream], exactly as before, and
        // reserves them in its handler; the live host had no subscription at
        // all until 2026-09-23 (a remote's Play and Pause reached nothing on
        // live TV) and takes them from here.
        RemoteCommandRouter.instance.dispatchNative({
          RemoteCommandWire.source: 'nowPlaying',
          RemoteCommandWire.name: eventType,
        });
      case 'seek':
      case 'next':
      case 'previous':
      case 'selectAudio':
      case 'selectSubtitle':
      case 'setSpeed':
      case 'setBitrate':
      case 'selectChannel':
      case 'openGuide':
      case 'toggleFavorite':
      case 'stillWatchingContinue':
      case 'stillWatchingStop':
      case 'nextUpPlay':
      case 'nextUpCancel':
      case 'nextUpDismiss':
      case 'skipSegment':
      case 'userSeeked':
      case 'searchSubtitles':
      case 'downloadSubtitle':
      case 'syncplayLeave':
      case 'syncplayIgnoreWait':
      case 'infoExpanded':
      case 'infoCollapsed':
        _uiActionStream.add(map.cast<String, dynamic>());
      case 'tracksChanged':
        _tracksKnown = true;
        _textTrackCount = _toInt(map['textTrackCount']);
        _embeddedCaptionTracks = EmbeddedCaptionTrack.listFromWire(
          map['closedCaptionTracks'],
        );
        // The engine's own soundtracks and the one playing, for the live
        // host's Audio list (lib/playback/live_audio_track.dart). Absent on
        // an older native build: the list stays empty and nothing is offered.
        _engineAudioTracks = LiveAudioTrack.listFromWire(map['audioTracks']);
        final audioTrack = map['audioTrack'];
        _engineAudioTrackId =
            audioTrack is int && audioTrack > 0 ? audioTrack : null;
        // The Sound choice in force in the player and whether it is routing
        // the soundtrack playing (lib/playback/live_sound.dart). Every load
        // starts at standard; absent on an older native build.
        _engineSound = map['sound']?.toString() ?? 'standard';
        _engineSoundRouting = map['soundRouting'] == true;
        if (_tracksReadyCompleter != null &&
            !_tracksReadyCompleter!.isCompleted) {
          _tracksReadyCompleter!.complete();
        }
        if (!_tracksChangedController.isClosed) {
          _tracksChangedController.add(null);
        }
      case 'completed':
        _completed = _toBool(map['completed']);
        _completedStream.add(_completed);
      case 'syncDelays':
        _audioDelaySeconds = _toInt(map['audioDelayMs']) / 1000.0;
        _subtitleDelaySeconds = _toInt(map['subtitleDelayMs']) / 1000.0;
      case 'sharperPicture':
        final next = SharperPictureStatus.fromWire(map.cast<String, dynamic>());
        if (next != sharperPicture.value) sharperPicture.value = next;
      case 'playingFormat':
        final next = PlayingFormat.fromWire(map.cast<String, dynamic>());
        if (next != playingFormat.value) playingFormat.value = next;
      case 'engineLog':
        _logEngineLine(map['line']);
      case 'playerError':
      case 'error':
        _logPlaybackError(map);
        _errorStream.add(map.cast<String, dynamic>());
        _isPlaying = false;
        _isBuffering = false;
        _completed = false;
        _playingStream.add(false);
        _bufferingStream.add(false);
        _completedStream.add(false);
    }
  }

  /// The preferences notify on every change, so each sync below guards its
  /// own flag and only a real change reaches the channel.
  void _syncNativePreferences() {
    _syncEngineLogForwarding();
    _syncAllowUntrustedTls();
    _syncLookBehindSampler();
    _syncNightMode();
  }

  /// Settings > Audio > Night Mode, sent when it changes so a programme open
  /// behind the settings (they open over the paused picture) hears it from
  /// the engine's next decoded audio. Every open carries it too ('nightMode').
  bool? _nightModeSent;
  void _syncNightMode() {
    final on = _prefs.get(UserPreferences.audioNightMode);
    if (on == _nightModeSent) return;
    final first = _nightModeSent == null;
    _nightModeSent = on;
    if (!first) unawaited(_invoke<void>('setNightMode', {'on': on}));
  }

  /// TWO STATES, SO TWO FIELDS, and they were one field until 2026-09-14.
  ///
  /// The bug that cost: [setEngineLogForwardingForSession] (the `/diag` arm the
  /// verification harness uses) sets `_engineLogForwarding` true without the
  /// preference moving. With one field, the next preference write anywhere in
  /// the app made this method read pref=false against cached=true, call that a
  /// change, and tear the handler back down. `AppleTvVideoChannel.swift:578-582`
  /// is `guard enabled else { EngineLog.handler = nil; return }`, so forwarding
  /// really did stop. A tune always writes a preference
  /// (live_tv_last_channel_store.dart:73, live_tv_recent_channels.dart:56), so
  /// the session arm died on the first tune, which is the exact moment it was
  /// armed for, and the failure looked like broken playback.
  ///
  /// The fix is to gate on the PREFERENCE moving rather than on a divergence
  /// from the channel, because a session override is a deliberate divergence
  /// and has to survive.
  void _syncEngineLogForwarding() {
    final enabled = _prefs.get(UserPreferences.diagnosticLoggingEnabled);
    if (enabled == _diagPrefLastSeen) return;
    _diagPrefLastSeen = enabled;
    if (enabled == _engineLogForwarding) return;
    _engineLogForwarding = enabled;
    _invoke<void>('setEngineLogForwarding', {'enabled': enabled});
  }

  void _logEngineLine(dynamic line) {
    if (line is! String || line.isEmpty) return;
    // Before _log, so a Stage 0 line and the raw line it was derived from land
    // in the buffer in that order and a reader can see what was classified.
    _stage0.note(line);
    _log(line);
  }

  /// The Stage 0 probe's route into the report a household member can actually
  /// send back.
  ///
  /// On the tvOS simulator the harness captures `debugPrint` through
  /// `log stream`, and that is where every other MTV- probe is read from. A
  /// real Apple TV has no `simctl spawn log stream`, and every device-only
  /// Stage 0 item ends up on a real Apple TV, so the probe also writes here:
  /// LogService's buffer, which `uploadToServer()` sends. Deliberately narrow
  /// (four matchers, all bounded) because that buffer holds 2000 entries.
  void stage0Log(String line) => _log(line);

  /// Turns engine log forwarding on for THIS SESSION ONLY, without writing the
  /// household's preference.
  ///
  /// The verification harness needs the engine's lines, and
  /// `UserPreferences.diagnosticLoggingEnabled` defaults false, so with the
  /// default nothing is forwarded and the Stage 0 probe never fires. Flipping
  /// the stored preference from a test harness and leaving it on afterwards is
  /// not acceptable: it is a household setting, and nobody asked for it. This
  /// sets the channel and the cached flag together, and a restart puts
  /// everything back.
  ///
  /// This comment used to say that moving the cached flag leaves
  /// [_syncEngineLogForwarding] "a consistent view". That was wrong in effect,
  /// and it is the sentence the 2026-09-14 revert bug hid behind: the cached
  /// flag is the CHANNEL's state, and the preference is a second state that
  /// needs its own field. `_diagPrefLastSeen` is that field.
  void setEngineLogForwardingForSession(bool enabled) {
    if (_engineLogForwarding == enabled) return;
    _engineLogForwarding = enabled;
    _invoke<void>('setEngineLogForwarding', {'enabled': enabled});
  }

  /// A native failure never reaches the server, so without this the report
  /// from a user whose playback didn't start shows only browsing.
  void _logPlaybackError(Map<dynamic, dynamic> map) {
    _log(
      'Native player error kind=${map['kind'] ?? 'unknown'} '
      'recoverable=${map['recoverable']}',
      level: LogLevel.error,
      error: map['message'],
    );
  }

  /// The engine streams over URLSession, which enforces system certificate
  /// trust that the Dart client bypasses through its bad certificate
  /// callback, so without this a self signed server browses fine and fails
  /// every playback.
  void _syncAllowUntrustedTls() {
    final enabled = _prefs.get(UserPreferences.allowSelfSignedCerts);
    // Only the saved servers' pinned certificates (security review
    // 2026-11-17, M2): the engine accepts an untrusted certificate only for a
    // pinned host and port with the same SHA-256, never for any host.
    final pins = enabled
        ? ServerCertificateTrust.instance.enginePins()
        : const <Map<String, Object>>[];
    final signature = '$enabled ${jsonEncode(pins)}';
    if (signature == _allowUntrustedTls) return;
    _allowUntrustedTls = signature;
    _invoke<void>('setAllowUntrustedTls', {'enabled': enabled, 'pins': pins});
  }

  /// Turns the bypass route's picture sampler on and off
  /// (`UserPreferences.liveTvLookBehindPicture`).
  ///
  /// Safe to send at any time, including before the native side implements
  /// it: `AppleTvVideoChannel` answers `result(nil)` before it dispatches and
  /// its switch ends in `default: break`, so an unknown method is a silent
  /// no-op, and [_invoke] swallows anything that does throw. So this can land
  /// ahead of the Swift half without an ordering dependency.
  void _syncLookBehindSampler() {
    final enabled = _prefs.get(UserPreferences.liveTvLookBehindPicture);
    if (enabled == _lookBehindSampler) return;
    _lookBehindSampler = enabled;
    _invoke<void>('setLookBehindSampler', {'enabled': enabled});
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  bool _toBool(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    return false;
  }

  /// True for an ordinary live channel: the native side gets no audio stream
  /// index and picks the track itself. False for a recording still being
  /// written and played as live (`growingSource`), whose server list is real.
  static bool liveChannelSendsNoAudioIndex(Map<dynamic, dynamic> payload) =>
      payload['isLive'] == true && payload['growingSource'] != true;

  String? _normalizeTrackLanguagePref(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    if (normalized.isEmpty || normalized == 'auto' || normalized == 'none') {
      return null;
    }
    return normalized;
  }

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    final payload = mediaItem is Map ? mediaItem : const <String, dynamic>{};
    final url = mediaItem is String
        ? mediaItem
        : payload['url']?.toString() ?? '';
    if (_disposed || url.isEmpty) return;
    // Settings > Advanced > Video Start Delay (films and episodes only). A
    // newer play or a stop during the wait supersedes this one.
    final startGeneration = ++_startGeneration;
    final startDelay = videoStartDelayFor(_prefs, payload);
    if (startDelay > Duration.zero) {
      _log('play waits ${startDelay.inMilliseconds} ms (Video Start Delay)');
      await Future<void>.delayed(startDelay);
      if (_disposed || startGeneration != _startGeneration) return;
    }

    final autoPlay = payload['autoPlay'] != false;

    final headers = payload['headers'] is Map
        ? (payload['headers'] as Map).map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          )
        : <String, String>{};

    final audioOnly =
        (payload['mediaType']?.toString() ?? 'video') == 'audio';
    _resetForNewSource();
    _playingAudioOnly = audioOnly;
    _log(
      'play ${_describeUrl(url)} live=${payload['isLive'] == true} '
      'audioOnly=$audioOnly startMs=${startPosition.inMilliseconds} '
      'headers=${(headers.keys.toList()..sort()).join(',')} '
      'autoPlay=$autoPlay',
    );
    await _ensurePlayerPresented(audioOnly: audioOnly);

    // The volume this source opens at is the programme's own: a menu's or
    // the age limit's mute held for a programme that has ended ends here,
    // so a new programme never inherits it (the owner, 2026-11-10 21:08: Home
    // over N.5 at 0, the channel's host gone under the panel, and the
    // recording chosen next opened silent). The native side gives this
    // volume to the player before the route is chosen, so the AVPlayer
    // route and the software route open at it alike.
    final opening = EngineVolume.instance.openLevel();
    if (opening != null) _volume = opening;

    // Remembered before the call, so a source that fails to open is still
    // the one this engine was last pointed at. See [lastSourcePayload].
    _lastSourcePayload = mediaItem is Map
        ? Map<String, dynamic>.from(payload)
        : <String, dynamic>{'url': url};

    await _invoke<void>(
      'setSource',
      _sourceArgs(
        payload: payload,
        url: url,
        headers: headers,
        autoPlay: autoPlay,
        startPosition: startPosition,
        audioOnly: audioOnly,
      ),
    );
  }

  /// The grid picture or small picture [picture], running on its own
  /// engine, becomes this player's (the owner 2026-11-14, "stay connected"): the
  /// native side moves that engine onto the big picture's surface, with its
  /// Now Playing, captions and failure watch, and stops the engine that was
  /// here.
  /// Nothing is loaded: [mediaPayload] is remembered as the source, as
  /// [play] remembers it, for the engine's later reloads. False, and nothing
  /// changed, when the native side cannot (the picture has not drawn, or is
  /// gone, or an older build has no such call).
  @override
  Future<({bool adopted, bool handedBack})> adoptRunning(
    Map<String, dynamic> mediaPayload, {
    required RunningPicture picture,
    RunningPicture? handBackTo,
  }) async {
    const refused = (adopted: false, handedBack: false);
    final url = mediaPayload['url']?.toString() ?? '';
    if (_disposed || url.isEmpty) return refused;
    final headers = mediaPayload['headers'] is Map
        ? (mediaPayload['headers'] as Map).map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          )
        : <String, String>{};
    final audioOnly =
        (mediaPayload['mediaType']?.toString() ?? 'video') == 'audio';
    if (audioOnly) return refused;
    await _ensurePlayerPresented();
    // The volume is left as it is on both sides: the adopted engine keeps
    // its own (the heard picture's sound goes on without a gap), and the
    // grid or two pictures gives the big picture its level once the hand
    // over has answered, as after any change of picture.
    final args = _sourceArgs(
      payload: mediaPayload,
      url: url,
      headers: headers,
      autoPlay: true,
      startPosition: Duration.zero,
      audioOnly: false,
    )
      ..['picture'] = picture.kind
      ..['slot'] = picture.slot;
    if (handBackTo != null) {
      args
        ..['handBackTo'] = handBackTo.kind
        ..['handBackSlot'] = handBackTo.slot;
    }
    final answer = await _invoke<Object?>('adoptPicture', args);
    // An older native side answers a bare bool (no hand-back).
    final adopted = answer is Map ? answer['adopted'] == true : answer == true;
    final handedBack =
        adopted && answer is Map && answer['handedBack'] == true;
    _log('adopt ${picture.tag} ${_describeUrl(url)} '
        'live=${mediaPayload['isLive'] == true} adopted=$adopted '
        'handedBack=${handedBack ? handBackTo?.tag : '-'}');
    if (!adopted) return refused;
    _resetForNewSource();
    _lastSourcePayload = Map<String, dynamic>.from(mediaPayload);
    return (adopted: true, handedBack: handedBack);
  }

  /// What a new source starts clean of: [play]'s, and [adoptRunning]'s.
  void _resetForNewSource() {
    _completed = false;
    _tracksKnown = false;
    _textTrackCount = 0;
    _activeSubtitleTrackIndex = null;
    _tracksReadyCompleter = null;
    _embeddedCaptionTracks = const [];
    _engineAudioTracks = const [];
    _engineAudioTrackId = null;
    _engineSound = 'standard';
    _engineSoundRouting = false;

    // A new session always starts at 1x. The remembered speed used to ride
    // into the next tune through the setSource payload, so a fast-forward
    // left on one channel made the next channel stutter at 2x (measured
    // 2026-09-12).
    scanner.reset();
    _playbackSpeed = 1.0;
    // The same for the position. It was the last session's until the new
    // one's first state event, and PlaybackManager reports a stop at the
    // largest position it can see, so a channel left before its first frame
    // was reported to Jellyfin at the previous channel's place ("stopped
    // playback of CALM! TV at 331485ms", the number the channel before it had
    // stopped at). A start position is the manager's to remember
    // (_lastKnownPosition), not this.
    _position = Duration.zero;
    // The Stage 0 verdicts belong to the session that produced them, and this
    // is the block where a new session starts clean. Without this they were
    // process-lifetime, because this backend is a registerSingleton
    // (di/modules/playback_module.dart:293) and the probe is `late final` on
    // it: a channel-A deinterlace fallback verdict was still being asserted for
    // channel B, and only the first transport-caps line of the whole app run
    // was ever emitted.
    _stage0.resetSession();
  }

  /// The `setSource` arguments for [payload] (also what `adoptPicture`
  /// carries: the source the adopted engine is playing, remembered for its
  /// later reloads).
  Map<String, Object?> _sourceArgs({
    required Map<dynamic, dynamic> payload,
    required String url,
    required Map<String, String> headers,
    required bool autoPlay,
    required Duration startPosition,
    required bool audioOnly,
  }) {
    return <String, Object?>{
      'url': url,
      'headers': headers,
      'autoPlay': autoPlay,
      'startPositionMs': startPosition.inMilliseconds,
      'container': payload['container']?.toString(),
      'videoRangeType': payload['videoRangeType']?.toString(),
      'videoCodec': payload['videoCodec']?.toString(),
      'videoDvProfile': payload['videoDvProfile'],
      'videoFrameRate': payload['videoFrameRate'],
      'videoWidth': payload['videoWidth'],
      'videoHeight': payload['videoHeight'],
      'audioCodec': payload['audioCodec']?.toString(),
      'audioProfile': payload['audioProfile']?.toString(),
      'audioChannels': payload['audioChannels'],
      // A live channel sends no stream index: the manager's is the server's
      // `MediaStreams` Index, and on live television that list is not the
      // stream's (one audio stream, no language, for every antenna channel
      // measured 2026-10-04, two of which carry a Spanish service). The
      // engine opens by language instead (`preferredAudioLanguage` below)
      // and otherwise on the broadcaster's main programme. A recording
      // played as live over its growing file keeps its index: its list is
      // the server's probe of the whole file and the manager chose from it.
      'audioStreamIndex': liveChannelSendsNoAudioIndex(payload)
          ? -1
          : (payload['audioStreamIndex'] as num?)?.toInt() ?? -1,
      'isLive': payload['isLive'] == true,
      // CALM! TV's startup cushion (GuideChannel.liveStartupCushionSeconds),
      // put on live payloads by PlaybackManager.livePayloadExtras; null for
      // every other channel, which keeps the engine's ordinary start.
      'liveStartupCushionSeconds':
          (payload['liveStartupCushionSeconds'] as num?)?.toDouble(),
      // Away from home (round 12, DIAG-PHONE-CELLULAR 4.4): how far behind
      // live the player holds, and keeps ahead (PlaybackManager puts it on
      // an away live start); null everywhere else.
      for (final key in awayLiveHoldPayloadKeys)
        key: payload['isLive'] == true ? (payload[key] as num?)?.toDouble() : null,
      // An internet channel this run has learned delivers in bursts: the
      // engine seals a target duration of at least this into the stream, so
      // the player joins three deliveries behind the newest data and expects
      // a playlist that moves this rarely (LiveDeliveryOffset). Null for
      // every other channel and every other session.
      'liveTargetDurationFloorSeconds': payload['isLive'] == true
          ? liveOffset.targetDurationHintSeconds
          : null,
      // A recording still being written, played as a live session over its
      // own growing file (timeshift Design R; LiveRecordingSource puts these
      // on the payload). The wrapper reads them only with isLive true: the
      // ring's length is the booked length, its byte budget is what the
      // device answered to recordingSourceBudgetBytes, and the opening byte
      // is the head-start or resume cut. Absent on every other payload.
      'growingSource': payload['growingSource'] == true,
      'recordingBookedMs': (payload['recordingBookedMs'] as num?)?.toInt(),
      'recordingByteBudget': (payload['recordingByteBudget'] as num?)?.toInt(),
      'recordingInitialByteOffset':
          (payload['recordingInitialByteOffset'] as num?)?.toInt(),
      // A joined recording only: how far the reader may run ahead of the
      // viewer (LiveRecordingJoin.readAhead). Absent, the reader runs to the
      // file's end as a recording opened from Recordings needs.
      'recordingReadAheadMs':
          (payload['recordingReadAheadMs'] as num?)?.toInt(),
      'mediaType': payload['mediaType']?.toString() ?? 'video',
      'normalizationGainDb': (payload['normalizationGainDb'] as num?)?.toDouble(),
      'dolbyVisionFallbackBehavior':
          _prefs.get(UserPreferences.dolbyVisionFallbackBehavior).name,
      // "Sharper picture" (tvOS 27 plan E2): 'automatic' or 'off', read at
      // each open so a change in Settings applies from the next programme.
      // The engine decides per source whether it can actually do anything
      // and says so in its MTV-SR probe line.
      'sharperPicture': _prefs.get(UserPreferences.sharperPictureMode).name,
      // Night Mode (Settings > Audio): the engine softens loud passages.
      'nightMode': _prefs.get(UserPreferences.audioNightMode),
      // A language the household chose for this channel before
      // (liveAudioLanguagePayloadKey, put on live payloads by
      // PlaybackManager.livePayloadExtras) comes first; then the stream's
      // own; then the household's default.
      'preferredAudioLanguage': _normalizeTrackLanguagePref(
        payload[liveAudioLanguagePayloadKey]?.toString() ??
            payload['preferredAudioLanguage']?.toString() ??
            _prefs.get(UserPreferences.defaultAudioLanguage),
      ),
      'preferredTextLanguage': _normalizeTrackLanguagePref(
        payload['preferredTextLanguage']?.toString() ??
            _prefs.get(UserPreferences.defaultSubtitleLanguage),
      ),
      'speed': _playbackSpeed,
      'volume': DebugOutputMute.volume(_volume),
      'audioDelayMs': (_audioDelaySeconds * 1000).round(),
      'subtitleDelayMs': (_subtitleDelaySeconds * 1000).round(),
      'subtitleRendererMode': _modeToWire(_requestedSubtitleRendererMode),
      'forceSubtitlesDisabledOnStart':
          !audioOnly && _prefs.get(UserPreferences.subtitleMode) == SubtitleMode.none,
    };
  }

  @override
  Future<void> resume() async {
    await _ensurePlayerPresented();
    // Play always means 1x: end a stepped scan (it parked the engine) and
    // clear a real 2x, otherwise the host's remembered rate comes back.
    if (scanner.state.value.isScanning) {
      await scanner.stop(resume: false);
    } else if (_playbackSpeed != 1.0) {
      await setPlaybackSpeed(1.0);
    }
    await _invoke<void>('play');
  }

  @override
  Future<void> pause() async {
    // A viewer's pause is not a scan step: drop any 2x so the resume is 1x.
    if (!scanner.state.value.byStepping && _playbackSpeed != 1.0) {
      scanner.reset();
      await setPlaybackSpeed(1.0);
    }
    await _invoke<void>('pause');
  }

  @override
  Future<void> stop() async {
    _startGeneration++;
    await _invoke<void>('stop');
    if (_isPlaying) {
      _isPlaying = false;
      _playingStream.add(false);
    }
  }

  /// Jump to the live edge of the current live session. No-op otherwise.
  /// Ends any scan and returns to 1x first, so the edge is joined at normal
  /// speed with sound.
  Future<void> seekToLiveEdge() async {
    final scan = scanner.state.value;
    if (scan.isScanning || scan.isTravel || _playbackSpeed != 1.0) {
      // Do not commit the held position: the very next call seeks to the
      // live edge, and committing first would spend a producer restart on a
      // picture nobody sees.
      await scanner.stop(resume: false, commit: false);
    }
    // A joined recording whose reader is still catching up: the ring's edge
    // is short of live, and the host reopens the file at live instead.
    final reach = recordingReach;
    if (reach != null && await reach.goLive()) return;
    await _seekToLiveOrHold();
  }

  /// THE CUSHION (LiveDeliveryOffset) reads `bufferedAheadMs` as "up to the
  /// newest data the engine holds" only where that is what it is: the
  /// software route (its ring's newest packet) and the loopback route
  /// (AVPlayer's buffer plus the segment cache above it). On the AVPlayer
  /// bypass it is AVPlayer's own forward buffer, so nothing is read there,
  /// nor before the engine has said its route.
  bool get _cushionRoute {
    final route = playingFormat.value?.route;
    return route == 'software' || route == 'loopback';
  }

  /// The engine's own jump to the ring's edge, never handed to
  /// [recordingReach]: the live host's landing after it opened a joined
  /// recording at live.
  Future<void> seekToRingEdge() async {
    await _seekToLiveOrHold();
  }

  /// Live: the engine's edge, or on a channel held behind it to play
  /// smoothly ([liveOffset]), the hold. "As close to live as plays
  /// smoothly".
  Future<void> _seekToLiveOrHold() async {
    final now = liveOffsetClock();
    final w = liveWindow.value;
    // The newest data the engine holds, from the last state tick (THE
    // CUSHION, LiveDeliveryOffset): only while it says it holds some.
    final newest = _cushionRoute && _bufferedAhead > Duration.zero
        ? _position + _bufferedAhead
        : null;
    final target = w == null || !w.isLive
        ? null
        : liveOffset.liveTarget(
            edge: w.liveEdge,
            seekableStart: w.seekableStart,
            newest: newest,
          );
    if (target == null) {
      liveOffset.noteSeek(now);
      await _invoke<void>('seekToLiveEdge');
      return;
    }
    if (liveOffset.liveTargetIsCushion) {
      // Already as close to live as plays smoothly: Live never moves the
      // picture back.
      if (target <= _position) {
        mtvProbe('MTV-LIVEOFFSET live: already at the cushion '
            '(position=${_position.inMilliseconds}ms '
            'newest=${newest?.inMilliseconds}ms)');
        return;
      }
      liveOffset.noteSeek(now);
      mtvProbe('MTV-LIVEOFFSET live at the cushion: '
          '${LiveDeliveryOffset.liveCushion.inSeconds}s short of the newest '
          'data (edge=${w!.liveEdge.inMilliseconds}ms '
          'newest=${newest?.inMilliseconds}ms '
          'target=${target.inMilliseconds}ms) ${liveOffset.describe()}');
      await _invoke<void>('seek', {'positionMs': target.inMilliseconds});
      return;
    }
    liveOffset.notePlaced(now);
    mtvProbe('MTV-LIVEOFFSET live at the hold: '
        '${liveOffset.hold.inSeconds}s behind the edge '
        '(edge=${w!.liveEdge.inMilliseconds}ms '
        'target=${target.inMilliseconds}ms) ${liveOffset.describe()}');
    await _invoke<void>('seek', {'positionMs': target.inMilliseconds});
  }

  /// A step [liveOffset] asked for on a state tick. Straight to the engine,
  /// inside the ring by construction, so never handed to [recordingReach].
  Future<void> _takeLiveOffsetStep(LiveOffsetStep step) async {
    final target = step.target;
    if (step.reopen || target == null) {
      final reopen = liveOffset.reopenHandler;
      mtvProbe('MTV-LIVEOFFSET ${step.reason} ${liveOffset.describe()}');
      if (reopen != null) await reopen();
      return;
    }
    mtvProbe('MTV-LIVEOFFSET ${step.reason}: seek to '
        '${target.inMilliseconds}ms from ${_position.inMilliseconds}ms '
        '${liveOffset.describe()}');
    await _invoke<void>('seek', {'positionMs': target.inMilliseconds});
  }

  @override
  Future<void> seekTo(Duration position) async {
    liveOffset.noteSeek(liveOffsetClock());
    // Before the ring on a joined recording: the file still has it, and the
    // host reopens there. Past the ring's edge on one whose reader is held
    // behind live: the same, forwards. Every other seek is the engine's.
    final reach = recordingReach;
    if (reach != null && _beforeRing(position)) {
      await reach.reachBack(position);
      return;
    }
    final forward = reach?.reachForward;
    if (forward != null && _afterRing(position)) {
      await forward(position);
      return;
    }
    await _invoke<void>('seek', {'positionMs': position.inMilliseconds});
  }

  /// The recording being played as a live session is no longer expected to
  /// grow (its timer has ended): the engine drains what it holds to the true
  /// end and ends the way any recording does (`AetherEngine
  /// .withdrawGrowingSource`). A no-op on any other session, and safe to
  /// call more than once.
  Future<void> withdrawGrowingSource() async {
    await _invoke<void>('withdrawGrowingSource');
  }

  /// How many bytes the device will give a recording's ring right now
  /// (2 h at 10 Mbps, under a quarter of the tmp volume's free space), or
  /// null when it cannot say or the room is too small to be worth it. Asked
  /// BEFORE the route is chosen, so a device with no room goes down today's
  /// path with nothing said (TIVO-DESIGN-PRINCIPLES rule 13).
  Future<int?> recordingSourceBudgetBytes() async {
    final value = await _invoke<dynamic>('recordingSourceBudget');
    return value is num ? value.toInt() : null;
  }

  Duration? _rateProbePos;
  DateTime? _rateProbeAt;
  /// TEMPORARY PROBE: once a second, the rate the app asked for, the rate the
  /// wrapper reports, the speed the playhead is really moving at (position
  /// delta over wall time) and the scan state. Lets "still fast forwarding"
  /// be read from the log rather than the picture.
  void _probeRate(Map<String, dynamic> map) {
    final now = DateTime.now();
    final prevAt = _rateProbeAt;
    final prevPos = _rateProbePos;
    if (prevAt != null && now.difference(prevAt) < const Duration(seconds: 1)) {
      return;
    }
    double? measured;
    if (prevAt != null && prevPos != null && _isPlaying) {
      final dt = now.difference(prevAt).inMicroseconds;
      if (dt > 0) {
        measured = (_position - prevPos).inMicroseconds / dt;
      }
    }
    _rateProbeAt = now;
    _rateProbePos = _position;
    final wrapperRate = map['rate'];
    final scan = scanner.state.value;
    final interesting = _playbackSpeed != 1.0 ||
        scan.isScanning ||
        (measured != null && (measured - 1.0).abs() > 0.25 && _isPlaying);
    if (interesting) {
      mtvProbe('MTV-RATE asked=$_playbackSpeed wrapper=$wrapperRate '
          'measured=${measured?.toStringAsFixed(2)} playing=$_isPlaying '
          'scan=$scan pos=${_position.inMilliseconds}ms');
    }
  }

  @override
  Duration get position => _position;

  @override
  Duration get duration => _duration;

  @override
  Duration get buffer => _buffer;

  /// What the engine holds demuxed ahead of the playhead, on every route
  /// and on live sessions too (where [buffer] is always zero). Fed to the
  /// failure controller's FROZEN rule (`noteBufferedAhead`).
  Duration get bufferedAhead => _bufferedAhead;
  Stream<Duration> get bufferedAheadStream => _bufferedAheadStream.stream;

  /// The engine's own word that its clock is wedged (see
  /// [_clockWedgeSuspected]); false on every route but the software one.
  /// Fed to the failure controller's FROZEN rule (`noteClockWedgeSuspected`).
  bool get clockWedgeSuspected => _clockWedgeSuspected;
  Stream<bool> get clockWedgeSuspectedStream =>
      _clockWedgeSuspectedStream.stream;

  /// See [_framesEnqueued]. Fed to the failure controller's STOPPED rule
  /// (`noteFramesEnqueued`); silent while the native side does not send it.
  int get framesEnqueued => _framesEnqueued;
  Stream<int> get framesEnqueuedStream => _framesEnqueuedStream.stream;

  /// The viewer's pause and play, made by the app without the viewer, for a
  /// picture that stopped while the engine went on saying it plays (the
  /// failure controller's STOPPED rule, step 1). The engine's `pause()` stops
  /// the software route's master clock and its `play()` sets the rate again
  /// (`SoftwarePlaybackHost.play` restores `lastRate` only after a pause),
  /// which is what brought the owner's stopped antenna picture back on 2026-11-14.
  /// Straight to the native side, not through [pause] and [resume]: the
  /// playback speed and any scan are left exactly as they are.
  Future<void> kickInPlace() async {
    _log(
      'MTV-STOP kick: pause and play in place '
      'position=${_position.inMilliseconds}ms '
      'wedge=${_clockWedgeSuspected ? 1 : 0} frames=$_framesEnqueued',
    );
    await _invoke<void>('pause');
    await _invoke<void>('play');
  }

  @override
  bool get isPlaying => _isPlaying;

  @override
  bool get isBuffering => _isBuffering;

  @override
  double get playbackSpeed => _playbackSpeed;

  @override
  Stream<Duration> get positionStream => _positionStream.stream;

  @override
  Stream<Duration> get durationStream => _durationStream.stream;

  @override
  Stream<Duration> get bufferStream => _bufferStream.stream;

  @override
  Stream<bool> get playingStream => _playingStream.stream;

  @override
  Stream<bool> get bufferingStream => _bufferingStream.stream;

  @override
  Stream<bool> get completedStream => _completedStream.stream;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) {
    final maxBitrate = UserPreferences.streamingCeilingMbps;
    final maxResolution = UserPreferences.maxVideoResolution.defaultValue;
    final audioCapabilityProfile = _prefs.detectedAudioCapabilities;

    return DeviceProfileBuilder.build(
      // Was accepted and dropped on the floor until 2026-09-12, which is why
      // asking the server to transcode never actually made it do so.
      forceTranscode: useProgressiveTranscode,
      maxBitrateMbps: maxBitrate,
      audioCapabilityProfile: audioCapabilityProfile,
      audioFallbackCodec: _prefs.resolveAudioFallbackCodec(),
      ac3PassthroughEnabled: _prefs.resolveAc3PassthroughEnabled(),
      eac3PassthroughEnabled: _prefs.resolveEac3PassthroughEnabled(),
      dtsCorePassthroughEnabled: _prefs.resolveDtsCorePassthroughEnabled(),
      trueHdPassthroughEnabled: _prefs.resolveTrueHdPassthroughEnabled(),
      downmixToStereo: _prefs.get(UserPreferences.downmixToStereo),
      // AetherEngine plays every advertised audio codec: AAC/AC3/EAC3(+JOC
      // Atmos)/FLAC/ALAC are stream-copied intact, and TrueHD/DTS/MP3/Opus/
      // Vorbis/PCM are bridged to EAC3 or FLAC on-device, so stereo routes
      // never need a server-side audio transcode.
      universalAudioDecode: true,
      maxResolution: maxResolution,
      pgsDirectPlay: _prefs.get(UserPreferences.pgsDirectPlay),
      assDirectPlay: _prefs.get(UserPreferences.assDirectPlay),
      supportsAvc: PlatformDetection.supportsAvc,
      supportsAvcHigh10: PlatformDetection.supportsAvcHigh10,
      avcMainLevel: PlatformDetection.avcMainLevel,
      avcHigh10Level: PlatformDetection.avcHigh10Level,
      supportsHevc: PlatformDetection.supportsHevc,
      supportsHevcMain10: PlatformDetection.supportsHevcMain10,
      transcodeHevcAllowed: serverAllowsHevcTranscode(),
      hevcRequiresFmp4Hls: true,
      hlsAudioForAvFoundation: true,
      // Routes around a server-side defect that would land an ATSC 3.0
      // channel with a picture and no sound. See the parameter's note in
      // device_profile_builder.dart; the short version is that the server's
      // own AC-4 sample-rate workaround is case sensitive and misses a
      // broadcast, and asking for a rate bypasses it.
      pinTranscodeAudioTo48k: true,
      hevcMainLevel: PlatformDetection.hevcMainLevel,
      supportsHevcDolbyVision: PlatformDetection.supportsHevcDolbyVision,
      supportsHevcDolbyVisionEl: PlatformDetection.supportsHevcDolbyVisionEl,
      supportsHevcHdr10: PlatformDetection.supportsHevcHdr10,
      supportsHevcHdr10Plus: PlatformDetection.supportsHevcHdr10Plus,
      supportsAv1: PlatformDetection.supportsAv1,
      supportsAv1Main10: PlatformDetection.supportsAv1Main10,
      supportsAv1DolbyVision: PlatformDetection.supportsAv1DolbyVision,
      supportsAv1Hdr10: PlatformDetection.supportsAv1Hdr10,
      supportsAv1Hdr10Plus: PlatformDetection.supportsAv1Hdr10Plus,
      supportsVc1: PlatformDetection.supportsVc1,
      maxResolutionAvcWidth: PlatformDetection.maxResolutionAvcWidth,
      maxResolutionAvcHeight: PlatformDetection.maxResolutionAvcHeight,
      maxResolutionHevcWidth: PlatformDetection.maxResolutionHevcWidth,
      maxResolutionHevcHeight: PlatformDetection.maxResolutionHevcHeight,
      maxResolutionAv1Width: PlatformDetection.maxResolutionAv1Width,
      maxResolutionAv1Height: PlatformDetection.maxResolutionAv1Height,
      maxResolutionVc1Width: PlatformDetection.maxResolutionVc1Width,
      maxResolutionVc1Height: PlatformDetection.maxResolutionVc1Height,
      supportsDvProfile5: PlatformDetection.supportsDoViProfile5,
      // AetherEngine converts P7 (dual-layer) to P8.1 per-packet via libdovi,
      // so P7 direct play no longer depends on a native-decode preference.
      supportsDvProfile7: PlatformDetection.supportsDoViProfile7,
      supportsDvProfile8: PlatformDetection.supportsDoViProfile8,
      knownHevcDoviHdr10PlusBug: PlatformDetection.knownHevcDoviHdr10PlusBug,
      allowDolbyVisionProfile7ElDirectPlay:
          KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
            behavior: _prefs.get(
              UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
            ),
            // Auto otherwise falls through to a model list that no Apple
            // device is on, so every P7 title transcodes on hardware that
            // can play it.
            hasHardwareDolbyVisionDecoder:
                PlatformDetection.supportsDoViProfile7,
          ),
    );
  }

  Future<void> setUiMetadata({
    required String topTitle,
    required String topSubtitle,
    required List<Map<String, dynamic>> chapters,
    required bool hasPrevious,
    required bool hasNext,
    required int skipForwardMs,
    required int skipBackMs,
    required List<Map<String, dynamic>> audioTracks,
    required List<Map<String, dynamic>> subtitleTracks,
    String logoUrl = '',
    List<Map<String, dynamic>> streamInfoSections = const [],
    Map<String, dynamic>? trickplay,
    bool hasCast = false,
    List<Map<String, dynamic>> castPeople = const [],
    Map<String, dynamic>? pauseMeta,
    int selectedBitrateMbps = -1,
    bool canFavorite = false,
    bool isFavorite = false,
    bool canDownloadSubtitles = false,
    Map<String, dynamic>? syncPlay,
    bool isLive = false,
    Map<String, dynamic>? liveProgram,
    String liveChannelNumber = '',
    List<Map<String, dynamic>> channelList = const [],
    List<Map<String, dynamic>> streamStats = const [],
    List<String>? osdButtons,
    Map<String, Object?>? nowPlaying,
  }) async {
    await _invoke<void>('setUiMetadata', {
      'topTitle': topTitle,
      'topSubtitle': topSubtitle,
      'chapters': chapters,
      'hasPrevious': hasPrevious,
      'hasNext': hasNext,
      'skipForwardMs': skipForwardMs,
      'skipBackMs': skipBackMs,
      'audioTracks': audioTracks,
      'subtitleTracks': subtitleTracks,
      'logoUrl': logoUrl,
      'streamInfoSections': streamInfoSections,
      'trickplay': ?trickplay,
      'hasCast': hasCast,
      'castPeople': castPeople,
      'pauseMeta': ?pauseMeta,
      'selectedBitrateMbps': selectedBitrateMbps,
      'canFavorite': canFavorite,
      'isFavorite': isFavorite,
      'canDownloadSubtitles': canDownloadSubtitles,
      'syncPlay': ?syncPlay,
      'isLive': isLive,
      'liveProgram': ?liveProgram,
      'liveChannelNumber': liveChannelNumber,
      'channelList': channelList,
      'streamStats': streamStats,
      // The buttons the user left switched on, in their order. A caller with
      // no row to arrange leaves this out, which reads as no opinion rather
      // than as everything switched off.
      'osdButtons': ?osdButtons,
      // The system Now Playing card's picture, collection and identifiers
      // (lib/playback/now_playing_metadata.dart). Separate from `logoUrl`,
      // which is the logo the live player draws in its own header. Left out
      // by a caller with nothing to add, which keeps the card as it was.
      'nowPlaying': ?nowPlaying,
    });
  }

  Future<void> showNextUp({
    required String title,
    required String episodeInfo,
    required String imageUrl,
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  }) async {
    await _invoke<void>('showNextUp', {
      'title': title,
      'episodeInfo': episodeInfo,
      'imageUrl': imageUrl,
      'isMinimal': isMinimal,
      'countdownStyle': countdownStyle,
      'timeoutMs': timeoutMs,
    });
  }

  Future<void> hideNextUp() async {
    await _invoke<void>('hideNextUp');
  }

  /// Returns whether the native modal actually presented so the caller can
  /// fail open instead of waiting on a prompt that never appeared.
  Future<bool> showStillWatching() async {
    final presented = await _invoke<bool>('showStillWatching');
    return presented ?? false;
  }

  Future<void> showSkipSegment(
    String label, {
    required String countdownStyle,
    required int segmentStartMs,
    required int segmentEndMs,
  }) async {
    await _invoke<void>('showSkipSegment', {
      'label': label,
      'countdownStyle': countdownStyle,
      'segmentStartMs': segmentStartMs,
      'segmentEndMs': segmentEndMs,
    });
  }

  Future<void> hideSkipSegment() async {
    await _invoke<void>('hideSkipSegment');
  }

  Future<void> showRemoteSubtitles(List<Map<String, dynamic>> results) async {
    await _invoke<void>('showRemoteSubtitles', {'results': results});
  }

  Future<void> showSubtitleProgress(String message) async {
    await _invoke<void>('showSubtitleProgress', {'message': message});
  }

  /// Pass a message to leave the viewer with something to acknowledge, or null
  /// when the subtitle arrived and the progress alert can just go away.
  Future<void> hideSubtitleProgress({String? message}) async {
    await _invoke<void>('hideSubtitleProgress', {'message': message});
  }

  Future<void> setThemeConfig({
    required bool isGlass,
    required int accentARGB,
    required int surfaceARGB,
    required int onSurfaceARGB,
    required int rangeProgressARGB,
    required int rangeTrackARGB,
  }) async {
    await _invoke<void>('setThemeConfig', {
      'isGlass': isGlass,
      'accent': accentARGB,
      'surface': surfaceARGB,
      'onSurface': onSurfaceARGB,
      'rangeProgress': rangeProgressARGB,
      'rangeTrack': rangeTrackARGB,
    });
  }

  /// The Stage 2 detail panel's content for the item on screen, assembled by
  /// `PlaybackInfo.toChannelPayload` so the native panel shows the same words
  /// as the Flutter one. The native side keeps it until the next push and
  /// applies it in place if the panel is open.
  Future<void> setPlaybackInfo(Map<String, dynamic> payload) async {
    await _invoke<void>('setPlaybackInfo', payload);
  }

  /// Folds the native detail panel back to the status bar (spec §4.5), for
  /// the moments the host decides, such as the queue moving on.
  Future<void> collapsePlaybackInfo({String cause = 'host'}) async {
    await _invoke<void>('collapsePlaybackInfo', {'cause': cause});
  }

  Future<void> setPromptStrings(Map<String, String> strings) async {
    await _invoke<void>('setPromptStrings', strings);
  }

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    _playbackSpeed = speed;
    await _invoke<void>('setSpeed', {'speed': speed});
  }

  @override
  Future<void> setAudioTrack(int index) async {
    // Live: a soundtrack change is not a starvation for THE CUSHION to step
    // back from (LiveDeliveryOffset.noteTrackChange). The engine changes it
    // in place on the software route; the loopback route reopens.
    if (liveWindow.value?.isLive == true) {
      liveOffset.noteTrackChange(liveOffsetClock());
    }
    await _invoke<void>('setAudioTrack', {'index': index});
  }

  /// The Sound choice (`standard`, `front`, `centre`, `surround`): which
  /// speakers of the soundtrack play, from the player's next decoded audio
  /// (lib/playback/live_sound.dart). Every new stream starts at standard.
  Future<void> setSpeakerGroupMode(String mode) async {
    await _invoke<void>('setSpeakerGroupMode', {'mode': mode});
  }

  @override
  Future<void> setSubtitleTrack(
    int index, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  }) async {
    _activeSubtitleTrackIndex = index;
    await _invoke<void>('setSubtitleTrack', {
      'index': index,
      'isBitmapSubtitle': isBitmapSubtitle,
      'codec': subtitleCodec,
      'isExternalSubtitle': isExternalSubtitle,
      'externalSubtitleUrl': externalSubtitleUrl,
    });
  }

  @override
  Future<void> disableSubtitleTrack() async {
    _activeSubtitleTrackIndex = -1;
    await _invoke<void>('disableSubtitleTrack');
  }

  @override
  int? get activeSubtitleTrackIndex => _activeSubtitleTrackIndex;

  @override
  Future<int?> getActiveSubtitleTrackIndexAsync() async =>
      _activeSubtitleTrackIndex;

  @override
  Future<void> waitForTracksReady() async {
    if (_tracksKnown) {
      return;
    }
    _tracksReadyCompleter ??= Completer<void>();
    await _tracksReadyCompleter!.future.timeout(
      const Duration(seconds: 6),
      onTimeout: () {},
    );
  }

  @override
  Future<void> waitForEmbeddedSubtitleCount(int count) async {
    final deadline = DateTime.now().add(const Duration(seconds: 6));
    while (DateTime.now().isBefore(deadline)) {
      if (_textTrackCount >= count) {
        return;
      }
      await waitForTracksReady();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  /// The engine's volume as last set (0 to 100), for the Calm fades.
  double get volume => _volume;

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume.clamp(0.0, 100.0);
    await _invoke<void>('setVolume', {
      'volume': DebugOutputMute.volume(_volume),
    });
  }

  @override
  Future<void> setAudioDelay(double seconds) async {
    _audioDelaySeconds = seconds;
    _audioDelayDebounce?.cancel();
    _audioDelayDebounce = Timer(const Duration(milliseconds: 350), () {
      _audioDelayDebounce = null;
      if (_disposed) return;
      unawaited(_invoke<void>('setAudioDelay', {
        'delayMs': (_audioDelaySeconds * 1000).round(),
      }));
    });
  }

  @override
  Future<void> setSubtitleDelay(double seconds) async {
    _subtitleDelaySeconds = seconds;
    await _invoke<void>('setSubtitleDelay', {
      'delayMs': (seconds * 1000).round(),
    });
  }

  @override
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  }) async {
    await _invoke<void>('addExternalSubtitle', {
      'url': url,
      'title': title,
      'language': language,
      'codec': codec,
    });
  }

  @override
  Future<void> configureSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    double? fontSize,
    int? fontWeight,
    double? verticalOffset,
    int? edgeStyle,
    String? fontFamily,
  }) async {
    await _invoke<void>('configureSubtitleStyle', {
      'textColor': textColor,
      'backgroundColor': backgroundColor,
      'strokeColor': strokeColor,
      'fontSize': fontSize,
      'fontWeight': fontWeight,
      'verticalOffset': verticalOffset,
      'edgeStyle': edgeStyle,
      'fontFamily': fontFamily,
    });
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {
    _requestedSubtitleRendererMode = mode;
    await _invoke<void>('setSubtitleRendererMode', {'mode': _modeToWire(mode)});
  }

  String _modeToWire(SubtitleRendererMode mode) {
    return switch (mode) {
      SubtitleRendererMode.native => 'native',
      SubtitleRendererMode.assOverlay => 'assOverlay',
    };
  }

  @override
  bool get supportsRuntimeTrackSelection => true;

  @override
  bool get supportsDirectPlayAudioSwitch => false;

  @override
  bool get requiresStartupMediaReadyCheck => false;

  @override
  bool get nativelyHandlesStartPosition => true;

  @override
  bool get managesAudioFocus => false;

  @override
  bool get canRenderBitmapSubtitles => true;

  @override
  bool get demuxesEmbeddedSubtitles => true;

  // Every seek here goes through `.seeking`, which the wrapper reports as
  // buffering with no in-buffer fast path, and one that restarts a transcode
  // has to open the session again before a frame is rendered. Provisional
  // until a device trace measures the real distribution; SyncPlay measures
  // each seek anyway and only uses these to pace itself and to decide when a
  // gap has stopped being seek cost.
  @override
  Duration get typicalSeekLatency => const Duration(seconds: 4);

  @override
  Duration get maxSeekLatency => const Duration(seconds: 20);

  // A rate write goes straight to the engine's AVPlayer rate. Every one of
  // them audibly reconfigures the audio, and passthrough audio cannot play at
  // anything but 1x, so a SyncPlay nudge every two seconds is a stutter that
  // never stops.
  @override
  bool get supportsSmoothRateChange => false;

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks =>
      _embeddedCaptionTracks;

  /// The soundtracks the engine found in the stream playing, in its order,
  /// and the one it is playing (its 1-based number, null before the engine
  /// has said). Changes ride [tracksChangedStream]. On live television this
  /// is the only true list (lib/playback/live_audio_track.dart); a choice is
  /// made with [setAudioTrack] and the track's [LiveAudioTrack.id].
  List<LiveAudioTrack> get engineAudioTracks => _engineAudioTracks;
  int? get engineAudioTrackId => _engineAudioTrackId;

  /// The Sound choice the player has in force (`standard` until told), and
  /// whether it is routing the soundtrack playing with it. From
  /// `tracksChanged`, like the soundtracks.
  String get engineSound => _engineSound;
  bool get engineSoundRouting => _engineSoundRouting;

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async {
    await _invoke<void>('setClosedCaptionTrack', {'id': id});
  }

  @override
  Stream<void> get tracksChangedStream => _tracksChangedController.stream;

  @override
  void dispose() {
    if (_disposed) return;
    // Before the flag (LT-8, BEST-PRACTICES-AUDIT-2026-09-24): `_invoke`
    // answers null once `_disposed` is set, so a dismiss asked for after it
    // never reached the channel and a presented player, with the engine and
    // the stream behind it, outlived the backend that owned it.
    unawaited(_dismissPlayer());
    _disposed = true;
    scanner.dispose();
    _transportTicker.dispose();
    liveWindow.dispose();
    sharperPicture.dispose();
    playingFormat.dispose();
    _prefs.removeListener(_syncNativePreferences);
    ServerCertificateTrust.instance.revision.removeListener(
      _syncAllowUntrustedTls,
    );
    _audioDelayDebounce?.cancel();
    _audioDelayDebounce = null;
    unawaited(_eventSub?.cancel());
    _positionStream.close();
    _durationStream.close();
    _bufferStream.close();
    _bufferedAheadStream.close();
    _clockWedgeSuspectedStream.close();
    _framesEnqueuedStream.close();
    _playingStream.close();
    _bufferingStream.close();
    _completedStream.close();
    _firstFrameStream.close();
    _errorStream.close();
    _userExitStream.close();
    _uiActionStream.close();
    _tracksChangedController.close();
  }
}

// TEMPORARY PROBE helpers for MTV-RATE live in the backend (see _probeRate).
class _TransportTicker extends ChangeNotifier {
  void tick() => notifyListeners();
}

/// [TransportTarget] view of the Apple TV backend: live sessions expose the
/// engine's ring window, files expose their duration.
class _AppleTvTransportTarget implements TransportTarget {
  _AppleTvTransportTarget(this._b);
  final AppleTvBackend _b;

  LiveWindowInfo? get _w => _b.liveWindow.value;

  @override
  Duration get position => _b.position;
  @override
  Duration? get seekableStart {
    final w = _w;
    if (w == null) return _b.duration > Duration.zero ? Duration.zero : null;
    final start = w.seekableStart;
    // A joined recording reaches back past the ring (see RecordingReach):
    // the scanner may aim there, and the seek it commits is reopened. Not
    // while a reopen settles: the ring just opened is the range.
    final reach = _b.recordingReach;
    if (start == null || reach == null || reach.isSettling) return start;
    final earliest = reach.earliest();
    return earliest < start ? earliest : start;
  }
  @override
  Duration? get seekableEnd {
    final w = _w;
    if (w == null) return _b.duration > Duration.zero ? _b.duration : null;
    final end = w.seekableEnd;
    // A joined recording reaches past the ring's edge to live (see
    // RecordingReach): the scanner may aim there, and the seek it commits
    // is reopened.
    final reach = _b.recordingReach;
    final latest = reach?.latest;
    if (end == null || latest == null || reach!.isSettling) return end;
    final live = latest();
    return live > end ? live : end;
  }
  @override
  bool get isLive => _w?.isLive == true;
  @override
  bool get atLiveEdge => _w?.atLiveEdge ?? false;
  @override
  Listenable get changes => _b.transportChanges;
  @override
  Future<void> seekTo(Duration position) => _b.seekTo(position);
  @override
  Future<void> seekToEnd() =>
      isLive ? _b.seekToLiveEdge() : _b.seekTo(_b.duration);
  @override
  Future<void> pause() => _b.pause();
  @override
  Future<void> resume() => _b.resume();
  @override
  Future<void> setRate(double rate) => _b.setRate(rate);
  @override
  double get maxRealRate => AppleTvBackend.maxRealRate;
  /// Everything on this route, now that both hosts draw [ScanState.position].
  ///
  /// This was live only, because the tvOS file host drew its bar from the
  /// engine's position stream and holding there would have frozen the
  /// timeline as well as the picture. That host now reads the scanner's
  /// position (`_viewerPosition` in `appletv_player_host_screen.dart`), which
  /// is the separate change this line was waiting for.
  ///
  /// What it buys on a recording, measured from the code: the seeking form
  /// moves `stepCadence x speed` of programme per COMPLETED seek, and drops
  /// every tick that fires while one is still in flight. A backward seek on
  /// this engine is a producer restart, so at 32x the label promised 16 s
  /// every 500 ms and delivered 16 s per restart, whenever that happened to
  /// finish: "rewind, even at 32x is pretty slow. and it jerkily moves the
  /// progress bar backwards" (owner, 2026-09-13). The held form seeks
  /// nothing until the scan stops, so the speed on the label is the speed the
  /// viewer gets, and the marker moves on a clock instead of on a restart.
  ///
  /// The cost is stated plainly rather than engineered around: with no
  /// reverse decode and no cache-backed stills on the software path, the
  /// picture stands still for the length of a rewind. It was never moving
  /// backwards; it was cutting between keyframes at whatever interval the
  /// restarts allowed.
  ///
  /// Deliberately NOT gated on [AppleTvBackend.supportsScrubStills] any more.
  /// It used to be, and that made the hold unavailable on exactly the
  /// channels it was written for. Measured on the booted Apple TV 4K
  /// simulator 2026-09-13 against the household's own aerial channels: the
  /// engine logs `dispatch: codec=2 -> software` for them, codec 2 being
  /// MPEG-2, which VideoToolbox does not decode, so the engine takes its
  /// software path. `supportsCacheBackedStills` is `nativeVideoSession !=
  /// nil` and the software path never opens one, so the capability was
  /// always false there and both the scan hold and the Back 10 s travel fell
  /// through to a raw seek per step. Those are producer restarts, the
  /// engine's own coalescer collapses a burst of them to the first and the
  /// last, and the result is the judder the owner reported. This is not a
  /// simulator artefact: an Apple TV has no MPEG-2 decoder either, so every
  /// aerial channel served as MPEG-2 lands on the same path on real hardware.
  ///
  /// Holding the picture needs no still. It is a pause, a position the host
  /// draws, and one real seek at the end. A still is the *enhancement* on
  /// top, and every layer below already treats it as optional:
  /// [ScrubStillController.moveTo] publishes the position with
  /// `expectImage: false` and asks for nothing when the source cannot serve
  /// one, and the overlay's preview already has a time-only shape for that
  /// case. So the two concerns are separated here: hold whenever the target
  /// is live, and let the picture appear wherever the engine can supply it.
  @override
  bool get holdsPictureForScan => true;
}

/// [ScrubStillSource] over the native player's cache-backed stills.
///
/// The engine decodes these from segment bytes it is already holding, so a
/// still costs no connection, no seek and no producer restart. Availability
/// is the engine's `supportsCacheBackedStills` (a native session exists);
/// a null for a particular position means that part of the buffer is not
/// resident, which is normal and is why the host must have a no-image path.
class AppleTvScrubStills implements ScrubStillSource {
  AppleTvScrubStills(this._b, {this.maxWidth = kScanStillTileWidth});
  final AppleTvBackend _b;

  /// How wide a still to ask the engine for. Immutable rather than a settable
  /// field: `scanPicture` cannot change while something is playing on a host,
  /// so one value per session is enough, and the two Apple TV hosts each
  /// build their own source rather than sharing one mutable object.
  final int maxWidth;

  @override
  bool get canProvideStills => _b.supportsScrubStills;

  @override
  Future<Uint8List?> stillAt(Duration position) =>
      _b.scrubStill(position, maxWidth: maxWidth);
}
