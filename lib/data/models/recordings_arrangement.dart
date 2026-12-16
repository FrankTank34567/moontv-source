import 'package:flutter/foundation.dart';

import '../../preference/preference_constants.dart';
import '../../util/recording_grouping.dart';
import '../viewmodels/recordings_view_model.dart';

/// How the Recordings List view is sorted, filtered and grouped.
///
/// the owner, 2026-10-11, looking at the List view on the TV: "List view is easy to
/// read, it should have all the same options as the libraries to organize it
/// and sort it." The Shows and Movies lists already sit under the library's
/// own toolbar (Sort & Filter, Grouping); Recordings had none of it. These
/// are the library's options, in the library's words wherever the words fit:
///
///  * Sort By: the library's Name, Date Added (here the day it was recorded),
///    Premiere Date (the original air date), Runtime and Rating; choosing the
///    selected one again flips its direction, as in the library dialog.
///  * Played Status: All, Watched, Unwatched, In Progress, the library's four.
///  * Grouping: the library's None, Genres, Parental Rating and Decade, with
///    Channel standing in for Studio (a recording's studio is its channel),
///    plus Show, and the strips the screen has always drawn (the default, so
///    nobody's screen changes until they ask).
///
/// Everything is worked out on the device from what the screen already holds:
/// Jellyfin ignores SortBy on /LiveTv/Recordings (measured 2026-09-19; see
/// `RecordingsViewModel._parseRecordings`), so asking the server is no option.
@immutable
class RecordingsArrangement {
  const RecordingsArrangement({
    this.sortBy = LibrarySortBy.dateAdded,
    this.direction = SortDirection.descending,
    this.played = PlayedStatusFilter.all,
    this.group = RecordingsGrouping.categories,
  });

  /// What the screen showed before there was a choice: the strips, newest
  /// recording first, everything in them.
  static const RecordingsArrangement standard = RecordingsArrangement();

  /// The library sorts that mean something for a recording, in the library
  /// dialog's order.
  static const List<LibrarySortBy> sortOptions = [
    LibrarySortBy.name,
    LibrarySortBy.dateAdded,
    LibrarySortBy.premiereDate,
    LibrarySortBy.rating,
    LibrarySortBy.runtime,
  ];

  final LibrarySortBy sortBy;
  final SortDirection direction;
  final PlayedStatusFilter played;
  final RecordingsGrouping group;

  bool get isStandard => this == standard;

  /// The direction a sort starts in when it is first chosen: A to Z for
  /// words, newest or longest first for dates and lengths.
  static SortDirection firstDirectionFor(LibrarySortBy sort) => switch (sort) {
    LibrarySortBy.name || LibrarySortBy.rating => SortDirection.ascending,
    _ => SortDirection.descending,
  };

  /// Choosing a sort: a new one starts in its own direction, the one already
  /// chosen flips (the library dialog's rule).
  RecordingsArrangement withSort(LibrarySortBy sort) => sort == sortBy
      ? copyWith(
          direction: direction == SortDirection.ascending
              ? SortDirection.descending
              : SortDirection.ascending,
        )
      : copyWith(sortBy: sort, direction: firstDirectionFor(sort));

  RecordingsArrangement copyWith({
    LibrarySortBy? sortBy,
    SortDirection? direction,
    PlayedStatusFilter? played,
    RecordingsGrouping? group,
  }) => RecordingsArrangement(
    sortBy: sortBy ?? this.sortBy,
    direction: direction ?? this.direction,
    played: played ?? this.played,
    group: group ?? this.group,
  );

  /// One short string, the shape kept on the device and on the server
  /// (`sort=name;dir=ascending;played=all;group=show`).
  String encode() =>
      'sort=${sortBy.name};dir=${direction.name};'
      'played=${played.name};group=${group.name}';

  /// Reads [encode]'s string. Anything unreadable falls back to [standard]
  /// part by part, so a value written by a later version never blanks the
  /// screen.
  static RecordingsArrangement decode(String? raw) {
    if (raw == null || raw.isEmpty) return standard;
    final parts = <String, String>{};
    for (final pair in raw.split(';')) {
      final i = pair.indexOf('=');
      if (i > 0) parts[pair.substring(0, i)] = pair.substring(i + 1);
    }
    T pick<T extends Enum>(List<T> values, String key, T fallback) =>
        values.where((v) => v.name == parts[key]).firstOrNull ?? fallback;
    final sort = pick(LibrarySortBy.values, 'sort', standard.sortBy);
    return RecordingsArrangement(
      sortBy: sortOptions.contains(sort) ? sort : standard.sortBy,
      direction: pick(SortDirection.values, 'dir', standard.direction),
      played: pick(PlayedStatusFilter.values, 'played', standard.played),
      group: pick(RecordingsGrouping.values, 'group', standard.group),
    );
  }

  /// Whether [item] passes the Played Status filter.
  bool admits(RecordingItem item) => switch (played) {
    PlayedStatusFilter.all => true,
    PlayedStatusFilter.watched => isWatchedRecording(item),
    PlayedStatusFilter.unwatched => !isWatchedRecording(item),
    PlayedStatusFilter.inProgress => isStartedRecording(item),
  };

  /// [items] filtered and sorted. A stable sort: recordings that tie keep the
  /// order they came in (newest recorded first), and the title breaks any
  /// tie on the sort key itself, as SortName does in the library.
  List<RecordingItem> filterAndSort(Iterable<RecordingItem> items) {
    final indexed = <(int, RecordingItem)>[];
    var i = 0;
    for (final item in items) {
      if (admits(item)) indexed.add((i, item));
      i++;
    }
    final sign = direction == SortDirection.ascending ? 1 : -1;
    indexed.sort((a, b) {
      final byKey = _compareKey(a.$2, b.$2);
      if (byKey != 0) return sign * byKey;
      if (sortBy != LibrarySortBy.name) {
        final byName = _titleOf(a.$2).compareTo(_titleOf(b.$2));
        if (byName != 0) return byName;
      }
      return a.$1.compareTo(b.$1);
    });
    return [for (final e in indexed) e.$2];
  }

  /// Compares the sort key; an item with no value for it goes last in either
  /// direction (by being "greater" ascending and "smaller" descending).
  int _compareKey(RecordingItem a, RecordingItem b) {
    int nullsLast(Comparable<dynamic>? x, Comparable<dynamic>? y) {
      if (x == null && y == null) return 0;
      final last = direction == SortDirection.ascending ? 1 : -1;
      if (x == null) return last;
      if (y == null) return -last;
      return x.compareTo(y);
    }

    return switch (sortBy) {
      LibrarySortBy.name => _titleOf(a).compareTo(_titleOf(b)),
      LibrarySortBy.premiereDate => nullsLast(_airDate(a), _airDate(b)),
      LibrarySortBy.rating => nullsLast(_rating(a), _rating(b)),
      LibrarySortBy.runtime => nullsLast(_length(a), _length(b)),
      _ => nullsLast(a.recordedAt, b.recordedAt),
    };
  }

  /// The headed lists the List view draws when [group] is not
  /// [RecordingsGrouping.categories]. [labels] supplies the few words that
  /// come from the translations.
  List<RecordingsListGroup> arrange(
    Iterable<RecordingItem> items, {
    required RecordingsGroupLabels labels,
  }) {
    final sorted = filterAndSort(items);
    if (sorted.isEmpty) return const [];
    if (group == RecordingsGrouping.none ||
        group == RecordingsGrouping.categories) {
      return [RecordingsListGroup(title: labels.everything, items: sorted)];
    }
    final buckets = <String, List<RecordingItem>>{};
    final unknown = <RecordingItem>[];
    for (final item in sorted) {
      final keys = _groupKeys(item, labels);
      if (keys.isEmpty) {
        unknown.add(item);
        continue;
      }
      for (final key in keys) {
        (buckets[key] ??= []).add(item);
      }
    }
    final titles = buckets.keys.toList()
      ..sort(
        group == RecordingsGrouping.decade
            // Newest decade first, as the recordings themselves read.
            ? (a, b) => b.compareTo(a)
            : (a, b) => a.toLowerCase().compareTo(b.toLowerCase()),
      );
    return [
      for (final title in titles)
        RecordingsListGroup(title: title, items: buckets[title]!),
      if (unknown.isNotEmpty)
        RecordingsListGroup(title: labels.unknown, items: unknown),
    ];
  }

  List<String> _groupKeys(RecordingItem item, RecordingsGroupLabels labels) {
    String? text(Object? value) {
      final s = value?.toString().trim();
      return s == null || s.isEmpty ? null : s;
    }

    switch (group) {
      case RecordingsGrouping.show:
        final show = text(item.seriesName);
        return show == null ? const [] : [show];
      case RecordingsGrouping.channel:
        final channel = text(item.channelName);
        return channel == null ? const [] : [channel];
      case RecordingsGrouping.parentalRatings:
        final rating = text(item.rawData['OfficialRating']);
        return rating == null ? const [] : [rating];
      case RecordingsGrouping.genres:
        final genres = item.rawData['Genres'];
        if (genres is! List) return const [];
        return {
          for (final g in genres)
            if (text(g) != null) text(g)!,
        }.toList();
      case RecordingsGrouping.decade:
        final year = _year(item);
        return year == null ? const [] : [labels.decade(year - year % 10)];
      case RecordingsGrouping.none:
      case RecordingsGrouping.categories:
        return const [];
    }
  }

  static String _titleOf(RecordingItem item) {
    final show = item.seriesName;
    return (show != null && show.isNotEmpty ? show : item.name).toLowerCase();
  }

  static DateTime? _airDate(RecordingItem item) {
    final value = item.rawData['PremiereDate'];
    return value is String ? DateTime.tryParse(value) : null;
  }

  static String? _rating(RecordingItem item) {
    final value = item.rawData['OfficialRating']?.toString().trim();
    return value == null || value.isEmpty ? null : value;
  }

  static num? _length(RecordingItem item) {
    final ticks = item.rawData['RunTimeTicks'];
    if (ticks is num && ticks > 0) return ticks;
    final start = item.startDate;
    final end = item.endDate;
    if (start != null && end != null && end.isAfter(start)) {
      return end.difference(start).inMicroseconds * 10;
    }
    return null;
  }

  static int? _year(RecordingItem item) {
    final year = item.rawData['ProductionYear'];
    if (year is num && year > 0) return year.toInt();
    return _airDate(item)?.year;
  }

  @override
  bool operator ==(Object other) =>
      other is RecordingsArrangement &&
      other.sortBy == sortBy &&
      other.direction == direction &&
      other.played == played &&
      other.group == group;

  @override
  int get hashCode => Object.hash(sortBy, direction, played, group);
}

/// The Recordings List view's Grouping choices.
enum RecordingsGrouping {
  /// The strips the screen has always drawn (TV Series, Movies, Recent, ...).
  categories,
  none,
  show,
  genres,
  channel,
  decade,
  parentalRatings,
}

/// One heading and its rows.
@immutable
class RecordingsListGroup {
  const RecordingsListGroup({required this.title, required this.items});
  final String title;
  final List<RecordingItem> items;
}

/// The words [RecordingsArrangement.arrange] needs from the translations.
@immutable
class RecordingsGroupLabels {
  const RecordingsGroupLabels({
    required this.everything,
    required this.unknown,
    required this.decade,
  });

  /// The one heading over an ungrouped list.
  final String everything;

  /// The heading for recordings with nothing to group them by.
  final String unknown;

  /// "1990s" for 1990.
  final String Function(int decadeStart) decade;
}

/// The words of the arrangement that the translations do not have yet.
/// TODO(l10n): literals until the next gen-l10n pass, as ViewModeWords.
abstract final class RecordingsArrangeWords {
  static const String dateRecorded = 'Date Recorded';
  static const String airDate = 'Original Air Date';
  static const String categories = 'Categories';
  static const String show = 'Show';
  static const String channel = 'Channel';
  static const String nothingMatches =
      'No recordings match. Sort & Filter changes what is shown.';
}
