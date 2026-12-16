import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

/// What this app knows about opening live channels right now: which antenna
/// channels have just failed for want of a signal, and how many live stream
/// opens it still has out with the server.
///
/// WHY IT EXISTS. the owner, 2026-09-24: *"Tuning to 16 still locks up the live tv
/// player and I can't tune to any other channel."* Channel 16 was off the air
/// (the HDHomeRun gave 0 bytes in 8 s to a direct request for v16.1 the same
/// night). That was not the app's fault. Making every other channel unusable
/// was, and the server log shows how (jellyfin20260925.log, 00:06:43 to
/// 00:08:14 local time):
///
///  * Jellyfin opens live streams ONE AT A TIME. Each open of a channel 16
///    sub-channel waited 10.0 s for bytes that never came (`Zero bytes
///    copied from stream "SharedHttpStream"`, `Error opening tuner`), and the
///    next open in the queue started the instant it failed.
///  * The app had put five of those in the queue: guide previews for N.2 and
///    N.4 as the highlight passed them, the tune to N.1, and a repeat of
///    every one of them after each 500. A tune to N.1 then waited 25 s and a
///    tune to N.1 never answered inside its 20 s.
///
/// So this keeps two things the host consults before it asks the server for
/// anything: [remembersNoSignal] (do not ask again for a channel that has just
/// shown it has no signal) and [openInFlight] (do not add a preview to the
/// queue while an open is still with the server).
///
/// One shared instance, because the server's queue outlives any one screen:
/// a viewer who leaves live TV and comes straight back is behind the same
/// open, and the channel is just as dead.
class LiveChannelHealth {
  LiveChannelHealth({DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static LiveChannelHealth _instance = LiveChannelHealth();

  /// The shared instance the live TV host uses.
  static LiveChannelHealth get instance => _instance;

  /// A fresh instance for a test, optionally on a test clock.
  @visibleForTesting
  static void debugReset({DateTime Function()? clock}) {
    _instance = LiveChannelHealth(clock: clock);
  }

  /// How long a channel that failed for want of a signal is taken at its
  /// word. FIVE MINUTES, and both sides of it are costed:
  ///
  ///  * What a dead channel costs every time it is asked for: 10.0 s of the
  ///    server's single live-stream queue, measured on all eight dead opens in
  ///    the 2026-09-25 log, during which every other open in the house waits.
  ///    Asking once per five minutes caps that at 2 s a minute (about 3 % of
  ///    the queue) from this television, however often the viewer scrolls
  ///    past it or picks it.
  ///  * What remembering costs when the channel comes back: a preview of it
  ///    shows the channel card, and a tune to it says "no signal" at once,
  ///    until the five minutes are up. "Try again" on that notice always
  ///    asks the server for real, so the viewer is never locked out by it.
  ///  * Five minutes covers the whole of the episode that prompted this: it
  ///    ran 81 s from the first preview of N.2 to the last tune that ran out
  ///    of time (22:06:43 to 22:08:04 local time in the device's report).
  ///
  /// Channel 16 had been off the air since at least 2026-09-19 (the owner's
  /// reports on the 19th, 20th, 21st and 24th), so a longer memory would have
  /// been right for this outage. It is not longer because an outage that ends
  /// should be noticed without anybody pressing anything.
  static const Duration memory = Duration(minutes: 5);

  /// A failure that took at least this long, with a server fault, is a
  /// channel with no signal and not a busy or refused request.
  ///
  /// From the same log: all eight dead opens ran 10.00 to 10.01 s from
  /// `Opening "SharedHttpStream"` to `Error opening tuner`, and the app's
  /// clock can only see more than that (the request leaves before the server
  /// starts and the answer lands after it ends). All nine healthy opens that
  /// night took 0.31 to 1.21 s. Nine seconds sits below every dead open and
  /// far above every healthy one.
  static const Duration noSignalFloor = Duration(seconds: 9);

  /// A refusal that came back inside this is the server saying no before it
  /// spent any time on a tuner, which is the one kind of failure worth
  /// asking about a second time (a tuner the outgoing channel was still
  /// letting go of). Three seconds is more than twice the slowest healthy
  /// open measured (1.21 s) and less than a third of a dead one (10.0 s), so
  /// a second attempt at something that failed this fast cannot be a second
  /// dead open of the same kind.
  static const Duration quickRefusal = Duration(seconds: 3);

  final DateTime Function() _clock;
  final Map<String, DateTime> _noSignalSince = <String, DateTime>{};

  /// The time on this instance's clock. An open is timed with it (not a
  /// [Stopwatch]) so that a test driving fake time sees the same ten seconds
  /// the server takes.
  DateTime now() => _clock();

  /// The part of an antenna channel number that names the broadcast, "16"
  /// for "N.1", or null for a channel that is not off the antenna.
  ///
  /// The sub-channels of one number share one broadcast, so one of them
  /// failing for want of a signal is all of them failing: measured the same
  /// night, N.1, N.2 and N.4 each gave zero bytes for 10 s.
  static String? broadcastNumber(String? channelNumber) {
    final number = channelNumber?.trim() ?? '';
    final dot = number.indexOf('.');
    if (dot <= 0) return null;
    return number.substring(0, dot);
  }

  /// True when [error], thrown after [took], is a channel with no signal: the
  /// server tried to open it and answered with a fault after at least
  /// [noSignalFloor]. A quick fault is a busy or refused request; a timeout
  /// says nothing about the channel.
  static bool isNoSignal(Object error, Duration took) =>
      error is LiveStreamOpenException &&
      error.isServerFault &&
      took >= noSignalFloor;

  /// True when [error], thrown after [took], may be asked about once more.
  /// Only a quick refusal qualifies; anything that held the server's queue
  /// for longer, and anything that never got an answer, is not repeated.
  static bool mayAskAgain(Object error, Duration took) {
    if (took >= quickRefusal) return false;
    if (error is LiveStreamOpenException && error.statusCode == null) {
      return false;
    }
    return true;
  }

  /// Remembers that the channel numbered [channelNumber] has no signal. A
  /// channel that is not off the antenna is not remembered: nothing has been
  /// measured about how an internet channel fails.
  void noteNoSignal(String? channelNumber) {
    final key = broadcastNumber(channelNumber);
    if (key == null) return;
    _noSignalSince[key] = _clock();
  }

  /// The channel opened, so whatever was remembered about its broadcast is
  /// out of date.
  void noteOpened(String? channelNumber) {
    final key = broadcastNumber(channelNumber);
    if (key != null) _noSignalSince.remove(key);
  }

  /// Forgets what is remembered, for "Try again", which always asks.
  void forget(String? channelNumber) => noteOpened(channelNumber);

  /// True while the channel's broadcast is remembered as having no signal.
  bool remembersNoSignal(String? channelNumber) =>
      noSignalAge(channelNumber) != null;

  /// How long ago the broadcast was found to have no signal, or null when
  /// that is not remembered (never, or longer ago than [memory]).
  Duration? noSignalAge(String? channelNumber) {
    final key = broadcastNumber(channelNumber);
    if (key == null) return null;
    final since = _noSignalSince[key];
    if (since == null) return null;
    final age = _clock().difference(since);
    if (age >= memory) {
      _noSignalSince.remove(key);
      return null;
    }
    return age;
  }

  final ValueNotifier<int> _opensInFlight = ValueNotifier<int>(0);

  /// How many live stream opens this app has out with the server. Counts a
  /// request until the server answers it, not until the screen stops
  /// waiting: a request the screen gave up on is still in the server's
  /// queue, in front of whatever is asked next.
  ValueListenable<int> get opensInFlight => _opensInFlight;

  bool get openInFlight => _opensInFlight.value > 0;

  /// Counts [open] as in flight until it completes either way, and returns
  /// it unchanged. Its errors still reach whoever awaits it.
  Future<T> trackOpen<T>(Future<T> open) {
    _opensInFlight.value++;
    void done() {
      if (_opensInFlight.value > 0) _opensInFlight.value--;
    }

    unawaited(open.then<void>((_) => done(), onError: (Object _) => done()));
    return open;
  }
}
