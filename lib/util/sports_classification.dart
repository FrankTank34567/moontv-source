/// What the guide says about sport, in one place.
///
/// Two screens ask "is this sport?" and "is this an actual game?": Home's
/// Start Watching row (how early a programme may be offered, and which cards
/// hide their progress bar) and the Recordings tab (what goes in the Sports
/// row). Before 2026-09-26 only Home asked, and its answer lived in
/// `startWatchingIsSports`. It now lives here and Home reads it through that
/// same name, so the two screens cannot disagree about what sport is.
///
/// Everything below reads GUIDE FIELDS: the flag, the category, the genres,
/// and the programme's own name as the guide lists it ("College Football").
/// Nothing reads a team out of a title; which team a recording belongs to is
/// the household's own rule's business (see `sports_recordings.dart`).
library;

import '../data/models/recording_rule_options.dart';

/// Whether a raw item (programme, timer programme, recording) is a sporting
/// programme, read from the guide rather than from its title.
///
///  * `IsSports` -- what Jellyfin sets on a programme, a timer's
///    `ProgramInfo` and a recording.
///  * `Category` -- what the server plugin classifies a programme as
///    (`OnNowItem.category`), which is also what its team rules are built on.
///  * The EPG genres -- the carrier a recording keeps when it has lost the
///    flag. Measured on the household's server 2026-09-26: `IsSports=true`
///    returns 0 recordings, while "Weekly Game Recaps", "NFL Game Re-Airs"
///    and three of the five Lakeside State pieces carry the genre "Sport".
///    Antenna guide data says "sports event"; internet guide data "Sports".
bool isSportsFromGuideFields(Map<String, dynamic> raw) {
  if (raw['IsSports'] == true) return true;
  final category = raw['Category'];
  if (category is String && category.toLowerCase().contains('sport')) {
    return true;
  }
  for (final genre in guideGenres(raw)) {
    if (genre.toLowerCase().contains('sport')) return true;
  }
  return false;
}

/// The genres on a raw item, as strings, whatever shape they arrived in.
List<String> guideGenres(Map<String, dynamic> raw) {
  final value = raw['Genres'];
  if (value is! List) return const <String>[];
  return <String>[
    for (final g in value)
      if (g != null && g.toString().trim().isNotEmpty) g.toString().trim(),
  ];
}

/// Genres the guide uses for a sports programme that is NOT a game: studio
/// shows, talk, and "classic" re-runs. Copied from the server plugin's
/// `TeamIndex.NonEventGenres`, which is what decides what goes on a team's
/// tile, so a programme the server would never call a game is not called
/// one here either.
const Set<String> kNonEventSportGenres = <String>{
  'sports talk',
  'sports non-event',
  'classic sport event',
};

/// A leading "Live:" (or "New:"), and the DVR's spelling of it.
///
/// The DVR cannot put a colon in a file name, so a recording that lost its
/// guide data and was named from its file reads "Live  College Football"
/// (measured 2026-09-26: two of the five Lakeside State pieces). Two spaces
/// after the word is that colon.
final RegExp _livePrefix = RegExp(
  r'^(?:live|new)(?:\s*[:\-]\s*|\s{2,})',
  caseSensitive: false,
);

/// A programme name that ends in a team sport.
final RegExp _leagueName = RegExp(
  r'^(?:(.+?)\s+)?(Football|Basketball|Hockey|Baseball|Soccer|Volleyball|Softball|Lacrosse)$',
  caseSensitive: false,
);

/// Words that make a "... Football" name a studio show rather than a game.
final RegExp _leaguePrefixBlacklist = RegExp(
  r'\b(Classics?|Replay|Playback|Highlights?|Finals?|Scoreboard|Countdown|Kickoff|Today|Tonight|Podcast|Preview|Pregame|Postgame|Docs|Flashback|in 60|Week|Best of|Fantasy|Talk|Show|Night|Extra|Live)\b',
  caseSensitive: false,
);

const List<(String, String)> _leagueSpecials = <(String, String)>[
  ('Stanley Cup', 'NHL Hockey'),
  ('World Series', 'MLB Baseball'),
  ('NBA Finals', 'NBA Basketball'),
  ('Super Bowl', 'NFL Football'),
  ('Monday Night Football', 'NFL Football'),
  ('Sunday Night Football', 'NFL Football'),
  ('Thursday Night Football', 'NFL Football'),
];

/// The league a programme's NAME names ("College Football", "NFL Football"),
/// or null when the name is not a league programme at all.
///
/// A line-for-line port of the server plugin's `TeamIndex.LeagueOf`, which is
/// the test the server applies before it will call a programme a team's game.
/// Studio shows fall out because they do not end in a sport or carry a word
/// that marks them as talk: "Weekly Game Recaps", "NFL Game Re-Airs",
/// "B1G Football in 60", "SEC Football Final", "College Football Scoreboard"
/// all answer null; "Live: College Football" answers "College Football".
String? leagueOfProgrammeName(String? name) {
  if (name == null) return null;
  var t = name.trim();
  if (t.isEmpty) return null;
  final live = _livePrefix.firstMatch(t);
  if (live != null) t = t.substring(live.end).trim();
  final lower = t.toLowerCase();
  for (final (needle, league) in _leagueSpecials) {
    if (lower.contains(needle.toLowerCase())) return league;
  }
  final m = _leagueName.firstMatch(t);
  if (m == null) return null;
  final prefix = (m.group(1) ?? '').trim();
  if (prefix.isNotEmpty && _leaguePrefixBlacklist.hasMatch(prefix)) {
    return null;
  }
  return prefix.isEmpty ? m.group(2)! : '$prefix ${m.group(2)!}';
}

/// The name the GUIDE lists a raw item under: the show for an episode, the
/// programme's own name otherwise. A recorded episode's `Name` is the
/// episode's title ("2026: Lions vs. Bills Highlights - Week 2") and its
/// `SeriesName` is what the guide called the programme ("Weekly Game
/// Recaps"), which is the name the league test is about.
String? guideProgrammeName(Map<String, dynamic> raw) {
  final series = raw['SeriesName'];
  if (series is String && series.trim().isNotEmpty) return series.trim();
  final name = raw['Name'];
  return name is String && name.trim().isNotEmpty ? name.trim() : null;
}

/// Whether a raw item is an actual GAME: a league programme by its guide name
/// with no genre that marks it as a studio show.
///
/// the owner, 2026-09-26: *"weekly game recaps doesnt qualify as a game
/// recording"*. Only an actual game counts for a team's card: not recaps,
/// highlights, pre- or post-game shows or magazine shows. This is the same
/// line the server draws for a team's tile (`TeamIndex.Build`: `LeagueOf`
/// non-null, sport flagged, no non-event genre), so a card and a tile agree.
///
/// Sport itself is NOT checked here, because a piece of a game that lost its
/// guide data carries no sport flag of its own; callers decide sport first
/// (see `sports_recordings.dart`) and then ask this.
bool isGameByGuideName(Map<String, dynamic> raw) {
  if (leagueOfProgrammeName(guideProgrammeName(raw)) == null) return false;
  for (final genre in guideGenres(raw)) {
    if (kNonEventSportGenres.contains(genre.toLowerCase())) return false;
  }
  return true;
}

/// The sport a guide programme is, for the guide's Sports filter: the owner,
/// 2026-11-14, "The guide filter needs a expand on the sports category that
/// lets you select type of sport or all, for example, I'd like to filter the
/// guide for football today."
///
/// In the order the filter lists them: the household's sports first, then
/// the rest, then [other] for an event this list has no name for (poker is
/// here because the guide carries hours of it; padel and climbing are not).
/// Only the ones actually on in the guide are ever offered.
enum GuideSport {
  football,
  basketball,
  baseball,
  hockey,
  soccer,
  golf,
  tennis,
  racing,
  combat,
  wrestling,
  volleyball,
  softball,
  lacrosse,
  rugby,
  cricket,
  poker,
  rodeo,
  outdoors,
  other,
}

/// The words a sport is recognised by, in a genre or in the programme's
/// name, whole words and any case ([containsPhraseWord], the recording
/// rules' own matcher).
///
/// Football to combat are the recording rules' own lists
/// ([SportFilterInfo.keywords]: "Only when it's Football" and this filter
/// mean the same words) plus the league names the guide writes in titles,
/// measured on both houses' guides 2026-11-14 ("Live: 2027 Africa Cup of
/// Nations Qualifiers", "ATP Challenger", "NHRA Winternationals", "FIBA 3x3
/// World Tour", "Bellator MMA"). Wrestling is its own entry here. In this
/// guide "Football" is American football; a soccer word beats it.
final Map<GuideSport, Set<String>> kGuideSportWords = <GuideSport, Set<String>>{
  GuideSport.football: {
    ...SportFilter.football.keywords,
    'cfl',
    'xfl',
    'ufl',
    'redzone',
    'super bowl',
  },
  GuideSport.basketball: {
    ...SportFilter.basketball.keywords,
    'fiba',
    'big3',
    '3x3',
    'g league',
    'march madness',
  },
  GuideSport.baseball: {...SportFilter.baseball.keywords},
  GuideSport.hockey: {
    ...SportFilter.hockey.keywords,
    'iihf',
    'ahl',
    'stanley cup',
  },
  GuideSport.soccer: {
    ...SportFilter.soccer.keywords,
    'fútbol',
    'fifa',
    'uefa',
    'ucl',
    'concacaf',
    'conmebol',
    'nwsl',
    'usl',
    'efl',
    'fa cup',
    'cup of nations',
    'liga mx',
    'la liga',
    'laliga',
    'bundesliga',
    'serie a',
    'ligue 1',
    'eredivisie',
    'copa',
    'golazo',
  },
  GuideSport.golf: {
    ...SportFilter.golf.keywords,
    'liv golf',
    'korn ferry',
    'ryder cup',
    'presidents cup',
    'fedexcup',
  },
  GuideSport.tennis: {
    ...SportFilter.tennis.keywords,
    'wimbledon',
    'roland garros',
    'davis cup',
  },
  GuideSport.racing: {
    ...SportFilter.racing.keywords,
    'f1',
    'motogp',
    'nhra',
    'imsa',
    'supercross',
    'motocross',
    'arenacross',
    'monster jam',
    'daytona 500',
    'indy 500',
  },
  GuideSport.combat: {
    ...SportFilter.combat.keywords.difference(const {'wrestling'}),
    'bellator',
    'pfl',
    'bkfc',
    'bkb',
    'bare knuckle',
    'kickboxing',
    'muay thai',
    'full fight',
    'full fights',
  },
  GuideSport.wrestling: {'wrestling', 'wwe', 'aew', 'tna'},
  GuideSport.volleyball: {'volleyball', 'avp'},
  GuideSport.softball: {'softball'},
  GuideSport.lacrosse: {'lacrosse', 'pll'},
  GuideSport.rugby: {'rugby'},
  GuideSport.cricket: {'cricket'},
  GuideSport.poker: {'poker'},
  GuideSport.rodeo: {'rodeo', 'pbr', 'bull riding'},
  GuideSport.outdoors: {'fishing', 'hunting', 'angling', 'outdoors'},
};

/// Genres that name a sport only as a genre, never as a word in a title:
/// "Cards" is poker in the guide's genres, but "Full Fight Cards" is MMA.
const Map<String, GuideSport> _guideSportGenreOnly = <String, GuideSport>{
  'cards': GuideSport.poker,
  'card games': GuideSport.poker,
};

/// Genres that make a sports programme a show ABOUT sport rather than one:
/// talk, magazines, news, documentaries, reality and comedy. Such a
/// programme is in "All sports" and under no one sport. Starts from
/// [kNonEventSportGenres] without "classic sport event": a team's tile wants
/// today's game, but a classic game is still the sport it is.
const Set<String> kGuideShowAboutSportGenres = <String>{
  'sports talk',
  'sports non-event',
  'talk',
  'talk show',
  'news',
  'newsmagazine',
  'magazine',
  'documentary',
  'reality',
  'comedy',
  'anthology',
  'special',
  'specials',
  'automotive',
  'shopping',
  'paid programming',
};

/// Words in a name that make it a studio show: the server's own list for a
/// team's tile (`_leaguePrefixBlacklist` above) less the ones that still
/// name a game ("Replay", "Playback", "in 60", "Night", "Live", "Classics":
/// a replay or a condensed game is still the sport), plus the talk words
/// the guide uses around games.
final RegExp _guideShowAboutSportName = RegExp(
  r'\b(Highlights?|Recaps?|Scoreboard|Countdown|Kickoff|Podcast|Preview|'
  r'Pre-?game|Post-?game|Pre-?fight|Post-?fight|Fantasy|Talk|Magazine|'
  r'Today|Tonight|Inside)\b|\bFinal\s*$',
  caseSensitive: false,
);

/// The sport of a guide programme, for the guide's Sports filter, or null
/// when it is a sports programme but not a sport being played: talk,
/// magazines, pre- and post-game shows, highlights. A null programme is
/// still under "All sports"; it is under no one sport.
///
/// Read once per programme when the guide loads it (the view model stores
/// it), never per frame. Callers ask only about programmes the guide
/// already calls sport (`IsSports`); [GuideSport.other] is a sport with no
/// name on the list ("2026 World Climbing Series").
///
/// The genres decide first, any case ("Football" and "football" both
/// appear); the name second, for the many games tagged only "Sports" whose
/// sport is in the title ("Live: NHL Hockey", "PGA Tour Golf", "ATP
/// Challenger"). Nothing here knows a channel or a station, so the same
/// answer comes from antenna, Pluto and IPTV guides at either house.
GuideSport? guideSportOf({
  required String name,
  Iterable<String> genres = const <String>[],
}) {
  final lowerGenres = <String>[
    for (final g in genres)
      if (g.trim().isNotEmpty) g.trim().toLowerCase(),
  ];
  for (final g in lowerGenres) {
    if (kGuideShowAboutSportGenres.contains(g)) return null;
  }
  if (_guideShowAboutSportName.hasMatch(name)) return null;

  final fromGenres = <GuideSport>{};
  for (final g in lowerGenres) {
    final only = _guideSportGenreOnly[g];
    if (only != null) fromGenres.add(only);
    fromGenres.addAll(_guideSportsNamedIn(g));
  }
  final fromName = _guideSportsNamedIn(name.toLowerCase());
  if (fromGenres.contains(GuideSport.soccer) ||
      fromName.contains(GuideSport.soccer)) {
    fromGenres.remove(GuideSport.football);
    fromName.remove(GuideSport.football);
  }
  final pick = fromGenres.isNotEmpty ? fromGenres : fromName;
  if (pick.isEmpty) return GuideSport.other;
  // The list's own order settles a name that holds two.
  for (final sport in GuideSport.values) {
    if (pick.contains(sport)) return sport;
  }
  return GuideSport.other;
}

Set<GuideSport> _guideSportsNamedIn(String lower) {
  // "Field hockey" is not the hockey a viewer means by the word.
  final text = lower.replaceAll('field hockey', ' ');
  return <GuideSport>{
    for (final entry in kGuideSportWords.entries)
      if (entry.value.any((w) => containsPhraseWord(text, w))) entry.key,
  };
}
