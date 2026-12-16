import '../data/models/media_segment.dart';

/// One commercial break on an item's own axis (0 = the first frame of the
/// file or the recording).
class CommercialBreak {
  const CommercialBreak(this.start, this.end);

  final Duration start;
  final Duration end;

  @override
  bool operator ==(Object other) =>
      other is CommercialBreak && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'CommercialBreak(${start.inSeconds}-${end.inSeconds}s)';
}

/// The commercial marks of one item, for the TiVo jump (the owner, 2026-09-26: "the
/// junk to the next commercial, yes ... on a TiVo that works by fast
/// forwarding, then skipping while fast forwarding").
///
/// The marks are the same media segments the skip card reads
/// ([MediaSegmentType.commercial], written by the server's advert analysis
/// about ten minutes after a recording ends). Every break has two marks, its
/// start and its end, so a click while fast-forwarding outside a break lands
/// on the next break's start and a click inside a break lands on its end:
/// both are simply "the next mark ahead". Rewinding is the same rule the other
/// way.
///
/// No marks (live television, a recording not analysed yet, a film) is the
/// empty list, and the transport then does exactly what it did before marks
/// existed.
class CommercialMarks {
  const CommercialMarks._(this.breaks);

  static const CommercialMarks empty = CommercialMarks._(<CommercialBreak>[]);

  /// Breaks shorter than this are not breaks worth a mark; they are the
  /// analysis rounding a scene cut.
  static const Duration shortestBreak = Duration(seconds: 1);

  /// Breaks this close together are one break. Two adverts the analysis
  /// split with a black frame between them would otherwise put a mark in
  /// the middle of the break, and the click would stop there.
  static const Duration joinGap = Duration(seconds: 1);

  /// How far past a mark the playhead must be before that mark is behind
  /// it. A click straight after a jump lands on the mark itself; without
  /// this the next click could pick that same mark again and go nowhere.
  static const Duration tolerance = Duration(seconds: 1);

  /// Sorted, merged, commercial breaks only.
  final List<CommercialBreak> breaks;

  bool get isEmpty => breaks.isEmpty;

  factory CommercialMarks.fromSegments(Iterable<MediaSegment> segments) {
    final found = <CommercialBreak>[
      for (final s in segments)
        if (s.type == MediaSegmentType.commercial &&
            s.end - s.start >= shortestBreak)
          CommercialBreak(s.start, s.end),
    ]..sort((a, b) => a.start.compareTo(b.start));
    final merged = <CommercialBreak>[];
    for (final b in found) {
      if (merged.isNotEmpty && b.start - merged.last.end <= joinGap) {
        final last = merged.removeLast();
        merged.add(CommercialBreak(
          last.start,
          b.end > last.end ? b.end : last.end,
        ));
      } else {
        merged.add(b);
      }
    }
    return merged.isEmpty ? empty : CommercialMarks._(merged);
  }

  /// Every mark, in order: each break's start and end.
  List<Duration> get marks => <Duration>[
        for (final b in breaks) ...[b.start, b.end],
      ];

  /// The mark a click would jump to from [from]: the first one more than
  /// [tolerance] ahead when [forward], the last one more than [tolerance]
  /// behind otherwise. Marks outside [earliest] .. [latest] cannot be
  /// reached and are passed over. Null when there is none, which means the
  /// click does what it did before marks existed.
  static Duration? next(
    List<Duration> marks, {
    required Duration from,
    required bool forward,
    Duration? earliest,
    Duration? latest,
  }) {
    bool reachable(Duration m) =>
        (earliest == null || m >= earliest) && (latest == null || m <= latest);
    if (forward) {
      for (final m in marks) {
        if (m > from + tolerance && reachable(m)) return m;
      }
      return null;
    }
    for (final m in marks.reversed) {
      if (m < from - tolerance && reachable(m)) return m;
    }
    return null;
  }
}
