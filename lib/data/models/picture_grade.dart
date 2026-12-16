/// The ONE place that decides whether one copy of something is better than
/// another copy of the same thing.
///
/// Nothing else in the app may rank pictures. Both ends of the mechanism read
/// this file: the card button that asks for a better copy, and the
/// [RuleIntent.betterCopy] rule that goes and gets it. If two places decided,
/// they would disagree about the same file and nobody could explain why.
///
/// WHY A WRITTEN RULE AND NOT A LABEL. This is measured, not theoretical. The
/// curated transfer that landed on 2026-09-14 found the stated resolution lying
/// in BOTH directions: files tagged 720p that were genuinely 480p, and files of
/// odd sizes such as 1280x718 that were legitimate 720p with two pixels of
/// encoder rounding. So:
///
///  1. This file reads the video stream's own measured `Width`/`Height` and
///     NEVER a file name, a `DisplayTitle`, a container or a release label. The
///     tag lies; the pixels are what the decoder actually got.
///  2. A rung is reached on a slack test, not on equality, because 718 is 720.
///
/// The rule that pass settled on was "passes if height >= 700 OR pixel area >=
/// 90% of 1280x720". That is preserved here exactly, and generalised by the
/// same shape to the other rungs -- see [_slackLines] and [_areaNumerator].
library;

/// How good a picture is, coarsely, because coarse is all that survives
/// contact with a household library assembled from an aerial, the internet and
/// a shelf of discs.
///
/// These names are for the code. Not one of them is ever shown to a viewer
/// (STANDING-RULES 13): the card says "Look for a better copy" and says nothing
/// about lines, pixels or where the copy would come from.
enum PictureGrade {
  /// Nothing measurable. NOT "bad" -- unknown, which is a different answer and
  /// is why [isBetterThan] refuses to order it in either direction.
  unknown,

  /// Below the 720 rung. Everything a videotape, a DVD or a standard-definition
  /// broadcast produces lands here.
  standardDefinition,

  /// The 1280x720 rung. The measured rule above is this rung, verbatim.
  hd720,

  /// The 1920x1080 rung.
  hd1080,

  /// The 3840x2160 rung.
  uhd4k,
}

/// One rung of the ladder, as a nominal frame. Nominal, because almost nothing
/// is exactly this size and the tests below are built around that fact.
class _Rung {
  const _Rung(this.grade, this.width, this.height);
  final PictureGrade grade;
  final int width;
  final int height;
}

/// Ladder, best first, so the first rung a copy reaches is its grade.
const List<_Rung> _ladder = <_Rung>[
  _Rung(PictureGrade.uhd4k, 3840, 2160),
  _Rung(PictureGrade.hd1080, 1920, 1080),
  _Rung(PictureGrade.hd720, 1280, 720),
  _Rung(PictureGrade.standardDefinition, 720, 480),
];

/// Lines of slack on the vertical axis.
///
/// 20 is not a taste. The curated transfer settled on "height >= 700" for the
/// 1280x720 rung, and 720 - 700 = 20. The files that forced it were 1280x718:
/// two pixels of encoder rounding, measured, not theorised. Every other rung
/// uses the same 20 lines rather than a second, invented number.
const int _slackLines = 20;

/// The area test, as a fraction: >= 90% of the rung's nominal pixel count.
/// 90 and 100 rather than 0.9 so the arithmetic stays in integers and a rung
/// cannot drift by a rounding error.
const int _areaNumerator = 90;
const int _areaDenominator = 100;

/// Grade one measured frame.
///
/// THREE tests, OR-ed, and each one exists because a real file needed it:
///
///  * HEIGHT, with slack. The measured case: 1280x718 is 720. Catches encoder
///    rounding and a few cropped lines on otherwise full-frame material.
///  * WIDTH, with the same slack scaled to the rung's aspect. Letterboxing eats
///    height and never width, so a 2.39:1 film encoded at 1920x804 or
///    3840x1600 is a 1080 and a 4K copy respectively. Without this test a
///    genuine 4K scope transfer grades below a full-frame 1080 one, and the
///    button would be withheld exactly where it is most wanted.
///  * AREA, at 90%. The measured backstop for frames that are an odd shape for
///    neither of the above reasons.
///
/// Returns [PictureGrade.unknown] for a frame with no usable numbers. It never
/// guesses, because a guessed grade is how a "better copy" ends up worse.
PictureGrade gradeFrame({int? width, int? height}) {
  final w = width ?? 0;
  final h = height ?? 0;
  if (w <= 0 || h <= 0) return PictureGrade.unknown;

  for (final rung in _ladder) {
    final widthSlack = _slackLines * rung.width ~/ rung.height;
    final reachesOnHeight = h >= rung.height - _slackLines;
    final reachesOnWidth = w >= rung.width - widthSlack;
    final reachesOnArea = w * h >=
        (rung.width * rung.height * _areaNumerator) ~/ _areaDenominator;
    if (reachesOnHeight || reachesOnWidth || reachesOnArea) {
      return rung.grade;
    }
  }

  // Smaller than the standard-definition rung in all three tests. Still a
  // picture, and still the worst one we can name, so it grades as standard
  // definition rather than unknown: we measured it, we just did not like it.
  return PictureGrade.standardDefinition;
}

extension PictureGradeOrder on PictureGrade {
  /// Position on the ladder. Null for [PictureGrade.unknown], which is the
  /// point: an unmeasured copy has no position and cannot be compared.
  int? get rungIndex => switch (this) {
        PictureGrade.unknown => null,
        PictureGrade.standardDefinition => 0,
        PictureGrade.hd720 => 1,
        PictureGrade.hd1080 => 2,
        PictureGrade.uhd4k => 3,
      };

  /// Strictly better on the ladder.
  ///
  /// An [PictureGrade.unknown] on EITHER side answers false in BOTH directions.
  /// That is deliberate and it is the whole defence of the household: an
  /// unknown copy must not be replaced on a hunch, and must not be offered as
  /// the replacement for anything either. "I could not determine it" is an
  /// answer, and here it means the button is not drawn.
  bool isBetterThan(PictureGrade other) {
    final a = rungIndex;
    final b = other.rungIndex;
    if (a == null || b == null) return false;
    return a > b;
  }

  /// The grade one rung up, or null at the top of the ladder and at unknown.
  ///
  /// Null is the "no better copy exists" answer in its purest form: nothing
  /// this household can receive beats a 4K copy, so the button is not offered
  /// on one, ever.
  PictureGrade? get nextRungUp => switch (this) {
        PictureGrade.unknown => null,
        PictureGrade.standardDefinition => PictureGrade.hd720,
        PictureGrade.hd720 => PictureGrade.hd1080,
        PictureGrade.hd1080 => PictureGrade.uhd4k,
        PictureGrade.uhd4k => null,
      };
}

/// The number to write into a Watch For rule's `QualityFloorHeight` so the
/// recorder itself refuses anything that is not genuinely better than the copy
/// already held.
///
/// WHY THIS IS NOT JUST `nextRungUp.height - 20`. The server field is a HEIGHT
/// in lines and nothing else -- it cannot express the width or area tests above.
/// A flat 1060 floor would throw away a genuinely-1080 scope encode at
/// 1920x804. So the floor is derived from the HELD copy's own measured aspect:
/// the next rung up, at the shape this particular title actually is.
///
///   1920 / (1280/720)  = 1080, minus 20 slack = 1060   (16:9, the measured case)
///   1920 / (1280/544)  =  816, minus 20 slack =  796   (2.35:1 scope)
///
/// For a 16:9 held copy this reduces to the measured rule exactly, which is the
/// test in test/data/models/picture_grade_test.dart that pins it.
///
/// Returns null when no floor can honestly be written: an unknown grade, a copy
/// already at the top of the ladder, or a frame with no usable aspect. A null
/// here means DO NOT CREATE THE RULE, not "create it with the usual floor" -- a
/// betterCopy rule with no floor is a rule that will happily record something
/// worse over the top of what the household already has.
int? qualityFloorToBeat({
  required PictureGrade held,
  required int? heldWidth,
  required int? heldHeight,
}) {
  final next = held.nextRungUp;
  if (next == null) return null;
  final w = heldWidth ?? 0;
  final h = heldHeight ?? 0;
  if (w <= 0 || h <= 0) return null;

  final nextRung = _ladder.firstWhere((r) => r.grade == next);
  final aspect = w / h;
  if (!aspect.isFinite || aspect <= 0) return null;

  final expectedHeight = (nextRung.width / aspect).round();
  final floor = expectedHeight - _slackLines;
  return floor > 0 ? floor : null;
}
