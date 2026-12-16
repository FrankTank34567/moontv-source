/// The ONE place that decides whether one copy of something is better than
/// another. Pure Dart: no Flutter, no server client, no preferences, no clock.
///
/// WHY THIS FILE EXISTS AT ALL. Grep for `qualityOf`, `betterThan`,
/// `compareQuality`, `resolutionRank` across `lib/` on 2026-09-15 and nothing
/// comes back. Two callers are about to need the answer -- the "get a better
/// copy" press on a card, and the `RuleIntent.betterCopy` path in
/// `recording_rule_options.dart` that deliberately does NOT skip what the
/// household already holds. If those two ever answer differently about the
/// same file, nobody in the households can be told why one button lit up and
/// the other did not. So both read this, and this reads nothing else.
///
/// WHAT IT REFUSES TO READ, and this is the whole point of the file:
///   * the file name,
///   * the container,
///   * `MediaSource.Name` (which is where "1080p WEB-DL" style text lives),
///   * any pre-rendered label such as `AggregatedItem.videoResolution`.
/// Only the integers ffprobe measured off the video stream: `Width`,`Height`.
/// Every lie found in the curated transfer lived in a name or a tag; none of
/// them lived in the measured pair.
///
/// NOT THE ONLY PROPOSAL IN THE TREE. `lib/data/services/upgrade/` and
/// `lib/data/models/copy_grade.dart` landed from a parallel design in this
/// same run and answer the same question a different way (absolute slacks of
/// 20 lines and 32 pixels where this uses 3% of nominal; the same three OR-ed
/// clauses either way, and the same answer on every pair measured in this
/// library). Exactly one of the two ships. Two files that both claim to be
/// the one place are worse than either.
library;

/// A rung on the ladder. The nominal pair is the broadcast/mastering standard,
/// NOT what any particular file has to equal.
enum PictureTier {
  /// Below anything a television is sold as. Left deliberately unnamed in
  /// viewer-facing text: "we can get a better picture" is the sentence, never
  /// "your copy is bad".
  belowStandard(0, 0, 0),
  standard(480, 720, 480),
  high(720, 1280, 720),
  fullHigh(1080, 1920, 1080),
  ultra(2160, 3840, 2160);

  const PictureTier(this.qualityFloorHeight, this.nominalWidth, this.nominalHeight);

  /// The value that goes straight into `RecordingRuleOptions.qualityFloorHeight`
  /// and onto the wire in `UnifiedSearchRepository.setRuleSettings`. It is the
  /// same number the existing `qualityFloorLabel` switch already branches on
  /// (0 / 480 / 720 / 1080 / above), so the ladder and the words on the
  /// "Picture quality" row cannot drift apart.
  final int qualityFloorHeight;

  final int nominalWidth;
  final int nominalHeight;

  /// The next rung up, or null at the top. This is what an upgrade asks for.
  PictureTier? get nextUp {
    final i = index + 1;
    return i < PictureTier.values.length ? PictureTier.values[i] : null;
  }
}

/// Exactly what ffprobe measured, and nothing derived from it.
class MeasuredPicture {
  final int width;
  final int height;

  const MeasuredPicture(this.width, this.height);

  int get pixels => width * height;

  /// Reads the first video stream out of a raw Jellyfin item map.
  ///
  /// Measured on this server 2026-09-15, reading `jellyfin.db` read-only:
  /// 1933 video streams, 1881 episodes + 52 films = exactly one video stream
  /// per library item, and `select count(*) ... where b.Height <> m.Height`
  /// returned 0 -- the item-level Height never disagreed with the stream's.
  /// So "first video stream" is not a simplification on this library, it is
  /// the whole library. `items with >1 video stream` returned 0 as well, and
  /// only 2 items in the library carry a `PrimaryVersionId` at all.
  ///
  /// Returns null when there is no video stream or the pair is not a pair of
  /// positive integers. Null is a real answer here and it is honoured all the
  /// way to the button: see [QualityVerdict.cannotTell].
  static MeasuredPicture? fromItemJson(Map<String, dynamic> raw) {
    final direct = _streamsOf(raw['MediaStreams']);
    final found = _firstVideo(direct);
    if (found != null) return found;

    final sources = raw['MediaSources'];
    if (sources is List) {
      for (final source in sources) {
        if (source is! Map) continue;
        final nested = _firstVideo(_streamsOf(source['MediaStreams']));
        if (nested != null) return nested;
      }
    }
    return null;
  }

  static List<Map> _streamsOf(Object? value) =>
      value is List ? value.whereType<Map>().toList(growable: false) : const [];

  static MeasuredPicture? _firstVideo(List<Map> streams) {
    for (final stream in streams) {
      if (stream['Type'] != 'Video') continue;
      final w = _positiveInt(stream['Width']);
      final h = _positiveInt(stream['Height']);
      if (w == null || h == null) continue;
      return MeasuredPicture(w, h);
    }
    return null;
  }

  static int? _positiveInt(Object? value) {
    final n = value is int ? value : (value is num ? value.toInt() : null);
    return (n != null && n > 0) ? n : null;
  }

  @override
  String toString() => '${width}x$height';
}

/// Three answers, not two. [cannotTell] is not a soft [noBetter]: it is the
/// state where the app has no measurement, and the only safe thing to do with
/// it is the same thing it does with [noBetter] -- offer nothing.
enum QualityVerdict { better, noBetter, cannotTell }

class CopyQuality {
  const CopyQuality._();

  /// How far under nominal still counts as that tier, as a fraction.
  ///
  /// 3% of 720 is 21.6 lines, which puts the admission line at 698.4 -- the
  /// curated transfer settled on "height >= 700", and 698.4 accepts everything
  /// 700 accepted. It is written as a fraction rather than a constant 20 so
  /// the same sentence works at 480 and at 2160 without a second rule.
  static const double heightSlack = 0.03;

  /// How much of the nominal pixel count still counts as that tier.
  ///
  /// Verbatim from the curated transfer's own rule: "pixel area >= 90% of
  /// 1280x720". Re-measured against this library on 2026-09-15 and it is
  /// still doing real work: `1280x696` (2 files) and `1280x688` (1 file) fail
  /// the height clause and pass on area (891,840 and 880,640 against a
  /// threshold of 829,440). Drop this clause and those three files become
  /// upgrade candidates that nothing better exists for.
  static const double areaShare = 0.90;

  /// Which rung a measured pair sits on. Null in, null out.
  ///
  /// THREE clauses, OR-ed, highest rung first. The third one is not in the
  /// curated transfer's written rule and it is the reason this function was
  /// measured again rather than copied:
  ///
  ///  1. `height >= nominal * 0.97`  -- catches encoder rounding.
  ///     Real rows on this server: 1280x718 (203 files), 1280x716 (31),
  ///     1280x714 (5), 1272x704, 1216x704, and 960x720 (21 files, a 4:3
  ///     720-line transfer whose area is only 691,200).
  ///  2. `width  >= nominal * 0.97`  -- catches scope ratios, where the
  ///     picture is full width and short.
  ///  3. `width*height >= nominal area * 0.90` -- catches everything else.
  ///
  /// WHAT CLAUSE 2 IS WORTH, counted, not guessed. Running the two-clause rule
  /// and the three-clause rule over every distinct (Width,Height) pair in this
  /// library on 2026-09-15:
  ///
  ///     two-clause:   {below: 33, 480: 88, 720: 1565, 1080: 247}
  ///     three-clause: {below: 23, 480: 98, 720: 1514, 1080: 298}
  ///
  /// The 51 files the width clause moves from 720 up to 1080 are
  /// 1920x800 (21), 1920x960 (15), 1920x808 (6), 1920x804 (5), and one each of
  /// 1912x792, 1920x792, 1920x816, 1920x880. Every one is a 2.35:1 or 2.40:1
  /// film at full 1920 width. Without clause 2 the card menu would offer "get
  /// a better copy" on 51 films that are already the best copy in the house,
  /// which for a library curated on quality is the failure that matters most.
  /// The other 10 it moves are 720x402, 720x404, 720x360 and 700x292 --
  /// scope-ratio standard definition, correctly called standard rather than
  /// "below".
  ///
  /// WHAT CLAUSE 2 CANNOT DO, said out loud: a scope film that was cropped or
  /// downscaled in width as well loses the clause and lands a rung low. No
  /// such file is in this library today (the lowest 1080-class width measured
  /// is 1912), so this is stated as a known edge and NOT patched with an
  /// aspect-ratio heuristic that nothing here could test.
  static PictureTier? tierOf(MeasuredPicture? picture) {
    if (picture == null) return null;
    for (final tier in PictureTier.values.reversed) {
      if (tier == PictureTier.belowStandard) break;
      if (picture.height >= tier.nominalHeight * (1 - heightSlack)) return tier;
      if (picture.width >= tier.nominalWidth * (1 - heightSlack)) return tier;
      if (picture.pixels >= tier.nominalWidth * tier.nominalHeight * areaShare) {
        return tier;
      }
    }
    return PictureTier.belowStandard;
  }

  /// Is [candidate] worth replacing [held] with?
  ///
  /// A WHOLE RUNG, or nothing. Same-rung differences -- a fatter bitrate, a
  /// newer codec, a bigger file -- are deliberately not "better" here. The
  /// household cannot see them on the television they own, the rule that would
  /// chase them has no floor to be written into (the wire field is a height in
  /// lines and nothing else), and a button that fires on invisible differences
  /// is a button that never goes away.
  ///
  /// Any missing measurement is [QualityVerdict.cannotTell], never a guess.
  /// A guide row is the case that matters: `UnifiedSearchResult` carries no
  /// Width, no Height and no resolution of any kind -- checked field by field
  /// on 2026-09-15 -- so nothing that arrives from the guide can ever be
  /// passed in here as a candidate and come back [better]. That is correct and
  /// it is why the over-the-air route in `upgrade_availability.dart` asks the
  /// recorder for a floor instead of claiming to know what will arrive.
  static QualityVerdict compare({
    required MeasuredPicture? held,
    required MeasuredPicture? candidate,
  }) {
    final a = tierOf(held);
    final b = tierOf(candidate);
    if (a == null || b == null) return QualityVerdict.cannotTell;
    return b.index > a.index ? QualityVerdict.better : QualityVerdict.noBetter;
  }

  /// The rung an upgrade should ask for, or null when there is nothing to ask
  /// for. Null here is the signal that the button must not be drawn: either
  /// nothing was measured, or the copy in the house is already at the top.
  ///
  /// [ceiling] is how far the household is willing to go. It exists because
  /// this server holds 1.9 TB on a 3.7 TB volume and 4K is not a thing three
  /// Apple TVs on this network should be silently promoted into; the caller
  /// passes what it means and this file does not decide policy.
  static PictureTier? wantedAbove(
    MeasuredPicture? held, {
    PictureTier ceiling = PictureTier.fullHigh,
  }) {
    final current = tierOf(held);
    if (current == null) return null;
    if (current.index >= ceiling.index) return null;
    return current.nextUp;
  }
}
