import 'package:flutter/widgets.dart';

/// Whether the app is on the television right now, for the one question
/// "may this start making sound by itself?".
///
/// On screen: resumed, or inactive (a system panel over the app, which the
/// viewer comes straight back from). Away: paused, hidden or detached, which
/// on an Apple TV is another app, the Home Screen, or the box asleep. A state
/// not reported yet (null: a cold start before Flutter's first lifecycle
/// message, and every widget test) counts as on screen, as it always has here.
///
/// WHY (the owner, 2026-12-01 00:40 local time, the A12 Apple TV: "it's playing noaa
/// radio on the Apple TV home page moon tv isn't even up. I had just turned it
/// off"). The live hosts' reopens and the emergency alerts' resume could start
/// the weather radio while the app was behind the Home Screen. Nothing may
/// start a programme, a channel or an alert's sound while away; the viewer
/// coming back is what starts it again. The native side holds the same rule
/// for sound (`BackgroundSoundGuard` in tvos/Runner/MoonTvAudioSession.swift).
bool appOnScreen([AppLifecycleState? state]) {
  final s = state ?? _currentState();
  return !isAwayState(s);
}

/// paused, hidden and detached are away; everything else is not.
bool isAwayState(AppLifecycleState? state) =>
    state == AppLifecycleState.paused ||
    state == AppLifecycleState.hidden ||
    state == AppLifecycleState.detached;

AppLifecycleState? _currentState() {
  try {
    return WidgetsBinding.instance.lifecycleState;
  } catch (_) {
    // No binding (a plain Dart test): nothing says the app is away.
    return null;
  }
}
