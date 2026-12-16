/// House sync's shared clock (the server scripts the design notes
/// section 2): the Jellyfin server's clock as this screen reads it, to a few
/// milliseconds.
///
/// The app's `ServerClock` reads the HTTP `Date` header, whole seconds, which
/// is fine for CALM!'s minutes and useless for keeping two pictures within a
/// tenth of a second. So house sync asks the plugin's `HouseSync/Time` and
/// does what NTP does with one server:
///
///  * one sample: t0 (here, before), Rx and Tx (the server's receive and send
///    times), t3 (here, after); offset = ((Rx - t0) + (Tx - t3)) / 2, round
///    trip = (t3 - t0) - (Tx - Rx);
///  * a sample with a negative round trip or one over [maxRoundTripMs] is
///    dropped (a stalled answer says nothing about the clock);
///  * the offset in use is the one of the smallest round trip of the last
///    [keep] (NTP's clock filter); its error is at most half that round trip;
///  * an offset that moves more than [stepMs] from the one in use is a clock
///    step on either side: the samples before it are forgotten.
///
/// "Here" is a monotonic clock ([localMs]: the wall clock at creation plus a
/// stopwatch), so a device whose own clock is set while a sync runs moves
/// nothing.
library;

import 'dart:math' as math;

class HouseClockSample {
  const HouseClockSample({required this.offsetMs, required this.roundTripMs});

  /// Server minus here.
  final int offsetMs;
  final int roundTripMs;
}

class HouseClock {
  HouseClock({int Function()? localMs}) : _localMs = localMs ?? _monotonic();

  static const int keep = 8;
  static const int maxRoundTripMs = 1000;
  static const int stepMs = 250;

  final int Function() _localMs;
  final List<HouseClockSample> _samples = <HouseClockSample>[];
  HouseClockSample? _best;

  static int Function() _monotonic() {
    final base = DateTime.now().toUtc().millisecondsSinceEpoch;
    final watch = Stopwatch()..start();
    return () => base + watch.elapsedMilliseconds;
  }

  /// This screen's monotonic time, ms.
  int localMs() => _localMs();

  /// Whether at least one sample has been taken.
  bool get synced => _best != null;

  /// Server minus here, ms (0 before the first sample).
  int get offsetMs => _best?.offsetMs ?? 0;

  /// The most the offset can be wrong by, ms; null before the first sample.
  int? get errorMs => _best == null ? null : (_best!.roundTripMs + 1) ~/ 2;

  int get sampleCount => _samples.length;

  /// The server's time now, ms since 1970 UTC.
  int serverNowMs() => localMs() + offsetMs;

  int toServer(int localMs) => localMs + offsetMs;

  int toLocal(int serverMs) => serverMs - offsetMs;

  /// Takes one exchange. False when it was dropped.
  bool addSample({
    required int t0,
    required int rx,
    required int tx,
    required int t3,
  }) {
    final roundTrip = (t3 - t0) - (tx - rx);
    if (roundTrip < 0 || roundTrip > maxRoundTripMs || tx < rx) return false;
    final offset = ((rx - t0) + (tx - t3)) ~/ 2;
    final best = _best;
    if (best != null && (offset - best.offsetMs).abs() > stepMs) {
      // A step: only a step if the new sample is a good one; a slow answer
      // that disagrees is more likely the answer than the clock.
      if (roundTrip <= math.max(best.roundTripMs * 2, 40)) {
        _samples.clear();
      } else {
        return false;
      }
    }
    _samples.add(HouseClockSample(offsetMs: offset, roundTripMs: roundTrip));
    while (_samples.length > keep) {
      _samples.removeAt(0);
    }
    _best = _samples.reduce((a, b) => b.roundTripMs < a.roundTripMs ? b : a);
    return true;
  }

  /// Forgets everything (the sync ended).
  void reset() {
    _samples.clear();
    _best = null;
  }
}
