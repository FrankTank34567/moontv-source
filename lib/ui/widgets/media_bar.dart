import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:moonfin/ui/widgets/top_toolbar.dart';

import 'nav_pill_metrics.dart';
import 'offline_aware_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/media_bar_slide_item.dart';
import '../../input/remote_play.dart';
import '../../data/models/media_bar_state.dart';
import '../../data/services/background_service.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../data/services/sponsorblock_service.dart';
import '../../data/services/youtube_stream_resolver.dart';
import '../../data/viewmodels/media_bar_view_model.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../navigation/app_router.dart';
import '../navigation/destinations.dart';
import '../screensaver/screensaver_controller.dart';
import '../../util/trailer_sources.dart' show embeddedYouTubePreviewPlatformHere;
import '../../util/language_matching.dart';
import '../../util/idiom/apple_tv_accessibility.dart';
import '../../util/memory_pressure.dart';
import '../../util/overlay_color_palette.dart';
import '../../util/focus/input_mode_tracker.dart';
import '../../util/overview_text.dart';
import '../../util/platform_detection.dart';
import '../../util/system_motion.dart';
import '../../l10n/app_localizations.dart';
import '../../playback/appletv_preview_player.dart';
import '../../playback/html_video_backend_profile.dart';
import '../../playback/inline_preview_engine.dart';
import '../../playback/media3_player_backend.dart';
import 'adaptive/adaptive_glass.dart';
import 'adaptive/content_surface.dart';
import 'bounded_network_image.dart';
import 'focus/focus_lift.dart';
import 'fullscreen_backdrop_switcher.dart';
import 'ken_burns_image.dart';
import 'navigation_layout.dart';
import 'mediabar/bookshelf_layout.dart';
import 'mediabar/aya_media_bar.dart';
import 'mediabar/gallery_coverflow.dart';
export 'mediabar/hero_decode_width.dart';
import 'mediabar/gallery_layout.dart';
import 'mediabar/hero_decode_width.dart';
import 'mediabar/media_bar_status_focus.dart';
import 'mediabar/media_bar_title.dart';
import 'mediabar/media_bar_trailer_visibility.dart';
import 'rating_display.dart';
import 'web_local_trailer.dart';
import 'web_youtube_trailer.dart';
import 'app_glass_button.dart';

final Logger _trailerLog = Logger();

/// The slides whose pictures are fetched and decoded ahead of time around
/// [center], out of [count].
///
/// Apple TV takes the next slide only, the one auto-advance goes to (it wraps
/// to the first after the last). Two either side at 3840 was four 33 MB
/// decodes started at once on every return to home, about 130 MB in flight
/// (audit row I3, fix F4). Other platforms keep two either side.
@visibleForTesting
List<int> mediaBarPrefetchIndices(
  int center,
  int count, {
  bool appleTv = PlatformDetection.isAppleTV,
}) {
  if (count <= 1) return const <int>[];
  if (appleTv) {
    final next = (center + 1) % count;
    return next == center ? const <int>[] : <int>[next];
  }
  return <int>[
    for (final i in [center + 1, center + 2, center - 1, center - 2])
      if (i >= 0 && i < count) i,
  ];
}

/// Whether the bar warms up to eleven more slides in the background after the
/// first ones load. Not on Apple TV, where every one of them is a 33 MB
/// decode that pushes the rows' own artwork out of the image cache (fix F4).
@visibleForTesting
bool mediaBarWarmsInBackground({bool appleTv = PlatformDetection.isAppleTV}) =>
    !appleTv;

List<Shadow> get _textShadows => [
  Shadow(blurRadius: 4, color: AppColorScheme.scrim.withValues(alpha: 0.54)),
];

class MediaBar extends StatefulWidget {
  /// Tests only: answers "is Home the route on show" in place of the app's
  /// router, which a widget test does not drive.
  @visibleForTesting
  static bool Function()? debugOnHomeRoute;

  final MediaBarViewModel viewModel;
  final UserPreferences prefs;
  final bool externallyPaused;
  final double height;
  final Future<void> Function()? onNavigateDown;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateLeft;
  final FocusNode? focusNode;

  const MediaBar({
    super.key,
    required this.viewModel,
    required this.prefs,
    this.externallyPaused = false,
    this.height = 220,
    this.onNavigateDown,
    this.onNavigateUp,
    this.onNavigateLeft,
    this.focusNode,
  });

  @override
  State<MediaBar> createState() => _MediaBarState();
}

class _MediaBarState extends State<MediaBar>
    with WidgetsBindingObserver
    implements AudioOwnable {
  static const _openTimeout = Duration(seconds: 10);
  static const _previewRevealDelay = Duration(seconds: 3);
  static const _trailerPrepareDebounce = Duration(milliseconds: 500);
  static const _trailerResolveTimeout = Duration(seconds: 10);
  static const _trailerReadyTimeout = Duration(seconds: 5);
  static const _youtubeRevealBufferDelay = Duration(milliseconds: 900);
  static const _trailerFailureRetryDelay = Duration(minutes: 5);
  // Longer than the embedded player's own autoplay timeout plus the reveal
  // buffer, so its failure path always gets to run first.
  static const _trailerRevealWatchdogTimeout = Duration(seconds: 12);

  final _backgroundService = GetIt.instance<BackgroundService>();
  final _playbackManager = GetIt.instance<PlaybackManager>();
  final _audioArbiter = GetIt.instance<PlaybackArbiter>();
  final _screensaverController = GetIt.instance<ScreensaverController>();
  // The playback module only registers a Media3 backend on some platforms, so
  // ask the container instead of repeating its platform list here.
  final Media3PlayerBackend? _media3TrailerBackend =
      GetIt.instance.isRegistered<Media3PlayerBackend>()
      ? GetIt.instance<Media3PlayerBackend>()
      : null;
  final _sponsorBlockService = SponsorBlockService();
  final _sponsorBlockSession = SponsorBlockSkipSession();
  bool _isHomeRouteActive = true;
  bool _isHomeRouteTopmost = true;

  /// The decode width each hero picture was first drawn at, by URL.
  ///
  /// A picture keeps its width for as long as it is on screen. The width
  /// follows [MemoryPressure.isConstrained], and if a picture already showing
  /// were rebuilt at a new width, its image would be swapped for one that is
  /// still decoding and the hero would blink to nothing in between. So a
  /// width is chosen when a picture first appears, and a slide change drops
  /// every choice but the outgoing picture's (it is still fading out), so
  /// each picture that comes on screen is sized for the memory there is at
  /// that moment. A memory warning sets [MemoryPressure.isConstrained] before
  /// anyone hears of it, so nothing here listens for one: what is on screen at
  /// the warning keeps its decode until the slide changes, and everything
  /// drawn after it is reduced. Dropping the choices at the warning as well
  /// would only reach the picture still fading out, and blink it.
  final Map<String, int> _heroDecodeCaps = <String, int>{};

  /// The display-sized decode width for a picture appearing now
  /// ([mediaBarHeroDecodeWidth]).
  int _heroDecodeWidthNow() => mediaBarHeroDecodeWidth(
        screenWidth: MediaQuery.sizeOf(context).width,
        devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
        mobile: PlatformDetection.isIOS,
        constrained: MemoryPressure.instance.isConstrained,
      );

  int _heroDecodeCapFor(String url) =>
      _heroDecodeCaps.putIfAbsent(url, _heroDecodeWidthNow);

  /// The decode width a prefetch of [url] should use: the one the hero will
  /// ask for when it draws [url], so the prefetch lands under the same image
  /// cache key instead of decoding the picture a second time.
  int _heroPrefetchCapFor(String url) =>
      _heroDecodeCaps[url] ?? _heroDecodeWidthNow();

  /// Whether the hero backdrop is drawn at all (fix F5, audit row I2).
  ///
  /// The home route stays mounted under the player, and a mounted hero keeps
  /// its decoded picture (33 MB on Apple TV) however hard the image cache is
  /// cleared. So the hero lets go of its picture once home is both not the
  /// current route and fully covered. "Fully covered" is [TickerMode]: the
  /// navigator turns it off for a route under an opaque route once that
  /// route's transition has finished, and back on the moment a pop starts. So
  /// nothing disappears while a screen is still fading in over home, a
  /// dialog over home (not opaque) leaves the hero alone, and on the way back
  /// the picture fades in over the hero's ordinary 600 ms crossfade
  /// ([CoveredBackdropGate]). Focus is untouched: only the picture goes,
  /// never the bar's focus node. Read in build: [TickerMode.valuesOf] makes
  /// the bar rebuild when it changes, and the route's current flag behind
  /// [_isHomeRouteActive] arrives through didChangeDependencies, which
  /// rebuilds as well.
  ///
  /// With nothing on screen, every decode width chosen so far is forgotten,
  /// so the picture that comes back is sized for the memory there is then
  /// (fix F4) rather than for what there was when it was last drawn.
  bool _heroVisible(BuildContext context) {
    final visible =
        TickerMode.valuesOf(context).enabled || _isHomeRouteActive;
    if (!visible) _heroDecodeCaps.clear();
    return visible;
  }

  Timer? _autoAdvanceTimer;
  bool _isPaused = false;
  int _currentIndex = 0;

  bool _readyHooksAppliedForCurrentLoad = false;

  DateTime? _keyDownTime;

  /// Whether the bar holds focus, which is what the hero's lift and light
  /// follow. The handler used to record only a timestamp, so a remote landing
  /// on the hero changed nothing on screen.
  bool _heroFocused = false;

  Player? _trailerPlayer;
  VideoController? _trailerController;
  AppleTvPreviewPlayer? _appleTvTrailerPlayer;
  StreamSubscription<void>? _appleTvTrailerCompletedSub;
  bool _trailerUsingAppleTv = false;
  StreamSubscription<bool>? _mainPlaybackSub;
  StreamSubscription<bool>? _trailerCompletedSub;
  StreamSubscription<bool>? _media3TrailerCompletedSub;
  StreamSubscription<Map<String, dynamic>>? _media3EventSub;
  StreamSubscription<Duration>? _trailerPositionSub;
  Timer? _trailerRevealTimer;
  Timer? _trailerPrepareTimer;
  Timer? _mainPlaybackInactiveTimer;
  Timer? _youTubeRevealTimer;
  Timer? _trailerRevealWatchdog;
  Timer? _trailerCoverTimer;

  /// The one owner of the trailer/backdrop crossfade. See
  /// [MediaBarTrailerVisibility] for why this is a state machine and not the
  /// bare double it replaced: eight scattered writers could race a playing
  /// trailer's opacity back to 0 and up again, which popped the static backdrop
  /// in at full brightness (a photosensitive-seizure hazard, not a cosmetic
  /// glitch). Nothing outside the helpers below may mutate it.
  final MediaBarTrailerVisibility _trailerVisibility =
      MediaBarTrailerVisibility();

  double get _trailerVideoOpacity => _trailerVisibility.videoOpacity;

  /// A trailer surface is actually mounted right now. Must stay in lockstep with
  /// the mount conditions in [_buildVideoOverlays]; if it ever claimed a surface
  /// that is not there, the backdrop would be hidden with nothing drawn over it.
  bool get _hasTrailerSurface =>
      _activeYouTubeVideoId != null ||
      _activeWebTrailerUrl != null ||
      _trailerUsingMedia3 ||
      // Was missing before this fix, which left the backdrop at full opacity
      // underneath every AppleTvPreviewPlayer trailer (macOS/iOS/tvOS) so any
      // dip in the video layer showed the still image instantly.
      (_trailerUsingAppleTv && _appleTvTrailerPlayer?.textureId != null) ||
      _trailerController != null;

  /// Whether a trailer is the visible layer. Drives the layouts that swap
  /// chrome for the trailer; it is not what hides the backdrop.
  bool get _trailerLayerVisible =>
      _hasTrailerSurface && _trailerVisibility.isRevealed;

  /// Whether the backdrop may stop painting.
  ///
  /// Permanently false, deliberately. Hiding the backdrop under a fully opaque
  /// trailer is correct in theory and saves compositing an unseen image, but it
  /// assumes the video layer NEVER has a gap. On macOS the Apple TV preview
  /// texture does drop frames, and with nothing behind it those gaps rendered
  /// as full-screen BLACK -- trading the original bright-image flash for a dark
  /// one, which is the same photosensitivity problem wearing a different
  /// colour (reported 2026-09-07, immediately after the first fix).
  ///
  /// Leaving the backdrop painted underneath makes a texture gap fall back to
  /// the item's own still image instead of black. That is safe now in a way it
  /// was NOT before: the original bug was the video layer's opacity dipping to
  /// reveal this image, and [MediaBarTrailerVisibility] now makes a 1 -> 0 -> 1
  /// dip unrepresentable. So the image can only ever be revealed by a genuine
  /// stop or item change, never by a blip.
  ///
  /// The cost is compositing one hidden image per frame while a trailer plays.
  /// That is a cheap price for "a dropped frame shows the poster, not a strobe".
  bool get _trailerCoversBackdrop => false;

  /// Matches the trailer overlays' AnimatedOpacity duration; the cover latch
  /// waits this long plus a margin so it never trips mid-fade.
  static const _trailerCrossfadeDuration = Duration(milliseconds: 800);
  static const _trailerCoverLatchDelay = Duration(milliseconds: 1100);

  /// Reacts to a transition the caller already applied to [_trailerVisibility],
  /// re-arming the cover latch and rebuilding only when the machine actually
  /// moved. Every trailer opacity transition goes through here, so pass the
  /// bool the transition returned: `_applyTrailerVisibility(_trailerVisibility
  /// .reveal(id))`.
  ///
  /// [rebuild] is false for callers that are already inside a setState, or that
  /// run during build/deactivate where setState would throw.
  void _applyTrailerVisibility(bool changed, {bool rebuild = true}) {
    if (!changed) return;
    _trailerCoverTimer?.cancel();
    _trailerCoverTimer = null;
    final revealedItemId = _trailerVisibility.isRevealed
        ? _trailerVisibility.itemId
        : null;
    if (revealedItemId != null) {
      // Latch the backdrop off only after the trailer layer has provably
      // finished fading in, so the backdrop never changes while it is visible.
      _trailerCoverTimer = Timer(_trailerCoverLatchDelay, () {
        if (!mounted) return;
        if (_trailerVisibility.markCoveringBackdrop(revealedItemId)) {
          setState(() {});
        }
      });
    }
    if (rebuild && mounted) setState(() {});
  }

  String? _activeTrailerItemId;
  String? _pendingTrailerItemId;
  int _trailerResolveId = 0;
  bool _trailerRevealArmed = false;
  bool _isTrailerPlayingValue = false;
  bool get _isTrailerPlaying => _isTrailerPlayingValue;
  set _isTrailerPlaying(bool value) {
    _isTrailerPlayingValue = value;
    _publishTrailerImmersive(value);
  }

  /// Mirrors the trailer-playing state into the chrome-fade notifier. Writes
  /// defer to post-frame mid-build (cancel runs from deactivate) so the
  /// ancestor NavigationLayout is not marked dirty during build.
  void _publishTrailerImmersive(bool value) {
    // Keep the screensaver from arming while a trailer plays on any backend.
    _screensaverController.setMediaBarTrailerActive(value);
    if (NavigationLayout.trailerImmersiveNotifier.value == value) return;
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.idle ||
        phase == SchedulerPhase.postFrameCallbacks) {
      NavigationLayout.trailerImmersiveNotifier.value = value;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Re-derive the value because the state may have changed again
        // within the frame.
        NavigationLayout.trailerImmersiveNotifier.value =
            mounted && _isTrailerPlayingValue;
      });
    }
  }
  bool _mainPlaybackActive = false;
  bool _trailerUsingMedia3 = false;
  String? _activeYouTubeVideoId;
  String? _pendingYouTubeVideoId;
  String? _retainedYouTubeVideoId;
  String? _activeWebTrailerUrl;
  String? _pendingWebTrailerUrl;
  bool _embeddedYouTubeAvailable = true;
  bool _sponsorBlockSeekInFlight = false;
  int _sponsorBlockToken = 0;
  String? _lastSyncedMakdBackdropUrl;
  int? _media3PlatformViewId;
  bool _bookshelfLoadingOverlay = false;
  bool _galleryLoadingOverlay = false;
  // Failure times per item. Mobile gets another try after
  // _trailerFailureRetryDelay because timeouts there are usually transient.
  // Other platforms stay blocked for the rest of the session.
  final Map<String, DateTime> _failedTrailerAt = <String, DateTime>{};
  late bool _lastHardwareDecodingEnabled;
  late bool _lastUseMedia3TrailerEngine;

  bool get _hideLeftNavArrowForSidebar {
    if (PlatformDetection.useMobileUi) return false;
    return widget.prefs.get(UserPreferences.navbarPosition) ==
        NavbarPosition.left;
  }

  Color _mediaBarOverlayColor() {
    return OverlayColorPalette.resolveColor(
      widget.prefs.get(UserPreferences.mediaBarOverlayColor),
    );
  }

  double _mediaBarOverlayOpacity() {
    final value = widget.prefs
        .get(UserPreferences.mediaBarOverlayOpacity)
        .toDouble();
    return value.clamp(0.0, 100.0) / 100.0;
  }

  @override
  void initState() {
    super.initState();
    _lastHardwareDecodingEnabled = widget.prefs.get(
      UserPreferences.hardwareDecoding,
    );
    _lastUseMedia3TrailerEngine = _useMedia3TrailerEngine();
    _mainPlaybackActive = _playbackManager.state.isPlaying;
    _mainPlaybackSub = _playbackManager.state.playingStream.listen(
      _onMainPlaybackChanged,
    );
    _media3EventSub = _media3TrailerBackend?.errorStream.listen(
      _onMedia3BackendEvent,
      onError: (_) {},
    );
    _isHomeRouteActive = _isHomeRouteCurrent();
    appRouter.routerDelegate.addListener(_syncHomeRouteActive);
    PlayerRouteObserver.instance.isPlayerActive
        .addListener(_onPlayerRouteChanged);
    widget.viewModel.addListener(_onStateChanged);
    widget.prefs.addListener(_onPrefsChanged);
    // The Apple TV's Auto-Play Video Previews setting is a ceiling on the
    // trailer ([UserPreferences.resolveMediaBarTrailerPreview], audit D5), so
    // a change to it is handled as a change to the app's own trailer setting:
    // a trailer playing when it is turned off stops.
    AppleTvAccessibility.instance.addListener(_onPrefsChanged);
    _screensaverController.visible.addListener(_onScreensaverVisibleChanged);
    _memory = MemoryPressure.instance
      ..constrained.addListener(_onMemoryConstrainedChanged);
    WidgetsBinding.instance.addObserver(this);
    _audioArbiter.register(this);
    // The home list recycles this widget past its cache extent, and by then
    // the view model is already loaded so it never notifies again. Without
    // this the bar would come back with no trailer.
    if (PlatformDetection.isMobile) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _startAutoAdvance();
        _scheduleTrailerForCurrentSlide();
      });
    }
  }

  // _scheduleTrailerPreview re-checks the route and the prefs itself, so the
  // pause is the only guard left to apply here.
  void _scheduleTrailerForCurrentSlide() {
    if (widget.externallyPaused) return;
    final items = widget.viewModel.items;
    if (_currentIndex >= items.length) return;
    _scheduleTrailerPreview(items[_currentIndex]);
  }

  /// The instance listened to, kept so dispose removes the listener from the
  /// same one even if a test swaps [MemoryPressure.instance] in between.
  late final MemoryPressure _memory;

  /// Memory started or stopped counting as short (a warning, or tvOS 27's
  /// reduced-resource preference; see [MemoryPressure.isConstrained]). A
  /// trailer playing or on its way is stopped when it starts, and the current
  /// slide's trailer is offered again when it ends. A microtask, so a change
  /// raised in the middle of a build still reaches this state after it.
  void _onMemoryConstrainedChanged() {
    scheduleMicrotask(() {
      if (!mounted) return;
      if (_memory.isConstrained) {
        _cancelTrailerPreview();
      } else {
        _scheduleTrailerForCurrentSlide();
      }
    });
  }

  // Stop any playing trailer when the screensaver comes up so its audio does
  // not keep sounding behind the overlay.
  void _onScreensaverVisibleChanged() {
    if (_screensaverController.visible.value) {
      _cancelTrailerPreview();
    }
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.mediaBarTrailer;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    _cancelTrailerPreview();
    // The native preview player's stop only pauses, so its decode pipeline
    // and frame pump stay resident. Fine across an ambient handoff, but main
    // playback is about to build its own pipeline, so release the player
    // outright. A new one is created per trailer anyway.
    if (PlatformDetection.useApplePreviewPlayer &&
        reason != RevokeReason.ambientHandoff) {
      await _disposeTrailerPlayer();
      return;
    }
    try {
      await _trailerPlayer?.stop();
    } catch (_) {}
    try {
      await _appleTvTrailerPlayer?.stop();
    } catch (_) {}
    try {
      await _media3TrailerBackend?.release();
    } catch (_) {}
  }

  @override
  void deactivate() {
    // Stop playback if the widget is recycled before the async dispose() runs.
    _cancelTrailerPreview(rebuild: false);
    super.deactivate();
  }

  @override
  void dispose() {
    _isTrailerPlayingValue = false;
    _publishTrailerImmersive(false);
    _audioArbiter.unregister(this);
    _autoAdvanceTimer?.cancel();
    _trailerRevealTimer?.cancel();
    _trailerPrepareTimer?.cancel();
    _mainPlaybackInactiveTimer?.cancel();
    _youTubeRevealTimer?.cancel();
    _trailerRevealWatchdog?.cancel();
    _trailerCoverTimer?.cancel();
    _mainPlaybackSub?.cancel();
    _media3EventSub?.cancel();
    unawaited(_disposeTrailerPlayer());
    widget.viewModel.removeListener(_onStateChanged);
    widget.prefs.removeListener(_onPrefsChanged);
    AppleTvAccessibility.instance.removeListener(_onPrefsChanged);
    _screensaverController.visible.removeListener(_onScreensaverVisibleChanged);
    _memory.constrained.removeListener(_onMemoryConstrainedChanged);
    WidgetsBinding.instance.removeObserver(this);
    appRouter.routerDelegate.removeListener(_syncHomeRouteActive);
    PlayerRouteObserver.instance.isPlayerActive
        .removeListener(_onPlayerRouteChanged);
    super.dispose();
  }

  // Re-evaluate the persistent Media3 view's mount condition, and stop any
  // trailer the new route now covers. Main playback already cancels through
  // the audio arbiter, but a player route with no audio of its own, like the
  // photo viewer, does not.
  //
  // The trailer player is freed outright rather than just stopped. A stopped
  // mpv instance keeps its render texture resident behind the full screen
  // player, and this widget is never disposed while a player route merely
  // sits on top of home, so nothing else would ever let go of it. The next
  // trailer builds a fresh player on demand.
  void _onPlayerRouteChanged() {
    if (!mounted) return;
    if (PlayerRouteObserver.instance.isPlayerActive.value) {
      _cancelTrailerPreview(rebuild: false);
      unawaited(_disposeTrailerPlayer());
    }
    setState(() {});
  }

  bool _isHomePath(String path) {
    return path == Destinations.home ||
        path.startsWith('${Destinations.home}/');
  }

  bool _isHomeRouteCurrent() {
    final override = MediaBar.debugOnHomeRoute;
    if (override != null) return _isHomeRouteTopmost && override();
    return _isHomeRouteTopmost &&
        _isHomePath(appRouter.routerDelegate.currentConfiguration.uri.path);
  }

  /// Whether a trailer may play right now. Re-checked after every await in the
  /// reveal pipeline so a leave-event aborts the reveal even before
  /// _cancelTrailerPreview() runs.
  ///
  /// The player route check stays separate from _isHomeRouteCurrent because a
  /// pushed route leaves the router's reported uri on the home path, so that
  /// check still reads as current while a player sits on top. Pausing then
  /// clears _mainPlaybackActive and a trailer would start behind the player.
  bool _trailerShouldBeActive() {
    return mounted &&
        !widget.externallyPaused &&
        !MemoryPressure.instance.isConstrained &&
        !PlayerRouteObserver.instance.isPlayerActive.value &&
        _isHomeRouteCurrent() &&
        !_mainPlaybackActive;
  }

  bool _useMedia3TrailerEngine() {
    return usesMedia3ForInlinePreview();
  }

  /// Whether the Media3 platform view stays mounted between trailers so each
  /// trailer reuses the same native view via setSource. It is not gated on the home
  /// route because an unpainted view under an opaque route costs nothing and skips
  /// the expensive teardown/create cycle on every detail push. It MUST stay
  /// unmounted while a player route is up, though: a freshly mounted view's
  /// native init takes over Media3Bridge.activeView and force-releases the
  /// fullscreen player's surface. Auto-advance between queue items emits a
  /// brief isPlaying=false, so gating on playback state alone lets the preview
  /// view mount mid-session and black-screen the next item.
  bool get _shouldMountPersistentMedia3View =>
      _useMedia3TrailerEngine() &&
      widget.prefs.resolveMediaBarTrailerPreview() &&
      !_mainPlaybackActive &&
      !PlayerRouteObserver.instance.isPlayerActive.value;

  void _onMainPlaybackChanged(bool isPlaying) {
    if (isPlaying &&
        _trailerUsingMedia3 &&
        _activeTrailerItemId != null &&
        _isHomeRouteCurrent()) {
      return;
    }
    if (isPlaying) {
      _mainPlaybackInactiveTimer?.cancel();
      _mainPlaybackInactiveTimer = null;
      _setMainPlaybackActive(true);
      return;
    }
    // Debounce the drop to false: buffering, a scrub, and queue auto-advance all
    // report a brief isPlaying=false, and remounting the preview during that
    // window would steal the shared Media3 slot from the live player. A real
    // stop stays false past the timer.
    if (!_mainPlaybackActive || _mainPlaybackInactiveTimer != null) return;
    _mainPlaybackInactiveTimer = Timer(const Duration(seconds: 1), () {
      _mainPlaybackInactiveTimer = null;
      _setMainPlaybackActive(false);
    });
  }

  void _setMainPlaybackActive(bool active) {
    if (_mainPlaybackActive == active) return;
    _mainPlaybackActive = active;
    if (active) {
      _cancelTrailerPreview();
    }
    // Re-evaluate the persistent Media3 view's mount condition.
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final topmost = ModalRoute.isCurrentOf(context) ?? true;
    if (topmost == _isHomeRouteTopmost) return;
    _isHomeRouteTopmost = topmost;
    _syncHomeRouteActive();
  }

  @override
  void didUpdateWidget(MediaBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.externallyPaused != oldWidget.externallyPaused) {
      if (widget.externallyPaused) {
        _autoAdvanceTimer?.cancel();
        _cancelTrailerPreview();
      } else {
        _startAutoAdvance();
        final items = widget.viewModel.items;
        if (_isHomeRouteActive && _currentIndex < items.length) {
          _scheduleTrailerPreview(items[_currentIndex]);
        }
      }
    }
  }

  /// Reduce Motion, VoiceOver or Switch Control turned on or off while Home
  /// is up: the auto-advance stops or starts again with it (H22).
  @override
  void didChangeAccessibilityFeatures() {
    super.didChangeAccessibilityFeatures();
    if (!mounted) return;
    if (systemReduceMotionNow()) {
      _autoAdvanceTimer?.cancel();
    } else if (_autoAdvanceTimer?.isActive != true) {
      _startAutoAdvance();
    }
  }

  /// Whether the auto-advance clock is running (tests).
  @visibleForTesting
  bool get autoAdvanceRunning => _autoAdvanceTimer?.isActive ?? false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final isBackground =
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb);

    if (isBackground) {
      _cancelTrailerPreview();
      _autoAdvanceTimer?.cancel();
    } else if (state == AppLifecycleState.resumed) {
      _startAutoAdvance();
      // Backgrounding cancelled the trailer, so bring it back rather than
      // leaving a frozen slide behind.
      if (PlatformDetection.isMobile) {
        _scheduleTrailerForCurrentSlide();
      }
    }
  }

  void _onStateChanged() {
    if (!mounted) return;
    setState(() {});
    final state = widget.viewModel.state;
    if (state is MediaBarLoading) {
      _readyHooksAppliedForCurrentLoad = false;
    }

    if (state is MediaBarReady && !_readyHooksAppliedForCurrentLoad) {
      _readyHooksAppliedForCurrentLoad = true;
      _prefetchAround(state.items, _currentIndex);
      _prefetchAllInBackground(state.items, _currentIndex);
      if (_isGalleryMode()) {
        _prefetchGalleryWindow(state.items, _currentIndex);
      }
    }
    if (state is MediaBarReady && _failedTrailerAt.isNotEmpty) {
      final knownItemIds = state.items.map((item) => item.itemId).toSet();
      _failedTrailerAt.removeWhere((id, _) => !knownItemIds.contains(id));
    }
    if (_isHomeRouteActive &&
        state is MediaBarReady &&
        state.items.isNotEmpty) {
      _startAutoAdvance();
      if (_activeTrailerItemId == null && _currentIndex < state.items.length) {
        _scheduleTrailerPreview(state.items[_currentIndex]);
      }
      _syncMakdBackdropWithCurrentSlide();
    }
  }

  void _markTrailerFailed(String? itemId) {
    if (itemId == null || itemId.isEmpty) return;
    _failedTrailerAt[itemId] = DateTime.now();
    if (_failedTrailerAt.length <= 256) return;
    _failedTrailerAt.remove(_failedTrailerAt.keys.first);
  }

  bool _isTrailerBlockedByFailure(String itemId) {
    final failedAt = _failedTrailerAt[itemId];
    if (failedAt == null) return false;
    if (!PlatformDetection.isMobile) return true;
    return DateTime.now().difference(failedAt) < _trailerFailureRetryDelay;
  }

  void _onMedia3BackendEvent(Map<String, dynamic> _) {
    if (!_trailerUsingMedia3 || !_isHomeRouteActive) return;
    if (_activeTrailerItemId == null) return;

    _markTrailerFailed(_activeTrailerItemId);
    if (mounted) {
      // The bar keeps cycling; a media3 failure does not implicate the
      // dormant WebView.
      _cancelTrailerPreview(retainYouTubePlayer: true);
    }
  }

  void _syncMakdBackdropWithCurrentSlide() {
    if (!_isHomeRouteActive) return;

    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    if (mode != UserPreferences.mediaBarModeMakd) {
      _lastSyncedMakdBackdropUrl = null;
      return;
    }

    final items = widget.viewModel.items;
    if (_currentIndex >= items.length) return;

    final backdropUrl = items[_currentIndex].backdropUrl;
    if (backdropUrl == null || backdropUrl.isEmpty) return;

    if (_lastSyncedMakdBackdropUrl == backdropUrl ||
        _backgroundService.currentUrl == backdropUrl) {
      return;
    }

    _backgroundService.setBackgroundUrl(
      backdropUrl,
      context: BlurContext.browsing,
    );
    _lastSyncedMakdBackdropUrl = backdropUrl;
  }

  bool _isMakdMobileMode() {
    if (!PlatformDetection.useMobileUi) return false;
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    return mode == UserPreferences.mediaBarModeMakd;
  }

  bool _isAyaMobileMode() {
    if (!PlatformDetection.useMobileUi) return false;
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    return mode == UserPreferences.mediaBarModeAya;
  }

  void _prefetchAllInBackground(
    List<MediaBarSlideItem> items,
    int centerIndex,
  ) {
    if (!mounted || items.isEmpty) return;
    if (!mediaBarWarmsInBackground()) return;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final screenWidth = MediaQuery.sizeOf(context).width;

    // Calculate dimensions matching layout constraints exactly to maximize memory cache hits.
    final isMobile = PlatformDetection.useMobileUi;
    final contentHeight = widget.height - (isMobile ? 108.0 : 0.0);
    final activeBookHeight = contentHeight * 0.84;
    final activeBookWidth = activeBookHeight * 0.72;
    final posterCacheW = (activeBookWidth * 0.88 * dpr).round().clamp(150, 400);

    final warmIndices = <int>{
      centerIndex,
      if (centerIndex + 1 < items.length) centerIndex + 1,
      if (centerIndex + 2 < items.length) centerIndex + 2,
      if (centerIndex + 3 < items.length) centerIndex + 3,
      if (centerIndex - 1 >= 0) centerIndex - 1,
      if (centerIndex - 2 >= 0) centerIndex - 2,
    };

    final isBookshelf = _isBookshelfMode();

    final windowStart = (centerIndex - 2).clamp(0, items.length);
    final windowEnd = (centerIndex + 11).clamp(0, items.length);

    Future<void>(() async {
      // Allow active and adjacent images to load first without network contention
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      for (var i = windowStart; i < windowEnd; i++) {
        if (warmIndices.contains(i)) continue;

        final item = items[i];
        if (!mounted) return;

        // Add a brief delay between items to prevent clogging the network queue
        await Future<void>.delayed(const Duration(milliseconds: 200));
        if (!mounted) return;

        try {
          if (isBookshelf) {
            if (item.posterUrl != null) {
              await precacheImage(
                ResizeImage(
                  offlineAwareImageProvider(item.posterUrl!),
                  width: posterCacheW,
                ),
                context,
              );
            }
          } else {
            if (item.backdropUrl != null) {
              await precacheImage(
                ResizeImage(
                  offlineAwareImageProvider(item.backdropUrl!),
                  width: _heroCacheWidth(screenWidth, dpr, item.backdropUrl!),
                ),
                context,
              );
              if (!mounted) return;
            }
            if (item.logoUrl != null) {
              await precacheImage(
                offlineAwareImageProvider(item.logoUrl!),
                context,
              );
            }
          }
        } catch (_) {}
      }
    });
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    setState(() {});

    if (_isMakdMobileMode() || _isAyaMobileMode()) {
      _cancelTrailerPreview();
      return;
    }

    final useMedia3Trailer = _useMedia3TrailerEngine();
    final trailerEngineChanged =
        useMedia3Trailer != _lastUseMedia3TrailerEngine;
    if (trailerEngineChanged) {
      _lastUseMedia3TrailerEngine = useMedia3Trailer;
      _cancelTrailerPreview();
      unawaited(_disposeTrailerPlayer());
    }

    final trailerPreviewEnabled = widget.prefs.resolveMediaBarTrailerPreview();

    final hardwareDecodingEnabled = widget.prefs.get(
      UserPreferences.hardwareDecoding,
    );
    final hardwareDecodingChanged =
        hardwareDecodingEnabled != _lastHardwareDecodingEnabled;

    if (hardwareDecodingChanged) {
      _lastHardwareDecodingEnabled = hardwareDecodingEnabled;
      _cancelTrailerPreview();
      unawaited(_disposeTrailerPlayer());
    }

    if (!trailerPreviewEnabled) {
      if (!hardwareDecodingChanged) {
        _cancelTrailerPreview();
      }
    } else if (_trailerUsingMedia3) {
      final audioEnabled = widget.prefs.get(
        UserPreferences.mediaBarTrailerAudio,
      );
      _media3TrailerBackend!.setVolume(audioEnabled ? 100 : 0);
    } else if (_trailerUsingAppleTv) {
      final audioEnabled = widget.prefs.get(
        UserPreferences.mediaBarTrailerAudio,
      );
      unawaited(_appleTvTrailerPlayer?.setVolume(audioEnabled ? 100 : 0));
    } else if (_trailerPlayer != null) {
      final audioEnabled = widget.prefs.get(
        UserPreferences.mediaBarTrailerAudio,
      );
      _trailerPlayer?.setVolume(audioEnabled ? 100 : 0);
    }
  }

  void _syncHomeRouteActive() {
    final isHome = _isHomeRouteCurrent();
    if (_isHomeRouteActive == isHome) return;

    _isHomeRouteActive = isHome;
    if (!_isHomeRouteActive) {
      _autoAdvanceTimer?.cancel();
      _cancelTrailerPreview();
      _lastSyncedMakdBackdropUrl = null;
      return;
    }

    if (_activeTrailerItemId != null) {
      _cancelTrailerPreview();
    }

    _startAutoAdvance();
    final items = widget.viewModel.items;
    if (_currentIndex < items.length) {
      _scheduleTrailerPreview(items[_currentIndex]);
    }
    _syncMakdBackdropWithCurrentSlide();
  }

  void _startAutoAdvance() {
    _autoAdvanceTimer?.cancel();
    if (!widget.prefs.get(UserPreferences.mediaBarAutoAdvance)) return;
    if (widget.externallyPaused) return;
    if (_isTrailerPlaying) return;
    if (!_isHomeRouteActive) return;
    // NOT UNDER REDUCE MOTION (HIG audit H22). Each change was already a cut
    // there (the slide is gated below), but the hero still changed under the
    // viewer every few seconds: HIG Accessibility, Reduce Motion, "reducing
    // automatic and repetitive animations". Nor under VoiceOver or Switch
    // Control, which read a slide that would otherwise go mid-sentence. The
    // viewer still moves the slides themselves; the clock comes back when the
    // setting goes ([didChangeAccessibilityFeatures]).
    if (systemReduceMotionNow()) return;
    final intervalMs = widget.prefs.get(UserPreferences.mediaBarIntervalMs);
    _autoAdvanceTimer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (_isPaused ||
          _isTrailerPlaying ||
          !mounted ||
          widget.externallyPaused ||
          !_isHomeRouteActive ||
          systemReduceMotionNow()) {
        return;
      }
      final items = widget.viewModel.items;
      if (items.isEmpty) return;
      if (_isBookshelfMode() && _currentIndex >= items.length - 1) {
        _autoAdvanceTimer?.cancel();
        return;
      }
      final nextIndex = (_currentIndex + 1) % items.length;
      _goToPage(nextIndex);
    });
  }

  void _goToPage(int index) {
    if (_currentIndex != index) {
      _onPageChanged(index);
    }
  }

  List<Widget> _buildNavArrows(
    BuildContext context,
    int itemCount, {
    double nextRightInset = 0,
  }) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final prevArrow = _NavArrow(
      icon: Icons.chevron_left,
      onTap: _currentIndex > 0 ? () => _goToPage(_currentIndex - 1) : null,
    );
    final nextArrow = _NavArrow(
      icon: Icons.chevron_right,
      onTap: () => _goToPage((_currentIndex + 1) % itemCount),
    );
    final leftArrow = isRtl ? nextArrow : prevArrow;
    final rightArrow = isRtl ? prevArrow : nextArrow;
    return [
      if (!_hideLeftNavArrowForSidebar)
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          child: Center(child: leftArrow),
        ),
      Positioned(
        right: nextRightInset,
        top: 0,
        bottom: 0,
        child: Center(child: rightArrow),
      ),
    ];
  }

  void _onPageChanged(int index) {
    final items = widget.viewModel.items;
    final outgoing = _currentIndex < items.length
        ? items[_currentIndex].backdropUrl
        : null;
    _heroDecodeCaps.removeWhere((url, _) => url != outgoing);
    setState(() => _currentIndex = index);
    _syncMakdBackdropWithCurrentSlide();
    _startAutoAdvance();
    // Keep the booted WebView across the slide change so the next YouTube
    // trailer starts fast.
    _cancelTrailerPreview(retainYouTubePlayer: true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _prefetchAround(items, index);
      if (_isGalleryMode()) {
        _prefetchGalleryWindow(items, index);
      }
      if (index < items.length) {
        _scheduleTrailerPreview(items[index]);
      }
    });
  }

  /// The decode width of the hero picture [url]: exactly the width the hero
  /// will draw it at ([mediaBarHeroDecodeWidth], held per picture), so a
  /// prefetch fills the very cache entry the hero will read and the picture
  /// is never decoded twice.
  int _heroCacheWidth(double screenWidth, double dpr, String url) =>
      _heroPrefetchCapFor(url);

  void _prefetchAround(List<MediaBarSlideItem> items, int centerIndex) {
    if (!mounted || items.isEmpty) return;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final screenWidth = MediaQuery.sizeOf(context).width;

    // Calculate dimensions matching layout constraints exactly to maximize memory cache hits.
    final isMobile = PlatformDetection.useMobileUi;
    final contentHeight = widget.height - (isMobile ? 108.0 : 0.0);
    final activeBookHeight = contentHeight * 0.84;
    final activeBookWidth = activeBookHeight * 0.72;
    final posterCacheW = (activeBookWidth * 0.88 * dpr).round().clamp(150, 400);

    final isBookshelf = _isBookshelfMode();

    // Apple TV: the next slide only. Elsewhere: two either side.
    for (final idx in mediaBarPrefetchIndices(centerIndex, items.length)) {
      final item = items[idx];

      if (isBookshelf) {
        if (item.posterUrl != null) {
          precacheImage(
            ResizeImage(
              offlineAwareImageProvider(item.posterUrl!),
              width: posterCacheW,
            ),
            context,
          );
        }
      } else {
        if (item.backdropUrl != null) {
          precacheImage(
            ResizeImage(
              offlineAwareImageProvider(item.backdropUrl!),
              width: _heroCacheWidth(screenWidth, dpr, item.backdropUrl!),
            ),
            context,
          );
        }

        if (item.logoUrl != null) {
          precacheImage(offlineAwareImageProvider(item.logoUrl!), context);
        }
      }
    }
  }

  void _setPaused(bool paused) {
    if (_isPaused == paused) return;
    _isPaused = paused;
    if (paused) {
      _autoAdvanceTimer?.cancel();
    } else {
      _startAutoAdvance();
    }
  }

  void _handleFocusChange(bool focused) {
    // A press that began here and ended elsewhere leaves no hold behind to
    // make the next short press look long.
    if (!focused) _keyDownTime = null;
    if (focused != _heroFocused && mounted) {
      setState(() => _heroFocused = focused);
    }
  }

  /// [duration], or nothing under Reduce Motion: a slide change, a fade or a
  /// crossfade becomes a cut. Read at use, because on Apple TV the setting is
  /// the dispatcher's reduceMotion bit, which MediaQuery does not carry.
  Duration _motion(Duration duration) =>
      systemReduceMotion(context) ? Duration.zero : duration;

  bool _isBookshelfMode() {
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    return mode == UserPreferences.mediaBarModeBookshelf;
  }

  bool _isGalleryMode() {
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    return mode == UserPreferences.mediaBarModeGallery;
  }

  void _scheduleTrailerPreview(MediaBarSlideItem item) {
    if (_isMakdMobileMode() || _isBookshelfMode() || _isAyaMobileMode()) {
      _cancelTrailerPreview();
      return;
    }
    if (!widget.prefs.resolveMediaBarTrailerPreview()) {
      return;
    }
    // A trailer is a second video decoder and its own network reader, and it
    // is optional. So none starts while memory counts as short: the ten
    // minutes after a memory warning, and all the time tvOS 27 asks apps to
    // use less (MemoryPressure.isConstrained). The backdrop stays, as it does
    // with trailers turned off. [_onMemoryConstrainedChanged] starts this
    // slide's trailer again once it is over.
    if (MemoryPressure.instance.isConstrained) {
      return;
    }
    if (!_isHomeRouteActive) {
      return;
    }
    if (_mainPlaybackActive) {
      return;
    }
    if (PlayerRouteObserver.instance.isPlayerActive.value) {
      return;
    }
    if (_screensaverController.visible.value) {
      return;
    }
    if (_isTrailerBlockedByFailure(item.itemId)) {
      return;
    }
    // Anything this item already owns — prepared or revealed — must not be
    // restarted. The old guard only covered a *revealed* trailer, so the window
    // between opening a trailer and it reporting its first frame (up to a second
    // on the embedded YouTube path) let a re-schedule tear the pipeline down and
    // rebuild it, which is what re-entered the opacity reset mid-playback.
    if (_trailerVisibility.holds(item.itemId)) {
      return;
    }
    if (_pendingTrailerItemId == item.itemId) {
      return;
    }

    _trailerRevealTimer?.cancel();
    _trailerPrepareTimer?.cancel();
    final resolveId = ++_trailerResolveId;
    _pendingTrailerItemId = item.itemId;
    _trailerRevealArmed = false;
    // Let slide flips settle so intermediate items never fire the trailer
    // resolution network chain. Reveal still waits _previewRevealDelay.
    _trailerPrepareTimer = Timer(_trailerPrepareDebounce, () {
      if (!mounted || resolveId != _trailerResolveId) return;
      unawaited(_prepareTrailerPreview(item, resolveId));
    });
    _trailerRevealTimer = Timer(_previewRevealDelay, () async {
      if (!mounted || resolveId != _trailerResolveId) return;
      if (!widget.prefs.resolveMediaBarTrailerPreview()) return;
      _trailerRevealArmed = true;
      await _tryRevealPreparedTrailer(item, resolveId);
    });
  }

  /// [retainYouTubePlayer] keeps the booted WebView alive (dormant) for the
  /// next YouTube trailer. Only slide-to-slide transitions pass true; every
  /// leave or disable path releases the WebView entirely.
  void _cancelTrailerPreview({
    bool rebuild = true,
    bool retainYouTubePlayer = false,
  }) {
    final wasTrailerPlaying = _isTrailerPlaying;
    final wasUsingMedia3 = _trailerUsingMedia3;
    final wasUsingAppleTv = _trailerUsingAppleTv;
    _trailerRevealTimer?.cancel();
    _trailerPrepareTimer?.cancel();
    _youTubeRevealTimer?.cancel();
    _trailerRevealWatchdog?.cancel();
    _trailerCoverTimer?.cancel();
    _trailerCoverTimer = null;
    _trailerResolveId++;
    _trailerRevealArmed = false;
    _isTrailerPlaying = false;
    _trailerUsingMedia3 = false;
    _trailerUsingAppleTv = false;
    // Stop both media-bar-owned players unconditionally: the flags can desync
    // from what is actually playing.
    _trailerPlayer?.stop();
    unawaited(_appleTvTrailerPlayer?.stop());
    // Media3 is a shared singleton (also drives row previews); only release it
    // when the trailer owned it.
    if (wasUsingMedia3) {
      unawaited(_media3TrailerBackend?.release());
    }
    _activeTrailerItemId = null;
    _pendingTrailerItemId = null;
    _pendingYouTubeVideoId = null;
    _pendingWebTrailerUrl = null;
    _clearSponsorBlockTracking();
    // The single deliberate, one-way drop back to the backdrop. It also clears
    // the cover latch synchronously, so the backdrop is already painting again
    // before the trailer layer starts fading out or unmounts.
    final visibilityChanged = _trailerVisibility.stop();
    _applyTrailerVisibility(visibilityChanged, rebuild: false);
    final releaseRetainedYouTube =
        !retainYouTubePlayer && _retainedYouTubeVideoId != null;
    if (_activeYouTubeVideoId != null ||
        _activeWebTrailerUrl != null ||
        releaseRetainedYouTube ||
        visibilityChanged ||
        wasUsingMedia3 ||
        wasUsingAppleTv) {
      _activeYouTubeVideoId = null;
      _activeWebTrailerUrl = null;
      if (releaseRetainedYouTube) {
        _retainedYouTubeVideoId = null;
      }
      // deactivate() runs during the build phase, where setState() would throw.
      if (rebuild && mounted) setState(() {});
    }
    if (rebuild && wasTrailerPlaying && mounted) {
      _startAutoAdvance();
    }
  }

  Future<void> _prepareTrailerPreview(
    MediaBarSlideItem item,
    int resolveId,
  ) async {
    if (!_trailerShouldBeActive()) {
      // An aborted prepare must not keep claiming the pending slot, or the
      // reschedule on unpause early-returns forever.
      if (PlatformDetection.isMobile && _pendingTrailerItemId == item.itemId) {
        _pendingTrailerItemId = null;
      }
      return;
    }
    final client = _clientForServer(item.serverId);
    String? streamUrl;
    bool useYouTubeHeaders = false;
    String? youTubeVideoId;
    String? sponsorBlockVideoId;
    StreamResolutionResult? localRes;
    final webOnly = PlatformDetection.isWeb;
    final supportsEmbeddedYouTube = _supportsEmbeddedYouTubePreview();

    // Negotiate local trailers through the shared PlaybackInfo path (direct-play
    // when compatible, transcode otherwise) instead of a hand-built URL.
    try {
      final trailers = await client.itemsApi.getLocalTrailers(item.itemId);
      if (!mounted || resolveId != _trailerResolveId) return;

      final trailer = _preferredLocalTrailer(trailers);
      if (trailer != null) {
        localRes = await _resolverForClient(client)
            .resolve(
              trailer,
              deviceProfile: _trailerDeviceProfile(),
              enableDirectPlay: true,
              enableDirectStream: true,
              enableTranscoding: true,
            )
            .timeout(_trailerResolveTimeout);
        if (!mounted || resolveId != _trailerResolveId) return;
        streamUrl = localRes.streamUrl;
      }
    } catch (error, stack) {
      _trailerLog.w(
        'Local trailer resolution failed for ${item.itemId}',
        error: error,
        stackTrace: stack,
      );
    }

    List<Map<String, dynamic>> remoteTrailers = item.remoteTrailers;
    if (remoteTrailers.isEmpty) {
      try {
        final fullItem = await client.itemsApi.getItem(item.itemId);
        if (!mounted || resolveId != _trailerResolveId) return;
        remoteTrailers =
            (fullItem['RemoteTrailers'] as List?)
                ?.cast<Map<String, dynamic>>() ??
            const [];
      } catch (_) {}
    }

    if (streamUrl == null && remoteTrailers.isNotEmpty) {
      for (final trailer in remoteTrailers) {
        final url = trailer['Url'] as String?;
        if (url == null) continue;
        final videoId = YouTubeStreamResolver.extractVideoId(url);
        if (videoId != null) {
          sponsorBlockVideoId = videoId;
          if (supportsEmbeddedYouTube) {
            youTubeVideoId = videoId;
            break;
          }
          if (!webOnly) {
            streamUrl = await YouTubeStreamResolver.resolveFromUrl(
              url,
            ).timeout(_trailerResolveTimeout, onTimeout: () => null);
            if (streamUrl != null) {
              useYouTubeHeaders = true;
            }
          }
        } else if (!webOnly) {
          streamUrl = url;
        }
        if (!mounted || resolveId != _trailerResolveId) return;
        if (streamUrl != null) break;
      }
    }

    if (!mounted || resolveId != _trailerResolveId) return;

    if (youTubeVideoId != null) {
      _activeTrailerItemId = item.itemId;
      _pendingTrailerItemId = null;
      _pendingYouTubeVideoId = youTubeVideoId;
      await _tryRevealPreparedTrailer(item, resolveId);
      return;
    }

    if (webOnly) {
      // No media_kit/mpv backend in the browser; a local trailer plays through
      // an HTML <video> element (YouTube trailers use the iframe path above).
      if (streamUrl != null) {
        _activeTrailerItemId = item.itemId;
        _pendingTrailerItemId = null;
        _pendingWebTrailerUrl = streamUrl;
        if (sponsorBlockVideoId != null && sponsorBlockVideoId.isNotEmpty) {
          _startSponsorBlockTracking(sponsorBlockVideoId, resolveId);
        } else {
          _clearSponsorBlockTracking();
        }
        await _tryRevealPreparedTrailer(item, resolveId);
      } else if (_pendingTrailerItemId == item.itemId) {
        _pendingTrailerItemId = null;
      }
      return;
    }

    if (streamUrl == null) {
      if (_pendingTrailerItemId == item.itemId) {
        _pendingTrailerItemId = null;
      }
      return;
    }

    final localHeaders = useYouTubeHeaders
        ? YouTubeStreamResolver.youtubeHeaders
        : (localRes?.requestHeaders ?? const <String, String>{});

    try {
      final useMedia3 = _useMedia3TrailerEngine() && !webOnly;
      if (useMedia3) {
        _media3TrailerCompletedSub ??= _media3TrailerBackend!.completedStream
            .listen(_onTrailerCompleted);
        _trailerUsingMedia3 = true;
        // Another view (a row preview or a player screen) may have attached
        // since the last trailer, so reclaim control routing first.
        final persistentViewId = _media3PlatformViewId;
        if (persistentViewId != null) {
          await _media3TrailerBackend!.activateView(persistentViewId);
          if (!mounted || resolveId != _trailerResolveId) return;
        }
        await _media3TrailerBackend!.setVolume(0);
        await _media3TrailerBackend.configureSubtitleStyle(verticalOffset: 0.15);
        if (!mounted || resolveId != _trailerResolveId) return;

        final payload = <String, dynamic>{
          'url': streamUrl,
          'mediaType': localRes?.mediaType ?? 'video',
          'preview': true,
          if (localHeaders.isNotEmpty) 'headers': localHeaders,
          if (localRes?.container != null) 'container': localRes!.container,
          if (localRes?.videoRangeType != null)
            'videoRangeType': localRes!.videoRangeType,
        };
        await _media3TrailerBackend.play(payload).timeout(_openTimeout);
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          await _media3TrailerBackend.stop();
          return;
        }
      } else if (PlatformDetection.useApplePreviewPlayer) {
        _trailerUsingAppleTv = true;
        final player = _ensureAppleTvTrailerPlayer();
        Future<void> open(String url) => player
            .open(
              url,
              headers: localHeaders.isNotEmpty ? localHeaders : null,
              volume: 0,
            )
            .timeout(_openTimeout);
        try {
          await open(streamUrl);
        } catch (_) {
          // Our own HLS presentation of YouTube's separate files was refused:
          // once more with YouTube's own single file (360p) rather than none.
          final videoId = sponsorBlockVideoId;
          if (!YouTubeStreamResolver.isSynthesizedHls(streamUrl) ||
              videoId == null) {
            rethrow;
          }
          final plain = await YouTubeStreamResolver.resolve(
            videoId,
            synthesizeHls: false,
          ).timeout(_trailerResolveTimeout, onTimeout: () => null);
          if (plain == null || !mounted || resolveId != _trailerResolveId) {
            rethrow;
          }
          await open(plain);
        }
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          await player.stop();
          return;
        }
        if (mounted) setState(() {});
      } else {
        _trailerUsingMedia3 = false;
        final player = _ensureTrailerPlayer();
        await player.setVolume(0);
        if (!mounted || resolveId != _trailerResolveId) return;

        final media = localHeaders.isNotEmpty
            ? Media(streamUrl, httpHeaders: localHeaders)
            : Media(streamUrl);
        await player.open(media).timeout(_openTimeout);
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          await player.stop();
          return;
        }
      }

      // Opened, not yet proven to render: stays fully backdrop. A repeat of this
      // for an item that is already revealed is a no-op inside the machine, so
      // it can no longer blink the backdrop through a playing trailer.
      _applyTrailerVisibility(
        _trailerVisibility.prepare(item.itemId),
        rebuild: false,
      );
      setState(() {
        _activeTrailerItemId = item.itemId;
        _pendingTrailerItemId = null;
      });

      if (sponsorBlockVideoId != null && sponsorBlockVideoId.isNotEmpty) {
        _startSponsorBlockTracking(sponsorBlockVideoId, resolveId);
      } else {
        _clearSponsorBlockTracking();
      }

      await _tryRevealPreparedTrailer(item, resolveId);
    } catch (error, stack) {
      _trailerLog.w(
        'Trailer preview playback failed for ${item.itemId}',
        error: error,
        stackTrace: stack,
      );
      _markTrailerFailed(item.itemId);
      // This item's stream failed; the bar keeps cycling.
      if (mounted) _cancelTrailerPreview(retainYouTubePlayer: true);
    }
  }

  Future<void> _tryRevealPreparedTrailer(
    MediaBarSlideItem item,
    int resolveId,
  ) async {
    if (!mounted || resolveId != _trailerResolveId) return;
    if (!_trailerRevealArmed) return;
    if (_activeTrailerItemId != item.itemId) return;
    if (!_trailerShouldBeActive()) return;

    await _audioArbiter.acquire(AudioProducer.mediaBarTrailer);
    if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
      _cancelTrailerPreview();
      return;
    }

    if (_pendingYouTubeVideoId != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      // Native waits for the iframe to report playback before revealing (see
      // _onYouTubePlaybackStarted); web has no such callback, so it reveals with
      // the element. Either way this is a single prepare -> reveal, never a
      // reset of something already revealed.
      _applyTrailerVisibility(
        _trailerVisibility.prepare(item.itemId),
        rebuild: false,
      );
      if (PlatformDetection.isWeb) {
        _applyTrailerVisibility(
          _trailerVisibility.reveal(item.itemId),
          rebuild: false,
        );
      }
      setState(() {
        _activeYouTubeVideoId = _pendingYouTubeVideoId;
        // Native keeps the WebView booted between trailers; web recreates
        // per video (see the overlay key).
        if (!PlatformDetection.isWeb) {
          _retainedYouTubeVideoId = _pendingYouTubeVideoId;
        }
      });
      _pendingYouTubeVideoId = null;
      // Auto-advance is off until the player reports back. If that never
      // happens the bar would park on this slide forever.
      if (PlatformDetection.isMobile) {
        _trailerRevealWatchdog?.cancel();
        _trailerRevealWatchdog = Timer(_trailerRevealWatchdogTimeout, () {
          if (!mounted ||
              _activeYouTubeVideoId == null ||
              _trailerVisibility.isRevealed) {
            return;
          }
          _markTrailerFailed(item.itemId);
          _cancelTrailerPreview(retainYouTubePlayer: true);
        });
      }
      return;
    }

    if (_activeYouTubeVideoId != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      return;
    }

    if (_pendingWebTrailerUrl != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      _applyTrailerVisibility(
        _trailerVisibility.prepare(item.itemId),
        rebuild: false,
      );
      _applyTrailerVisibility(
        _trailerVisibility.reveal(item.itemId),
        rebuild: false,
      );
      setState(() {
        _activeWebTrailerUrl = _pendingWebTrailerUrl;
      });
      _pendingWebTrailerUrl = null;
      return;
    }

    if (_activeWebTrailerUrl != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      return;
    }

    if (_trailerUsingMedia3) {
      final audioEnabled = widget.prefs.get(
        UserPreferences.mediaBarTrailerAudio,
      );
      try {
        await _media3TrailerBackend!.setVolume(audioEnabled ? 100 : 0);
        if (!mounted || resolveId != _trailerResolveId) return;

        await _media3TrailerBackend.resume();
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          _cancelTrailerPreview();
          return;
        }
      } catch (_) {
        _markTrailerFailed(item.itemId);
        _cancelTrailerPreview();
        return;
      }

      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      final ready = await _waitForMedia3TrailerReady(resolveId);
      if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
        _cancelTrailerPreview();
        return;
      }
      // The advance timer is already cancelled by this point, so a trailer that
      // never reaches playing has to be treated like any other start failure.
      // Revealing it instead parks the bar on this slide for good.
      if (!ready) {
        _markTrailerFailed(item.itemId);
        _cancelTrailerPreview();
        return;
      }

      // Proven to be rendering: the one place this backend reveals.
      _applyTrailerVisibility(_trailerVisibility.reveal(item.itemId));
      return;
    }

    if (_trailerUsingAppleTv) {
      final player = _appleTvTrailerPlayer;
      // Released underneath us (a route push, an audio revoke). Bailing out
      // bare would strand the visibility machine in `preparing`, and
      // _scheduleTrailerPreview would then refuse to ever retry this item.
      if (player == null) {
        _cancelTrailerPreview();
        return;
      }
      final audioEnabled = widget.prefs.get(
        UserPreferences.mediaBarTrailerAudio,
      );
      try {
        await player.setVolume(audioEnabled ? 100 : 0);
        if (!mounted || resolveId != _trailerResolveId) return;
        await player.resume();
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          _cancelTrailerPreview();
          return;
        }
      } catch (_) {
        _markTrailerFailed(item.itemId);
        _cancelTrailerPreview();
        return;
      }
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      // Proven to be rendering: the one place this backend reveals.
      _applyTrailerVisibility(_trailerVisibility.reveal(item.itemId));
      return;
    }

    final player = _trailerPlayer;
    // Same reasoning as the AppleTV branch above.
    if (player == null) {
      _cancelTrailerPreview();
      return;
    }

    final audioEnabled = widget.prefs.get(UserPreferences.mediaBarTrailerAudio);
    try {
      await player.setVolume(audioEnabled ? 100 : 0);
      if (!mounted || resolveId != _trailerResolveId) return;

      await player.play();
      if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
        _cancelTrailerPreview();
        return;
      }
    } catch (_) {
      _markTrailerFailed(item.itemId);
      _cancelTrailerPreview();
      return;
    }

    _isTrailerPlaying = true;
    _autoAdvanceTimer?.cancel();
    final ready = await _waitForMediaKitTrailerReady(player, resolveId);
    if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
      _cancelTrailerPreview();
      return;
    }
    if (!ready) {
      _markTrailerFailed(item.itemId);
      _cancelTrailerPreview();
      return;
    }

    // Proven to be rendering: the one place this backend reveals.
    _applyTrailerVisibility(_trailerVisibility.reveal(item.itemId));
  }

  Future<bool> _waitForMedia3TrailerReady(int resolveId) async {
    if (!mounted || resolveId != _trailerResolveId) return false;

    var isPlaying = _media3TrailerBackend!.isPlaying;
    var isBuffering = _media3TrailerBackend.isBuffering;
    var buffered = _media3TrailerBackend.buffer;
    var position = _media3TrailerBackend.position;
    if (isPlaying &&
        (!isBuffering ||
            buffered > Duration.zero ||
            position > Duration.zero)) {
      return true;
    }

    final completer = Completer<bool>();
    late StreamSubscription<bool> playingSub;
    late StreamSubscription<bool> bufferingSub;
    late StreamSubscription<Duration> bufferSub;
    late StreamSubscription<Duration> positionSub;

    void checkReady() {
      if (!completer.isCompleted &&
          isPlaying &&
          (!isBuffering ||
              buffered > Duration.zero ||
              position > Duration.zero)) {
        completer.complete(true);
      }
    }

    playingSub = _media3TrailerBackend.playingStream.listen((value) {
      isPlaying = value;
      checkReady();
    });
    bufferingSub = _media3TrailerBackend.bufferingStream.listen((value) {
      isBuffering = value;
      checkReady();
    });
    bufferSub = _media3TrailerBackend.bufferStream.listen((value) {
      buffered = value;
      checkReady();
    });
    positionSub = _media3TrailerBackend.positionStream.listen((value) {
      position = value;
      checkReady();
    });

    try {
      return await completer.future.timeout(
        _trailerReadyTimeout,
        onTimeout: () => false,
      );
    } finally {
      await playingSub.cancel();
      await bufferingSub.cancel();
      await bufferSub.cancel();
      await positionSub.cancel();
    }
  }

  Future<bool> _waitForMediaKitTrailerReady(
    Player player,
    int resolveId,
  ) async {
    if (!mounted || resolveId != _trailerResolveId) return false;

    var isPlaying = player.state.playing;
    var isBuffering = player.state.buffering;
    var buffered = player.state.buffer;
    var position = player.state.position;
    if (isPlaying &&
        (!isBuffering ||
            buffered > Duration.zero ||
            position > Duration.zero)) {
      return true;
    }

    final completer = Completer<bool>();
    late StreamSubscription<bool> playingSub;
    late StreamSubscription<bool> bufferingSub;
    late StreamSubscription<Duration> bufferSub;
    late StreamSubscription<Duration> positionSub;

    void checkReady() {
      if (!completer.isCompleted &&
          isPlaying &&
          (!isBuffering ||
              buffered > Duration.zero ||
              position > Duration.zero)) {
        completer.complete(true);
      }
    }

    playingSub = player.stream.playing.listen((value) {
      isPlaying = value;
      checkReady();
    });
    bufferingSub = player.stream.buffering.listen((value) {
      isBuffering = value;
      checkReady();
    });
    bufferSub = player.stream.buffer.listen((value) {
      buffered = value;
      checkReady();
    });
    positionSub = player.stream.position.listen((value) {
      position = value;
      checkReady();
    });

    try {
      return await completer.future.timeout(
        _trailerReadyTimeout,
        onTimeout: () => false,
      );
    } finally {
      await playingSub.cancel();
      await bufferingSub.cancel();
      await bufferSub.cancel();
      await positionSub.cancel();
    }
  }

  AppleTvPreviewPlayer _ensureAppleTvTrailerPlayer() {
    final existing = _appleTvTrailerPlayer;
    if (existing != null) return existing;
    final player = AppleTvPreviewPlayer();
    _appleTvTrailerPlayer = player;
    _appleTvTrailerCompletedSub = player.completedStream.listen(
      (_) => _onTrailerCompleted(true),
    );
    return player;
  }

  Player _ensureTrailerPlayer() {
    final existing = _trailerPlayer;
    if (existing != null) return existing;

    final player = Player(
      configuration: const PlayerConfiguration(libass: false),
    );
    _trailerPlayer = player;
    _trailerCompletedSub = player.stream.completed.listen(_onTrailerCompleted);
    _trailerController = VideoController(
      player,
      configuration: VideoControllerConfiguration(
        hwdec: _trailerHwdecSetting(),
      ),
    );

    try {
      final native = player.platform;
      final dynamic dyn = native;
      dyn.setProperty('sub-margin-y', '108');
    } catch (_) {}

    return player;
  }

  String? _trailerHwdecSetting() {
    if (!widget.prefs.get(UserPreferences.hardwareDecoding)) {
      return 'no';
    }
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      return 'auto';
    }
    if (PlatformDetection.isLinux) {
      return 'auto-safe';
    }
    return null;
  }

  Future<void> _disposeTrailerPlayer() async {
    _clearSponsorBlockTracking();
    _trailerCompletedSub?.cancel();
    _trailerCompletedSub = null;
    _media3TrailerCompletedSub?.cancel();
    _media3TrailerCompletedSub = null;
    _appleTvTrailerCompletedSub?.cancel();
    _appleTvTrailerCompletedSub = null;
    if (_trailerUsingMedia3) {
      _trailerUsingMedia3 = false;
      unawaited(_media3TrailerBackend!.stop());
    }
    if (_trailerUsingAppleTv) {
      _trailerUsingAppleTv = false;
    }
    final appleTvPlayer = _appleTvTrailerPlayer;
    _appleTvTrailerPlayer = null;
    unawaited(appleTvPlayer?.dispose());
    // Capture and null fields before the await so any code that wakes during
    // the async pause (e.g. a concurrent _loadTrailer call) sees null and
    // creates a fresh player rather than grabbing this half-disposed one.
    // This matches how the main video player already handles teardown.
    final player = _trailerPlayer;
    _trailerPlayer = null;
    _trailerController = null;
    await player?.stop();
    player?.dispose();
  }

  void _clearSponsorBlockTracking() {
    _sponsorBlockToken++;
    _trailerPositionSub?.cancel();
    _trailerPositionSub = null;
    _sponsorBlockSeekInFlight = false;
    _sponsorBlockSession.clear();
  }

  void _startSponsorBlockTracking(String videoId, int resolveId) {
    _clearSponsorBlockTracking();
    final token = ++_sponsorBlockToken;

    if (_trailerUsingMedia3) {
      _trailerPositionSub = _media3TrailerBackend!.positionStream.listen((
        position,
      ) {
        _handleSponsorBlockPosition(position);
      });
    } else {
      final player = _trailerPlayer;
      if (player == null) {
        return;
      }
      _trailerPositionSub = player.stream.position.listen((position) {
        _handleSponsorBlockPosition(position);
      });
    }

    unawaited(() async {
      final segments = await _sponsorBlockService.fetchSegments(
        videoId,
        categories: sponsorBlockDefaultCategories,
      );
      if (!mounted ||
          resolveId != _trailerResolveId ||
          token != _sponsorBlockToken) {
        return;
      }
      _sponsorBlockSession.setSegments(segments);
    }());
  }

  void _handleSponsorBlockPosition(Duration position) {
    if (_sponsorBlockSeekInFlight || !_isTrailerPlaying) {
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
        if (_trailerUsingMedia3) {
          await _media3TrailerBackend!.seekTo(skipTo);
        } else {
          await _trailerPlayer?.seek(skipTo);
        }
      } catch (_) {
      } finally {
        _sponsorBlockSeekInFlight = false;
      }
    }());
  }

  void _onTrailerCompleted(bool completed) {
    if (!completed || !mounted) return;
    if (!_isTrailerPlaying || _activeTrailerItemId == null) return;

    _cancelTrailerPreview(retainYouTubePlayer: true);

    if (!_isHomeRouteActive || widget.externallyPaused || _isPaused) return;
    final items = widget.viewModel.items;
    if (items.length <= 1) return;

    final nextIndex = (_currentIndex + 1) % items.length;
    _goToPage(nextIndex);
  }

  MediaServerClient _clientForServer(String serverId) {
    final active = GetIt.instance<MediaServerClient>();
    if (active.baseUrl == serverId || serverId.isEmpty) {
      return active;
    }
    final factory = GetIt.instance<MediaServerClientFactory>();
    return factory.getClientIfExists(serverId) ?? active;
  }

  bool _supportsEmbeddedYouTubePreview() {
    // Not in an App Store build on iPhone and iPad (2026-11-16): YouTube's
    // embedded player as a muted, control-less, cropped background is not a
    // use YouTube's terms allow, so the store app does what the Apple TV
    // already does, the backdrop without a moving preview (a trailer the
    // viewer opens still hands off to the YouTube app). Gated on the build,
    // not the platform: the hand-installed household builds
    // (MOONTV_HOUSEHOLD_BUILD, lib/util/household_build.dart) keep the
    // preview they have always had, and archive.sh refuses that define.
    // Prefer the iframe on every WebView platform (Android incl. TV); when no
    // WebView is available it reports unavailable and Media3 is the fallback.
    return _embeddedYouTubeAvailable && embeddedYouTubePreviewPlatformHere;
  }

  void _handleEmbeddedYouTubeUnavailable() {
    if (PlatformDetection.isWeb) {
      _markTrailerFailed(_activeTrailerItemId);
      _cancelTrailerPreview();
      return;
    }
    if (!_embeddedYouTubeAvailable) {
      return;
    }
    _embeddedYouTubeAvailable = false;

    final currentItem = widget.viewModel.items.elementAtOrNull(_currentIndex);
    final shouldRetryCurrentItem =
        _isHomeRouteActive &&
        !widget.externallyPaused &&
        currentItem != null &&
        _activeTrailerItemId == currentItem.itemId;

    _cancelTrailerPreview();

    if (!shouldRetryCurrentItem) {
      return;
    }

    _scheduleTrailerPreview(currentItem);
  }

  void _onYouTubePlaybackStarted() {
    if (!mounted || _activeYouTubeVideoId == null) {
      return;
    }

    _trailerRevealWatchdog?.cancel();
    _youTubeRevealTimer?.cancel();
    _youTubeRevealTimer = Timer(_youtubeRevealBufferDelay, () {
      if (!mounted || _activeYouTubeVideoId == null || !_isTrailerPlaying) {
        return;
      }
      final revealItemId = _activeTrailerItemId;
      if (revealItemId == null) return;
      // The iframe reports PLAYING again after every buffering stall, so this
      // runs repeatedly during one trailer. reveal() is a no-op once the item is
      // revealed, so those repeats cannot re-run the fade or re-arm the latch.
      _applyTrailerVisibility(_trailerVisibility.reveal(revealItemId));
    });
  }

  void _handleYouTubeAutoplayFailed() {
    if (!mounted || _activeYouTubeVideoId == null) {
      return;
    }
    _handleEmbeddedYouTubeUnavailable();
  }

  /// Picks the local trailer item (raw map) to play, preferring one whose audio
  /// matches the user's default audio language and falling back to the first.
  Map<String, dynamic>? _preferredLocalTrailer(
    List<Map<String, dynamic>> items,
  ) {
    Map<String, dynamic>? firstWithId;
    for (final item in items) {
      final id = item['Id']?.toString();
      if (id != null && id.isNotEmpty) {
        firstWithId = item;
        break;
      }
    }
    if (firstWithId == null) {
      return null;
    }

    final preferred = widget.prefs
        .get(UserPreferences.defaultAudioLanguage)
        .trim();
    if (preferred.isEmpty) {
      return firstWithId;
    }

    final preferredNormalized = normalizeLanguage(preferred);
    if (preferredNormalized.isEmpty) {
      return firstWithId;
    }
    final preferredIso3 = toIso3Language(preferredNormalized);

    for (final item in items) {
      final id = item['Id']?.toString();
      if (id == null || id.isEmpty) {
        continue;
      }

      final audioStreams = _audioStreamsFromRawTrailer(item);
      final hasMatch = audioStreams.any(
        (stream) => languageMatchesPreferred(
          (stream['Language'] as String?)?.trim(),
          preferredNormalized,
          preferredIso3,
        ),
      );
      if (hasMatch) {
        return item;
      }
    }

    return firstWithId;
  }

  MediaStreamResolver _resolverForClient(MediaServerClient client) {
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinPlugin(client).createStreamResolver(),
      ServerType.emby => EmbyPlugin(client).createStreamResolver(),
    };
  }

  Map<String, dynamic> _trailerDeviceProfile() {
    if (PlatformDetection.isWeb) {
      return buildHtmlVideoBackendDeviceProfile(widget.prefs);
    }
    // Reuse the real profile from the active backend so the preview advertises
    // the codecs, resolution, and bitrate the device supports instead of a bare
    // profile that makes the server fall back to a tiny transcode.
    return GetIt.instance<PlayerBackend>().getDeviceProfile();
  }

  List<Map<String, dynamic>> _audioStreamsFromRawTrailer(
    Map<String, dynamic> raw,
  ) {
    final List<Map<String, dynamic>> audio = <Map<String, dynamic>>[];

    final streams = (raw['MediaStreams'] as List?)?.whereType<Map>();
    if (streams != null) {
      for (final stream in streams) {
        final casted = stream.cast<String, dynamic>();
        if (casted['Type'] == 'Audio') {
          audio.add(casted);
        }
      }
    }

    final sources = (raw['MediaSources'] as List?)?.whereType<Map>();
    if (sources != null) {
      for (final source in sources) {
        final sourceStreams =
            (source['MediaStreams'] as List?)?.whereType<Map>() ??
            const <Map>[];
        for (final stream in sourceStreams) {
          final casted = stream.cast<String, dynamic>();
          if (casted['Type'] == 'Audio') {
            audio.add(casted);
          }
        }
      }
    }

    return audio;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = widget.viewModel.state;
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    final useMakdStyle = mode == UserPreferences.mediaBarModeMakd;
    final useBookshelfStyle = mode == UserPreferences.mediaBarModeBookshelf;
    final useGalleryStyle = mode == UserPreferences.mediaBarModeGallery;
    final useAyaStyle = mode == UserPreferences.mediaBarModeAya;

    return switch (state) {
      MediaBarLoading() => _wrapStatusFocus(
          SizedBox(
            height: widget.height,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ),
      MediaBarDisabled() => const SizedBox.shrink(),
      // One plain sentence and a Retry. The state's message is the failure's
      // own text ("Failed to load: DioException ...") and belongs in the log,
      // where the repository has already put it (audit AP-4).
      MediaBarError() => _wrapStatusFocus(
          _buildStatusPanel(
            context,
            title: l10n.mediaBarCouldNotLoad,
            showRetry: true,
          ),
          onSelect: () => widget.viewModel.load(context: context, force: true),
        ),
      MediaBarReady(items: final items) =>
        items.isEmpty
            ? const SizedBox.shrink()
            : (useAyaStyle
                  ? _buildAyaSlideshow(context, items)
                  : (useGalleryStyle
                        ? _buildGallerySlideshow(context, items)
                        : (useBookshelfStyle
                              ? _buildBookshelfSlideshow(context, items)
                              : (useMakdStyle
                                    ? _buildMakdSlideshow(context, items)
                                    : _buildSlideshow(context, items))))),
    };
  }

  Widget _wrapStatusFocus(Widget child, {VoidCallback? onSelect}) {
    return MediaBarStatusFocus(
      focusNode: widget.focusNode,
      skipTraversal: true,
      onNavigateUp: widget.onNavigateUp,
      onNavigateDown: widget.onNavigateDown,
      onNavigateLeft: widget.onNavigateLeft,
      onSelect: onSelect,
      child: child,
    );
  }

  Widget _buildStatusPanel(
    BuildContext context, {
    required String title,
    String? detail,
    bool showRetry = false,
  }) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColorScheme.scrim.withValues(alpha: 0.35),
            borderRadius: AppRadius.circular(12),
            border: Border.fromBorderSide(
              ThemeRegistry.active.borders.cardBorder,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.slideshow, color: AppColorScheme.accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColorScheme.onSurface,
                        ),
                      ),
                      if (detail != null && detail.isNotEmpty)
                        Text(
                          detail,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColorScheme.onSurface.withValues(
                                  alpha: 0.85,
                                ),
                              ),
                        ),
                    ],
                  ),
                ),
                if (showRetry)
                  AppGlassButton(
                    onPressed: () =>
                        widget.viewModel.load(context: context, force: true),
                    label: AppLocalizations.of(context).retry,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlideshow(BuildContext context, List<MediaBarSlideItem> items) {
    final overlayColor = _mediaBarOverlayColor();
    final overlayOpacity = _mediaBarOverlayOpacity();
    final currentItem = items.elementAtOrNull(_currentIndex);

    final isMobile = PlatformDetection.useMobileUi;
    final isTablet =
        isMobile && MediaQuery.of(context).size.shortestSide >= 600;
    final hasLeftSidebar =
        !isMobile &&
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.left;
    // On a television the title keeps inside Apple's 80 pt side inset, where
    // the avatar and the clock already sit (design proposal P4, review
    // 2026-11-09: it was 40 px, 58 pt, from the edge).
    final logoLeftInset = math.max(
      40.0 + (hasLeftSidebar ? 88.0 : 0.0),
      PlatformDetection.isTV ? NavPillMetrics.safeSideTv : 0.0,
    );
    final infoHorizontalInset = hasLeftSidebar
        ? 72.0
        : (PlatformDetection.isTV ? 25.0 : 24.0);
    final navbarAtTop =
        isMobile &&
        (widget.prefs.get(UserPreferences.navbarPosition) ==
            NavbarPosition.top);
    final toolbarInset = navbarAtTop
        ? MediaQuery.of(context).padding.top + 60.0
        : 0.0;

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _handleFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: GestureDetector(
          onTap: () => _navigateToItem(context, items),
          onLongPress: () => _navigateToItemAndPlay(context, items),
          child: Padding(
            padding: EdgeInsets.only(top: toolbarInset),
            child: SizedBox(
              height: widget.height - toolbarInset,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // NOT an AnimatedOpacity, and NOT keyed off "a trailer is
                  // visible". The backdrop is dropped only once the trailer
                  // layer is provably fully opaque over it (see
                  // _trailerCoversBackdrop), and it comes back synchronously
                  // with any stop, so it can only ever appear or disappear
                  // where it is not on screen. An animated fade here is what
                  // used to ramp the still image back in over a trailer that
                  // was still playing.
                  Opacity(
                    key: const ValueKey('media-bar-backdrop'),
                    opacity: _trailerCoversBackdrop ? 0.0 : 1.0,
                    child: _BackdropLayer(
                      items: items,
                      currentIndex: _currentIndex,
                      visible: _heroVisible(context),
                      decodeCapFor: _heroDecodeCapFor,
                    ),
                  ),
                  ..._buildVideoOverlays(allowPersistentMedia3: true),
                  // The gradient gives way to a playing trailer, and a trailer
                  // that stops and restarts flips that within a frame or two.
                  // Switching it outright flashes the bottom of the screen, so
                  // the alpha fades instead, which hides a flip that short and
                  // turns a real one into a transition.
                  TweenAnimationBuilder<double>(
                    // Keyed like every other animated child of this Stack: the
                    // overlay list above changes length, and without keys the
                    // shift re-matches these implicit animations onto fresh
                    // elements, which restarts them at their target value and
                    // reads as a pop.
                    key: const ValueKey('media-bar-gradient'),
                    tween: Tween<double>(end: _isTrailerPlaying ? 0.0 : 1.0),
                    duration: _motion(const Duration(milliseconds: 250)),
                    builder: (_, shown, _) => shown <= 0.0
                        ? const SizedBox.shrink()
                        : _GradientOverlay(
                            color: overlayColor,
                            opacity: overlayOpacity * shown,
                          ),
                  ),
                  if (items.length > 1 && !_isTrailerPlaying)
                    Positioned(
                      key: const ValueKey('media-bar-dots'),
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: _IndicatorDots(
                        count: items.length,
                        current: _currentIndex,
                        overlayColor: overlayColor,
                        overlayOpacity: overlayOpacity,
                      ),
                    ),
                  if (currentItem != null && (!isMobile || isTablet))
                    Positioned(
                      key: const ValueKey('media-bar-logo'),
                      top: MediaQuery.of(context).padding.top + 56,
                      left: logoLeftInset,
                      child: AnimatedSwitcher(
                        duration: _motion(const Duration(milliseconds: 300)),
                        child: SizedBox(
                          key: ValueKey('logo_${currentItem.itemId}'),
                          width: 280,
                          height: 120,
                          child: _buildLogoWithShadow(
                            currentItem.logoUrl,
                            currentItem.title,
                          ),
                        ),
                      ),
                    ),
                  if (currentItem != null)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: GestureDetector(
                        behavior: PlatformDetection.useMobileUi
                            ? HitTestBehavior.translucent
                            : HitTestBehavior.deferToChild,
                        onHorizontalDragEnd: PlatformDetection.useMobileUi
                            ? (details) {
                                final velocity = details.primaryVelocity ?? 0;
                                if (velocity < -300 &&
                                    _currentIndex < items.length - 1) {
                                  _goToPage(_currentIndex + 1);
                                } else if (velocity > 300 &&
                                    _currentIndex > 0) {
                                  _goToPage(_currentIndex - 1);
                                }
                              }
                            : null,
                        child: AnimatedSwitcher(
                          duration: _motion(const Duration(milliseconds: 300)),
                          child: Column(
                            key: ValueKey(
                              '${currentItem.itemId}_${_isTrailerPlaying ? 'compact' : 'full'}',
                            ),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isMobile && !isTablet)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 16,
                                    bottom: 8,
                                  ),
                                  child: SizedBox(
                                    width: 180,
                                    height: 70,
                                    child: _buildLogoWithShadow(
                                      currentItem.logoUrl,
                                      currentItem.title,
                                    ),
                                  ),
                                ),
                              MediaBarSlideInfo(
                                item: currentItem,
                                ratings: widget.viewModel.ratingsFor(
                                  currentItem.itemId,
                                ),
                                enableAdditionalRatings: widget.prefs.get(
                                  UserPreferences.enableAdditionalRatings,
                                ),
                                enabledRatings: widget.prefs.get(
                                  UserPreferences.enabledRatings,
                                ),
                                showLabels: widget.prefs.get(
                                  UserPreferences.showRatingLabels,
                                ),
                                showBadges: widget.prefs.get(
                                  UserPreferences.showRatingBadges,
                                ),
                                compact: _isTrailerPlaying,
                                overlayColor: overlayColor,
                                overlayOpacity: overlayOpacity,
                                leftInset: infoHorizontalInset,
                                rightInset: infoHorizontalInset,
                                focused: InputModeTracker.showFocusVisuals(
                                  context,
                                  _heroFocused,
                                ),
                                focusExpansion: widget.prefs.get(
                                  UserPreferences.cardFocusExpansion,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (items.length > 1 && !PlatformDetection.useMobileUi)
                    ..._buildNavArrows(context, items.length),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMakdSlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final currentItem = items.elementAtOrNull(_currentIndex);
    final currentRatings = currentItem == null
        ? const <String, double>{}
        : widget.viewModel.ratingsFor(currentItem.itemId);
    final overlayColor = _mediaBarOverlayColor();
    final overlayOpacity = _mediaBarOverlayOpacity();
    final isMobile = PlatformDetection.useMobileUi;
    final navbarAtTop =
        isMobile &&
        (widget.prefs.get(UserPreferences.navbarPosition) ==
            NavbarPosition.top);
    final toolbarInset = navbarAtTop
        ? MediaQuery.of(context).padding.top + 60.0
        : 0.0;
    final effectiveTopInset = isMobile ? 0.0 : toolbarInset;
    final contentWidth = (MediaQuery.of(context).size.width * 0.42).clamp(
      280.0,
      560.0,
    );

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _handleFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: GestureDetector(
          onTap: () => _navigateToItem(context, items),
          onLongPress: () => _navigateToItemAndPlay(context, items),
          onHorizontalDragEnd: isMobile
              ? (details) {
                  final velocity = details.primaryVelocity ?? 0;
                  if (velocity < -300 && _currentIndex < items.length - 1) {
                    _goToPage(_currentIndex + 1);
                  } else if (velocity > 300 && _currentIndex > 0) {
                    _goToPage(_currentIndex - 1);
                  }
                }
              : null,
          child: Padding(
            padding: EdgeInsets.only(top: effectiveTopInset),
            child: SizedBox(
              height: widget.height - effectiveTopInset,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (!isMobile)
                    // See the note on the other layout's backdrop: hidden
                    // only underneath a fully opaque trailer, never faded.
                    Opacity(
                      key: const ValueKey('media-bar-backdrop'),
                      opacity: _trailerCoversBackdrop ? 0.0 : 1.0,
                      child: _BackdropLayer(
                        items: items,
                        currentIndex: _currentIndex,
                        visible: _heroVisible(context),
                        decodeCapFor: _heroDecodeCapFor,
                        zoomDuration: Duration(
                          milliseconds: widget.prefs.get(
                            UserPreferences.mediaBarIntervalMs,
                          ),
                        ),
                      ),
                    ),
                  if (!isMobile)
                    ..._buildVideoOverlays(allowPersistentMedia3: true),
                  // Both gradients give way to a playing trailer together, and
                  // they fade for the same reason the other layout's does.
                  if (!isMobile)
                    Positioned.fill(
                      key: const ValueKey('media-bar-gradient'),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          end: _isTrailerPlaying ? 0.0 : 1.0,
                        ),
                        duration: _motion(const Duration(milliseconds: 250)),
                        builder: (_, shown, _) => shown <= 0.0
                            ? const SizedBox.shrink()
                            : DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      overlayColor.withValues(
                                        alpha: overlayOpacity * shown * 0.78,
                                      ),
                                      overlayColor.withValues(
                                        alpha: overlayOpacity * shown * 0.46,
                                      ),
                                      overlayColor.withValues(
                                        alpha: overlayOpacity * shown * 0.06,
                                      ),
                                    ],
                                    stops: const [0.0, 0.46, 1.0],
                                  ),
                                ),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        overlayColor.withValues(
                                          alpha: overlayOpacity * shown * 0.12,
                                        ),
                                        overlayColor.withValues(
                                          alpha: overlayOpacity * shown * 0.28,
                                        ),
                                        overlayColor.withValues(
                                          alpha: overlayOpacity * shown * 0.78,
                                        ),
                                      ],
                                      stops: const [0.0, 0.48, 1.0],
                                    ),
                                  ),
                                  child: const SizedBox.expand(),
                                ),
                              ),
                      ),
                    ),
                  if (currentItem != null)
                    Builder(
                      builder: (context) {
                        final contentHeight = widget.height - effectiveTopInset;
                        final screenWidth = MediaQuery.of(context).size.width;
                        final logoTop = contentHeight * 0.22;
                        final logoWidth = (screenWidth * 0.45).clamp(
                          220.0,
                          640.0,
                        );
                        final logoHeight = (contentHeight * 0.35).clamp(
                          90.0,
                          300.0,
                        );
                        final mobileLogoHeight = (contentHeight * 0.18).clamp(
                          58.0,
                          112.0,
                        );
                        final mobileLogoWidth = (screenWidth * 0.7).clamp(
                          190.0,
                          380.0,
                        );
                        final mobileLogoTop =
                            (contentHeight * 0.5 - mobileLogoHeight / 2).clamp(
                              8.0,
                              contentHeight * 0.56,
                            );
                        return Positioned(
                          left: isMobile ? null : 50,
                          top: isMobile ? mobileLogoTop : logoTop,
                          child: AnimatedOpacity(
                            opacity: _isTrailerPlaying ? 0 : 1,
                            duration: _motion(
                              const Duration(milliseconds: 250),
                            ),
                            child: IgnorePointer(
                              ignoring: _isTrailerPlaying,
                              child: isMobile
                                  ? SizedBox(
                                      width: screenWidth,
                                      child: Center(
                                        child: AnimatedSwitcher(
                                          duration: _motion(
                                            const Duration(milliseconds: 300),
                                          ),
                                          child: SizedBox(
                                            key: ValueKey(
                                              'makd_logo_${currentItem.itemId}',
                                            ),
                                            width: mobileLogoWidth,
                                            height: mobileLogoHeight,
                                            child: _buildLogoWithShadow(
                                              currentItem.logoUrl,
                                              currentItem.title,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : AnimatedSwitcher(
                                      duration: _motion(
                                        const Duration(milliseconds: 300),
                                      ),
                                      child: SizedBox(
                                        key: ValueKey(
                                          'makd_logo_${currentItem.itemId}',
                                        ),
                                        width: logoWidth,
                                        height: logoHeight,
                                        child: _buildLogoWithShadow(
                                          currentItem.logoUrl,
                                          currentItem.title,
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                        );
                      },
                    ),
                  if (currentItem != null)
                    Positioned(
                      // Off mobile the block sits inside its focus card's
                      // padding, so the words stay at 50 and 20.
                      left: isMobile ? 0 : 50 - MediaBarMakdFocusCard.pad.left,
                      right: isMobile ? 0 : null,
                      bottom: isMobile
                          ? 24
                          : 20 - MediaBarMakdFocusCard.pad.bottom,
                      child: AnimatedOpacity(
                        opacity: _isTrailerPlaying ? 0 : 1,
                        duration: _motion(const Duration(milliseconds: 250)),
                        child: IgnorePointer(
                          ignoring: _isTrailerPlaying,
                          child: MediaBarMakdFocusCard(
                            enabled: !isMobile,
                            focused: InputModeTracker.showFocusVisuals(
                              context,
                              _heroFocused,
                            ),
                            focusExpansion: widget.prefs.get(
                              UserPreferences.cardFocusExpansion,
                            ),
                            overlayColor: overlayColor,
                            overlayOpacity: overlayOpacity,
                            child: Padding(
                              padding: isMobile
                                  ? const EdgeInsets.symmetric(horizontal: 20)
                                  : EdgeInsets.zero,
                              child: SizedBox(
                                width: isMobile ? null : contentWidth,
                                child: AnimatedSwitcher(
                                  duration: _motion(
                                    const Duration(milliseconds: 320),
                                  ),
                                  child: _MakdContent(
                                    key: ValueKey(
                                      'makd_content_${currentItem.itemId}',
                                    ),
                                    item: currentItem,
                                    ratings: currentRatings,
                                    enableAdditionalRatings: widget.prefs.get(
                                      UserPreferences.enableAdditionalRatings,
                                    ),
                                    enabledRatings: widget.prefs.get(
                                      UserPreferences.enabledRatings,
                                    ),
                                    showLabels: widget.prefs.get(
                                      UserPreferences.showRatingLabels,
                                    ),
                                    showBadges: widget.prefs.get(
                                      UserPreferences.showRatingBadges,
                                    ),
                                    isMobile: isMobile,
                                    onPlay: () =>
                                        _navigateToItemAndPlay(context, items),
                                    onInfo: () => _navigateToItem(context, items),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (items.length > 1 && !_isTrailerPlaying)
                    isMobile
                        ? Positioned(
                            bottom: 14,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: _MakdDots(
                                count: items.length,
                                current: _currentIndex,
                              ),
                            ),
                          )
                        : Positioned(
                            right: 20,
                            bottom: 24,
                            child: _MakdDots(
                              count: items.length,
                              current: _currentIndex,
                            ),
                          ),
                  if (items.length > 1 &&
                      !PlatformDetection.useMobileUi &&
                      !_isTrailerPlaying)
                    ..._buildNavArrows(
                      context,
                      items.length,
                      nextRightInset: 44,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookshelfSlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final clampedIndex = _currentIndex.clamp(0, items.length - 1);
    if (clampedIndex != _currentIndex) {
      _currentIndex = clampedIndex;
    }

    final activeItem = items[clampedIndex];
    if (widget.viewModel.bookshelfDetailFor(activeItem.itemId) == null) {
      unawaited(widget.viewModel.ensureBookshelfDetail(activeItem.itemId));
    }

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _handleFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: SizedBox(
          height: widget.height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              BookshelfLayout(
                items: items,
                activeIndex: clampedIndex,
                onSelect: _selectBookshelfIndex,
                onInfo: () => _navigateToItem(context, items),
                onPlay: () => _playFromBookshelf(context, items),
                detailFor: widget.viewModel.bookshelfDetailFor,
                focused: InputModeTracker.showFocusVisuals(
                  context,
                  _heroFocused,
                ),
                focusGrowth:
                    widget.prefs.get(UserPreferences.cardFocusExpansion)
                        ? BookshelfLayout.focusGrowthRoom
                        : 0,
              ),
              if (_bookshelfLoadingOverlay)
                const Positioned.fill(child: _TheaterLoadingOverlay()),
            ],
          ),
        ),
      ),
    );
  }

  void _selectBookshelfIndex(int index) {
    final items = widget.viewModel.items;
    if (index < 0 || index >= items.length) return;
    if (index == _currentIndex) return;
    _goToPage(index);
    unawaited(widget.viewModel.ensureBookshelfDetail(items[index].itemId));
  }

  void _playFromBookshelf(BuildContext context, List<MediaBarSlideItem> items) {
    if (mounted) {
      setState(() => _bookshelfLoadingOverlay = true);
    }
    _navigateToItemAndPlay(context, items);
    Future<void>.delayed(const Duration(milliseconds: 1400), () {
      if (mounted && _bookshelfLoadingOverlay) {
        setState(() => _bookshelfLoadingOverlay = false);
      }
    });
  }

  Widget _buildGallerySlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final clampedIndex = _currentIndex.clamp(0, items.length - 1);
    if (clampedIndex != _currentIndex) {
      _currentIndex = clampedIndex;
    }

    final activeItem = items[clampedIndex];
    // iPhone and iPad: the coverflow is the compact-width hero (one poster
    // wide); a regular-width window, an iPad in either orientation, gets the
    // gallery with the title and description beside the picture
    // (.spec/the design notes section 4.3). Elsewhere
    // as before.
    final useCoverflow = GalleryCoverflow.governs(context);
    if (!useCoverflow &&
        widget.viewModel.galleryDetailFor(activeItem.itemId) == null) {
      unawaited(widget.viewModel.ensureGalleryDetail(activeItem.itemId));
    }
    unawaited(widget.viewModel.ensureRatings(activeItem.itemId));

    final activeRatingsMap = widget.viewModel.ratingsFor(activeItem.itemId);
    final hasRatings =
        activeRatingsMap.isNotEmpty ||
        activeItem.communityRating != null ||
        activeItem.criticRating != null;
    final activeRatings = hasRatings
        ? RatingsRow(
            ratings: activeRatingsMap,
            communityRating: activeItem.communityRating,
            criticRating: activeItem.criticRating,
            enableAdditionalRatings: widget.prefs.get(
              UserPreferences.enableAdditionalRatings,
            ),
            enabledRatings: widget.prefs.get(UserPreferences.enabledRatings),
            showLabels: widget.prefs.get(UserPreferences.showRatingLabels),
            showBadges: false,
          )
        : null;

    final trailerOverlays = _buildVideoOverlays();
    final trailerVisible = _trailerLayerVisible;
    final activeTrailer = trailerOverlays.isEmpty
        ? null
        : Stack(fit: StackFit.expand, children: trailerOverlays);

    final Widget gallery = useCoverflow
        ? GalleryCoverflow(
            items: items,
            activeIndex: clampedIndex,
            onSelect: _selectGalleryIndex,
            onInfo: () => _navigateToItem(context, items),
            onPlay: () => _playFromGallery(context, items),
            activeRatings: activeRatings,
            activeTrailer: activeTrailer,
            trailerActive: trailerVisible,
            // Narrow web reaches the coverflow through useMobileUi too, so
            // keep the band on native mobile.
            fullWidthTrailer: PlatformDetection.isMobile,
            showRatingLabels:
                widget.prefs.get(UserPreferences.showRatingLabels),
          )
        : GalleryLayout(
            items: items,
            activeIndex: clampedIndex,
            onSelect: _selectGalleryIndex,
            onInfo: () => _navigateToItem(context, items),
            detailFor: widget.viewModel.galleryDetailFor,
            activeRatings: activeRatings,
            activeTrailer: activeTrailer,
            trailerActive: trailerVisible,
            focused: InputModeTracker.showFocusVisuals(context, _heroFocused),
            focusGrowth: widget.prefs.get(UserPreferences.cardFocusExpansion)
                ? GalleryLayout.focusGrowthRoom
                : 0,
          );

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _handleFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: SizedBox(
          height: widget.height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              gallery,
              if (_galleryLoadingOverlay)
                const Positioned.fill(child: _TheaterLoadingOverlay()),
            ],
          ),
        ),
      ),
    );
  }

  EdgeInsets _ayaMediaBarInsets() {
    final navbarIsTop =
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;

    final isMobile = PlatformDetection.useMobileUi;
    final isTvTopNavbar = navbarIsTop && PlatformDetection.isTV && !isMobile;
    final hasDesktopSidebar = !navbarIsTop && !isMobile;

    final safePadding = MediaQuery.paddingOf(context);

    const contentPadding = 32.0;
    const mobileHorizontalPadding = 16.0;
    const mobileBottomPadding = 16.0;
    const tvTopNavbarHorizontalInset = 48.0;
    const desktopSidebarInset = 56.0;
    const desktopToolbarVerticalPadding = 10.0;

    if (isMobile) {
      final topInset =
          safePadding.top +
          (navbarIsTop ? TopToolbar.heightFor(context) + 12.0 : 16.0);

      return EdgeInsets.fromLTRB(
        mobileHorizontalPadding + safePadding.left,
        topInset,
        mobileHorizontalPadding + safePadding.right,
        mobileBottomPadding,
      );
    }

    final leftInset = isTvTopNavbar
        ? tvTopNavbarHorizontalInset + contentPadding
        : hasDesktopSidebar
        ? desktopSidebarInset + contentPadding
        : contentPadding;

    final rightInset = isTvTopNavbar
        ? tvTopNavbarHorizontalInset + contentPadding
        : contentPadding;

    final topInset = navbarIsTop
        ? safePadding.top +
              TopToolbar.heightFor(context) -
              desktopToolbarVerticalPadding +
              contentPadding
        : contentPadding;

    return EdgeInsets.fromLTRB(leftInset, topInset, rightInset, contentPadding);
  }

  Widget _buildAyaSlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final clampedIndex = _currentIndex.clamp(0, items.length - 1);

    if (clampedIndex != _currentIndex) {
      _currentIndex = clampedIndex;
    }

    final trailerOverlays = _buildVideoOverlays(allowPersistentMedia3: true);

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: (focused) {
          _handleFocusChange(focused);

          if (!focused) {
            return;
          }

          final backdropUrl = items[clampedIndex].backdropUrl;

          if (backdropUrl == null || backdropUrl.isEmpty) {
            return;
          }

          _backgroundService.setBackgroundUrl(
            backdropUrl,
            context: BlurContext.browsing,
          );
        },
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: GestureDetector(
          onTap: () => _navigateToItem(context, items),
          onLongPress: () => _navigateToItemAndPlay(context, items),
          onHorizontalDragEnd: PlatformDetection.useMobileUi
              ? (details) {
                  final velocity = details.primaryVelocity ?? 0;

                  if (velocity < -300 && _currentIndex < items.length - 1) {
                    _goToPage(_currentIndex + 1);
                  } else if (velocity > 300 && _currentIndex > 0) {
                    _goToPage(_currentIndex - 1);
                  }
                }
              : null,
          child: AyaMediaBar(
            items: items,
            activeIndex: clampedIndex,
            height: widget.height,
            padding: _ayaMediaBarInsets(),
            focusExpansionEnabled: widget.prefs.get(
              UserPreferences.cardFocusExpansion,
            ),
            trailerOverlay: trailerOverlays.isEmpty
                ? null
                : Stack(fit: StackFit.expand, children: trailerOverlays),
            onAmbientArtworkChanged: (artworkUrl) {
              if (artworkUrl == null || artworkUrl.isEmpty) {
                return;
              }

              _backgroundService.setBackgroundUrl(
                artworkUrl,
                context: BlurContext.browsing,
              );
            },
          ),
        ),
      ),
    );
  }

  void _selectGalleryIndex(int index) {
    final items = widget.viewModel.items;
    if (index < 0 || index >= items.length) return;
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    _startAutoAdvance();
    // Keep the booted WebView across the slide change so the next YouTube
    // trailer starts fast.
    _cancelTrailerPreview(retainYouTubePlayer: true);
    _prefetchGalleryWindow(items, index);
    _scheduleTrailerPreview(items[index]);
  }

  void _playFromGallery(BuildContext context, List<MediaBarSlideItem> items) {
    if (mounted) {
      setState(() => _galleryLoadingOverlay = true);
    }
    _navigateToItemAndPlay(context, items);
    Future<void>.delayed(const Duration(milliseconds: 1400), () {
      if (mounted && _galleryLoadingOverlay) {
        setState(() => _galleryLoadingOverlay = false);
      }
    });
  }

  void _prefetchGalleryWindow(List<MediaBarSlideItem> items, int centerIndex) {
    if (!mounted || items.isEmpty) return;
    final pageSize = GalleryLayout.pageSize;
    final start = (centerIndex ~/ pageSize) * pageSize;
    final end = (start + pageSize * 2).clamp(0, items.length);
    for (var i = start; i < end; i++) {
      final url = items[i].backdropUrl;
      if (url == null) continue;
      precacheImage(
        ResizeImage(
          offlineAwareImageProvider(url),
          width: GalleryLayout.kBackdropDecodeWidth,
        ),
        context,
      );
    }
  }

  KeyEventResult _handleKeyEvent(
    KeyEvent event,
    List<MediaBarSlideItem> items,
  ) {
    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter) {
      if (event is KeyDownEvent) {
        _keyDownTime ??= DateTime.now();
        return KeyEventResult.handled;
      }
      if (event is KeyRepeatEvent) {
        _keyDownTime ??= DateTime.now();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent) {
        final downTime = _keyDownTime;
        _keyDownTime = null;
        // The release of a press that went down somewhere else (the top
        // menu's Home opens this screen on its key-down) opens nothing. This
        // was a 350 ms window timed from the moment focus landed here, which
        // any press held a little longer outlasted, and then the release
        // opened the slide on show. The app-wide rule
        // (select_press_latch.dart) swallows such a release before it gets
        // here; this keeps the same rule locally.
        if (downTime == null) return KeyEventResult.handled;
        // A held Select opens the item page, once, the same as a tap: it
        // never starts playback (coordinator 2026-10-24, the round 5 TV
        // proof: a held Select on the hero opened the film's page with
        // autoPlay and a film started). Play/Pause still plays.
        _navigateToItem(context, items);
        return KeyEventResult.handled;
      }
      return KeyEventResult.handled;
    }

    // The remote's Play or Play/Pause plays what the bar is showing, as a
    // held Select does (the owner, 2026-09-24: "pressing play on anything should
    // jump to playing it").
    final play = RemotePlay.handleKey(
      event,
      () => items.isEmpty ? null : () => _playShown(items),
    );
    if (play != KeyEventResult.ignored) return play;

    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final isPhysicalLeftKey = key == LogicalKeyboardKey.arrowLeft;
      final advances = isPhysicalLeftKey == isRtl;
      final beforeIndex = _currentIndex;
      if (advances) {
        if (_isBookshelfMode()) {
          if (_currentIndex < items.length - 1) {
            _goToPage(_currentIndex + 1);
          }
        } else {
          _goToPage((_currentIndex + 1) % items.length);
        }
      } else if (_currentIndex > 0) {
        _goToPage(_currentIndex - 1);
      }
      if (_currentIndex == beforeIndex &&
          isPhysicalLeftKey &&
          widget.onNavigateLeft != null) {
        widget.onNavigateLeft!();
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown && widget.onNavigateDown != null) {
      unawaited(widget.onNavigateDown!());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      widget.onNavigateUp?.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _navigateToItem(BuildContext context, List<MediaBarSlideItem> items) {
    final item = items.elementAtOrNull(_currentIndex);
    if (item != null) {
      _cancelTrailerPreview();
      context.push(Destinations.item(item.itemId, serverId: item.serverId));
    }
  }

  List<Widget> _buildVideoOverlays({bool allowPersistentMedia3 = false}) {
    final mountPersistentMedia3 =
        allowPersistentMedia3 && _shouldMountPersistentMedia3View;
    return [
      if (_trailerUsingMedia3 ||
          mountPersistentMedia3 ||
          _trailerController != null ||
          (_trailerUsingAppleTv && _appleTvTrailerPlayer?.textureId != null))
        Positioned.fill(
          // Keyed so a change in which overlays are mounted cannot re-match
          // these implicit animations against each other's elements, which
          // resets an AnimatedOpacity mid-fade and shows up as a pop.
          key: const ValueKey('media-bar-trailer-video'),
          child: IgnorePointer(
            child: AnimatedOpacity(
              // The idle persistent view stays fully hidden; the native side
              // shows an opaque black cover when stopped.
              opacity: _trailerUsingMedia3 || !mountPersistentMedia3
                  ? _trailerVideoOpacity
                  : 0.0,
              duration: _motion(_trailerCrossfadeDuration),
              child: _trailerUsingMedia3 || mountPersistentMedia3
                  ? Media3VideoView(
                      fill: Colors.transparent,
                      role: 'preview',
                      onPlatformViewCreated: (id) =>
                          _media3PlatformViewId = id,
                    )
                  : _trailerUsingAppleTv
                  ? FittedBox(
                      fit: BoxFit.cover,
                      clipBehavior: Clip.hardEdge,
                      child: SizedBox(
                        width: 1920,
                        height: 1080,
                        child: Texture(
                          textureId: _appleTvTrailerPlayer!.textureId!,
                        ),
                      ),
                    )
                  : Video(
                      controller: _trailerController!,
                      controls: NoVideoControls,
                      fit: BoxFit.cover,
                      pauseUponEnteringBackgroundMode: false,
                      fill: Colors.transparent,
                    ),
            ),
          ),
        ),
      if (_activeYouTubeVideoId != null || _retainedYouTubeVideoId != null)
        Positioned.fill(
          key: const ValueKey('media-bar-trailer-youtube'),
          child: IgnorePointer(
            child: AnimatedOpacity(
              // The retained (dormant) WebView must stay hidden even while a
              // Media3/local trailer reveals underneath at shared opacity.
              opacity: _activeYouTubeVideoId != null
                  ? _trailerVideoOpacity
                  : 0.0,
              duration: _motion(_trailerCrossfadeDuration),
              child: ClipRect(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const overscan = 1.03;
                    final w = constraints.maxWidth * overscan;
                    final h = constraints.maxHeight * overscan;
                    return OverflowBox(
                      minWidth: w,
                      minHeight: h,
                      maxWidth: w,
                      maxHeight: h,
                      child: WebYouTubeTrailer(
                        // Web swaps videos only via widget recreation; native
                        // keeps one WebView and swaps via loadVideoById.
                        key: PlatformDetection.isWeb
                            ? ValueKey(_activeYouTubeVideoId)
                            : const ValueKey('media-bar-embedded-yt'),
                        videoId:
                            (_activeYouTubeVideoId ?? _retainedYouTubeVideoId)!,
                        suspended: _activeYouTubeVideoId == null,
                        muted: !widget.prefs.get(
                          UserPreferences.mediaBarTrailerAudio,
                        ),
                        showControls: false,
                        showCaptions: widget.prefs.get(
                          UserPreferences.mediaBarTrailerCaptions,
                        ),
                        ignorePointer: true,
                        // Loop only when this is the sole slide. Otherwise an
                        // ended trailer should advance rather than replay.
                        loop: widget.viewModel.items.length <= 1,
                        onPlaybackStarted: _onYouTubePlaybackStarted,
                        onCompleted: () => _onTrailerCompleted(true),
                        onAutoplayFailed: _handleYouTubeAutoplayFailed,
                        onEmbeddedUnavailable:
                            _handleEmbeddedYouTubeUnavailable,
                        autoplayTimeout: const Duration(seconds: 7),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      if (_activeWebTrailerUrl != null)
        Positioned.fill(
          key: const ValueKey('media-bar-trailer-web'),
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: _trailerVideoOpacity,
              duration: _motion(_trailerCrossfadeDuration),
              child: ClipRect(
                child: WebLocalTrailer(
                  key: ValueKey(_activeWebTrailerUrl),
                  url: _activeWebTrailerUrl!,
                  muted: !widget.prefs.get(
                    UserPreferences.mediaBarTrailerAudio,
                  ),
                  ignorePointer: true,
                  onCompleted: () => _onTrailerCompleted(true),
                  onError: () {
                    _markTrailerFailed(_activeTrailerItemId);
                    _cancelTrailerPreview();
                  },
                ),
              ),
            ),
          ),
        ),
    ];
  }

  /// Plays what the bar is showing: a held Select, or the remote's Play.
  void _playShown(List<MediaBarSlideItem> items) {
    if (_isBookshelfMode()) {
      _playFromBookshelf(context, items);
    } else if (_isGalleryMode()) {
      _playFromGallery(context, items);
    } else {
      _navigateToItemAndPlay(context, items);
    }
  }

  void _navigateToItemAndPlay(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final item = items.elementAtOrNull(_currentIndex);
    if (item != null) {
      _cancelTrailerPreview();
      context.push(
        Destinations.item(item.itemId, serverId: item.serverId, autoPlay: true),
      );
    }
  }

  Widget _buildLogoFallback(String title) => Align(
    alignment: Alignment.centerLeft,
    child: MediaBarTitle(title: title, shadows: _textShadows),
  );

  Widget _buildLogoWithShadow(String? url, String title) {
    if (url == null) return _buildLogoFallback(title);
    Widget image() => OfflineAwareImage(
      imageUrl: url,
      fit: BoxFit.contain,
      alignment: Alignment.centerLeft,
      fadeInDuration: Duration.zero,
      errorWidget: (_, _, _) => _buildLogoFallback(title),
    );
    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 2,
          bottom: -2,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                AppColorScheme.scrim.withValues(alpha: 0.4),
                BlendMode.srcATop,
              ),
              child: image(),
            ),
          ),
        ),
        image(),
      ],
    );
  }
}

class _BackdropLayer extends StatelessWidget {
  final List<MediaBarSlideItem> items;
  final int currentIndex;

  /// False while home is covered by another screen: no picture is built, so
  /// the decoded backdrop is let go (see _MediaBarState._heroVisible).
  final bool visible;

  /// The decode width for a picture, fixed per picture for as long as it is
  /// on screen (see _MediaBarState._heroDecodeCaps).
  final int Function(String url) decodeCapFor;

  /// When set, the backdrop slowly zooms (Ken Burns) over this duration
  final Duration? zoomDuration;

  const _BackdropLayer({
    required this.items,
    required this.currentIndex,
    required this.visible,
    required this.decodeCapFor,
    this.zoomDuration,
  });

  @override
  Widget build(BuildContext context) {
    final url = (currentIndex >= 0 && currentIndex < items.length)
        ? items[currentIndex].backdropUrl
        : null;
    // A cut under Reduce Motion, like every other change of slide here.
    final fade = systemReduceMotion(context)
        ? Duration.zero
        : const Duration(milliseconds: 600);
    return CoveredBackdropGate(
      covered: !visible,
      duration: fade,
      child: RepaintBoundary(
        child: FullscreenBackdropSwitcher(
          imageUrl: url,
          duration: fade,
          imageBuilder: (imageUrl) {
            // The display's own pixel width (mediaBarHeroDecodeWidth), as
            // both bounds, so the picture is asked for and decoded at exactly
            // the width it is shown at, whatever ratio clamp other artwork
            // uses; half that while memory is short.
            final width = decodeCapFor(imageUrl);
            final Widget image = BoundedNetworkImage(
              imageUrl: imageUrl,
              minWidth: width,
              maxWidth: width,
              errorBuilder: (_, _, _) =>
                  ColoredBox(color: AppColorScheme.background),
            );
            final zoom = zoomDuration;
            if (zoom == null) return image;
            return KenBurnsImage(
              duration: zoom,
              curve: Curves.easeOut,
              child: image,
            );
          },
        ),
      ),
    );
  }
}

/// [child], or nothing while [covered]; when [child] comes back after being
/// covered it fades in over [duration] (a cut under Reduce Motion, where the
/// caller passes zero). The first time it is shown it is not faded, so the
/// home screen opens exactly as it did.
///
/// The media bar hero and the home backdrop use it to let go of their
/// decoded pictures while another screen covers home (fix F5 of
/// `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md`, row I2). It takes the
/// child out rather than handing FullscreenBackdropSwitcher a null URL,
/// because the switcher ignores a null that arrives while nothing is
/// pending: its `next == _pendingUrl` check returns first when both are
/// null, before the branch that would clear, so the picture stayed decoded.
class CoveredBackdropGate extends StatefulWidget {
  const CoveredBackdropGate({
    super.key,
    required this.covered,
    required this.duration,
    required this.child,
  });

  final bool covered;
  final Duration duration;
  final Widget child;

  @override
  State<CoveredBackdropGate> createState() => _CoveredBackdropGateState();
}

class _CoveredBackdropGateState extends State<CoveredBackdropGate> {
  /// How many times the child has come back after being covered. Keys the
  /// fade, so each return starts it from nothing.
  int _returns = 0;

  @override
  void didUpdateWidget(CoveredBackdropGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.covered && !widget.covered) _returns++;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.covered) return const SizedBox.expand();
    if (_returns == 0 || widget.duration == Duration.zero) return widget.child;
    return TweenAnimationBuilder<double>(
      key: ValueKey<int>(_returns),
      tween: Tween<double>(begin: 0, end: 1),
      duration: widget.duration,
      builder: (_, opacity, child) => Opacity(opacity: opacity, child: child),
      child: widget.child,
    );
  }
}

class _GradientOverlay extends StatelessWidget {
  final Color color;
  final double opacity;

  const _GradientOverlay({required this.color, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              color.withValues(alpha: opacity * 0.3),
              color.withValues(alpha: opacity * 0.1),
              color.withValues(alpha: opacity * 0.8),
            ],
            stops: const [0.0, 0.4, 1.0],
          ),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _NavArrow extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _NavArrow({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          canRequestFocus: false,
          customBorder: const CircleBorder(),
          child: AnimatedOpacity(
            opacity: onTap != null ? 1.0 : 0.3,
            duration: systemReduceMotion(context)
                ? Duration.zero
                : const Duration(milliseconds: 200),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColorScheme.scrim.withValues(alpha: 0.4),
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.cardBorder,
                ),
              ),
              child: Icon(
                icon,
                color: AppColorScheme.onSurface.withValues(alpha: 0.9),
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The key on the hero's [FocusLift], so a test can find the lift without
/// reaching into the bar's private widgets.
const mediaBarHeroFocusKey = ValueKey<String>('media-bar-hero-focus');

/// The key on the Makd hero's [FocusLift].
const mediaBarMakdFocusKey = ValueKey<String>('media-bar-makd-focus');

/// The Makd hero's focus look (the owner, 2026-09-24, Q18: "Design them"). The Makd
/// words sit straight on the picture, with no card, so a remote landing on
/// the hero changed nothing on screen.
///
/// Focused, the words (details, ratings, overview) gather onto the Moonfin
/// hero's own card ground, which lifts and lights with them: the same glass
/// pane, tinted with the viewer's Media Bar Overlay Color, that the default
/// hero wears all the time. Unfocused it is the Makd look as it was: no
/// card, words on the picture. The logo stays where it is, off the card.
///
///  * The words never move: the block keeps its [pad] whether or not the
///    card shows, and the bar places it that much further out.
///  * The lift is capped at [growthRoom] a side, so the lifted card stays
///    clear of the screen's left edge and of the bar's bottom edge.
///  * Focus Outline and Focus Border Color: [FocusLift]'s ring, only when
///    wanted, in the viewer's colour.
///  * Reduce Motion: the lift lands in one frame; the card appears with the
///    light, as the light does everywhere.
///  * Reduce Transparency: the card is the near-opaque sheen with no blur,
///    on an opaque base ([mediaBarSlideInfoFallback]); Increase Contrast
///    gives it the high contrast scrim.
///
/// [enabled] false (the mobile layout) is the child alone.
@visibleForTesting
class MediaBarMakdFocusCard extends StatelessWidget {
  const MediaBarMakdFocusCard({
    super.key,
    required this.enabled,
    required this.focused,
    required this.focusExpansion,
    required this.overlayColor,
    required this.overlayOpacity,
    required this.child,
  });

  /// Room between the card's edge and the words. The bottom is the smaller
  /// so the card stays 8 inside the bar, which clips at its edge.
  static const EdgeInsets pad = EdgeInsets.fromLTRB(16, 16, 16, 12);

  /// The most the card grows past each side edge.
  static const double growthRoom = 12;

  static const double radius = 16;

  final bool enabled;
  final bool focused;
  final bool focusExpansion;
  final Color overlayColor;
  final double overlayOpacity;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    Widget? ground;
    if (focused) {
      final fallback = mediaBarSlideInfoFallback(overlayColor, overlayOpacity);
      final tier = adaptiveGlassTier();
      final blurs = tier == GlassTier.frost || tier == GlassTier.liquid;
      // The ground under a slide's words is content over artwork, not a
      // control (decision D3): a plain card on the Liquid Glass look.
      ground = contentSurface(
        context: context,
        fallbackColor: fallback,
        cornerRadius: radius,
        tint: blurs && fallback.a > 0
            ? fallback.withValues(
                alpha: fallback.a * GlassRecipe.sheenBaseOpacity,
              )
            : null,
        child: const SizedBox.expand(),
      );
    }
    return FocusLift(
      key: mediaBarMakdFocusKey,
      focused: focused,
      radius: radius,
      maxGrowth: focusExpansion ? growthRoom : 0,
      child: Stack(
        children: [
          // Behind the words, and only while focused: the tree around the
          // words is the same either way, so they keep their state.
          Positioned.fill(child: ground ?? const SizedBox.shrink()),
          Padding(padding: pad, child: child),
        ],
      ),
    );
  }
}

/// The ground under the slide's words where the glass look is off, and the
/// base the zero-blur sheen is built from: the viewer's Media Bar Overlay
/// Color at the card's share of the viewer's Overlay Opacity. The Glass theme
/// has always drawn this card as untinted glass and keeps it.
///
/// Reduce Transparency makes it opaque and Increase Contrast raises it to at
/// least 90%, so the flat tier obeys both settings the way `glassPane` makes
/// the glass tiers obey them. It used to be a raw blur at the overlay opacity,
/// which Reduce Transparency only unblurred and never made opaque.
@visibleForTesting
Color mediaBarSlideInfoFallback(Color overlayColor, double overlayOpacity) {
  final alpha = ((kIsWeb ? 1.0 : 0.75) * overlayOpacity).clamp(0.0, 1.0);
  final base = AppColorScheme.isGlass
      ? Colors.transparent
      : overlayColor.withValues(alpha: alpha);
  if (GlassSettings.reduceTransparency) {
    return base.a == 0
        ? AppColorScheme.surface.withValues(alpha: 1)
        : base.withValues(alpha: 1);
  }
  if (GlassSettings.highContrast && base.a < 0.9) {
    return base.a == 0
        ? AppColorScheme.surface.withValues(alpha: 0.9)
        : base.withValues(alpha: 0.9);
  }
  return base;
}

/// The words over the Moonfin-style hero: metadata, ratings and overview on a
/// glass card. Public so it can be pumped on its own; only the bar builds it.
@visibleForTesting
class MediaBarSlideInfo extends StatelessWidget {
  final MediaBarSlideItem item;
  final Map<String, double> ratings;
  final bool enableAdditionalRatings;
  final String enabledRatings;
  final bool showLabels;
  final bool showBadges;
  final bool compact;
  final Color overlayColor;
  final double overlayOpacity;
  final double leftInset;
  final double rightInset;

  /// The bar holds focus from a remote or a keyboard. The card lifts and
  /// lights, with the ring only when [FocusTheme.showOutline] wants one.
  final bool focused;

  /// The viewer's Card Focus Expansion: off keeps the card at its own size
  /// while it lights.
  final bool focusExpansion;

  /// What the lifted card keeps clear of the screen's edge on each side, so
  /// its corners and its ring stay whole. The Makd card keeps the same
  /// ([MediaBarMakdFocusCard.growthRoom]).
  static const double edgeRoom = 12;

  const MediaBarSlideInfo({
    super.key,
    required this.item,
    required this.ratings,
    required this.enableAdditionalRatings,
    required this.enabledRatings,
    this.showLabels = true,
    this.showBadges = true,
    this.compact = false,
    required this.overlayColor,
    required this.overlayOpacity,
    this.leftInset = 1.0,
    this.rightInset = 8.0,
    this.focused = false,
    this.focusExpansion = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = PlatformDetection.useMobileUi;
    // glassPane rounds with a raw radius, so the Pixel theme's square corners
    // are asked for here.
    final radius = AppColorScheme.isPixel ? 0.0 : 16.0;
    final overviewStyle =
        (isMobile ? theme.textTheme.bodySmall : theme.textTheme.bodyMedium)
            ?.copyWith(
              color: AppColorScheme.onSurface.withValues(alpha: 0.9),
              shadows: _textShadows,
            );
    final overviewLines = isMobile ? 2 : 3;
    // The overview's box was its font size times 1.4 per line, which ignores
    // the viewer's text size and, at the Apple TV floor of 16, is already a
    // pixel short of three of the theme's own lines, so the last line lost
    // its descenders. It keeps that figure as a floor and grows to what the
    // lines measure at the live text size.
    final overviewFloor =
        (overviewStyle?.fontSize ?? 14) * 1.4 * overviewLines;
    final overviewMeasured = _linesHeight(context, overviewStyle, overviewLines);
    final overviewHeight = overviewMeasured > overviewFloor
        ? overviewMeasured
        : overviewFloor;

    final infoCard = Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: compact ? 6 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _MetadataRow(item: item),
          if (!compact &&
              (ratings.isNotEmpty ||
                  item.communityRating != null ||
                  item.criticRating != null)) ...[
            const SizedBox(height: 6),
            RatingsRow(
              ratings: ratings,
              communityRating: item.communityRating,
              criticRating: item.criticRating,
              enableAdditionalRatings: enableAdditionalRatings,
              enabledRatings: enabledRatings,
              showLabels: showLabels,
              showBadges: showBadges,
            ),
          ],
          if (!compact) ...[
            const SizedBox(height: 8),
            SizedBox(
              height: overviewHeight,
              child: Text(
                cleanOverview(item.overview),
                style: overviewStyle,
                maxLines: overviewLines,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );

    // The card is glass on every theme wherever the glass look is on (Apple
    // TV under every theme): frost at Glass Quality full, the near-opaque
    // sheen under Reduce Transparency, the high contrast scrim under Increase
    // Contrast. It was glass under the Glass theme only and a raw blur at the
    // viewer's overlay opacity everywhere else. The viewer's overlay colour
    // still tints it. With a trailer playing the words sit straight on the
    // picture, as they always have.
    Widget card = infoCard;
    if (!compact) {
      final fallback = mediaBarSlideInfoFallback(overlayColor, overlayOpacity);
      final tier = adaptiveGlassTier();
      final blurs = tier == GlassTier.frost || tier == GlassTier.liquid;
      card = adaptiveGlass(
        context: context,
        fallbackColor: fallback,
        cornerRadius: radius,
        tint: blurs && fallback.a > 0
            ? fallback.withValues(
                alpha: fallback.a * GlassRecipe.sheenBaseOpacity,
              )
            : null,
        child: infoCard,
      );
      if (tier == GlassTier.solid) {
        // The flat card keeps the theme's card edge it always had.
        card = DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: AppRadius.circular(radius),
            border: Border.fromBorderSide(
              ThemeRegistry.active.borders.cardBorder,
            ),
          ),
          child: card,
        );
      }
    }

    // A focused hero lifts and lights like every other focused thing. The
    // card is as wide as the screen less its insets, so it lifts only as far
    // as the narrower inset allows, less [edgeRoom]: lifted right up to the
    // screen's edge, the card's rounded corners and its ring were cut off
    // there (Apple TV simulator, 2026-11-09), which read as a mistake rather
    // than as a lift. A lifted thing on tvOS never touches the edge.
    final inset = leftInset < rightInset ? leftInset : rightInset;
    final growth = inset > edgeRoom ? inset - edgeRoom : 0.0;
    return Padding(
      padding: EdgeInsets.only(
        left: leftInset,
        right: rightInset,
        bottom: isMobile ? 24 : 36,
      ),
      child: FocusLift(
        key: mediaBarHeroFocusKey,
        focused: focused,
        radius: radius,
        maxGrowth: focusExpansion ? growth : 0,
        child: card,
      ),
    );
  }
}

/// The height [lines] lines of [style] take at the live text size.
double _linesHeight(BuildContext context, TextStyle? style, int lines) {
  final painter = TextPainter(
    text: TextSpan(text: List.filled(lines, 'Hg').join('\n'), style: style),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: lines,
  )..layout();
  final height = painter.height;
  painter.dispose();
  return height;
}

class _MetadataRow extends StatelessWidget {
  final MediaBarSlideItem item;

  const _MetadataRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final parts = <Widget>[];

    if (item.year != null) {
      parts.add(_infoText(theme, item.year.toString()));
    }

    if (item.officialRating != null) {
      parts.add(_ratingBadge(theme, item.officialRating!));
    }

    if (item.itemType != 'Series' && item.runtime != null) {
      final h = item.runtime!.inHours;
      final m = item.runtime!.inMinutes.remainder(60);
      parts.add(_infoText(theme, h > 0 ? '${h}h ${m}m' : '${m}m'));
    }

    if (item.genres.isNotEmpty) {
      parts.add(_infoText(theme, item.genres.join(' \u2022 ')));
    }

    if (parts.isEmpty) return const SizedBox.shrink();

    final separated = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      separated.add(parts[i]);
      if (i < parts.length - 1) {
        separated.add(
          Text(
            ' \u2022 ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColorScheme.onSurface.withValues(alpha: 0.5),
              shadows: _textShadows,
            ),
          ),
        );
      }
    }

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 2,
      runSpacing: 4,
      children: separated,
    );
  }

  Widget _infoText(ThemeData theme, String value) {
    return Text(
      value,
      style: theme.textTheme.bodySmall?.copyWith(
        color: AppColorScheme.onSurface.withValues(alpha: 0.9),
        fontWeight: FontWeight.w600,
        shadows: _textShadows,
      ),
    );
  }

  Widget _ratingBadge(ThemeData theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.chipBorder.copyWith(
            color: ThemeRegistry.active.borders.chipBorder.color,
          ),
        ),
        borderRadius: AppRadius.circular(3),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface.withValues(alpha: 0.9),
          shadows: _textShadows,
        ),
      ),
    );
  }
}

class _IndicatorDots extends StatelessWidget {
  final int count;
  final int current;
  final Color overlayColor;
  final double overlayOpacity;

  const _IndicatorDots({
    required this.count,
    required this.current,
    required this.overlayColor,
    required this.overlayOpacity,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: overlayColor.withValues(alpha: overlayOpacity * 0.6),
          borderRadius: AppRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(count, (i) {
            final isActive = i == current;
            return AnimatedContainer(
              duration: systemReduceMotion(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 10 : 8,
              height: isActive ? 10 : 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive
                    ? AppColorScheme.onSurface
                    : AppColorScheme.onSurface.withValues(alpha: 0.5),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _MakdDots extends StatelessWidget {
  final int count;
  final int current;

  const _MakdDots({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final isActive = i == current;
        return AnimatedContainer(
          duration: systemReduceMotion(context)
              ? Duration.zero
              : const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: isActive ? 9 : 7,
          height: isActive ? 9 : 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive
                ? AppColorScheme.onSurface
                : AppColorScheme.onSurface.withValues(alpha: 0.45),
          ),
        );
      }),
    );
  }
}

class _MakdContent extends StatelessWidget {
  final MediaBarSlideItem item;
  final Map<String, double> ratings;
  final bool enableAdditionalRatings;
  final String enabledRatings;
  final bool showLabels;
  final bool showBadges;
  final bool isMobile;
  final VoidCallback onPlay;
  final VoidCallback onInfo;

  const _MakdContent({
    super.key,
    required this.item,
    required this.ratings,
    required this.enableAdditionalRatings,
    required this.enabledRatings,
    required this.showLabels,
    required this.showBadges,
    required this.isMobile,
    required this.onPlay,
    required this.onInfo,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final crossAxis = isMobile
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    return Column(
      crossAxisAlignment: crossAxis,
      mainAxisSize: MainAxisSize.min,
      children: [
        _MetadataRow(item: item),
        if (ratings.isNotEmpty ||
            item.communityRating != null ||
            item.criticRating != null) ...[
          const SizedBox(height: 6),
          RatingsRow(
            ratings: ratings,
            communityRating: item.communityRating,
            criticRating: item.criticRating,
            enableAdditionalRatings: enableAdditionalRatings,
            enabledRatings: enabledRatings,
            showLabels: showLabels,
            showBadges: showBadges,
          ),
        ],
        if (!isMobile && (item.overview?.isNotEmpty ?? false)) ...[
          const SizedBox(height: 10),
          Text(
            cleanOverview(item.overview),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColorScheme.onSurface.withValues(alpha: 0.88),
              height: 1.38,
              shadows: _textShadows,
            ),
          ),
        ],
        const SizedBox(height: 14),
        if (!PlatformDetection.isTV)
          _MakdActionButtons(
            onPlay: onPlay,
            onInfo: onInfo,
            isMobile: isMobile,
          ),
      ],
    );
  }
}

class _MakdActionButtons extends StatelessWidget {
  final VoidCallback onPlay;
  final VoidCallback onInfo;
  final bool isMobile;

  const _MakdActionButtons({
    required this.onPlay,
    required this.onInfo,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onPlay,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 14 : 18,
              vertical: isMobile ? 7 : 10,
            ),
            decoration: BoxDecoration(
              color: AppColorScheme.buttonFocused,
              borderRadius: AppRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.play_arrow_rounded,
                  color: AppColorScheme.onButtonFocused,
                  size: isMobile ? 20 : 24,
                ),
                const SizedBox(width: 4),
                Text(
                  l10n.play,
                  style: TextStyle(
                    color: AppColorScheme.onButtonFocused,
                    fontWeight: FontWeight.w700,
                    fontSize: isMobile ? 14 : 17,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: onInfo,
          child: Container(
            width: isMobile ? 36 : 46,
            height: isMobile ? 36 : 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColorScheme.onSurface.withValues(alpha: 0.18),
              border: Border.all(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                width: 1.5,
              ),
            ),
            child: Icon(
              Icons.info_outline_rounded,
              color: AppColorScheme.onSurface,
              size: isMobile ? 18 : 22,
            ),
          ),
        ),
      ],
    );
  }
}

/// Theater-style loading treatment shown when Play is pressed in the Bookshelf
/// MediaBar style.
class _TheaterLoadingOverlay extends StatelessWidget {
  const _TheaterLoadingOverlay();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: AppColorScheme.scrim.withValues(alpha: 0.86),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 44,
              height: 44,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColorScheme.accent,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'BUFFERING',
              style: theme.textTheme.titleLarge?.copyWith(
                color: AppColorScheme.onSurface,
                fontWeight: FontWeight.w900,
                letterSpacing: 4.0,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'OPTIMIZING FOR YOU',
              style: theme.textTheme.labelMedium?.copyWith(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontWeight: FontWeight.w600,
                letterSpacing: 3.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
