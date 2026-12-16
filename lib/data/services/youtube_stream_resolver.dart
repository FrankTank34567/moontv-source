import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;

import '../../util/mtv_probe.dart';
import '../../util/platform_detection.dart';
import '../../util/trailer_sources.dart';
import 'youtube_hls_bridge.dart';

/// YouTube stream resolver with multi-strategy fallback.
/// Tries Innertube → Piped → Invidious fallback.
/// Returns a direct streamable URL or null if resolution fails.
///
/// ONLY IN BUILDS THAT ASK FOR IT (round 9): fetching YouTube's streams
/// outside YouTube's player is an App Review rejection (5.2.3), so [resolve]
/// answers null unless [youTubeStreamsInApp] (lib/util/trailer_sources.dart,
/// which has the order every build takes trailers in). The App Store build
/// compiles the fetching out.
class YouTubeStreamResolver {
  static const _resolveTimeout = Duration(seconds: 8);
  static const _requestTimeout = Duration(seconds: 5);
  static Dio _dio = Dio();

  /// Swaps the HTTP client, so a test can answer the three services with
  /// canned bodies. Null puts a fresh client back.
  @visibleForTesting
  static set debugDio(Dio? dio) => _dio = dio ?? Dio();

  static const _pipedBases = [
    'https://pipedapi.kavin.rocks',
    'https://pipedapi.moomoo.me',
  ];
  static const _invidiousBases = [
    'https://invidious.fdn.fr',
    'https://invidious.privacyredirect.com',
    'https://invidious.projectsegfau.lt',
  ];

  static const _firefoxUa =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) '
      'Gecko/20100101 Firefox/140.0';

  /// The three Innertube client keys, named once instead of five times.
  ///
  /// These are not credentials of this project or of anyone running it. They
  /// are the public client keys Google itself embeds in the YouTube clients
  /// named below, and they are the same three strings for every installation
  /// of those clients in the world. Nothing here can be billed, revoked or
  /// traced to a person.
  ///
  /// Written down because an audit on 2026-09-13 flagged five hardcoded
  /// `AIzaSy...` strings, correctly observing that App Review reads binaries
  /// and a hardcoded Google key attracts questions. The right answer to that
  /// question is this comment, not a hiding place: obfuscating a public
  /// constant would make it look like a secret, which is worse.
  ///
  /// NOT REMOVED, and that is a decision someone should take rather than
  /// inherit. The `?key=` parameter is widely reported to be optional on
  /// `/youtubei/v1/player` when a full client context is supplied. That was
  /// tested here on 2026-09-13 and the test was inconclusive: with the key and
  /// without it, this network got the same `LOGIN_REQUIRED` bot response, so
  /// the two paths were shown to fail identically and never shown to succeed
  /// identically. Dropping the parameter without a working test risks trailer
  /// playback for the households this app is for, which is a worse trade than
  /// a reviewer asking a question that this comment answers.
  static const _keyAndroid = 'YOUTUBE_INNERTUBE_KEY';
  static const _keyWebAndTv = 'YOUTUBE_INNERTUBE_KEY';
  static const _keyIos = 'YOUTUBE_INNERTUBE_KEY';

  static const _youtubeOrigin = 'https://www.youtube.com';
  static const _youtubeReferer = 'https://www.youtube.com/';

  static const Map<String, String> youtubeHeaders = {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0',
    'Referer': 'https://www.youtube.com/',
  };

  static Uri buildEmbedUri(
    String videoId, {
    required bool muted,
    bool autoplay = true,
    bool showControls = false,
    bool loop = true,
    bool enableJsApi = true,
  }) {
    final params = <String, String>{
      if (autoplay) 'autoplay': '1',
      'mute': muted ? '1' : '0',
      'controls': showControls ? '1' : '0',
      'playsinline': '1',
      'rel': '0',
      'iv_load_policy': '3',
      'fs': '0',
      'disablekb': '1',
      if (enableJsApi) 'enablejsapi': '1',
      if (loop) 'loop': '1',
      if (loop) 'playlist': videoId,
    };

    return Uri.https(
      'www.youtube-nocookie.com',
      '/embed/$videoId',
      params,
    );
  }

  static String buildEmbedUrl(
    String videoId, {
    required bool muted,
    bool autoplay = true,
    bool showControls = false,
    bool loop = true,
    bool enableJsApi = true,
  }) {
    return buildEmbedUri(
      videoId,
      muted: muted,
      autoplay: autoplay,
      showControls: showControls,
      loop: loop,
      enableJsApi: enableJsApi,
    ).toString();
  }

  /// Extracts a YouTube video ID from common URL formats.
  static String? extractVideoId(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;

    final host = uri.host.toLowerCase();

    if (host.contains('youtu.be')) {
      return uri.pathSegments.firstOrNull?.isNotEmpty == true
          ? uri.pathSegments.first
          : null;
    }

    if (host.contains('youtube.com')) {
      final v = uri.queryParameters['v'];
      if (v != null && v.isNotEmpty) return v;

      final parts = uri.pathSegments;
      for (var i = 0; i < parts.length - 1; i++) {
        if (parts[i] == 'embed' ||
            parts[i] == 'shorts' ||
            parts[i] == 'v') {
          final candidate = parts[i + 1];
          if (candidate.isNotEmpty) return candidate;
        }
      }
    }

    return null;
  }

  /// Resolves a YouTube video ID to a direct streamable URL.
  /// Returns null if resolution fails or times out.
  ///
  /// [preferHls] asks for YouTube's HLS manifest above every single file.
  /// It is the default wherever the trailer plays in AVPlayer (Apple TV,
  /// iPhone, iPad, Mac): AVPlayer plays HLS natively and adapts it up to
  /// 1080p or 4K as the network allows, while the single files YouTube still
  /// serves with sound in them stop at 360p, and AVPlayer cannot play the
  /// DASH manifest at all. the owner, 2026-10-05: "trailers play in low quality".
  ///
  /// MEASURED 2026-10-10: no client returns a manifest any more, and the only
  /// file with sound in it is 360p. So with [preferHls], when an answer
  /// carries YouTube's separate H.264 picture and AAC sound files, they are
  /// published as an HLS presentation of our own ([YouTubeHlsBridge], 1080p
  /// down to 144p, adaptive) and its address is returned. [synthesizeHls]
  /// false skips that, for a second try after AVPlayer refused one.
  ///
  /// When no manifest comes back the highest-quality file with sound wins,
  /// not the one nearest 480p as before. A timeout returns the best answer
  /// found so far rather than nothing.
  ///
  /// ONLY WHAT PLAYS TO THE END (2026-11-13, the owner's Odyssey trailer froze at
  /// 1:00): YouTube now refuses the adaptive files past about the first
  /// minute (youtube_hls_bridge.dart has the measurement), so a synthesized
  /// presentation is offered only when the end of its files can be read, and
  /// a single file only when its last bytes can. What fails that is skipped
  /// for the next answer; when nothing passes this answers null, and the
  /// caller hands the trailer to the YouTube app or says it cannot play,
  /// rather than showing a picture that stops at a minute.
  static Future<String?> resolve(
    String videoId, {
    bool? preferHls,
    bool? synthesizeHls,
  }) async {
    if (!youTubeStreamsInApp) return null;
    final best = _BestSoFar();
    final hlsFirst = preferHls ?? PlatformDetection.useApplePreviewPlayer;
    final watch = Stopwatch()..start();
    String? answer;
    try {
      answer = await _doResolve(
        videoId,
        hlsFirst: hlsFirst,
        synthesize: synthesizeHls ?? hlsFirst,
        best: best,
      ).timeout(_resolveTimeout, onTimeout: () {
        mtvProbe('MTV-YT resolve timed out; best so far '
            '${best.url == null ? 'none' : best.describe()}');
        return best.url;
      });
    } catch (_) {
      answer = best.url;
    }
    mtvProbe('MTV-YT resolved kind=${describeKind(answer)} '
        'ms=${watch.elapsedMilliseconds}');
    return answer;
  }

  /// What kind of address [url] is, for a log line that must not carry it.
  static String describeKind(String? url) {
    if (url == null || url.isEmpty) return 'none';
    if (isSynthesizedHls(url)) return 'synthesized-hls';
    final uri = Uri.tryParse(url);
    final host = uri?.host ?? '';
    final path = uri?.path ?? '';
    if (host.endsWith('googlevideo.com') && path.contains('manifest')) {
      return 'youtube-manifest';
    }
    if (host.endsWith('googlevideo.com')) return 'youtube-file';
    if (host.contains('youtube.com') || host.contains('youtu.be')) {
      return 'youtube-page';
    }
    if (path.endsWith('.m3u8')) return 'hls';
    return 'file';
  }

  /// Resolves a direct playable stream URL from any trailer URL.
  ///
  /// For YouTube URLs this resolves to a direct stream URL.
  /// For non-YouTube URLs this returns the original URL.
  static Future<String?> resolveFromUrl(
    String trailerUrl, {
    bool? preferHls,
    bool? synthesizeHls,
  }) async {
    final videoId = extractVideoId(trailerUrl);
    if (videoId == null) {
      return trailerUrl;
    }
    if (!youTubeStreamsInApp) return null;
    return resolve(
      videoId,
      preferHls: preferHls,
      synthesizeHls: synthesizeHls,
    );
  }

  /// Whether [url] is one of [YouTubeHlsBridge]'s own presentations, so a
  /// player that could not open it can ask again with `synthesizeHls: false`.
  static bool isSynthesizedHls(String? url) =>
      url != null &&
      url.startsWith('http://127.0.0.1:') &&
      url.contains('/yt/') &&
      url.endsWith('/master.m3u8');

  /// The bridge the synthesized presentations are published on.
  @visibleForTesting
  static YouTubeHlsBridge bridge = YouTubeHlsBridge.instance;

  static Future<String?> _doResolve(
    String videoId, {
    required bool hlsFirst,
    required bool synthesize,
    required _BestSoFar best,
  }) async {
    final innertube = await _tryInnertube(
      videoId,
      hlsFirst: hlsFirst,
      synthesize: synthesize,
      best: best,
    );
    if (innertube != null) return innertube;

    // The single file in hand is checked now, before the slower services
    // are asked, so a timeout later hands back one that plays to the end.
    await best.verify(bridge);

    for (final base in _pipedBases) {
      final piped = await _tryPiped(videoId, base, best: best);
      if (piped != null) return piped;
    }

    // Invidious gives single files only (its formatStreams), so with a file
    // already in hand from an earlier service there is nothing to gain here.
    await best.verify(bridge);
    if (best.url != null) return best.url;

    for (final base in _invidiousBases) {
      final invidious = await _tryInvidious(videoId, base);
      if (invidious == null) continue;
      if (await bridge.fileReachesEnd(invidious)) return invidious;
      mtvProbe('MTV-YT invidious file cut short');
    }

    return best.url;
  }

  static Future<String?> _tryPiped(
    String videoId,
    String baseUrl, {
    required _BestSoFar best,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$baseUrl/streams/$videoId',
        options: Options(
          sendTimeout: _requestTimeout,
          receiveTimeout: _requestTimeout,
          headers: {'User-Agent': _firefoxUa},
        ),
      );

      final data = response.data;
      if (data == null) return null;

      final hls = data['hls'] as String?;
      if (hls != null && hls.isNotEmpty) return hls;

      final videoStreams = (data['videoStreams'] as List?)
          ?.whereType<Map<String, dynamic>>()
          .toList();
      if (videoStreams == null) return null;

      final muxed = videoStreams
          .where((s) =>
              (s['videoOnly'] as bool? ?? true) == false &&
              (s['url'] as String?) != null)
          .toList();

      // A single file is kept as the fallback, and the next service is
      // still asked for a manifest.
      best.offer(muxed);
      return null;
    } catch (_) {
      return null;
    }
  }

  static Future<String?> _tryInvidious(String videoId, String baseUrl) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$baseUrl/api/v1/videos/$videoId',
        options: Options(
          sendTimeout: _requestTimeout,
          receiveTimeout: _requestTimeout,
        ),
      );

      final data = response.data;
      if (data == null) return null;

      final formatStreams = (data['formatStreams'] as List?)
          ?.whereType<Map<String, dynamic>>()
          .where((s) => (s['url'] as String?) != null)
          .toList();

      if (formatStreams != null && formatStreams.isNotEmpty) {
        return _pickBestUrl(formatStreams);
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  static Future<String?> _tryInnertube(
    String videoId, {
    required bool hlsFirst,
    required bool synthesize,
    required _BestSoFar best,
  }) async {
    const clients = [
      _InnertubeClient(
        name: 'ANDROID_VR',
        nameId: '28',
        version: '1.60.19',
        userAgent:
            'com.google.android.apps.youtube.vr.oculus/1.60.19 '
            '(Linux; U; Android 12L; Quest 3 Build/SQ3A.220605.009.A1) gzip',
        apiKey: _keyAndroid,
        platform: 'MOBILE',
        extra: {
          'deviceMake': 'Oculus',
          'deviceModel': 'Quest 3',
          'osName': 'Android',
          'osVersion': '12L',
          'androidSdkVersion': '32',
        },
      ),
      _InnertubeClient(
        name: 'TVHTML5_SIMPLY_EMBEDDED_PLAYER',
        nameId: '85',
        version: '2.0',
        userAgent:
            'Mozilla/5.0 (SMART-TV; LINUX; Tizen 6.0) AppleWebKit/538.1 '
            '(KHTML, like Gecko) Version/6.0 TV Safari/538.1',
        apiKey: _keyWebAndTv,
        platform: 'TV',
        embedContext: true,
      ),
      _InnertubeClient(
        name: 'IOS',
        nameId: '5',
        version: '20.10.4',
        userAgent:
            'com.google.ios.youtube/20.10.4 (iPhone16,2; U; CPU iOS 18_3_2 like Mac OS X;)',
        apiKey: _keyIos,
        platform: 'MOBILE',
        extra: {
          'deviceMake': 'Apple',
          'deviceModel': 'iPhone16,2',
          'osName': 'iOS',
          'osVersion': '18.3.2.22D82',
        },
      ),
      _InnertubeClient(
        name: 'ANDROID',
        nameId: '3',
        version: '20.10.41',
        userAgent:
            'com.google.android.youtube/20.10.41 (Linux; U; Android 11) gzip',
        apiKey: _keyAndroid,
        platform: 'MOBILE',
        extra: {
          'deviceMake': 'Google',
          'deviceModel': 'Pixel 5',
          'osName': 'Android',
          'osVersion': '11',
          'androidSdkVersion': '30',
        },
      ),
      _InnertubeClient(
        name: 'WEB',
        nameId: '1',
        version: '2.20250312.04.00',
        userAgent: _firefoxUa,
        apiKey: _keyWebAndTv,
        platform: 'DESKTOP',
      ),
    ];

    for (final client in _clientOrder(clients, hlsFirst: hlsFirst)) {
      try {
        final response = await _dio.post<Map<String, dynamic>>(
          'https://www.youtube.com/youtubei/v1/player?key=${client.apiKey}&prettyPrint=false',
          data: {
            'videoId': videoId,
            'context': {
              'client': {
                'clientName': client.name,
                'clientVersion': client.version,
                'hl': 'en',
                'gl': 'US',
                'platform': client.platform,
                ...client.extra,
              },
              if (client.embedContext)
                'thirdParty': {'embedUrl': _youtubeReferer},
            },
            'contentCheckOk': true,
            'racyCheckOk': true,
          },
          options: Options(
            sendTimeout: _requestTimeout,
            receiveTimeout: _requestTimeout,
            headers: {
              'Content-Type': 'application/json',
              'User-Agent': client.userAgent,
              'Origin': _youtubeOrigin,
              'Referer': _youtubeReferer,
              'X-YouTube-Client-Name': client.nameId,
              'X-YouTube-Client-Version': client.version,
            },
          ),
        );

        final data = response.data;
        if (data == null) continue;

        final status = (data['playabilityStatus'] as Map?)?['status'];
        final streaming = data['streamingData'] as Map?;
        mtvProbe('MTV-YT client=${client.name} status=$status '
            'hls=${streaming?['hlsManifestUrl'] != null} '
            'files=${(streaming?['formats'] as List?)?.length ?? 0} '
            'adaptive=${(streaming?['adaptiveFormats'] as List?)?.length ?? 0}');

        final manifest = innertubeManifestUrl(data, allowDash: !hlsFirst);
        if (manifest != null) return manifest;
        best.offer(innertubeMuxedFormats(data));
        if (synthesize) {
          final own = await _synthesizedHls(data, best, client.name);
          if (own != null) return own;
        }
      } catch (e) {
        mtvProbe('MTV-YT client=${client.name} failed ${e.runtimeType}');
      }
    }

    return null;
  }

  /// Our own HLS presentation of this answer's separate files, when its best
  /// picture is taller than the best file with sound seen so far.
  static Future<String?> _synthesizedHls(
    Map<String, dynamic> playerResponse,
    _BestSoFar best,
    String clientName,
  ) async {
    final streamingData = _playableStreamingData(playerResponse);
    final adaptive = (streamingData?['adaptiveFormats'] as List?)
        ?.whereType<Map<String, dynamic>>()
        .toList();
    if (adaptive == null || adaptive.isEmpty) return null;
    final chosen = chooseHlsRenditions(adaptive);
    if (chosen == null) return null;
    if ((chosen.video.first.height ?? 0) <= best.height) return null;
    final itags = '${chosen.video.first.itag}+${chosen.audio.itag}';
    try {
      final uri = await bridge.publish(chosen.video, chosen.audio);
      mtvProbe('MTV-YT synthesized client=$clientName itags=$itags '
          'height=${chosen.video.first.height} reachesEnd=true');
      return uri.toString();
    } on YouTubeCutShortException catch (e) {
      mtvProbe('MTV-YT synthesized client=$clientName itags=$itags '
          'cut-short itag=${e.itag} status=${e.statusCode}');
      return null;
    } catch (e) {
      mtvProbe('MTV-YT synthesized client=$clientName itags=$itags '
          'failed ${e.runtimeType}');
      return null;
    }
  }

  /// The order the Innertube clients are asked in.
  ///
  /// With [hlsFirst] the iOS client goes first: it is the one that answers
  /// with `hlsManifestUrl` for an ordinary video, where the Android VR client
  /// (first otherwise, because it needs no proof-of-origin token) answers
  /// with single files only, and the first of those used to win.
  static List<_InnertubeClient> _clientOrder(
    List<_InnertubeClient> clients, {
    required bool hlsFirst,
  }) {
    if (!hlsFirst) return clients;
    return [
      ...clients.where((c) => c.name == 'IOS'),
      ...clients.where((c) => c.name != 'IOS'),
    ];
  }

  /// The manifest in an Innertube player answer, or null.
  ///
  /// HLS first, always. DASH only where the player can read it ([allowDash]):
  /// AVPlayer cannot, so on Apple a DASH answer is no answer.
  @visibleForTesting
  static String? innertubeManifestUrl(
    Map<String, dynamic> playerResponse, {
    required bool allowDash,
  }) {
    final streamingData = _playableStreamingData(playerResponse);
    if (streamingData == null) return null;

    final hlsUrl = streamingData['hlsManifestUrl'] as String?;
    if (hlsUrl != null && hlsUrl.isNotEmpty) {
      return hlsUrl;
    }

    if (allowDash) {
      final dashUrl = streamingData['dashManifestUrl'] as String?;
      if (dashUrl != null && dashUrl.isNotEmpty) {
        return dashUrl;
      }
    }
    return null;
  }

  /// The single files with sound in an Innertube player answer.
  @visibleForTesting
  static List<Map<String, dynamic>> innertubeMuxedFormats(
    Map<String, dynamic> playerResponse,
  ) {
    final streamingData = _playableStreamingData(playerResponse);
    if (streamingData == null) return const [];
    return (streamingData['formats'] as List?)
            ?.whereType<Map<String, dynamic>>()
            .where((s) => (s['url'] as String?) != null && _streamHasAudio(s))
            .toList() ??
        const <Map<String, dynamic>>[];
  }

  static Map<String, dynamic>? _playableStreamingData(
    Map<String, dynamic> playerResponse,
  ) {
    final playability =
        playerResponse['playabilityStatus'] as Map<String, dynamic>?;
    final status = playability?['status'] as String?;
    if (status != null && status != 'OK') {
      return null;
    }
    return playerResponse['streamingData'] as Map<String, dynamic>?;
  }

  /// The best single file of [streams]: see [streamScore].
  @visibleForTesting
  static String? pickBestUrl(List<Map<String, dynamic>> streams) =>
      _pickBestUrl(streams);

  static String? _pickBestUrl(List<Map<String, dynamic>> streams) {
    if (streams.isEmpty) return null;

    String? bestUrl;
    int bestScore = -1 << 20;

    for (final s in streams) {
      final url = s['url'] as String?;
      if (url == null) continue;

      final score = streamScore(s);
      if (score > bestScore) {
        bestScore = score;
        bestUrl = url;
      }
    }

    return bestUrl ?? (streams.first['url'] as String?);
  }

  /// How good a single file is, higher better.
  ///
  /// Whether it can play comes first, in whole tiers: sound in it, then an
  /// MP4/H.264 file (what every player here decodes in hardware), VP9 and AV1
  /// last. Within a tier the HIGHER resolution wins, up to 4320 lines. It
  /// used to be the one nearest 480p, which picked 480p or 360p over a 720p
  /// file of the same kind (the owner, 2026-10-05: "trailers play in low quality").
  @visibleForTesting
  static int streamScore(Map<String, dynamic> stream) {
    final mime = (stream['mimeType'] as String? ?? '').toLowerCase();
    final container = (stream['container'] as String? ?? '').toLowerCase();
    final quality = _qualityFromStream(stream);

    final hasAudio = _streamHasAudio(stream);
    final isMp4 = mime.contains('video/mp4') || container == 'mp4';
    final isH264 = mime.contains('avc1') || mime.contains('h264');
    final isVp9 = mime.contains('vp9') || mime.contains('vp09');
    final isAv1 = mime.contains('av01') || mime.contains('av1');
    final isHls = (stream['hls'] as bool? ?? false) ||
        (stream['isHLS'] as bool? ?? false);

    var tier = 0;
    if (hasAudio) tier += 8;
    if (isMp4) tier += 2;
    if (isH264) tier += 2;
    if (isVp9) tier -= 2;
    if (isAv1) tier -= 3;
    if (isHls) tier += 1;

    // Unknown resolution sorts below every known one of its tier.
    final lines = quality > 0 ? quality.clamp(144, 4320) : 0;
    return tier * 10000 + lines;
  }

  static int _qualityFromStream(Map<String, dynamic> stream) {
    final qualityStr = (stream['quality'] as String? ??
            stream['qualityLabel'] as String? ??
            '')
        .split(RegExp(r'[p@]'))
        .first
        .trim();
    return int.tryParse(qualityStr) ?? 0;
  }

  static bool _streamHasAudio(Map<String, dynamic> stream) {
    final mime = (stream['mimeType'] as String? ?? '').toLowerCase();
    final audioCodec = (stream['audioCodec'] as String? ?? '').toLowerCase();
    return ((stream['videoOnly'] as bool?) == false) ||
        mime.contains('mp4a') ||
        mime.contains('opus') ||
        mime.contains('vorbis') ||
        mime.contains('audio') ||
        audioCodec.isNotEmpty;
  }
}

/// The best single file seen so far, kept while the services are still being
/// asked for a manifest, and returned when none answers with one.
///
/// Every file offered is kept, so when [verify] finds the best one cut short
/// (YouTube refuses its end) the next best takes its place.
class _BestSoFar {
  final _offered = <Map<String, dynamic>>[];
  final _refused = <String>{};
  final _verified = <String>{};

  Map<String, dynamic>? get _best {
    Map<String, dynamic>? best;
    var bestScore = -1 << 30;
    for (final s in _offered) {
      final u = s['url'] as String?;
      if (u == null || _refused.contains(u)) continue;
      final score = YouTubeStreamResolver.streamScore(s);
      if (score > bestScore) {
        bestScore = score;
        best = s;
      }
    }
    return best;
  }

  String? get url => _best?['url'] as String?;

  /// The picture height of [url], 0 when unknown or none.
  int get height {
    final b = _best;
    return b == null ? 0 : YouTubeStreamResolver._qualityFromStream(b);
  }

  /// The itag and height of [url], for a log line.
  String describe() {
    final b = _best;
    if (b == null) return 'none';
    return 'itag=${b['itag'] ?? '-'} '
        'height=${YouTubeStreamResolver._qualityFromStream(b)}';
  }

  void offer(List<Map<String, dynamic>> streams) {
    for (final s in streams) {
      if (s['url'] is! String) continue;
      _offered.add(s);
    }
  }

  /// Checks the best file reads to its end; a file that does not is set
  /// aside and the next best checked, until one passes or none is left.
  Future<void> verify(YouTubeHlsBridge bridge) async {
    while (true) {
      final b = _best;
      if (b == null) return;
      final u = b['url'] as String;
      if (_verified.contains(u)) return;
      final length = b['contentLength'];
      final ok = await bridge.fileReachesEnd(
        u,
        contentLength: length is int
            ? length
            : (length is String ? int.tryParse(length) : null),
      );
      mtvProbe('MTV-YT file ${describe()} reachesEnd=$ok');
      if (ok) {
        _verified.add(u);
        return;
      }
      _refused.add(u);
    }
  }
}

class _InnertubeClient {
  final String name;
  final String nameId;
  final String version;
  final String userAgent;
  final String apiKey;
  final String platform;
  final Map<String, Object?> extra;
  final bool embedContext;

  const _InnertubeClient({
    required this.name,
    required this.nameId,
    required this.version,
    required this.userAgent,
    required this.apiKey,
    required this.platform,
    this.extra = const {},
    this.embedContext = false,
  });
}
