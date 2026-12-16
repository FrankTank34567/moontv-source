import 'stream_resolution_result.dart';

enum SubtitleRendererMode { native, assOverlay }

/// A caption track the player found inside the video itself, like the CEA-608
/// captions broadcasters carry in H.264 SEI data.
///
/// Servers don't list these as subtitle streams because nothing declares them
/// ahead of time, so they have no stream index and only exist once the player
/// has read far enough into the stream to find them.
class EmbeddedCaptionTrack {
  const EmbeddedCaptionTrack({
    required this.id,
    required this.label,
    this.language,
  });

  /// Identifies the track to the backend it came from. Only meaningful to that
  /// backend.
  final int id;

  /// What to show in a track menu, like "CC1".
  final String label;

  final String? language;

  /// Reads the caption tracks a platform player reports finding inside the
  /// video, as a list of `{id, label, language}` maps. An entry without a
  /// usable id is dropped rather than offered as a menu row that can't be
  /// selected.
  static List<EmbeddedCaptionTrack> listFromWire(dynamic value) {
    if (value is! List) return const [];
    final tracks = <EmbeddedCaptionTrack>[];
    for (final entry in value) {
      if (entry is! Map) continue;
      final id = entry['id'];
      if (id is! int || id <= 0) continue;
      final label = entry['label']?.toString() ?? '';
      final language = entry['language']?.toString() ?? '';
      tracks.add(
        EmbeddedCaptionTrack(
          id: id,
          label: label.isEmpty ? 'CC$id' : label,
          language: language.isEmpty ? null : language,
        ),
      );
    }
    return List.unmodifiable(tracks);
  }
}

/// A picture already playing on another engine of this device: a grid
/// picture (slots 1 to 3), the small picture of "Two pictures", or the
/// guide's corner preview of the highlighted channel.
class RunningPicture {
  const RunningPicture.grid(this.slot) : kind = 'grid';
  const RunningPicture.small()
      : kind = 'small',
        slot = 0;

  /// The guide's corner preview (the owner 2026-11-21: "the preview picture (if
  /// selected) should just get bigger and take over the screen smoothly
  /// without retuning"). Silent until it is the big picture's; the native
  /// side gives it the viewer's level in the turn it is taken.
  const RunningPicture.preview()
      : kind = 'preview',
        slot = 0;

  /// `grid`, `small` or `preview`, as the native side names them.
  final String kind;

  /// The grid picture's slot; 0 for the small picture and the preview.
  final int slot;

  /// For the log: `g2`, `small`.
  String get tag => kind == 'grid' ? 'g$slot' : kind;

  @override
  String toString() => tag;
}

/// A backend that can make a picture already running on another engine its
/// own, with no stream opened or reloaded (the owner 2026-11-14: "Can we have it
/// stay connected to move and resize the pictures around smoothly"). Opt-in,
/// as [LinkThroughputReporter] is: a backend that is not one, or answers
/// false, leaves the caller on its usual open, so the other backends and the
/// test fakes are untouched.
abstract interface class RunningPictureAdopter {
  /// Takes [picture]'s running engine as this backend's own, playing what
  /// [mediaPayload] describes (the same map [PlayerBackend.play] takes; it
  /// is remembered as the source, nothing is loaded). The engine this
  /// backend had stops, or with [handBackTo] goes on RUNNING in that place
  /// (the small picture for the two-pictures swap, a hidden grid slot for
  /// "Back to N pictures"). `adopted` false leaves both as they were.
  /// `handedBack` true only when the engine that was here is running in
  /// [handBackTo] now; false with `adopted` true means it was stopped (it
  /// had not drawn, or there was nowhere to put it).
  Future<({bool adopted, bool handedBack})> adoptRunning(
    Map<String, dynamic> mediaPayload, {
    required RunningPicture picture,
    RunningPicture? handBackTo,
  });
}

/// A player service that can end a session whose stream goes on under
/// another picture of this device (the two-pictures swap, the big picture
/// kept for "Back to N pictures"; the owner 2026-11-14, "stay connected"). The stop
/// it sends names neither the live stream nor the play session, so the
/// server closes neither and ends no conversion: the picture taking the
/// stream reports its own session and lets the stream go once, itself.
/// Opt-in: a service that is not one keeps today's stop, and the manager
/// then lets the stream go rather than hand it on.
abstract interface class HandOffStopReporter {
  /// False for a wrapper whose wrapped service cannot: the manager then lets
  /// the stream go rather than hand it on.
  bool get handsOffStops;

  Future<void> onPlaybackHandedOff(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position,
  );
}

/// A backend that measures the link while a remote stream plays (AVPlayer's
/// access log on the Apple engine). Automatic steps a weak link down on it
/// before any stall (round 13, DIAG-PHONE-CELLULAR 4.3). Opt-in, as
/// [PlayerBackend.errorStream] is optional, so the other backends and the
/// test fakes are untouched.
abstract interface class LinkThroughputReporter {
  /// Readings of the link's recent throughput in bits per second, about
  /// every 2 s while a remote stream plays; nothing otherwise.
  Stream<int> get linkThroughputStream;
}

abstract class PlayerBackend {
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  });
  Future<void> resume();
  Future<void> pause();
  Future<void> stop();
  Future<void> seekTo(Duration position);

  Duration get position;
  Duration get duration;
  Duration get buffer;
  bool get isPlaying;
  bool get isBuffering;
  double get playbackSpeed;

  Stream<Duration> get positionStream;
  Stream<Duration> get durationStream;
  Stream<Duration> get bufferStream;
  Stream<bool> get playingStream;
  Stream<bool> get bufferingStream;
  Stream<bool> get completedStream;
  Stream<Map<String, dynamic>>? get errorStream => null;

  Map<String, dynamic> getDeviceProfile({bool useProgressiveTranscode = false});

  Future<void> setPlaybackSpeed(double speed);
  Future<void> setAudioTrack(int index);
  Future<void> setSubtitleTrack(
    int index, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  });
  Future<void> disableSubtitleTrack();
  Future<void> waitForTracksReady();
  Future<void> waitForEmbeddedSubtitleCount(int count);
  Future<void> setVolume(double volume);
  Future<void> setAudioDelay(double seconds);
  Future<void> setSubtitleDelay(double seconds);
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  });

  /// [edgeStyle] is Apple's raised (2), depressed (3) or drop shadow (5)
  /// caption edge, drawn instead of the stroke by a renderer that knows it;
  /// null keeps the stroke. [fontFamily] is a caption face's family, null for
  /// the default face. Both come from a followed Apple TV caption style, and a
  /// backend with no use for them ignores them.
  Future<void> configureSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    double? fontSize,
    int? fontWeight,
    double? verticalOffset,
    int? edgeStyle,
    String? fontFamily,
  });

  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode);

  bool get supportsRuntimeTrackSelection;

  /// Whether a direct-played source can switch audio tracks in place through
  /// [setAudioTrack]. When true the manager skips the PlaybackInfo round trip
  /// and player rebuild that a re-resolve costs, since every embedded track is
  /// already in the stream.
  bool get supportsDirectPlayAudioSwitch => false;

  int? get activeSubtitleTrackIndex => null;

  Future<int?> getActiveSubtitleTrackIndexAsync() async => null;

  bool get requiresStartupMediaReadyCheck => true;

  bool get nativelyHandlesStartPosition => false;

  /// Whether this backend requests and holds Android audio focus itself, like
  /// media3/ExoPlayer built with handleAudioFocus=true. When true, the Dart
  /// audio_session layer stays out of the way so the two do not fight over focus
  /// and pause each other.
  bool get managesAudioFocus => false;

  bool get canRenderBitmapSubtitles;

  /// Whether the player reads subtitle tracks out of the stream itself. A
  /// browser only shows what it is handed as its own file, so subtitles living
  /// inside the container have to be added the same way an external one is,
  /// even when nothing stripped them from the stream.
  bool get demuxesEmbeddedSubtitles => true;

  /// Caption tracks the player found inside the video, which no server stream
  /// list can describe. Empty on engines that don't decode them.
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks => const [];

  /// Turns on one of [embeddedCaptionTracks]. Turning captions back off goes
  /// through [disableSubtitleTrack], the same as any other subtitle.
  Future<void> setEmbeddedCaptionTrack(int id) async {}

  /// Fires when the player's own track list changes. Captions carried inside
  /// the video turn up part way through playback, so a menu built when the
  /// stream started has to be rebuilt when this fires.
  Stream<void> get tracksChangedStream => const Stream.empty();

  /// How long this player usually takes to render again after a seek. Only
  /// paces how often SyncPlay may correct: the cost it actually compensates
  /// for is measured from the player, never taken from here.
  Duration get typicalSeekLatency => const Duration(milliseconds: 1500);

  /// The longest a seek on this player may plausibly take. SyncPlay treats a
  /// gap larger than this as the client being genuinely late rather than as
  /// the seek still landing, and stops waiting on a seek that exceeds it.
  /// Backends that restart a transcode to seek need this much higher than the
  /// in-buffer seek a desktop player does.
  Duration get maxSeekLatency => const Duration(seconds: 8);

  /// Whether the rate can be changed a few percent mid-playback without the
  /// audio dropping or glitching. mpv and ExoPlayer stretch audio in place;
  /// the AVPlayer-based engines rebuild the audio pipeline on every rate write
  /// and cannot pass Dolby audio through at anything but 1x. SyncPlay only
  /// nudges the rate where this is true, and holds the player instead where
  /// it is not.
  bool get supportsSmoothRateChange => true;

  void dispose();
}
