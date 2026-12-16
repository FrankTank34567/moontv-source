/// What a drop out of `playing` from the engine means.
/// See [SeekChain.classify].
enum PlayStateChange {
  /// Momentary and not the viewer's doing. Nothing on screen moves.
  blip,

  /// A transport the viewer started is driving the engine. The Play/Pause
  /// glyph follows it; the overlay's stage does not.
  transport,

  /// The viewer pressed pause. The glyph follows it and the tray comes out.
  pause,
}

/// What a playback host knows about the seek it has just asked for, so that
/// the engine's own reports over the next few hundred milliseconds are read
/// correctly.
///
/// One fact, two readers.
///
/// **Where the next relative seek counts from.** Back 10 s and Forward 10 s
/// are relative, and a viewer skipping an advert break presses them in a
/// chain. Counting each press from the engine's published position assumes
/// that position is the same axis the press before it asked for, and on a
/// recorded software session it is not: the tvOS wrapper holds the *corrected*
/// seek target in `currentTime` until the master clock ticks again
/// (`AetherPlayerWrapper.swift`, "currentTime holds the seek target while
/// sourceTime tracks the rendered frame"), and that correction is on the
/// source axis. Measured from the owner's log 2026-09-13: a press that asked
/// for 1579.02 s was corrected to 1579.27 s for the engine, and the next
/// press read 1579.27 s back and asked for 1589.27 s. A quarter of a second
/// per press on a remuxed file, and the whole offset per press on anything
/// with a real one. So a chained press counts from what the press before it
/// asked for, which is a number this host chose and nothing can corrupt.
///
/// **Whether the engine dropping out of `playing` is the viewer pausing.**
/// It is not, during a seek: the wrapper reports `.seeking` as `.buffering`
/// and `isPlaying` is `state == .playing`, so every seek publishes
/// playing=false then playing=true. Read as a pause that pulled the tray out
/// and put it straight back, which is the drawer the owner saw "jump up then
/// down" on every press.
///
/// Both windows are short on purpose. Once they lapse the engine's own
/// answers are the truth again, which is what they are for.
class SeekChain {
  SeekChain({
    this.chainWindow = const Duration(milliseconds: 1500),
    this.settleWindow = const Duration(milliseconds: 600),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  /// How long one press stays the base for the next.
  ///
  /// Long enough to cover a hold's 250 ms repeat and a deliberate re-press,
  /// short enough that a viewer who stops pressing and watches for a moment
  /// is counted from where the programme has actually got to.
  final Duration chainWindow;

  /// How long a seek this host issued could still be moving the engine, and
  /// so how long a `playing == false` is the seek rather than the viewer.
  ///
  /// The tvOS state channel polls every 250 ms, so this is a little over two
  /// polls: enough that the drop is never mistaken for a pause, short enough
  /// that a Pause pressed straight after a skip is still honoured promptly.
  final Duration settleWindow;

  final DateTime Function() _clock;

  Duration? _target;
  DateTime? _issuedAt;

  /// The host has just asked the engine to go to [target].
  void issued(Duration target) {
    _target = target;
    _issuedAt = _clock();
  }

  /// Forget the chain: the item changed, or playback is over.
  void reset() {
    _target = null;
    _issuedAt = null;
  }

  /// Where a relative seek should count from, given what the engine says.
  Duration baseFrom(Duration enginePosition) {
    final target = _target;
    if (target == null || _ageExceeds(chainWindow)) return enginePosition;
    return target;
  }

  /// True while the last seek could still be moving the engine.
  bool get isSettling => _issuedAt != null && !_ageExceeds(settleWindow);

  /// What the engine dropping out of `playing` actually means.
  ///
  /// Three different things arrive on one boolean, and only one of them is
  /// the viewer:
  ///
  ///  - a **blip**: a seek, or a stall. The engine reports `.seeking` as
  ///    `.buffering` and `isPlaying` is `state == .playing`, so every seek
  ///    publishes false and then true. Nothing on screen may move, not even
  ///    the Play/Pause glyph, or a held Forward 10 s flickers it four times a
  ///    second. [isSettling] is the second half of the test, so the answer
  ///    does not depend on the order two streams happen to be delivered in.
  ///  - a **transport** the viewer started: a stepped scan pauses the engine
  ///    and moves the picture by timed seeks
  ///    (`TransportScanner._startStepping`). The glyph tells the truth,
  ///    because Play during a scan really does return to 1x; but the drawer
  ///    must not move, because the viewer asked to rewind, not to pause.
  ///  - a **pause**: the viewer pressed pause. Everything moves.
  PlayStateChange classify({
    required bool engineBuffering,
    required bool transportDriving,
  }) {
    if (engineBuffering || isSettling) return PlayStateChange.blip;
    if (transportDriving) return PlayStateChange.transport;
    return PlayStateChange.pause;
  }

  bool _ageExceeds(Duration window) {
    final at = _issuedAt;
    if (at == null) return true;
    return _clock().difference(at) > window;
  }
}
