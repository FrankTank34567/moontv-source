/// Live TV across a network change (the owner 2026-10-17, "the phone app doesn't
/// handle switching between WiFi and cell very well").
///
/// When the in-app tunnel moves between the home Wi-Fi and the tunnel, the
/// forwarder cuts the connections of the path that is gone, and the engine
/// reopens the live source through the new one by itself. Usually the
/// picture is back within a few seconds. When it is not (the server closed
/// the old live stream in the meantime, so the reopen finds nothing), the
/// channel is tuned again: a plain stop (which tells the server to close the
/// old stream and give the tuner back) and a fresh play through the new
/// path. One stream on the server at a time, never a leaked one.
///
/// Pure: the screen feeds it the path events and the playhead, and acts on
/// its answer. No timers of its own, so a test can drive it exactly.
class LiveRoamingRecovery {
  LiveRoamingRecovery({this.grace = const Duration(seconds: 8)});

  /// How long the engine gets to bring the picture back on its own.
  final Duration grace;

  Duration? _positionAtChange;
  DateTime? _changedAt;
  int _generation = 0;

  /// A path change happened while the channel plays at [position].
  /// Returns the generation of this change, for the caller's timer.
  int pathChanged({required Duration position, required DateTime now}) {
    _positionAtChange = position;
    _changedAt = now;
    return ++_generation;
  }

  /// The screen stopped or switched channel itself: nothing to recover.
  void reset() {
    _positionAtChange = null;
    _changedAt = null;
  }

  /// Whether a change is waiting on the picture coming back.
  bool get pending => _changedAt != null;

  /// Once the grace is over: is the picture back on its own? [position] is
  /// the playhead now; [paused] is the viewer's own pause (never retuned
  /// over). Answers true when the channel must be tuned again. Only the
  /// change named by [generation] counts: a later change started its own
  /// grace and has its own timer.
  bool shouldRetune({
    required int generation,
    required Duration position,
    required DateTime now,
    required bool paused,
  }) {
    if (generation != _generation) return false;
    final at = _changedAt;
    final was = _positionAtChange;
    if (at == null || was == null) return false;
    if (now.difference(at) < grace) return false;
    if (paused) {
      reset();
      return false;
    }
    reset();
    // A live playhead that moved on is a picture that came back.
    return position <= was;
  }
}
