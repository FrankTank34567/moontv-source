import 'package:server_core/server_core.dart';

import 'team_matchup_art.dart';

/// A game the guide lists for a team the household follows.
///
/// "Follows" means a standing rule of kind `Team` on the server (the unified
/// search plugin's `/UnifiedSearch/Rules`, `Kind: "Team"`), which is what a
/// viewer made when they asked for a team through the search. The game itself
/// is one row of that team's tile (`/UnifiedSearch/Search?q=<team>`, the
/// `Team` result's `Games`), which the server already limits to games that
/// are live or still to come on channels this server's guide carries.
class FollowedTeamGame {
  /// The team's name as the rule spells it: "Riverside Lions".
  final String team;

  /// "NFL Football", "College Football", when the tile said.
  final String? league;

  final UnifiedTeamGame game;

  /// The id of the Team rule this game was found for (the rule's own tile,
  /// [UnifiedSearchRepository.followedTeamTile]). Siri names the rule, not
  /// just its words, so "the Lions game" is this rule's game and never a
  /// followed team's game AGAINST the Lions (Siri revisit 2026-11-17, bug 1).
  /// Null only where a game was built without a rule (tests, older callers).
  final String? ruleId;

  /// Both clubs' colours and marks for the card's picture, when they were
  /// looked up (only for a game that has not ended). See
  /// `team_matchup_art.dart`.
  final TeamMatchupArt? art;

  const FollowedTeamGame({
    required this.team,
    required this.game,
    this.league,
    this.art,
    this.ruleId,
  });

  FollowedTeamGame withArt(TeamMatchupArt? art) => FollowedTeamGame(
      team: team, game: game, league: league, art: art, ruleId: ruleId);

  /// "Iowa Hawkeyes at Lakeside Wolverines": both sides in plain words, the
  /// visitor first, the way a game is said. When the guide named no opponent,
  /// the programme's own title with the team after it, so the card still says
  /// whose game it is.
  String get matchup {
    final opponent = game.opponent.trim();
    if (opponent.isEmpty) {
      final title = game.title.trim();
      return title.isEmpty ? team : '$title: $team';
    }
    return game.isHome ? '$opponent at $team' : '$team at $opponent';
  }
}
