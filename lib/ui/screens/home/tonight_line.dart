/// Home's "Tonight for you" line (.spec/HOME-REDESIGN-2026-10-24.md section
/// 3.3): one sentence at the top of Home with what matters tonight, at most
/// three facts, built only from the rows Home has already loaded. No fetch of
/// its own, nothing focusable, and nothing at all when there is nothing to
/// say. Behind the "Tonight for you" switch under Settings > Home, off by
/// default (a proposal the owner has not seen yet).
///
/// THE FACTS, in this order, the first three that hold
/// (test/ui/screens/home/tonight_line_test.dart pins each):
///
///  1. A followed team's game on now, or later inside the Live sports lead:
///     "Red Wings at Bruins, on now (FOX 2)", "Red Wings at Bruins, at
///     7:30 PM". A recorded game is not tonight's news.
///  2. New recordings: finished, not watched, not started, recorded in the
///     last day. "2 new recordings".
///  3. The newest arrival of the last day in the "Just arrived" row:
///     "Toy Box 5 arrived".
///  4. What is being recorded right now: "Trivia! is recording",
///     "Trivia! and 2 more are recording".
///
/// Only what the rows prove: a stamp on the item or the row it is in.
library;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/services/live_sports.dart' show isLiveSportItem;
import '../../../l10n/app_localizations.dart';
import '../../../util/clock_format.dart';
import 'home_reason.dart' show HomeArrivalFact;
import 'new_for_you_row.dart' show isArrivalCard, isRecordingCard;
import 'start_watching_row.dart'
    show
        StartWatchingKind,
        kYourTeamLead,
        startWatchingChannelLabel,
        startWatchingIsOnNow,
        startWatchingKindOf,
        startWatchingStartTime,
        startWatchingTeamOf;
import 'your_team_cards.dart' show isRecordedTeamCard;

/// How far back a recording or an arrival still counts as tonight's news.
const Duration kTonightNewsWindow = Duration(hours: 24);

/// At most this many facts in the line.
const int kTonightMaxFacts = 3;

/// Between the facts.
const String kTonightSeparator = ' · ';

/// The facts the line says, in order, at most [kTonightMaxFacts]; empty when
/// there is nothing to say.
///
/// [arrivalOf] answers an item's arrival (ArrivalMarks); it is asked only
/// for the items of the "Just arrived" row.
List<String> tonightFacts({
  required List<HomeRow> rows,
  required DateTime now,
  required AppLocalizations l10n,
  required bool use24Hour,
  required HomeArrivalFact? Function(AggregatedItem item) arrivalOf,
}) {
  final loaded = [
    for (final r in rows)
      if (!r.isLoading) r,
  ];
  final facts = <String>[];

  final game = _teamGame(loaded, now, l10n, use24Hour);
  if (game != null) facts.add(game);

  final fresh = _newRecordings(loaded, now);
  if (fresh > 0) facts.add(l10n.homeTonightNewRecordings(fresh));

  final arrival = _newestArrival(loaded, now, arrivalOf);
  if (arrival != null) facts.add(l10n.homeTonightArrived(arrival));

  final recording = _recordingNow(loaded);
  if (recording.isNotEmpty) {
    facts.add(
      recording.length == 1
          ? l10n.homeTonightRecording(recording.first)
          : l10n.homeTonightRecordingMore(
              recording.first,
              recording.length - 1,
            ),
    );
  }

  return facts.length > kTonightMaxFacts
      ? facts.sublist(0, kTonightMaxFacts)
      : facts;
}

String? _teamGame(
  List<HomeRow> rows,
  DateTime now,
  AppLocalizations l10n,
  bool use24Hour,
) {
  AggregatedItem? later;
  DateTime? laterStart;
  for (final row in rows) {
    for (final item in row.items) {
      if (startWatchingTeamOf(item) == null) continue;
      if (!isLiveSportItem(item) &&
          startWatchingKindOf(item) != StartWatchingKind.yourTeam) {
        continue;
      }
      if (isRecordedTeamCard(item)) continue;
      final name = _gameName(item);
      if (name.isEmpty) continue;
      final channel = startWatchingChannelLabel(item);
      if (startWatchingIsOnNow(item, now)) {
        return channel == null
            ? l10n.homeTonightGameOnNow(name)
            : l10n.homeTonightGameOnNowChannel(name, channel);
      }
      final start = startWatchingStartTime(item);
      if (start == null) continue;
      final until = start.difference(now);
      if (until.isNegative || until > kYourTeamLead) continue;
      if (laterStart == null || start.isBefore(laterStart)) {
        later = item;
        laterStart = start;
      }
    }
  }
  if (later == null || laterStart == null) return null;
  final name = _gameName(later);
  final time = formatClockTime(laterStart, use24Hour: use24Hour);
  final channel = startWatchingChannelLabel(later);
  return channel == null
      ? l10n.homeTonightGameLater(name, time)
      : l10n.homeTonightGameLaterChannel(name, time, channel);
}

/// The game's name as the guide gives it, without the guide's "Live:" tag.
String _gameName(AggregatedItem item) {
  final name = item.name.trim();
  final tagged = RegExp(r'^live:\s*', caseSensitive: false);
  return name.replaceFirst(tagged, '').trim();
}

int _newRecordings(List<HomeRow> rows, DateTime now) {
  final seen = <String>{};
  for (final row in rows) {
    for (final item in row.items) {
      // The Recordings row, or a recording on "New for you" (2026-11-23).
      if (!isRecordingCard(row, item)) continue;
      if (item.status == 'InProgress') continue;
      if (item.isPlayed || (item.playbackPositionTicks ?? 0) > 0) continue;
      final at =
          _date(item.rawData['StartDate']) ??
          _date(item.rawData['DateCreated']);
      if (at == null) continue;
      final age = now.difference(at);
      if (age.isNegative || age > kTonightNewsWindow) continue;
      seen.add(item.id);
    }
  }
  return seen.length;
}

String? _newestArrival(
  List<HomeRow> rows,
  DateTime now,
  HomeArrivalFact? Function(AggregatedItem item) arrivalOf,
) {
  String? newest;
  DateTime? newestAt;
  for (final row in rows) {
    for (final item in row.items) {
      // Just arrived, or an arrival on "New for you" (2026-11-23).
      if (!isArrivalCard(row, item)) continue;
      final fact = arrivalOf(item);
      if (fact == null) continue;
      final age = now.difference(fact.arrivedAt);
      if (age.isNegative || age > kTonightNewsWindow) continue;
      final name = item.name.trim();
      if (name.isEmpty) continue;
      if (newestAt == null || fact.arrivedAt.isAfter(newestAt)) {
        newest = name;
        newestAt = fact.arrivedAt;
      }
    }
  }
  return newest;
}

/// What is being recorded now, each title once, in row order.
List<String> _recordingNow(List<HomeRow> rows) {
  final names = <String>[];
  for (final row in rows) {
    for (final item in row.items) {
      final now =
          startWatchingKindOf(item) == StartWatchingKind.recordingNow ||
          (isRecordingCard(row, item) && item.status == 'InProgress');
      if (!now) continue;
      final name = (item.seriesName ?? '').trim().isNotEmpty
          ? item.seriesName!.trim()
          : item.name.trim();
      if (name.isEmpty || names.contains(name)) continue;
      names.add(name);
    }
  }
  return names;
}

DateTime? _date(Object? raw) => raw is String ? DateTime.tryParse(raw) : null;

/// The line itself: "Tonight for you" in the accent colour, then the facts.
/// Read, not pressed: nothing here takes focus, and VoiceOver reads it as
/// Home's heading. [TonightLine.heightFor] is the height it is drawn at, so
/// Home can place its rows before it builds them.
class TonightLine extends StatelessWidget {
  const TonightLine({
    super.key,
    required this.facts,
    required this.width,
    required this.maxLines,
  });

  final List<String> facts;

  /// The width the words wrap at (the line's padding taken off).
  final double width;
  final int maxLines;

  /// Above and below the words.
  static const double paddingTop = 8;
  static const double paddingBottom = 4;

  static TextStyle style(BuildContext context) =>
      (Theme.of(context).textTheme.bodyLarge ?? const TextStyle(fontSize: 16))
          .copyWith(
            inherit: false,
            color: AppColorScheme.onSurface,
            shadows: const [Shadow(blurRadius: 4, color: Colors.black54)],
          );

  static TextStyle labelStyle(BuildContext context) => style(context).copyWith(
    color: Theme.of(context).colorScheme.primary,
    fontWeight: FontWeight.w700,
  );

  static TextSpan _span(BuildContext context, List<String> facts) {
    final l10n = AppLocalizations.of(context);
    return TextSpan(
      style: style(context),
      children: [
        TextSpan(
          text: '${l10n.homeTonightLabel}   ',
          style: labelStyle(context),
        ),
        TextSpan(text: facts.join(kTonightSeparator)),
      ],
    );
  }

  /// The words VoiceOver reads.
  static String spokenFor(BuildContext context, List<String> facts) =>
      '${AppLocalizations.of(context).homeTonightLabel}. '
      '${facts.join(', ')}';

  /// The line's whole height, padding included; 0 when there are no facts.
  static double heightFor(
    BuildContext context, {
    required List<String> facts,
    required double width,
    required int maxLines,
  }) {
    if (facts.isEmpty) return 0;
    final painter = TextPainter(
      text: _span(context, facts),
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: maxLines,
      ellipsis: '…',
      locale: Localizations.maybeLocaleOf(context),
    )..layout(maxWidth: width < 1 ? 1 : width);
    final height = painter.height;
    painter.dispose();
    return paddingTop + height + paddingBottom;
  }

  @override
  Widget build(BuildContext context) {
    if (facts.isEmpty) return const SizedBox.shrink();
    return ExcludeFocus(
      child: Semantics(
        header: true,
        label: spokenFor(context, facts),
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.only(
            top: paddingTop,
            bottom: paddingBottom,
          ),
          child: SizedBox(
            width: width,
            child: Text.rich(
              _span(context, facts),
              key: const ValueKey<String>('home-tonight-line'),
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}
