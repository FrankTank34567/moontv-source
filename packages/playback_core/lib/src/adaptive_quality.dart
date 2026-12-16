/// Picture quality that fits the connection (the owner 2026-10-31: "Should there be
/// an adaptive quality option that it defaults to? So it pulls less on worse
/// connections and makes it better as the connection gets better. Then there
/// are other options that can force it to better quality?").
///
/// Why it exists: from afar on 2026-10-31 the iPhone asked the remote site for
/// `maxStreamingBitrate=120000000` on every tune (the old fixed default), so
/// CALM! TV came as a 1080p transcode at 8 Mbit/s and the antenna the same,
/// over a cellular tunnel that carried 1 to 15 Mbit/s with 170-210 ms round
/// trips and heavy retransmits. AVPlayer logged "Media file not received in
/// 2s" and "Segment exceeds specified bandwidth" and stalled every few
/// seconds; a 360p internet channel played at once. Jellyfin's live
/// transcode and remux have one rendition, so the player cannot step down by
/// itself: the size has to be asked for.
///
/// This file is the pure part: the ladder, and the policy that picks a rung
/// for a start and moves it on stalls and measurements. No timers, no I/O;
/// the caller feeds it the clock, the place, the measurement and the
/// player's buffering edges, so a test drives it exactly.
library;

/// What the viewer chose in Settings or the player's quality menu.
enum VideoQuality {
  /// Fits the connection: full quality at home, a measured, careful size
  /// away from home, down on stalls and back up when the link allows.
  automatic,

  /// No limit from this setting (the old behaviour).
  best,

  /// About 1080p, 8 Mbit/s.
  high,

  /// About 720p, 4 Mbit/s.
  medium,

  /// About 480p, 2 Mbit/s.
  low,

  /// About 360p, 1 Mbit/s.
  lowest,
}

/// One size the server is asked for.
///
/// [bitrateBps] is the whole stream (video and sound): MaxStreamingBitrate.
/// An away rung (round 12, the server scripts docs/DIAG-PHONE-CELLULAR-
/// 2026-11-01.md section 4.1) also names every field the server must be
/// asked for, because Jellyfin 12 keeps a request's MaxHeight only when its
/// MaxWidth matches it (the app left the server's MaxWidth=3840, so "360p"
/// came as 960x540), honours `Framerate` and not `MaxFramerate` for an
/// interlaced source, and copies the broadcast's 5.1 AC-3 at 384 kbit/s
/// unless told AAC stereo: [maxWidth], [framerate] (null: the source's),
/// [videoBitrateBps] and [audioBitrateBps] (AAC 2.0). A home rung leaves them
/// null and is asked for as before.
class QualityRung {
  const QualityRung(
    this.quality,
    this.bitrateBps,
    this.maxHeight, {
    this.maxWidth,
    this.framerate,
    this.videoBitrateBps,
    this.audioBitrateBps,
  });

  final VideoQuality quality;
  final int bitrateBps;
  final int maxHeight;
  final int? maxWidth;
  final int? framerate;
  final int? videoBitrateBps;
  final int? audioBitrateBps;

  @override
  String toString() => '${quality.name} ${bitrateBps ~/ 1000} kbit/s '
      '${maxWidth == null ? '' : '${maxWidth}x'}${maxHeight}p${framerate ?? ''}';
}

/// The cap a start carries: [bitrateBps] for MaxStreamingBitrate and
/// [maxHeight] for the transcode; an away cap ([away]) every field of its
/// rung ([QualityRung]). Null cap anywhere means "no limit".
class QualityCap {
  const QualityCap({
    required this.bitrateBps,
    required this.maxHeight,
    this.maxWidth,
    this.framerate,
    this.videoBitrateBps,
    this.audioBitrateBps,
    this.away = false,
  });

  factory QualityCap.of(QualityRung r, {required bool away}) => QualityCap(
        bitrateBps: r.bitrateBps,
        maxHeight: r.maxHeight,
        maxWidth: r.maxWidth,
        framerate: r.framerate,
        videoBitrateBps: r.videoBitrateBps,
        audioBitrateBps: r.audioBitrateBps,
        away: away,
      );

  final int bitrateBps;
  final int maxHeight;
  final int? maxWidth;
  final int? framerate;
  final int? videoBitrateBps;
  final int? audioBitrateBps;

  /// Asked for away from home: the away stream rules apply as well
  /// ([withAwayStreamRule], [awayLiveSegmentLength], [awayLiveHold]).
  final bool away;

  @override
  bool operator ==(Object other) =>
      other is QualityCap &&
      other.bitrateBps == bitrateBps &&
      other.maxHeight == maxHeight &&
      other.maxWidth == maxWidth &&
      other.framerate == framerate &&
      other.videoBitrateBps == videoBitrateBps &&
      other.audioBitrateBps == audioBitrateBps &&
      other.away == away;

  @override
  int get hashCode => Object.hash(bitrateBps, maxHeight, maxWidth, framerate,
      videoBitrateBps, audioBitrateBps, away);

  @override
  String toString() => '${bitrateBps ~/ 1000} kbit/s '
      '${maxWidth == null ? '' : '${maxWidth}x'}${maxHeight}p${framerate ?? ''}'
      '${away ? ' away' : ''}';
}

/// At home, lowest first. [VideoQuality.best] is above the top rung and has
/// no cap.
const List<QualityRung> qualityLadder = [
  QualityRung(VideoQuality.lowest, 1000000, 360),
  QualityRung(VideoQuality.low, 2000000, 480),
  QualityRung(VideoQuality.medium, 4000000, 720),
  QualityRung(VideoQuality.high, 8000000, 1080),
];

/// Away from home (round 12, DIAG-PHONE-CELLULAR 4.1), lowest first; never
/// above [VideoQuality.high]'s 720p60. Total = video + AAC 2.0 sound.
const List<QualityRung> awayQualityLadder = [
  QualityRung(VideoQuality.lowest, 650000, 360,
      maxWidth: 640, framerate: 30, videoBitrateBps: 550000, audioBitrateBps: 64000),
  QualityRung(VideoQuality.low, 1250000, 480,
      maxWidth: 854, framerate: 30, videoBitrateBps: 1100000, audioBitrateBps: 96000),
  QualityRung(VideoQuality.medium, 2500000, 720,
      maxWidth: 1280, framerate: 30, videoBitrateBps: 2300000, audioBitrateBps: 128000),
  QualityRung(VideoQuality.high, 4800000, 720,
      maxWidth: 1280, videoBitrateBps: 4500000, audioBitrateBps: 160000),
];

/// The ladder for [place].
List<QualityRung> ladderFor(NetworkPlace? place) =>
    place == NetworkPlace.away ? awayQualityLadder : qualityLadder;

/// A live channel away from home asks for 3-second segments and waits for
/// three (DIAG-PHONE-CELLULAR 4.4): a playable playlist in about 10 s, 9 s of
/// picture between the player and the live edge, a 3-s GOP and a playlist
/// that grows nine times slower. At home 1/1 stays (the 10-23 fast start).
const int awayLiveSegmentLength = 3;
const int awayLiveMinSegments = 3;

/// The weak-link live hold away from home (round 12; the owner 2026-11-01: "I
/// prefer a few more seconds to a minute out of sync with live to tolerate
/// faults"): a live channel starts [awayLiveOffsetSeconds] behind live (a
/// quick start) with [awayLiveBufferSeconds] of forward buffer asked of the
/// player, is never pulled back toward the edge, and after every stall is
/// held [awayLiveStallStepSeconds] further back, up to
/// [awayLiveMaxOffsetSeconds]. Only the viewer's Live goes back to the edge.
/// The engine's `RemoteLiveOffsetPolicy` on the native remote-HLS path.
const double awayLiveOffsetSeconds = 9;
const double awayLiveBufferSeconds = 30;
const double awayLiveStallStepSeconds = 15;
const double awayLiveMaxOffsetSeconds = 60;

/// The payload keys that carry the hold to the player backends.
const List<String> awayLiveHoldPayloadKeys = [
  'remoteLiveOffsetSeconds',
  'remoteLiveBufferSeconds',
  'remoteLiveStallStepSeconds',
  'remoteLiveMaxOffsetSeconds',
];

/// The hold's values by payload key.
const Map<String, double> awayLiveHold = {
  'remoteLiveOffsetSeconds': awayLiveOffsetSeconds,
  'remoteLiveBufferSeconds': awayLiveBufferSeconds,
  'remoteLiveStallStepSeconds': awayLiveStallStepSeconds,
  'remoteLiveMaxOffsetSeconds': awayLiveMaxOffsetSeconds,
};

// No restart every half hour (round 12): a fresh conversion starts at the
// live edge with no segments behind it, which would throw away the minute of
// hold the viewer chose; Jellyfin's live playlist keeps every segment since
// the start (EVENT, list size 0), so the hold always has room.

/// [profile] with the away stream rules on every HLS transcoding entry
/// (DIAG-PHONE-CELLULAR 4.4, 4.6): AAC stereo only, so the server cannot
/// copy a broadcast's 5.1 AC-3 at 384 kbit/s into a 650 kbit/s budget; and
/// for a live channel ([live]) 3-second segments, three before the playlist
/// answers. A copy; [profile] is not changed.
Map<String, dynamic> withAwayStreamRule(Map<String, dynamic> profile,
    {required bool live}) {
  final entries = profile['TranscodingProfiles'];
  if (entries is! List) return profile;
  return <String, dynamic>{
    ...profile,
    'TranscodingProfiles': [
      for (final entry in entries)
        if (entry is Map && entry['Protocol']?.toString().toLowerCase() == 'hls')
          <String, dynamic>{
            ...entry.cast<String, dynamic>(),
            'AudioCodec': 'aac',
            'MaxAudioChannels': '2',
            if (live) 'SegmentLength': awayLiveSegmentLength,
            if (live) 'MinSegments': awayLiveMinSegments,
          }
        else
          entry,
    ],
  };
}

/// Where the device is against the server.
enum NetworkPlace {
  /// Same network as the server (its LAN address, or the in-app tunnel's
  /// home path).
  home,

  /// Anything else: through the tunnel, a public address, or not known.
  away,
}

/// The index in [qualityLadder] (and [awayQualityLadder]: the same order)
/// of a manual choice; null for best/automatic.
int? rungIndexOf(VideoQuality q) {
  for (var i = 0; i < qualityLadder.length; i++) {
    if (qualityLadder[i].quality == q) return i;
  }
  return null;
}

/// The data budget's ladder step (`unset`, `normal`, `warn`, `restrict`,
/// `reserve`, `over`) as the highest rung Automatic may use; null = no limit.
int? budgetCeilingIndex(String? ladderStep) {
  switch (ladderStep) {
    case 'warn':
      return rungIndexOf(VideoQuality.medium);
    case 'restrict':
    case 'reserve':
    case 'over':
      return rungIndexOf(VideoQuality.low);
    default:
      return null;
  }
}

/// A move the policy asks for while playing.
enum QualityMove { down, up }

/// Automatic's state machine. One per device; it outlives a single play so a
/// rung that worked away from home is where the next tune starts.
class AdaptiveQualityPolicy {
  AdaptiveQualityPolicy();

  /// Share of a measured link a start may use (the stream shares the link
  /// with everything else, and a short sample over-reads a bursty one).
  /// Home only since round 12: away starts at [awayStart] unmeasured.
  static const double startShare = 0.6;

  /// A measurement must clear the next rung by this much to step up (home).
  static const double upHeadroom = 1.3;

  /// One stall at least this long steps down (home).
  static const Duration longStall = Duration(seconds: 4);

  /// Shorter stalls count from this length (home)...
  static const Duration countedStall = Duration(milliseconds: 1500);

  /// ...and two of them inside this window step down (home).
  static const Duration stallWindow = Duration(seconds: 90);

  // AWAY (round 12, DIAG-PHONE-CELLULAR 4.2-4.3): the owner's KAAA over cellular
  // stuttered at the old floor; its stutters were mostly under 1.5 s, so they
  // never counted, and the 8-s STALL restart came first.

  /// Away, Automatic starts here with no measurement (a remembered rung from
  /// the last [rememberAway] wins when it is lower).
  static const VideoQuality awayStart = VideoQuality.low;

  /// Away: any buffering edge this long counts...
  static const Duration awayCountedStall = Duration(milliseconds: 500);

  /// ...two inside this window, or one of [awayLongStall], step down: well
  /// before the failure controller's 8-s STALL restart.
  static const Duration awayStallWindow = Duration(seconds: 60);
  static const Duration awayLongStall = Duration(seconds: 2);

  /// Away: stall-free play before a step up is tried, the next rung's total
  /// the measured link must clear by [awayUpHeadroom], and no step up this
  /// soon after a step down.
  static const Duration awayStableForUp = Duration(seconds: 60);
  static const double awayUpHeadroom = 1.5;
  static const Duration awayUpAfterDown = Duration(minutes: 2);

  /// Buffering this soon after a start (or a quality change) is the start,
  /// not a stall.
  static const Duration startGrace = Duration(seconds: 6);

  /// Away (round 13, DIAG-PHONE-CELLULAR 4.3): the link's measured throughput
  /// under this share of the current rung's total...
  static const double awayThroughputFloor = 1.2;

  /// ...for this long is one rung down, with no stall needed: the buffer is
  /// draining, so stepping now comes before the stall and well before the
  /// failure controller's 8-s STALL restart.
  static const Duration awayLowThroughputFor = Duration(seconds: 10);

  /// Stall-free play needed before a step up is tried.
  static const Duration stableForUp = Duration(minutes: 3);

  /// No step up this soon after a step down (hysteresis).
  static const Duration upAfterDown = Duration(minutes: 5);

  /// How long a rung that worked away from home is where the next start goes.
  static const Duration rememberAway = Duration(minutes: 30);

  /// A step up has to prove itself (round 18, the owner 2026-11-07 "away from
  /// home it's stuttering a lot"): a fresh start or a step down this soon
  /// after it, or while its rung is still buffering, means the up failed.
  /// The up rung is then dropped for the one below and the next step up
  /// waits [_upAfterDown] after the first failed up, twice that after the
  /// second, and so on up to [failedUpBackoffCap]. An up that lasts this
  /// long with the player not buffering has held, and the count starts
  /// again. In the 11-07 log every up died before its restart showed a
  /// picture, and the next up came 60 s later, every minute for good.
  static const Duration upProofWindow = Duration(seconds: 90);
  static const Duration failedUpBackoffCap = Duration(minutes: 30);

  /// An up whose rung was still buffering when last heard of is forgotten,
  /// neither failed nor held, this long after it was made (a player taken
  /// down mid-buffer sends no last edge).
  static const Duration upProofLimit = Duration(minutes: 10);

  /// The wait before the next step up after [failedUps] failed ups in a row
  /// at [place]: [awayUpAfterDown] (or [upAfterDown] at home) doubled per
  /// failure after the first, never more than [failedUpBackoffCap].
  static Duration failedUpBackoff(int failedUps, NetworkPlace? place) {
    if (failedUps <= 0) return Duration.zero;
    final first = place == NetworkPlace.away ? awayUpAfterDown : upAfterDown;
    final shift = failedUps - 1 > 10 ? 10 : failedUps - 1;
    final wait = first * (1 << shift);
    return wait > failedUpBackoffCap ? failedUpBackoffCap : wait;
  }

  /// Index into [qualityLadder]; [qualityLadder.length] means best (no cap).
  int _rung = qualityLadder.length;
  NetworkPlace? _place;
  DateTime? _startedAt;
  DateTime? _bufferingSince;
  DateTime? _lastDown;
  DateTime? _lastChange;
  DateTime? _stableSince;
  final List<DateTime> _stalls = [];
  DateTime? _lowThroughputSince;
  int? _rememberedAwayRung;
  DateTime? _rememberedAt;
  int? _ceiling;
  VideoQuality? _lastChoice;

  /// The step up still proving itself ([upProofWindow]): when it was made
  /// and the rung it left.
  DateTime? _upAt;
  int? _upFrom;

  /// Failed step ups in a row, and no step up before [_upBlockedUntil].
  int _failedUps = 0;
  DateTime? _upBlockedUntil;

  /// The player's last buffering edge, whatever the policy made of it (the
  /// service drops edges during a restart, so [_bufferingSince] cannot say).
  bool _playerBuffering = false;

  int get rungIndex => _rung;

  /// Failed step ups in a row (see [upProofWindow]).
  int get failedUps => _failedUps;

  /// Whether an away start would use a remembered rung (so the caller can
  /// skip measuring the link first).
  bool hasRecentAwayRung(DateTime now) {
    final at = _rememberedAt;
    return _place == NetworkPlace.away &&
        _lastChoice == VideoQuality.automatic &&
        _rememberedAwayRung != null &&
        at != null &&
        now.difference(at) < rememberAway;
  }
  bool get isBest => _rung >= qualityLadder.length;

  bool get _away => _place == NetworkPlace.away;
  Duration get _countedStall => _away ? awayCountedStall : countedStall;
  Duration get _stallWindow => _away ? awayStallWindow : stallWindow;
  Duration get _longStall => _away ? awayLongStall : longStall;
  Duration get _stableForUp => _away ? awayStableForUp : stableForUp;
  Duration get _upAfterDown => _away ? awayUpAfterDown : upAfterDown;
  double get _upHeadroom => _away ? awayUpHeadroom : upHeadroom;

  /// The cap a start asks for.
  ///
  /// Manual rungs are fixed. [VideoQuality.best] is no cap. Automatic: at
  /// home full quality, or the rung this session's stalls taught; away
  /// [awayStart], or a remembered rung from the last [rememberAway] when it
  /// is lower; never "best" away; never above the data budget's ceiling
  /// ([budgetStep]). A start while a step up is still proving itself
  /// ([upProofWindow]) is that up failing: the rung below it, and the next
  /// up held off. The restart of a move asks [capForMove] instead.
  QualityCap? capForStart({
    required VideoQuality choice,
    required NetworkPlace place,
    required DateTime now,
    int? measuredBps,
    String? budgetStep,
  }) {
    _settleUp(now);
    _resetStartClocks(now);
    if (choice != VideoQuality.automatic) {
      // A manual choice is the viewer's; an up still proving itself is
      // neither failed nor held.
      _clearPendingUp();
      _lastChoice = choice;
      _place = place;
    }
    if (choice == VideoQuality.best) {
      _rung = qualityLadder.length;
      return null;
    }
    final manual = rungIndexOf(choice);
    if (manual != null) {
      _rung = manual;
      return capOf(_rung, place);
    }
    _ceiling = budgetCeilingIndex(budgetStep);
    // Coming to Automatic from another choice starts fresh, like a move.
    final placeChanged = _place != place || _lastChoice != choice;
    if (placeChanged) {
      _clearPendingUp();
    } else {
      // A fresh start while a step up is still proving itself is that up's
      // restart failing (round 18): back to the rung below it.
      _failPendingUp(now);
    }
    _lastChoice = choice;
    _place = place;
    int rung;
    if (place == NetworkPlace.home) {
      // At home keep a rung stalls taught this session only while the place
      // did not change; a fresh arrival home starts at full quality.
      rung = placeChanged ? qualityLadder.length : _rung;
    } else {
      // Round 12: away starts at [awayStart] without measuring the link (a
      // short sample over-reads a bursty one: 12.4 Mbit/s read on 10-31,
      // a 4 Mbit/s start that stalled and restarted); a rung remembered
      // from the last half hour wins only when it is lower.
      rung = rungIndexOf(awayStart)!;
      final remembered = _rememberedAwayRung;
      final at = _rememberedAt;
      if (!placeChanged &&
          remembered != null &&
          at != null &&
          now.difference(at) < rememberAway &&
          remembered < rung) {
        rung = remembered;
      }
      final top = rungIndexOf(VideoQuality.high)!;
      if (rung > top) rung = top;
    }
    final ceiling = _ceiling;
    if (ceiling != null && rung > ceiling) rung = ceiling;
    _rung = rung;
    return capOf(_rung, place);
  }

  /// The cap for the restart a move of Automatic's makes (round 18): the
  /// rung the move chose. The start's clocks are reset as for any start
  /// (the grace, the stall count, the buffering and throughput clocks, the
  /// stable stretch), but the rung, the place and the budget ceiling are
  /// kept. [capForStart] would throw an away step up away: away it starts
  /// at [awayStart] and keeps a remembered rung only when it is lower, so
  /// on 11-07 every up to 720p restarted the channel at the same 480p.
  ///
  /// Not Automatic any more, or the place changed since the move: that is a
  /// start, and [capForStart] answers it.
  QualityCap? capForMove({
    required NetworkPlace place,
    required DateTime now,
    String? budgetStep,
  }) {
    if (_lastChoice != VideoQuality.automatic || _place != place) {
      return capForStart(
        choice: VideoQuality.automatic,
        place: place,
        now: now,
        budgetStep: budgetStep,
      );
    }
    _settleUp(now);
    _resetStartClocks(now);
    return capOf(_rung, _place);
  }

  /// The picture is held on purpose (the A12, 2026-11-27: a CALM! clip
  /// standing in for the programme, or its commercials' sound held down):
  /// nothing seen now is this rung's. A stall or a slow link under way is
  /// forgotten, and the stable stretch a step up needs starts again from
  /// [now], so the first move after the hold is judged on the programme.
  void noteHeld(DateTime now) {
    _bufferingSince = null;
    _lowThroughputSince = null;
    _stalls.clear();
    _stableSince = now;
  }

  void _resetStartClocks(DateTime now) {
    _sawPicture = false;
    _startedAt = now;
    _lastChange = now;
    _stableSince = now;
    _bufferingSince = null;
    _stalls.clear();
    _lowThroughputSince = null;
  }

  /// A step up still proving itself is settled as held once
  /// [upProofWindow] has passed with the player not buffering.
  void _settleUp(DateTime now) {
    final at = _upAt;
    if (at == null) return;
    final age = now.difference(at);
    if (age < upProofWindow) return;
    if (_playerBuffering) {
      if (age >= upProofLimit) _clearPendingUp();
      return;
    }
    _clearPendingUp();
    _failedUps = 0;
    _upBlockedUntil = null;
  }

  void _clearPendingUp() {
    _upAt = null;
    _upFrom = null;
  }

  /// The step up still proving itself has failed (a fresh start, or a step
  /// down): count it, hold the next step up off, and go back to the rung it
  /// left. Nothing when no up is pending.
  void _failPendingUp(DateTime now) {
    final from = _upFrom;
    if (_upAt == null || from == null) return;
    _clearPendingUp();
    _failedUps += 1;
    _upBlockedUntil = now.add(failedUpBackoff(_failedUps, _place));
    if (_rung > from) _rung = from;
    _remember(now);
  }

  /// The highest rung whose bitrate fits [bps] (the lowest when none does).
  static int fittingRung(num bps) {
    var best = 0;
    for (var i = 0; i < qualityLadder.length; i++) {
      if (qualityLadder[i].bitrateBps <= bps) best = i;
    }
    return best;
  }

  static QualityCap? capOf(int rung, [NetworkPlace? place]) {
    final ladder = ladderFor(place);
    if (rung >= ladder.length) return null;
    return QualityCap.of(ladder[rung], away: place == NetworkPlace.away);
  }

  /// The stream shows its first genuine picture (the failure controller's
  /// own signal: the position moved; for a quality restart, its own picture,
  /// `PlaybackFailureController` ending its restart hold). At home the stall
  /// count starts only from here (PLAY-12, review 2026-11-09, the owner "yes"):
  /// buffering before it is the tune, not a stall. Without it a tune whose
  /// open took over [startGrace] (an antenna channel at home takes 8 to
  /// 20 s) and then 4 s more to its first frame read as a long stall, and
  /// Automatic stepped full quality down to 1080p, restarting the channel as
  /// a forced encode. Every start ([capForStart]) and every move's restart
  /// ([capForMove]) closes the gate again. Away is unchanged: there a start
  /// begins at [awayStart] and a slow bring-up is the link's own word.
  void notePicture(DateTime now) {
    _settleUp(now);
    _sawPicture = true;
  }

  /// See [notePicture]; false from each start until its first picture.
  bool _sawPicture = false;

  /// Whether a stall may be counted now: away always (unchanged), at home
  /// only after this start's first picture.
  bool get _stallsCount => _away || _sawPicture;

  /// The player's buffering edge while Automatic plays. Returns
  /// [QualityMove.down] when the stalls say the size is too big for the link
  /// (and moves the rung); null otherwise.
  QualityMove? noteBuffering(bool buffering, DateTime now) {
    notePlayerBuffering(buffering, now);
    final started = _lastChange ?? _startedAt;
    if (buffering) {
      if (started != null && now.difference(started) < startGrace) return null;
      // At home, before the first picture: the tune (PLAY-12).
      if (!_stallsCount) return null;
      _bufferingSince ??= now;
      return null;
    }
    final since = _bufferingSince;
    _bufferingSince = null;
    if (since == null) return null;
    return _judgeStall(now.difference(since), now);
  }

  /// Called on a tick while buffering, so a stall that never ends still
  /// steps down once it is long enough.
  QualityMove? tick(DateTime now) {
    _settleUp(now);
    final low = _judgeThroughput(now);
    if (low != null) return low;
    final since = _bufferingSince;
    if (since == null) return null;
    final length = now.difference(since);
    if (length < _longStall) return null;
    _bufferingSince = null;
    return _judgeStall(length, now);
  }

  /// A reading of the link's recent throughput while Automatic plays away
  /// (the player's own measure, about every 2 s). Below
  /// [awayThroughputFloor] times the current rung's total it starts (or
  /// keeps) the low-throughput clock; at or above it the clock stops. Returns
  /// [QualityMove.down] once the link has stayed low for
  /// [awayLowThroughputFor]; [tick] checks the same clock between readings.
  /// Home, a manual choice, or no rung (best): nothing.
  QualityMove? noteThroughput(int bitsPerSecond, DateTime now) {
    _settleUp(now);
    final need = _throughputNeed;
    if (need == null) {
      _lowThroughputSince = null;
      return null;
    }
    if (bitsPerSecond >= need) {
      _lowThroughputSince = null;
      return null;
    }
    // The first seconds of a start or a step are the player filling its
    // buffer on a fresh conversion; their readings say nothing yet.
    final started = _lastChange ?? _startedAt;
    if (started != null && now.difference(started) < startGrace) return null;
    _lowThroughputSince ??= now;
    return _judgeThroughput(now);
  }

  /// The throughput a weak link must keep, or null when the rule does not
  /// apply (home, a manual rung, best, the floor).
  double? get _throughputNeed {
    if (!_away || _lastChoice != VideoQuality.automatic) return null;
    final ladder = ladderFor(_place);
    if (_rung <= 0 || _rung >= ladder.length) return null;
    return ladder[_rung].bitrateBps * awayThroughputFloor;
  }

  QualityMove? _judgeThroughput(DateTime now) {
    final since = _lowThroughputSince;
    if (since == null) return null;
    if (_throughputNeed == null) {
      _lowThroughputSince = null;
      return null;
    }
    if (now.difference(since) < awayLowThroughputFor) return null;
    _rung -= 1;
    // A down while an up is still proving itself is that up failing.
    _failPendingUp(now);
    _lowThroughputSince = null;
    _stalls.clear();
    _stableSince = now;
    _lastDown = now;
    _lastChange = now;
    _remember(now);
    return QualityMove.down;
  }

  QualityMove? _judgeStall(Duration length, DateTime now) {
    _stableSince = now;
    if (length < _countedStall) return null;
    _stalls.removeWhere((t) => now.difference(t) > _stallWindow);
    _stalls.add(now);
    final down = length >= _longStall || _stalls.length >= 2;
    if (!down || _rung <= 0) return null;
    _rung = _rung >= qualityLadder.length
        ? qualityLadder.length - 1
        : _rung - 1;
    _failPendingUp(now);
    _stalls.clear();
    _lowThroughputSince = null;
    _lastDown = now;
    _lastChange = now;
    _remember(now);
    return QualityMove.down;
  }

  /// Whether a step up should be measured for now: Automatic, stall-free
  /// long enough, not just after a step down, and not already at the top
  /// this place allows.
  bool wantsUpCheck(DateTime now) {
    _settleUp(now);
    if (_rung >= _topFor(_place)) return false;
    final blocked = _upBlockedUntil;
    if (blocked != null && now.isBefore(blocked)) return false;
    final stable = _stableSince;
    if (stable == null || now.difference(stable) < _stableForUp) return false;
    final down = _lastDown;
    if (down != null && now.difference(down) < _upAfterDown) return false;
    final change = _lastChange;
    if (change != null && now.difference(change) < _stableForUp) return false;
    return _bufferingSince == null;
  }

  /// A measurement taken while playing. Steps up one rung when it clears
  /// the next rung by [upHeadroom]; null otherwise.
  QualityMove? noteMeasurement(int measuredBps, DateTime now) {
    if (!wantsUpCheck(now)) return null;
    final next = _rung + 1;
    final ladder = ladderFor(_place);
    final need = next >= ladder.length
        ? ladder.last.bitrateBps * 2
        : ladder[next].bitrateBps;
    if (measuredBps < need * _upHeadroom) {
      _stableSince = now; // try again after another stable stretch
      return null;
    }
    // An up still proving itself when this one is allowed (a full stable
    // stretch on its rung) has held.
    if (_upAt != null) {
      _clearPendingUp();
      _failedUps = 0;
    }
    _upAt = now;
    _upFrom = _rung;
    _rung = next;
    _lowThroughputSince = null;
    _lastChange = now;
    _stableSince = now;
    _remember(now);
    return QualityMove.up;
  }

  /// A move the caller did not make because the picture is held on purpose
  /// ([noteHeld]; a CALM! clip standing in): the rung goes back to [rung],
  /// the one playing, and a step up this move began is not left to prove
  /// itself (it never played, so it neither held nor failed).
  void withdrawMove(int rung, DateTime now) {
    _clearPendingUp();
    _rung = rung;
    _remember(now);
  }

  /// A step down the caller did not make, because the slow link was not this
  /// device's connection (a free internet channel's source sending slower
  /// than real time, the owner 2026-11-14): the rung goes back to [rung], the one
  /// playing. The stall count and clocks stay as the step left them, so the
  /// same stall is not judged again, and no step up comes before
  /// [upAfterDown] (a bigger picture would not make the source faster).
  void restoreRung(int rung, DateTime now) {
    _rung = rung;
    _remember(now);
  }

  /// The player's buffering edge, also while a restart is in flight and the
  /// moves are not being judged: a step up has held only once its rung
  /// plays ([upProofWindow]).
  void notePlayerBuffering(bool buffering, DateTime now) {
    _settleUp(now);
    _playerBuffering = buffering;
  }

  /// The cap now (after a move).
  QualityCap? get currentCap => capOf(_rung, _place);

  int _topFor(NetworkPlace? place) {
    final ceiling = _ceiling;
    var top = place == NetworkPlace.home
        ? qualityLadder.length
        : rungIndexOf(VideoQuality.high)!;
    if (ceiling != null && top > ceiling) top = ceiling;
    return top;
  }

  void _remember(DateTime now) {
    if (_place != NetworkPlace.away) return;
    _rememberedAwayRung = _rung;
    _rememberedAt = now;
  }
}

/// [url] with the server told to encode the video (no stream copy) and to
/// keep the picture within [cap]. Only a server HLS transcode URL is touched
/// (`/videos/{id}/master.m3u8` or `main.m3u8`); anything else is returned as
/// it was.
///
/// Needed because a live remux reports a source bitrate Jellyfin cannot know
/// (an internet channel's HLS master probes as its first, smallest variant):
/// the profile's MaxStreamingBitrate alone leaves `-codec:v copy`, measured
/// on the remote site 2026-10-31 (Naturescape 1080p asked at 3 Mbit/s: copy).
///
/// [forceEncode] (a live source, whose bitrate the server cannot know) adds
/// AllowVideoStreamCopy=false; a file's known bitrate is left to the server.
String withQualityCap(String url, QualityCap cap, {bool forceEncode = false}) {
  final uri = Uri.tryParse(url);
  if (uri == null) return url;
  final path = uri.path.toLowerCase();
  if (!path.contains('/videos/') ||
      !(path.endsWith('/master.m3u8') || path.endsWith('/main.m3u8'))) {
    return url;
  }
  final params = Map<String, String>.from(uri.queryParameters);
  bool has(String key) =>
      params.keys.any((k) => k.toLowerCase() == key.toLowerCase());
  void put(String key, String value) {
    params.removeWhere((k, _) => k.toLowerCase() == key.toLowerCase());
    params[key] = value;
  }

  if (forceEncode) put('AllowVideoStreamCopy', 'false');
  final width = cap.maxWidth;
  if (width != null) {
    // An away rung names every field, replacing the server's (round 12):
    // MaxWidth WITH MaxHeight (Jellyfin 12 drops a MaxHeight whose MaxWidth
    // does not match it), the frame rate, the video bitrate, and AAC stereo
    // at the rung's audio bitrate.
    put('MaxWidth', '$width');
    put('MaxHeight', '${cap.maxHeight}');
    final fps = cap.framerate;
    if (fps != null) put('Framerate', '$fps');
    final video = cap.videoBitrateBps;
    if (video != null) put('VideoBitrate', '$video');
    final audio = cap.audioBitrateBps;
    if (audio != null) {
      put('AudioCodec', 'aac');
      put('MaxAudioChannels', '2');
      if (has('TranscodingMaxAudioChannels')) put('TranscodingMaxAudioChannels', '2');
      put('AudioBitrate', '$audio');
    }
    return uri.replace(queryParameters: params).toString();
  }
  final height = int.tryParse(params.entries
          .firstWhere((e) => e.key.toLowerCase() == 'maxheight',
              orElse: () => const MapEntry('', ''))
          .value) ??
      0;
  if (!has('MaxHeight') || height == 0 || height > cap.maxHeight) {
    put('MaxHeight', '${cap.maxHeight}');
  }
  final bitrate = int.tryParse(params.entries
          .firstWhere((e) => e.key.toLowerCase() == 'videobitrate',
              orElse: () => const MapEntry('', ''))
          .value) ??
      0;
  // The audio rides in the same cap.
  final video = cap.bitrateBps - 192000 < 500000 ? 500000 : cap.bitrateBps - 192000;
  if (bitrate == 0 || bitrate > video) {
    put('VideoBitrate', '$video');
  }
  return uri.replace(queryParameters: params).toString();
}
