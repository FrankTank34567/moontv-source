import '../data/models/sports_recordings.dart';
import '../data/viewmodels/recordings_view_model.dart';
import 'recording_grouping.dart';

/// The Recordings tab's strips once sport has been taken out of TV Series,
/// Movies and Other and put in Sports.
///
/// the owner, 2026-09-26 (he said "do it! thats great"): a recording is sport if
/// the guide says so or one of the household's Team rules booked it, and a
/// game never appears twice. Before this the Sports row asked the server for
/// `IsSports=true`, which returns 0 on this server, while the sport it holds
/// sat elsewhere, measured that evening:
///
/// ```
///   Weekly Game Recaps    5   Episode, genre "Sport"      -> TV Series
///   NFL Game Re-Airs      2   Episode, genre "Sport"      -> TV Series
///   Live: College Football 5  Movie, 3 "Sport", 2 none    -> Movies
/// ```
///
/// Recent is not touched: it is a window over every strip and may still hold
/// a game, as it always has. Kids is not touched either: it is a subset view
/// the server fills, and a game there is also a game here, counted once by
/// id like everything else ([RecordingsViewModel.recordedItems]).
class SportsSplit {
  const SportsSplit({
    required this.series,
    required this.movies,
    required this.other,
    required this.sports,
    required this.facts,
  });

  final List<RecordingItem> series;
  final List<RecordingItem> movies;
  final List<RecordingItem> other;

  /// Every sports recording, each once, newest capture first. Pieces of one
  /// airing are all here; [groupSportsRecordings] draws them as one entry.
  final List<RecordingItem> sports;

  final Map<String, SportsFacts> facts;
}

/// Moves every sports recording out of [series], [movies] and [other] and
/// into one Sports strip, together with whatever the server itself flagged
/// ([serverSports]). Order inside each strip is kept.
SportsSplit splitOutSports({
  required List<RecordingItem> series,
  required List<RecordingItem> movies,
  required List<RecordingItem> other,
  required List<RecordingItem> serverSports,
  required List<FollowedTeamRule> teams,
}) {
  final all = <RecordingItem>[...series, ...movies, ...other, ...serverSports];
  final facts = classifySportsRecordings(
    all.map((r) => r.rawData.containsKey('Id') ? r.rawData : {...r.rawData, 'Id': r.id}),
    teams,
  );
  final flaggedByServer = <RecordingItem>{...serverSports};
  bool isSports(RecordingItem r) =>
      flaggedByServer.contains(r) ||
      (r.id.isNotEmpty && (facts[r.id]?.isSports ?? false));

  final seen = <String>{};
  final sports = <RecordingItem>[];
  for (final item in all) {
    if (!isSports(item)) continue;
    if (item.id.isEmpty || seen.add(item.id)) sports.add(item);
  }
  // A server-flagged recording is sport whatever the classifier said, so it
  // is taken out of the other strips as well.
  final sportsIds = <String>{
    for (final item in sports)
      if (item.id.isNotEmpty) item.id,
  };
  List<RecordingItem> without(List<RecordingItem> strip) => <RecordingItem>[
    for (final item in strip)
      if (item.id.isEmpty || !sportsIds.contains(item.id)) item,
  ];
  return SportsSplit(
    series: without(series),
    movies: without(movies),
    other: without(other),
    sports: sortedByNewestRecordedFirst(sports),
    facts: facts,
  );
}

/// The key prefix of a card that stands for a followed team.
const String kTeamSportsGroupPrefix = 'team:';

/// Whether [group] is a followed team's card rather than a show's.
bool isTeamSportsGroup(RecordingGroup group) =>
    group.key.startsWith(kTeamSportsGroupPrefix);

/// The Sports row's cards.
///
///  1. PIECES OF ONE AIRING ARE ONE ENTRY: the first piece stands for the
///     game (see [recordingAiringKey] for the five Lakeside State files).
///     The other pieces stay on the box and in the count; they are just not
///     cards of their own.
///  2. A FOLLOWED TEAM'S GAMES ARE ONE CARD PER TEAM, named the way the
///     Recording Manager names the rule: "Lakeside State Spartans NCAA
///     Football". Newest game first inside the card, so what the card offers
///     is the latest game nobody has finished.
///  3. EVERYTHING ELSE that is sport keeps the ordinary one-card-per-show
///     rule ([groupRecordings]). Recaps are here: the owner, 2026-09-26, "weekly
///     game recaps doesnt qualify as a game recording", so "Weekly Game
///     Recaps" is its own show and never filed under the Lions.
///
/// Team cards come first, newest game first, then the rest newest first.
List<RecordingGroup> groupSportsRecordings(
  List<RecordingItem> sports,
  Map<String, SportsFacts> facts,
) {
  // 1. One entry per airing.
  final pieces = <String, List<RecordingItem>>{};
  for (final item in sports) {
    final key = facts[item.id]?.airingKey;
    final airing = (key == null || key.isEmpty) ? 'item:${item.id}' : key;
    pieces.putIfAbsent(airing, () => <RecordingItem>[]).add(item);
  }
  final entries = <RecordingItem>[];
  for (final airing in pieces.values) {
    airing.sort((a, b) => compareAiringPieces(a.rawData, b.rawData));
    entries.add(airing.first);
  }

  // 2. Followed teams' games.
  final byTeam = <String, List<RecordingItem>>{};
  final teamLabel = <String, String>{};
  final rest = <RecordingItem>[];
  for (final entry in entries) {
    final team = facts[entry.id]?.team;
    if (team == null) {
      rest.add(entry);
      continue;
    }
    byTeam.putIfAbsent(team.id, () => <RecordingItem>[]).add(entry);
    teamLabel[team.id] = team.label;
  }
  final teamGroups = <RecordingGroup>[
    for (final MapEntry(key: id, value: games) in byTeam.entries)
      RecordingGroup(
        key: '$kTeamSportsGroupPrefix$id',
        title: teamLabel[id]!,
        items: sortedByNewestRecordedFirst(games),
      ),
  ]..sort((a, b) {
      final at = a.newestRecorded.recordedAt;
      final bt = b.newestRecorded.recordedAt;
      if (at != null && bt != null) return bt.compareTo(at);
      if (at != null) return -1;
      if (bt != null) return 1;
      return a.title.compareTo(b.title);
    });

  // 3. The rest, one card per show.
  return <RecordingGroup>[...teamGroups, ...groupRecordings(rest)];
}
