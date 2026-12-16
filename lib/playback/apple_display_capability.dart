import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../data/services/log_service.dart';
import '../util/platform_detection.dart';
import 'device_capability_cache.dart';

/// Which native side answers.
enum AppleCapabilityPlatform {
  /// The Apple TV: `moonfin/appletv_video_control`, whose answer marks
  /// whether the television's HDR could be read (`displayHdrKnown`).
  appleTv,

  /// iPhone, iPad and Mac: `moonfin/ios_aether_control`, no mark.
  iosOrMac,

  /// Anything else: nothing to ask.
  none,
}

/// What one probe leads to ([AppleDisplayCapability.choose]).
@immutable
class AppleCapabilityChoice {
  const AppleCapabilityChoice({
    required this.apply,
    required this.persist,
    required this.hdrKnown,
  });

  /// The capabilities to publish, or null to keep what is published now.
  final Map<String, dynamic>? apply;

  /// Whether [apply] is written down for the next launch.
  final bool persist;

  /// Whether the screen's HDR was read this time: true, false (not known
  /// yet, ask again), or null when the probe did not answer at all.
  final bool? hdrKnown;
}

/// The video capabilities an Apple device tells the server, HDR and Dolby
/// Vision above all, asked again whenever they may have changed.
///
/// WHY. HDR10, HDR10+ and Dolby Vision in the device profile hang on whether
/// the screen can show HDR, and that was asked once, at launch. A launch with
/// no screen (a background launch, or the television or receiver off or part
/// way through its handshake) answered "no HDR", and every HDR film of that
/// process went to the server's transcode instead of direct play. Now the
/// answer is asked again:
///
///  * when the app comes to the front ([install], the lifecycle);
///  * when the box says the screen or its mode changed ([install], event
///    channel `moonfin/appletv_display_events`: a scene connecting, HDR
///    playback eligibility changing, an output mode change);
///  * just before each film builds its device profile ([beforePlayback]);
///  * and, while the answer is "not known", a few times after it.
///
/// "Not known" is its own answer (`displayHdrKnown` false from the Apple TV):
/// it is never written down, the last known answer stands while it lasts,
/// and with no known answer at all the box answers as it can (HDR on where
/// the hardware has it), since an HDR picture on an SDR television is tone
/// mapped by the box while a "no HDR" profile costs a transcode.
class AppleDisplayCapability {
  AppleDisplayCapability._();

  static const _tvosControl = MethodChannel('moonfin/appletv_video_control');
  static const _iosControl = MethodChannel('moonfin/ios_aether_control');
  static const _tvosEvents = EventChannel('moonfin/appletv_display_events');

  /// How long a film start waits for the answer before going on without it.
  static const Duration beforePlaybackWait = Duration(milliseconds: 600);

  /// How long any ask waits for the native side.
  static const Duration askWait = Duration(seconds: 3);

  static const List<Duration> _defaultRetryDelays = <Duration>[
    Duration(seconds: 2),
    Duration(seconds: 4),
    Duration(seconds: 8),
    Duration(seconds: 16),
  ];

  static AppleCapabilityPlatform? _platformOverride;
  static List<Duration> _retryDelays = _defaultRetryDelays;
  static Future<void>? _inFlight;
  static Timer? _retryTimer;
  static int _retriesLeft = _defaultRetryDelays.length;
  static bool _applied = false;
  static String? _lastSummary;
  static _Observer? _observer;
  static StreamSubscription<dynamic>? _events;

  static AppleCapabilityPlatform get platform {
    final forced = _platformOverride;
    if (forced != null) return forced;
    if (PlatformDetection.isAppleTV) return AppleCapabilityPlatform.appleTv;
    if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
      return AppleCapabilityPlatform.iosOrMac;
    }
    return AppleCapabilityPlatform.none;
  }

  /// What a device that never answered is assumed to play: the hardware the
  /// deployment floors allow, the same baselines launch used before.
  static Map<String, dynamic> fallbackFor(AppleCapabilityPlatform platform) =>
      switch (platform) {
        AppleCapabilityPlatform.iosOrMac => const <String, dynamic>{
            'supportsAvc': true,
            'avcMainLevel': 52,
            'supportsAvcHigh10': true,
            'avcHigh10Level': 52,
            'supportsHevc': true,
            'hevcMainLevel': 153,
            'supportsHevcMain10': true,
            'hevcMain10Level': 153,
            'supportsHevcDolbyVision': true,
            'supportsHevcHdr10': true,
            'supportsDvP5': true,
            'supportsDvP7': true,
            'supportsDvP8': true,
            'maxResolutionAvc': {'width': 3840, 'height': 2160},
            'maxResolutionHevc': {'width': 3840, 'height': 2160},
          },
        _ => const <String, dynamic>{
            'supportsAvc': true,
            'avcMainLevel': 52,
            'supportsAvcHigh10': true,
            'avcHigh10Level': 52,
            'supportsHevc': true,
            'hevcMainLevel': 153,
            'supportsHevcMain10': true,
            'hevcMain10Level': 153,
            'supportsHevcDolbyVision': true,
            'supportsHevcHdr10': true,
            'supportsDvP5': true,
            'supportsDvP8': true,
            'maxResolutionAvc': {'width': 3840, 'height': 2160},
            'maxResolutionHevc': {'width': 3840, 'height': 2160},
          },
      };

  /// Whether [answer] read the screen's HDR. The Apple TV marks it; an
  /// answer without the mark is from iPhone, iPad or Mac (always known), or
  /// on the Apple TV one kept by an earlier build, which kept every answer
  /// and so cannot be trusted.
  static bool _isKnown(
    Map<String, dynamic> answer,
    AppleCapabilityPlatform platform,
  ) {
    final mark = answer['displayHdrKnown'];
    if (mark is bool) return mark;
    return platform != AppleCapabilityPlatform.appleTv;
  }

  /// Pure: what to publish and keep, from a [fresh] answer (null when the
  /// probe did not answer), the [kept] one from an earlier launch or ask, and
  /// whether anything is published now ([hasCurrent]).
  static AppleCapabilityChoice choose({
    required Map<String, dynamic>? fresh,
    required Map<String, dynamic>? kept,
    required bool hasCurrent,
    required AppleCapabilityPlatform platform,
  }) {
    final keptKnown = kept != null && _isKnown(kept, platform) ? kept : null;
    if (fresh != null) {
      if (_isKnown(fresh, platform)) {
        return AppleCapabilityChoice(
          apply: fresh,
          persist: true,
          hdrKnown: true,
        );
      }
      return AppleCapabilityChoice(
        apply: keptKnown ?? fresh,
        persist: false,
        hdrKnown: false,
      );
    }
    if (hasCurrent) {
      return const AppleCapabilityChoice(
        apply: null,
        persist: false,
        hdrKnown: null,
      );
    }
    return AppleCapabilityChoice(
      apply: keptKnown ?? fallbackFor(platform),
      persist: false,
      hdrKnown: null,
    );
  }

  /// Asks now and publishes the answer ([choose]). Calls that overlap share
  /// one ask. [reason] goes to the log line, which is written only when the
  /// answer changes or is not known.
  static Future<void> refresh({required String reason}) {
    final running = _inFlight;
    if (running != null) return running;
    final next = _refresh(reason).whenComplete(() => _inFlight = null);
    _inFlight = next;
    return next;
  }

  static Future<void> _refresh(String reason) async {
    final which = platform;
    if (which == AppleCapabilityPlatform.none) return;
    final channel = which == AppleCapabilityPlatform.appleTv
        ? _tvosControl
        : _iosControl;
    Map<String, dynamic>? fresh;
    try {
      final raw = await channel
          .invokeMethod<Map<dynamic, dynamic>>('getCapabilities')
          .timeout(askWait);
      fresh = raw?.map((key, value) => MapEntry(key.toString(), value));
    } catch (_) {
      fresh = null;
    }
    final build = PlatformDetection.osVersion;
    final kept = await DeviceCapabilityCache.readMap(
      DeviceCapabilityCache.appleVideoKey,
      build: build,
    );
    final choice = choose(
      fresh: fresh,
      kept: kept,
      hasCurrent: _applied,
      platform: which,
    );
    final caps = choice.apply;
    if (caps != null) {
      PlatformDetection.setMediaCodecCapabilities(caps);
      _applied = true;
    }
    if (choice.persist && caps != null) {
      unawaited(
        DeviceCapabilityCache.writeMap(
          DeviceCapabilityCache.appleVideoKey,
          caps,
          build: build,
        ),
      );
    }
    _log(reason, choice);
    if (choice.hdrKnown == false) {
      _scheduleRetry();
    } else if (choice.hdrKnown == true) {
      _cancelRetry();
    }
  }

  /// While the answer is "not known", asks again a few times with a growing
  /// wait, and stops at the first known answer or when the waits run out.
  static void _scheduleRetry() {
    if (_retryTimer != null) return;
    if (_retriesLeft <= 0) return;
    final delay = _retryDelays[_retryDelays.length - _retriesLeft];
    _retriesLeft--;
    _retryTimer = Timer(delay, () {
      _retryTimer = null;
      unawaited(refresh(reason: 'not known yet, asking again'));
    });
  }

  static void _cancelRetry() {
    _retryTimer?.cancel();
    _retryTimer = null;
    _retriesLeft = _retryDelays.length;
  }

  /// Just before a film builds its device profile: asks again, waiting at
  /// most [beforePlaybackWait]. A live channel is not held for it; the
  /// other triggers keep its answer current.
  static Future<void> beforePlayback(dynamic item) async {
    if (platform == AppleCapabilityPlatform.none) return;
    if (MediaStreamResolver.isLiveTvChannel(item)) return;
    try {
      await refresh(reason: 'before playback').timeout(beforePlaybackWait);
    } catch (_) {
      // A slow answer still lands when it comes; this start goes on with
      // what is published now.
    }
  }

  /// Follows the app coming to the front and the box's screen and mode
  /// changes. Once per process; [debugReset] undoes it.
  static void install() {
    if (platform == AppleCapabilityPlatform.none) return;
    if (_observer == null) {
      final observer = _Observer();
      WidgetsBinding.instance.addObserver(observer);
      _observer = observer;
    }
    if (_events == null && platform == AppleCapabilityPlatform.appleTv) {
      _events = _tvosEvents.receiveBroadcastStream().listen(
        (event) {
          final reason = event is Map ? event['reason']?.toString() : null;
          unawaited(refresh(reason: reason ?? 'display changed'));
        },
        onError: (_) {},
      );
    }
  }

  static void _log(String reason, AppleCapabilityChoice choice) {
    String flag(String key) =>
        PlatformDetection.mediaCodecCapabilitiesSnapshot[key] == true
            ? 'on'
            : 'off';
    final known = switch (choice.hdrKnown) {
      true => 'known',
      false => 'not known yet, asking again',
      null => 'no answer, keeping the last',
    };
    final summary = 'hdr10=${flag('supportsHevcHdr10')} '
        'hdr10+=${flag('supportsHevcHdr10Plus')} '
        'dv=${flag('supportsHevcDolbyVision')} '
        'dvP8=${flag('supportsDvP8')} ($known)';
    if (summary == _lastSummary && choice.hdrKnown == true) return;
    _lastSummary = summary;
    if (GetIt.instance.isRegistered<LogService>()) {
      GetIt.instance<LogService>().media(
        'Display capability ($reason): $summary',
        level: choice.hdrKnown == true ? LogLevel.info : LogLevel.warning,
      );
    }
  }

  @visibleForTesting
  static void debugReset({
    AppleCapabilityPlatform? platform,
    List<Duration>? retryDelays,
  }) {
    _platformOverride = platform;
    _retryDelays = retryDelays ?? _defaultRetryDelays;
    _retryTimer?.cancel();
    _retryTimer = null;
    _retriesLeft = _retryDelays.length;
    _inFlight = null;
    _applied = false;
    _lastSummary = null;
    final observer = _observer;
    if (observer != null) WidgetsBinding.instance.removeObserver(observer);
    _observer = null;
    unawaited(_events?.cancel());
    _events = null;
  }
}

class _Observer with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(AppleDisplayCapability.refresh(reason: 'foreground'));
    }
  }
}
