/// The one place that answers "is this copy better than that one".
///
/// WHY THIS FILE EXISTS AT ALL. Before it, a grep across lib/ for `qualityOf`,
/// `betterThan`, `compareQuality` and `resolutionRank` returned nothing
/// (coordinator, 2026-09-15). Two callers now need the answer -- the card's
/// "get a better copy" control and the [RuleIntent.betterCopy] path in
/// `live_tv_record_repository.dart` -- and if each worked it out for itself
/// they would eventually disagree about the same file, and nobody in this
/// household could be told why.
///
/// NOTHING HERE TALKS TO A SERVER. It is arithmetic over numbers that are
/// already in the item JSON, so it can be tested without a server and read
/// without one either.
library;

/// The rungs. Deliberately four and no more: these are the steps a television
/// is sold in, and a household that has never thought about scan lines should
/// not have to start now.
///
/// The ordering of the enum IS the ordering of quality. [CopyGrade.isBetterThan]
/// compares `index` and nothing else, which is why nothing may be inserted in
/// the middle of this list without reading every caller.
enum CopyTier {
  /// The dimensions were not there to measure. Never compared, never offered
  /// against; see [CopyGrade.measure], which returns null rather than this.
  unknown,

  /// Anything up to and including a full-frame standard definition picture.
  standard,

  /// 1280x720 and its honest neighbours.
  hd,

  /// 1920x1080 and its honest neighbours, including scope transfers whose
  /// frame is 1920 wide and far shorter than 1080.
  fullHd,

  /// 3840x2160. Reachable as a grade, never offered as a target -- see
  /// [CopyGrade.ceiling].
  ultraHd,
}

extension CopyTierFrame on CopyTier {
  /// The nominal frame height, in lines.
  int get lines => switch (this) {
        CopyTier.unknown => 0,
        CopyTier.standard => 480,
        CopyTier.hd => 720,
        CopyTier.fullHd => 1080,
        CopyTier.ultraHd => 2160,
      };

  /// The nominal frame width, in pixels.
  int get frameWidth => switch (this) {
        CopyTier.unknown => 0,
        CopyTier.standard => 720,
        CopyTier.hd => 1280,
        CopyTier.fullHd => 1920,
        CopyTier.ultraHd => 3840,
      };

  /// The nominal frame area, in pixels.
  int get pixels => lines * frameWidth;

  /// The viewer's words.
  ///
  /// Taken VERBATIM from `RecordingRuleOptions.qualityFloorLabel`
  /// (recording_rule_options.dart:1134) with the "or better" dropped, because
  /// there must be exactly one vocabulary for picture quality in this app. If
  /// that ladder is ever reworded, reword this with it in the same change.
  // TODO(l10n)
  String get label => switch (this) {
        CopyTier.unknown => 'Unknown',
        CopyTier.standard => 'Standard',
        CopyTier.hd => 'HD',
        CopyTier.fullHd => 'Full HD',
        CopyTier.ultraHd => '4K',
      };
}

/// What one held file actually is, measured rather than believed.
class CopyGrade {
  /// The measured frame, in pixels. Zero where the file did not say.
  final int width;
  final int height;

  /// The rung [width] x [height] reaches.
  final CopyTier tier;

  const CopyGrade({
    required this.width,
    required this.height,
    required this.tier,
  });

  // ---- the rule, and the measurements behind every constant in it ----

  /// How many lines short of the nominal frame still counts as reaching it.
  ///
  /// MEASURED, not chosen. The curated transfer that landed on 2026-09-14
  /// found files of odd sizes such as 1280x718 -- legitimate 720p with two
  /// lines of encoder rounding -- and the rule that pass settled on was
  /// "height >= 700 OR pixel area >= 90% of 1280x720". 700 is 720 - 20, and
  /// this constant is that 20.
  ///
  /// It is a FLAT number of lines, not a percentage, because the thing it
  /// models is flat: encoders round a frame to a multiple of 2, 8 or 16, and
  /// that rounding costs the same handful of lines whether the frame is 480
  /// or 2160 tall. A percentage would let a 4K rung slip by 64 lines, which is
  /// a different picture, not a rounding artefact.
  static const int kLineSlack = 20;

  /// The same allowance across the frame. Two mod-16 roundings.
  static const int kWidthSlack = 32;

  /// The area limb, as a percentage. The 90 is the measured one, unchanged.
  static const int kAreaPercent = 90;

  /// The highest rung this app will ever offer to move a copy TO.
  ///
  /// NOT the highest rung it can measure. Three reasons, all of them facts
  /// about this household rather than opinions:
  ///  1. The recorders top out here. The tuners give 1080i and the streamed
  ///     channels are mostly 720 lines or less, so over the air can never
  ///     deliver more than this.
  ///  2. Nothing in this app can prove a 4K copy of a given title exists
  ///     anywhere. Offering a control on the strength of a guess is exactly
  ///     the control-that-does-nothing the standing rules forbid.
  ///  3. The volume is 3.7 TB holding 1.9 TB (coordinator, 2026-09-15). A
  ///     household-wide move to 4K does not fit on it.
  ///
  /// Raising it is a one-line change here and nowhere else, which is the point
  /// of it being a constant in this file.
  static const CopyTier ceiling = CopyTier.fullHd;

  /// Whether a frame of [width] x [height] reaches [tier].
  ///
  /// THREE LIMBS, ANY ONE OF WHICH IS ENOUGH, and each limb is there because a
  /// real file in this library defeats the other two:
  ///
  ///  * HEIGHT, slackened. 1280x718 is 720p with two lines of rounding. This
  ///    is the measured rule from the curated transfer, unchanged.
  ///  * WIDTH, slackened. A 1920x800 scope film is a Full HD transfer with the
  ///    black bars cut off rather than encoded. Its height is 800 and its area
  ///    is 74% of a 1080 frame, so both other limbs would call it HD and offer
  ///    to "upgrade" a picture that is already as good as this house can get.
  ///  * AREA, at 90%. Catches anamorphic and odd-crop frames that are short in
  ///    one dimension and long in the other.
  ///
  /// THE GENEROSITY RUNS ONE WAY ON PURPOSE. Three OR-ed limbs grade a file
  /// HIGH when in doubt. That is the safe direction, because this grade is
  /// only ever applied to a file the household already holds, and grading it
  /// high means NOT offering an upgrade. The failure mode is a button that
  /// does not appear, which is the quiet one. The opposite error -- a button
  /// that appears, promises a better copy and fetches the same thing again --
  /// is the one the household would have to diagnose, and they will not.
  static bool frameReaches(int width, int height, CopyTier tier) {
    if (tier == CopyTier.unknown) return true;
    if (height >= tier.lines - kLineSlack) return true;
    if (width >= tier.frameWidth - kWidthSlack) return true;
    return width * height >= (tier.pixels * kAreaPercent) ~/ 100;
  }

  /// The highest rung [width] x [height] reaches.
  static CopyTier tierOfFrame(int width, int height) {
    if (width <= 0 && height <= 0) return CopyTier.unknown;
    var best = CopyTier.unknown;
    for (final tier in CopyTier.values) {
      if (tier == CopyTier.unknown) continue;
      if (frameReaches(width, height, tier)) best = tier;
    }
    return best;
  }

  /// Measures an item's best held copy, or null when it cannot be measured.
  ///
  /// NULL IS A REAL ANSWER AND MUST BE CARRIED, NOT DEFAULTED. An item with no
  /// dimensions is an item nothing can be claimed about, and the button has to
  /// be absent rather than guessing. This is the same discipline as the server
  /// flags in `unified_search_models.dart`: absent reads as "do not offer",
  /// never as a value.
  ///
  /// IT NEVER READS A LABEL. `DisplayTitle` on a Jellyfin video stream says
  /// things like "720p HEVC", and the curated transfer proved that string lies
  /// in both directions: files tagged 720p that were genuinely 480p, and
  /// genuine 720p files whose numbers looked wrong. Only Width and Height are
  /// read here, and only from a stream whose Type is Video.
  ///
  /// WHERE IT LOOKS. Jellyfin puts MediaStreams both at the top of the item
  /// and inside each entry of MediaSources; both are read, because which one
  /// arrives depends on the Fields the caller asked for. An item with several
  /// sources is graded at its BEST source, because that is the one the house
  /// plays.
  static CopyGrade? measure(Map<String, dynamic> itemJson) {
    var bestWidth = 0;
    var bestHeight = 0;
    var bestTier = CopyTier.unknown;

    void consider(Object? streams) {
      if (streams is! List) return;
      for (final stream in streams) {
        if (stream is! Map) continue;
        final type = (stream['Type'] as String?)?.toLowerCase();
        if (type != 'video') continue;
        final w = _toInt(stream['Width']) ?? 0;
        final h = _toInt(stream['Height']) ?? 0;
        if (w <= 0 && h <= 0) continue;
        final tier = tierOfFrame(w, h);
        if (tier.index > bestTier.index) {
          bestTier = tier;
          bestWidth = w;
          bestHeight = h;
        }
      }
    }

    consider(itemJson['MediaStreams']);
    final sources = itemJson['MediaSources'];
    if (sources is List) {
      for (final source in sources) {
        if (source is Map) consider(source['MediaStreams']);
      }
    }

    if (bestTier == CopyTier.unknown) return null;
    return CopyGrade(width: bestWidth, height: bestHeight, tier: bestTier);
  }

  /// Strictly a better picture, by rung.
  ///
  /// By RUNG, never by pixel count. 1290x716 has more pixels than 1280x720 and
  /// is not a better copy of anything; a comparison on area alone would churn
  /// the library forever swapping one 720p file for another.
  bool isBetterThan(CopyGrade other) => tier.index > other.tier.index;

  /// The rung immediately above this one, or null when there is nothing this
  /// app will offer to move to.
  ///
  /// This getter is the whole of "should the button be offered at all". A
  /// library curated on quality answers null here for most of its rows, and
  /// null means the control is ABSENT -- not greyed out, not present with an
  /// apology.
  CopyTier? get nextRung {
    if (tier == CopyTier.unknown) return null;
    if (tier.index >= ceiling.index) return null;
    return CopyTier.values[tier.index + 1];
  }

  /// The number to put in a rule's `QualityFloorHeight` so the recorder itself
  /// refuses anything that is not a step up.
  ///
  /// Null when [nextRung] is null. The slack is subtracted for the same reason
  /// it is subtracted in [frameReaches]: a genuine 720p airing described as
  /// 718 lines must not be refused by our own floor.
  ///
  /// A FLOOR IS A FILTER, NOT A PROMISE. The server compares it against the
  /// height the listing advertises, and the curated transfer proved listings
  /// lie. It cuts down how often the wrong thing arrives; it cannot stop it.
  /// The only thing that actually settles the question is measuring the file
  /// after it lands, which is [LibraryUpgradeService.verdictOnArrival].
  int? get floorLinesForNextRung {
    final next = nextRung;
    if (next == null) return null;
    return next.lines - kLineSlack;
  }

  @override
  String toString() => 'CopyGrade(${width}x$height, ${tier.name})';

  static int? _toInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
