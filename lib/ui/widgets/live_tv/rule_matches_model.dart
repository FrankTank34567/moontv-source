/// Turns a Unified Search response into "here is what this rule matches",
/// which is the whole point of the screen it feeds.
///
/// Why this exists (TIVO-DESIGN-PRINCIPLES.md §3): a WishList started life as a
/// *saved search you could browse*, and auto-record was a separate, explicit
/// toggle on top of it. The rule was a byproduct of a search already run and
/// liked -- never a form filled out cold. This project shipped the form first,
/// and the cost showed up immediately: a fulltext rule reading `Lions` is
/// scheduling "Wild Paws 24/7", and nothing in the app ever said so.
///
/// So the preview has two jobs, and the second one matters more than the first:
///  1. Show the upcoming airings the rule will catch.
///  2. **Show the ones the viewer probably did not mean.** A preview that only
///     lists the good matches would have looked perfectly healthy on the Lions
///     rule the morning it recorded a big-cat documentary marathon.
///
/// Empty is not an error (§3b): a rule is allowed to exist with zero current
/// matches, phrased as patience, never as a refusal.
library;

import 'package:server_core/server_core.dart';

import '../../../data/models/recording_rule_options.dart';
import '../../../util/calendar_days.dart';

/// Fetches the upcoming airings a phrase matches, for the preview.
///
/// Null means the preview cannot be shown at all -- no Unified Search plugin on
/// this server, or the call failed. An empty list is the opposite: a real,
/// legitimate "nothing on yet" (§3b). The two are never conflated.
typedef RuleMatchSearch = Future<List<UnifiedSearchResult>?> Function(
    String phrase);

/// Where the rule's phrase actually landed in a programme, and whether the
/// sport qualifier accepts it.
enum RuleMatchVerdict {
  /// The phrase is in the title or the subtitle *and* the sport qualifier
  /// accepts it. This is what the rule is for.
  wanted,

  /// The phrase is nowhere in the title or the subtitle -- it was found in the
  /// description. This is exactly how "Wild Paws 24/7" answers to `Lions`, and
  /// it records whether or not a sport is chosen, because TVHeadend's fulltext
  /// match reads the description too.
  looseMention,

  /// The phrase landed properly, but this is not the sport that was asked for.
  wrongSport,
}

/// One upcoming airing the rule matches.
class RuleMatch {
  final String title;
  final String? subtitle;
  final String? channelName;
  final String? channelNumber;
  final DateTime startLocal;
  final DateTime endLocal;

  /// The EPG `category` values (or Jellyfin `Genres`) this airing carried, if
  /// any. Empty is common on TVHeadend search results -- the plugin does not
  /// return the category array yet -- so the verdict falls back to text.
  final List<String> categories;

  final RuleMatchVerdict verdict;

  const RuleMatch({
    required this.title,
    required this.startLocal,
    required this.endLocal,
    required this.verdict,
    this.subtitle,
    this.channelName,
    this.channelNumber,
    this.categories = const <String>[],
  });

  bool get isWanted => verdict == RuleMatchVerdict.wanted;

  /// "N.1 KAAA", "KAAA", or null.
  String? get channelLabel {
    final name = channelName?.trim();
    final number = channelNumber?.trim();
    if (number != null && number.isNotEmpty && name != null && name.isNotEmpty) {
      return '$number $name';
    }
    if (name != null && name.isNotEmpty) return name;
    if (number != null && number.isNotEmpty) return number;
    return null;
  }

  /// The one line that says why this row is in the "you probably didn't mean
  /// this" group. Null for a wanted match.
  String? reason(SportFilter sport) => switch (verdict) {
        RuleMatchVerdict.wanted => null,
        // TODO(l10n)
        RuleMatchVerdict.looseMention =>
          'The name is only mentioned in the description, not in the title or '
              'the matchup.',
        // TODO(l10n)
        RuleMatchVerdict.wrongSport =>
          "This doesn't look like ${sport.label.toLowerCase()}.",
      };
}

/// The whole answer for one rule: what it catches, what it catches by accident,
/// and what the sport qualifier holds back.
class RuleMatchPreview {
  /// Airings the rule is for.
  final List<RuleMatch> wanted;

  /// Airings that **will be recorded** but probably were not meant. This list
  /// is the feature. It is never hidden behind a disclosure.
  final List<RuleMatch> unintended;

  /// Airings the sport qualifier holds back. Only ever non-empty when the
  /// recorder can actually enforce the qualifier -- otherwise a wrong-sport
  /// airing lands in [unintended] instead, because that is the truth.
  final List<RuleMatch> excluded;

  /// True when the search could not be run at all (no plugin on this server, or
  /// the call failed). Distinct from "nothing matched", which is a real answer.
  final bool unavailable;

  /// How many there really are, before the display cap. The three lists above
  /// are trimmed so the panel stays readable from a sofa; every *count* the UI
  /// says out loud comes from these, so a capped list can never understate how
  /// much a rule is about to record.
  final int? _totalWanted;
  final int? _totalUnintended;
  final int? _totalExcluded;

  const RuleMatchPreview({
    this.wanted = const <RuleMatch>[],
    this.unintended = const <RuleMatch>[],
    this.excluded = const <RuleMatch>[],
    this.unavailable = false,
    int? totalWanted,
    int? totalUnintended,
    int? totalExcluded,
  })  : _totalWanted = totalWanted,
        _totalUnintended = totalUnintended,
        _totalExcluded = totalExcluded;

  static const RuleMatchPreview unavailablePreview =
      RuleMatchPreview(unavailable: true);

  int get totalWanted => _totalWanted ?? wanted.length;
  int get totalUnintended => _totalUnintended ?? unintended.length;
  int get totalExcluded => _totalExcluded ?? excluded.length;

  /// How many of each group the panel is not showing.
  int get moreWanted => totalWanted - wanted.length;
  int get moreUnintended => totalUnintended - unintended.length;
  int get moreExcluded => totalExcluded - excluded.length;

  int get recordedCount => totalWanted + totalUnintended;
  bool get isEmpty =>
      totalWanted == 0 && totalUnintended == 0 && totalExcluded == 0;

  /// The headline. Counts what the rule *records*, not what it merely lists,
  /// because that is the number a viewer is deciding on.
  ///
  /// Empty is stated as patience, never as a failure (§3b, §7 rule 7).
  String headline() {
    // TODO(l10n)
    if (unavailable) {
      return "What this will record can't be shown here yet.";
    }
    if (recordedCount == 0) {
      // TODO(l10n)
      return "Nothing matching right now. We'll keep watching.";
    }
    final n = recordedCount;
    // TODO(l10n)
    final noun = n == 1 ? 'showing' : 'showings';
    return 'Records $n upcoming $noun';
  }

  /// The warning line above [unintended]. Null when there is nothing to warn
  /// about. Deliberately blunt -- this is the sentence that would have caught
  /// the Lions rule.
  String? warningLine() {
    if (totalUnintended == 0) return null;
    final n = totalUnintended;
    // TODO(l10n)
    return n == 1
        ? 'One of these is probably not what you meant:'
        : '$n of these are probably not what you meant:';
  }

  /// The line above [excluded]. Null when the qualifier is holding nothing back.
  String? excludedLine(SportFilter sport) {
    if (totalExcluded == 0) return null;
    final n = totalExcluded;
    // TODO(l10n)
    return n == 1
        ? 'One other showing matches the name but is not '
            '${sport.label.toLowerCase()}, so it is left alone:'
        : '$n other showings match the name but are not '
            '${sport.label.toLowerCase()}, so they are left alone:';
  }
}

/// Builds the preview.
///
/// [results] is a raw Unified Search response's `results`. [phrase] is what the
/// rule watches for. [options] supplies the sport qualifier *and* whether the
/// recorder can enforce it -- when it cannot, a wrong-sport airing is reported
/// as something that still records, because it does.
///
/// Only guide rows are considered: a standing antenna rule cannot record a
/// library item or a TMDb result, so listing them would overstate the rule.
/// Antenna programmes usually arrive twice (once from TVHeadend, once from
/// Jellyfin's guide); they are folded together on channel + start time, keeping
/// the TVHeadend identity and borrowing the Jellyfin row's `Genres`, which is
/// the only place a category currently survives the trip to the client.
RuleMatchPreview buildRuleMatchPreview({
  required List<UnifiedSearchResult> results,
  required String phrase,
  required RecordingRuleOptions options,
  required DateTime nowUtc,
  int limitPerGroup = 8,
}) {
  final needle = phrase.trim();
  if (needle.isEmpty) return const RuleMatchPreview();

  final merged = <String, _Row>{};
  for (final r in results) {
    if (r.source != UnifiedResultSource.tvHeadendGuide &&
        r.source != UnifiedResultSource.jellyfinGuide) {
      continue;
    }
    final start = r.startUtc;
    final end = r.endUtc;
    if (start == null || end == null) continue;
    if (!end.toUtc().isAfter(nowUtc.toUtc())) continue;

    final key = '${r.channelNumber ?? r.channelName ?? ''}'
        '|${start.toUtc().millisecondsSinceEpoch ~/ 60000}'
        '|${r.title.toLowerCase()}';
    final existing = merged[key];
    if (existing == null) {
      merged[key] = _Row.from(r);
    } else {
      existing.absorb(r);
    }
  }

  final rows = merged.values.toList()
    ..sort((a, b) => a.startUtc.compareTo(b.startUtc));

  final wanted = <RuleMatch>[];
  final unintended = <RuleMatch>[];
  final excluded = <RuleMatch>[];

  for (final row in rows) {
    // Where did the phrase land? TVHeadend's fulltext autorec reads title,
    // subtitle and description, so a description-only hit is a real match --
    // it is just very unlikely to be the one that was wanted.
    final inTitle = containsPhraseWord(row.title, needle);
    final inSubtitle =
        row.subtitle != null && containsPhraseWord(row.subtitle!, needle);
    final anchored = inTitle || inSubtitle;

    final sportOk = options.acceptsSport(
      categories: row.categories,
      text: '${row.title} ${row.subtitle ?? ''} ${row.description ?? ''}',
    );

    final RuleMatchVerdict verdict;
    if (!anchored) {
      verdict = RuleMatchVerdict.looseMention;
    } else if (!sportOk) {
      verdict = RuleMatchVerdict.wrongSport;
    } else {
      verdict = RuleMatchVerdict.wanted;
    }

    final match = row.toMatch(verdict);
    switch (verdict) {
      case RuleMatchVerdict.wanted:
        wanted.add(match);
      case RuleMatchVerdict.looseMention:
        unintended.add(match);
      case RuleMatchVerdict.wrongSport:
        // The honest split. Enforced => the recorder really does skip it.
        // Not enforced => it records anyway, and saying otherwise would be the
        // same half-kept promise `newOnlyCaveat` already refuses to make.
        (options.sportIsEnforced ? excluded : unintended).add(match);
    }
  }

  List<RuleMatch> capped(List<RuleMatch> l) =>
      l.length <= limitPerGroup ? l : l.sublist(0, limitPerGroup);

  return RuleMatchPreview(
    wanted: capped(wanted),
    // Never truncated below what the headline counts as a problem: the counts
    // below report the real lengths, so the cap only ever hides rows.
    unintended: capped(unintended),
    excluded: capped(excluded),
    totalWanted: wanted.length,
    totalUnintended: unintended.length,
    totalExcluded: excluded.length,
  );
}

/// "Tonight 7:30", "Today 11:00", "Sat 7:30", "Sep 20 7:30".
///
/// Same shape as the record sheet's `describeShowing` so the two screens read
/// as one product; evening starts at 17:00 local, as it does there.
String describeMatchWhen(
  DateTime startLocal,
  DateTime nowLocal,
  String Function(DateTime) formatTime,
) {
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];
  final sameDay = startLocal.year == nowLocal.year &&
      startLocal.month == nowLocal.month &&
      startLocal.day == nowLocal.day;
  if (sameDay) {
    // TODO(l10n)
    final day = startLocal.hour >= 17 ? 'Tonight' : 'Today';
    return '$day ${formatTime(startLocal)}';
  }
  final daysAhead = calendarDaysBetween(nowLocal, startLocal);
  if (daysAhead > 0 && daysAhead < 7) {
    return '${days[startLocal.weekday - 1]} ${formatTime(startLocal)}';
  }
  return '${months[startLocal.month - 1]} ${startLocal.day} '
      '${formatTime(startLocal)}';
}

/// One deduplicated guide row, built from up to two search results.
class _Row {
  final String title;
  String? subtitle;
  String? description;
  String? channelName;
  String? channelNumber;
  final DateTime startUtc;
  final DateTime endUtc;
  final List<String> categories;

  _Row({
    required this.title,
    required this.startUtc,
    required this.endUtc,
    this.subtitle,
    this.description,
    this.channelName,
    this.channelNumber,
    List<String>? categories,
  }) : categories = categories ?? <String>[];

  factory _Row.from(UnifiedSearchResult r) => _Row(
        title: r.title,
        startUtc: r.startUtc!.toUtc(),
        endUtc: r.endUtc!.toUtc(),
        subtitle: _clean(r.subtitle),
        description: _clean(r.description),
        channelName: _clean(r.channelName),
        channelNumber: _clean(r.channelNumber),
        categories: List<String>.from(r.genres),
      );

  /// Folds a duplicate of the same airing in, keeping whatever the first copy
  /// was missing. Genres only ever arrive on the Jellyfin copy.
  void absorb(UnifiedSearchResult r) {
    subtitle ??= _clean(r.subtitle);
    description ??= _clean(r.description);
    channelName ??= _clean(r.channelName);
    channelNumber ??= _clean(r.channelNumber);
    for (final g in r.genres) {
      if (!categories.contains(g)) categories.add(g);
    }
  }

  RuleMatch toMatch(RuleMatchVerdict verdict) => RuleMatch(
        title: title,
        subtitle: subtitle,
        channelName: channelName,
        channelNumber: channelNumber,
        startLocal: startUtc.toLocal(),
        endLocal: endUtc.toLocal(),
        categories: List<String>.unmodifiable(categories),
        verdict: verdict,
      );

  static String? _clean(String? v) {
    final t = v?.trim();
    return (t == null || t.isEmpty) ? null : t;
  }
}
