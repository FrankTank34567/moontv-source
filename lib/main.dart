import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:media_kit/media_kit.dart';
import 'package:moonfin_design/moonfin_design.dart'
    show GlassLens, LiquidGlassWidgets;
import 'package:path_provider/path_provider.dart';
import 'package:path_provider_tvos/path_provider_tvos.dart';
import 'package:playback_core/playback_core.dart';
import 'package:screen_retriever/screen_retriever.dart';
import 'package:server_core/server_core.dart' show DeviceInfo;
import 'package:window_manager/window_manager.dart';

import 'app.dart';
import 'data/models/aggregated_item.dart';
import 'background/watch_next_background.dart' as watch_next_bg;
import 'data/services/carplay/carplay_video_browse.dart' show CarPlayServer;
import 'data/services/carplay_service.dart';
import 'data/services/app_tunnel_service.dart';
import 'data/services/plugin_sync_service.dart' show PluginSyncService;
import 'data/services/cast/airplay_command_bridge.dart';
import 'data/services/cast/cast_service.dart';
import 'data/services/background_download_coordinator.dart';
import 'data/services/download_notification_service.dart';
import 'data/services/seerr_notification_service.dart';
import 'data/services/media_server_client_factory.dart';
import 'data/services/crash_report_service.dart';
import 'data/services/log_service.dart';
import 'data/services/storage_path_service.dart';
import 'data/services/topshelf_service.dart';
import 'data/services/background_refresh_live.dart';
import 'data/services/recording_badge_live.dart';
import 'util/debug_remote_server.dart';
import 'util/scroll_sensitivity_binding.dart';
import 'util/webview_environment.dart';
import 'data/services/theme_store_service.dart';
import 'di/injection.dart';
import 'playback/apple_display_capability.dart';
import 'playback/appletv_audio_now_playing_feeder.dart';
import 'playback/appletv_backend.dart';
import 'playback/audio_capability_probe.dart';
import 'playback/audio_handler.dart';
import 'playback/codec_caps_repair.dart';
import 'playback/device_capability_cache.dart';
import 'playback/headless_session_bootstrap.dart';
import 'playback/media_browse_service.dart';
import 'playback/mpris_service.dart';
import 'playback/playback_background_stop.dart';
import 'playback/playback_lifecycle_handler.dart';
import 'platform/web_runtime_config.dart';
import 'preference/preference_constants.dart';
import 'preference/user_preferences.dart';
import 'util/fullscreen_helper.dart';
import 'util/window_geometry.dart';
import 'util/http_overrides_stub.dart'
    if (dart.library.io) 'util/http_overrides_io.dart';
import 'util/game_core_licenses.dart';
import 'util/glass_probe.dart';
import 'util/native_licenses.dart';
import 'util/device_performance.dart';
import 'ui/screens/livetv/overlay/live_sound_cues.dart';
import 'ui/theme/app_theme_controller.dart';
import 'ui/widgets/cold_start/cold_open_playback.dart';
import 'ui/widgets/cold_start/cold_start_gate.dart';
import 'ui/widgets/cold_start/cold_start_loading_screen.dart';
import 'ui/widgets/failed_build_widget.dart';
import 'util/platform_detection.dart';
import 'util/mtv_probe.dart';
import 'util/memory_pressure.dart';
import 'ui/widgets/mediabar/hero_decode_width.dart';
import 'util/tv_image_cache_stub.dart'
    if (dart.library.io) 'util/tv_image_cache_io.dart';
import 'data/services/log_persistence_setup_stub.dart'
    if (dart.library.io) 'data/services/log_persistence_setup_io.dart';

DateTime? _lastIosRouteResync;

/// iOS-only audio route handling: observe output route changes to (a) pause when
/// the current output device disappears (AirPods removed, cable unplugged) and
/// (b) re-sync A/V when the output switches mid-playback (a new device connects,
/// or AirPlay/HomePod is selected), which otherwise leaves the player writing
/// to a stale clock and drifts audio out of sync.
void _attachIosAudioRouteHandling() {
  final session = AVAudioSession();
  session.routeChangeStream.listen((change) async {
    final manager = GetIt.instance<PlaybackManager>();
    switch (change.reason) {
      case AVAudioSessionRouteChangeReason.oldDeviceUnavailable:
        manager.pause();
        break;
      case AVAudioSessionRouteChangeReason.newDeviceAvailable:
      case AVAudioSessionRouteChangeReason.override:
        if (!manager.state.isPlaying) return;
        final now = DateTime.now();
        final last = _lastIosRouteResync;
        if (last != null &&
            now.difference(last) < const Duration(milliseconds: 500)) {
          return;
        }
        _lastIosRouteResync = now;
        // A same-position seek re-primes the player's audio/video clock without
        // an audible pause, realigning A/V after the output switch.
        await manager.seekTo(manager.state.position);
        break;
      default:
        break;
    }
  });
}

/// What this device can afford. Its callers size themselves before dependency
/// injection runs, so it works off [_startupPerformanceMode] rather than off
/// UserPreferences.
DevicePerformanceTier _resolvedTier() => resolveDevicePerformanceTierFor(
  _startupPerformanceMode,
  PlatformDetection.deviceMemory,
);

// The entry counts are generous on purpose: a library grid shows dozens of
// posters at once, so a small count evicts them after about two screenfuls and
// scrolling back re-decodes everything. maximumSizeBytes is what really bounds
// memory here.
void _configureImageCache() {
  final imageCache = PaintingBinding.instance.imageCache;
  final tier = _resolvedTier();
  void apply(int entries, int bytes) {
    imageCache.maximumSize = entries;
    imageCache.maximumSizeBytes = imageCacheBytesFor(tier, bytes);
  }

  if (PlatformDetection.isWeb) {
    apply(400, 96 << 20);
    return;
  }
  // Room for two home banner pictures at this display's own width (audit
  // P-1, imageCacheBytesForHero): about 138 MB on a 4K television, the
  // standard budget everywhere it already fits.
  //
  // KEPT AT THAT on Apple TV after the box-wide memory work of 2026-10-24.
  // A smaller limit would make the two heroes (66 MB at 3840 wide) evict the
  // posters, which is exactly the re-decode on every scroll audit P-1 fixed.
  // What the cache holds that nothing shows is instead given back at the
  // moments that matter: before the guide opens and before a film starts
  // (MemoryPressure.prepareForTransient trims the unused entries always,
  // and sheds when the box is short), and under a warning as before.
  int heroWidth({required bool appleTv, required bool mobile}) {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    if (views.isEmpty) return kMediaBarHeroMinDecodeWidth;
    final size = views.first.physicalSize;
    final longest = size.width > size.height ? size.width : size.height;
    return mediaBarHeroDecodeWidth(
      screenWidth: longest,
      devicePixelRatio: 1,
      appleTv: appleTv,
      mobile: mobile,
      constrained: false,
    );
  }

  if (PlatformDetection.isMobile) {
    apply(
      400,
      imageCacheBytesForHero(
        120 << 20,
        heroWidth(appleTv: false, mobile: PlatformDetection.isIOS),
      ),
    );
    return;
  }

  if (PlatformDetection.isTV) {
    apply(
      500,
      imageCacheBytesForHero(
        96 << 20,
        heroWidth(appleTv: PlatformDetection.isAppleTV, mobile: false),
      ),
    );
    return;
  }

  apply(600, 256 << 20);
}

Timer? _crashFlushDebounce;

/// Routes uncaught Dart errors into the diagnostic buffer and the pending
/// crash store. Both handlers keep the console output they replace in debug
/// and profile builds only.
///
/// Release writes nothing to the console (audit AP-10, 2026-09-24).
/// `debugPrint` is not compiled out of release, and on the Apple TV the
/// console is the device log, so an error's text (a request path, an item id,
/// the server's host) landed in os_log. Flutter's own presentError does the
/// same in release: its first report of a run is the exception and up to 100
/// stack frames through debugPrintStack. The diagnostic log below redacts and
/// keeps the error either way.
void _installCrashHandlers() {
  FlutterError.onError = (details) {
    if (mtvProbes) FlutterError.presentError(details);
    // TEMP PROBE 2026-09-12: presentError's multi-line dump does not survive
    // os_log, so the tvOS simulator showed ErrorWidgets on screen with nothing
    // in `log show` to identify them. One line per frame does survive.
    // ignore: avoid_print
    mtvProbe('MTV-ERR ${details.exception}');
    for (final f in (details.stack?.toString().split('\n') ?? const <String>[])
        .take(12)) {
      // ignore: avoid_print
      mtvProbe('MTV-ERR   $f');
    }
    _captureCrash(details.exception, details.stack, library: details.library);
  };
  WidgetsBinding.instance.platformDispatcher.onError = (error, stack) {
    // Returning true marks the error handled, which drops the engine's print.
    if (mtvProbes) debugPrint('Uncaught: $error\n$stack');
    _captureCrash(error, stack);
    return true;
  };
}

void _captureCrash(Object error, StackTrace? stack, {String? library}) {
  try {
    final recorded = captureUncaughtError(
      error,
      stack,
      library: library,
      logs: GetIt.instance<LogService>(),
      crashes: GetIt.instance<CrashReportService>(),
    );
    if (!recorded) return;

    // Debounced so a burst of errors settles before the upload, and so a
    // crash during startup waits for the session rather than racing it.
    _crashFlushDebounce?.cancel();
    _crashFlushDebounce = Timer(const Duration(seconds: 5), () {
      unawaited(GetIt.instance<CrashReportService>().flushPending());
    });
  } catch (_) {
    // The crash handler must never become a second crash.
  }
}

Future<void> _restoreWindowGeometry() async {
  final prefs = GetIt.instance<UserPreferences>();
  final w = prefs.get(UserPreferences.windowWidth);
  final h = prefs.get(UserPreferences.windowHeight);
  final x = prefs.get(UserPreferences.windowX);
  final y = prefs.get(UserPreferences.windowY);
  final startFullscreen = prefs.get(UserPreferences.windowFullscreen);
  final startMaximized =
      prefs.get(UserPreferences.windowMaximized) && !startFullscreen;

  const minW = 800.0;
  const minH = 500.0;
  final hasSavedGeometry = w >= minW && h >= minH;
  final bounds = hasSavedGeometry
      ? fitBoundsToWorkAreas(Rect.fromLTWH(x, y, w, h), await _workAreas())
      : null;

  final options = WindowOptions(
    size: bounds?.size ?? const Size(1280, 720),
    minimumSize: const Size(minW, minH),
    center: !hasSavedGeometry && !startMaximized,
    skipTaskbar: false,
  );

  await windowManager.waitUntilReadyToShow(options, () async {
    if (bounds != null) {
      await windowManager.setPosition(bounds.topLeft);
    }
    // Before show, so platforms that apply it right away never draw the
    // windowed size first.
    if (startMaximized) {
      await windowManager.maximize();
    }
    await windowManager.show();
    await windowManager.focus();
  });

  // Fullscreen resizes the window, and doing that before the engine has drawn
  // leaves it laid out at the old size with the rest of the window black. The
  // timer this replaces was standing in for the first frame, which is a race
  // on a cold start.
  if (startFullscreen) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(FullscreenHelper.setFullscreen(true));
    });
  }
}

/// Usable areas of the attached displays, or an empty list when they cannot be
/// read, which leaves saved bounds alone rather than guessing at a screen.
Future<List<Rect>> _workAreas() async {
  try {
    return [
      for (final display in await screenRetriever.getAllDisplays())
        (display.visiblePosition ?? Offset.zero) &
            (display.visibleSize ?? display.size),
    ];
  } catch (_) {
    return const [];
  }
}

/// Applies the stored layout override before anything reads the platform
/// flags. Reads its own store instance because dependency injection has not
/// happened yet this early in startup.
Future<void> _applyInterfaceLayoutOverride() async {
  try {
    final store = PreferenceStore();
    await store.init();
    PlatformDetection.setInterfaceLayout(
      store.get(UserPreferences.interfaceLayout),
    );
  } catch (_) {}
}

/// The user's performance choice, read the same way and for the same reason:
/// the tier is needed long before sign-in makes a per-user key readable, which
/// is also why this preference is never stored per server and user.
DevicePerformanceMode _startupPerformanceMode = DevicePerformanceMode.auto;

Future<void> _readPerformanceModeOverride() async {
  try {
    final store = PreferenceStore();
    await store.init();
    _startupPerformanceMode = store.get(UserPreferences.performanceMode);
  } catch (_) {}
}

/// Resolves whether this Android device is a TV, which decides the leanback UI
/// and the default playback engine.
Future<void> _detectAndSetTvMode() async {
  if (const bool.fromEnvironment('MOONFIN_FORCE_TV')) {
    PlatformDetection.setTvMode(true);
    return;
  }
  if (!PlatformDetection.isAndroid) return;
  const channel = MethodChannel('org.moonfin.androidtv/platform');
  const attempts = 3;
  for (var attempt = 0; attempt < attempts; attempt++) {
    try {
      final isTV = await channel.invokeMethod<bool>('isTvDevice');
      if (isTV != null) {
        PlatformDetection.setTvMode(isTV);
        return;
      }
    } catch (_) {}
    if (attempt < attempts - 1) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }
  debugPrint(
    'TV detection failed after $attempts attempts, continuing as a non-TV device',
  );
}

/// Seeds the capability state from the last launch's good probe results.
///
/// On a cold boot the app can start before HDMI has finished negotiating, and
/// every probe then reports a device that can do nothing. Starting from the
/// persisted last-good answers means even the first playback of such a launch
/// gets a profile that matches the hardware. A probe that later succeeds
/// overwrites the seed in either direction.
Future<void> _seedCapabilitiesFromCache() async {
  final audio = await DeviceCapabilityCache.readMap(
    DeviceCapabilityCache.audioKey,
  );
  if (audio != null) {
    PlatformDetection.setAudioCapabilities(audio);
  }
  if (PlatformDetection.isAndroid) {
    // Read without the build key the probe path checks. Only a firmware
    // update can make this stale and the probe a moment later corrects it,
    // where a launch whose probe cant answer would otherwise run on the
    // H264 floor.
    final codecs = await DeviceCapabilityCache.readMap(
      DeviceCapabilityCache.codecKey,
    );
    if (codecs != null) {
      PlatformDetection.setMediaCodecCapabilities(codecs);
    }
  }
  if (PlatformDetection.isAndroid) {
    final memory = await DeviceCapabilityCache.readMap(
      DeviceCapabilityCache.deviceMemoryKey,
    );
    if (memory != null) {
      PlatformDetection.setDeviceMemory(memory);
    }
  }
  if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
    final hdrTypes = await DeviceCapabilityCache.readStringList(
      DeviceCapabilityCache.displayHdrKey,
    );
    if (hdrTypes != null && hdrTypes.isNotEmpty) {
      PlatformDetection.setDisplayHdrTypes(hdrTypes);
    }
  }
}

/// Runs [attempt] with a doubling delay, first wait two seconds, and stops as
/// soon as one attempt reports done. An attempt that throws counts the same
/// as one that came up short, since a failed probe says nothing about the
/// next one.
Future<bool> _retryOffLaunchPath(Future<bool> Function() attempt) async {
  var delay = const Duration(seconds: 2);
  for (var i = 0; i < 4; i++) {
    await Future<void>.delayed(delay);
    delay *= 2;
    try {
      if (await attempt()) return true;
    } catch (_) {}
  }
  return false;
}

/// One display probe: applies and persists a non-empty answer. Returns false
/// on an empty one and throws when the channel does.
Future<bool> _probeDisplayHdrOnce() async {
  const channel = MethodChannel('org.moonfin.androidtv/platform');
  final hdrTypes = await channel.invokeMethod<List<dynamic>>('displayHdrTypes');
  final types = (hdrTypes ?? const [])
      .map((value) => value.toString())
      .toList(growable: false);
  if (types.isEmpty) return false;
  PlatformDetection.setDisplayHdrTypes(types);
  unawaited(
    DeviceCapabilityCache.writeStringList(
      DeviceCapabilityCache.displayHdrKey,
      types,
    ),
  );
  return true;
}

/// How much RAM this device has. Fixed for the life of the device, so one
/// attempt with a deadline and no retry, and a cached answer stands in when the
/// channel cant reach the platform side. Its own try/catch matters: this runs
/// inside a Future.wait, which gives up on every sibling the moment one throws.
Future<void> _detectAndSetDeviceMemory() async {
  if (!PlatformDetection.isAndroid) return;
  try {
    const channel = MethodChannel('org.moonfin.androidtv/platform');
    final raw = await channel
        .invokeMethod<Map<dynamic, dynamic>>('deviceMemory')
        .timeout(const Duration(seconds: 2));
    if (raw == null) return;
    final memory = raw.map((key, value) => MapEntry(key.toString(), value));
    PlatformDetection.setDeviceMemory(memory);
    // The facts go in, never the verdict, so moving the threshold later
    // re-decides an old device instead of reading back a stale answer.
    unawaited(
      DeviceCapabilityCache.writeMap(
        DeviceCapabilityCache.deviceMemoryKey,
        memory,
      ),
    );
  } catch (_) {}
}

Future<void> _detectAndSetDisplayCapabilities() async {
  if (!(PlatformDetection.isAndroid && PlatformDetection.isTV)) return;
  try {
    if (await _probeDisplayHdrOnce()) return;
  } catch (_) {}
  // An empty list from a TV is a probe that ran before the display was up,
  // not an SDR panel, so the cached seed stays in place while the retries
  // run. Only a whole run of empty answers is believed.
  unawaited(_retryDisplayHdrOffLaunchPath());
}

/// When every retry still reports nothing, that emptiness is accepted as a
/// genuinely SDR display and the cache is cleared, which is how a box moved
/// to an SDR TV stops advertising HDR. A run where the channel only ever
/// threw proves nothing about the panel, so the seed stays.
Future<void> _retryDisplayHdrOffLaunchPath() async {
  var answered = false;
  final found = await _retryOffLaunchPath(() async {
    if (await _probeDisplayHdrOnce()) return true;
    answered = true;
    return false;
  });
  if (found || !answered) return;
  PlatformDetection.setDisplayHdrTypes(const []);
  await DeviceCapabilityCache.remove(DeviceCapabilityCache.displayHdrKey);
}

Future<Map<String, dynamic>?> _queryCodecCaps(MethodChannel channel) async {
  final raw = await channel.invokeMethod<Map<dynamic, dynamic>>(
    'mediaCodecCapabilities',
    <String, dynamic>{
      'includeSoftwareDecoders': !PlatformDetection.isTV,
    },
  );
  return raw?.map((key, value) => MapEntry(key.toString(), value));
}

/// Re-probes in the background when the startup probe threw or came back
/// looking wrong. The native query enumerates codecs on the platform main
/// thread, so the retries must never extend the launch path. The device
/// profile is built per playback, so a corrected result applied here still
/// fixes the next playback without a restart.
///
/// Backs off between attempts, since enumeration loses the race when the
/// device is busiest right after boot. Every sound result is applied as it
/// arrives, and the retries only stop early once one carries HEVC, since a
/// result without it is either a partial enumeration worth another look or a
/// device that really lacks the decoder and loses nothing to the re-probes.
Future<void> _retryCodecCapsOffLaunchPath(MethodChannel channel) =>
    _retryOffLaunchPath(() => _applyCodecProbe(channel));

/// One probe: applies a sound answer and persists a complete one. Returns
/// true once the answer carries HEVC and throws when the channel does.
Future<bool> _applyCodecProbe(MethodChannel channel) async {
  final caps = await _queryCodecCaps(channel);
  if (caps == null || codecCapsLookDegenerate(caps)) return false;
  PlatformDetection.setMediaCodecCapabilities(caps);
  if (codecCapsLookIncomplete(caps)) return false;
  await _cacheCodecCaps(channel, caps);
  return true;
}

/// The OS build fingerprint, which is the key the codec cache is valid under.
/// Codec support only changes with a firmware update, and a firmware update
/// always changes the fingerprint.
Future<String?> _androidBuildFingerprint(MethodChannel channel) async {
  try {
    return await channel.invokeMethod<String>('buildFingerprint');
  } catch (_) {
    return null;
  }
}

Future<void> _cacheCodecCaps(
  MethodChannel channel,
  Map<String, dynamic> caps,
) async {
  final build = await _androidBuildFingerprint(channel);
  if (build == null) return;
  await DeviceCapabilityCache.writeMap(
    DeviceCapabilityCache.codecKey,
    caps,
    build: build,
  );
}

Future<void> _detectAndSetCodecCapabilities() async {
  if (!PlatformDetection.isAndroid) return;
  const channel = MethodChannel('org.moonfin.androidtv/platform');

  // What a chip decodes only changes with its firmware, so a sound result
  // saved under this build is the answer and the enumeration, the slowest
  // probe of the launch, is skipped entirely.
  final build = await _androidBuildFingerprint(channel);
  if (build != null) {
    final cached = await DeviceCapabilityCache.readMap(
      DeviceCapabilityCache.codecKey,
      build: build,
    );
    if (cached != null) {
      PlatformDetection.setMediaCodecCapabilities(cached);
      return;
    }
  }

  try {
    final codecCaps = await _queryCodecCaps(channel);
    if (codecCaps != null) {
      // A degenerate cold-start result would otherwise poison the device
      // profile until app restart, leaving playback broken rather than just
      // inefficient.
      final degenerate = codecCapsLookDegenerate(codecCaps);
      PlatformDetection.setMediaCodecCapabilities(
        degenerate ? withAvcFloor(codecCaps) : codecCaps,
      );
      // A result that cleared the AVC check can still be a partial
      // enumeration, seen in the field as a box whose HEVC decoder vanished
      // for one launch and every HEVC library transcoding until a restart.
      if (degenerate || codecCapsLookIncomplete(codecCaps)) {
        unawaited(_retryCodecCapsOffLaunchPath(channel));
      } else {
        unawaited(_cacheCodecCaps(channel, codecCaps));
      }
      return;
    }

    final legacyDvCaps = await channel.invokeMethod<Map<dynamic, dynamic>>(
      'dolbyVisionCodecCapabilities',
    );
    PlatformDetection.setDolbyVisionCodecCapabilities(
      legacyDvCaps?.map(
        (key, value) => MapEntry(key.toString(), value == true),
      ),
    );
  } catch (_) {
    // A probe that never answered, like a channel hit before the plugin
    // registered, leaves every codec flag false and the profile claiming the
    // device decodes nothing. The floor only lands when the seed left nothing
    // to keep, and the retries are the same recovery a degenerate answer gets.
    PlatformDetection.setMediaCodecCapabilities(
      codecCapsWithoutAProbe(PlatformDetection.mediaCodecCapabilitiesSnapshot),
    );
    unawaited(_retryCodecCapsOffLaunchPath(channel));
  }
}

/// The Apple video capabilities at launch, and from then on whenever they may
/// have changed: the app coming to the front, the box's screen or output
/// mode changing, and every film start (lib/playback/apple_display_capability
/// .dart). HDR and Dolby Vision used to be asked once, here, and a launch
/// with no screen kept "no HDR" for the life of the process.
Future<void> _detectAndSetAppleVideoCapabilities() async {
  await AppleDisplayCapability.refresh(reason: 'launch');
  AppleDisplayCapability.install();
}

Future<void> _detectAndApplyAudioCapabilities(UserPreferences prefs) async {
  if (!AudioCapabilityProbe.isSupported) return;
  try {
    // Probe with a retry window sized against an HDMI handshake, then publish
    // so getDeviceProfile() picks it up.
    final profile = await AudioCapabilityProbe.queryWithRetry();
    AudioCapabilityProbe.apply(profile);

    // A launch that still has no real answer keeps trying with a longer
    // backoff, since a box powered on with the app can take a while to bring
    // its audio outputs up.
    if (profile == null || AudioCapabilityProbe.looksEmpty(profile)) {
      unawaited(_retryAudioCapsOffLaunchPath());
    }

    // Installs migrated into manual mode carry only the toggles they had set
    // by hand, so fill the rest from the probe and every switch has a real
    // value.
    if (profile != null &&
        prefs.get(UserPreferences.audioPassthroughMode) ==
            AudioPassthroughMode.manual) {
      await prefs.seedAbsentPassthroughToggles();
    }

    // Re-probe whenever the audio route changes (e.g. the AVR is powered on
    // after launch) so detection self-heals without an app restart.
    AudioCapabilityProbe.listenForRouteChanges();
  } catch (_) {}
}

Future<void> _retryAudioCapsOffLaunchPath() =>
    _retryOffLaunchPath(() async {
      final profile = await AudioCapabilityProbe.query();
      if (profile == null || AudioCapabilityProbe.looksEmpty(profile)) {
        return false;
      }
      AudioCapabilityProbe.apply(profile);
      return true;
    });

void _sweepImageCache(UserPreferences prefs, {bool throttle = false}) {
  final mb = prefs.get(UserPreferences.imageCacheLimitMb);
  unawaited(enforceImageCacheBudget(mb * 1024 * 1024, throttle: throttle));
  unawaited(enforceGameArtworkCacheBudget(throttle: throttle));
  // The byte budget above CANNOT collect orphans, and that is not a bug in
  // it: it returns early while under budget, which is exactly the state a
  // cache is in while orphans pile up. Measured on the Apple TV 2026-09-21:
  // 3,146 files and 188.6 MB with no index row at all, against a 1024 MB
  // limit that had therefore never had anything to do. Throttled to once
  // every six hours internally, so this is cheap to call from here.
  unawaited(reapOrphanedImageCacheFiles());
}

/// Memory warnings and the five-minute memory heartbeat (fixes F1 and F19 of
/// `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md`; see [MemoryPressure]). The
/// lines go to the app's own log, so they reach a diagnostic upload in any
/// build while diagnostic logging is on. They are not sent through
/// `mtvProbe` as well: in debug and profile builds its sink writes to the same
/// log, and each line would be there twice.
void _installMemoryPressure() {
  final log = GetIt.instance<LogService>();
  MemoryPressure.instance.install(
    log: (line, {required warning}) {
      if (mtvProbes) debugPrint(line);
      log.log(
        LogCategory.general,
        line,
        level: warning ? LogLevel.warning : LogLevel.debug,
      );
    },
    logEnabled: () => log.isEnabled,
    nativeBridge: PlatformDetection.isAppleTV,
  );
}

class _ImageCacheSweepObserver with WidgetsBindingObserver {
  _ImageCacheSweepObserver(this._prefs);

  final UserPreferences _prefs;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _sweepImageCache(_prefs, throttle: true);
  }
}

/// Re-probes display, decoder and audio capabilities when the app comes back
/// to the foreground, which on a TV covers being woken from standby, the
/// moment the HDMI chain has just renegotiated, and is also the first moment
/// an engine that launched without an Activity has a platform channel to ask.
/// Only answers that carry something are applied here: an empty answer
/// mid-renegotiation must not clobber a good snapshot.
class _CapabilityRefreshObserver with WidgetsBindingObserver {
  static const _throttle = Duration(seconds: 30);
  DateTime? _lastRefresh;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    final now = DateTime.now();
    final last = _lastRefresh;
    if (last != null && now.difference(last) < _throttle) return;
    _lastRefresh = now;
    unawaited(_refresh());
  }

  Future<void> _refresh() async {
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      try {
        await _probeDisplayHdrOnce();
      } catch (_) {}
    }
    // The launch retries all run inside the first half minute, which covers
    // a slow enumeration but not an engine that had no Activity to answer
    // the probe until now. A device with no HEVC decoder pays one
    // enumeration per resume for this and keeps its answer.
    if (PlatformDetection.isAndroid &&
        codecCapsLookIncomplete(
          PlatformDetection.mediaCodecCapabilitiesSnapshot,
        )) {
      try {
        await _applyCodecProbe(
          const MethodChannel('org.moonfin.androidtv/platform'),
        );
      } catch (_) {}
    }
    if (AudioCapabilityProbe.isSupported) {
      // The guard inside apply keeps a null or unenumerated answer from
      // touching the last detection.
      AudioCapabilityProbe.apply(await AudioCapabilityProbe.query());
    }
  }
}

/// Desktop is the only place a mouse wheel is the main way to scroll, so the
/// setting stays inert elsewhere.
void _bindScrollSensitivity(UserPreferences prefs) {
  if (!PlatformDetection.useDesktopUi) return;
  void apply() {
    (WidgetsBinding.instance as ScrollSensitivityBinding).multiplier =
        prefs.get(UserPreferences.desktopScrollSensitivity) / 100;
  }

  apply();
  prefs.addListener(apply);
}

class _PreferenceWriteFlushObserver with WidgetsBindingObserver {
  _PreferenceWriteFlushObserver(this._prefs);

  final UserPreferences _prefs;
  bool _flushInProgress = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      unawaited(_flushPendingWrites());
    }
  }

  Future<void> _flushPendingWrites() async {
    if (_flushInProgress) {
      return;
    }
    _flushInProgress = true;
    try {
      await _prefs.flushPendingWrites();
    } catch (_) {
    } finally {
      _flushInProgress = false;
    }
  }
}

@pragma('vm:entry-point')
Future<void> watchNextBackgroundMain() => watch_next_bg.watchNextBackgroundMain();

void main() async {
  // debugPrint is not compiled out of a release build, and 176 call sites in
  // lib (58 of the fork's own ungated) would write to os_log on the Apple TV
  // (audit 2026-10-11, Y-1). One switch, here, instead of a guard at each.
  // mtvProbe is unaffected: it has its own gate (mtv_probe.dart).
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }
  // The tunnel's per-launch token rides every in-process request to its
  // loopback address; the provider answers nothing until the token is known.
  configureHttpOverrides(
    extraHeaders: AppTunnelService.enabled ? AppTunnelService.headersFor : null,
  );
  ScrollSensitivityBinding.ensureInitialized();

  // MUST STAY FIRST, ahead of anything that can touch path_provider.
  //
  // Without it the app launches, logs a normal startup, and then shows a black
  // screen forever, which looks like a rendering or focus bug and is not one.
  //
  // Flutter generates .dart_tool/flutter_build/dart_plugin_registrant.dart with
  // one branch per platform it knows about, and tvOS is not one of them. There
  // is no tvOS branch, path_provider_tvos is not even imported there, and on
  // tvOS `Platform.isIOS` is true, so the iOS branch runs and installs
  // path_provider_foundation as the implementation. That package is iOS/macOS
  // only in a way that cannot be satisfied here: since 2.6.0 it calls Foundation
  // through package:objective_c, whose build hook begins
  //
  //     const supportedOSs = {OS.iOS, OS.macOS};
  //
  // and Dart's code_assets OS enum has no tvOS member, so the hook emits nothing
  // for appletvos/appletvsimulator. NativeAssetsManifest.json is written as
  // {"native-assets":{}}, objective_c.dylib never reaches Runner.app, and the
  // first directory lookup throws before the first frame:
  //
  //     Unhandled Exception: Couldn't resolve native function
  //     'DOBJC_initializeApi' in 'package:objective_c/objective_c.dylib'
  //
  // path_provider_tvos is the correct implementation and is already wired
  // natively (tvos/Runner/GeneratedPluginRegistrant.m imports it, and its
  // PathProviderPlugin answers the same "plugins.flutter.io/path_provider"
  // method names). Only the Dart-side registration is missing, so do it here.
  // Assigning after ensureInitialized overrides whatever the generated
  // registrant installed, because that runs before main.
  //
  // pubspec.yaml also pins path_provider_foundation to 2.5.1, the last
  // plugin-based release, as a second line of defence. Keep both: the pin stops
  // the FFI path existing at all, this line makes tvOS use the right backend.
  // Remove only once code_assets has a tvOS target OS and the generated
  // registrant emits a tvOS branch.
  if (PlatformDetection.isAppleTV) {
    PathProviderTvos.registerWith();
    // Simulator-only test remote; compiled out unless the build passes
    // --dart-define=MOONFIN_DEBUG_REMOTE=true. See debug_remote_server.dart for
    // why arrow keys cannot be delivered to the simulator any other way.
    unawaited(maybeStartDebugRemote());
  }

  // Reads the cold-start mark out of the app bundle now, so the screen has it
  // on its FIRST frame rather than a frame or two later. Started, never
  // awaited: it is a 4KB asset and everything below takes far longer, so it is
  // always resolved by the time runApp is reached, and if it somehow is not
  // then nothing here waits for it.
  unawaited(ColdStartLoadingScreen.preload());

  // And writes the cold open's clips out of the bundle to files, because the
  // native AVPlayer that plays them takes a URL and not an asset key. Started
  // and never awaited for the same reason: it is under a megabyte per cut and
  // a write, which is I/O, and the first frame must not wait on I/O. If it has not resolved by
  // the time the screen is up, the screen shows the app's own background
  // colour -- the colour the launch storyboard already has on the panel --
  // for the frames it takes, and if it never resolves at all the cold open
  // is the painted animation.
  unawaited(ColdOpenClipFile.preload());

  // Pre-warms the liquid_glass_widgets shader programs so the first glass
  // pane doesn't white-flash. Cheap no-op on tiers where the package
  // renderer is disabled, and the Impeller pipeline warm-up is deferred
  // past the first frame internally.
  await LiquidGlassWidgets.initialize();
  // The design package's own lens shader (Liquid Glass, 2026-09-26). Loads
  // only where dart:ui can run a shader as a backdrop filter (Impeller,
  // which is the whole tvOS engine) and never throws: a pane without the
  // lens is the earlier frost. The MTV-GLASS probe is a no-op in release.
  await GlassLens.warmUp();
  GlassProbe.install();

  registerGameCoreLicenses();
  // The native side: the playback engine, FFmpeg, dav1d, zimg and the rest.
  // Flutter's LicenseRegistry only knows about pub packages, so without this
  // the licences screen silently omits every binary the app ships, including
  // an LGPL engine whose licence requires the notice.
  registerNativeLicenses();

  if (!PlatformDetection.isWeb && PlatformDetection.isWindows) {
    try {
      final appDataDir = await getApplicationSupportDirectory();
      final customPath = '${appDataDir.path}\\WebView2Data';
      gWebViewEnvironment = await WebViewEnvironment.create(
        settings: WebViewEnvironmentSettings(userDataFolder: customPath),
      );
    } catch (_) {}
  }

  // TEMP PROBE 2026-09-12: dump every accessibility feature the ENGINE reports,
  // once at startup and again whenever the platform changes one.
  //
  // Why this exists: the Apple TV Settings app is where this audience actually
  // changes things, and none of it can be exercised by hand from a distance.
  // `xcrun simctl ui` answers "unsupported" on tvOS, but the simulator's
  // accessibility defaults ARE writable:
  //
  //     xcrun simctl spawn <udid> defaults write com.apple.Accessibility \
  //         ReduceMotionEnabled -bool true
  //
  // Write the default, relaunch, read this line, and screenshot the home
  // screen. That verifies compliance with no one present to press a button,
  // because the home screen renders without any input.
  void dumpA11y(String when) {
    final f = WidgetsBinding.instance.platformDispatcher.accessibilityFeatures;
    // ignore: avoid_print
    mtvProbe('MTV-A11Y $when '
        // Two different bits. Apple platforms set reduceMotion; Android and
        // web set disableAnimations. MediaQuery.disableAnimationsOf reads
        // only the second, which is why the app's checks were inert on tvOS.
        'reduceMotion=${f.reduceMotion} disableAnimations=${f.disableAnimations} '
        'boldText=${f.boldText} '
        'highContrast=${f.highContrast} invertColors=${f.invertColors} '
        'accessibleNav=${f.accessibleNavigation} '
        // NOTE: AccessibilityFeatures has NO reduceTransparency in Flutter
        // 3.44. Honouring "Reduce Transparency" therefore cannot be done from
        // Dart alone; it needs UIAccessibility.isReduceTransparencyEnabled read
        // natively and pushed over a channel. That matters because this app's
        // whole theme is built on blur.
        'textScale=${WidgetsBinding.instance.platformDispatcher.textScaleFactor}');
  }

  dumpA11y('startup');
  // Observe, do not replace. Assigning platformDispatcher.onAccessibilityFeaturesChanged
  // here silently REPLACED the handler SemanticsBinding installs, so no
  // WidgetsBindingObserver.didChangeAccessibilityFeatures and no live
  // MediaQuery.highContrastOf rebuild fired on tvOS while this probe stood
  // (found by the accessibility agent, 2026-09-12). An observer chains instead.
  WidgetsBinding.instance.addObserver(_A11yProbeObserver(dumpA11y));

  // TEMP PROBE 2026-09-12: the real canvas. lib/app.dart wraps the router in a
  // FittedBox, so what Flutter lays out in is NOT the display size. Record both
  // so the 4K question is answered with numbers rather than assumed.
  {
    final v = WidgetsBinding.instance.platformDispatcher.views.first;
    // ignore: avoid_print
    mtvProbe('MTV-SCREEN physical=${v.physicalSize} dpr=${v.devicePixelRatio} '
        'logical=${v.physicalSize / v.devicePixelRatio} '
        'displaySize=${v.display.size} displayDpr=${v.display.devicePixelRatio} '
        'refresh=${v.display.refreshRate}');
  }

  if (PlatformDetection.isAppleTV) {
    // Release: the theme background, never text. Debug and profile: the
    // exception and stack, readable. See buildFailedWidget (audit AP-1).
    ErrorWidget.builder = buildFailedWidget;
  }

  if (PlatformDetection.isWeb) {
    await loadWebRuntimeConfig();
  }

  if (PlatformDetection.isDesktop) {
    await windowManager.ensureInitialized();
  }

  // Apple runs entirely on AetherEngine, so media_kit isn't initialized there
  // and its native libs are out of those builds.
  if (!PlatformDetection.isTizen &&
      !PlatformDetection.isAppleTV &&
      !PlatformDetection.isIOS &&
      !PlatformDetection.isMacOS) {
    MediaKit.ensureInitialized();
  }

  await _applyInterfaceLayoutOverride();
  await _readPerformanceModeOverride();
  await _detectAndSetTvMode();
  await _seedCapabilitiesFromCache();
  await Future.wait([
    _detectAndSetDisplayCapabilities(),
    _detectAndSetCodecCapabilities(),
    _detectAndSetDeviceMemory(),
  ]);

  if (PlatformDetection.isAppleTV ||
      PlatformDetection.isIOS ||
      PlatformDetection.isMacOS) {
    await _detectAndSetAppleVideoCapabilities();
  }

  _configureImageCache();
  await configureImageDiskCache(tier: _resolvedTier());

  // On Linux the GTK font pipeline loads fonts asynchronously. The first frame
  // can render before MaterialIcons and other fonts are ready, causing icons to
  // appear blank. Pumping a warm-up frame gives the font loader time to finish.
  // The issue is intermittent and goes away on re-run once the OS font cache
  // is warm, which confirms the timing root cause.
  if (PlatformDetection.isLinux ||
      PlatformDetection.isTizen ||
      PlatformDetection.isAppleTV) {
    WidgetsBinding.instance.scheduleWarmUpFrame();
  }

  if (PlatformDetection.isMobile) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ));
  }

  await configureDependencies();
  _installCrashHandlers();
  // The ring on disk too, so a memory kill keeps its last minutes for the
  // next launch's report (log_persistence.dart). Before the session starts,
  // which is when pending reports are sent.
  await startLogPersistence(
    logs: GetIt.instance<LogService>(),
    crashes: GetIt.instance<CrashReportService>(),
    appVersion: GetIt.instance<DeviceInfo>().appVersion,
  );

  // Registered before runApp so a CarPlay-only launch (no window scene, no
  // widgets) can browse and start playback.
  if (PlatformDetection.isIOS && !GetIt.instance.isRegistered<CarPlayService>()) {
    try {
      final carPlayService = CarPlayService(
        browse: GetIt.instance<MediaBrowseService>(),
        manager: GetIt.instance<PlaybackManager>(),
        // The Live, Recordings and Library tabs (HomeView, and cars with
        // video): the same signed-in server the audio tree uses.
        server: CarPlayServer(
          GetIt.instance<MediaServerClientFactory>(),
          GetIt.instance<HeadlessSessionBootstrap>(),
        ),
      )..start();
      GetIt.instance.registerSingleton<CarPlayService>(carPlayService);
    } catch (_) {}
  }

  final prefs = GetIt.instance<UserPreferences>();
  _bindScrollSensitivity(prefs);
  WidgetsBinding.instance.addObserver(_PreferenceWriteFlushObserver(prefs));
  WidgetsBinding.instance.addObserver(_ImageCacheSweepObserver(prefs));
  WidgetsBinding.instance.addObserver(_CapabilityRefreshObserver());
  WidgetsBinding.instance.addPostFrameCallback((_) => _sweepImageCache(prefs));
  _installMemoryPressure();

  GetIt.instance<PlaybackManager>().queueService.queueChangedStream.listen((_) {
    final activeItem = GetIt.instance<PlaybackManager>().queueService.currentItem;
    if (activeItem is AggregatedItem) {
      // "Remove from Home Screen" lasts until the thing is next played.
      unawaited(prefs.unhideAfterPlaybackStarted(activeItem));
    }
  });

  // Register Theme Store themes before the active theme is resolved so a
  // store-saved theme applies on launch.
  final themeStore = ThemeStoreService(GetIt.instance<StoragePathService>());
  await themeStore.loadAndRegister();
  // A Theme Store choice synced from another device brings its theme here.
  PluginSyncService.restoreStoreTheme = themeStore.restoreFromCatalog;

  if (PlatformDetection.isDesktop) {
    await _restoreWindowGeometry();
  }

  // Audio and notification services are only needed once playback or a
  // download can happen, so they initialize after the first frame.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(_initDeferredStartupServices(prefs));
  });

  // tvOS: keep the system Now Playing card fed for music (the native
  // NowPlayingController handles video; audio has no view controller to feed it).
  if (PlatformDetection.isAppleTV &&
      !GetIt.instance.isRegistered<AppleTvAudioNowPlayingFeeder>()) {
    try {
      final feeder = AppleTvAudioNowPlayingFeeder(
        manager: GetIt.instance<PlaybackManager>(),
        clientFactory: GetIt.instance<MediaServerClientFactory>(),
        backend: GetIt.instance<AppleTvBackend>(),
      )..start();
      GetIt.instance.registerSingleton<AppleTvAudioNowPlayingFeeder>(feeder);
    } catch (_) {}
  }

  if (!GetIt.instance.isRegistered<PlaybackLifecycleHandler>()) {
    GetIt.instance.registerSingleton<PlaybackLifecycleHandler>(
      PlaybackLifecycleHandler(GetIt.instance<PlaybackManager>()),
    );
  }

  // Apple TV: the playing session's stop when the app goes to the background.
  // The scene delegate asks for it inside a background task
  // (tvos/Runner/SceneDelegate.swift, PlaybackLastGasp).
  // iPhone and iPad too (review 2026-11-07, PLAY-5): the keeper for a
  // Picture in Picture window closed in the background sends this stop, and
  // the resume side picks the session's reporting up again. The scene
  // delegate's last-gasp call exists only on tvOS; the channel handler is
  // simply never called on the phone.
  if ((PlatformDetection.isAppleTV || PlatformDetection.isIOS) &&
      !GetIt.instance.isRegistered<PlaybackBackgroundStop>()) {
    try {
      final hook = PlaybackBackgroundStop(
        manager: GetIt.instance<PlaybackManager>(),
        arbiter: GetIt.instance<PlaybackArbiter>(),
        castActive: () =>
            GetIt.instance.isRegistered<CastService>() &&
            GetIt.instance<CastService>().activeKind != null,
      )..attach();
      GetIt.instance.registerSingleton<PlaybackBackgroundStop>(hook);
    } catch (_) {}
  }

  try {
    GetIt.instance<AirPlayCommandBridge>().start();
  } catch (_) {}

  // The Top Shelf cache is only ever as fresh as the last time the app wrote
  // it, and until now it was written from the home screen alone. This adds the
  // other moment that matters: the app going to the background, which is the
  // last thing that happens before the viewer is looking at the shelf again.
  // No-op off Apple TV.
  TopShelfService().attachLifecycle();

  // Apple TV only; both are no-ops everywhere else. The number on the app
  // icon for recordings that have finished (off until the viewer turns it on
  // in Live TV settings), and the background refresh that lets tvOS wake the
  // app to bring that number and the Top Shelf up to date.
  AppRecordingBadge.install();
  AppBackgroundRefresh.install();

  // Resolve the household's theme into the global registry BEFORE the first
  // frame. MoonfinApp builds its own controller a moment later and lands on
  // the same spec; doing it here as well is what stops the cold-start screen
  // painting frame one in the registry's default colours. Constructed for the
  // side effect only, so it is disposed immediately.
  AppThemeController.fromPreferences(prefs).dispose();

  // Stage the two navigation cues out of the asset bundle now, so the first
  // Select of a session sounds like every other one. Fire and forget: it
  // returns immediately and nothing waits on it.
  LiveSoundCues.warmUp();

  // The cold-start screen sits above MoonfinApp so it covers every route from
  // the first frame, and lifts the moment startup reports itself done. It
  // never delays anything: MoonfinApp is mounted and working underneath it the
  // whole time.
  runApp(const ColdStartLoadingLayer(child: MoonfinApp()));
}

/// Startup work that runs after the first frame. The internal order matters:
/// the Android audio session configuration must follow initAudioService.
Future<void> _initDeferredStartupServices(UserPreferences prefs) async {
  if (PlatformDetection.isMobile ||
      (PlatformDetection.isAndroid && PlatformDetection.isTV)) {
    try {
      await initAudioService(
        manager: GetIt.instance<PlaybackManager>(),
        clientFactory: GetIt.instance<MediaServerClientFactory>(),
      );
    } catch (e, st) {
      debugPrint('initAudioService failed (lock-screen controls disabled): $e\n$st');
    }
  }

  if (PlatformDetection.isLinux) {
    try {
      await initMprisService(
        manager: GetIt.instance<PlaybackManager>(),
        clientFactory: GetIt.instance<MediaServerClientFactory>(),
      );
    } catch (e, st) {
      debugPrint('initMprisService failed (MPRIS controls disabled): $e\n$st');
    }
  }

  await _detectAndApplyAudioCapabilities(prefs);

  try {
    await GetIt.instance<DownloadNotificationService>().initialize();
  } catch (_) {}

  // Starts the native download engine and re-attaches to any downloads that
  // ran while the app was suspended or dead. No-op where unsupported.
  try {
    await GetIt.instance<BackgroundDownloadCoordinator>().ensureInitialized();
  } catch (_) {}

  try {
    await GetIt.instance<SeerrNotificationService>().initialize();
    await GetIt.instance<SeerrNotificationService>().handleColdStart();
  } catch (_) {}

  // Audio session ownership differs per platform:
  // - Android: MoonfinAudioHandler acquires audio focus per playback, and skips
  //   it when the backend manages focus itself like media3. We only configure
  //   the attributes here so the becomingNoisy handler below can pause on
  //   headphone unplug. We deliberately do not setActive(true) at startup: that
  //   focus grab goes stale before playback begins, which left Android Auto
  //   music muted, and it fights ExoPlayer's own focus.
  // - iOS: MoonfinAudioHandler claims a non-mixing `.playback` session when
  //   playback starts and releases it on stop, so the in-app player owns Control
  //   Center / lock-screen Now Playing and AirPods/remote controls. Here we only
  //   attach route handling (pause on disconnect, A/V re-sync on connect).
  if (PlatformDetection.isAndroid) {
    try {
      final session = await AudioSession.instance;
      await session.configure(AudioSessionConfiguration(
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.music,
          usage: AndroidAudioUsage.media,
        ),
      ));
      session.becomingNoisyEventStream.listen((_) {
        GetIt.instance<PlaybackManager>().pause();
      });
    } catch (_) {}
  } else if (PlatformDetection.isIOS) {
    try {
      _attachIosAudioRouteHandling();
    } catch (_) {}
  }
}

/// TEMP PROBE 2026-09-12. Chains onto the framework's accessibility-change
/// path instead of replacing it; remove with the other MTV- probes.
class _A11yProbeObserver with WidgetsBindingObserver {
  _A11yProbeObserver(this._dump);
  final void Function(String when) _dump;
  @override
  void didChangeAccessibilityFeatures() => _dump('changed');
}
