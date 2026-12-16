import 'picture_grade.dart';

/// What the household actually has, for exactly one thing it can watch.
///
/// A [HeldCopy] is the answer to "what is on the shelf", and it is deliberately
/// the only thing the layer above is allowed to ask about the shelf. Every
/// judgement -- is this beatable, what floor would beat it, is it even there --
/// is made from this and nothing else, so there is one description of the
/// household's library rather than one per screen.
///
/// Parsed straight from the server's item map because that is what every caller
/// already has in hand (`AggregatedItem.rawData`, an entry from
/// `ItemsApi.getEpisodes`, the item behind a card). Nothing here fetches.
class HeldCopy {
  const HeldCopy({
    required this.itemId,
    required this.title,
    required this.grade,
    this.seriesId,
    this.seasonNumber,
    this.episodeNumber,
    this.width,
    this.height,
    this.isPlaceholder = false,
  });

  /// The server's id for the item. Empty for a placeholder the server invented
  /// to stand in for an episode nobody has.
  final String itemId;

  /// The household's own words for it. Never decorated with a resolution, a
  /// source or a codec: this string can reach a screen.
  final String title;

  final String? seriesId;
  final int? seasonNumber;
  final int? episodeNumber;

  /// The measured frame, kept because [qualityFloorToBeat] needs the aspect and
  /// because a grade with no numbers behind it cannot be argued with later.
  final int? width;
  final int? height;

  /// True when the server is describing something that is NOT on the shelf: a
  /// virtual episode, a missing one, a disc placeholder.
  ///
  /// The predicate is duplicated from `lib/util/episode_playability.dart`
  /// (`_isExplicitPlaceholder`, which is private there) rather than shared,
  /// because this run may not edit existing files. THE TWO MUST AGREE. If one
  /// changes, change the other in the same commit, or the app will show an
  /// episode as playable that this layer counts as a gap.
  final bool isPlaceholder;

  /// The one ranking. See picture_grade.dart -- there is no second opinion.
  final PictureGrade grade;

  /// True when the shelf genuinely holds something measurable.
  bool get isRealAndMeasured =>
      !isPlaceholder && grade != PictureGrade.unknown;

  /// Read one item map. Returns a copy whose [grade] is the best of every media
  /// source on the item, because a household that has the same episode twice
  /// should be judged on the better of the two, not on whichever the server
  /// happened to list first.
  factory HeldCopy.fromItemJson(Map<String, dynamic> raw) {
    final placeholder = _isPlaceholder(raw);

    int? bestW;
    int? bestH;
    var best = PictureGrade.unknown;

    for (final frame in _videoFrames(raw)) {
      final g = gradeFrame(width: frame.$1, height: frame.$2);
      // Strictly better, so the FIRST frame at the winning grade is the one
      // whose aspect is remembered. Ties keep the earlier frame rather than
      // shuffling on a re-parse, which would make the floor jitter between
      // identical calls.
      if (best == PictureGrade.unknown || g.isBetterThan(best)) {
        best = g;
        bestW = frame.$1;
        bestH = frame.$2;
      }
    }

    return HeldCopy(
      itemId: (raw['Id'] as String?) ?? '',
      title: (raw['Name'] as String?)?.trim() ?? '',
      seriesId: raw['SeriesId'] as String?,
      seasonNumber: _toInt(raw['ParentIndexNumber']),
      episodeNumber: _toInt(raw['IndexNumber']),
      width: bestW,
      height: bestH,
      isPlaceholder: placeholder,
      // A placeholder is not a bad copy, it is the absence of one. Grading it
      // standardDefinition would make "fill in the gaps" and "get a better
      // copy" the same question, and they are not.
      grade: placeholder ? PictureGrade.unknown : best,
    );
  }

  /// Every video frame the item map describes, from the item's own
  /// `MediaStreams` and from each `MediaSources[].MediaStreams`.
  ///
  /// Both are read because the two shapes come back from different routes on
  /// the same server: a card's item carries the flattened `MediaStreams`, a
  /// detail fetch carries `MediaSources`. Reading only one is how a copy that
  /// is plainly 1080 on screen grades as unknown in code.
  static Iterable<(int?, int?)> _videoFrames(Map<String, dynamic> raw) sync* {
    yield* _framesIn(raw['MediaStreams']);
    final sources = raw['MediaSources'];
    if (sources is List) {
      for (final source in sources) {
        if (source is Map) {
          yield* _framesIn(source['MediaStreams']);
        }
      }
    }
  }

  static Iterable<(int?, int?)> _framesIn(Object? streams) sync* {
    if (streams is! List) return;
    for (final stream in streams) {
      if (stream is! Map) continue;
      if (stream['Type'] != 'Video') continue;
      yield (_toInt(stream['Width']), _toInt(stream['Height']));
    }
  }

  static bool _isPlaceholder(Map<String, dynamic> raw) {
    final locationType = (raw['LocationType'] as String?)?.toLowerCase();
    if (locationType == 'virtual') return true;
    return raw['IsVirtualItem'] == true ||
        raw['IsMissing'] == true ||
        raw['IsPlaceholder'] == true;
  }

  static int? _toInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
