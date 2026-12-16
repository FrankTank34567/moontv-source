import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/antenna_tuner_use.dart';
import '../../../data/services/screen_view_modes.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../playback/live_tv_last_channel_store.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../../navigation/live_behind_home.dart';
import '../../navigation/panel_over_picture.dart';
import '../../navigation/route_stack.dart';

/// Moon TV opens on HOME, with the last channel playing behind it.
///
/// the owner, 2026-10-17: *"i dont like the default going to the live tv. it should
/// go to home so the user can see if anything new was recorded. if we want
/// continuity, the live tv can play behind the home screen behind the liquid
/// glass right?"* That replaces his 2026-10-05 answer to the HIG audit's
/// section 5 item 9 ("the Apple TV opens on the last channel"): a cold start,
/// and a return after the app was closed, now always land on Home, for the
/// household, the children and guests. Home is where a new recording is seen.
///
/// The continuity is the top-menu screens' own pattern (the owner 2026-09-26,
/// "every item" opens over the paused picture) with a moving picture: the
/// channel is pushed, and Home is pushed over it as a panel
/// ([PanelOverPicture.liveBehind]). Design, and why the sound is off while
/// Home has the remote: `.spec/LIVE-BEHIND-HOME-2026-10-17.md`.
///
/// It must cost nothing anyone needs, and every guard is a reason for Home
/// to stay as it is, with no stream at all:
///
///  * **The setting**: Settings > Home screen > Home background > "Plays
///    behind Home" ([UserPreferences.behindHomeSource]); "Nothing" opens
///    plain Home. Once per person (the owner's answer 3 of 2026-10-17)
///    ([ScreenViewModes]). The television only: a phone or an iPad never
///    starts anything at launch ([behindHomeAtLaunch]).
///  * **Only a cold start into a restored session** that is landing on Home
///    by itself ([arm] is called by the start-up screen on that path alone,
///    once per process), **in the foreground** (a sleeping box launches the
///    app in the background, where a stream would hold a tuner for a
///    television that is off), and **before the viewer has moved** (Home is
///    not swapped for its panel under someone's hand).
///  * **Only a channel that is still a channel**: the loader in launch mode
///    sends the launch back to plain Home for a channel gone from the
///    lineup, hidden, CALM! TV (never started by itself), or withheld by
///    the profile's age limit (or that limit cannot be read).
///  * **Never a tuner anyone needs** ([tunerRefusal]): an antenna channel
///    starts only while the aerial is idle (no recording on it, none due
///    within [recordingGuard], no other television watching it) and the
///    bookings could be read. A recording that wants the tuner later is
///    given it at once, without a question; a server that has none free is
///    Home, without a question.
///  * **Never data at a site that counts it** ([dataRefusal]): an internet
///    channel starts only when the server says, freshly, that no television
///    budget is set. A budget set (near its cap or not), a stale or missing
///    reading: Home.
///  * **If it cannot play, Home is Home**: the host gives the channel up
///    ([LiveBehindHome.giveUp]) on any failure, and Home's own ground was
///    there all along until the picture moved.
class LastChannelBehindHome {
  LastChannelBehindHome._();

  static bool _armed = false;
  static Completer<void>? _settled;
  static bool _linkFollowed = false;

  /// A Top Shelf tile was chosen: the viewer has said what to watch, so the
  /// last channel does not start behind Home at this launch (it would only
  /// be wiped by the tile, after the tuner had been asked for).
  static void noteLinkFollowed() => _linkFollowed = true;

  /// Done when the launch has decided (the channel and Home's panel pushed,
  /// or Home left as it is), and at once when it was never armed (not an
  /// Apple TV). "Who's watching?" opens after it, so it is over the picture
  /// and a press in it is never read as the viewer using Home.
  static Future<void> get launchSettled => _settled?.future ?? Future<void>.value();

  /// How long after the cold open the app waits for Home to be the screen
  /// before it gives up (a wizard, a dialog got there first).
  static const Duration homeWait = Duration(seconds: 6);

  /// How long the launch waits for the person's switch to be read from the
  /// server before it goes by this television's copy of it.
  static const Duration settingWait = Duration(milliseconds: 1500);

  /// How far ahead a booking on the aerial keeps the channel off: a
  /// recording due this soon would want the tuner while Home is still up.
  /// The aerial watchdog asks a viewer to yield about a minute ahead; this
  /// never puts it in the position of having to.
  static const Duration recordingGuard = Duration(minutes: 10);

  /// Reads the person's switch from the server; tests replace it.
  @visibleForTesting
  static Future<void> Function() readSetting = () =>
      ScreenViewModes.instance.ensureLoaded();

  /// Arms the launch once per process, on [router]. [foreground] is for
  /// tests.
  ///
  /// AT ONCE, not at the cold open's hand-off (the owner, 2026-10-17: "The picture
  /// takes 15-20s to appear"). The cold open waits for Home's rows
  /// (`ColdStartGate` opens on `homeLoaded`), and a launch that waited for it
  /// queued the tune, itself several seconds of server work on an antenna
  /// channel, behind Home's whole first fetch. The channel and Home's panel
  /// are pushed under the cold open, which then dissolves into the panel.
  static void arm({
    required GoRouter router,
    bool Function()? foreground,
  }) {
    if (!PlatformDetection.isAppleTV) return;
    if (_armed) return;
    _armed = true;
    final settled = _settled = Completer<void>();
    unawaited(
      _openWhenHome(router, 'launch', foreground ?? _isForeground)
          .whenComplete(() {
        if (!settled.isCompleted) settled.complete();
      }),
    );
  }

  static bool _isForeground() =>
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;

  /// Why Home stays as it is (no channel behind it), or null when the last
  /// channel [channelId] goes behind it.
  @visibleForTesting
  static String? refusal({
    required bool enabled,
    required String? channelId,
    required bool foreground,
    required String topLocation,
    bool viewerMoved = false,
  }) {
    if (!enabled) return 'switched-off';
    if (channelId == null || channelId.isEmpty) return 'no-last-channel';
    if (!foreground) return 'background';
    if (topLocation != Destinations.home) return 'not-on-home';
    if (viewerMoved) return 'viewer-moved';
    return null;
  }

  /// Whether [channel] needs one of the house's antenna tuners.
  static bool needsTuner(GuideChannel channel) =>
      LiveTvGuideViewModel.isOverTheAir(channel);

  /// Whether [channel] spends the household's internet data.
  static bool spendsData(GuideChannel channel) =>
      !channel.isLocalSource && !needsTuner(channel);

  /// Why an antenna channel must not start behind Home, from what the
  /// server says is using the aerial ([AntennaTunerUse.find] with
  /// [recordingGuard]), or null when it may.
  static String? tunerRefusal(AntennaTunerUse use) {
    if (!use.timersRead) return 'tuners-unknown';
    if (use.recordings.isNotEmpty) return 'recording-on';
    if (use.dueSoon.isNotEmpty) return 'recording-due';
    if (use.viewers.isNotEmpty) return 'tuners-in-use';
    return null;
  }

  /// Why an internet channel must not start behind Home, from the server's
  /// data-budget reading, or null when it may. Only a fresh reading that
  /// says no budget is set lets it start.
  static String? dataRefusal(DataBudgetReading? reading) {
    if (reading == null) return 'data-unknown';
    if (reading.stale) return 'data-stale';
    if (reading.budgetSet != false) return 'data-budget';
    if (!reading.internetTvAllowed) return 'data-refused';
    return null;
  }

  static Future<void> _openWhenHome(
    GoRouter router,
    String when,
    bool Function() foreground,
  ) async {
    // Any press from here on is the viewer using Home.
    var moved = false;
    bool noteKey(KeyEvent event) {
      if (event is KeyDownEvent) moved = true;
      return false;
    }

    HardwareKeyboard.instance.addHandler(noteKey);
    String? reason;
    try {
      try {
        await readSetting().timeout(settingWait);
      } catch (_) {
        // Not read in time: this television's copy of the switch stands.
      }
      final enabled = behindHomeAtLaunch();
      // Counted in steps, not read off the wall clock: the wait is short and
      // a step is the unit that matters.
      const step = Duration(milliseconds: 250);
      var waited = Duration.zero;
      while (true) {
        final top =
            topRouteLocation(router.routerDelegate.currentConfiguration);
        reason = refusal(
          enabled: enabled,
          channelId: LiveTvLastChannelStore.channelId,
          foreground: foreground(),
          topLocation: top,
          viewerMoved: moved || _linkFollowed,
        );
        // Only "not on Home yet" and "not in the foreground yet" are worth
        // waiting out: the wizard's own hop to Home, a slow first route, and
        // a launch decided before Flutter has heard its first lifecycle
        // state. 2026-11-15: the A19 (AppleTV18,1) decided 91 ms after the
        // log began, still short of `resumed`, and wrote reason=background
        // on a box that was awake with the app on screen (the cold open
        // played, the test remote answered); the A12 did the same on awake
        // TV-proof launches since 10-30. A box that really launched
        // the app in the background is still there after [homeWait].
        // Every other reason is final.
        if ((reason != 'not-on-home' && reason != 'background') ||
            waited >= homeWait) {
          break;
        }
        await Future<void>.delayed(step);
        waited += step;
      }
    } finally {
      HardwareKeyboard.instance.removeHandler(noteKey);
    }
    if (reason != null) {
      mtvProbe('MTV-LAUNCH home reason=$reason when=$when');
      return;
    }
    final channelId = LiveTvLastChannelStore.channelId!;
    mtvProbe('MTV-LAUNCH home behind=$channelId when=$when');
    // The channel, then Home over it as a panel: two pushes in one turn, so
    // no frame shows the channel's own loading screen.
    router.push(Destinations.liveTvLaunchChannel(channelId));
    final closed = router.push<Object?>(
      Destinations.home,
      extra: PanelOverPicture.liveBehind,
    );
    LiveBehindHome.instance.begin(router, closed);
  }

  /// Puts the one-shot back, for tests.
  @visibleForTesting
  static void debugReset() {
    _armed = false;
    _settled = null;
    _linkFollowed = false;
    readSetting = () => ScreenViewModes.instance.ensureLoaded();
  }
}
