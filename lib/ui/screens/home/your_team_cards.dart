/// A followed team's game on Home AFTER it has aired: the recorded card.
///
/// the owner, 2026-09-26: *"the continue watching and up next should suggest teams
/// that ive set to watch just before they are on, and at least for a day
/// after theyve aired and recorded if i havent watched it"*.
///
/// Before this, a team's game was offered from 15 minutes before kickoff
/// until it ended and then vanished ("never lingering", commits 1703f6246
/// and 3a3d476c4). That part is REPLACED here. The lead ([kYourTeamLead],
/// a couple of hours since 2026-11-14) and the on-now card come from the
/// server's team tiles and the live sports list
/// ([followedTeamGamesForHome]); what follows the final whistle comes from
/// the recordings and is built below.
///
/// The rules, in the order they are applied:
///
///  * Only an ACTUAL GAME of a followed team: the owner, 2026-09-26, "weekly game
///    recaps doesnt qualify as a game recording". Game-ness is the server's
///    own test for a team tile ([isGameByGuideName]); the team is the
///    household's own rule ([teamForRecording]). Antenna and internet
///    recordings, Episode- and Movie-typed, are judged the same way.
///  * ONE CARD PER GAME. Pieces of one airing ([recordingAiringKey]) are one
///    card, backed by the first piece nobody has finished.
///  * NOT WHILE THE SAME GAME IS STILL OFFERED LIVE. A game on now keeps its
///    on-now card (Select tunes the channel); the recorded card takes over
///    once the tile stops listing it.
///  * UNTIL THE END OF THE DAY AFTER IT AIRED, local time
///    ([yourTeamRecordedUntil]). A Sunday 1 pm game stays until Monday
///    midnight. Measured from when the game STARTED, so it is always at least
///    24 hours.
///  * LONGER IF JELLYFIN'S OWN CONTINUE WATCHING KEEPS IT: a game somebody
///    started stays as long as the server's resume list holds it. The app
///    does not fight that list; it only draws the game as a team card there.
///  * GONE when every piece is watched, or when the viewer took it off Home
///    ("Remove from Home Screen" on any piece of it).
///
/// Spoilers: the card is drawn with no progress bar, no running time and no
/// description. A bar that stops three quarters of the way along, or a
/// running time an hour short, says the game ended early; a description on
/// a recorded game can carry the result.
library;

import 'package:intl/intl.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/sports_recordings.dart';
import '../../../data/models/team_matchup_art.dart';
import '../../../data/utils/started_recordings.dart';
import '../../../playback/in_progress_recording.dart';
import '../../../util/clock_format.dart';
import '../../../util/sports_game_title.dart';
import 'start_watching_row.dart'
    show StartWatchingKind, kStartWatchingTeamKey, startWatchingKindOf;

/// How many whole days AFTER the day a followed team's game aired its
/// recorded card stays on Home.
///
/// the owner, 2026-09-26: *"at least for a day after theyve aired and recorded if
/// i havent watched it"*. One: through the end of the day after the game
/// aired, local time, so a Sunday 1 pm game stays until Monday midnight.
/// Counted from the day the game started, which makes it never less than 24
/// hours whatever time of day it was on.
const int kYourTeamRecordedExtraDays = 1;

/// Marker stamped into a recorded card's rawData.
const String kYourTeamRecordedKey = 'MoonTeamRecorded';

/// Marker: the ids of every piece of the game a card stands for.
const String kYourTeamPieceIdsKey = 'MoonTeamPieceIds';

/// Marker: when the game started (UTC, ISO 8601).
const String kYourTeamAiredAtKey = 'MoonTeamAiredAt';

/// Marker: the followed team's full label ("Lakeside State Spartans NCAA
/// Football").
const String kYourTeamLabelKey = 'MoonTeamLabel';

/// The moment a game that started at [airedAt] stops being offered: local
/// midnight at the end of the day after the day it started.
DateTime yourTeamRecordedUntil(DateTime airedAt) {
  final local = airedAt.toLocal();
  return DateTime(
    local.year,
    local.month,
    local.day + 1 + kYourTeamRecordedExtraDays,
  );
}

/// Whether [item] is a recorded card built here (as opposed to a live or
/// upcoming game from a team tile).
bool isRecordedTeamCard(AggregatedItem item) =>
    item.rawData[kYourTeamRecordedKey] == true;

/// The matchup picture a followed team's card draws in place of artwork, or
/// null when it draws the artwork it has.
///
/// One rule for every place the card appears (the merged Continue Watching
/// row, Start Watching): a game on now or about to start has no picture of
/// its own, so it always draws the matchup; a recorded game draws the
/// recording's own image, which is the server's team art once the server has
/// made it, and falls back to the matchup only while it has none
/// ([imageUrl] null).
///
/// A POSTER card is the exception (the owner, 2026-12-06, a photo of Home: *"the
/// sports images are broke in some way"*). A recorded game's own picture is
/// 16:9 (the server's matchup card for an episode, or until it has made one
/// the sweep's frame grab), so on a portrait card it could only be a strip
/// in the middle. When the card is portrait ([portraitSlot]) and the picture
/// it would draw is wide ([imageAspect] 1 or more), the card draws the
/// matchup instead: the same picture, stood up (one team above the other),
/// filling the card. Only when the app's matchup names the SAME two teams
/// the server's own title for the recording names, side for side
/// ([matchupAgreesWithGameTitle]): the focused card and the resting card
/// then show one game, and a picture the app read wrong ("Utah Valley" as
/// Utah, review 2026-12-07) never replaces the server's right one. Anything
/// else keeps the wide picture, drawn whole on a soft copy of itself
/// (whole_picture.dart). A picture that really is portrait (a film-filed
/// game's 2:3 card, a series poster: [imageAspect] below 1 or unknown) is
/// kept.
TeamMatchupArt? yourTeamCardArt(
  AggregatedItem item, {
  String? imageUrl,
  bool portraitSlot = false,
  double? imageAspect,
}) {
  if (startWatchingKindOf(item) != StartWatchingKind.yourTeam) return null;
  final art = teamMatchupArtOf(item);
  if (art == null) return null;
  if (isRecordedTeamCard(item) && imageUrl != null && imageUrl.isNotEmpty) {
    final wideOnPoster =
        portraitSlot && imageAspect != null && imageAspect >= 1;
    if (!wideOnPoster) return null;
    final raw = item.rawData;
    final name = raw['Name'];
    final gameTitle =
        sportsGameTitle(raw) ?? (name is String ? name : null);
    return matchupAgreesWithGameTitle(art, gameTitle) ? art : null;
  }
  return art;
}

/// The second line of a recorded game's matchup picture: when it was on,
/// "Sat Dec 5 2:30 PM", the line the server's card for the same recording
/// carries (`server-team-art.py` v1.6, the owner 2026-11-15: "each title card
/// should be the matchup and the date/time"). Null for a game on now or to
/// come, whose picture keeps its league line.
String? yourTeamCardWhenLine(
  AggregatedItem item, {
  required bool use24Hour,
}) {
  if (!isRecordedTeamCard(item)) return null;
  final at = _date(item.rawData[kYourTeamAiredAtKey])?.toLocal();
  if (at == null) return null;
  return '${DateFormat('EEE MMM d').format(at)} '
      '${formatClockTime(at, use24Hour: use24Hour)}';
}

/// Whether anything of the game behind a recorded card has been watched, so
/// the card offers to carry on rather than to start.
bool recordedTeamCardIsStarted(AggregatedItem item) {
  final userData = item.rawData['UserData'];
  if (userData is! Map) return false;
  final ticks = userData['PlaybackPositionTicks'];
  return (ticks is num && ticks > 0) || item.rawData['MoonTeamAnyPlayed'] == true;
}

/// Every piece id a card stands for (the card's own id when it has none).
List<String> yourTeamPieceIds(AggregatedItem item) {
  final raw = item.rawData[kYourTeamPieceIdsKey];
  if (raw is List) {
    return <String>[for (final id in raw) id.toString()];
  }
  return <String>[item.id];
}

Map? _userData(Map<String, dynamic> raw) =>
    raw['UserData'] is Map ? raw['UserData'] as Map : null;

bool _played(Map<String, dynamic> raw) => _userData(raw)?['Played'] == true;


bool _started(Map<String, dynamic> raw) {
  final ticks = _userData(raw)?['PlaybackPositionTicks'];
  return ticks is num && ticks > 0;
}

DateTime? _date(Object? value) =>
    value is String ? DateTime.tryParse(value) : null;

/// When the airing a recording belongs to started: the live start of a
/// capture still being written, else the DVR's stamp on the file, else when
/// the file was created.
DateTime? _airedAt(Map<String, dynamic> raw) =>
    _date(raw['StartDate'])?.toLocal() ??
    recordingAiringStartFromPath(raw) ??
    _date(raw['DateCreated'])?.toLocal();

/// The recorded cards for the household's followed teams, newest game first.
///
/// [recordings] is the recordings feed (with `Path`, `Genres`, `Overview`
/// and `UserData`). [teams] the household's Team rules. [liveGameStarts] the
/// start of every team-tile game Home is showing as on now or about to start,
/// so the same game is never offered twice. [resumeIds] the ids in the
/// server's own resume list. [hiddenIds] what the viewer took off Home.
List<AggregatedItem> recordedTeamGameCards({
  required List<AggregatedItem> recordings,
  required List<FollowedTeamRule> teams,
  required DateTime now,
  Iterable<DateTime> liveGameStarts = const [],
  Set<String> resumeIds = const {},
  Set<String> hiddenIds = const {},
}) {
  if (teams.isEmpty || recordings.isEmpty) return const [];
  // Only what the DVR wrote. The recordings feed also hands back library
  // files on this server (see `isRecordedByTheBox`); a DVR file carries the
  // DVR's time stamp in its name, and a capture still being written says so.
  final byId = <String, AggregatedItem>{
    for (final r in recordings)
      if (r.id.isNotEmpty &&
          (recordingAiringStartFromPath(r.rawData) != null ||
              InProgressRecording.isRecordingNow(r.rawData, now: now)))
        r.id: r,
  };
  final facts = classifySportsRecordings(
    byId.values.map(
      (r) => r.rawData.containsKey('Id') ? r.rawData : {...r.rawData, 'Id': r.id},
    ),
    teams,
  );

  final games = <String, List<AggregatedItem>>{};
  for (final item in byId.values) {
    final f = facts[item.id];
    if (f == null || f.team == null) continue;
    games.putIfAbsent(f.airingKey, () => <AggregatedItem>[]).add(item);
  }

  final cards = <(DateTime, AggregatedItem)>[];
  for (final pieces in games.values) {
    pieces.sort((a, b) => compareAiringPieces(a.rawData, b.rawData));
    final first = pieces.first;
    final team = facts[first.id]!.team!;
    final airedAt = _airedAt(first.rawData);
    if (airedAt == null || now.isBefore(airedAt)) continue;

    // Watched, or taken off Home. A piece still being recorded is never
    // watched by its played mark ([playedMarkMeansWatched]: the server marks
    // a capture it cannot know the length of played on the first report).
    final unwatched = pieces
        .where((p) => !playedMarkMeansWatched(p.rawData, now))
        .toList();
    if (unwatched.isEmpty) continue;
    final ids = <String>[for (final p in pieces) p.id];
    if (ids.any(hiddenIds.contains)) continue;

    // Still offered live from its tile.
    if (liveGameStarts.any(
      (s) => s.difference(airedAt).abs() <= const Duration(minutes: 10),
    )) {
      continue;
    }

    final card = unwatched.first;
    final keptByServer = ids.any(resumeIds.contains);
    if (!now.isBefore(yourTeamRecordedUntil(airedAt)) && !keptByServer) {
      continue;
    }

    final anyStarted = pieces.any((p) => _played(p.rawData) || _started(p.rawData));
    final raw = <String, dynamic>{...card.rawData};
    // Spoilers: see the library doc. Taken off the CARD's copy only; the
    // item page reads the recording fresh.
    raw.remove('RunTimeTicks');
    raw.remove('Overview');
    final userData = _userData(card.rawData);
    if (userData != null) {
      raw['UserData'] = <String, dynamic>{
        ...userData.cast<String, dynamic>(),
      }..remove('PlayedPercentage');
    }
    // A finished card never tunes anything and is never "on now".
    if (!InProgressRecording.isRecordingNow(card.rawData, now: now)) {
      raw.remove('StartDate');
      raw.remove('EndDate');
    }
    raw.remove('ChannelId');
    raw[kYourTeamRecordedKey] = true;
    raw[kYourTeamPieceIdsKey] = ids;
    raw[kYourTeamAiredAtKey] = airedAt.toUtc().toIso8601String();
    raw[kYourTeamLabelKey] = team.label;
    raw[kStartWatchingTeamKey] = team.title;
    if (anyStarted) raw['MoonTeamAnyPlayed'] = true;
    cards.add((
      airedAt,
      AggregatedItem(id: card.id, serverId: card.serverId, rawData: raw),
    ));
  }
  cards.sort((a, b) => b.$1.compareTo(a.$1));
  return <AggregatedItem>[for (final c in cards) c.$2];
}
