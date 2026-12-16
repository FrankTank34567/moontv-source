import 'package:server_core/server_core.dart';

/// The two teams playing in one live sporting event, read out of the listing.
class SportsFixture {
  /// The teams in the order the listing names them. Always exactly two.
  final UnifiedGuideTeam home;
  final UnifiedGuideTeam away;

  /// The league the listing's own title said this is, as the server writes it.
  final String league;

  const SportsFixture({
    required this.home,
    required this.away,
    required this.league,
  });

  List<UnifiedGuideTeam> get teams => [home, away];
}

/// Reads the two teams out of a live sporting event's listing.
///
/// WHY THIS EXISTS
/// ---------------
/// A sporting event's title is the sport, not the game: this household's guide
/// calls every one of this Sunday's eleven games "NFL Football" or "Live: NFL
/// Football". A standing rule built on that title would record every NFL game
/// ever broadcast, which is not what anyone pressing Record on a game wants.
/// The two team names are the only useful subject, so they have to be read
/// from somewhere.
///
/// WHERE THE TEAMS ACTUALLY ARE (measured on this household's guide,
/// 2026-09-13, over all 1230 listings flagged as sport)
/// ------------------------------------------------------------------------
///   * There is no structured team field anywhere in the listing. None.
///   * 375 of the 1230 carry the fixture in the episode title
///     ("Buffalo Bills at Houston Texans"). Those are the over-the-air copies.
///   * The internet copies of the very same game have an empty episode title
///     and name the teams only in the description, in prose, and often by
///     nickname alone: "The Jaguars host the Browns in Week 1 NFL action."
/// So neither source alone is enough, and no amount of sentence parsing makes
/// a bare "the Browns" into a team by itself.
///
/// WHY IT TAKES THE TEAM LIST FROM THE SERVER
/// ------------------------------------------
/// The server already derives, from this same guide, every team named in it
/// with every name the guide uses for it. That list is the household's one
/// vocabulary for teams: it is what the team tile in search is drawn from and
/// what a standing rule is keyed on. Matching against it rather than inventing
/// a second parser is what keeps the record sheet and the team tile agreeing
/// on which team is which.
///
/// WHAT IT REFUSES TO GUESS
/// ------------------------
/// Only a listing whose own title IS a league gets read at all. That is what
/// keeps "Bellator 298: Storley vs. Ward", "Football Night in America" and
/// "The Season: Ole Miss Football" from being read as fixtures. When fewer
/// than two teams come out, the answer is null and the caller offers nothing
/// about teams, which is the honest outcome for the listing that says only
/// "From Yankee Stadium in the Bronx, N.Y."
SportsFixture? readSportsFixture({
  required String programName,
  String? episodeTitle,
  String? overview,
  required bool isSports,
  required Iterable<UnifiedGuideTeam> teams,
}) {
  if (!isSports || teams.isEmpty) return null;

  final league = _leagueOf(programName, teams);
  if (league == null) return null;

  final inLeague = teams
      .where((t) => _sameLeague(t.league, league))
      .toList(growable: false);
  if (inLeague.length < 2) return null;

  // The episode title is the fixture itself when the feed supplies one, so it
  // is read first and on its own; the description is the fallback for the
  // copies that leave it empty.
  for (final haystack in [episodeTitle, overview]) {
    final text = haystack?.trim() ?? '';
    if (text.isEmpty) continue;
    final found = _firstTwoTeams(text, inLeague);
    if (found != null) {
      return SportsFixture(home: found.$1, away: found.$2, league: league);
    }
  }
  return null;
}

/// The listing's league, or null when its title is not simply a league.
///
/// The comparison is against the leagues the server's own team list uses, so
/// there is no second table of league names here either. "Live: " and "New: "
/// are stripped because the internet feeds prefix them; nothing else is.
String? _leagueOf(String programName, Iterable<UnifiedGuideTeam> teams) {
  var name = programName.trim();
  for (final prefix in const ['Live: ', 'New: ']) {
    if (name.toLowerCase().startsWith(prefix.toLowerCase())) {
      name = name.substring(prefix.length).trim();
    }
  }
  if (name.isEmpty) return null;
  for (final team in teams) {
    if (_sameLeague(team.league, name)) return team.league;
  }
  return null;
}

bool _sameLeague(String a, String b) => a.toLowerCase() == b.toLowerCase();

/// The first two different teams named in [text], in the order they appear.
///
/// Every alias of every candidate is matched on word boundaries, and where two
/// aliases cover the same words the longer one wins: that is what stops
/// "Western Kentucky at Georgia" from being read as Kentucky, and what picks
/// Villanova out of "the Villanova Wildcats" when three other Wildcats are in
/// the same league. An alias that two teams in the league share and that
/// nothing longer resolves is dropped rather than guessed at.
(UnifiedGuideTeam, UnifiedGuideTeam)? _firstTwoTeams(
  String text,
  List<UnifiedGuideTeam> candidates,
) {
  final lower = text.toLowerCase();
  final matches = <_AliasMatch>[];
  for (final team in candidates) {
    for (final alias in team.aliases) {
      final needle = alias.trim().toLowerCase();
      if (needle.isEmpty) continue;
      var from = 0;
      while (true) {
        final at = lower.indexOf(needle, from);
        if (at < 0) break;
        from = at + 1;
        final end = at + needle.length;
        if (_isWordChar(_charAt(lower, at - 1))) continue;
        if (_isWordChar(_charAt(lower, end))) continue;
        matches.add(_AliasMatch(start: at, end: end, team: team));
      }
    }
  }
  if (matches.isEmpty) return null;

  // Longest first, then earliest, so the winner of an overlap is settled
  // before anything shorter is considered.
  matches.sort((a, b) {
    final byLength = (b.end - b.start).compareTo(a.end - a.start);
    if (byLength != 0) return byLength;
    return a.start.compareTo(b.start);
  });

  final taken = <_AliasMatch>[];
  for (final match in matches) {
    if (taken.any((t) => match.start < t.end && t.start < match.end)) continue;
    // The same words naming two different teams is not a fact about this game.
    final rivals = matches.where(
      (m) =>
          m.start == match.start &&
          m.end == match.end &&
          m.team.name != match.team.name,
    );
    if (rivals.isNotEmpty) continue;
    taken.add(match);
  }
  taken.sort((a, b) => a.start.compareTo(b.start));

  final ordered = <UnifiedGuideTeam>[];
  for (final match in taken) {
    if (ordered.any((t) => t.name == match.team.name)) continue;
    ordered.add(match.team);
    if (ordered.length == 2) return (ordered[0], ordered[1]);
  }
  return null;
}

String _charAt(String s, int index) =>
    index < 0 || index >= s.length ? '' : s[index];

/// Letters and digits only. An ampersand, a hyphen and a full stop all end a
/// word here, which is what lets "Florida A&M" and "Miami (Fla.)" match.
bool _isWordChar(String c) {
  if (c.isEmpty) return false;
  final code = c.codeUnitAt(0);
  final isDigit = code >= 0x30 && code <= 0x39;
  final isLower = code >= 0x61 && code <= 0x7A;
  final isUpper = code >= 0x41 && code <= 0x5A;
  return isDigit || isLower || isUpper;
}

class _AliasMatch {
  final int start;
  final int end;
  final UnifiedGuideTeam team;

  const _AliasMatch({
    required this.start,
    required this.end,
    required this.team,
  });
}
