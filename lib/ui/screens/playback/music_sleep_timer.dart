import 'dart:async';

import 'package:flutter/foundation.dart';

/// The music player's sleep timer.
///
/// It used to be a field of the Now Playing screen, cancelled when the screen
/// closed: set "30 minutes", leave the screen, and the music never stopped,
/// with nothing to say the timer had gone (Fable review 2026-11-29, X-L3).
/// It now belongs to the app, so it runs for as long as that music does.
///
/// It ends by itself when the session it was set for ends, so a timer left
/// from an album never pauses the film watched afterwards.
class MusicSleepTimer {
  MusicSleepTimer._();

  static Timer? _timer;
  static StreamSubscription<void>? _sessionEnded;

  /// True while a timer is counting. The screen's chips follow it.
  static final ValueNotifier<bool> running = ValueNotifier<bool>(false);

  /// Starts (or with null or zero, clears) the timer. [pause] runs once when
  /// it is up; [sessionEnded] clears it early.
  static void set(
    Duration? duration, {
    required Future<void> Function() pause,
    required Stream<void> sessionEnded,
  }) {
    clear();
    if (duration == null || duration <= Duration.zero) return;
    _sessionEnded = sessionEnded.listen((_) => clear());
    _timer = Timer(duration, () {
      clear();
      unawaited(pause().catchError((Object _) {}));
    });
    running.value = true;
  }

  static void clear() {
    _timer?.cancel();
    _timer = null;
    unawaited(_sessionEnded?.cancel());
    _sessionEnded = null;
    running.value = false;
  }
}
