import 'package:flutter/foundation.dart';

/// Keeps an internet channel's picture far enough behind the newest data
/// that it plays smoothly, when the channel's source delivers in bursts.
///
/// the owner, 2026-09-27 00:25 local time: *"Can anything be done to stabilize the Iptv
/// channels? Bigger buffer for them? The Air Force game stutters every
/// couple seconds"*.
///
/// WHAT WAS MEASURED THAT NIGHT (.spec/IPTV-LIVE-OFFSET-2026-09-27.md): the
/// internet channel's source hands over about ten seconds of programme at
/// once and then nothing for about ten seconds (the recording on the server
/// grew by 4 to 5 MB once every ~10 s and by nothing in between). The
/// player had been put at the live edge, which on the loopback route is
/// three target durations (9 s) short of the newest data, so it ran dry a
/// second or so before every delivery: `playbackStalled`, a second or three
/// of buffering, play, and the same again ten seconds later. Nothing in the
/// app or the engine knew that this source needed more than 9 s of cushion.
///
/// THE SAME LOG ALSO SAYS THE CUSHION IS NOT THE WHOLE STORY. The picture
/// kept stalling about 7 to 9 s after each delivery even once it had fallen
/// 5 to 11 s behind the published edge (14 to 20 s behind the newest data
/// the player had been told about), and every cycle carried an HTTP 503 on
/// the player's held playlist request: the engine holds that request for 3
/// target durations (9 s) and the source's gap is 10 s. The engine already
/// sizes the target duration from the observed delivery pattern for the
/// sources it fetches itself (AetherEngine#167); for this one it had no
/// signal. So the remedy has two parts, and the one that matters most on
/// the loopback route is the engine's:
///
///  * It measures the delivery pattern at run time from the live edge the
///    engine publishes four times a second ([LiveEdgeCadenceMeter]): how long
///    the edge stands still between deliveries. A smooth source moves it
///    every second or two; the measured internet source every ten.
///  * The first time an internet channel runs dry at the newest data
///    (buffering, not caused by a seek, less than one delivery behind the
///    edge) with a bursty source, the channel's delivery interval is
///    remembered for the rest of the app's run and, where the live host can
///    ([reopenHandler]), the stream is reopened once with it: the engine then
///    seals a target duration of at least that interval into the first
///    playlist (`LoadOptions.liveTargetDurationFloorSeconds`), so the player
///    joins three deliveries behind the newest data (30 s for a 10 s source),
///    its playlist request is held long enough to see the next delivery, and
///    it expects a playlist that moves every ten seconds. One short visible
///    hold instead of a stutter every ten seconds. Every later tune to the
///    channel is opened that way from the start ([targetDurationHintSeconds]).
///  * On a stream already opened that way (or where no reopen is possible)
///    it steps the picture back instead: to a HOLD, [holdFor], two deliveries
///    plus [margin] behind the edge (25 s for a 10 s source, never less than
///    [minimumHold]). When it runs dry at the hold, the hold doubles and the
///    picture is put at the new one, up to [maximumHold]; at that, the picture
///    is left to the player (until 2026-11-28 the hold grew by one delivery
///    and the picture moved only that far: four jumps in four minutes on a
///    source that kept outrunning it).
///  * While a hold is in force the Live control lands at it ("as close to
///    live as plays smoothly") and the bar calls anything within [liveZone]
///    of the edge Live. With no hold, Live is the engine's edge, which on a
///    stream opened with the interval is already three deliveries back.
///
/// Antenna channels are left exactly as they were: an antenna channel's
/// number has a dot in it (`LiveTvGuideViewModel.isOverTheAir`), and a
/// session begun for one is disabled outright.
///
/// WHY IT WAITS FOR A STALL BEFORE ACTING ON A CHANNEL IT HAS NOT SEEN: the
/// edge the engine publishes is not the same distance from the newest data
/// on every route. On the loopback route it is 3 target durations short of
/// it; on the route where the player fetches the channel's own playlist
/// itself it is 3 of the SOURCE's target durations short, 30 s for a 10 s
/// source, which already plays smoothly. A bursty edge alone therefore does
/// not say the picture is in danger, and acting on it would push a smooth
/// channel half a minute further behind for nothing. A stall at the newest
/// data does say it.
///
/// THE CUSHION, ON EVERY LIVE CHANNEL (the owner 2026-12-01, the A19 on Ship
/// Watch: "The TV is still going in spurts"; then "Pausing and
/// playing from a little behind smoothed things out"). Everything above
/// acts only on a source whose edge stands still for [burstyGap] or more.
/// A smooth source (a real-time encoder, an antenna, Ship Watch's 2 s
/// segments) played AT its newest data was left there: the player gets each
/// segment or packet just as it is due, any delivery wobble (the remote site
/// measured up to 150 ms) is a hitch, and nothing ever moved the picture
/// back, because a real-time source never builds a cushion by itself and no
/// rule here or in the engine steps a smooth channel away from the edge.
/// Pausing does, which is why "a little behind" played smoothly. So, for
/// every live session, antenna included:
///  * The picture is kept [liveCushion] of programme short of the newest
///    data the engine holds (`bufferedAhead`, on both routes: the software
///    ring's newest packet; AVPlayer's buffer plus the segment cache above
///    it). Seen starved ([starvedAhead] or less ahead, twice in
///    [starvedWindow], or buffering there for [stallPersistence]) it is put
///    back to the cushion once, by a seek of at most [liveCushion]: never
///    by a change of speed. Bounded by [maxCushionSteps] and
///    [cushionCooldown].
///  * Live lands [liveCushion] short of the newest data where the engine's
///    own edge is closer to it than that (the software route, whose edge IS
///    the newest packet). On the AVPlayer route the edge is already three
///    target durations short of it and Live is unchanged.
///  * The bar calls the cushion Live ([liveZone]).
/// A place far behind live (CALM!'s three minutes, a rewind) has plenty
/// ahead and is never touched.
///
/// Pure: no timers, no platform calls. [onTick] answers with the step to
/// take and the backend takes it.
class LiveDeliveryOffset {
  LiveDeliveryOffset();

  /// The app's one: the live host begins and ends sessions on it and the
  /// Apple TV backend (itself a singleton) feeds it. Kept off the backend's
  /// interface so a host driven by a stand-in backend needs nothing new.
  static final LiveDeliveryOffset shared = LiveDeliveryOffset();

  /// A source whose edge stands still this long, twice in the meter's
  /// window, delivers in bursts. A smooth source (antenna, a real-time
  /// transcode) moves the edge at least every segment, two or three seconds
  /// at the most on the routes this app plays.
  static const Duration burstyGap = Duration(seconds: 5);

  /// Added on top of two deliveries in [holdFor], for a delivery that comes
  /// a little late.
  static const Duration margin = Duration(seconds: 5);

  /// The least hold a bursty channel is given, whatever its measured gap.
  static const Duration minimumHold = Duration(seconds: 15);

  /// The most: past a minute and a half behind, a channel is not live in any
  /// sense a viewer would recognise, and a source that needs more than that
  /// is failing rather than bursting.
  static const Duration maximumHold = Duration(seconds: 90);

  /// How long the picture has to be buffering before it counts as having run
  /// dry. A seek the backend did not see (a scrub on the player screen) can
  /// show buffering for a moment; a real stall at the frontier lasts until
  /// the next delivery.
  static const Duration stallPersistence = Duration(seconds: 1);

  /// Buffering this soon after a seek is the seek, not the source.
  static const Duration afterSeekQuiet = Duration(seconds: 4);

  /// Steps back one session may take before it leaves the picture alone.
  static const int maxStepsPerSession = 6;

  /// How long after the picture starts a remembered channel may still be put
  /// at its hold. Past this, a landing would be a jump in the middle of
  /// watching; the stall rule looks after it instead.
  static const Duration placementPatience = Duration(seconds: 20);

  /// A remembered channel that has played smoothly this long is forgotten
  /// (its source stopped bursting), so the next tune starts near live again.
  static const Duration forgetAfterSmooth = Duration(seconds: 150);

  /// THE CUSHION: how much programme the picture keeps short of the newest
  /// data on every live channel (see the class comment).
  static const Duration liveCushion = Duration(seconds: 3);

  /// This little or less ahead of the playhead is starved: the next frame
  /// arrives about when it is due.
  static const Duration starvedAhead = Duration(milliseconds: 500);

  /// Two starvations this close together are a picture sitting at the edge,
  /// not one late delivery.
  static const Duration starvedWindow = Duration(seconds: 20);

  /// The most times one session is put back to the cushion, and how far
  /// apart.
  static const int maxCushionSteps = 3;
  static const Duration cushionCooldown = Duration(seconds: 30);

  /// The distance behind the edge a bursty source plays smoothly at: two
  /// deliveries plus [margin], within [minimumHold]..[maximumHold].
  static Duration holdFor(Duration gap) {
    // Read four times a second, a ten second gap measures 9.75 s; whole
    // seconds, rounded up, are what the source actually does.
    final whole = Duration(seconds: (gap.inMilliseconds / 1000).ceil());
    final raw = whole * 2 + margin;
    if (raw < minimumHold) return minimumHold;
    if (raw > maximumHold) return maximumHold;
    return raw;
  }

  static final Map<String, ({Duration gap, Duration hold})> _remembered = {};

  /// What this app run has learned about a channel, or null.
  @visibleForTesting
  static ({Duration gap, Duration hold})? rememberedFor(String channelKey) =>
      _remembered[channelKey];

  /// Tests start from nothing learned.
  @visibleForTesting
  static void forgetAll() => _remembered.clear();

  final LiveEdgeCadenceMeter meter = LiveEdgeCadenceMeter();

  /// Reopens the current stream at live, set by the live host while it is
  /// up. A reopen begins a new session, which reads the interval this one
  /// learned ([targetDurationHintSeconds]). Null: steps back instead.
  Future<void> Function()? reopenHandler;

  bool _enabled = false;

  /// A live session of any kind (antenna included): the cushion applies.
  bool _live = false;
  String? _channel;

  /// THE CUSHION's state. [_edgeBare]: whether the engine's edge was last
  /// seen closer to the newest data than [liveCushion] (null: not known).
  bool? _edgeBare;
  bool _wasStarved = false;
  DateTime? _starvedSince;
  final List<DateTime> _starvations = <DateTime>[];
  int _cushionSteps = 0;
  DateTime? _lastCushionStepAt;

  /// This session was opened with a learned delivery interval.
  bool _hinted = false;
  bool _reopenAsked = false;

  /// The session's hold behind the edge; zero while none is needed.
  Duration _hold = Duration.zero;

  /// The delivery gap the hold was sized from.
  Duration? _gap;

  bool _sawNotPlaying = false;
  DateTime? _playStartedAt;
  DateTime? _stallSince;
  DateTime? _quietUntil;
  DateTime? _lastStepAt;
  DateTime? _lastFrontierStallAt;
  int _steps = 0;
  bool _placementPending = false;

  /// True once the viewer has been put at the full hold (a landing or the
  /// Live control) since the last step. A stall at the frontier after that
  /// means the hold is not enough, and it grows by one delivery.
  bool _atFullHold = false;

  bool get enabled => _enabled;
  String? get channel => _channel;

  /// The delivery interval this run has learned for the session's channel,
  /// in whole seconds, for the engine to seal into the stream's target
  /// duration (`LoadOptions.liveTargetDurationFloorSeconds`). Null for an
  /// antenna channel and for any channel not learned as bursty.
  double? get targetDurationHintSeconds {
    final key = _channel;
    if (!_enabled || key == null) return null;
    final gap = _remembered[key]?.gap;
    if (gap == null) return null;
    return (gap.inMilliseconds / 1000).ceilToDouble();
  }

  /// How far behind the edge the viewer is kept; zero when nothing is held
  /// (every antenna channel, and an internet channel that plays smoothly).
  Duration get hold => _enabled ? _hold : Duration.zero;

  /// On top of the longest stillness in [edgeSlack], for a delivery that
  /// comes later than any seen.
  static const Duration edgeSlackMargin = Duration(seconds: 2);

  /// How far a place measured from this session's live edge can be off
  /// through no move of the player: the longest the edge has stood still
  /// between deliveries in the meter's window, plus [edgeSlackMargin], and
  /// never more than [maximumHold]. Zero
  /// for an antenna channel, with no session, and for a source that moves
  /// its edge at least every [burstyGap].
  ///
  /// For whoever compares screens by "how far behind live" (house sync's
  /// edge axis): the edge of a bursty internet channel stands still and then
  /// leaps a delivery, so that distance is a sawtooth as tall as the
  /// delivery while the picture plays evenly.
  Duration edgeSlack(DateTime now) {
    if (!_enabled) return Duration.zero;
    final longest = meter.longestStillness(now);
    if (longest == null || longest < burstyGap) return Duration.zero;
    // The stillness still going counts, so an edge that has stopped (a
    // stalled source) would make this grow without limit, and inside it
    // house sync neither corrects a screen nor reads a viewer's seek. No
    // delivery is taken to come later than the longest hold there is.
    final slack = longest + edgeSlackMargin;
    return slack > maximumHold ? maximumHold : slack;
  }

  /// How far behind the edge still counts as Live. The edge jumps by a
  /// delivery at a time, so a viewer held [hold] behind it is anywhere from
  /// [hold] to [hold] plus one delivery behind; two seconds on top is the
  /// engine's own tolerance. Zero while nothing is held.
  Duration get liveZone {
    final h = hold;
    if (h <= Duration.zero) {
      // THE CUSHION: where Live puts the picture is Live.
      return _live && _edgeBare == true
          ? liveCushion + const Duration(seconds: 2)
          : Duration.zero;
    }
    return h + (_gap ?? Duration.zero) + const Duration(seconds: 2);
  }

  /// A new tune (a channel, or a recording joined from one). [internet] is
  /// false for an antenna channel, which turns all of this off for the
  /// session. A channel this run has already learned about starts with its
  /// hold, and is put there as soon as the picture starts.
  void beginSession({required String? channelKey, required bool internet}) {
    _enabled = internet && channelKey != null;
    _live = channelKey != null;
    _channel = channelKey;
    _edgeBare = null;
    _wasStarved = false;
    _starvedSince = null;
    _starvations.clear();
    _cushionSteps = 0;
    _lastCushionStepAt = null;
    meter.reset();
    _sawNotPlaying = false;
    _playStartedAt = null;
    _stallSince = null;
    _quietUntil = null;
    _lastStepAt = null;
    _lastFrontierStallAt = null;
    _steps = 0;
    _atFullHold = false;
    _reopenAsked = false;
    final known = channelKey == null ? null : _remembered[channelKey];
    _hinted = _enabled && known != null;
    if (_enabled && known != null) {
      _hold = known.hold;
      _gap = known.gap;
      _placementPending = known.hold > Duration.zero;
    } else {
      _hold = Duration.zero;
      _gap = null;
      _placementPending = false;
    }
  }

  /// No live host: nothing is held and no tick is acted on.
  void endSession() {
    _enabled = false;
    _live = false;
    _channel = null;
    _hold = Duration.zero;
    _gap = null;
    _placementPending = false;
    meter.reset();
  }

  /// Any seek: the buffering that follows is the seek's. Never shortens a
  /// longer quiet already running ([noteTrackChange]).
  void noteSeek(DateTime now) {
    final until = now.add(afterSeekQuiet);
    final current = _quietUntil;
    if (current == null || current.isBefore(until)) _quietUntil = until;
    _stallSince = null;
  }

  /// How long a soundtrack change keeps the cushion and the hold standing
  /// back ([noteTrackChange]): a reopen's rejoin plus its startup cushion.
  static const Duration afterTrackChangeQuiet = Duration(seconds: 12);

  /// The viewer changed soundtrack (stereo to 5.1, a language). On the
  /// software route the engine changes it in place and nothing moves; on the
  /// loopback route it reopens the stream, and whatever that does to the
  /// buffer is the reopen's: never a starvation, never a step, never counted
  /// toward [maxCushionSteps] (the owner 2026-12-02: "it should just change where
  /// you are").
  void noteTrackChange(DateTime now) {
    final until = now.add(afterTrackChangeQuiet);
    final current = _quietUntil;
    if (current == null || current.isBefore(until)) _quietUntil = until;
    _stallSince = null;
    _starvedSince = null;
    _starvations.clear();
    _wasStarved = false;
  }

  /// The viewer was put at the full hold (the Live control, or a joined
  /// recording's landing at live).
  void notePlaced(DateTime now) {
    noteSeek(now);
    _placementPending = false;
    _atFullHold = true;
  }

  /// Where Live puts the viewer: [hold] behind [edge], inside the ring
  /// (two seconds after [seekableStart]). With no hold, THE CUSHION:
  /// [liveCushion] short of [newest] (the newest data the engine holds) when
  /// the engine's edge is closer to it than that. Null otherwise, which
  /// leaves Live to the engine's own edge.
  Duration? liveTarget({
    required Duration edge,
    Duration? seekableStart,
    Duration? newest,
  }) {
    final h = hold;
    if (h <= Duration.zero) {
      if (!_live || newest == null) return null;
      if (newest - edge >= liveCushion) return null;
      return _insideRing(newest - liveCushion, seekableStart);
    }
    return _insideRing(edge - h, seekableStart);
  }

  /// Whether [liveTarget] answered with the cushion rather than a hold.
  bool get liveTargetIsCushion => _live && hold <= Duration.zero;

  static Duration _insideRing(Duration target, Duration? seekableStart) {
    if (seekableStart == null) return target;
    final floor = seekableStart + const Duration(seconds: 2);
    return target < floor ? floor : target;
  }

  /// One reading of the live window. Answers the step to take, or null.
  LiveOffsetStep? onTick(LiveOffsetTick t) {
    if (!_live) return null;
    // A tune always passes through a moment of not playing (the old stream
    // is released before the new one opens); readings before that are the
    // last session's.
    if (!t.isPlaying) _sawNotPlaying = true;
    if (_playStartedAt == null) {
      if (!t.isPlaying || !_sawNotPlaying) return null;
      _playStartedAt = t.now;
      meter.reset();
    }
    final quiet = _quietUntil != null && t.now.isBefore(_quietUntil!);
    if (!_enabled) return _cushionStep(t, quiet);
    meter.add(t.now, t.edge);

    final lag = t.edge - t.position;
    final measured = meter.deliveryGap(t.now);
    // Bursty is decided on two stillnesses, the one still going included.
    // How much a delivery is, is read from how far the edge jumps when one
    // lands after a stillness: a stall caught five seconds into a ten second
    // stillness is sized as ten, and the arbitrary stillness between the
    // tune and the first delivery does not size it at all.
    final Duration? bursty;
    if (measured != null && measured >= burstyGap) {
      final size = meter.typicalDelivery(t.now, afterStillness: burstyGap);
      bursty = size != null && size > measured ? size : measured;
    } else {
      bursty = null;
    }
    final gap = bursty ?? _gap;

    // Running dry at the newest data: buffering that is not a seek's, less
    // than one delivery behind the edge (on the loopback route the picture
    // runs past the published edge before it stops, so this is negative).
    if (t.isBuffering && !t.scanning && !quiet) {
      _stallSince ??= t.now;
    } else {
      _stallSince = null;
    }
    final frontier = lag < (gap ?? burstyGap);
    final stalled = _stallSince != null &&
        t.now.difference(_stallSince!) >= stallPersistence &&
        frontier;
    if (stalled) _lastFrontierStallAt = t.now;

    _maybeForget(t.now, measured);

    // A channel learned earlier in this run: put the picture at its hold as
    // soon as the ring has room for it.
    if (_placementPending) {
      final played = t.now.difference(_playStartedAt!);
      if (played > placementPatience) {
        _placementPending = false;
      } else if (lag >= _hold - const Duration(seconds: 3)) {
        _placementPending = false;
        _atFullHold = true;
      } else if (!quiet && !t.scanning) {
        final target = _insideRing(t.edge - _hold, t.seekableStart);
        // Worth a jump only when it buys a real cushion; a ring too short
        // for it yet grows on the next ticks.
        if (target <= t.position - const Duration(seconds: 5)) {
          _placementPending = false;
          _atFullHold = true;
          _quietUntil = t.now.add(afterSeekQuiet);
          return LiveOffsetStep(
            target,
            'landing ${_hold.inSeconds}s behind the edge (this channel '
            'delivers every ${_gap?.inSeconds}s)',
          );
        }
      }
    }

    // No delivery pattern measured, and none learned: a smooth source, kept
    // at THE CUSHION.
    if (gap == null || (bursty == null && _hold <= Duration.zero)) {
      return _cushionStep(t, quiet);
    }
    if (_steps >= maxStepsPerSession || quiet || t.scanning) return null;
    final cooldown =
        gap > const Duration(seconds: 8) ? gap : const Duration(seconds: 8);
    if (_lastStepAt != null && t.now.difference(_lastStepAt!) < cooldown) {
      return null;
    }
    // It ran dry now, or it did a moment ago before the pattern was known
    // and is still at the frontier, so the next delivery will be late too.
    final recentStall = _lastFrontierStallAt != null &&
        t.now.difference(_lastFrontierStallAt!) <= const Duration(seconds: 30);
    if (!(stalled || (recentStall && frontier && t.isPlaying))) return null;

    final widest = _gap == null || gap > _gap! ? gap : _gap!;

    // First time on a stream not opened with the interval: learn it and
    // reopen, once. The new session is opened with it.
    final reopen = reopenHandler;
    if (!_hinted && !_reopenAsked && reopen != null && _channel != null) {
      _reopenAsked = true;
      _steps++;
      _lastStepAt = t.now;
      _quietUntil = t.now.add(afterSeekQuiet);
      _stallSince = null;
      _lastFrontierStallAt = null;
      _gap = widest;
      _remembered[_channel!] = (gap: widest, hold: Duration.zero);
      return LiveOffsetStep.reopen(
        'ran dry at the newest data (${lag.inMilliseconds} ms behind the '
        'edge, source delivers every ${gap.inSeconds}s): reopening with a '
        '${(widest.inMilliseconds / 1000).ceil()}s delivery interval',
      );
    }

    // To the full hold, two deliveries and a margin behind the edge.
    // Already there and it still ran dry: the hold was not enough. It
    // doubles (one delivery more at the least), and the picture is put AT
    // the new hold.
    //
    // Until 2026-11-28 this step grew the hold by one delivery and moved the
    // picture one delivery back from where it ran dry, which is one delivery
    // behind the newest data and nowhere near the hold it had just named: a
    // source that had outrun a 25 s hold was given 11 s. On the remote site that
    // evening (Big Ten Network through a growing recording) the picture was
    // jumped back at 17:54:25, 17:55:57, 17:56:31 and 17:58:01 local time, 9 to 16 s
    // each time, and ran dry again after every one.
    //
    // At the longest hold there is nothing further back that is still live:
    // the picture is left to the player, which waits for the source.
    final escalate = _atFullHold && _hold > Duration.zero;
    final Duration nextHold;
    final Duration target;
    if (escalate) {
      if (_hold >= maximumHold) return null;
      final doubled = _hold * 2;
      final grown = _hold + gap;
      final longer = doubled > grown ? doubled : grown;
      nextHold = longer > maximumHold ? maximumHold : longer;
      target = _insideRing(t.edge - nextHold, t.seekableStart);
    } else {
      final sized = holdFor(widest);
      nextHold = _hold > sized ? _hold : sized;
      target = _insideRing(t.edge - nextHold, t.seekableStart);
    }
    // The ring cannot give it room: leave the picture to the player.
    if (target > t.position - const Duration(seconds: 2)) return null;

    final before = _hold;
    _steps++;
    _lastStepAt = t.now;
    _quietUntil = t.now.add(afterSeekQuiet);
    _stallSince = null;
    _lastFrontierStallAt = null;
    _placementPending = false;
    _gap = widest;
    _hold = nextHold;
    _atFullHold = true;
    final key = _channel;
    if (key != null) _remembered[key] = (gap: widest, hold: nextHold);
    return LiveOffsetStep(
      target,
      'ran dry at the newest data (${lag.inMilliseconds} ms behind the '
      'edge, source delivers every ${gap.inSeconds}s): '
      '${escalate ? 'the hold was not enough, to a longer one' : 'back to the hold'}, '
      'step $_steps, hold ${before.inSeconds}s -> ${nextHold.inSeconds}s',
    );
  }

  /// THE CUSHION on one reading: learns whether the engine's edge is bare,
  /// counts starvations, and answers a step back to [liveCushion] when the
  /// picture sits at the newest data. Null with nothing to do, and always
  /// without `bufferedAhead` (a backend that does not send it).
  LiveOffsetStep? _cushionStep(LiveOffsetTick t, bool quiet) {
    final ahead = t.bufferedAhead;
    if (ahead == null) return null;
    final lag = t.edge - t.position;
    // Near the edge, how much newer than the edge the newest data is: under
    // the cushion, the engine's edge is bare and Live needs the cushion.
    if (lag <= liveCushion + const Duration(seconds: 2) &&
        ahead > Duration.zero) {
      _edgeBare = ahead - lag < liveCushion;
    }
    final active = (t.isPlaying || t.isBuffering) && !t.scanning && !quiet;
    final starved = active && ahead <= starvedAhead;
    if (starved && !_wasStarved) {
      _starvations.add(t.now);
    }
    _wasStarved = starved;
    _starvations.removeWhere((at) => t.now.difference(at) > starvedWindow);
    if (starved && t.isBuffering) {
      _starvedSince ??= t.now;
    } else {
      _starvedSince = null;
    }
    if (!starved) return null;
    final sitting = _starvations.length >= 2 ||
        (_starvedSince != null &&
            t.now.difference(_starvedSince!) >= stallPersistence);
    if (!sitting) return null;
    if (_cushionSteps >= maxCushionSteps) return null;
    if (_lastCushionStepAt != null &&
        t.now.difference(_lastCushionStepAt!) < cushionCooldown) {
      return null;
    }
    final target =
        _insideRing(t.position - (liveCushion - ahead), t.seekableStart);
    // The ring cannot give it a real cushion yet: it grows on later ticks.
    if (target > t.position - const Duration(seconds: 1)) return null;
    _cushionSteps++;
    _lastCushionStepAt = t.now;
    _quietUntil = t.now.add(afterSeekQuiet);
    _starvations.clear();
    _starvedSince = null;
    _wasStarved = false;
    return LiveOffsetStep(
      target,
      'sitting at the newest data (${ahead.inMilliseconds} ms ahead of the '
      'picture, ${lag.inMilliseconds} ms behind the edge): back to the '
      '${liveCushion.inSeconds}s cushion, step $_cushionSteps of '
      '$maxCushionSteps',
    );
  }

  void _maybeForget(DateTime now, Duration? measured) {
    final key = _channel;
    final started = _playStartedAt;
    if (key == null || started == null || !_remembered.containsKey(key)) {
      return;
    }
    if (now.difference(started) < forgetAfterSmooth) return;
    if (meter.observed(now) < meter.window) return;
    if (measured == null || measured >= burstyGap) return;
    // Smooth for a whole window: the next tune starts near live again. This
    // session keeps its hold; moving the picture forward now would skip
    // programme.
    _remembered.remove(key);
  }

  String describe() => 'enabled=$_enabled channel=$_channel '
      'hinted=$_hinted hold=${hold.inSeconds}s gap=${_gap?.inSeconds}s '
      'steps=$_steps cushionSteps=$_cushionSteps edgeBare=$_edgeBare';
}

/// One reading of the live window, as the backend gets it every quarter
/// second. All times are on the engine's session axis.
@immutable
class LiveOffsetTick {
  const LiveOffsetTick({
    required this.now,
    required this.edge,
    required this.position,
    this.seekableStart,
    required this.isBuffering,
    required this.isPlaying,
    this.scanning = false,
    this.bufferedAhead,
  });

  final DateTime now;
  final Duration edge;
  final Duration position;
  final Duration? seekableStart;
  final bool isBuffering;
  final bool isPlaying;

  /// A rewind or fast forward is in charge of the picture.
  final bool scanning;

  /// What the engine holds past the playhead, up to the newest data it has
  /// (`bufferedAheadMs`); null where the backend does not say.
  final Duration? bufferedAhead;
}

/// What the backend should do, and why (for the log): a seek to [target],
/// or with [reopen] a reopen of the stream at live.
@immutable
class LiveOffsetStep {
  const LiveOffsetStep(Duration this.target, this.reason) : reopen = false;
  const LiveOffsetStep.reopen(this.reason)
      : target = null,
        reopen = true;

  final Duration? target;
  final bool reopen;
  final String reason;

  @override
  String toString() => reopen
      ? 'LiveOffsetStep(reopen: $reason)'
      : 'LiveOffsetStep(${target!.inMilliseconds} ms: $reason)';
}

/// How the live edge the engine publishes moves: how long it stands still
/// between deliveries.
///
/// The edge only ever grows. A smooth source moves it every segment; a
/// source that hands over ten seconds at a time leaves it standing for ten
/// seconds and then moves it several times within a second. The longest
/// stillnesses are what drain the viewer's cushion, so that is what is kept.
class LiveEdgeCadenceMeter {
  LiveEdgeCadenceMeter({this.window = const Duration(seconds: 90)});

  /// How far back stillnesses are remembered.
  final Duration window;

  /// Smaller movements than this are rounding, not a delivery.
  static const Duration advanceEpsilon = Duration(milliseconds: 100);

  /// Movements closer together than this belong to one delivery: the
  /// producer cuts a ten second delivery into four segments inside a second,
  /// and the player's playlist picks them up one reload at a time.
  static const Duration deliveryCluster = Duration(seconds: 2);

  Duration? _lastEdge;
  DateTime? _lastAdvanceAt;
  DateTime? _startedAt;
  final List<({DateTime at, Duration gap})> _gaps = [];

  /// Deliveries seen: how far the edge moved in one cluster, and how long it
  /// had stood still before the cluster began.
  final List<({DateTime at, Duration size, Duration stillBefore})>
      _deliveries = [];
  Duration _clusterSize = Duration.zero;
  Duration _clusterStillBefore = Duration.zero;
  DateTime? _clusterAt;

  void reset() {
    _lastEdge = null;
    _lastAdvanceAt = null;
    _startedAt = null;
    _gaps.clear();
    _deliveries.clear();
    _clusterSize = Duration.zero;
    _clusterStillBefore = Duration.zero;
    _clusterAt = null;
  }

  /// How long this meter has been reading.
  Duration observed(DateTime now) =>
      _startedAt == null ? Duration.zero : now.difference(_startedAt!);

  void add(DateTime now, Duration edge) {
    final last = _lastEdge;
    // The first reading, or a new session's axis (the edge went back).
    if (last == null || edge < last - const Duration(seconds: 5)) {
      _lastEdge = edge;
      _lastAdvanceAt = now;
      _startedAt ??= now;
      if (last != null) {
        _gaps.clear();
        _deliveries.clear();
        _clusterAt = null;
      }
      return;
    }
    if (edge - last < advanceEpsilon) return;
    final still = now.difference(_lastAdvanceAt!);
    _gaps.add((at: now, gap: still));
    if (_clusterAt == null || still >= deliveryCluster) {
      _closeCluster();
      _clusterAt = now;
      _clusterSize = Duration.zero;
      _clusterStillBefore = still;
    }
    _clusterSize += edge - last;
    _lastAdvanceAt = now;
    _lastEdge = edge;
    _prune(now);
  }

  void _closeCluster() {
    final at = _clusterAt;
    if (at == null) return;
    _deliveries.add(
        (at: at, size: _clusterSize, stillBefore: _clusterStillBefore));
    _clusterAt = null;
  }

  void _prune(DateTime now) {
    final cutoff = now.subtract(window);
    _gaps.removeWhere((g) => g.at.isBefore(cutoff));
    _deliveries.removeWhere((d) => d.at.isBefore(cutoff));
  }

  /// How much programme a delivery that follows a stillness of at least
  /// [afterStillness] carries, as the edge's jump (the upper median of those
  /// in [window], a delivery still arriving included once [deliveryCluster]
  /// has passed without another movement), or null when none has landed.
  Duration? typicalDelivery(DateTime now, {required Duration afterStillness}) {
    _prune(now);
    final sizes = <Duration>[
      for (final d in _deliveries)
        if (d.stillBefore >= afterStillness) d.size,
      if (_clusterAt != null &&
          _clusterStillBefore >= afterStillness &&
          now.difference(_lastAdvanceAt!) >= deliveryCluster)
        _clusterSize,
    ];
    if (sizes.isEmpty) return null;
    sizes.sort();
    return sizes[sizes.length ~/ 2];
  }

  /// The longest the edge has stood still in [window], the stillness still
  /// going included; null before any reading.
  Duration? longestStillness(DateTime now) {
    _prune(now);
    Duration? longest;
    for (final g in _gaps) {
      if (longest == null || g.gap > longest) longest = g.gap;
    }
    final last = _lastAdvanceAt;
    if (last != null) {
      final going = now.difference(last);
      if (longest == null || going > longest) longest = going;
    }
    return longest;
  }

  /// How long the source leaves the edge standing between deliveries: the
  /// SECOND longest stillness in [window], the one still going included, so
  /// a single late delivery is not taken for a pattern. Null until two
  /// stillnesses are known.
  Duration? deliveryGap(DateTime now) {
    _prune(now);
    final candidates = <Duration>[
      for (final g in _gaps) g.gap,
      if (_lastAdvanceAt != null) now.difference(_lastAdvanceAt!),
    ];
    if (candidates.length < 2) return null;
    candidates.sort((a, b) => b.compareTo(a));
    return candidates[1];
  }
}
