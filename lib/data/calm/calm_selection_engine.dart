/// Choosing which Calm clip fills an advert break, and where in it to start.
///
/// PURE LOGIC. Nothing in this file talks to a server, reads a clock, reads a
/// preference or builds a widget. Everything it needs arrives in the request:
/// the clips, the moment, the length of the break, the shape of the
/// programme. That is deliberate and it is the whole reason the feature
/// costs the server nothing at a break. It is also what makes it testable:
/// the same request always produces the same answer for the same [Random].
///
/// THE ALGORITHM THE OWNER SIGNED OFF (2026-09-15, restated in the tier 3 plan):
///
///   weight(clip) = season_weight(now) * hour_weight(now)
///   choose weighted-random among clips with weight > 0
///   if fewer than minimumPool qualify, DROP THE HOUR WEIGHTING FIRST, and
///     only then relax season
///   seek into the chosen clip at a random offset
///   cut out at the break's end, not at the clip's end
///
/// Season is the stronger signal and that is why hour goes first. The
/// manifest says it plainly: "a beach in January is wrong in a way a
/// starfield at 2pm simply is not."
///
/// THE DATE WINDOW SITS ABOVE ALL OF THAT AND IS NEVER RELAXED (2026-09-19).
/// A clip may be pinned to a run of calendar dates, and outside that run it
/// is not eligible at any stage, for any pool size, under any avoidance
/// set. It is applied once, as a filter, before the ladder is entered,
/// rather than as one more weight inside the ladder, because the ladder's
/// whole job is to give weights up. The clip this exists for is the log fire
/// with Christmas music playing under it: resurrecting that in April to fill
/// a thin pool is worse than showing the viewer the adverts, which is the
/// honest fallback and the one taken. See [CalmDateWindow] for the tag and
/// for why the seasons could not say this.
///
/// NO FORMAT GATE. An earlier draft filtered clips by dynamic range and
/// frame rate, on the theory that cutting between two of them would make the
/// television renegotiate and black the screen at both ends of the break.
/// the owner confirmed on 2026-09-19 that Match Dynamic Range and Match Frame Rate
/// are OFF on his Apple TVs, so the sets never renegotiate and the hazard
/// does not exist here. The filter came out. Every clip is eligible; the
/// format is still carried on the cue, and [CalmCue.mayRenegotiateDisplay]
/// still names every cut where it would have mattered, but nothing selects
/// on it. See calm_video_format.dart for the measured library and for what
/// cannot be determined from inside this repository.
library;

import 'dart:math';

import 'calm_clip.dart';
import 'calm_video_format.dart';

/// How much of the weighting had to be given up to fill the pool.
enum CalmRelaxation {
  /// Season and hour both applied. The ordinary case.
  none,

  /// Hour weighting dropped, season kept.
  hourDropped,

  /// Both dropped: every eligible clip equally likely. The last resort.
  ///
  /// "Eligible" still excludes a clip that is outside its date window. That
  /// gate is applied before any of this and no stage here can open it.
  seasonDropped,
}

/// How much repeat avoidance had to be given up.
enum CalmRepeatAvoidance {
  /// Neither the previous clip nor anything already seen in this programme.
  held,

  /// A clip already seen in this programme had to be used again, but not the
  /// one that played last.
  reusedWithinProgramme,

  /// The clip that played last had to play again. Only happens when there is
  /// nothing else at all, which today means a library of one.
  repeatedLastClip,
}

/// Why there is nothing to play.
///
/// Not an error, and never an error. It is a normal, expected answer that
/// means the break should be left to the skipping settings and the viewer
/// sees exactly what they saw before this feature existed.
///
/// Two reasons. An empty library, and, since 2026-09-19, a library in which
/// every clip is pinned to a calendar window that today is outside. Short of
/// those, the algorithm always yields a clip: the last relaxation stage
/// weights every in-window clip at 1 and the last avoidance stage excludes
/// nothing. Being an enum rather than a bare bool is what let the second
/// reason arrive without changing the shape 3.6 switches on, which is
/// exactly what it was made an enum for.
enum CalmNoCandidateReason {
  /// The library is empty, or the app has not loaded it yet. On 2026-09-19
  /// this was the live case: one clip indexed, and possibly none.
  nothingInLibrary,

  /// There are clips, and every one of them is pinned to a run of calendar
  /// dates that today is not in.
  ///
  /// The date window is the one gate no relaxation may open, so this is the
  /// answer rather than picking the least wrong out-of-window clip. It
  /// cannot happen while the library holds a single unwindowed clip, and
  /// today only the Christmas fireplace is windowed, so in practice it takes
  /// a library
  /// deliberately built out of nothing but seasonal specials. It is
  /// reported honestly anyway, because "there is nothing in the library" and
  /// "everything in the library is out of season" are different facts and a
  /// probe line that confuses them would cost an hour.
  outsideEveryDateWindow,
}

/// The engine's answer. Two shapes, and the caller must handle both.
///
/// A sealed type rather than a nullable cue, so 3.6's switch is exhaustive
/// and "there is nothing to play" cannot be read as a failure, a bug, or an
/// empty optional somebody forgot to check.
sealed class CalmSelection {
  const CalmSelection();

  /// The cue when there is one, null otherwise. For a caller that genuinely
  /// only wants the happy path; prefer switching on the type.
  CalmCue? get cueOrNull => switch (this) {
    CalmChosen(:final cue) => cue,
    CalmNothingToPlay() => null,
  };
}

/// Play this.
final class CalmChosen extends CalmSelection {
  const CalmChosen(this.cue);
  final CalmCue cue;

  @override
  String toString() => 'CalmChosen($cue)';
}

/// Play nothing. Leave the break to whatever the skipping settings say.
final class CalmNothingToPlay extends CalmSelection {
  const CalmNothingToPlay(this.reason);
  final CalmNoCandidateReason reason;

  @override
  String toString() => 'CalmNothingToPlay(${reason.name})';
}

/// Everything the engine needs to choose. Nothing is read from ambient state.
class CalmSelectionRequest {
  const CalmSelectionRequest({
    required this.clips,
    required this.now,
    required this.breakLength,
    this.programmeFormat = CalmVideoFormat.unknown,
    this.programmeId,
    this.minimumPool = kCalmMinimumPool,
  });

  /// The whole Calm library as the app already holds it. Never re-fetched
  /// here.
  final List<CalmClip> clips;

  /// The moment the break starts, in the viewer's own local time. Injected
  /// rather than read, so a test can sit in January at 3am.
  final DateTime now;

  /// How long the break runs. The Calm is cut out at the end of this, not at
  /// the end of the clip.
  final Duration breakLength;

  /// The shape of the programme being watched.
  ///
  /// Informational. Nothing is selected or excluded on it; it is carried so
  /// the cue can report honestly whether the cut is one that would matter on
  /// a set with Match Content turned on. Leaving it
  /// [CalmVideoFormat.unknown] costs nothing but the accuracy of that one
  /// report.
  final CalmVideoFormat programmeFormat;

  /// Which programme this break belongs to, so "the same clip twice in one
  /// programme" can be avoided. Null means the caller cannot say, and only
  /// the twice-in-a-row rule applies.
  final String? programmeId;

  /// How few clips may qualify before the weighting is relaxed. Defaults to
  /// the manifest's value.
  final int minimumPool;
}

/// The engine's answer: one clip, where to start it, and how long to stay.
class CalmCue {
  const CalmCue({
    required this.clipId,
    required this.startOffset,
    required this.playFor,
    required this.loop,
    required this.clipFormat,
    required this.programmeFormat,
    required this.relaxation,
    required this.repeatAvoidance,
    required this.poolSize,
    this.programmeId,
  });

  /// The server item id to play.
  final String clipId;

  /// Where to seek to inside the clip before showing it.
  final Duration startOffset;

  /// How long to stay in the clip. This is the break's length, never the
  /// clip's remaining length: the cut back to the programme happens at the
  /// end of the break.
  final Duration playFor;

  /// True when the clip is not long enough to cover the break from
  /// [startOffset] and has to wrap round to its own beginning. When this is
  /// true [startOffset] is always zero. See the note on
  /// [CalmSelector.select].
  final bool loop;

  final CalmVideoFormat clipFormat;

  /// Echoed back so a caller does not have to remember what it asked with.
  final CalmVideoFormat programmeFormat;

  /// True when this cut WOULD matter on a television that renegotiates its
  /// display mode: the range or the frame rate differs, or one of them was
  /// never measured.
  ///
  /// Purely a report. It changes nothing about the choice, and on this
  /// household's sets, where Match Dynamic Range and Match Frame Rate are
  /// off, it has no consequence at all. It exists because the original brief
  /// asked for the profile to be exposed rather than silently ignored, and
  /// because a set configured the other way would need exactly this.
  ///
  /// It is not a measurement of the television. Nothing in this repository
  /// can measure that.
  bool get mayRenegotiateDisplay =>
      !programmeFormat.sameRangeAs(clipFormat) ||
      !programmeFormat.sameFrameRateAs(clipFormat);

  final CalmRelaxation relaxation;
  final CalmRepeatAvoidance repeatAvoidance;

  /// How many clips the final pick was made from. One means the library has
  /// nothing else to offer, and every break will show the same clip.
  final int poolSize;

  final String? programmeId;

  @override
  String toString() =>
      'CalmCue($clipId at ${startOffset.inSeconds}s for '
      '${playFor.inSeconds}s${loop ? ', looping' : ''}, '
      '${relaxation.name}, ${repeatAvoidance.name}, pool $poolSize)';
}

/// Chooses Calm clips, and remembers just enough not to repeat itself.
///
/// One instance per playback session is the intended use. The memory it keeps
/// is two things and nothing else: the clip that played last, and the clips
/// already seen in the programme now playing.
class CalmSelector {
  /// [random] is injected so a test can assert a specific choice. Real
  /// randomness in a unit test is a flaky test.
  CalmSelector({Random? random}) : _random = random ?? Random();

  final Random _random;

  String? _lastClipId;
  String? _programmeId;
  final Set<String> _usedInProgramme = <String>{};

  /// The clip chosen at the previous break, or null before the first.
  String? get lastClipId => _lastClipId;

  /// The clips already used in the programme now playing.
  Set<String> get usedInCurrentProgramme =>
      Set<String>.unmodifiable(_usedInProgramme);

  /// Chooses a clip for one break.
  ///
  /// Returns [CalmChosen] with a cue, or [CalmNothingToPlay] with the reason.
  /// The second is a normal answer and never an error: the break is left to
  /// the skipping settings and the viewer sees exactly what they saw before
  /// this feature existed.
  ///
  /// This does NOT record the choice. Call [notePlayed] once the cue is
  /// actually used, so a caller that inspects a cue and decides against it
  /// does not burn the clip.
  ///
  /// WHAT HAPPENS WHEN THE CLIP IS SHORTER THAN THE BREAK. Clips that cover
  /// the break are preferred outright: if any clip in the pool is at least as
  /// long as the break, only those are in the running. Only when none are
  /// does the engine choose a short one, and then it starts at zero and sets
  /// [CalmCue.loop]. Running out of Calm part way through a break puts the
  /// advert back on screen, which is the one outcome this feature exists to
  /// prevent; an ambient vista that wraps round to its own beginning is not
  /// something this audience will notice. Starting at zero when looping is
  /// deliberate: the clip's own end-to-start join is the seam its author
  /// minimised, and a mid-clip start would add a second, worse one.
  CalmSelection select(CalmSelectionRequest request) {
    // Nothing is excluded on format: see the note at the top of this file
    // and in calm_video_format.dart.
    final library = request.clips;
    if (library.isEmpty) {
      return const CalmNothingToPlay(CalmNoCandidateReason.nothingInLibrary);
    }

    // THE DATE WINDOW, AND THE REASON IT IS HERE AND NOT IN _chooseStage.
    // Everything below this line gives something up when the pool is thin:
    // the stage ladder gives up the hour weighting and then the season, and
    // the avoidance ladder gives up not repeating. A date window must
    // survive all of it, so it is applied once, above all of it, to the
    // candidate list itself. Put it in the ladder as a weight and the final
    // stage, which weights every clip at 1, would hand the Christmas
    // fireplace back in April; that is the failure this whole gate exists to
    // prevent, and it would be worse than having no window at all.
    final candidates = <CalmClip>[
      for (final clip in library)
        if (clip.dateWindowWeight(request.now) > 0) clip,
    ];
    if (candidates.isEmpty) {
      return const CalmNothingToPlay(
        CalmNoCandidateReason.outsideEveryDateWindow,
      );
    }

    final withinProgramme =
        request.programmeId != null && request.programmeId == _programmeId;

    // The avoidance sets, strongest first. Repeating a clip is worse than a
    // slightly wrong season, so each is given up only after every stage of
    // season and hour relaxation has failed with it in place.
    final avoidSets = <(Set<String>, CalmRepeatAvoidance)>[
      (
        <String>{
          ?_lastClipId,
          if (withinProgramme) ..._usedInProgramme,
        },
        CalmRepeatAvoidance.held,
      ),
      (
        <String>{?_lastClipId},
        CalmRepeatAvoidance.reusedWithinProgramme,
      ),
      (const <String>{}, CalmRepeatAvoidance.repeatedLastClip),
    ];

    for (final (avoid, avoidance) in avoidSets) {
      final staged = _chooseStage(candidates, request, avoid);
      if (staged == null) continue;
      return CalmChosen(_cueFrom(request, staged, avoidance));
    }

    // Unreachable: the last avoid set is empty and the last stage weights
    // every candidate at its date-window weight, which is above zero for
    // everything left in [candidates], so it always yields the whole list.
    return const CalmNothingToPlay(CalmNoCandidateReason.nothingInLibrary);
  }

  /// Records that [cue] was actually played, so the next break avoids it.
  void notePlayed(CalmCue cue) {
    final programmeId = cue.programmeId;
    if (programmeId != _programmeId) {
      _programmeId = programmeId;
      _usedInProgramme.clear();
    }
    _usedInProgramme.add(cue.clipId);
    _lastClipId = cue.clipId;
  }

  /// Forgets what has been seen in the programme now playing, keeping the
  /// twice-in-a-row rule. Called when a different programme starts, for a
  /// caller that would rather say so than let [notePlayed] notice.
  void startProgramme(String? programmeId) {
    if (programmeId == _programmeId) return;
    _programmeId = programmeId;
    _usedInProgramme.clear();
  }

  /// Forgets everything. For a caller that wants a fresh session without a
  /// fresh engine.
  void reset() {
    _lastClipId = null;
    _programmeId = null;
    _usedInProgramme.clear();
  }

  /// Walks the three weighting stages and returns the first pool that is big
  /// enough, or the widest one when none is.
  _StagedPool? _chooseStage(
    List<CalmClip> candidates,
    CalmSelectionRequest request,
    Set<String> avoid,
  ) {
    final season = CalmSeason.of(request.now);
    final hour = CalmHour.of(request.now);
    final now = request.now;

    // The date-window weight is a factor of every stage, including the last
    // one. The gate itself was applied before this method was called, so
    // every clip here is in window and this factor is only ever the
    // in-window multiplier, which is 1 for every clip that is not windowed.
    // Carrying it through the last stage is what makes "the window is never
    // relaxed" true of the weight as well as of the gate.
    final stages = <(CalmRelaxation, double Function(CalmClip))>[
      (
        CalmRelaxation.none,
        (c) =>
            c.dateWindowWeight(now) *
            c.seasonWeight(season) *
            c.hourWeight(hour),
      ),
      (
        CalmRelaxation.hourDropped,
        (c) => c.dateWindowWeight(now) * c.seasonWeight(season),
      ),
      (CalmRelaxation.seasonDropped, (c) => c.dateWindowWeight(now)),
    ];

    _StagedPool? widest;
    for (final (relaxation, weigh) in stages) {
      final pool = <CalmClip>[];
      final weights = <double>[];
      for (final clip in candidates) {
        if (avoid.contains(clip.id)) continue;
        final weight = weigh(clip);
        if (weight <= 0) continue;
        pool.add(clip);
        weights.add(weight);
      }
      if (pool.isEmpty) continue;
      widest = _StagedPool(relaxation, pool, weights);
      if (pool.length >= request.minimumPool) return widest;
    }
    // Every stage was too small. The last non-empty one is the widest, since
    // each stage's pool contains the one before it.
    return widest;
  }

  CalmCue _cueFrom(
    CalmSelectionRequest request,
    _StagedPool staged,
    CalmRepeatAvoidance avoidance,
  ) {
    // Covering the break beats the weighting, because a clip that runs out
    // mid-break puts the advert back on screen.
    var pool = staged.clips;
    var weights = staged.weights;
    final covering = _indicesWhere(pool, (c) => c.covers(request.breakLength));
    final loop = covering.isEmpty;
    if (!loop) {
      (pool, weights) = _narrow(pool, weights, covering);
    }

    final chosen = pool[_weightedIndex(weights)];
    return CalmCue(
      clipId: chosen.id,
      startOffset: loop
          ? Duration.zero
          : _randomOffset(chosen.duration!, request.breakLength),
      playFor: request.breakLength,
      loop: loop,
      clipFormat: chosen.format,
      programmeFormat: request.programmeFormat,
      relaxation: staged.relaxation,
      repeatAvoidance: avoidance,
      poolSize: pool.length,
      programmeId: request.programmeId,
    );
  }

  /// A start point that still leaves the whole break's worth of clip after
  /// it. Always starting at zero would show the same opening every break.
  Duration _randomOffset(Duration clipLength, Duration breakLength) {
    final headroomMs = clipLength.inMilliseconds - breakLength.inMilliseconds;
    if (headroomMs <= 0) return Duration.zero;
    return Duration(milliseconds: _random.nextInt(headroomMs + 1));
  }

  int _weightedIndex(List<double> weights) {
    var total = 0.0;
    for (final w in weights) {
      total += w;
    }
    if (total <= 0) return 0;
    var target = _random.nextDouble() * total;
    for (var i = 0; i < weights.length; i++) {
      target -= weights[i];
      if (target < 0) return i;
    }
    // Floating point can leave target at exactly zero after the last
    // subtraction. The last entry is the right answer, not an error.
    return weights.length - 1;
  }

  static List<int> _indicesWhere(
    List<CalmClip> clips,
    bool Function(CalmClip) test,
  ) {
    final out = <int>[];
    for (var i = 0; i < clips.length; i++) {
      if (test(clips[i])) out.add(i);
    }
    return out;
  }

  static (List<CalmClip>, List<double>) _narrow(
    List<CalmClip> clips,
    List<double> weights,
    List<int> keep,
  ) => ([for (final i in keep) clips[i]], [for (final i in keep) weights[i]]);
}

class _StagedPool {
  const _StagedPool(this.relaxation, this.clips, this.weights);
  final CalmRelaxation relaxation;
  final List<CalmClip> clips;
  final List<double> weights;
}
