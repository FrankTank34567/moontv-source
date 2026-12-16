import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:go_router/go_router.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/mtv_probe.dart';
import '../../util/platform_detection.dart';
import 'route_stack.dart';

/// What is playing when the viewer goes to Home.
enum BehindHomeKind {
  /// A live channel (the aerial or the internet).
  live,

  /// A recording, finished or still being written.
  recording,

  /// A library film or episode.
  film,
}

/// Tests: answer as the television (true) or a phone (false) whatever the
/// build. Null in the app.
@visibleForTesting
bool? debugBehindHomeAppleTv;

/// Whether Home keeps [kind] playing behind it, by the person's choice
/// ([UserPreferences.behindHomeSource]).
///
/// THE TELEVISION ONLY. the owner, 2026-10-17: "Phone treated different for
/// conservation of battery and data." On an iPhone or an iPad leaving
/// playback for Home stops it and closes the stream, as it always has, and
/// picture in picture is the phone's own way to keep watching; nothing is
/// started at launch either. [appleTv] is for tests.
bool behindHomeKeepsPlaying(
  BehindHomeKind kind, {
  BehindHomeSource? source,
  bool? appleTv,
}) {
  if (!(appleTv ?? debugBehindHomeAppleTv ?? PlatformDetection.isAppleTV)) {
    return false;
  }
  final choice = source ?? LiveBehindHome.setting(UserPreferences.behindHomeSource);
  return switch (choice) {
    BehindHomeSource.nothing => false,
    BehindHomeSource.lastChannel => kind == BehindHomeKind.live,
    BehindHomeSource.whateverWasPlaying => true,
  };
}

/// Whether a cold start puts the last channel behind Home. The television
/// only, and never "Nothing".
bool behindHomeAtLaunch({BehindHomeSource? source, bool? appleTv}) {
  if (!(appleTv ?? debugBehindHomeAppleTv ?? PlatformDetection.isAppleTV)) {
    return false;
  }
  final choice = source ?? LiveBehindHome.setting(UserPreferences.behindHomeSource);
  return choice != BehindHomeSource.nothing;
}

/// The last channel playing behind Home, after a cold start (the owner,
/// 2026-10-17: "it should go to home so the user can see if anything new was
/// recorded. if we want continuity, the live tv can play behind the home
/// screen behind the liquid glass right?").
///
/// The one shared fact between the three parts that make it:
///
///  * `LastChannelBehindHome` (the launch) pushes the channel and, over it,
///    Home as a panel ([begin]);
///  * the live host plays the channel silently under that panel, says when
///    its picture is moving ([pictureCameUp]) and gives the channel up when it
///    cannot or should not go on ([giveUp]);
///  * the panel's ground and Home itself draw Home's own ground until the
///    picture is up ([pictureUp]), so a channel that never comes leaves Home
///    looking exactly as it always has.
///
/// Design and the sound rule: `.spec/LIVE-BEHIND-HOME-2026-10-17.md`.
class LiveBehindHome {
  LiveBehindHome._();

  static final LiveBehindHome instance = LiveBehindHome._();

  /// True while the Home panel the launch pushed over the channel is open.
  /// False again when it closes: the viewer went to the picture (Back, Play,
  /// "Back to the program") or the stack was replaced.
  final ValueNotifier<bool> panelUp = ValueNotifier<bool>(false);

  /// True while the channel's picture is moving behind that Home. Home's own
  /// ground and backdrop stand aside and the panel's scrim comes up, so the
  /// picture shows through.
  final ValueNotifier<bool> pictureUp = ValueNotifier<bool>(false);

  /// True while a Home item's artwork has taken the background over from the
  /// picture (focus rested on it for [UserPreferences.behindHomeTakeover]).
  /// Set by Home; cleared when focus moves and when the panel goes.
  final ValueNotifier<bool> takeover = ValueNotifier<bool>(false);

  /// One of the person's Home background choices, or its default when the
  /// preferences are not there (a test, a screen pumped on its own).
  static T setting<T extends Enum>(EnumPreference<T> preference) {
    if (!GetIt.instance.isRegistered<UserPreferences>()) {
      return preference.defaultValue;
    }
    try {
      return GetIt.instance<UserPreferences>().get(preference);
    } catch (_) {
      return preference.defaultValue;
    }
  }

  /// The engine volume (0 to 100) for what plays behind Home.
  static double get volume => setting(UserPreferences.behindHomeSound).volume;

  GoRouter? _router;
  String? _ended;
  VoidCallback? _routerWatch;

  /// How deep in the stack the panel [begin] was given sits (the stack's
  /// length with it on top), or null when that was not known. A give-up
  /// waits for THIS Home to be on top again, not for any Home.
  int? _panelDepth;

  /// Why the channel was given up, or null while it is still behind Home.
  String? get endedReason => _ended;

  /// The channel is behind Home and has not been given up.
  bool get active => panelUp.value && _ended == null;

  /// The launch pushed the channel and Home's panel over it; [panelClosed]
  /// is that panel's push future.
  ///
  /// [playing]: Home was opened over something already playing (a host's top
  /// menu), so the picture is up from the start.
  void begin(
    GoRouter router,
    Future<Object?> panelClosed, {
    bool playing = false,
  }) {
    _stopWatching();
    _router = router;
    _ended = null;
    _panelDepth = _homeDepth(router);
    takeover.value = false;
    pictureUp.value = playing;
    panelUp.value = true;
    mtvProbe('MTV-BEHIND begin playing=$playing');
    unawaited(panelClosed.whenComplete(() {
      if (!panelUp.value) return;
      mtvProbe('MTV-BEHIND panel closed ended=${_ended ?? '-'}');
      _stopWatching();
      takeover.value = false;
      pictureUp.value = false;
      panelUp.value = false;
    }));
  }

  /// A film or a recording behind Home was paused (the screensaver came over
  /// an idle Home): Home's own ground comes back, and the panel stays as a
  /// panel over a paused picture, so closing it plays on from there.
  void pause(String reason) {
    if (!active) return;
    _ended = reason;
    mtvProbe('MTV-BEHIND paused reason=$reason');
    pictureUp.value = false;
  }

  /// The host's picture is moving: Home's ground can stand aside.
  void pictureCameUp() {
    if (!active || pictureUp.value) return;
    mtvProbe('MTV-BEHIND picture up');
    pictureUp.value = true;
  }

  /// The channel will not be behind Home after all ([reason] for the log).
  ///
  /// Home's own ground comes back at once, and the stack becomes plain Home
  /// (the panel, and the channel under it, go) as soon as the panel is the
  /// screen on top: at once, usually; when the viewer has gone further in
  /// from Home (an item page), when they come back to it. The host has
  /// already let the stream and its tuner go.
  void giveUp(String reason) {
    if (!active) return;
    _ended = reason;
    mtvProbe('MTV-BEHIND ended reason=$reason');
    pictureUp.value = false;
    _goHomeWhenOnTop();
  }

  /// The host went (a `go` from inside the panel replaced the stack): nothing
  /// is behind Home any more and nothing needs to move.
  void hostGone() {
    if (!panelUp.value && _ended == null) return;
    _ended ??= 'host-gone';
    _stopWatching();
    takeover.value = false;
    pictureUp.value = false;
    panelUp.value = false;
  }

  /// The stack's length with Home on top, or null when Home is not on top.
  static int? _homeDepth(GoRouter router) {
    final config = router.routerDelegate.currentConfiguration;
    if (!homeRouteOnTop(config)) return null;
    return routeStackLocations(config).length;
  }

  void _goHomeWhenOnTop() {
    final router = _router;
    if (router == null) return;
    final delegate = router.routerDelegate;
    final depth = _panelDepth;
    bool settle() {
      final config = delegate.currentConfiguration;
      final stack = routeStackLocations(config);
      // The channel already left the stack: nothing to clean up.
      if (!stack.any(isPlayerLocation)) return true;
      if (!homeRouteOnTop(config)) return false;
      // A Home higher up is another programme's, opened over a channel
      // chosen since (the owner, 2026-11-10 21:08 local time: a trailer took over N.5
      // behind Home, Live TV was chosen again from the item page, and Home
      // over that channel made the stack plain Home, ending it under the
      // panel). Only this give-up's own Home, on top again, is made plain.
      if (depth != null && stack.length > depth) return false;
      mtvProbe('MTV-BEHIND plain home');
      // After the frame: this can be reached from inside a build or a
      // router notification.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        router.go('/home');
      });
      WidgetsBinding.instance.scheduleFrame();
      return true;
    }

    if (settle()) return;
    void watch() {
      if (settle()) _stopWatching();
    }

    _routerWatch = watch;
    delegate.addListener(watch);
  }

  void _stopWatching() {
    final watch = _routerWatch;
    if (watch != null) _router?.routerDelegate.removeListener(watch);
    _routerWatch = null;
  }

  @visibleForTesting
  void debugReset() {
    _stopWatching();
    _router = null;
    _ended = null;
    _panelDepth = null;
    takeover.value = false;
    pictureUp.value = false;
    panelUp.value = false;
  }
}

/// The hover takeover's clock (the owner, 2026-10-17: "hover over anything long
/// enough and it takes over the background just like it used to"). Home
/// tells it each time the focused item changes ([noteSelection]); when focus
/// has rested on one item for [after] and that item has artwork, Home's own
/// ground (the item's backdrop) takes the background over from the picture
/// ([LiveBehindHome.takeover]); any move gives it back and starts again.
class BehindHomeTakeoverClock {
  BehindHomeTakeoverClock({Duration? Function()? after, LiveBehindHome? behind})
      : _after = after ??
            (() => LiveBehindHome.setting(UserPreferences.behindHomeTakeover).after),
        _behind = behind ?? LiveBehindHome.instance;

  final Duration? Function() _after;
  final LiveBehindHome _behind;
  Timer? _timer;
  Object? _item;

  /// Focus moved to [item] (null: off every item). [hasArtwork] is asked when
  /// the time is up, since the backdrop arrives after the focus does.
  void noteSelection(Object? item, {required bool Function() hasArtwork}) {
    _timer?.cancel();
    _timer = null;
    if (_behind.takeover.value) _behind.takeover.value = false;
    _item = item;
    final after = _after();
    if (after == null || item == null) return;
    _timer = Timer(after, () {
      _timer = null;
      if (_item != item) return;
      if (!_behind.pictureUp.value || !hasArtwork()) return;
      mtvProbe('MTV-BEHIND takeover after=${after.inMilliseconds}ms');
      _behind.takeover.value = true;
    });
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    if (_behind.takeover.value) _behind.takeover.value = false;
  }
}
