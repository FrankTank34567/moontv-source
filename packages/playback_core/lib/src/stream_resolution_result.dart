enum StreamPlayMethod { directPlay, directStream, transcode }

class ExternalSubtitle {
  final String deliveryUrl;
  final String? title;
  final String? language;
  final String codec;
  final bool isDefault;
  final bool isForced;
  final int? streamIndex;

  const ExternalSubtitle({
    required this.deliveryUrl,
    this.title,
    this.language,
    required this.codec,
    this.isDefault = false,
    this.isForced = false,
    this.streamIndex,
  });
}

class StreamResolutionResult {
  final String streamUrl;
  final String mediaSourceId;
  final String? liveStreamId;
  final String? playSessionId;
  final Map<String, String> requestHeaders;
  final StreamPlayMethod playMethod;
  final String? container;
  final String? videoRangeType;
  final String mediaType;
  final double? normalizationGainDb;
  final List<ExternalSubtitle> externalSubtitles;
  final List<Map<String, dynamic>> mediaStreams;
  final int? selectedAudioStreamIndex;
  final int? selectedSubtitleStreamIndex;
  final List<String> transcodingReasons;
  final String? hybridAudioUrl;

  /// Whether the server offered this source for direct play, and whether this
  /// resolve asked for it. A transcode that names no reason was declined by
  /// one of these two, and without them a report can't say which. Null where
  /// the source never went through a server decision.
  final bool? serverOfferedDirectPlay;
  final bool? directPlayRequested;

  /// Source bitrate as the server reported it, the figure the streaming
  /// ceiling is weighed against.
  final int? sourceBitrate;

  /// True when [streamUrl] is a local file path served from the downloads
  /// store rather than a server stream URL.
  final bool isLocalMedia;

  /// True when [streamUrl] is a recording that is still being written, served
  /// whole with byte ranges (Moon TV timeshift Design R, "the recording is
  /// the buffer"). It has no [liveStreamId], because no tuner is opened for
  /// it, but it is played as a LIVE session: the engine keeps the recorded
  /// part as its rewind buffer and follows the file as it grows. The manager
  /// reads this alongside [liveStreamId] when it decides whether a start is
  /// live, and nowhere else: the release path keys on [liveStreamId] and a
  /// file has nothing to release.
  final bool isGrowingRecording;

  /// True when [streamUrl] is a live channel served as a master playlist of
  /// several qualities that the player switches between by itself, with no
  /// restart (Moon TV away viewing, the server scripts
  /// the design notes section 6). Played as a LIVE
  /// session like a server live stream, but this session holds no
  /// [liveStreamId]: the server's away service holds the channel and is told
  /// itself when the viewer leaves. So nothing here is closed, no quality cap
  /// is written into its URL (the qualities are the playlist's), and the
  /// app's own Automatic stepping stands down while it plays.
  final bool liveLadder;

  /// True when [streamUrl] is a live channel the house draws as it plays and
  /// the client reads straight from the house (Ship Watch in the viewer's
  /// own palette, `/UnifiedSearch/Ships/Stream`, passed through by the
  /// household's plugin): no server live stream is opened, so it has no
  /// [liveStreamId], but it IS live television and is played as a LIVE
  /// session.
  ///
  /// the owner 2026-12-01, the A19: "Still stuttering. Pausing for 5 seconds fixes
  /// it", and "zero issues with stuttering for everything other than ship
  /// watch". Without this the palette stream (765c24412, 2026-11-27) started
  /// as a FILE: `isLive` false, so the engine took a forward-only file
  /// ("source is forward-only, forcing software path"), with no live ring,
  /// no rebuffer at the live edge, no startup cushion and none of the app's
  /// live-edge rules. It played a real-time stream from whatever the probe
  /// had read, frame by frame as it arrived; a pause let the reader get
  /// ahead, which is why five seconds behind played smoothly. Like
  /// [liveLadder], nothing is closed and no quality cap is written into it.
  final bool houseLiveStream;

  /// The media source's own Path as the server reported it, for asking the
  /// server about that source and never for playing: for a free internet
  /// channel it is the channel gate's URL on the server's loopback
  /// (`http://127.0.0.1:8097/gate/...`), which the server's SourceHealth
  /// question takes to say whether the channel's source is slow
  /// (the owner 2026-11-14, Big Ten Network). Null where the resolver had none.
  final String? sourcePath;

  const StreamResolutionResult({
    required this.streamUrl,
    required this.mediaSourceId,
    this.liveStreamId,
    this.playSessionId,
    this.requestHeaders = const {},
    required this.playMethod,
    this.container,
    this.videoRangeType,
    this.mediaType = 'video',
    this.normalizationGainDb,
    this.externalSubtitles = const [],
    this.mediaStreams = const [],
    this.selectedAudioStreamIndex,
    this.selectedSubtitleStreamIndex,
    this.transcodingReasons = const [],
    this.hybridAudioUrl,
    this.serverOfferedDirectPlay,
    this.directPlayRequested,
    this.sourceBitrate,
    this.isLocalMedia = false,
    this.isGrowingRecording = false,
    this.liveLadder = false,
    this.houseLiveStream = false,
    this.sourcePath,
  });

  /// Whether the backend is started as a live session for this resolution:
  /// a live stream opened on the server, a recording still being written, or
  /// a live channel's quality ladder ([liveLadder]), or a live channel read
  /// straight from the house ([houseLiveStream]).
  bool get startsLive =>
      liveStreamId != null ||
      isGrowingRecording ||
      liveLadder ||
      houseLiveStream;

  /// The server live stream this session keeps open for as long as it plays,
  /// or null when it keeps none.
  ///
  /// Null for a file and for a growing recording (no stream is opened for
  /// either), and for live TV the client plays straight from an UPSTREAM URL
  /// ([closesLiveStreamAtStart]): `PlaybackManager` closes the server's stream
  /// right after the start report for that one, so the session holds nothing
  /// on the server. Reports name this id and no other, so the server never
  /// ties a closed stream to the session.
  ///
  /// Direct play of the server's OWN remux (`/LiveTv/LiveStreamFiles/.../
  /// stream.ts`, what an antenna channel resolves to) holds the stream like a
  /// transcode does: the picture IS that stream (measured 2026-10-10 on the
  /// remote site, below).
  String? get heldLiveStreamId {
    final id = liveStreamId;
    if (id == null || id.isEmpty) return null;
    if (closesLiveStreamAtStart) return null;
    return id;
  }

  /// Whether the server's live stream is let go as soon as playback starts:
  /// live TV played directly from an upstream URL, so the server's copy of the
  /// feed is a second connection nobody reads.
  ///
  /// NOT when the played URL is the server's own live stream file. Measured on
  /// the remote site 2026-10-10 04:14 local time (channel N.1, one PlaybackInfo, a reader
  /// on its `/LiveTv/LiveStreamFiles/<id>/stream.ts`): one `/LiveStreams/Close`
  /// took the consumer count to 0, Jellyfin logged "Closing live stream", and
  /// the reader got 0 bytes in the next 8 s. With two viewers on the channel
  /// the same close took the OTHER viewer's count instead (04:04 local time: 2 -> 1,
  /// then the stop's close 1 -> 0 and the second reader stopped dead).
  bool get closesLiveStreamAtStart {
    final id = liveStreamId;
    if (id == null || id.isEmpty) return false;
    if (playMethod != StreamPlayMethod.directPlay) return false;
    return !isServerLiveStreamUrl(streamUrl);
  }

  /// Whether [url] is a live stream file the media server itself serves
  /// (Jellyfin and Emby: `/LiveTv/LiveStreamFiles/{id}/stream.{ext}`).
  static bool isServerLiveStreamUrl(String url) {
    final path = Uri.tryParse(url)?.path.toLowerCase() ?? url.toLowerCase();
    return path.contains('/livetv/livestreamfiles/');
  }

  static final Expando<bool> _liveStreamLetGo = Expando<bool>(
    'liveStreamLetGoAtStart',
  );

  /// True once `PlaybackManager` has let this session's live stream go at
  /// start ([closesLiveStreamAtStart]). Kept on this object, not by id: an
  /// M3U channel's live stream id is the same every time it is opened, so an
  /// id cannot say WHICH session already let go. The stop reads this and
  /// sends no second close (a second close takes a consumer from whoever else
  /// shares the stream).
  bool get liveStreamLetGoAtStart => _liveStreamLetGo[this] == true;

  void markLiveStreamLetGoAtStart() => _liveStreamLetGo[this] = true;

  /// What the server said it would send, read off the transcode URL.
  ///
  /// PlaybackInfo describes the file rather than the transcode, so the URL is
  /// the only place the target is stated. Null for direct play and for a URL
  /// that carries none of it, which leaves callers on the source values. Each
  /// field is null on its own too, since which ones the server states depends
  /// on what the profile constrained.
  ({
    String? container,
    String? videoCodec,
    String? audioCodec,
    int? videoBitrate,
    int? audioBitrate,
    int? totalBitrate,
  })?
  get deliveredFormat {
    if (playMethod != StreamPlayMethod.transcode) return null;

    final query = Uri.tryParse(streamUrl)?.queryParameters;
    if (query == null || query.isEmpty) return null;

    // Servers differ on the casing of these, so match on a lowered key.
    final lowered = <String, String>{
      for (final entry in query.entries) entry.key.toLowerCase(): entry.value,
    };
    String? text(String key) {
      final value = lowered[key]?.trim();
      return (value == null || value.isEmpty) ? null : value;
    }

    int? number(String key) {
      final parsed = int.tryParse(lowered[key] ?? '');
      return (parsed != null && parsed > 0) ? parsed : null;
    }

    final videoBitrate = number('videobitrate');
    final audioBitrate = number('audiobitrate');
    return (
      // HLS names the segment container, everything else names the container.
      container: text('segmentcontainer') ?? text('container'),
      videoCodec: text('videocodec'),
      audioCodec: text('audiocodec'),
      videoBitrate: videoBitrate,
      audioBitrate: audioBitrate,
      // The server states the two targets separately, so the pair adds up to
      // what it sends. Older URLs carry only the overall cap.
      totalBitrate: (videoBitrate == null && audioBitrate == null)
          ? number('maxstreamingbitrate')
          : (videoBitrate ?? 0) + (audioBitrate ?? 0),
    );
  }

  /// Bits per second on the wire, or null when that is the source figure.
  int? get deliveredBitrate => deliveredFormat?.totalBitrate;
}
