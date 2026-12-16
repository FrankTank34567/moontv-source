/// The matchup picture a followed team's card draws before its game is
/// recorded: both clubs' colours and marks, and the matchup in plain words.
///
/// the owner, 2026-09-26, of the first card on Home: *"The Air Force game properly
/// shows up but no art"*. The recording of a team's game gets its picture from
/// the server (`server-team-art.py`: each side on its own colour, the mark on
/// a white disc, a dark band with "Nebraska at Lakeside State" and a small
/// league line). A game that is on now or about to start has no recording yet,
/// so it had nothing, and the card drew the name-in-capitals placeholder. This
/// is the data for the same picture, drawn by the app, so a game looks the
/// same before and after it is recorded.
///
/// WHERE THE LOOK COMES FROM. Nothing here holds a table of teams. Every
/// colour and mark is the server's own team data, the same data the search
/// tile draws and the server's recording art reads:
///
///  * the colour is the tile's `Monogram.ColorHex`, which the server takes
///    from its team tables (every pro and college team it knows) and, for a
///    team those tables do not list, from the same fixed palette the recording
///    art falls back to;
///  * the mark is the tile's `LogoUrl`, sent only when the server holds the
///    picture;
///  * the short names ("Air Force", "Lions") and which name is which team come
///    from the server's team index for this week's guide (`/UnifiedSearch/
///    Teams`), whose aliases carry the school and the nickname.
///
/// A team the server does not know is drawn from what is known: one team's
/// colour and mark alone, or, with no colour at all, the app's own neutral
/// panel. Never a blank card, never a fault mark.
library;

import 'package:server_core/server_core.dart';

import 'aggregated_item.dart';

/// Where a card's matchup picture travels in its rawData, so it survives the
/// home row cache (which round-trips items as JSON).
const String kTeamMatchupArtKey = 'MoonTeamArt';

/// How the server's recording art shortens a league for its small line.
const Map<String, String> _leagueShort = {
  'NFL Football': 'NFL',
  'NHL Hockey': 'NHL',
  'MLB Baseball': 'MLB',
  'NBA Basketball': 'NBA',
  'WNBA Basketball': 'WNBA',
};

/// The small line under the matchup: "College Football", "NFL".
String? teamArtLeagueLine(String? league) {
  final l = league?.trim() ?? '';
  if (l.isEmpty) return null;
  return _leagueShort[l] ?? l;
}

/// Two letters for a disc with no mark, the way the server's art writes them:
/// the first and last word's initials, or the first two letters of a one-word
/// name. "The" is not a word of a team's name for this.
String teamArtInitials(String name) {
  final words = name
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty && w.toLowerCase() != 'the')
      .toList();
  if (words.isEmpty) return '?';
  if (words.length == 1) {
    final w = words.first;
    return (w.length >= 2 ? w.substring(0, 2) : w).toUpperCase();
  }
  return (words.first[0] + words.last[0]).toUpperCase();
}

/// One side of the picture.
class TeamArtSide {
  /// The team's full name: "Nevada Wolf Pack".
  final String name;

  /// What the band says: "Nevada" for a college team, "Lions" for a pro one.
  final String label;

  /// The team's colour as ARGB, or null when the server knows nothing of
  /// this team.
  final int? argb;

  /// The mark, as a path on the household's server, or null when it holds
  /// none.
  final String? logoPath;

  const TeamArtSide({
    required this.name,
    required this.label,
    this.argb,
    this.logoPath,
  });

  bool get hasColour => argb != null;

  String get initials => teamArtInitials(name);

  Map<String, dynamic> toJson() => {
    'Name': name,
    'Label': label,
    if (argb != null)
      'Color':
          '#${(argb! & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}',
    'Logo': ?logoPath,
  };

  static TeamArtSide? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final name = raw['Name'];
    if (name is! String || name.trim().isEmpty) return null;
    final label = raw['Label'];
    final logo = raw['Logo'];
    return TeamArtSide(
      name: name,
      label: label is String && label.trim().isNotEmpty ? label : name,
      argb: argbFromHex(raw['Color']),
      logoPath: logo is String && logo.startsWith('/') ? logo : null,
    );
  }
}

/// `#RRGGBB` to opaque ARGB, or null for anything else.
int? argbFromHex(Object? value) {
  if (value is! String) return null;
  final hex = value.replaceFirst('#', '').trim();
  if (hex.length != 6) return null;
  final parsed = int.tryParse(hex, radix: 16);
  return parsed == null ? null : 0xFF000000 | parsed;
}

/// The whole picture: one or two sides, the visitor first.
class TeamMatchupArt {
  /// Visitor first, host second, the way the game is said. For a game on
  /// neutral ground ("Bills vs. Lions") the order it was written in.
  final List<TeamArtSide> sides;

  /// True when the game was written "vs.": neither side is the host.
  final bool neutral;

  /// "College Football", "NFL Football".
  final String? league;

  const TeamMatchupArt({
    required this.sides,
    this.neutral = false,
    this.league,
  });

  /// The sides that get a panel: the ones whose colour is known. A side the
  /// server knows nothing of still gets its name in the words.
  List<TeamArtSide> get panels => [
    for (final s in sides)
      if (s.hasColour) s,
  ];

  /// "Air Force at Nevada", "Bills vs. Lions", or the one team's full name.
  String get words {
    if (sides.length >= 2) {
      return '${sides[0].label}$connector${sides[1].label}';
    }
    return sides.isEmpty ? '' : sides.first.name;
  }

  /// " at " or " vs. ", spaces included.
  String get connector => neutral ? ' vs. ' : ' at ';

  String? get leagueLine => teamArtLeagueLine(league);

  Map<String, dynamic> toJson() => {
    'Sides': [for (final s in sides) s.toJson()],
    if (neutral) 'Neutral': true,
    'League': ?league,
  };

  static TeamMatchupArt? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final list = raw['Sides'];
    if (list is! List) return null;
    final sides = <TeamArtSide>[for (final s in list) ?TeamArtSide.fromJson(s)];
    if (sides.isEmpty) return null;
    final league = raw['League'];
    return TeamMatchupArt(
      sides: sides.length > 2 ? sides.sublist(0, 2) : sides,
      neutral: raw['Neutral'] == true,
      league: league is String && league.trim().isNotEmpty ? league : null,
    );
  }
}

/// The matchup picture stamped on [item], or null.
TeamMatchupArt? teamMatchupArtOf(AggregatedItem item) =>
    TeamMatchupArt.fromJson(item.rawData[kTeamMatchupArtKey]);

// ---------------------------------------------------------------- the look --

/// What the server says a team looks like: its colour and its mark.
class TeamLook {
  final String name;
  final String? league;
  final int? argb;
  final String? logoPath;
  final List<String> aliases;

  const TeamLook({
    required this.name,
    this.league,
    this.argb,
    this.logoPath,
    this.aliases = const [],
  });

  /// From a team tile. Null for anything that is not one.
  static TeamLook? fromTile(UnifiedSearchResult tile) {
    if (!tile.isTeam) return null;
    final name = (tile.teamName ?? tile.title).trim();
    if (name.isEmpty) return null;
    final logo = tile.logoUrl?.trim();
    return TeamLook(
      name: name,
      league: tile.league,
      argb: tile.monogram?.argb,
      logoPath: (logo != null && logo.startsWith('/')) ? logo : null,
      aliases: tile.aliases,
    );
  }
}

// ------------------------------------------------------------ names, fixtures --

const Map<String, String> _folds = {
  'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a', //
  'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e', //
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i', //
  'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', //
  'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u', 'ñ': 'n', 'ç': 'c', //
};

String _fold(String s) {
  final lower = s.toLowerCase();
  final out = StringBuffer();
  for (final ch in lower.split('')) {
    out.write(_folds[ch] ?? ch);
  }
  return out.toString();
}

/// Lower case, accents off, everything that is not a letter or digit a single
/// space: "Texas A&M" and "texas a m" are one name. The same folding the
/// server's art uses to match names.
String teamNameKey(String s) => _fold(
  s,
).replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim().replaceAll(RegExp(r'\s+'), ' ');

/// College leagues share their teams' names (Alabama plays football, soccer
/// and volleyball), so they are one group for telling a name apart; every
/// other league is its own.
String teamLeagueGroup(String? league) {
  final l = (league ?? '').toLowerCase();
  if (l.contains('college') || l.contains('ncaa')) return 'college';
  return l;
}

/// One team in the server's index of this week's guide.
class IndexedTeam {
  final String name;
  final String league;
  final List<String> aliases;

  const IndexedTeam({
    required this.name,
    required this.league,
    this.aliases = const [],
  });
}

/// Every name this week's guide uses for every team, as the server indexed
/// them, for turning the words of a title into teams and a team into the short
/// name the band prints.
class TeamNameIndex {
  final List<IndexedTeam> teams;
  final Map<String, List<IndexedTeam>> _byAlias = {};

  /// One entry per team: the same team given twice (the week's index and a
  /// followed team's own tile) is one team with every name either gave.
  TeamNameIndex(Iterable<IndexedTeam> given) : teams = _merged(given) {
    for (final t in teams) {
      for (final a in {t.name, ...t.aliases}) {
        final key = teamNameKey(a);
        if (key.isEmpty) continue;
        _byAlias.putIfAbsent(key, () => <IndexedTeam>[]).add(t);
      }
    }
  }

  static List<IndexedTeam> _merged(Iterable<IndexedTeam> given) {
    final byKey = <String, IndexedTeam>{};
    for (final t in given) {
      final key = '${t.league}|${teamNameKey(t.name)}';
      final held = byKey[key];
      byKey[key] = held == null
          ? t
          : IndexedTeam(
              name: held.name,
              league: held.league,
              aliases: [
                ...{...held.aliases, ...t.aliases},
              ],
            );
    }
    return List.unmodifiable(byKey.values);
  }

  factory TeamNameIndex.fromGuide(Iterable<UnifiedGuideTeam> guide) =>
      TeamNameIndex([
        for (final t in guide)
          IndexedTeam(name: t.name, league: t.league, aliases: t.aliases),
      ]);

  static final TeamNameIndex empty = TeamNameIndex(const []);

  /// This index with [more] added (the followed teams' own tiles, which carry
  /// names the week's guide may not use).
  TeamNameIndex withTeams(Iterable<IndexedTeam> more) =>
      TeamNameIndex([...teams, ...more]);

  bool _inLeague(IndexedTeam t, String? league) =>
      league == null ||
      league.trim().isEmpty ||
      teamLeagueGroup(t.league) == teamLeagueGroup(league);

  /// One name to one team, or null when the name is unknown or means more
  /// than one team ("Tigers"). The league narrows it when known.
  IndexedTeam? resolve(String raw, {String? league}) {
    var key = teamNameKey(raw);
    key = key.replaceFirst(RegExp(r'^(the|no \d+|\d+) '), '');
    key = key.replaceFirst(RegExp(r'^(the|no \d+|\d+) '), '');
    if (key.isEmpty) return null;
    final hits = _byAlias[key];
    if (hits == null) return null;
    final inLeague = hits.where((t) => _inLeague(t, league)).toList();
    final exact = league == null
        ? inLeague
        : inLeague.where((t) => t.league == league).toList();
    final pool = exact.isNotEmpty ? exact : inLeague;
    final distinct = {for (final t in pool) '${t.league}|${t.name}': t};
    return distinct.length == 1 ? distinct.values.first : null;
  }

  /// Every team named in free text, in order of appearance, longest name
  /// first where two overlap. Only names that mean one team in [league].
  List<(int, int, IndexedTeam)> scan(String text, {String? league}) {
    if (text.trim().isEmpty) return const [];
    final low = _fold(text);
    final spans = <(int, int, IndexedTeam)>[];
    for (final entry in _byAlias.entries) {
      final ts = {
        for (final t in entry.value)
          if (_inLeague(t, league)) '${t.league}|${t.name}': t,
      };
      if (ts.length != 1) continue;
      final words = entry.key.split(' ');
      final rx = RegExp(
        r'(?<![a-z0-9])' +
            words.map(RegExp.escape).join(r'[^a-z0-9]+') +
            r'(?![a-z0-9])',
      );
      for (final m in rx.allMatches(low)) {
        spans.add((m.start, m.end, ts.values.first));
      }
    }
    spans.sort((a, b) {
      final len = (b.$2 - b.$1).compareTo(a.$2 - a.$1);
      return len != 0 ? len : a.$1.compareTo(b.$1);
    });
    final taken = <(int, int)>[];
    final out = <(int, int, IndexedTeam)>[];
    for (final s in spans) {
      if (taken.any((t) => !(s.$2 <= t.$1 || s.$1 >= t.$2))) continue;
      taken.add((s.$1, s.$2));
      out.add(s);
    }
    out.sort((a, b) => a.$1.compareTo(b.$1));
    return out;
  }

  /// What the band calls [name]: the school for a college team ("Air Force"
  /// of "Air Force Falcons"), the nickname for a pro one ("Lions" of "Riverside
  /// Lions"), the way the server's recording art does. Read from the names
  /// the guide itself uses for the team; the full name when it uses no
  /// shorter one.
  String labelFor(String name, {String? league}) {
    final team = resolve(name, league: league);
    final full = team?.name ?? name;
    final aliases = team?.aliases ?? const <String>[];
    final college = teamLeagueGroup(team?.league ?? league) == 'college';
    final fullKey = teamNameKey(full);
    String? best;
    var bestLength = 0;
    for (final alias in aliases) {
      final key = teamNameKey(alias);
      if (key.isEmpty || key.length >= fullKey.length) continue;
      final matches = college
          ? fullKey.startsWith('$key ')
          : fullKey.endsWith(' $key');
      if (!matches || key.length <= bestLength) continue;
      bestLength = key.length;
      best = alias.trim();
    }
    return best ?? _withoutClubSuffix(full);
  }

  /// The shortest name the guide uses for [name]'s team that still means
  /// that team alone in its league ("UNC" of "North Carolina Tar Heels"),
  /// when it is shorter than [than], the name the band would say. Null when
  /// the guide has none: a button then shrinks its words rather than guess a
  /// name the household has never seen.
  String? shortestNameFor(String name, {String? league, required String than}) {
    final team = resolve(name, league: league);
    if (team == null) return null;
    final limit = than.trim().length;
    String? best;
    for (final alias in team.aliases) {
      final a = alias.trim();
      if (a.length < 2 || a.length >= limit) continue;
      if (best != null && a.length >= best.length) continue;
      final same = resolve(a, league: team.league);
      if (same == null ||
          same.name != team.name ||
          same.league != team.league) {
        continue;
      }
      best = a;
    }
    return best;
  }
}

/// "Portland Thorns FC" is "Portland Thorns" when a match is said out loud;
/// the club letters go when at least two words are left ("Bay FC" stays).
String _withoutClubSuffix(String name) {
  final words = name.trim().split(RegExp(r'\s+'));
  const suffixes = {'FC', 'SC', 'CF', 'AFC', 'SFC'};
  if (words.length >= 3 && suffixes.contains(words.last.toUpperCase())) {
    return words.sublist(0, words.length - 1).join(' ');
  }
  return name.trim();
}

/// Two teams a programme's words name, in the order the game is said, and
/// whether it was written as a meeting on neutral ground.
typedef TeamFixture = ({IndexedTeam first, IndexedTeam second, bool neutral});

final RegExp _fixtureRx = RegExp(
  r'^(.+?)\s+(at|@|vs\.?|v\.?|versus)\s+(.+)$',
  caseSensitive: false,
);
final RegExp _homeFirst = RegExp(
  r'\b(host|hosts|hosting|welcome|welcomes|welcoming|entertain|entertains)\b',
);
final RegExp _awayFirst = RegExp(
  r'(^|\s)(at|visit|visits|visiting|travel to|travels to|head to|heads to)(\s|$)',
);
final RegExp _meet = RegExp(
  r'\b(vs|versus|v|take on|takes on|face|faces|meet|meets|play|plays|against|and|battle|battles|square off)\b',
);

/// The stamp the server's art pass puts after a recorded game's matchup
/// (`server-team-art.py` v1.6, ProviderIds.MoonTvGame and the episode's
/// Name): ", Sat Dec 5 2:30 PM", and " (part 2)" on a later piece.
final RegExp _gameStamp = RegExp(
  r',\s*(?:mon|tue|wed|thu|fri|sat|sun)[a-z]*\.?\s+[a-z]{3,}\.?\s+\d{1,2}'
  r'\s+\d{1,2}:\d{2}(?:\s*[ap]\.?m\.?)?(?:\s*\(part\s+\d+\))?\s*$',
  caseSensitive: false,
);

/// A title as the guide writes it, with the dressing around the fixture
/// taken off: "Live: ", "2026: ", " - Week 3", " Highlights", and the
/// server's own date stamp on a recorded game (", Sat Dec 5 2:30 PM").
String cleanFixtureTitle(String s) {
  var t = s.trim().replaceFirst(_gameStamp, '');
  t = t.replaceFirst(RegExp(r'^\s*live\s*:\s*', caseSensitive: false), '');
  t = t.replaceFirst(RegExp(r'^\s*\d{4}\s*:\s*'), '');
  t = t.replaceFirst(
    RegExp(r'\s*[-:]\s*week\s+\d+\s*$', caseSensitive: false),
    '',
  );
  t = t.replaceAll(
    RegExp(
      r'\s*\((?:\d{1,2}[./]\d{1,2}[./]\d{2,4}|re-?air|replay)\)',
      caseSensitive: false,
    ),
    '',
  );
  t = t.replaceFirst(
    RegExp(
      r'\s+(?:game\s+)?(?:highlights|recap|replay|re-?air)\b.*$',
      caseSensitive: false,
    ),
    '',
  );
  return t.trim();
}

/// Whether [art] names exactly the two teams the server's own title for a
/// recorded game names, in the same order and the same way ("at" or "vs."):
/// each side of the title, folded ([teamNameKey]), is that side's label or
/// full name, never a part of it.
///
/// The server's title ([gameTitle]: `ProviderIds.MoonTvGame`, or the
/// episode's Name, "Drake at Lakeside State, Sat Dec 5 2:30 PM") is what its
/// own matchup card says. A picture the app drew from the week's team index
/// can disagree with it: the index's aliases are matched as words inside
/// free text ([TeamNameIndex.scan]), so "Utah Valley" holds "Utah", "North
/// Florida" and "Florida Gulf Coast" hold "Florida", "Western the home state"
/// holds "the home state" (review of 94e043bdf, 2026-12-07). Only a picture that
/// agrees may stand in for the server's card.
bool matchupAgreesWithGameTitle(TeamMatchupArt art, String? gameTitle) {
  if (gameTitle == null || art.sides.length != 2) return false;
  final m = _fixtureRx.firstMatch(cleanFixtureTitle(gameTitle));
  if (m == null) return false;
  bool same(String words, TeamArtSide side) {
    final key = teamNameKey(words);
    return key.isNotEmpty &&
        (key == teamNameKey(side.label) || key == teamNameKey(side.name));
  }

  final sep = m.group(2)!.toLowerCase();
  final neutral = !(sep == 'at' || sep == '@');
  return neutral == art.neutral &&
      same(m.group(1)!, art.sides[0]) &&
      same(m.group(3)!, art.sides[1]);
}

/// The fixture a title spells out: "Texas A&M at LSU", "Oregon @ USC",
/// "Bills vs. Lions", also after a league prefix ("College Football: Big Ten
/// Football: Oregon @ USC"). Both sides must be teams the index knows.
TeamFixture? fixtureFromTitle(
  String? title,
  TeamNameIndex index, {
  String? league,
}) {
  if (title == null || title.trim().isEmpty) return null;
  final cleaned = cleanFixtureTitle(title);
  final candidates = <String>{cleaned};
  final colon = cleaned.lastIndexOf(':');
  if (colon >= 0 && colon < cleaned.length - 1) {
    candidates.add(cleanFixtureTitle(cleaned.substring(colon + 1)));
  }
  for (final c in candidates) {
    final m = _fixtureRx.firstMatch(c);
    if (m == null) continue;
    final a = index.resolve(m.group(1)!, league: league);
    final b = index.resolve(m.group(3)!, league: league);
    if (a == null || b == null || identical(a, b)) continue;
    final sep = m.group(2)!.toLowerCase();
    return (first: a, second: b, neutral: !(sep == 'at' || sep == '@'));
  }
  return null;
}

/// The fixture a description spells out: "The Lakeside State Spartans host
/// the Nebraska Cornhuskers" (host first), "... visit ..." (visitor first),
/// "... between the Saints and the Lions" (as written).
TeamFixture? fixtureFromOverview(
  String? overview,
  TeamNameIndex index, {
  String? league,
}) {
  if (overview == null || overview.trim().isEmpty) return null;
  final found = index.scan(overview, league: league);
  final distinct = <(int, int, IndexedTeam)>[];
  for (final s in found) {
    if (distinct.every((d) => !identical(d.$3, s.$3))) distinct.add(s);
  }
  if (distinct.length < 2) return null;
  final first = distinct[0];
  final second = distinct[1];
  if (league == null &&
      teamLeagueGroup(first.$3.league) != teamLeagueGroup(second.$3.league)) {
    return null;
  }
  var gap = _fold(overview.substring(first.$2, second.$1));
  gap = gap.replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();
  gap = gap.replaceAll(RegExp(r'\bthe\b'), '').trim();
  gap = gap.replaceAll(RegExp(r'\s+'), ' ');
  if (gap.length > 40) return null;
  if (_homeFirst.hasMatch(gap)) {
    return (first: second.$3, second: first.$3, neutral: false);
  }
  if (_awayFirst.hasMatch(gap)) {
    return (first: first.$3, second: second.$3, neutral: false);
  }
  if (_meet.hasMatch(gap)) {
    return (first: first.$3, second: second.$3, neutral: true);
  }
  return null;
}

/// Which teams a card's picture shows, in order, before any colour is known.
typedef TeamMatchupPlan = ({List<String> names, bool neutral, String? league});

/// Works out who is playing whom for a followed team's game.
///
/// [opponent] and [isHome] are the server's own reading of the game (a team
/// tile's game carries both). When it named no opponent, the programme's own
/// words are read the way the server's recording art reads them: a fixture in
/// the episode title or the title, then one in the description. A fixture
/// that does not include the followed team is not this team's game and is
/// ignored, as the recording art ignores it.
///
/// "vs." is kept only when the programme's words say it of these two teams:
/// the server's tile always calls one side the host.
TeamMatchupPlan planTeamMatchup({
  required String team,
  required TeamNameIndex index,
  String? league,
  String opponent = '',
  bool isHome = false,
  String? title,
  String? episodeTitle,
  String? overview,
}) {
  final followed = index.resolve(team, league: league);
  final teamName = followed?.name ?? team.trim();
  final lg = league ?? followed?.league;
  final teamKey = teamNameKey(teamName);

  TeamFixture? fixture =
      fixtureFromTitle(episodeTitle, index, league: lg) ??
      fixtureFromTitle(title, index, league: lg) ??
      fixtureFromOverview(overview, index, league: lg);
  if (fixture != null &&
      teamNameKey(fixture.first.name) != teamKey &&
      teamNameKey(fixture.second.name) != teamKey) {
    fixture = null;
  }

  final opp = opponent.trim();
  if (opp.isNotEmpty) {
    final oppName = index.resolve(opp, league: lg)?.name ?? opp;
    final oppKey = teamNameKey(oppName);
    if (fixture != null) {
      final keys = {
        teamNameKey(fixture.first.name),
        teamNameKey(fixture.second.name),
      };
      if (keys.contains(teamKey) && keys.contains(oppKey)) {
        return (
          names: [fixture.first.name, fixture.second.name],
          neutral: fixture.neutral,
          league: lg,
        );
      }
    }
    return (
      names: isHome ? [oppName, teamName] : [teamName, oppName],
      neutral: false,
      league: lg,
    );
  }
  if (fixture != null) {
    return (
      names: [fixture.first.name, fixture.second.name],
      neutral: fixture.neutral,
      league: lg,
    );
  }
  return (names: [teamName], neutral: false, league: lg);
}

/// The picture for [plan], each side dressed in the look [looks] has for it
/// (null: the server knows nothing of that team).
TeamMatchupArt buildTeamMatchupArt(
  TeamMatchupPlan plan, {
  required TeamNameIndex index,
  required TeamLook? Function(String name) looks,
}) {
  final sides = <TeamArtSide>[
    for (final name in plan.names.take(2))
      () {
        final look = looks(name);
        final full = look?.name ?? name;
        return TeamArtSide(
          name: full,
          label: index.labelFor(full, league: plan.league ?? look?.league),
          argb: look?.argb,
          logoPath: look?.logoPath,
        );
      }(),
  ];
  return TeamMatchupArt(
    sides: sides,
    neutral: sides.length == 2 && plan.neutral,
    league: plan.league,
  );
}
