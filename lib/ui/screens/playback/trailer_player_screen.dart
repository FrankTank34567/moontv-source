import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../data/services/sponsorblock_service.dart';
import '../../../data/services/youtube_stream_resolver.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/appletv_preview_player.dart';
import '../../../playback/trailer_stall_watch.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/platform_detection.dart';
import '../../../util/trailer_sources.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/web_youtube_trailer.dart';

class TrailerPlayerScreen extends StatefulWidget {
  final String? videoId;
  final String? trailerUrl;

  const TrailerPlayerScreen({super.key, this.videoId, this.trailerUrl});

  /// The launch ([openYouTubeTrailerElsewhere]), swappable for a test.
  @visibleForTesting
  static Future<bool> Function(String videoId) openInYouTubeApp =
      openYouTubeTrailerElsewhere;

  /// How long after the viewer is back on this app, with the hand-off still
  /// unanswered, the screen gives up waiting and goes back. tvOS answers
  /// `open` once its question is answered, normally as the app comes back;
  /// this only stops a spinner from being left up if that answer never comes.
  static const Duration backWithoutAnswer = Duration(seconds: 3);

  @override
  State<TrailerPlayerScreen> createState() => _TrailerPlayerScreenState();
}

class _TrailerPlayerScreenState extends State<TrailerPlayerScreen> {
  static const _openTimeout = Duration(seconds: 12);
  static const _resolveTimeout = Duration(seconds: 10);

  Player? _player;
  VideoController? _controller;
  AppleTvPreviewPlayer? _appleTvPlayer;
  StreamSubscription<void>? _appleTvCompletedSub;
  StreamSubscription<AppleTvPreviewState>? _appleTvStateSub;
  StreamSubscription<AppleTvPreviewFault>? _appleTvFaultSub;
  TrailerStallWatch? _stallWatch;

  /// One more try after a stall, from YouTube's own single file at the
  /// position it stopped at; a second stall says so on screen.
  bool _stallRetried = false;

  /// What is playing, for the log: `synthesized-hls`, `youtube-file`, ...
  String _sourceKind = 'none';

  /// What the Apple player opened, for the stall retry of a link that is
  /// not YouTube (the same address again, where it stopped).
  String? _openedUrl;
  Map<String, String>? _openedHeaders;
  final Stopwatch _sinceOpen = Stopwatch();
  StreamSubscription<Duration>? _sponsorBlockPositionSub;
  final _sponsorBlockService = SponsorBlockService();
  final _sponsorBlockSession = SponsorBlockSkipSession();
  bool _loading = true;
  String? _error;
  String? _webVideoId;
  bool _useEmbeddedYouTube = false;
  bool _embedFallbackTriggered = false;
  bool _sponsorBlockSeekInFlight = false;
  int _sponsorBlockToken = 0;
  final _screensaverController = GetIt.instance<ScreensaverController>();

  bool get _supportsEmbeddedYouTubePlatform {
    return PlatformDetection.isAndroid ||
        PlatformDetection.isIOS ||
        PlatformDetection.isMacOS;
  }

  @override
  void initState() {
    super.initState();
    // Keep the screen awake and the screensaver disarmed while a trailer plays,
    // matching the other full-screen players.
    _screensaverController.setPlaybackActive(true);
    final resolvedVideoId = _resolvedVideoId();

    if (kIsWeb) {
      if (resolvedVideoId == null || resolvedVideoId.isEmpty) {
        _error = AppLocalizations.of(context).unableToLoadTrailerStream;
      } else {
        _webVideoId = resolvedVideoId;
      }
      _loading = false;
      return;
    }

    // Apple TV, iPhone, iPad: a YouTube trailer opens in the YouTube app
    // (on iPhone and iPad the browser when the app is not there), in every
    // build, rather than in this app at 360p (the owner, 2026-11-14;
    // lib/util/trailer_sources.dart has the order and why). The server's
    // own trailers never come here, and a link that is not YouTube still
    // plays below.
    if (youTubeTrailersOpenInYouTubeApp &&
        resolvedVideoId != null &&
        resolvedVideoId.isNotEmpty) {
      _probe('route=youtube-app why=youtube-trailer');
      unawaited(_handOffToYouTubeApp(resolvedVideoId));
      return;
    }

    if (_supportsEmbeddedYouTubePlatform &&
        resolvedVideoId != null &&
        resolvedVideoId.isNotEmpty) {
      _probe('route=youtube-embed');
      _useEmbeddedYouTube = true;
      _webVideoId = resolvedVideoId;
      _loading = true;
      return;
    }

    _startStreamPlaybackPath();
  }

  /// One `MTV-TRAILER` line. Never the address: it says what is watched.
  void _probe(String line) => mtvProbe('MTV-TRAILER $line');

  static String _secs(Duration? d) =>
      d == null ? '-' : (d.inMilliseconds / 1000).toStringAsFixed(1);

  bool _handOffAnswered = false;
  Timer? _backWithoutAnswerTimer;

  /// Opens the trailer in the YouTube app and leaves this screen; says so
  /// in plain words ([trailerNeedsYouTubeApp]) when no app took it.
  ///
  /// The asking and the answer are logged apart (TV proofs 2026-11-17): the
  /// answer to `open` comes only after the viewer has answered the system's
  /// "Open in YouTube?", so a log with the question and no answer is a
  /// question still on screen. A "no" to that question (the app left the
  /// screen while asking, then `false`) goes back quietly: the YouTube app
  /// is there, so "install the YouTube app" would be wrong.
  Future<void> _handOffToYouTubeApp(String videoId) async {
    final asked = Stopwatch()..start();
    final watch = LeftScreenWatch(onChange: (state) {
      if (_handOffAnswered) return;
      _probe('youtube-app screen=${state.name} before the answer '
          'ms=${asked.elapsedMilliseconds}');
      if (state == AppLifecycleState.resumed) {
        _backWithoutAnswerTimer?.cancel();
        _backWithoutAnswerTimer =
            Timer(TrailerPlayerScreen.backWithoutAnswer, () {
          if (_handOffAnswered || !mounted) return;
          _probe('youtube-app no answer '
              '${TrailerPlayerScreen.backWithoutAnswer.inSeconds}s after '
              'coming back: leaving the screen');
          if (context.canPop()) context.pop();
        });
      }
    })
      ..start();
    _probe('youtube-app asked');
    bool opened;
    try {
      opened = await TrailerPlayerScreen.openInYouTubeApp(videoId);
    } finally {
      _handOffAnswered = true;
      _backWithoutAnswerTimer?.cancel();
      watch.stop();
    }
    _probe('youtube-app opened=$opened ms=${asked.elapsedMilliseconds} '
        'leftScreen=${watch.left}');
    if (!mounted) return;
    if (opened) {
      if (context.canPop()) context.pop();
      return;
    }
    if (watch.left) {
      _probe('youtube-app declined: the system asked and the answer was no');
      if (context.canPop()) context.pop();
      return;
    }
    setState(() {
      _loading = false;
      _error = trailerNeedsYouTubeApp;
    });
  }

  String? _resolvedVideoId() {
    final videoId = widget.videoId;
    if (videoId != null && videoId.isNotEmpty) {
      return videoId;
    }
    final trailerUrl = widget.trailerUrl;
    if (trailerUrl == null || trailerUrl.isEmpty) {
      return null;
    }
    return YouTubeStreamResolver.extractVideoId(trailerUrl);
  }

  void _startStreamPlaybackPath() {
    if (PlatformDetection.useApplePreviewPlayer) {
      _probe('route=apple-preview streamsInApp=$youTubeStreamsInApp');
      unawaited(_openTrailerAppleTv());
      return;
    }
    _probe('route=media-kit');
    _player ??= Player(configuration: const PlayerConfiguration(libass: false));
    _controller ??= VideoController(
      _player!,
      configuration: VideoControllerConfiguration(
        hwdec: PlatformDetection.isLinux ? 'auto-safe' : null,
      ),
    );
    unawaited(_openTrailer());
  }

  void _onEmbeddedPlaybackStarted() {
    if (!mounted || !_loading) {
      return;
    }
    setState(() => _loading = false);
  }

  void _fallBackToStreamPlayback() {
    if (_embedFallbackTriggered || !_useEmbeddedYouTube) {
      return;
    }
    // On Apple the embed is left up for the viewer to start rather than
    // falling back to the stream path. (Written when AVFoundation could not
    // play what the resolver found; since 2026-10-10 the resolver hands
    // Apple an HLS presentation it can play, see youtube_hls_bridge.dart,
    // but the embed is YouTube's own adaptive player and still the first
    // choice on iPhone and iPad, so this stays as it was.)
    if (PlatformDetection.useApplePreviewPlayer) {
      if (_loading) setState(() => _loading = false);
      return;
    }
    _embedFallbackTriggered = true;
    setState(() {
      _useEmbeddedYouTube = false;
      _error = null;
      _loading = true;
    });
    _startStreamPlaybackPath();
  }

  @override
  void dispose() {
    if (_appleTvPlayer != null) {
      _probe('close source=$_sourceKind played=${_stallWatch?.hasPlayed} '
          'state=${_stallWatch?.state} pos=${_secs(_stallWatch?.lastPosition)} '
          'openedFor=${_sinceOpen.elapsed.inSeconds}s');
    }
    _stallWatch?.stop();
    _backWithoutAnswerTimer?.cancel();
    _screensaverController.setPlaybackActive(false);
    _sponsorBlockPositionSub?.cancel();
    _appleTvCompletedSub?.cancel();
    _appleTvStateSub?.cancel();
    _appleTvFaultSub?.cancel();
    unawaited(_appleTvPlayer?.dispose());
    _player?.stop();
    _player?.dispose();
    super.dispose();
  }

  Future<({
    String? streamUrl,
    String? sponsorBlockVideoId,
    bool useYouTubeHeaders,
    bool resolved,
  })>
  _resolveStreamUrl() async {
    String? streamUrl;
    String? sponsorBlockVideoId;
    bool useYouTubeHeaders = false;
    // False when the resolver found nothing for a YouTube trailer and the
    // address is the trailer's own page, which no player here can open.
    var resolved = true;

    if (widget.videoId != null && widget.videoId!.isNotEmpty) {
      sponsorBlockVideoId = widget.videoId;
      streamUrl = await YouTubeStreamResolver.resolve(
        widget.videoId!,
      ).timeout(_resolveTimeout, onTimeout: () => null);
      if (streamUrl != null && streamUrl.isNotEmpty) {
        useYouTubeHeaders = true;
      } else {
        streamUrl = 'https://www.youtube.com/watch?v=${widget.videoId!}';
        useYouTubeHeaders = false;
        resolved = false;
      }
    } else if (widget.trailerUrl != null && widget.trailerUrl!.isNotEmpty) {
      final trailerUrl = widget.trailerUrl!;
      final youtubeVideoId = YouTubeStreamResolver.extractVideoId(trailerUrl);
      sponsorBlockVideoId = youtubeVideoId;
      streamUrl = await YouTubeStreamResolver.resolveFromUrl(
        trailerUrl,
      ).timeout(_resolveTimeout, onTimeout: () => null);
      if (streamUrl != null && streamUrl.isNotEmpty) {
        useYouTubeHeaders = youtubeVideoId != null;
      } else {
        streamUrl = trailerUrl;
        useYouTubeHeaders = false;
        resolved = youtubeVideoId == null;
      }
    }

    return (
      streamUrl: streamUrl,
      sponsorBlockVideoId: sponsorBlockVideoId,
      useYouTubeHeaders: useYouTubeHeaders,
      resolved: resolved,
    );
  }

  Future<void> _openTrailerAppleTv() async {
    final resolveWatch = Stopwatch()..start();
    final resolved = await _resolveStreamUrl();
    if (!mounted) return;
    final streamUrl = resolved.streamUrl;
    _sourceKind = YouTubeStreamResolver.describeKind(streamUrl);
    _probe('resolved source=$_sourceKind ok=${resolved.resolved} '
        'ms=${resolveWatch.elapsedMilliseconds}');
    // A YouTube trailer with nothing that plays to the end (YouTube now
    // cuts its separate files off at about a minute) goes to the YouTube
    // app, as in a build that never fetches YouTube's streams, rather than
    // an AVPlayer open of the trailer's web page that can only fail.
    final videoId = resolved.sponsorBlockVideoId;
    if (!resolved.resolved && videoId != null && videoId.isNotEmpty) {
      _probe('route=youtube-app why=nothing-plays-to-the-end');
      await _handOffToYouTubeApp(videoId);
      return;
    }
    if (streamUrl == null || streamUrl.isEmpty) {
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.unableToLoadTrailerStream;
      });
      return;
    }

    try {
      final player = AppleTvPreviewPlayer();
      _appleTvPlayer = player;
      _sinceOpen.start();
      _probe('open player=${player.playerId} source=$_sourceKind');
      _watchAppleTvPlayer(player);
      _appleTvCompletedSub = player.completedStream.listen((_) {
        _probe('completed pos=${_secs(_stallWatch?.lastPosition)}');
        _stallWatch?.stop();
        if (mounted) Navigator.of(context).maybePop();
      });
      final headers = resolved.useYouTubeHeaders
          ? YouTubeStreamResolver.youtubeHeaders
          : null;
      Future<void> open(String url) {
        _openedUrl = url;
        _openedHeaders = headers;
        return player
            .open(url, headers: headers, volume: 100)
            .timeout(_openTimeout);
      }
      try {
        await open(streamUrl);
      } catch (e) {
        _probe('open failed source=$_sourceKind ${e.runtimeType}');
        // Our own HLS presentation (1080p) was refused: once more with
        // YouTube's own single file (360p) rather than an error.
        final videoId = resolved.sponsorBlockVideoId;
        if (!YouTubeStreamResolver.isSynthesizedHls(streamUrl) ||
            videoId == null) {
          rethrow;
        }
        final plain = await YouTubeStreamResolver.resolve(
          videoId,
          synthesizeHls: false,
        ).timeout(_resolveTimeout, onTimeout: () => null);
        if (plain == null || !mounted) rethrow;
        _sourceKind = YouTubeStreamResolver.describeKind(plain);
        _probe('open retry source=$_sourceKind');
        await open(plain);
      }
      if (!mounted) {
        await player.dispose();
        return;
      }
      await player.resume();
      if (!mounted) {
        await player.dispose();
        return;
      }
      _probe('opened source=$_sourceKind ms=${_sinceOpen.elapsedMilliseconds}');
      _stallWatch?.arm();
      setState(() => _loading = false);
    } on TimeoutException {
      _probe('open timed out source=$_sourceKind');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.trailerTimedOut;
      });
    } catch (e) {
      _probe('open failed for good source=$_sourceKind ${e.runtimeType}');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.playbackFailedForTrailer;
      });
    }
  }

  /// Logs what the player does and watches it for a stall (see
  /// [TrailerStallWatch]): the next report says what played, when it
  /// stopped and why, and the viewer is never left on a frozen picture.
  void _watchAppleTvPlayer(AppleTvPreviewPlayer player) {
    _stallWatch?.stop();
    final watch = TrailerStallWatch(
      onStalledOut: (position, state) =>
          unawaited(_onAppleTvStalled(player, position, 'state=$state')),
      canAct: () =>
          WidgetsBinding.instance.lifecycleState == null ||
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed,
    );
    _stallWatch = watch;
    unawaited(_appleTvStateSub?.cancel());
    unawaited(_appleTvFaultSub?.cancel());
    String? lastState;
    _appleTvStateSub = player.stateStream.listen((s) {
      if (s.state != lastState) {
        lastState = s.state;
        _probe('state=${s.state} pos=${_secs(s.position)} '
            'reason=${s.reason ?? '-'} source=$_sourceKind');
      }
      watch.onState(s);
    });
    _appleTvFaultSub = player.faultStream.listen((f) {
      _probe('fault pos=${_secs(f.position)} reason=${f.reason ?? '-'} '
          'source=$_sourceKind');
      // A fault during the open is the open's to report; after it, act now.
      if (!_loading) {
        watch.stop();
        unawaited(_onAppleTvStalled(
          player,
          f.position ?? watch.lastPosition,
          'fault ${f.reason ?? '-'}',
        ));
      }
    });
  }

  /// Where a stall retry opens from: a YouTube trailer from YouTube's own
  /// single file (kept, though since 2026-11-14 Apple TV, iPhone and iPad
  /// hand YouTube to the YouTube app before this player opens), anything
  /// else, a direct link to a trailer, from the same address again.
  Future<({String url, Map<String, String>? headers})?>
  _sourceForStallRetry() async {
    final videoId = _resolvedVideoId();
    if (videoId != null && videoId.isNotEmpty) {
      final plain = await YouTubeStreamResolver.resolve(
        videoId,
        synthesizeHls: false,
      ).timeout(_resolveTimeout, onTimeout: () => null);
      if (plain == null || plain.isEmpty) return null;
      return (url: plain, headers: YouTubeStreamResolver.youtubeHeaders);
    }
    final url = _openedUrl;
    if (url == null || url.isEmpty) return null;
    return (url: url, headers: _openedHeaders);
  }

  /// The trailer stopped by itself: once more where it stopped (see
  /// [_sourceForStallRetry]), and if that cannot be had or stops too, say
  /// so on screen instead of leaving the picture frozen.
  Future<void> _onAppleTvStalled(
    AppleTvPreviewPlayer player,
    Duration? position,
    String why,
  ) async {
    if (!mounted || !identical(player, _appleTvPlayer)) return;
    _probe('stalled-out pos=${_secs(position)} $why source=$_sourceKind '
        'retried=$_stallRetried');
    if (!_stallRetried) {
      _stallRetried = true;
      final again = await _sourceForStallRetry();
      if (!mounted || !identical(player, _appleTvPlayer)) return;
      if (again != null) {
        _sourceKind = YouTubeStreamResolver.describeKind(again.url);
        _probe('stall retry source=$_sourceKind from=${_secs(position)}');
        try {
          _watchAppleTvPlayer(player);
          await player
              .open(again.url, headers: again.headers, volume: 100)
              .timeout(_openTimeout);
          if (!mounted) return;
          // A fresh open is a fresh native player with its own texture.
          setState(() {});
          if (position != null && position > const Duration(seconds: 1)) {
            await player.seek(position);
          }
          await player.resume();
          _stallWatch?.arm();
          return;
        } catch (e) {
          _probe('stall retry failed ${e.runtimeType}');
        }
      } else {
        _probe('stall retry found nothing');
      }
    }
    if (!mounted) return;
    _stallWatch?.stop();
    unawaited(player.pause());
    final l10n = AppLocalizations.of(context);
    setState(() {
      _loading = false;
      _error = l10n.playbackFailedForTrailer;
    });
  }

  Future<void> _openTrailer() async {
    final resolved = await _resolveStreamUrl();
    final streamUrl = resolved.streamUrl;
    final sponsorBlockVideoId = resolved.sponsorBlockVideoId;
    final useYouTubeHeaders = resolved.useYouTubeHeaders;

    if (!mounted) return;

    if (streamUrl == null || streamUrl.isEmpty) {
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.unableToLoadTrailerStream;
      });
      return;
    }

    try {
      final media = useYouTubeHeaders
          ? Media(streamUrl, httpHeaders: YouTubeStreamResolver.youtubeHeaders)
          : Media(streamUrl);
      await _player!.open(media).timeout(_openTimeout);
      if (!mounted) return;
      setState(() {
        _loading = false;
      });

      if (sponsorBlockVideoId != null && sponsorBlockVideoId.isNotEmpty) {
        _startSponsorBlockTracking(sponsorBlockVideoId);
      } else {
        _clearSponsorBlockTracking();
      }
    } on TimeoutException {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.trailerTimedOut;
      });
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.playbackFailedForTrailer;
      });
    }
  }

  void _clearSponsorBlockTracking() {
    _sponsorBlockToken++;
    _sponsorBlockPositionSub?.cancel();
    _sponsorBlockPositionSub = null;
    _sponsorBlockSeekInFlight = false;
    _sponsorBlockSession.clear();
  }

  void _startSponsorBlockTracking(String videoId) {
    final player = _player;
    if (player == null) {
      _clearSponsorBlockTracking();
      return;
    }

    _clearSponsorBlockTracking();
    final token = ++_sponsorBlockToken;
    _sponsorBlockPositionSub = player.stream.position.listen((position) {
      _handleSponsorBlockPosition(position);
    });

    unawaited(() async {
      final segments = await _sponsorBlockService.fetchSegments(
        videoId,
        categories: sponsorBlockDefaultCategories,
      );
      if (!mounted || token != _sponsorBlockToken) {
        return;
      }
      _sponsorBlockSession.setSegments(segments);
    }());
  }

  void _handleSponsorBlockPosition(Duration position) {
    final player = _player;
    if (player == null || _sponsorBlockSeekInFlight) {
      return;
    }

    final decision = _sponsorBlockSession.checkPosition(position);
    if (!decision.shouldSkip || decision.skipTo == null) {
      return;
    }

    final skipTo = decision.skipTo!;
    if (skipTo <= position + const Duration(milliseconds: 500)) {
      return;
    }

    _sponsorBlockSeekInFlight = true;
    unawaited(() async {
      try {
        await player.seek(skipTo);
      } catch (_) {
      } finally {
        _sponsorBlockSeekInFlight = false;
      }
    }());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: Colors.black,
              child: ((kIsWeb || _useEmbeddedYouTube) && _webVideoId != null)
                  ? Center(
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: WebYouTubeTrailer(
                          videoId: _webVideoId!,
                          muted: false,
                          loop: false,
                          onPlaybackStarted: _onEmbeddedPlaybackStarted,
                          onEmbeddedUnavailable: _useEmbeddedYouTube
                              ? _fallBackToStreamPlayback
                              : null,
                          onAutoplayFailed: _useEmbeddedYouTube
                              ? _fallBackToStreamPlayback
                              : null,
                        ),
                      ),
                    )
                  : PlatformDetection.useApplePreviewPlayer
                  ? (_appleTvPlayer?.textureId != null
                        ? FittedBox(
                            fit: BoxFit.contain,
                            clipBehavior: Clip.hardEdge,
                            child: SizedBox(
                              width: 1920,
                              height: 1080,
                              child: Texture(
                                textureId: _appleTvPlayer!.textureId!,
                              ),
                            ),
                          )
                        : const SizedBox.shrink())
                  : (_controller != null
                        ? Video(
                            controller: _controller!,
                            controls: AdaptiveVideoControls,
                            fit: BoxFit.contain,
                            pauseUponEnteringBackgroundMode: false,
                            fill: Colors.black,
                          )
                        : const SizedBox.shrink()),
            ),
          ),
          if (_loading) const Center(child: CircularProgressIndicator()),
          if (_error != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: IconButton(
                  icon: const AdaptiveIcon(Icons.arrow_back, color: Colors.white),
                  // VoiceOver reads this; the arrow alone has no name.
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: () {
                    _player?.stop();
                    unawaited(_appleTvPlayer?.stop());
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
