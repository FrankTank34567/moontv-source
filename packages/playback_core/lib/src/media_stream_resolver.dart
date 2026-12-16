import 'stream_resolution_result.dart';
import 'web_platform.dart';

/// The HLS start rule for a live channel (TODO-LOG 2026-10-23 23:43 local time).
///
/// With no `SegmentLength`/`MinSegments` on the client's transcoding profile,
/// Jellyfin cuts 3 s segments of a live channel and waits for three of them
/// before it answers the playlist: 9 s of picture that arrives at real time.
/// Jellyfin 12 has no server setting for it; only the client's profile
/// carries these. Measured on the remote site's antenna channel N.1, N.1 and N.1:
/// about 10.5 s from the request to a playable playlist today, about 4.2 s
/// with `SegmentLength: 1, MinSegments: 1` (MinSegments 2 cost 0.3 to 0.6 s
/// more).
///
/// Returns a copy of [profile] with both set on every HLS transcoding entry
/// that does not already say otherwise; [profile] itself is never changed
/// (a backend hands out one profile map per call, but a caller may hold on to
/// it). Null stays null.
Map<String, dynamic>? withLiveHlsStartRule(Map<String, dynamic>? profile) {
  if (profile == null) return null;
  final entries = profile['TranscodingProfiles'];
  if (entries is! List) return profile;
  return <String, dynamic>{
    ...profile,
    'TranscodingProfiles': [
      for (final entry in entries)
        if (entry is Map &&
            entry['Protocol']?.toString().toLowerCase() == 'hls')
          <String, dynamic>{
            ...entry.cast<String, dynamic>(),
            'SegmentLength': entry['SegmentLength'] ?? liveHlsSegmentLength,
            'MinSegments': entry['MinSegments'] ?? liveHlsMinSegments,
          }
        else
          entry,
    ],
  };
}

/// Seconds per HLS segment asked for on a live channel ([withLiveHlsStartRule]).
const int liveHlsSegmentLength = 1;

/// Segments the server waits for before it answers a live playlist.
const int liveHlsMinSegments = 1;

abstract class MediaStreamResolver {
  static String extractItemId(dynamic mediaItem) {
    if (mediaItem is Map) return mediaItem['Id'] as String;
    return mediaItem.id as String;
  }

  /// True for a live TV channel: resolving one opens a live stream on the
  /// server, which is a tuner on an antenna channel. The server lists
  /// channels as `Type: "TvChannel"` (checked against the household's
  /// server, /LiveTv/Channels, 2026-09-25); `LiveTvChannel` is the name the
  /// app's own routing also accepts. Read off a map, an item's `type`, or an
  /// item's `rawData`, whichever the caller handed over.
  static bool isLiveTvChannel(dynamic mediaItem) {
    bool channelType(Object? raw) {
      final type = raw?.toString();
      return type == 'TvChannel' || type == 'LiveTvChannel';
    }

    if (mediaItem is Map) return channelType(mediaItem['Type']);
    try {
      final dynamic dyn = mediaItem;
      if (channelType(dyn.type)) return true;
    } catch (_) {}
    try {
      final dynamic raw = (mediaItem as dynamic).rawData;
      if (raw is Map) return channelType(raw['Type']);
    } catch (_) {}
    return false;
  }

  static String? resolveStaticMediaSourceId(
    dynamic mediaItem,
    String? mediaSourceId,
  ) {
    if (mediaSourceId == null || mediaSourceId.isEmpty) return mediaSourceId;
    final sources = _staticMediaSources(mediaItem);
    if (sources == null || sources.isEmpty) return mediaSourceId;
    // A recording that is still being written carries one media source that
    // stands in for the unfinished file: `Type: "Placeholder"`, `Size: 0`, no
    // streams listed, and the item's own id. Naming that id when asking for
    // playback is refused outright -- measured 2026-09-14 against the live
    // server, which answered `{"MediaSources": [], "ErrorCode":
    // "NoCompatibleStream"}` -- while asking without naming a source returns
    // the real, playable one. So an item whose only sources are placeholders
    // gets no id at all, and the server picks. Nothing is lost by that: a
    // placeholder is never one version among several for the viewer to choose
    // between.
    if (sources.every(isPlaceholderMediaSource)) return null;
    final staticIds = sources.map(_mediaSourceId).toSet();
    if (staticIds.contains(mediaSourceId)) return mediaSourceId;
    // A live session id maps back to the static source that opened it.
    for (final source in sources) {
      if (source is Map && source['LiveStreamId']?.toString() == mediaSourceId) {
        return _mediaSourceId(source);
      }
    }
    // With one version the id can only be a stale session id, so remap it.
    // With several versions the id is the caller's explicit pick, and servers
    // whose ids drift from the cached item, like remux, still resolve it, so
    // collapsing to the first version here would discard the selection.
    if (staticIds.length == 1) return staticIds.first;
    return mediaSourceId;
  }

  /// The ids of the item's cached static media sources, empty when the item
  /// carries none. Lets callers tell a verified id from one that only passed
  /// through [resolveStaticMediaSourceId] for the server to resolve.
  static Set<String> staticMediaSourceIds(dynamic mediaItem) {
    final sources = _staticMediaSources(mediaItem);
    if (sources == null || sources.isEmpty) return const <String>{};
    // Placeholder ids are left out for the reason given in
    // [resolveStaticMediaSourceId]: they are not stream ids, so treating one as
    // a verified id would stop the caller retrying without it.
    return sources
        .where((source) => !isPlaceholderMediaSource(source))
        .map(_mediaSourceId)
        .toSet();
  }

  /// A media source that stands in for a file the server has not finished
  /// writing, such as a recording still in progress.
  ///
  /// It has an id, so it looks like a source, but there is nothing behind it to
  /// stream and asking for it by id is refused. See
  /// [resolveStaticMediaSourceId] for the measurement.
  static bool isPlaceholderMediaSource(dynamic source) {
    if (source is! Map) return false;
    if (source['Type']?.toString() == 'Placeholder') return true;
    final size = source['Size'];
    final streams = source['MediaStreams'];
    return size is num && size == 0 && streams is List && streams.isEmpty;
  }

  static List<dynamic>? _staticMediaSources(dynamic mediaItem) {
    if (mediaItem is Map) return mediaItem['MediaSources'] as List<dynamic>?;
    try {
      return mediaItem.mediaSources as List<dynamic>?;
    } catch (_) {
      return null;
    }
  }

  static String _mediaSourceId(dynamic source) {
    if (source is Map) return (source['Id'] ?? source['id']).toString();
    return source.id.toString();
  }

  /// Whether a managed live stream (Live TV) should be played directly from its
  /// source `path` instead of the server's HLS transcode session.
  ///
  /// Live sources are reported by the server as transcode-only, so without this
  /// they always transcode. The source `path` is a direct/remux feed: either the
  /// upstream URL, or the server's own remuxed stream (e.g. Jellyfin's
  /// `/LiveTv/LiveStreamFiles/.../stream.ts`). Playing it directly avoids the
  /// re-encoding HLS pipeline (the manager's error -> re-resolve-with-transcode
  /// fallback covers codecs the player can't handle). Excluded on web
  /// (cross-origin direct play is blocked there).
  static bool isLiveSourceDirectPlayEligible({
    required bool enableDirectPlay,
    required bool isManagedLiveStream,
    required String? path,
  }) {
    if (!enableDirectPlay || isWebPlatform || !isManagedLiveStream) return false;
    return path != null &&
        (path.startsWith('http://') || path.startsWith('https://'));
  }

  /// Whether a remote HTTP source `path` (typically a `.strm` file, which the
  /// server reports as `Protocol: Http` + `IsRemote: true` with the URL from the
  /// file as its `Path`) can be fetched by this client instead of streaming
  /// through the server.
  ///
  /// A `.strm` URL is written from the server's point of view, so it often names
  /// a host only the server can reach: loopback, or a LAN address. Handing that
  /// to the player from a device outside that network gives a black screen. The
  /// server can always reach it, so the safe answer is to fall through to
  /// `/Videos/{id}/stream` and let the server pull the source.
  ///
  /// Loopback is never usable. A private/LAN host is only usable when we reached
  /// the server itself over a private address, which means we're on that network.
  /// Public hosts stay direct so genuine internet sources aren't proxied for no
  /// reason. Excluded on web (cross-origin direct play is blocked there) and
  /// whenever direct play is off, so a forced transcode isn't handed a raw URL.
  static bool isRemoteDirectPlayEligible({
    required bool enableDirectPlay,
    required bool isRemote,
    required bool isManagedLiveStream,
    required bool supportsDirectPlay,
    required String? protocol,
    required String? path,
    required String serverBaseUrl,
  }) {
    if (!enableDirectPlay || isWebPlatform) return false;
    if (!isRemote || !supportsDirectPlay || isManagedLiveStream) return false;
    if (protocol?.toLowerCase() != 'http') return false;
    if (path == null ||
        !(path.startsWith('http://') || path.startsWith('https://'))) {
      return false;
    }

    final host = Uri.tryParse(path)?.host.toLowerCase() ?? '';
    if (host.isEmpty || _isLoopbackHost(host)) return false;
    if (!_isPrivateHost(host)) return true;

    final serverHost = Uri.tryParse(serverBaseUrl)?.host.toLowerCase() ?? '';
    return _isPrivateHost(serverHost);
  }

  static final RegExp _privateIpv6 = RegExp(r'^(f[cd]|fe[89ab])');

  static bool _isLoopbackHost(String host) =>
      host == 'localhost' || host == '::1' || host.startsWith('127.');

  /// Hosts that only resolve inside the server's own network: RFC1918 and
  /// link-local ranges, unique-local and link-local IPv6, mDNS names, and bare
  /// single-label hostnames.
  static bool _isPrivateHost(String host) {
    if (_isLoopbackHost(host)) return true;
    if (host.contains(':')) return _privateIpv6.hasMatch(host);
    if (host.startsWith('10.') ||
        host.startsWith('192.168.') ||
        host.startsWith('169.254.')) {
      return true;
    }
    if (host.startsWith('172.')) {
      final parts = host.split('.');
      final secondOctet = parts.length > 1 ? int.tryParse(parts[1]) : null;
      if (secondOctet != null && secondOctet >= 16 && secondOctet <= 31) {
        return true;
      }
    }
    if (host.endsWith('.local')) return true;
    return !host.contains('.');
  }

  /// A live source path on the SERVER's own loopback that is not its
  /// `/LiveTv/LiveStreamFiles/` remux: another service on the server's
  /// loopback (a relay or proxy, e.g. a channel proxy's
  /// `http://127.0.0.1:8097/gate/.../index.m3u8`). Only the server can reach
  /// it. [rebaseLiveServerPath] moves it onto the server's address, where that
  /// route does not exist (HTTP 404), so such a source is never direct-played
  /// or direct-streamed from the client: it plays through the server's own HLS
  /// remux. Judged on the path alone (any port, any site, any relay), never
  /// on a channel list.
  static bool isServerLoopbackRelay(String? path) {
    if (path == null) return false;
    final uri = Uri.tryParse(path);
    if (uri == null || !uri.hasAuthority) return false;
    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') return false;
    if (!_isLoopbackHost(uri.host.toLowerCase())) return false;
    return !uri.path.toLowerCase().contains('/livetv/livestreamfiles/');
  }

  /// [profile] with no direct play entries, so the server answers with its
  /// HLS transcode/remux (the same profile `getDeviceProfile(
  /// useProgressiveTranscode: true)` builds). The caller's map is not changed.
  static Map<String, dynamic>? withoutDirectPlayProfiles(
    Map<String, dynamic>? profile,
  ) {
    if (profile == null) return null;
    return <String, dynamic>{
      ...profile,
      'DirectPlayProfiles': const <Map<String, dynamic>>[],
    };
  }

  /// Re-authorities a server-owned Live TV path onto the connected server base.
  ///
  /// Emby/Jellyfin can return the server's own remux endpoint
  /// (`/LiveTv/LiveStreamFiles/{id}/stream.ts`) as an ABSOLUTE URL built with
  /// the server's internal bind address — loopback or a container-private host
  /// (e.g. `http://127.0.0.1:8096/LiveTv/LiveStreamFiles/…`) — when it sits
  /// behind a reverse proxy that doesn't set a published server URL. That host
  /// is unreachable from a remote client, so the direct-play/-stream branch must
  /// not use it verbatim. This swaps the scheme+host+port to [baseUrl] while
  /// preserving the path and query. Genuine remote upstream URLs (not a server
  /// LiveStreamFiles endpoint and not a loopback host) are returned unchanged.
  static String rebaseLiveServerPath(String path, String baseUrl) {
    final uri = Uri.tryParse(path);
    if (uri == null || !uri.hasAuthority) return path;

    final host = uri.host.toLowerCase();
    final isLoopback =
        host == 'localhost' || host == '::1' || host.startsWith('127.');
    final isServerRemux = uri.path.contains('/LiveTv/LiveStreamFiles/');
    if (!isLoopback && !isServerRemux) return path;

    final base = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    return uri.hasQuery ? '$base${uri.path}?${uri.query}' : '$base${uri.path}';
  }

  static String applyStreamIndices(String url, int? audioStreamIndex, int? subtitleStreamIndex) {
    try {
      final uri = Uri.parse(url);
      final params = Map<String, String>.from(uri.queryParameters);

      // Emby & Jellyfin streaming URLs use PascalCase stream indices. Emby's
      // query-parameter binding is case-INSENSITIVE, so emitting BOTH
      // `AudioStreamIndex` and `audioStreamIndex` makes the server merge the two
      // values into "1,1", which fails integer parsing -> HTTP 500 on the
      // manifest ("Failed to open" / source error, especially when resuming an
      // audio-transcoded stream). Emit a single canonical key and strip every
      // other casing (exact-key remove would miss e.g. server-echoed variants).
      if (audioStreamIndex != null) {
        params.removeWhere((key, _) => key.toLowerCase() == 'audiostreamindex');
        params['AudioStreamIndex'] = '$audioStreamIndex';
      }

      if (subtitleStreamIndex != null &&
          (subtitleStreamIndex >= 0 || subtitleStreamIndex == -1)) {
        params.removeWhere(
          (key, _) => key.toLowerCase() == 'subtitlestreamindex',
        );
        if (subtitleStreamIndex >= 0) {
          params['SubtitleStreamIndex'] = '$subtitleStreamIndex';
        }
      }

      return uri.replace(queryParameters: params).toString();
    } catch (_) {
      return url;
    }
  }

  /// Which subtitle streams the app offers at all, set by the app (its
  /// subtitle language setting). Null offers every one. Streams it turns down
  /// are not asked of the server ([extractExternalSubtitles]), so a file with
  /// dozens of subtitle tracks does not have the server extract them all.
  static bool Function(Map<String, dynamic> stream)? subtitleStreamFilter;

  /// Whether [stream] is offered, or is [keepIndex] (the subtitle this start
  /// asks for, which is always delivered).
  static bool subtitleStreamOffered(
    Map<String, dynamic> stream, {
    int? keepIndex,
  }) {
    if (keepIndex != null && keepIndex >= 0 && stream['Index'] == keepIndex) {
      return true;
    }
    final filter = subtitleStreamFilter;
    return filter == null || filter(stream);
  }

  /// The subtitles the player is handed as separate files, in stream order:
  /// those the server can deliver externally and [subtitleStreamFilter]
  /// offers, plus [keepIndex] whatever its language. The resolution keeps
  /// this one list, and the track numbering follows it
  /// (TrackOrdinalMapper.effectiveExternalSubtitles), so leaving a stream
  /// out here cannot renumber the others.
  static List<ExternalSubtitle> extractExternalSubtitles(
    List<Map<String, dynamic>> mediaStreams,
    String baseUrl, {
    int? keepIndex,
  }) {
    final subs = <ExternalSubtitle>[];
    for (final stream in mediaStreams) {
      if (stream['Type'] != 'Subtitle') continue;
      if (!subtitleStreamOffered(stream, keepIndex: keepIndex)) continue;
      final deliveryUrl = stream['DeliveryUrl'] as String?;
      if (deliveryUrl == null || deliveryUrl.isEmpty) continue;
      final isExternal = stream['IsExternal'] == true;
      final supportsExternal = stream['SupportsExternalStream'] == true;
      if (!isExternal && !supportsExternal) continue;
      subs.add(ExternalSubtitle(
        deliveryUrl: '$baseUrl$deliveryUrl',
        title: stream['DisplayTitle'] as String? ??
            stream['Title'] as String?,
        language: stream['Language'] as String?,
        codec: (stream['Codec'] as String?) ?? 'srt',
        isDefault: stream['IsDefault'] as bool? ?? false,
        isForced: stream['IsForced'] as bool? ?? false,
        streamIndex: stream['Index'] as int?,
      ));
    }
    return subs;
  }

  static String detectMediaType(
    List<Map<String, dynamic>> mediaStreams, {
    String fallbackUrl = '',
  }) {
    var hasVideo = false;
    var hasAudio = false;

    for (final stream in mediaStreams) {
      final type = stream['Type']?.toString().toUpperCase();
      if (type == 'VIDEO') {
        hasVideo = true;
      } else if (type == 'AUDIO') {
        hasAudio = true;
      }
      if (hasVideo && hasAudio) {
        break;
      }
    }

    if (hasVideo) {
      return 'video';
    }
    if (hasAudio) {
      return 'audio';
    }

    final uri = Uri.tryParse(fallbackUrl);
    final path = uri?.path.toLowerCase() ?? fallbackUrl.toLowerCase();
    const audioExtensions = <String>{
      '.mp3',
      '.flac',
      '.aac',
      '.m4a',
      '.ogg',
      '.opus',
      '.wav',
      '.alac',
      '.ape',
      '.wma',
    };
    for (final ext in audioExtensions) {
      if (path.endsWith(ext)) {
        return 'audio';
      }
    }

    return 'video';
  }

  static double? extractNormalizationGainDb(
    List<Map<String, dynamic>> mediaStreams,
  ) {
    for (final stream in mediaStreams) {
      if ((stream['Type']?.toString().toUpperCase() ?? '') != 'AUDIO') {
        continue;
      }

      for (final key in const <String>[
        'NormalizationGain',
        'normalizationGain',
        'ReplayGain',
        'replayGain',
        'TrackGain',
        'trackGain',
      ]) {
        final parsed = _parseGain(stream[key]);
        if (parsed != null) {
          return parsed;
        }
      }
    }
    return null;
  }

  static double? _parseGain(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      final normalized = value.trim().replaceAll(
        RegExp(r'\s*dB\s*$', caseSensitive: false),
        '',
      );
      return double.tryParse(normalized);
    }
    return null;
  }

  /// [liveStreamId], when given, is a live stream this client already holds
  /// open for [mediaItem]. The server is asked to answer from that stream
  /// rather than open the channel again (`LiveStreamId` on `PlaybackInfo`),
  /// so the answer costs no second consumer. Without it every `PlaybackInfo`
  /// on a channel is one more consumer of the tuner, and each needs its own
  /// close: the iPhone's re-resolve for its audio track opened channel N.2
  /// twice and closed it once on 2026-10-05, which held a tuner after the
  /// viewer had left (see `PlaybackManager._playCurrentItem`).
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    String? liveStreamId,
  });
}
