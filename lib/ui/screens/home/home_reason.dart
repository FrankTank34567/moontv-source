/// Why a card is on Home, said in one plain line (the owner, 2026-10-24: "give the
/// user better information about what is available to them based on their
/// interests and selected teams"; .spec/HOME-REDESIGN-2026-10-24.md slice 1).
///
/// TIVO-DESIGN-PRINCIPLES.md §4 asks for the screen TiVo never shipped:
/// "suggested because you liked X" reasoning per item, and "what I asked for"
/// kept apart from "what it guessed". Home already knows the reason for most
/// of what it shows (a followed team, a Watch For rule, a request that
/// arrived, a recording, a show the viewer is partway through, a pick the
/// taste profile scored); until now it never said so.
///
/// THE RULES, each pinned by test/ui/screens/home/home_reason_test.dart:
///
///  * **Only what the data proves.** Every line comes from a stamp the row
///    put on the item or from the row the item is in. Nothing is guessed
///    from a title. No proof, no line (null), and the info area keeps its
///    three lines of description.
///  * **Chosen before guessed.** A followed team, a Watch For rule, a request
///    and a recording are the viewer's own choices and say so ("you
///    follow", "you asked for"). A taste-profile pick or the next episode is
///    the box's guess and says what it was guessed from ("Because you
///    watch ...", "Next episode of a show you watch").
///  * **Never repeat the row title.** "Since you watched X", "Recently
///    Added", the IMDb and TMDb charts already say why; they get no line.
///  * **No spoilers.** Nothing about a game's progress or score.
///  * **One line, short.** The longest sentence is the team one; a long team
///    name is cut by the info area's ellipsis, never wrapped.
library;

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/services/arrival_marks.dart';
import '../../../data/services/live_sports.dart' show isLiveSportItem;
import 'new_for_you_row.dart' show NewForYouKind, newForYouKindOf;
import 'start_watching_row.dart'
    show
        StartWatchingKind,
        kStartWatchingKindKey,
        startWatchingTeamOf;

/// The "Worth a Look" row's id (RowDataSource).
const String kWorthALookRowId = 'onNowWorthALook';

/// What Home knows about an arrival, read from [ArrivalMarks] by the caller
/// so this file stays pure.
class HomeArrivalFact {
  const HomeArrivalFact({required this.arrivedAt, required this.requestedByYou});

  final DateTime arrivedAt;
  final bool requestedByYou;
}

/// [item]'s arrival as [marks] last read it, or null when it is not one.
HomeArrivalFact? homeArrivalFactFor(String itemId, ArrivalMarks marks) {
  String norm(String id) => id.replaceAll('-', '').toLowerCase();
  final id = norm(itemId);
  for (final a in marks.arrivals) {
    if (norm(a.itemId) == id) {
      return HomeArrivalFact(
        arrivedAt: a.arrivedUtc,
        requestedByYou: a.requestedByYou,
      );
    }
  }
  return null;
}

/// The reason line for [item] on [row], or null when there is nothing the
/// data proves that the row title does not already say.
///
/// [now] is the box's local time. [arrival] is the item's arrival, when it
/// is one (only read for the "Just arrived" row).
String? homeReasonFor({
  required AggregatedItem item,
  required HomeRow? row,
  required DateTime now,
  HomeArrivalFact? arrival,
}) {
  // A followed team: the strongest choice there is, on any row.
  final team = startWatchingTeamOf(item);
  final kind = StartWatchingKind.fromSerialized(
    item.rawData[kStartWatchingKindKey] as String?,
  );
  if (team != null &&
      (isLiveSportItem(item) || kind == StartWatchingKind.yourTeam)) {
    return 'Because you follow ${_withThe(team)}';
  }

  switch (kind) {
    case StartWatchingKind.recordingNow:
      return 'Being recorded for you right now';
    case StartWatchingKind.upcoming:
      return 'Starts soon. It is on your Watch for list';
    case StartWatchingKind.resume:
      return _resumeReason(item, now);
    case StartWatchingKind.nextEpisode:
      return 'Next episode of a show you watch';
    case StartWatchingKind.yourTeam:
    case null:
      break;
  }

  if (row == null) return null;

  if (row.id == kWorthALookRowId) {
    return worthALookReason(item.rawData[kOnNowPickReasonKey] as String?);
  }

  // "Because you watched" (2026-10-24): the server's own sentence, as it is
  // ("Because you watched Starport Harbor", "Because X is on your Watch
  // For list"). The row title says only "Because you watched"; the sentence
  // says what, so it is not a repeat. No sentence, no line.
  if (row.id == kBecauseYouWatchedRowId) {
    final reason = item.rawData[kBecauseYouWatchedReasonKey];
    if (reason is! String) return null;
    final line = reason.trim();
    return line.isEmpty ? null : line;
  }

  if (row.id == ArrivalMarks.rowId) return _arrivalReason(arrival, now);

  switch (row.rowType) {
    case HomeRowType.activeRecordings:
      return _recordingReason(item, now);
    case HomeRowType.newForYou:
      // "New for you" (2026-11-23): each card keeps the line its own row
      // gave it. A plain addition had none (its row title, "Recently
      // Added", said why) and still has none.
      return switch (newForYouKindOf(item)) {
        NewForYouKind.recording => _recordingReason(item, now),
        NewForYouKind.arrival => _arrivalReason(arrival, now),
        NewForYouKind.added || null => null,
      };
    case HomeRowType.resume:
    case HomeRowType.nextUp:
      // The merged Continue Watching / Up next row holds both: a resume
      // point is the proof of "you started this".
      if ((item.playbackPositionTicks ?? 0) > 0) {
        return _resumeReason(item, now);
      }
      if (item.type == 'Episode') return 'Next episode of a show you watch';
      return null;
    default:
      return null;
  }
}

String? _arrivalReason(HomeArrivalFact? arrival, DateTime now) {
  if (arrival == null) return null;
  final when = homeDayWords(arrival.arrivedAt, now);
  return arrival.requestedByYou
      ? 'You asked for this. It arrived $when'
      : 'Asked for by someone in your home. It arrived $when';
}

String _resumeReason(AggregatedItem item, DateTime now) {
  final last = _date(item.rawData['UserData'] is Map
      ? (item.rawData['UserData'] as Map)['LastPlayedDate']
      : null);
  if (last == null) return 'You stopped partway through';
  return 'You stopped partway through ${homeDayWords(last, now)}';
}

String? _recordingReason(AggregatedItem item, DateTime now) {
  if (item.status == 'InProgress') return 'Being recorded for you right now';
  final at = _date(item.rawData['StartDate']) ?? _date(item.rawData['DateCreated']);
  final when = at == null ? null : homeDayWords(at, now);
  final recorded = when == null ? 'Recorded for you' : 'Recorded $when';
  if (item.isPlayed) return null;
  if ((item.playbackPositionTicks ?? 0) > 0) {
    return '$recorded. You are partway through';
  }
  return '$recorded. Not watched yet';
}

/// The plugin's score account turned into the viewer's words. Its parts are
/// `NAME (show): ...`, `NAME (channel): ...` and `NAME (category): ...`,
/// joined by "; " (TasteProfileEngine.ScoreProgram); the show is the most
/// specific reason, then the channel, then the category. Anything else, or
/// nothing, is the general line: the row only holds programmes the profile
/// scored above nothing, so "from what you watch" is always true there.
String worthALookReason(String? serverReason) {
  const general = 'Picked from what you watch on live TV';
  if (serverReason == null || serverReason.trim().isEmpty) return general;
  String? show, channel, category;
  for (final part in serverReason.split('; ')) {
    final m = RegExp(r'^(.+?) \((show|channel|category)\):').firstMatch(part);
    if (m == null) continue;
    final name = m.group(1)!.trim();
    if (name.isEmpty) continue;
    switch (m.group(2)) {
      case 'show':
        show ??= name;
      case 'channel':
        channel ??= name;
      case 'category':
        category ??= name;
    }
  }
  if (show != null) return 'Because you watch $show';
  if (channel != null) return 'Because you often watch $channel';
  if (category != null) return 'Because you like ${category.toLowerCase()}';
  return general;
}

/// "today", "yesterday", "on Tuesday" (within the week), else "on Oct 20",
/// by the calendar day in the box's own time zone.
String homeDayWords(DateTime at, DateTime now) {
  final a = at.toLocal();
  final n = now.toLocal();
  final dayA = DateTime(a.year, a.month, a.day);
  final dayN = DateTime(n.year, n.month, n.day);
  // Calendar days, not 24-hour spans: a recording from 11 pm is "yesterday"
  // at 8 am. Rounded, so a daylight-saving change does not shift a day.
  final days = (dayN.difference(dayA).inHours / 24).round();
  if (days <= 0) return 'today';
  if (days == 1) return 'yesterday';
  if (days < 7) return 'on ${_weekdays[a.weekday - 1]}';
  return 'on ${_months[a.month - 1]} ${a.day}';
}

/// The short form on a Live sports tile's label line, where the card is
/// narrow: "You follow the Riverside Red Wings".
String homeTeamCardReason(String team) => 'You follow ${_withThe(team)}';

String _withThe(String team) =>
    team.toLowerCase().startsWith('the ') ? team : 'the $team';

DateTime? _date(Object? raw) => raw is String ? DateTime.tryParse(raw) : null;

const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];
