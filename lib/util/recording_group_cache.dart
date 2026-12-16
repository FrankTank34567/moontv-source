import 'package:flutter/foundation.dart';

import '../data/viewmodels/recordings_view_model.dart';
import 'recording_grouping.dart';

/// Keeps the answer [groupRecordings] gave for a list of recordings, so a
/// strip that has not changed is not gathered and sorted again.
///
/// WHY THIS EXISTS. The Recordings tab calls [groupRecordings] from `build`,
/// once per collapsing strip, and `build` runs on every `setState` -- which on
/// this screen includes every single move of focus, because focusing a card
/// tells the view model and the view model tells its listeners. That was
/// harmless while a strip held sixty recordings and cost 0.04 ms to gather.
/// It stops being harmless the moment the strips hold everything: measured AOT
/// on arm64, gathering 1805 recordings into 51 shows costs 1.35 ms, and the
/// four collapsing strips together hold about 3700 rows on the household's own
/// box. That is several milliseconds of sorting between pressing right on the
/// remote and the highlight moving, paid again on every press, for an answer
/// that cannot have changed.
///
/// So reachability and smooth focus are not a trade here: the list is gathered
/// when it arrives and not again until it is replaced.
///
/// HOW STALENESS IS AVOIDED. The cache keys on the IDENTITY of the list, not
/// its contents, and [RecordingsViewModel] only ever replaces its lists whole
/// -- `_seriesRecordings = results[1]` and so on -- never appends to one in
/// place. A new list is therefore a new answer, and the same list is the same
/// answer. Anything that starts mutating a recordings list in place must
/// replace it instead, or this will hand back the previous shape.
class RecordingGroupCache {
  final Map<Object, _CachedGrouping> _entries = <Object, _CachedGrouping>{};

  /// How many times any cache has actually gathered a strip, ever.
  ///
  /// The only way a test can tell the difference between this working and not
  /// working, because a cache that has stopped caching returns exactly the
  /// same rows -- just later, and again on every build. A counter is the
  /// cheapest honest witness: a screen test can force rebuilds and assert
  /// this did not move. Reset it in `setUp`.
  @visibleForTesting
  static int gatherings = 0;

  /// The rows for [items], gathered at most once per list.
  ///
  /// [key] separates the strips from each other, so the TV Series strip and
  /// the Kids strip do not evict one another on every build. [soonestFirst]
  /// is part of what is cached because it changes the row order, and the one
  /// strip that uses it is the strip of things that have not happened yet.
  List<RecordingGroup> groupsFor(
    Object key,
    List<RecordingItem> items, {
    bool soonestFirst = false,
  }) {
    final cached = _entries[key];
    if (cached != null &&
        identical(cached.source, items) &&
        cached.soonestFirst == soonestFirst) {
      return cached.groups;
    }
    gatherings++;
    final grouped = groupRecordings(items);
    final ordered = soonestFirst ? orderBySoonestStart(grouped) : grouped;
    _entries[key] = _CachedGrouping(
      source: items,
      soonestFirst: soonestFirst,
      groups: ordered,
    );
    return ordered;
  }

  /// How many strips are remembered. For tests, and for anybody wondering
  /// whether this grows: it holds one entry per strip and the strips are a
  /// fixed, named set.
  int get length => _entries.length;

  void clear() => _entries.clear();
}

class _CachedGrouping {
  const _CachedGrouping({
    required this.source,
    required this.soonestFirst,
    required this.groups,
  });

  final List<RecordingItem> source;
  final bool soonestFirst;
  final List<RecordingGroup> groups;
}
