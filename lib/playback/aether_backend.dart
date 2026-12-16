import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../data/services/log_service.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import '../util/server_certificate_trust.dart';

import 'appletv_backend.dart' show LiveWindowInfo;
import 'device_profile_builder.dart';
import 'engine_transport.dart';
import 'known_defects.dart';
import 'live_audio_track.dart';
import 'playing_quality.dart';
import 'server_transcode_capabilities.dart';
import 'transport_scan.dart';
import 'video_start_delay.dart';

/// Playback backend driving the native AetherEngine wrapper over a method
/// channel on iOS and macOS. Serves main playback there: video, live TV,
/// music, audiobooks and offline playback. Unlike the tvOS sibling there is
/// no native player UI: Flutter owns the OSD and the video arrives through
/// the `moonfin/aether_video` platform view.
class AetherBackend
    implements
        PlayerBackend,
        PlayingFormatReporter,
        EngineSoundtracks,
        EngineLiveTransport,
        LinkThroughputReporter {
  AetherBackend(this._prefs) {
    _eventSub = _events.receiveBroadcastStream().listen(
      _handleEvent,
      onError: (_) {},
    );
    _prefs.addListener(_syncAllowUntrustedTls);
    ServerCertificateTrust.instance.revision.addListener(
      _syncAllowUntrustedTls,
    );
    _syncAllowUntrustedTls();
    _prefs.addListener(_syncEngineLogForwarding);
    _syncEngineLogForwarding();
    _prefs.addListener(_syncNightMode);
    _syncNightMode();
  }

  /// Settings > Audio > Night Mode, sent when it changes so a programme
  /// already open hears it from the engine's next decoded audio. Every open
  /// carries it too ('nightMode' on setSource).
  bool? _nightModeSent;
  void _syncNightMode() {
    final on = _prefs.get(UserPreferences.audioNightMode);
    if (on == _nightModeSent) return;
    final first = _nightModeSent == null;
    _nightModeSent = on;
    if (!first) unawaited(_invoke<void>('setNightMode', {'on': on}));
  }

  static const _control = MethodChannel('moonfin/ios_aether_control');
  static const _events = EventChannel('moonfin/ios_aether_events');

  final UserPreferences _prefs;
  bool? _engineLogForwarding;

  /// Bumped by every [play] and [stop], so a play still waiting out the
  /// Video Start Delay knows it was superseded.
  int _startGeneration = 0;

  StreamSubscription<dynamic>? _eventSub;

  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Duration _buffer = Duration.zero;
  bool _isPlaying = false;
  bool _isBuffering = false;
  double _playbackSpeed = 1.0;
  double _volume = 100.0;
  double _audioDelaySeconds = 0.0;
  bool _completed = false;

  int _textTrackCount = 0;
  bool _tracksKnown = false;
  int? _activeSubtitleTrackIndex;
  Completer<void>? _tracksReadyCompleter;
  List<EmbeddedCaptionTrack> _embeddedCaptionTracks = const [];
  final _tracksChangedController = StreamController<void>.broadcast();

  // The engine's own soundtracks and the Sound state, off `tracksChanged`
  // (since 2026-11-01 the iOS channel sends them as the Apple TV's does).
  List<LiveAudioTrack> _engineAudioTracks = const [];
  int? _engineAudioTrackId;
  String _engineSound = 'standard';

  bool _disposed = false;
  String? _allowUntrustedTls;
  Timer? _audioDelayDebounce;

  // A torn down session stops pushing state, so the last buffering value the
  // channel sent stays latched and the player keeps its loading overlay with
  // nothing left to clear it. This does not resume playback, it turns a silent
  // hang into a failure the manager can surface.
  static const _stallTimeoutMs = 30000;
  Timer? _stallTimer;
  bool _stallSawPlayback = false;
  int _stallSinceMs = 0;
  int _stallLastPositionMs = -1;

  final _positionStream = StreamController<Duration>.broadcast();
  final _durationStream = StreamController<Duration>.broadcast();
  final _bufferStream = StreamController<Duration>.broadcast();
  final _playingStream = StreamController<bool>.broadcast();
  final _bufferingStream = StreamController<bool>.broadcast();
  final _completedStream = StreamController<bool>.broadcast();
  final _errorStream = StreamController<Map<String, dynamic>>.broadcast();
  final _linkThroughputStream = StreamController<int>.broadcast();

  /// The link's recent throughput off the `state` event's `recentBitrateBps`
  /// (the engine's access-log reading, remote streams only; round 13,
  /// DIAG-PHONE-CELLULAR 4.3). A reading is passed on only when it changes:
  /// the event comes four times a second and the engine reads every 2 s.
  @override
  Stream<int> get linkThroughputStream => _linkThroughputStream.stream;
  int? _lastLinkBps;

  /// What the engine has open (the native `playingFormat` event), for the
  /// player's quality line; null while nothing is loaded. See
  /// [playingQualityLine].
  @override
  final ValueNotifier<PlayingFormat?> playingFormat =
      ValueNotifier<PlayingFormat?>(null);

  @override
  Stream<Map<String, dynamic>> get errorStream => _errorStream.stream;

  /// The live window, on the session axis, as the Apple TV backend reads it
  /// off the same `state` fields; null off live.
  final ValueNotifier<LiveWindowInfo?> _liveWindow =
      ValueNotifier<LiveWindowInfo?>(null);

  @override
  ValueListenable<LiveWindowInfo?> get liveWindow => _liveWindow;

  /// Fires on every state tick once position, duration and the window have
  /// been updated; the scanner reads the getters on each.
  final _AetherTransportTicker _transportTicker = _AetherTransportTicker();

  /// Stepped rewind and fast forward, the Apple TV's [TransportScanner] over
  /// this engine: live uses the ring, a file its duration.
  @override
  late final TransportScanner scanner =
      TransportScanner(_AetherTransportTarget(this));

  /// The engine's real forward-rate cap on its video routes, as on the Apple
  /// TV (`AppleTvBackend.maxRealRate`). Above it the scanner steps by seeks.
  static const double maxRealRate = 2.0;

  @override
  List<LiveAudioTrack> get engineAudioTracks => _engineAudioTracks;

  @override
  int? get engineAudioTrackId => _engineAudioTrackId;

  @override
  String get engineSound => _engineSound;

  Future<T?> _invoke<T>(String method, [dynamic arguments]) async {
    if (_disposed) return null;
    try {
      return await _control.invokeMethod<T>(method, arguments);
    } catch (_) {
      return null;
    }
  }

  void _handleEvent(dynamic event) {
    if (_disposed || event is! Map) return;
    final map = event.map((k, v) => MapEntry(k.toString(), v));
    final eventType = map['event']?.toString();

    switch (eventType) {
      case 'state':
        _position = Duration(milliseconds: _toInt(map['positionMs']));
        _duration = Duration(milliseconds: _toInt(map['durationMs']));
        _buffer = Duration(milliseconds: _toInt(map['bufferedMs']));
        _isPlaying = _toBool(map['isPlaying']);
        _isBuffering = _toBool(map['isBuffering']);
        if (_isPlaying) _stallSawPlayback = true;
        _readLiveWindow(map);

        _positionStream.add(_position);
        _durationStream.add(_duration);
        _bufferStream.add(_buffer);
        _playingStream.add(_isPlaying);
        _bufferingStream.add(_isBuffering);
        _readLinkThroughput(map['recentBitrateBps']);
        _transportTicker.tick();
      case 'tracksChanged':
        _tracksKnown = true;
        _textTrackCount = _toInt(map['textTrackCount']);
        _embeddedCaptionTracks = EmbeddedCaptionTrack.listFromWire(
          map['closedCaptionTracks'],
        );
        // The engine's own soundtracks and the one playing, for the live
        // player's Audio list (lib/playback/live_audio_track.dart). Absent
        // on an older native build: the list stays empty.
        _engineAudioTracks = LiveAudioTrack.listFromWire(map['audioTracks']);
        final audioTrack = map['audioTrack'];
        _engineAudioTrackId =
            audioTrack is int && audioTrack > 0 ? audioTrack : null;
        _engineSound = map['sound']?.toString() ?? 'standard';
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
      case 'engineLog':
        _logEngineLine(map['line']);
      case 'playingFormat':
        final next = PlayingFormat.fromWire(map.cast<String, dynamic>());
        if (next != playingFormat.value) playingFormat.value = next;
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

  void _readLinkThroughput(Object? value) {
    final bps = value is num ? value.toInt() : null;
    if (bps == null || bps <= 0) {
      _lastLinkBps = null;
      return;
    }
    if (bps == _lastLinkBps) return;
    _lastLinkBps = bps;
    if (!_linkThroughputStream.isClosed) _linkThroughputStream.add(bps);
  }

  /// The `state` event's live window, read as the Apple TV backend reads it
  /// (without its delivery offset, which only the Apple TV's internet
  /// channels need).
  void _readLiveWindow(Map<String, dynamic> map) {
    if (map['isLive'] != true) {
      if (_liveWindow.value != null) _liveWindow.value = null;
      return;
    }
    final start = map['seekableStartMs'];
    final end = map['seekableEndMs'];
    _liveWindow.value = LiveWindowInfo(
      isLive: true,
      liveEdge: Duration(milliseconds: _toInt(map['liveEdgeMs'])),
      behindLive: Duration(milliseconds: _toInt(map['behindLiveMs'])),
      atLiveEdge: map['atLiveEdge'] != false,
      seekableStart:
          start == null ? null : Duration(milliseconds: _toInt(start)),
      seekableEnd: end == null ? null : Duration(milliseconds: _toInt(end)),
    );
  }

  /// Turns the engine's own logging on alongside diagnostic logging, so a
  /// report carries what the reader, demuxer and muxer saw rather than only
  /// the failure they ended on.
  void _syncEngineLogForwarding() {
    final enabled = _prefs.get(UserPreferences.diagnosticLoggingEnabled);
    if (enabled == _engineLogForwarding) return;
    _engineLogForwarding = enabled;
    _invoke<void>('setEngineLogForwarding', {'enabled': enabled});
  }

  void _logEngineLine(dynamic line) {
    if (line is! String || line.isEmpty) return;
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().playback(line);
  }

  /// A native failure never reaches the server, so without this the report
  /// from a user whose playback didn't start shows only browsing.
  void _logPlaybackError(Map<dynamic, dynamic> map) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    final kind = map['kind'] ?? 'unknown';
    final recoverable = map['recoverable'];
    GetIt.instance<LogService>().playback(
      'Native player error kind=$kind recoverable=$recoverable',
      level: LogLevel.error,
      error: map['message'],
    );
  }

  /// The engine streams over URLSession, which enforces system certificate
  /// trust that the Dart client bypasses through its bad certificate
  /// callback, so without this a self signed server browses fine and fails
  /// every playback. The preference notifies on every change, so the guard
  /// keeps anything but a real change off the channel.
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

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    final payload = mediaItem is Map ? mediaItem : const <String, dynamic>{};
    final autoPlay = payload['autoPlay'] != false;
    final url = mediaItem is String
        ? mediaItem
        : payload['url']?.toString() ?? '';
    if (_disposed || url.isEmpty) return;
    // Settings > Advanced > Video Start Delay (films and episodes only). A
    // newer play or a stop during the wait supersedes this one.
    final startGeneration = ++_startGeneration;
    // The position was the last session's until the new one's first state
    // event (and through any start delay), and the manager reports a stop at
    // the largest position it can see: an item left before its first frame
    // was reported at the last item's place. The Apple TV's backend zeroes
    // it at the same point (Fable review 2026-11-29, V-L2).
    _position = Duration.zero;
    final startDelay = videoStartDelayFor(_prefs, payload);
    if (startDelay > Duration.zero) {
      await Future<void>.delayed(startDelay);
      if (_disposed || startGeneration != _startGeneration) return;
    }

    final headers = payload['headers'] is Map
        ? (payload['headers'] as Map).map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          )
        : <String, String>{};

    _completed = false;
    _tracksKnown = false;
    _textTrackCount = 0;
    _activeSubtitleTrackIndex = null;
    _tracksReadyCompleter = null;
    _embeddedCaptionTracks = const [];
    _engineAudioTracks = const [];
    _engineAudioTrackId = null;
    _engineSound = 'standard';
    _liveWindow.value = null;
    // A new session always starts at 1x, as on the Apple TV.
    scanner.reset();
    _startStallWatchdog();

    await _invoke<void>('setSource', {
      'url': url,
      'headers': headers,
      'autoPlay': autoPlay,
      'startPositionMs': startPosition.inMilliseconds,
      'audioStreamIndex': (payload['audioStreamIndex'] as num?)?.toInt() ?? -1,
      'isLive': payload['isLive'] == true,
      // Away from home (round 12): the weak-link live hold the manager put
      // on an away live start; nothing for anything else.
      if (payload['isLive'] == true)
        for (final key in awayLiveHoldPayloadKeys)
          if (payload[key] is num) key: (payload[key] as num).toDouble(),
      'mediaType': payload['mediaType']?.toString() ?? 'video',
      'normalizationGainDb':
          (payload['normalizationGainDb'] as num?)?.toDouble(),
      // Night Mode (Settings > Audio): the engine softens loud passages.
      'nightMode': _prefs.get(UserPreferences.audioNightMode),
      'speed': _playbackSpeed,
      'forceSubtitlesDisabledOnStart':
          payload['mediaType']?.toString() != 'audio' &&
          _prefs.get(UserPreferences.subtitleMode) == SubtitleMode.none,
    });
  }

  @override
  Future<void> resume() async {
    await _invoke<void>('play');
  }

  @override
  Future<void> pause() async {
    await _invoke<void>('pause');
  }

  @override
  Future<void> stop() async {
    _startGeneration++;
    await _invoke<void>('stop');
    _stopStallWatchdog();
    if (_isPlaying) {
      _isPlaying = false;
      _playingStream.add(false);
    }
    // The state timer dies with the session, so a stop taken while buffering
    // left this latched with nothing to push it back down.
    if (_isBuffering) {
      _isBuffering = false;
      _bufferingStream.add(false);
    }
  }

  void _startStallWatchdog() {
    _stallSawPlayback = false;
    _stallSinceMs = 0;
    _stallLastPositionMs = -1;
    _stallTimer ??= Timer.periodic(
      const Duration(seconds: 2),
      (_) => _checkStall(),
    );
  }

  void _stopStallWatchdog() {
    _stallTimer?.cancel();
    _stallTimer = null;
  }

  void _checkStall() {
    // Only a session that reached playback can stall. A slow open is a slow
    // server, which this must not fail.
    if (_disposed || !_stallSawPlayback) return;
    // A backgrounded session is torn down deliberately and reloaded on return.
    if (!_isBuffering ||
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      _stallSinceMs = 0;
      return;
    }

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final positionMs = _position.inMilliseconds;
    if (_stallSinceMs == 0 || positionMs != _stallLastPositionMs) {
      _stallSinceMs = nowMs;
      _stallLastPositionMs = positionMs;
      return;
    }
    if (nowMs - _stallSinceMs < _stallTimeoutMs) return;

    _stopStallWatchdog();
    _handleEvent(<String, dynamic>{
      'event': 'playerError',
      'kind': 'playback_stalled',
      'recoverable': false,
    });
  }

  @override
  Future<void> seekTo(Duration position) async {
    await _invoke<void>('seek', {'positionMs': position.inMilliseconds});
  }

  @override
  Duration get position => _position;

  @override
  Duration get duration => _duration;

  @override
  Duration get buffer => _buffer;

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
      // Vorbis/PCM are bridged to EAC3 or FLAC on-device.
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
      // AetherEngine converts P7 (dual-layer) to P8.1 per-packet via libdovi.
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

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    _playbackSpeed = speed;
    await _invoke<void>('setSpeed', {'speed': speed});
  }

  @override
  Future<void> setAudioTrack(int index) async {
    await _invoke<void>('setAudioTrack', {'index': index});
  }

  /// The Sound choice (`standard`, `front`, `centre`, `surround`), from the
  /// player's next decoded audio (lib/playback/live_sound.dart).
  @override
  Future<void> setSpeakerGroupMode(String mode) async {
    await _invoke<void>('setSpeakerGroupMode', {'mode': mode});
  }

  /// Back to the live edge, ending any scan first without committing it (the
  /// very next thing is the jump to live).
  @override
  Future<void> seekToLiveEdge() async {
    final scan = scanner.state.value;
    if (scan.isScanning || scan.isTravel || _playbackSpeed != 1.0) {
      await scanner.stop(resume: false, commit: false);
    }
    await _invoke<void>('seekToLiveEdge');
    if (!_isPlaying) await resume();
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

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume.clamp(0.0, 100.0);
    await _invoke<void>('setVolume', {'volume': _volume});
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
    // The native overlay is the only subtitle renderer on this backend.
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

  // Same engine as the Apple TV backend, so a seek costs the same reopen.
  // Provisional pending a trace of its own.
  @override
  Duration get typicalSeekLatency => const Duration(seconds: 4);

  @override
  Duration get maxSeekLatency => const Duration(seconds: 20);

  // Same AVPlayer rate path as the Apple TV backend, with the same audio
  // reconfiguration on every write.
  @override
  bool get supportsSmoothRateChange => false;

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks =>
      _embeddedCaptionTracks;

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async {
    await _invoke<void>('setClosedCaptionTrack', {'id': id});
  }

  @override
  Stream<void> get tracksChangedStream => _tracksChangedController.stream;

  @override
  void dispose() {
    _disposed = true;
    _prefs.removeListener(_syncAllowUntrustedTls);
    ServerCertificateTrust.instance.revision.removeListener(
      _syncAllowUntrustedTls,
    );
    _prefs.removeListener(_syncEngineLogForwarding);
    _prefs.removeListener(_syncNightMode);
    _audioDelayDebounce?.cancel();
    _stopStallWatchdog();
    _eventSub?.cancel();
    playingFormat.dispose();
    _positionStream.close();
    _durationStream.close();
    _bufferStream.close();
    _playingStream.close();
    _bufferingStream.close();
    _completedStream.close();
    _errorStream.close();
    _linkThroughputStream.close();
    _tracksChangedController.close();
    scanner.dispose();
    _liveWindow.dispose();
    _transportTicker.dispose();
  }
}

class _AetherTransportTicker extends ChangeNotifier {
  void tick() => notifyListeners();
}

/// [TransportTarget] view of the iPhone and iPad backend: a live session
/// exposes the engine's ring, a file its duration. The picture is not held
/// during a scan (the phone's bar draws the engine's position), so each step
/// is a seek, as on any target that has no cheaper way to show the scan.
class _AetherTransportTarget implements TransportTarget {
  _AetherTransportTarget(this._b);
  final AetherBackend _b;

  LiveWindowInfo? get _w => _b._liveWindow.value;

  @override
  Duration get position => _b.position;
  @override
  Duration? get seekableStart {
    final w = _w;
    if (w == null) return _b.duration > Duration.zero ? Duration.zero : null;
    return w.seekableStart;
  }

  @override
  Duration? get seekableEnd {
    final w = _w;
    if (w == null) return _b.duration > Duration.zero ? _b.duration : null;
    return w.seekableEnd;
  }

  @override
  bool get isLive => _w?.isLive == true;
  @override
  bool get atLiveEdge => _w?.atLiveEdge ?? false;
  @override
  Listenable get changes => _b._transportTicker;
  @override
  Future<void> seekTo(Duration position) => _b.seekTo(position);
  @override
  Future<void> seekToEnd() => isLive
      ? _b._invoke<void>('seekToLiveEdge')
      : _b.seekTo(_b.duration);
  @override
  Future<void> pause() => _b.pause();
  @override
  Future<void> resume() => _b.resume();
  @override
  Future<void> setRate(double rate) =>
      _b.setPlaybackSpeed(rate.clamp(0.0, AetherBackend.maxRealRate).toDouble());
  @override
  double get maxRealRate => AetherBackend.maxRealRate;
  @override
  bool get holdsPictureForScan => false;
}
