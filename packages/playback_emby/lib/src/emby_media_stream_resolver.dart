
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

class EmbyMediaStreamResolver implements MediaStreamResolver {
  final MediaServerClient _client;

  EmbyMediaStreamResolver(this._client);

  @override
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
  }) async {
    final itemId = MediaStreamResolver.extractItemId(mediaItem);

    final resolvedMediaSourceId =
        MediaStreamResolver.resolveStaticMediaSourceId(mediaItem, mediaSourceId);
    // A live channel's PlaybackInfo opens a tuner, so a server fault on it is
    // never sent again from the API layer (see `postPlaybackInfo`).
    final opensLiveStream = MediaStreamResolver.isLiveTvChannel(mediaItem);

    // [remuxOf]: ask again for the server's own remux of a live stream this
    // resolve already opened (see [MediaStreamResolver.isServerLoopbackRelay]).
    Future<PlaybackInfoResult> fetchPlaybackInfo(
      String? sourceId, {
      PlaybackMediaSource? remuxOf,
    }) async {
      final remux = remuxOf != null;
      final request = PlaybackInfoRequest(
        itemId: itemId,
        mediaSourceId: sourceId,
        deviceProfile: remux
            ? MediaStreamResolver.withoutDirectPlayProfiles(deviceProfile)
            : deviceProfile,
        maxStreamingBitrate: maxStreamingBitrate,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        startTimeTicks: startTimeTicks,
        enableDirectPlay: remux ? false : enableDirectPlay,
        enableDirectStream: remux ? false : enableDirectStream,
        enableTranscoding: remux ? true : enableTranscoding,
        liveStreamId: remux ? remuxOf.liveStreamId : liveStreamId,
      );
      final rawInfo = await _client.playbackApi.getPlaybackInfo(
        itemId,
        requestBody: request.toJson(),
        userId: _client.userId,
        startTimeTicks: startTimeTicks,
        opensLiveStream: opensLiveStream,
      );
      final parsed = PlaybackInfoResult.fromJson(rawInfo);
      if (parsed.errorCode != null) {
        throw Exception('Playback error: ${parsed.errorCode}');
      }
      if (parsed.mediaSources.isEmpty) {
        throw Exception('No media sources available for item $itemId');
      }
      return parsed;
    }

    // An id the item does not list passes through so the server can resolve
    // drifted ids without discarding an explicit version pick. If the server
    // cant resolve it either the id is just stale, so retry without it and
    // play the server's default version instead of failing outright.
    final staticIds = MediaStreamResolver.staticMediaSourceIds(mediaItem);
    final isUnverifiedSourceId = resolvedMediaSourceId != null &&
        resolvedMediaSourceId.isNotEmpty &&
        staticIds.isNotEmpty &&
        !staticIds.contains(resolvedMediaSourceId);

    PlaybackInfoResult? info;
    try {
      info = await fetchPlaybackInfo(resolvedMediaSourceId);
    } catch (e) {
      // A live open that the server faulted on is not a stale id: asking
      // again without the id would open the same dead tuner a second time.
      if (!isUnverifiedSourceId || e is LiveStreamOpenException) rethrow;
    }
    info ??= await fetchPlaybackInfo(null);

    var source = _selectBestSource(info.mediaSources, preferredId: resolvedMediaSourceId);
    var directPlayAsked = enableDirectPlay;
    // A live source on the server's own loopback that is not its
    // LiveStreamFiles remux (a relay): unreachable from here and a 404 once
    // rebased, so ask for the server's remux of the stream already opened.
    if (source.liveStreamId != null &&
        source.liveStreamId!.isNotEmpty &&
        enableTranscoding &&
        (enableDirectPlay || enableDirectStream) &&
        MediaStreamResolver.isServerLoopbackRelay(source.path)) {
      final firstInfo = info;
      try {
        info = await fetchPlaybackInfo(source.id, remuxOf: source);
        source = _selectBestSource(info.mediaSources, preferredId: source.id);
        directPlayAsked = false;
      } catch (_) {
        info = firstInfo;
      }
    }
    var (url, playMethod) = _resolveStreamUrl(
      itemId,
      source,
      enableDirectPlay: directPlayAsked,
    );

    if (playMethod == StreamPlayMethod.transcode || playMethod == StreamPlayMethod.directStream) {
      url = MediaStreamResolver.applyStreamIndices(url, audioStreamIndex, subtitleStreamIndex);
      url = url
          .replaceFirst(RegExp(r'\?StartTimeTicks=\d+&', caseSensitive: false), '?')
          .replaceFirst(RegExp(r'[&?]StartTimeTicks=\d+', caseSensitive: false), '');
    }

    url = _appendAuth(url);

    final externalSubs = MediaStreamResolver.extractExternalSubtitles(
      source.mediaStreams,
      _client.baseUrl,
      keepIndex: subtitleStreamIndex ?? source.defaultSubtitleStreamIndex,
    );
    final authedSubs = externalSubs
        .map(
          (s) => ExternalSubtitle(
            deliveryUrl: _appendAuth(s.deliveryUrl),
            title: s.title,
            language: s.language,
            codec: s.codec,
            isDefault: s.isDefault,
            isForced: s.isForced,
            streamIndex: s.streamIndex,
          ),
        )
        .toList();

    final mediaType = MediaStreamResolver.detectMediaType(
      source.mediaStreams,
      fallbackUrl: url,
    );
    final videoRangeType = source.mediaStreams
        .where((stream) => stream['Type'] == 'Video')
        .map((stream) => stream['VideoRangeType']?.toString())
        .firstWhere((value) => value != null && value.isNotEmpty, orElse: () => null);
    final normalizationGainDb =
        MediaStreamResolver.extractNormalizationGainDb(source.mediaStreams);

    return StreamResolutionResult(
      streamUrl: url,
      mediaSourceId: source.id,
      liveStreamId: source.liveStreamId,
      playSessionId: info.playSessionId,
      playMethod: playMethod,
      container: source.container,
      videoRangeType: videoRangeType,
      mediaType: mediaType,
      normalizationGainDb: normalizationGainDb,
      externalSubtitles: authedSubs,
      mediaStreams: source.mediaStreams,
      selectedAudioStreamIndex: source.defaultAudioStreamIndex,
      selectedSubtitleStreamIndex: source.defaultSubtitleStreamIndex,
      transcodingReasons: mergeTranscodeReasons(
        playMethod: playMethod,
        serverReasons: source.transcodingReasons,
        mediaStreams: source.mediaStreams,
        container: source.container,
        sourceBitrate: source.bitrate,
        maxStreamingBitrate: maxStreamingBitrate,
        audioStreamIndex: audioStreamIndex ?? source.defaultAudioStreamIndex,
        subtitleStreamIndex:
            subtitleStreamIndex ?? source.defaultSubtitleStreamIndex,
        deviceProfile: deviceProfile,
      ),
      serverOfferedDirectPlay: source.supportsDirectPlay,
      directPlayRequested: directPlayAsked,
      sourceBitrate: source.bitrate,
    );
  }

  String _appendAuth(String url) {
    final token = _client.accessToken;
    if (token == null || token.isEmpty) {
      return url;
    }
    // By origin, not by string prefix (privacy audit 2026-11-15): a prefix
    // also matched `https://server.example.com.cdn.net`, which then got the
    // access token in its query.
    if (!isServerAddress(url, _client.baseUrl)) {
      return url;
    }
    final lower = url.toLowerCase();
    if (lower.contains('api_key=') || lower.contains('x-emby-token=')) {
      return url;
    }
    final separator = url.contains('?') ? '&' : '?';
    return '$url${separator}api_key=${Uri.encodeComponent(token)}';
  }

  PlaybackMediaSource _selectBestSource(
    List<PlaybackMediaSource> sources, {
    String? preferredId,
  }) {
    if (preferredId != null) {
      final preferred = sources.where((s) => s.id == preferredId).firstOrNull;
      if (preferred != null) return preferred;
    }
    PlaybackMediaSource? directStream;
    PlaybackMediaSource? transcode;
    for (final s in sources) {
      if (s.supportsDirectPlay) return s;
      directStream ??= s.supportsDirectStream ? s : null;
      transcode ??= s.supportsTranscoding ? s : null;
    }
    return directStream ?? transcode ?? sources.first;
  }

  (String, StreamPlayMethod) _resolveStreamUrl(
    String itemId,
    PlaybackMediaSource source, {
    bool enableDirectPlay = true,
  }) {
    final remotePath = source.path;
    final isManagedLiveStream =
        source.liveStreamId != null && source.liveStreamId!.isNotEmpty;
    if (MediaStreamResolver.isRemoteDirectPlayEligible(
      enableDirectPlay: enableDirectPlay,
      isRemote: source.isRemote,
      isManagedLiveStream: isManagedLiveStream,
      supportsDirectPlay: source.supportsDirectPlay,
      protocol: source.protocol,
      path: remotePath,
      serverBaseUrl: _client.baseUrl,
    )) {
      return (remotePath!, StreamPlayMethod.directPlay);
    }

    // Live TV: play the source path directly instead of the HLS transcode.
    // Server-served path is a remux -> directStream (keeps the live session);
    // a remote upstream -> directPlay.
    if (MediaStreamResolver.isLiveSourceDirectPlayEligible(
      enableDirectPlay: enableDirectPlay,
      isManagedLiveStream: isManagedLiveStream,
      path: remotePath,
    )) {
      final resolvedPath =
          MediaStreamResolver.rebaseLiveServerPath(remotePath!, _client.baseUrl);
      final method = isServerAddress(resolvedPath, _client.baseUrl)
          ? StreamPlayMethod.directStream
          : StreamPlayMethod.directPlay;
      return (resolvedPath, method);
    }

    if (source.supportsDirectPlay) {
      return (
        _client.playbackApi.getStreamUrl(itemId, mediaSourceId: source.id),
        StreamPlayMethod.directPlay,
      );
    }
    if (source.supportsDirectStream && source.directStreamUrl != null) {
      return (
        '${_client.baseUrl}${source.directStreamUrl}',
        StreamPlayMethod.directStream,
      );
    }
    if (source.supportsTranscoding && source.transcodingUrl != null) {
      return (
        '${_client.baseUrl}${source.transcodingUrl}',
        StreamPlayMethod.transcode,
      );
    }
    return (
      _client.playbackApi.getStreamUrl(itemId, mediaSourceId: source.id),
      StreamPlayMethod.directPlay,
    );
  }
}
