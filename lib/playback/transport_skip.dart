/// How far one skip goes on the Apple TV's film and live players.
///
/// the owner, 2026-11-21: Skip Back Length and Skip Forward Length (Settings >
/// Video) now drive the video skips on the Apple TV as well as the
/// audiobook player: Back 10 s and Forward 10 s on the control row, Left
/// and Right over the picture, the remote's skip buttons and the lengths
/// the system's Now Playing card is told. Both default to 10 seconds, which
/// is what the fixed figure was (the owner's "b 10", 2026-09-18), so nothing
/// changes until someone changes them. The live host's skips keep their
/// CALM! rule: a skip on the buffer never lands inside a marked break.
///
/// Elsewhere (the iPhone and iPad players) the figures stay as they were.
library;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../preference/user_preferences.dart';
import '../ui/screens/livetv/overlay/live_overlay_constants.dart';
import '../util/platform_detection.dart';

UserPreferences? _registeredPrefs() =>
    GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>()
        : null;

Duration _fromPref(int? millis, Duration fallback) =>
    millis == null || millis < 1000 ? fallback : Duration(milliseconds: millis);

/// One Back skip. [prefs] null reads the registered preferences.
Duration transportSkipBack([UserPreferences? prefs]) {
  if (!PlatformDetection.isAppleTV) return LiveOverlayConstants.back10Amount;
  final p = prefs ?? _registeredPrefs();
  return _fromPref(
    p?.get(UserPreferences.skipBackLength),
    LiveOverlayConstants.back10Amount,
  );
}

/// One Forward skip. [prefs] null reads the registered preferences.
Duration transportSkipForward([UserPreferences? prefs]) {
  if (!PlatformDetection.isAppleTV) return LiveOverlayConstants.forward10Amount;
  final p = prefs ?? _registeredPrefs();
  return _fromPref(
    p?.get(UserPreferences.skipForwardLength),
    LiveOverlayConstants.forward10Amount,
  );
}

/// The picture for a Back skip of [amount]: the numbered arrow where one
/// exists (5, 10 and 30 seconds), a plain double arrow otherwise, so the
/// picture never shows a number the skip does not go.
IconData transportSkipBackIcon(Duration amount) => switch (amount.inSeconds) {
  5 => Icons.replay_5_rounded,
  10 => Icons.replay_10_rounded,
  30 => Icons.replay_30_rounded,
  _ => Icons.keyboard_double_arrow_left_rounded,
};

/// The picture for a Forward skip of [amount] (see [transportSkipBackIcon]).
IconData transportSkipForwardIcon(Duration amount) =>
    switch (amount.inSeconds) {
      5 => Icons.forward_5_rounded,
      10 => Icons.forward_10_rounded,
      30 => Icons.forward_30_rounded,
      _ => Icons.keyboard_double_arrow_right_rounded,
    };
