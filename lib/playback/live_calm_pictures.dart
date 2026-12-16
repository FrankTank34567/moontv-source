/// CALM! over live TV when more than one picture is on the screen (the owner,
/// 2026-11-23): "can we get a combo of 1/2? calm videos only ever when
/// there's 1 big picture, but if the audio focus is on the small picture
/// then the audio fades away with a witty cue that calm is still on in a
/// different state for the small pictures."
///
/// The decisions, pure so each one is pinned in a unit test
/// (test/playback/live_calm_pictures_test.dart). The plumbing is in
/// `live_calm_host_mixin.dart` (the host's own picture) and
/// `live_quiet_elsewhere.dart` (a small or grid picture with the sound).
///
/// THE TWO RULES.
///  1. A CALM! CLIP ONLY EVER IN ONE BIG PICTURE: the host's picture alone
///     (as before), the big one of big and small, or the big square of the
///     grid when it shows one big and the rest small. Never in a small
///     picture, never side by side, never in four equal pictures, never in
///     Apple's Picture in Picture window. Beside other pictures the clip is
///     one more thing for the box to hold, so it is given only when the box
///     measures room for it ([liveCalmBesidePicturesRoom]: by RAM and by the
///     reading now, never by model; the A12's 3 GB never qualifies), and the
///     crossfade stays off (fade through dark only).
///  2. THE SOUND RULE everywhere a clip cannot go: when the picture that has
///     the SOUND reaches a commercial break and no clip can cover it, its
///     sound fades away, a small card on that picture says so, and the sound
///     fades back when the programme returns. Back on it brings the
///     commercials' sound back (that break is not faded again). Pictures
///     without the sound are silent already and get nothing: no mark.
///
/// WHEN IN DOUBT, DON'T FADE. A fade needs a break the house has published
/// and a reason to believe it is still running ([LiveQuietTracker]); a break
/// that is taken back, stops growing, or runs past the server's own cap
/// gives the sound back at once.
library;

import 'dart:async';

import 'package:server_core/server_core.dart';

import 'calm_fade.dart';
import 'commercial_marks.dart';
import 'live_calm.dart';

// ---------------------------------------------------------------------------
// Which pictures are on the screen
// ---------------------------------------------------------------------------

/// What the screen holds, as far as CALM! is concerned.
enum LiveCalmPictures {
  /// The host's picture alone, full screen: CALM! as it always was.
  one,

  /// Two pictures, big and small: the host's is the big one.
  bigOfTwo,

  /// Two pictures side by side: two equal halves.
  sideBySide,

  /// The grid with one big picture and two or three small, the host's in
  /// the big square.
  bigOfGrid,

  /// The grid as four equal pictures.
  equalGrid,

  /// The grid with another picture made the big one: the host's is small.
  hostSmallInGrid,

  /// The host's picture is in Apple's Picture in Picture window.
  appleWindow,
}

/// The screen now. Apple's window wins over everything: the picture is not
/// on this screen at all.
LiveCalmPictures liveCalmPicturesNow({
  required bool appleWindow,
  required bool twoUp,
  required bool sideBySide,
  required bool gridUp,
  required bool gridEqual,
  required bool hostInBigSquare,
}) {
  if (appleWindow) return LiveCalmPictures.appleWindow;
  if (gridUp) {
    if (gridEqual) return LiveCalmPictures.equalGrid;
    return hostInBigSquare
        ? LiveCalmPictures.bigOfGrid
        : LiveCalmPictures.hostSmallInGrid;
  }
  if (twoUp) {
    return sideBySide ? LiveCalmPictures.sideBySide : LiveCalmPictures.bigOfTwo;
  }
  return LiveCalmPictures.one;
}

/// Whether a CALM! clip may play in the host's picture at all (rule 1).
bool liveCalmClipAllowedIn(LiveCalmPictures p) =>
    p == LiveCalmPictures.one ||
    p == LiveCalmPictures.bigOfTwo ||
    p == LiveCalmPictures.bigOfGrid;

/// Whether that clip needs the box's room measured first: it is beside
/// other pictures.
bool liveCalmClipNeedsRoom(LiveCalmPictures p) =>
    p == LiveCalmPictures.bigOfTwo || p == LiveCalmPictures.bigOfGrid;

/// Whether any picture besides the host's is on the screen.
bool liveCalmOtherPicturesUp(LiveCalmPictures p) =>
    p != LiveCalmPictures.one && p != LiveCalmPictures.appleWindow;

/// What to do when the host's picture reaches a break it could fill.
enum LiveCalmBreakAction {
  /// A CALM! clip, as always.
  clip,

  /// Ask the box for room first; decide when it answers.
  askRoom,

  /// The sound rule: fade the host's sound and show the card.
  quiet,

  /// Nothing: the break plays as it is (a picture without the sound is
  /// silent already; Apple's window is not this screen's to draw on).
  leave,
}

/// [room]: the box's answer for a clip beside other pictures, or null when
/// it has not been asked (or the answer is too old to use).
LiveCalmBreakAction liveCalmBreakAction({
  required LiveCalmPictures pictures,
  required bool? room,
  required bool hostHeard,
}) {
  if (pictures == LiveCalmPictures.appleWindow) return LiveCalmBreakAction.leave;
  if (liveCalmClipAllowedIn(pictures)) {
    if (!liveCalmClipNeedsRoom(pictures)) return LiveCalmBreakAction.clip;
    if (room == null) return LiveCalmBreakAction.askRoom;
    if (room) return LiveCalmBreakAction.clip;
  }
  return hostHeard ? LiveCalmBreakAction.quiet : LiveCalmBreakAction.leave;
}

/// What a running CALM! clip does when the pictures change under it (a
/// second picture opened, the grid went to four equal, side by side, a grid
/// picture made big, Apple's window).
enum LiveCalmChange {
  /// It goes on.
  keep,

  /// Ask the box for room; [toQuiet] or [toProgramme] when there is none.
  askRoom,

  /// The clip ends and the commercials come back SILENT, with the card: the
  /// sound rule takes the rest of the break, and fades the sound back when
  /// the programme returns.
  toQuiet,

  /// The clip ends and the commercials come back (the picture has no sound,
  /// or is in Apple's window).
  toProgramme,
}

LiveCalmChange liveCalmOnPicturesChange({
  required LiveCalmPictures now,
  required bool? room,
  required bool hostHeard,
}) {
  if (now == LiveCalmPictures.appleWindow) return LiveCalmChange.toProgramme;
  if (liveCalmClipAllowedIn(now)) {
    if (!liveCalmClipNeedsRoom(now)) return LiveCalmChange.keep;
    if (room == null) return LiveCalmChange.askRoom;
    if (room) return LiveCalmChange.keep;
  }
  return hostHeard ? LiveCalmChange.toQuiet : LiveCalmChange.toProgramme;
}

/// How long the box's answer about room is used before it is asked again.
/// Long enough that one break asks once; short enough that a box that ran
/// short since is asked again before the next break.
const Duration kLiveCalmRoomAnswerAge = Duration(seconds: 30);

// ---------------------------------------------------------------------------
// The sound rule: when one picture's commercials go quiet
// ---------------------------------------------------------------------------

/// How long a break whose end is still open may go without its end moving
/// before the programme is judged back and the sound returns. One read of the
/// marks and a margin: where the source marks its own adverts (cues) the
/// house publishes every 10 s and the app reads every 10 s; where comskip
/// finds them (detect) both are every 30 s, and comskip moves an end in 15 s
/// steps while commercials go on.
///
/// Detect mode is 75 s (the owner, 2026-11-23): comskip can hold a break's end for
/// two minutes while the commercials go on (KAAA on the A12: published
/// 99-166 s at 10:37:39, nothing for 121 s, then 99-287 s), so one read and
/// a margin brought the commercials' sound back mid-break. 75 s lets about
/// 10 s through in that case and keeps a real ending's programme faded no
/// longer than that.
Duration liveQuietStaleAfter(LiveBufferMode mode) => mode == LiveBufferMode.cues
    ? const Duration(seconds: 20)
    : const Duration(seconds: 75);

/// PROGRAMME FIRST (the owner 2026-11-28, the A19 on KBBBFOX: the game stayed
/// silent ~75 s after a pod, "Let the calm turn off as soon as ads are over,
/// I'd rather listen to the last couple of ads then cover an actual show"):
/// how far past a break's end the remote site must have analysed, with no growth
/// on the latest read, for the sound to come back at that end. Was
/// [kLiveCalmThroughRunning] (15 s). The remote site (server-live-comskip
/// v1.3.7) holds its analysed-through 1 s past an end while it looks for the
/// pod's next spot boundary, and lets it run to what it has decoded once 3 s
/// have passed with none: 2 s lies between, so the hold reads as a break
/// still running and the remote site's first word that it ended gives the sound
/// back. A later spot of the same pod fades it again (its stretch past the
/// end grows the break); a spot heard is the price, never the programme.
const Duration kLiveQuietThroughSettled = Duration(seconds: 2);

/// The longest the sound is ever held down for one break: the server's own
/// cap on a break with no end (`CALM_LIVE_BREAK_MAX_S`, 7 min).
const Duration kLiveQuietCeiling = Duration(minutes: 7);

/// A position this far before the break's start is the viewer having
/// rewound out of it.
const Duration kLiveQuietRewoundOut = Duration(seconds: 5);

/// Why a quiet break ended.
enum LiveQuietEnd {
  /// The programme is back: the viewer passed a settled end, or an open
  /// break stopped growing.
  programme,

  /// The house took the break back (it is no longer in the marks).
  takenBack,

  /// The viewer rewound out of it.
  rewound,

  /// [kLiveQuietCeiling].
  ceiling,

  /// Back on the picture: the commercials' sound, at the viewer's word.
  back,

  /// The picture lost the sound, closed, or changed channel: nothing to
  /// give back (it is silent, or gone).
  gone,

  /// A CALM! clip takes the rest of the break.
  toCalm,
}

/// One picture's sound rule over its breaks: whether to go quiet now, and
/// when to give the sound back. Pure; the caller feeds it each read of the
/// marks and each tick of the clock.
///
/// ENTRY is CALM!'s own rule for a buffer's break
/// ([liveCalmBufferBreakToFill], with review I2's at-live rule for detect
/// mode), and one more that only the sound rule needs: a break whose end
/// is still open is faded only when it GREW on the latest read, or the
/// viewer is still before its published end. A pod that has just ended
/// has not grown, so its programme is never faded.
///
/// EXIT, first that applies: Back; the break gone from the marks; the
/// viewer rewound out of it; a settled end passed; an open break that has
/// not grown for [liveQuietStaleAfter] with the viewer past its end (75 s
/// in detect mode, the owner 2026-11-23; no longer "an end more than 45 s behind
/// what was written", which ended a fade while comskip held a running
/// break's end); [kLiveQuietCeiling].
class LiveQuietTracker {
  LiveQuietTracker();

  final LiveCalmBreaks _answered =
      LiveCalmBreaks(forgetAheadOnlyAfterViewerMove: true);

  /// The viewer pressed something that may move the playhead
  /// ([LiveCalmBreaks.noteViewerMove]).
  void noteViewerMove() => _answered.noteViewerMove();

  CommercialBreak? _break;
  DateTime? _since;
  DateTime? _lastGrew;
  bool _open = false;

  /// The break whose sound is down now, or null.
  CommercialBreak? get quietBreak => _break;
  bool get isQuiet => _break != null;

  /// When the sound went down.
  DateTime? get since => _since;

  /// The break to go quiet over now, or null. Not while already quiet.
  CommercialBreak? toQuiet({
    required CommercialMarks marks,
    required Set<Duration> growing,
    required Duration position,
    required Duration recorded,
    required LiveBufferMode mode,
    Set<Duration> snapped = const <Duration>{},
    Duration? analysedThrough,
  }) {
    if (_break != null) return null;
    final b = liveCalmBufferBreakToFill(
      _answered,
      marks,
      position: position,
      recorded: recorded,
      mode: mode,
      growing: growing,
      snapped: snapped,
      analysedThrough: analysedThrough,
    );
    if (b == null) return null;
    final open = liveCalmBreakOpen(b, recorded: recorded, mode: mode);
    if (open && position >= b.end && !_grew(growing, b)) return null;
    return b;
  }

  /// The sound goes down over [b] now. [open]: its end may still grow.
  void begin(CommercialBreak b, {required bool open, required DateTime now}) {
    _break = b;
    _since = now;
    _lastGrew = now;
    _open = open;
  }

  /// One read or one tick, with the sound down: null while it stays down,
  /// else why it comes back. [recordedAtRead] is what had been written when
  /// the marks were last read (detect mode's freshness is judged there, not
  /// against the clock, which a read's age would move).
  ///
  /// [growing] is the latest read's ([readAt]): a break seen growing there
  /// last grew then, however many ticks later this is asked.
  LiveQuietEnd? step({
    required CommercialMarks marks,
    required Set<Duration> growing,
    required DateTime? readAt,
    required Duration position,
    required Duration recorded,
    required Duration recordedAtRead,
    required LiveBufferMode mode,
    required DateTime now,
    bool marksAreThisPictures = true,
    Duration? analysedThrough,
  }) {
    final b = _break;
    final since = _since;
    if (b == null || since == null) return null;
    CommercialBreak? found;
    for (final m in marks.breaks) {
      final same = (m.start - b.start).abs() <= LiveCalmBreaks.sameBreakWithin ||
          (b.start >= m.start && b.start < m.end);
      if (same) {
        found = m;
        break;
      }
    }
    if (found == null) {
      return marksAreThisPictures ? LiveQuietEnd.takenBack : null;
    }
    _break = found;
    final last = _lastGrew;
    if (readAt != null &&
        _grew(growing, found) &&
        (last == null || readAt.isAfter(last))) {
      _lastGrew = readAt;
    }
    if (position < found.start - kLiveQuietRewoundOut) {
      return LiveQuietEnd.rewound;
    }
    if (now.difference(since) >= kLiveQuietCeiling) return LiveQuietEnd.ceiling;
    // SETTLED BY THE ISLAND'S OWN WORD (2026-11-26, the A19 on KBBBFOX
    // during the football: the break ended at 288.7 s, published by
    // 17:07:39, and the game stayed silent until about 17:09 waiting out the
    // two-minute settle lag). The remote site has analysed more than
    // [kLiveQuietThroughSettled] past the end and the latest read did not
    // grow it: the end is where the programme came back, now.
    final settledByThrough = analysedThrough != null &&
        analysedThrough - found.end > kLiveQuietThroughSettled &&
        !_grew(growing, found);
    final open = !settledByThrough &&
        liveCalmBreakOpen(found, recorded: recorded, mode: mode);
    if (!open || !_open) {
      // A settled end (or a break that was known whole when the sound went
      // down): the programme is back at that end.
      return position >= found.end ? LiveQuietEnd.programme : null;
    }
    final lastGrew = _lastGrew ?? since;
    if (position >= found.end &&
        now.difference(lastGrew) >= liveQuietStaleAfter(mode)) {
      return LiveQuietEnd.programme;
    }
    return null;
  }

  /// The sound is back for [why]. The break is answered: it is not faded
  /// again (a Back, a picture that lost the sound) or, when the programme
  /// came back, only a later stretch of it that grows past where it ended.
  CommercialBreak? end(LiveQuietEnd why) {
    final b = _break;
    _break = null;
    _since = null;
    _lastGrew = null;
    if (b == null) return null;
    switch (why) {
      case LiveQuietEnd.programme:
        // One pod, one answer (the owner 2026-11-28, "jumping all over the
        // place"): the pod's next spots are heard, not faded each in turn.
        _answered.noteReleased(b);
      case LiveQuietEnd.ceiling:
        _answered.noteFilled(b, b.end);
      case LiveQuietEnd.back:
      case LiveQuietEnd.gone:
      case LiveQuietEnd.toCalm:
      case LiveQuietEnd.takenBack:
        _answered.noteLeft(b);
      case LiveQuietEnd.rewound:
        break;
    }
    return b;
  }

  /// A break answered elsewhere (CALM! covered it, or the viewer pressed Back
  /// on its clip): not faded again.
  void noteLeft(CommercialBreak b) => _answered.noteLeft(b);

  /// Another channel or another file: nothing answered carries over.
  void clear() {
    _break = null;
    _since = null;
    _lastGrew = null;
    _answered.clear();
  }

  static bool _grew(Set<Duration> growing, CommercialBreak b) => growing.any(
        (s) => (s - b.start).abs() <= LiveCalmBreaks.sameBreakWithin,
      );
}

// ---------------------------------------------------------------------------
// The fade
// ---------------------------------------------------------------------------

/// The sound rule's level, 1 (as it was) to 0 (gone), eased by a timer. The
/// owner multiplies the picture's own volume by it and writes the result
/// ([apply] is called at every step). The fades are slower than CALM!'s
/// one second: the commercials go away, they are not cut.
class LiveQuietFade {
  LiveQuietFade({
    required this.apply,
    this.out = const Duration(seconds: 3),
    this.back = const Duration(milliseconds: 1500),
    this.tick = const Duration(milliseconds: 100),
  });

  /// Called with every new level.
  final void Function(double level) apply;
  final Duration out;
  final Duration back;
  final Duration tick;

  double _level = 1;
  double get level => _level;
  int _generation = 0;
  Timer? _timer;
  bool _disposed = false;

  /// Eases the sound away.
  void fadeOut() => _rampTo(0, out);

  /// Eases it back.
  void fadeBack() => _rampTo(1, back);

  /// At once, with no ease (a picture that lost the sound, or a clip that
  /// faded through dark already).
  void setNow(double level) {
    _generation++;
    _timer?.cancel();
    _timer = null;
    _set(level);
  }

  /// At once, and WITHOUT [apply]: the caller has already put the sound
  /// where it should be (a CALM! clip taking a break from the sound rule,
  /// faded through dark, whose own fade eases its sound in).
  void setSilently(double level) {
    _generation++;
    _timer?.cancel();
    _timer = null;
    _level = level < 0 ? 0.0 : (level > 1 ? 1.0 : level);
  }

  void _rampTo(double to, Duration over) {
    final gen = ++_generation;
    _timer?.cancel();
    _timer = null;
    final from = _level;
    if (CalmFade.instantForTests || over <= Duration.zero || from == to) {
      _set(to);
      return;
    }
    final steps = (over.inMicroseconds / tick.inMicroseconds).ceil();
    var i = 0;
    _timer = Timer.periodic(tick, (t) {
      if (gen != _generation || _disposed) {
        t.cancel();
        return;
      }
      i++;
      _set(from + (to - from) * (i / steps));
      if (i >= steps) {
        t.cancel();
        if (identical(_timer, t)) _timer = null;
      }
    });
  }

  void _set(double v) {
    final clamped = v < 0 ? 0.0 : (v > 1 ? 1.0 : v);
    if (clamped == _level) return;
    _level = clamped;
    if (!_disposed) apply(clamped);
  }

  void dispose() {
    _disposed = true;
    _generation++;
    _timer?.cancel();
    _timer = null;
  }
}

// ---------------------------------------------------------------------------
// The words
// ---------------------------------------------------------------------------

/// The card on a picture whose commercials' sound the sound rule has taken
/// (the owner, 2026-11-23: it must say plainly that the commercials' SOUND is being
/// replaced, and still be witty). Same card, same two lines as CALM!'s own
/// ("Your commercials are being replaced. Be CALM!" / "Press Back to watch
/// them"), at the 23 pt floor or above. No em dashes, no architecture words.
const ({String title, String hint}) kLiveQuietCueText = (
  title: 'Shh. CALM! swapped the commercials\' sound for quiet.',
  hint: 'Press Back to hear them',
);

/// The drafts the owner chose from (2026-11-23: he picked "Shh. CALM! swapped the
/// commercials' sound for quiet.", option 2), the chosen one first. A test
/// holds every one to the same rules as the shipped line.
const List<String> kLiveQuietCueDrafts = <String>[
  'Shh. CALM! swapped the commercials\' sound for quiet.',
  'Commercial sound replaced with sweet silence. Be CALM!',
  'These commercials lost their voice. Be CALM!',
  'Commercial noise out, peace and quiet in. Be CALM!',
  'The commercials are on mute. CALM! has the remote.',
];
