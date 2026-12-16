import 'dart:async';

import 'appletv_preview_player.dart';

/// Notices a full-screen trailer that has stopped moving on its own.
///
/// WHY (the owner, 2026-11-13: "playback froze on me on the long voyage trailer"):
/// YouTube stopped serving the trailer's files after about a minute, the
/// player ran out of picture and sat there, and nothing on the trailer
/// screen noticed. The picture stayed frozen until Back was pressed.
///
/// The trailer screen has no pause: once the picture has been asked to
/// play, anything but `playing` that lasts [patience] is a stall (waiting
/// for data that is not coming, stalled, or paused by the player itself
/// after a fault). [onStalledOut] is then called once, with the last
/// position the player reported and the state it was stuck in. A `playing`
/// state in the meantime calls it off. [canAct] is asked first: while it
/// says no (the app is not in front, where the system pauses players
/// itself) the watch waits another [patience] instead.
class TrailerStallWatch {
  TrailerStallWatch({
    required this.onStalledOut,
    this.patience = const Duration(seconds: 10),
    bool Function()? canAct,
  }) : _canAct = canAct ?? _always;

  static bool _always() => true;

  final void Function(Duration? position, String state) onStalledOut;
  final Duration patience;
  final bool Function() _canAct;

  Timer? _timer;
  bool _armed = false;
  bool _done = false;
  bool _played = false;
  String _state = 'starting';
  Duration? _position;

  /// The last position the player reported, if any.
  Duration? get lastPosition => _position;

  /// Whether the picture has played at all since [arm].
  bool get hasPlayed => _played;

  /// The last state the player reported.
  String get state => _state;

  /// Starts watching: the picture has been asked to play. Until the player
  /// says `playing`, the same [patience] applies as to a stall later on.
  void arm() {
    if (_done) return;
    _armed = true;
    if (_state != 'playing') _start();
  }

  void onState(AppleTvPreviewState s) {
    if (_done) return;
    _state = s.state;
    if (s.position != null) _position = s.position;
    if (s.isPlaying) {
      _played = true;
      _timer?.cancel();
      _timer = null;
      return;
    }
    if (_armed) _start();
  }

  /// No more calls: the trailer ended, was closed, or is being replaced.
  void stop() {
    _done = true;
    _timer?.cancel();
    _timer = null;
  }

  void _start() {
    _timer ??= Timer(patience, _fire);
  }

  void _fire() {
    _timer = null;
    if (_done || _state == 'playing') return;
    if (!_canAct()) {
      _start();
      return;
    }
    _done = true;
    onStalledOut(_position, _state);
  }
}
