import 'package:server_core/server_core.dart';

import '../../util/sports_classification.dart';

/// Which recordings are sport, which are an actual game, which of the
/// household's teams a game belongs to, and which files are pieces of one
/// airing. Shared by the Recordings tab's Sports row and Home's team cards,
/// and pure: it reads raw item maps and the rule list, and asks nothing.
///
/// ## How a recording is tied to a followed team (measured 2026-09-26)
///
/// A finished recording carries no `TimerId`, no `SeriesTimerId`, no
/// `ProgramId` and no `ChannelId` (all 12 sports recordings on the household's
/// server, checked one by one). Jellyfin keeps none of the booking on the
/// file, so nothing on the recording itself says which rule booked it.
///
/// The plugin's Recording Manager keeps a ledger of what each Watch For rule
/// wanted (`Wants`, with `RuleId` and `RecordingPath`). It was read and
/// rejected as the link: 11 of its 12 rows had `RecordingPath` null, including
/// every Team-rule row whose recording is on the box, and a row marked
/// "missed" is re-pointed at the next showing, so the tie to a file that did
/// record is lost within days.
///
/// What IS durable is the rule's own matcher. Each Team rule publishes the
/// exact pattern the recording sweep matches the guide with (`Pattern`, e.g.
/// `\b(?:Lakeside State Spartans|Lakeside State)\b`), and whether it reads the
/// description too (`Fulltext`). The sweep applies it case-insensitively to
/// the programme's name and episode title, and, unless the rule is title-only,
/// to the description (`server-jellyfin-watchfor-rules.sh`). A recording keeps
/// those three fields, so the same pattern over the same fields finds the
/// same team. That is what [teamForRecording] does, and it is the household's
/// own rule deciding, not a guess made from a title.
///
/// Two guards keep it honest:
///
///  * A pattern match alone never makes a recording sport. It must also be
///    sport by the guide ([isSportsFromGuideFields]) or be a league programme
///    by name ([leagueOfProgrammeName]). A sitcom whose description mentions
///    the Lions stays a sitcom.
///  * Pieces of one airing are judged together ([recordingAiringKey]). Two of
///    the five Lakeside State pieces lost all guide data (no genre, no
///    description) when the stream dropped; they are sport, a game and
///    Lakeside State's because the other three pieces of the same airing are.
///
/// What it cannot do: a lone piece with no genre, no description and no
/// sibling cannot be tied to anything, and is left where it was.
class FollowedTeamRule {
  FollowedTeamRule({
    required this.id,
    required this.title,
    required this.label,
    required this.pattern,
    required this.readsDescription,
  });

  final String id;

  /// "Lakeside State Spartans".
  final String title;

  /// What the Sports row calls the team's card, in the Recording Manager's
  /// words: "Lakeside State Spartans NCAA Football", or the team alone when
  /// the rule stored no league.
  final String label;

  final RegExp pattern;

  /// The rule matches descriptions as well as names (`Fulltext`).
  final bool readsDescription;

  /// A Team rule from the server's rule list, or null for any other kind, a
  /// rule with no pattern, or a pattern this platform cannot compile.
  static FollowedTeamRule? fromRule(UnifiedRuleOrRequest rule) {
    if (rule.kind != 'Team') return null;
    final raw = rule.pattern?.trim() ?? '';
    final title = rule.title.trim();
    if (raw.isEmpty || title.isEmpty) return null;
    final RegExp pattern;
    try {
      // Case-insensitive, as the sweep compiles it (`re.compile(p, re.I)`).
      pattern = RegExp(raw, caseSensitive: false);
    } on FormatException {
      return null;
    }
    final league = rule.leagueLabel;
    return FollowedTeamRule(
      id: rule.id,
      title: title,
      label: league == null ? title : '$title $league',
      pattern: pattern,
      readsDescription: rule.fulltext != false,
    );
  }
}

/// Every Team rule in [rules] that can be matched, in the server's order.
List<FollowedTeamRule> followedTeamRules(Iterable<UnifiedRuleOrRequest> rules) =>
    <FollowedTeamRule>[
      for (final rule in rules) ?FollowedTeamRule.fromRule(rule),
    ];

String? _text(Map<String, dynamic> raw, String key) {
  final value = raw[key];
  return value is String && value.trim().isNotEmpty ? value : null;
}

/// The first followed team whose own rule matches [raw]'s guide text, or
/// null. Reads the same three fields the sweep does; see [FollowedTeamRule].
FollowedTeamRule? teamForRecording(
  Map<String, dynamic> raw,
  List<FollowedTeamRule> teams,
) {
  if (teams.isEmpty) return null;
  final names = <String>[
    ?_text(raw, 'SeriesName'),
    ?_text(raw, 'Name'),
    ?_text(raw, 'EpisodeTitle'),
  ];
  final description = _text(raw, 'Overview');
  for (final team in teams) {
    if (names.any(team.pattern.hasMatch)) return team;
    if (team.readsDescription &&
        description != null &&
        team.pattern.hasMatch(description)) {
      return team;
    }
  }
  return null;
}

/// `<title> 2026_09_26_17_00_00<rest>.<ext>`: how the DVR names a file.
final RegExp _dvrFileName = RegExp(
  r'^(.*?) ?(\d{4})_(\d{2})_(\d{2})_(\d{2})_(\d{2})_(\d{2})(.*)\.[A-Za-z0-9]+$',
);

/// " - 1 - 2 - 3": the DVR's mark on a file that had to be restarted.
final RegExp _restartSuffix = RegExp(r'^(?:\s-\s\d+)+$');

/// The AIRING a recording file belongs to: its folder, its title and the
/// start time the DVR stamped on it. Null when the path is not a DVR name.
///
/// When a stream drops, the DVR starts a new file for the same airing and
/// names it after the last, adding " - N": measured on the household's
/// server 2026-09-26, Lakeside State at home to Nebraska came back as
/// `Live  College Football 2026_09_26_17_00_00.mkv`, `... - 1.mkv`,
/// `... - 1 - 2.mkv`, `... - 1 - 2 - 3.mkv` and `... - 1 - 2 - 3 - 4.ts`.
/// Five files, one game. Everything that shares this key is one airing.
///
/// An episode's name follows the stamp (`Weekly Game Recaps
/// 2026_09_22_01_00_00 - 2026  Lions vs. Bills ...`), which is harmless:
/// one airing is one episode, so the key still separates them.
String? recordingAiringKey(Map<String, dynamic> raw) {
  final parsed = _parseDvrPath(raw);
  return parsed?.key;
}

/// When the airing started, as the DVR stamped it on the file name, in local
/// time; null when the path is not a DVR name.
///
/// The stamp is the SERVER's wall clock. The household's Apple TV and its
/// server are in the same house, so their local times agree; an app viewing
/// this server from another time zone would read it shifted by the
/// difference.
DateTime? recordingAiringStartFromPath(Map<String, dynamic> raw) =>
    _parseDvrPath(raw)?.start;

/// How many times the file was restarted: 0 for the first piece.
int recordingRestartCount(Map<String, dynamic> raw) =>
    _parseDvrPath(raw)?.restarts ?? 0;

({String key, DateTime start, int restarts})? _parseDvrPath(
  Map<String, dynamic> raw,
) {
  final path = _text(raw, 'Path');
  if (path == null) return null;
  final slash = path.lastIndexOf('/');
  final folder = slash >= 0 ? path.substring(0, slash) : '';
  final file = slash >= 0 ? path.substring(slash + 1) : path;
  final m = _dvrFileName.firstMatch(file);
  if (m == null) return null;
  int n(int i) => int.parse(m.group(i)!);
  final start = DateTime(n(2), n(3), n(4), n(5), n(6), n(7));
  final rest = m.group(8) ?? '';
  final restarts = _restartSuffix.hasMatch(rest)
      ? RegExp(r'\d+').allMatches(rest).length
      : 0;
  final stamp = [for (var i = 2; i <= 7; i++) m.group(i)!].join('_');
  return (
    key: '$folder/${m.group(1)!.trim()} $stamp',
    start: start,
    restarts: restarts,
  );
}

/// What the Sports row and Home need to know about one recording.
class SportsFacts {
  const SportsFacts({
    required this.isSports,
    required this.isGame,
    required this.airingKey,
    this.team,
  });

  static const SportsFacts none = SportsFacts(
    isSports: false,
    isGame: false,
    airingKey: '',
  );

  /// Sport by the guide, or tied to a followed team as described on
  /// [FollowedTeamRule], directly or through another piece of its airing.
  final bool isSports;

  /// An actual game ([isGameByGuideName]), not a recap or a studio show.
  final bool isGame;

  /// The followed team this is a GAME of. Null for anything that is not a
  /// game, even when a rule's pattern matches it: the owner, 2026-09-26, "weekly
  /// game recaps doesnt qualify as a game recording", so a recap stays its
  /// own show and is never filed as the team's game.
  final FollowedTeamRule? team;

  /// Pieces of one airing share this; see [recordingAiringKey]. A recording
  /// with no DVR name has its own id here, so it is its own airing.
  final String airingKey;
}

/// Judges every recording in [raws] (keyed by id), pieces of one airing
/// together. See [FollowedTeamRule] for the rules and why.
Map<String, SportsFacts> classifySportsRecordings(
  Iterable<Map<String, dynamic>> raws,
  List<FollowedTeamRule> teams,
) {
  final byAiring = <String, List<Map<String, dynamic>>>{};
  final keyOf = <String, String>{};
  for (final raw in raws) {
    final id = raw['Id']?.toString() ?? '';
    if (id.isEmpty) continue;
    final key = recordingAiringKey(raw) ?? 'item:$id';
    keyOf[id] = key;
    byAiring.putIfAbsent(key, () => <Map<String, dynamic>>[]).add(raw);
  }

  final out = <String, SportsFacts>{};
  byAiring.forEach((key, pieces) {
    var sports = false;
    var game = false;
    FollowedTeamRule? team;
    for (final raw in pieces) {
      final own = isSportsFromGuideFields(raw);
      final ruleTeam = teamForRecording(raw, teams);
      final league = leagueOfProgrammeName(guideProgrammeName(raw)) != null;
      // A followed team's rule matched a league programme: that is the
      // rule's own kind of booking even when the genres were lost.
      if (own || (ruleTeam != null && league)) sports = true;
      if (isGameByGuideName(raw)) game = true;
      team ??= ruleTeam;
    }
    final facts = SportsFacts(
      isSports: sports,
      isGame: sports && game,
      team: sports && game ? team : null,
      airingKey: key,
    );
    for (final raw in pieces) {
      out[raw['Id'].toString()] = facts;
    }
  });
  return out;
}

/// Orders the pieces of one airing as they were recorded: the first file
/// first. By the DVR's restart count before the clock, because a piece that
/// was rewritten afterwards (a loudness pass, measured 2026-09-26 on the
/// `- 1` Lakeside State piece) carries a later `DateCreated` than the pieces
/// recorded after it.
int compareAiringPieces(Map<String, dynamic> a, Map<String, dynamic> b) {
  final byRestart = recordingRestartCount(a).compareTo(recordingRestartCount(b));
  if (byRestart != 0) return byRestart;
  final ca = DateTime.tryParse(_text(a, 'DateCreated') ?? '');
  final cb = DateTime.tryParse(_text(b, 'DateCreated') ?? '');
  if (ca != null && cb != null) return ca.compareTo(cb);
  return 0;
}
