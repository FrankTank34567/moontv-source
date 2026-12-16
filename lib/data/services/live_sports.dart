/// Live sports: the row at the top of Home and the first row of the Apple TV
/// Top Shelf.
///
/// the owner, 2026-10-17: "ensure live sports are first if they already arent",
/// then: "have live sports both in the app and on the top shelf show early,
/// including a couple of hours early to show if a game will be on later, it
/// should show what time/date on the team matchup card".
///
/// WHAT COUNTS. A programme is a live sports event when all of these hold,
/// every one read from the guide and none guessed from a title alone:
///
///  * it is sport: `IsSports`, the plugin's `Category`, or a sport genre
///    ([isSportsFromGuideFields], the rule the rest of the app uses);
///  * it is not a repeat (`IsRepeat`);
///  * it is live: `IsLive`, the guide's own "Live:" prefix, or the antenna
///    guide's "sports event" genre (the antenna lineup never sets `IsLive`;
///    measured on the remote site 2026-10-17: every antenna game carries "sports
///    event", every internet game "Live: ..." and `IsLive`);
///  * it is a game, not a studio show: the plugin's team index names two
///    teams in it (episode title, title, then description, the same reading
///    the matchup picture uses), or its programme name is a league
///    ("Live: NHL Hockey", [isGameByGuideName]), or the guide calls it a
///    "sports event". "College Football Scoreboard", "Big 12 Football
///    Postgame" and "SEC Now" are live and sport and are none of these.
///
/// A followed team's game (the server's own team tiles) always counts. So
/// does a guide game the household's own Team rule took as its team's: one
/// whose name names the team by the rule's own pattern, or one the rule
/// booked whose description it matches, when the programme's words name no
/// other fixture ([ruleTeamGameOf]). The tiles read a game only from a
/// fixture they can parse; the recorder also reads the schedule and the
/// description's first sentence, so a game it booked can be missing from the
/// tile (2026-11-14: the Spartans at Washington on Big Ten Network, "The
/// Spartans (3-6, 1-5) fly high into their Big Ten game against the
/// Huskies", booked by the Spartans rule, listed on no tile).
///
/// WHEN. On now, or starting inside [kLiveSportsWindow] (three hours), so a
/// game later tonight already shows. Ordered: everything on now first, then
/// what starts soonest; among games at the same moment a followed team's game
/// first, then an antenna channel before an internet one (the remote site's data
/// cap), then by channel number. One tile per game: the same matchup at the
/// same time on four internet feeds is one tile, on the first channel in that
/// order.
///
/// WHAT A TILE SAYS. "LIVE" while it is on; the start time ("7:30 PM") when
/// it is later today; "Tomorrow 1:00 PM" or "Sat 1:00 PM" when it is not
/// today ([liveSportsWhenLabel]), in the box's own time zone, which is the
/// household's. The words are never baked into a picture: a picture would
/// have to be redrawn every time the guide moved a game.
///
/// WHO MAY SEE IT. Nothing on a channel the household hid, and nothing a
/// profile with an age limit may not watch ([AgeScopeGuide.allowsProgrammeRow]).
/// The Top Shelf is stricter still: it is drawn outside the app for whoever
/// is at the television, so a limited profile's shelf carries games only when
/// the server's withheld slots for the whole window are known
/// ([LiveSportsList.ageProven]).
///
/// TUNERS. Nothing here opens a stream or a tuner. Selecting a tile tunes its
/// channel through the same route a Home card uses; the list itself is one
/// guide read.
library;

import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../ui/screens/home/start_watching_row.dart'
    show
        StartWatchingKind,
        kStartWatchingKindKey,
        kStartWatchingTeamKey,
        followedTeamGameItems,
        startWatchingChannelId,
        startWatchingEndTime,
        startWatchingStartTime,
        startWatchingTeamOf;
import '../../util/clock_format.dart';
import '../../util/sports_classification.dart';
import '../models/aggregated_item.dart';
import '../models/sports_recordings.dart';
import '../models/team_matchup_art.dart';
import '../repositories/unified_search_repository.dart';
import 'age_scope_guide.dart';
import 'channel_source_tags.dart';
import 'hidden_channels.dart';

/// How far ahead a game shows: on now, or starting inside this. Three hours,
/// so the evening's game is on the row by late afternoon. The one constant
/// the app row and the Top Shelf share.
const Duration kLiveSportsWindow = Duration(hours: 3);

/// How far ahead the Top Shelf snapshot lists games. The shelf picks by the
/// clock whenever tvOS asks, usually with the app closed, so it is handed
/// the games of the next half day and shows each from [kLiveSportsWindow]
/// before its start.
const Duration kLiveSportsHorizon = Duration(hours: 12);

/// Tiles on the row, and on the shelf's row. Apple's sectioned shelf shows
/// about four at a time; ten is two nudges.
const int kLiveSportsMaxTiles = 10;

/// Games written into the Top Shelf snapshot ahead of time.
const int kLiveSportsMaxListed = 40;

/// A game the guide lists without an end is taken to last this long.
const Duration kLiveSportsFallbackLength = Duration(hours: 4);

/// How many games get their matchup picture looked up per read. Each new
/// team is one search on the server (then held for hours), so the soonest
/// games get theirs first.
const int kLiveSportsArtLookups = 20;

// TODO(l10n): the row's own words.
const String kLiveSportsRowTitle = 'Live sports';
const String kLiveSportsShelfTitle = 'Live sports now';
const String kLiveSportsLiveWord = 'LIVE';
const String kLiveSportsTomorrowWord = 'Tomorrow';

/// Marks an item as a Live sports tile in its rawData (survives the row
/// cache, which round-trips items as JSON).
const String kLiveSportKey = 'MoonLiveSport';

/// Marks a list game that came from a team tile ([buildLiveSports]'s
/// `followed`), so Home, which reads the tiles itself and more often, takes
/// only the games the list found for itself ([followedTeamGamesForHome]).
const String kLiveSportFromTileKey = 'MoonFromTeamTile';

/// Whether [item] is a Live sports tile.
bool isLiveSportItem(AggregatedItem item) => item.rawData[kLiveSportKey] == true;

bool _isLiveAiring(Map<String, dynamic> raw) {
  if (raw['IsLive'] == true) return true;
  final name = raw['Name'];
  if (name is String && name.trimLeft().toLowerCase().startsWith('live:')) {
    return true;
  }
  return _hasSportsEventGenre(raw);
}

bool _hasSportsEventGenre(Map<String, dynamic> raw) {
  for (final g in guideGenres(raw)) {
    if (g.toLowerCase() == 'sports event') return true;
  }
  return false;
}

/// Whether the guide row [raw] is a live sports event (see the library doc).
/// [namesAFixture] is whether the plugin's team index found two teams in it.
bool isLiveSportsEvent(
  Map<String, dynamic> raw, {
  required bool namesAFixture,
}) {
  if (!isSportsFromGuideFields(raw)) return false;
  if (raw['IsRepeat'] == true) return false;
  if (!_isLiveAiring(raw)) return false;
  for (final g in guideGenres(raw)) {
    if (kNonEventSportGenres.contains(g.toLowerCase())) return false;
  }
  return namesAFixture || isGameByGuideName(raw) || _hasSportsEventGenre(raw);
}

/// The local wall clock of [utc]: a UTC [DateTime] whose fields read as the
/// household's clock does at that instant. [offsetAt] is the zone's offset
/// at an instant; the box's own zone unless a test gives another.
DateTime _wallClock(DateTime utc, Duration Function(DateTime utc) offsetAt) {
  final u = utc.toUtc();
  return u.add(offsetAt(u));
}

Duration _deviceOffset(DateTime utc) => utc.toLocal().timeZoneOffset;

const List<String> _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const List<String> _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// When a game is, in the words its tile and its card say:
///
///  * on now (started, not ended): "LIVE";
///  * later today: "7:30 PM";
///  * tomorrow: "Tomorrow 1:00 PM";
///  * later this week: "Sat 1:00 PM";
///  * further out: "Oct 24 1:00 PM".
///
/// "Today" is the household's calendar day, in the box's time zone
/// ([offsetAt] lets a test name another). The Top Shelf extension states the
/// same rule in Swift (`TopShelfLiveSports.whenLabel`); both are pinned to
/// test/fixtures/topshelf_live_sports_cases.json.
String liveSportsWhenLabel({
  required DateTime start,
  DateTime? end,
  required DateTime now,
  required bool use24Hour,
  Duration Function(DateTime utc)? offsetAt,
}) {
  final offset = offsetAt ?? _deviceOffset;
  final s = start.toUtc();
  final n = now.toUtc();
  final e = (end ?? s.add(kLiveSportsFallbackLength)).toUtc();
  if (!n.isBefore(s) && n.isBefore(e)) return kLiveSportsLiveWord;
  final wallStart = _wallClock(s, offset);
  final wallNow = _wallClock(n, offset);
  final clock = formatClockTime(wallStart, use24Hour: use24Hour);
  final startDay = DateTime.utc(wallStart.year, wallStart.month, wallStart.day);
  final today = DateTime.utc(wallNow.year, wallNow.month, wallNow.day);
  final days = startDay.difference(today).inHours ~/ 24;
  if (days <= 0) return clock;
  if (days == 1) return '$kLiveSportsTomorrowWord $clock';
  if (days < 7) return '${_weekdays[wallStart.weekday - 1]} $clock';
  return '${_months[wallStart.month - 1]} ${wallStart.day} $clock';
}

/// [liveSportsWhenLabel] for a tile, from the item's own guide times.
String liveSportsWhenLabelFor(
  AggregatedItem item, {
  required DateTime now,
  required bool use24Hour,
}) {
  final start = startWatchingStartTime(item);
  if (start == null) return kLiveSportsLiveWord;
  return liveSportsWhenLabel(
    start: start,
    end: startWatchingEndTime(item),
    now: now,
    use24Hour: use24Hour,
  );
}

/// The words one game is told apart by: the matchup when the picture names
/// one ("florida at texas"), else the programme's own name and episode title,
/// with the start. Two feeds of one game share it.
String liveSportsGameKey(AggregatedItem item) {
  final start = startWatchingStartTime(item)?.toUtc().toIso8601String() ?? '';
  final art = teamMatchupArtOf(item);
  if (art != null && art.sides.length >= 2) {
    final names = [for (final s in art.sides) teamNameKey(s.name)]..sort();
    return 'm:${names.join('|')}@$start';
  }
  final name = (item.rawData['Name'] ?? '').toString().trim().toLowerCase();
  final ep = (item.rawData['EpisodeTitle'] ?? '').toString().trim().toLowerCase();
  return 'p:$name|$ep@$start';
}

/// Off the antenna by the server's tags for its channel
/// ([ChannelSourceTags]), else by a dotted number.
bool _isAntenna(AggregatedItem item) =>
    ChannelSourceTags.overTheAir(item.rawData['ChannelId']?.toString()) ??
    (item.rawData['ChannelNumber'] ?? '').toString().contains('.');

double _channelNumber(AggregatedItem item) =>
    double.tryParse((item.rawData['ChannelNumber'] ?? '').toString().trim()) ??
    double.infinity;

/// The games on the row at [now], in the row's order (see the library doc),
/// at most [max]. A game is on the row from [window] before its start until
/// its end; one with no channel to tune or no start is never on it.
///
/// A followed team's game is never the one the cap cuts: the cap keeps every
/// followed game first (up to [max]) and fills the rest in order, and the row
/// is then shown in order.
List<AggregatedItem> liveSportsOnRow(
  List<AggregatedItem> games, {
  required DateTime now,
  Duration window = kLiveSportsWindow,
  int max = kLiveSportsMaxTiles,
}) {
  final eligible = <AggregatedItem>[];
  for (final g in games) {
    if (g.id.isEmpty || startWatchingChannelId(g) == null) continue;
    final start = startWatchingStartTime(g);
    if (start == null) continue;
    final end = startWatchingEndTime(g) ?? start.add(kLiveSportsFallbackLength);
    if (!end.isAfter(start) || !end.isAfter(now)) continue;
    if (start.difference(now) > window) continue;
    eligible.add(g);
  }
  final ordered = sortLiveSports(eligible, now: now);
  final seen = <String>{};
  final ids = <String>{};
  final unique = <AggregatedItem>[
    for (final g in ordered)
      if (ids.add(g.id) && seen.add(liveSportsGameKey(g))) g,
  ];
  if (unique.length <= max) return unique;
  final keep = <AggregatedItem>{
    ...unique.where((g) => startWatchingTeamOf(g) != null).take(max),
  };
  for (final g in unique) {
    if (keep.length >= max) break;
    keep.add(g);
  }
  return [for (final g in unique) if (keep.contains(g)) g];
}

/// [games] in the row's order at [now]: on now before later; then by start;
/// then a followed team's game, an antenna channel, the lower channel
/// number; then by id, so the order never flickers.
List<AggregatedItem> sortLiveSports(
  List<AggregatedItem> games, {
  required DateTime now,
}) {
  int band(AggregatedItem g) {
    final s = startWatchingStartTime(g);
    return (s != null && !s.isAfter(now)) ? 0 : 1;
  }

  final out = List<AggregatedItem>.of(games);
  out.sort((a, b) {
    var c = band(a).compareTo(band(b));
    if (c != 0) return c;
    final sa = startWatchingStartTime(a), sb = startWatchingStartTime(b);
    if (sa != null && sb != null) {
      c = sa.compareTo(sb);
      if (c != 0) return c;
    }
    final fa = startWatchingTeamOf(a) != null ? 0 : 1;
    final fb = startWatchingTeamOf(b) != null ? 0 : 1;
    c = fa.compareTo(fb);
    if (c != 0) return c;
    final aa = _isAntenna(a) ? 0 : 1, ab = _isAntenna(b) ? 0 : 1;
    c = aa.compareTo(ab);
    if (c != 0) return c;
    c = _channelNumber(a).compareTo(_channelNumber(b));
    if (c != 0) return c;
    return a.id.compareTo(b.id);
  });
  return out;
}

/// [games] in their lasting order, the order [sortLiveSports] gives games
/// that are all still to come: start, a followed team's game, an antenna
/// channel, the channel number, id. The Top Shelf snapshot is written in
/// this order and the extension only moves the games on now in front.
List<AggregatedItem> sortLiveSportsLasting(List<AggregatedItem> games) =>
    sortLiveSports(games, now: DateTime.utc(1970));

/// A copy of [item] stamped as a Live sports tile. It carries the
/// followed-team kind so every Home path that tunes a game's channel on
/// Select ([startWatchingDestination]) and draws its matchup picture treats
/// it the same way.
AggregatedItem stampLiveSport(AggregatedItem item) => AggregatedItem(
  id: item.id,
  serverId: item.serverId,
  rawData: {
    ...item.rawData,
    kLiveSportKey: true,
    kStartWatchingKindKey: StartWatchingKind.yourTeam.serializedName,
  },
);

/// One read of the live sports list.
class LiveSportsList {
  const LiveSportsList({
    required this.games,
    required this.userId,
    required this.at,
    required this.ageProven,
  });

  /// Every live sports event from now to the read's horizon, stamped
  /// ([stampLiveSport]) and sorted by [sortLiveSports]. Not yet cut to the
  /// window: the Top Shelf wants the whole list.
  final List<AggregatedItem> games;

  /// Whose list this is. A list read for one profile is never shown to
  /// another.
  final String? userId;
  final DateTime at;

  /// True when nothing in [games] can be above the profile's age limit: no
  /// limit, or the server's withheld slots for the whole horizon were known
  /// when it was read. The Top Shelf carries games only when this is true.
  final bool ageProven;
}

/// Reads the live sports list from the household's server: one guide read
/// of sports programmes (`/LiveTv/Programs?IsSports=true`) over the
/// horizon, the followed teams' games, and the plugin's team index for the
/// matchups. Held for [freshness]; a read that fails keeps the last answer.
class LiveSportsRepository {
  LiveSportsRepository({
    MediaServerClient? client,
    UnifiedSearchRepository? unifiedSearch,
    AgeScopeGuide? ageScope,
    DateTime Function()? clock,
  }) : _clientOverride = client,
       _unifiedSearchOverride = unifiedSearch,
       _ageScopeOverride = ageScope,
       _clock = clock ?? DateTime.now;

  /// The app's one instance.
  static LiveSportsRepository instance = LiveSportsRepository();

  /// About a quarter of an hour, so the list follows the guide while the
  /// app runs without asking the server on every Home tick.
  static const Duration freshness = Duration(minutes: 15);

  final MediaServerClient? _clientOverride;
  final UnifiedSearchRepository? _unifiedSearchOverride;
  final AgeScopeGuide? _ageScopeOverride;
  final DateTime Function() _clock;

  LiveSportsList? _last;
  Future<LiveSportsList?>? _inFlight;
  UnifiedSearchRepository? _unifiedSearch;
  MediaServerClient? _unifiedSearchFor;

  MediaServerClient? get _client {
    if (_clientOverride != null) return _clientOverride;
    final getIt = GetIt.instance;
    return getIt.isRegistered<MediaServerClient>()
        ? getIt<MediaServerClient>()
        : null;
  }

  AgeScopeGuide get _ageScope => _ageScopeOverride ?? AgeScopeGuide.instance;

  UnifiedSearchRepository _searchFor(MediaServerClient client) {
    final given = _unifiedSearchOverride;
    if (given != null) return given;
    if (_unifiedSearch == null || !identical(_unifiedSearchFor, client)) {
      _unifiedSearch = UnifiedSearchRepository(client);
      _unifiedSearchFor = client;
    }
    return _unifiedSearch!;
  }

  /// Reads the followed teams through [search], the repository Home reads
  /// them through, while the signed-in server is [client]: one read of the
  /// rules and the team tiles (held five minutes) then serves Home's team
  /// cards and this list, rather than one each.
  void adoptUnifiedSearch(
    MediaServerClient client,
    UnifiedSearchRepository search,
  ) {
    if (_unifiedSearchOverride != null) return;
    _unifiedSearch = search;
    _unifiedSearchFor = client;
  }

  /// The team search this list reads its matchups through, for the signed-in
  /// server, or null before sign-in. The Now Playing card asks it for a
  /// game the list does not hold (a recording, a library game), so both
  /// draw the same matchup from the same team data.
  UnifiedSearchRepository? get unifiedSearch {
    final client = _client;
    return client == null ? null : _searchFor(client);
  }

  /// The last list read, if it is the signed-in profile's.
  LiveSportsList? get last {
    final l = _last;
    if (l == null || l.userId != _client?.userId) return null;
    return l;
  }

  /// The list, from the hold when it is fresh and the signed-in profile's,
  /// else from the server. Null when it could not be read and nothing is
  /// held for this profile. Never throws.
  Future<LiveSportsList?> load({bool force = false}) {
    final held = last;
    if (!force &&
        held != null &&
        _clock().difference(held.at) < freshness) {
      return Future.value(held);
    }
    return _inFlight ??= _read().whenComplete(() => _inFlight = null);
  }

  void resetForTest() {
    _last = null;
    _inFlight = null;
  }

  Future<LiveSportsList?> _read() async {
    final client = _client;
    if (client == null || client.userId == null) return null;
    final now = _clock();
    final until = now.add(kLiveSportsHorizon);
    final search = _searchFor(client);
    try {
      final hiddenKnown = HiddenChannels.ensureLoaded(client: client);
      final scope = _ageScope;
      final scopeKnown = scope.applies
          ? scope.ensureCovered(now, until)
          : Future<void>.value();
      final responseFuture = client.liveTvApi.getGuide(
        startDate: now,
        endDate: until,
        isSports: true,
        fields: 'Overview,Genres,ChannelInfo,OfficialRating',
        enableUserData: false,
      );
      final followedFuture = () async {
        try {
          final games = await search.followedTeamGames();
          return followedTeamGameItems(games, serverId: client.baseUrl);
        } catch (_) {
          return const <AggregatedItem>[];
        }
      }();
      // The signed-in person's own Team rules (the plugin answers for the
      // profile the token belongs to), read by the same fetch as the games.
      final followedRulesFuture = () async {
        try {
          return await search.followedTeamRules();
        } catch (_) {
          return const <UnifiedRuleOrRequest>[];
        }
      }();
      final indexFuture = () async {
        try {
          return await search.teamNameIndex();
        } catch (_) {
          return TeamNameIndex.empty;
        }
      }();
      final response = await responseFuture;
      final followed = await followedFuture;
      final followedRules = await followedRulesFuture;
      final followedTeams = [
        for (final rule in followedRules)
          if (rule.title.trim().isNotEmpty) rule.title.trim(),
      ];
      final index = await indexFuture;
      await hiddenKnown;
      await scopeKnown;

      final guide = <AggregatedItem>[];
      final raw = response['Items'];
      if (raw is List) {
        for (final entry in raw) {
          if (entry is! Map || entry['Id'] == null) continue;
          final map = Map<String, dynamic>.from(entry);
          guide.add(
            AggregatedItem(
              id: entry['Id'].toString(),
              serverId: client.baseUrl,
              rawData: map,
            ),
          );
        }
      }
      final games = await buildLiveSports(
        guide: guide,
        followed: followed,
        followedTeams: followedTeams,
        teamRules: followedTeamRules(followedRules),
        index: index,
        now: now,
        art: (fixture, item) => search.teamMatchupArt(
          team: fixture.first.name,
          league: fixture.first.league,
          title: item.rawData['Name']?.toString(),
          episodeTitle: item.rawData['EpisodeTitle']?.toString(),
          overview: item.rawData['Overview']?.toString(),
          index: index,
        ),
      );
      final kept = liveSportsForProfile(
        HiddenChannels.withoutHidden(games, startWatchingChannelId),
        scope,
      );
      final list = LiveSportsList(
        games: List.unmodifiable(kept),
        userId: client.userId,
        at: now,
        ageProven: liveSportsAgeProven(scope, from: now, to: until),
      );
      _last = list;
      return list;
    } catch (_) {
      return last;
    }
  }
}

/// [games] as the signed-in profile may see them: everything for a profile
/// with no age limit; for one with a limit, only what
/// [AgeScopeGuide.allowsProgrammeRow] allows (its own rating, and the
/// server's withheld slots by programme and by channel and start).
List<AggregatedItem> liveSportsForProfile(
  List<AggregatedItem> games,
  AgeScopeGuide scope,
) {
  if (!scope.filters) return games;
  return [
    for (final g in games)
      if (scope.allowsProgrammeRow(g.rawData)) g,
  ];
}

/// Whether nothing between [from] and [to] can be above the profile's limit
/// unseen: no limit, or the server's withheld slots for that span are known
/// and fresh. The Top Shelf carries games only when this holds.
bool liveSportsAgeProven(
  AgeScopeGuide scope, {
  required DateTime from,
  required DateTime to,
}) => !scope.applies || scope.covers(from, to);

/// The fixture [item]'s own words name, read the way the matchup picture
/// reads them: episode title, title, then description.
TeamFixture? liveSportsFixtureOf(AggregatedItem item, TeamNameIndex index) {
  String? text(String key) {
    final v = item.rawData[key];
    return v is String && v.trim().isNotEmpty ? v : null;
  }

  return fixtureFromTitle(text('EpisodeTitle'), index) ??
      fixtureFromTitle(text('Name'), index) ??
      fixtureFromOverview(text('Overview'), index);
}

/// The live sports list from one guide read: the guide's live sports events
/// and the followed teams' games, one entry per programme (the followed
/// game's own entry wins: it carries the team and its picture), each with
/// its matchup picture where the plugin can draw one ([art], looked up for
/// the first [kLiveSportsArtLookups] games without one), stamped and sorted.
/// The description is read for team names only and is not kept.
///
/// A guide game whose matchup names one of [followedTeams] (the person's own
/// Team rules, by name) is a followed team's game too, even when the team's
/// tile did not list it (another feed of the same game, say): it is stamped
/// with that team ([kStartWatchingTeamKey]), so it can take over the top.
/// So is a game whose words name no fixture that [teamRules] (the same
/// rules, with their patterns) took as its team's ([ruleTeamGameOf]).
Future<List<AggregatedItem>> buildLiveSports({
  required List<AggregatedItem> guide,
  required List<AggregatedItem> followed,
  List<String> followedTeams = const [],
  List<FollowedTeamRule> teamRules = const [],
  required TeamNameIndex index,
  required DateTime now,
  Future<TeamMatchupArt?> Function(TeamFixture fixture, AggregatedItem item)?
  art,
}) async {
  final byId = <String, AggregatedItem>{};
  for (final f in followed) {
    if (f.id.isEmpty) continue;
    byId[f.id] = AggregatedItem(
      id: f.id,
      serverId: f.serverId,
      rawData: {...f.rawData, kLiveSportFromTileKey: true},
    );
  }
  final fixtures = <String, TeamFixture>{};
  for (final g in guide) {
    if (g.id.isEmpty || byId.containsKey(g.id)) continue;
    final fixture = liveSportsFixtureOf(g, index);
    if (!isLiveSportsEvent(g.rawData, namesAFixture: fixture != null)) {
      continue;
    }
    if (fixture != null) fixtures[g.id] = fixture;
    final team = fixture == null
        ? ruleTeamGameOf(g.rawData, teamRules)?.title
        : _followedTeamIn(fixture, followedTeams);
    byId[g.id] = team == null
        ? g
        : AggregatedItem(
            id: g.id,
            serverId: g.serverId,
            rawData: {...g.rawData, kStartWatchingTeamKey: team},
          );
  }
  final candidates = sortLiveSports(
    [
      for (final g in byId.values)
        if (_notOver(g, now)) g,
    ],
    now: now,
  );
  var lookups = 0;
  final out = <AggregatedItem>[];
  for (final g in candidates) {
    var item = g;
    final fixture = fixtures[g.id];
    if (art != null &&
        fixture != null &&
        teamMatchupArtOf(g) == null &&
        lookups < kLiveSportsArtLookups) {
      lookups++;
      TeamMatchupArt? found;
      try {
        found = await art(fixture, g);
      } catch (_) {
        found = null;
      }
      if (found != null) {
        item = AggregatedItem(
          id: g.id,
          serverId: g.serverId,
          rawData: {...g.rawData, kTeamMatchupArtKey: found.toJson()},
        );
      }
    }
    final raw = Map<String, dynamic>.from(item.rawData)..remove('Overview');
    // The card's title line is the matchup ("Florida at Texas"), not the
    // guide's "Live: College Football", when the picture names two teams.
    final drawn = teamMatchupArtOf(item);
    if (drawn != null && drawn.sides.length >= 2) {
      raw['Name'] = drawn.words;
      raw['MoonGuideName'] = item.rawData['Name'];
    }
    out.add(
      stampLiveSport(
        AggregatedItem(id: item.id, serverId: item.serverId, rawData: raw),
      ),
    );
  }
  return out;
}

/// [items] (On Now's programme cards, say) with the two-team matchup
/// picture the live sports list found for the same programme (the owner,
/// 2026-10-29: "sports small cards use the two-team matchup art, like the
/// Live sports row"). Matched by programme id, so only the very airing the
/// list drew; a card that already carries a picture keeps it, and a picture
/// that names one team only is left to the Live sports row. Nothing else on
/// the card changes.
List<AggregatedItem> withLiveSportsArt(
  List<AggregatedItem> items,
  Iterable<AggregatedItem> games,
) {
  final art = <String, Object?>{
    for (final g in games)
      if (g.id.isNotEmpty &&
          (teamMatchupArtOf(g)?.sides.length ?? 0) >= 2)
        g.id: g.rawData[kTeamMatchupArtKey],
  };
  if (art.isEmpty) return items;
  return [
    for (final item in items)
      if (art[item.id] case final found?
          when teamMatchupArtOf(item) == null)
        AggregatedItem(
          id: item.id,
          serverId: item.serverId,
          rawData: {...item.rawData, kTeamMatchupArtKey: found},
        )
      else
        item,
  ];
}

/// The two-team matchup picture on a card that is not a followed team's
/// (those draw theirs by [yourTeamCardArt]'s rules), or null.
TeamMatchupArt? twoTeamMatchupArtOf(AggregatedItem item) {
  final art = teamMatchupArtOf(item);
  return art != null && art.sides.length >= 2 ? art : null;
}

/// The Team rule whose team a guide game is a game of, when the game's own
/// words name no fixture, or null. The rule decides, by the pattern the
/// recorder matches the guide with ([FollowedTeamRule.pattern]):
///
///  * its name or episode title names the team ("Live: Lakeside State
///    Spartans Football"), or
///  * the household's rules booked it ([kGuideTimerIdKey]) and the rule
///    matches it the way it matches a recording of it ([teamForRecording],
///    the description too for a rule that reads it). That is the recorder's
///    own judgement that this is the team's game, which also weighs the
///    schedule and the description's first sentence; a description that
///    only mentions the team in passing is not booked.
///
/// A game whose words DO name a fixture is never asked here: the fixture
/// says whose game it is ([buildLiveSports]). Sport and liveness are the
/// caller's ([isLiveSportsEvent]).
FollowedTeamRule? ruleTeamGameOf(
  Map<String, dynamic> raw,
  List<FollowedTeamRule> rules,
) {
  if (rules.isEmpty) return null;
  final names = <String>[
    for (final key in const ['Name', 'EpisodeTitle'])
      if (raw[key] case final String v when v.trim().isNotEmpty) v,
  ];
  for (final rule in rules) {
    if (names.any(rule.pattern.hasMatch)) return rule;
  }
  final timer = raw[kGuideTimerIdKey];
  if (timer is! String || timer.trim().isEmpty) return null;
  return teamForRecording(raw, rules);
}

/// The guide's mark on a programme the household's rules booked: the
/// booking's id (`/LiveTv/Programs`, no extra field asked; read on the
/// remote site 2026-11-14).
const String kGuideTimerIdKey = 'TimerId';

/// Home's team cards for a followed team's games on now or to come: the
/// server's team tiles ([tileGames], from [followedTeamGameItems]), then every
/// game of the live sports list ([liveSports], [LiveSportsRepository]) that
/// it takes as a followed team's and the tiles did not list. One list, so the
/// merged Continue Watching row and Start Watching on every iPhone, iPad and
/// Apple TV offer the same games the Top Shelf and the Live sports row do
/// (the owner, 2026-11-14: "The Spartans are on right now, they showed up on the
/// Apple TV but not on the iPhone").
///
/// One card per game: a list game with a tile game's programme id, or of the
/// same team starting within ten minutes of it (another feed of the same
/// game), is the tile's card, which the server chose (an antenna airing
/// first). Each added game is drawn as a tile game is ([teamCardFromLiveSport]).
List<AggregatedItem> followedTeamGamesForHome({
  required List<AggregatedItem> tileGames,
  required List<AggregatedItem> liveSports,
  required String serverId,
}) {
  final out = List<AggregatedItem>.of(tileGames);
  final ids = <String>{for (final g in tileGames) g.id};
  bool sameGame(AggregatedItem a, AggregatedItem b) {
    final ta = startWatchingTeamOf(a), tb = startWatchingTeamOf(b);
    final sa = startWatchingStartTime(a), sb = startWatchingStartTime(b);
    if (ta == null || tb == null || sa == null || sb == null) return false;
    return teamNameKey(ta) == teamNameKey(tb) &&
        sa.difference(sb).abs() <= const Duration(minutes: 10);
  }

  for (final g in liveSportsTakeover(liveSports)) {
    // A tile's game is Home's own tile read's to offer or drop: the list
    // holds its copy a quarter of an hour, the tiles five minutes.
    if (g.rawData[kLiveSportFromTileKey] == true) continue;
    if (g.id.isEmpty || ids.contains(g.id)) continue;
    if (startWatchingChannelId(g) == null || startWatchingStartTime(g) == null) {
      continue;
    }
    if (out.any((o) => sameGame(o, g))) continue;
    ids.add(g.id);
    out.add(teamCardFromLiveSport(g, serverId: serverId));
  }
  return out;
}

/// A followed team's game from the live sports list, as a team tile's game is
/// drawn on Home ([followedTeamGameItems]): a programme Select tunes, named by
/// its matchup ("Washington Huskies at Lakeside State Spartans" when the
/// picture names both sides, else "College Football: Lakeside State
/// Spartans"), with none of the tile's own marks (its time is said on the
/// card, not on a chip) and no description (spoilers).
AggregatedItem teamCardFromLiveSport(
  AggregatedItem game, {
  required String serverId,
}) {
  final raw = Map<String, dynamic>.from(game.rawData)
    ..remove(kLiveSportKey)
    ..remove(kLiveSportFromTileKey)
    ..remove(kStartWatchingKindKey)
    ..remove('Overview');
  final guideName =
      (raw.remove('MoonGuideName') ?? raw['Name'])?.toString().trim() ?? '';
  final title = cleanFixtureTitle(guideName);
  final drawn = teamMatchupArtOf(game);
  if (drawn == null || drawn.sides.length < 2) {
    final team = startWatchingTeamOf(game) ?? '';
    raw['Name'] = title.isEmpty ? team : (team.isEmpty ? title : '$title: $team');
  }
  final episode = raw['EpisodeTitle'];
  if ((episode is! String || episode.trim().isEmpty) && title.isNotEmpty) {
    raw['EpisodeTitle'] = title;
  }
  raw['Type'] = 'Program';
  raw['IsSports'] = true;
  raw['ProgramId'] ??= game.id;
  return AggregatedItem(id: game.id, serverId: serverId, rawData: raw);
}

/// Which of [followedTeams] [fixture] names, or null.
String? _followedTeamIn(TeamFixture fixture, List<String> followedTeams) {
  if (followedTeams.isEmpty) return null;
  final sides = <String>{
    for (final team in [fixture.first, fixture.second]) ...[
      teamNameKey(team.name),
      for (final alias in team.aliases) teamNameKey(alias),
    ],
  };
  for (final name in followedTeams) {
    if (sides.contains(teamNameKey(name))) return name;
  }
  return null;
}

/// The games allowed to take over the top of a list: the Top Shelf's first
/// row and the Home "Live sports" section. the owner, 2026-10-24: "live sports
/// takeovers (top tray on the apple home screen, the beginning of on
/// now/up next) should only happen when a team that i follow is on". So only
/// a followed team's games (the signed-in person's own Team rules); every
/// other game keeps its ordinary place, On Now by channel and time.
List<AggregatedItem> liveSportsTakeover(List<AggregatedItem> games) => [
  for (final g in games)
    if (liveSportIsFollowed(g)) g,
];

bool _notOver(AggregatedItem g, DateTime now) {
  final start = startWatchingStartTime(g);
  if (start == null) return false;
  final end = startWatchingEndTime(g) ?? start.add(kLiveSportsFallbackLength);
  return end.isAfter(now);
}

/// Whether [item] is a followed team's game ([kStartWatchingTeamKey]).
bool liveSportIsFollowed(AggregatedItem item) =>
    item.rawData[kStartWatchingTeamKey] is String;
