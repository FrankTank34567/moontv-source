import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/models/team_matchup_art.dart';
import '../../../../data/repositories/live_tv_record_repository.dart';
import '../../../../data/repositories/unified_search_repository.dart';
import '../../../../data/utils/sports_fixture.dart';
import '../../../../l10n/app_localizations.dart';
import 'live_program_info.dart';

/// The drawer's Watch for on a game: one button per team.
///
/// the owner, 2026-11-01 (round 11), on "NFL Football" / "Minnesota Vikings at
/// Riverside Lions": the bottom row's `Watch for "NFL Football"...` becomes
/// "Watch for Vikings" and "Watch for Lions". A game's title in this guide is
/// only the sport, so a rule on it would record every game of the league;
/// the two teams are the useful subjects, as the record sheet already says
/// (`buildRecordSheetOptions`, one `watchForTeam` row per team).
///
/// The teams come from the same reader the record sheet, the grid and the
/// sports row use ([readSportsFixture], matched against the server's own
/// team list), and the short name is the one the matchup band and the team
/// tiles say ([TeamNameIndex.labelFor]: "Lions" of "Riverside Lions", the
/// school of a college team). A programme that is not a game, or a game
/// whose two teams cannot both be read, gets none: the single button stays.
///
/// the owner, 2026-11-10: "it should also say what sport". Each button names the
/// team's sport after the name, "Watch for Lions football", "Watching
/// Highland basketball" ([teamSportOf], [chooseBlockEWords]).
@immutable
class WatchForTeam {
  const WatchForTeam({
    required this.team,
    required this.label,
    this.shortLabel,
    this.sport,
  });

  /// The server's team, the rule's subject (its canonical name, league and
  /// the recorder's category word go to the rule as the record sheet sends
  /// them).
  final UnifiedGuideTeam team;

  /// The short name the button says ("Lions").
  final String label;

  /// A shorter name the guide's own team data also uses for this team
  /// ("UNC" of "North Carolina"), said only when the row cannot fit
  /// [label] (the owner 2026-11-02, round 14: "Watch for Mississippi S..." was cut).
  /// Null when the guide has none that means this team alone.
  final String? shortLabel;

  /// The sport the team's league names ([teamSportOf]), said after the name:
  /// "Watch for Highland football". A school plays several sports and each is
  /// its own rule, so the sport is what says which one this button is (the owner
  /// 2026-11-10: "it should also say what sport"). Null when none can be
  /// read; the button then names the team alone.
  final TeamSport? sport;

  @override
  String toString() =>
      'WatchForTeam(${team.name}, "$label"'
      '${shortLabel == null ? '' : ', short "$shortLabel"'}'
      '${sport == null ? '' : ', $sport'})';
}

/// Whose competition a league is, when its name says: "Women's College
/// Basketball".
enum TeamSportSide { women, men }

/// The sport a team plays in one league, as its Watch for button says it.
@immutable
class TeamSport {
  const TeamSport(this.sport, {this.side});

  /// One of [teamSportNames]: "football", "field hockey".
  final String sport;

  /// Set only when the league's own name says so: a school's men's and
  /// women's basketball are two leagues in the guide and two rules.
  final TeamSportSide? side;

  @override
  bool operator ==(Object other) =>
      other is TeamSport && other.sport == sport && other.side == side;

  @override
  int get hashCode => Object.hash(sport, side);

  @override
  String toString() => 'TeamSport(${side == null ? '' : '${side!.name} '}$sport)';
}

/// The sports a league or a recorder's subject word can name: the server's
/// own list for a team rule's one sport (`WatchForRules.Sports`), word for
/// word. The sports named in more than one word are sports of their own
/// (review 2026-11-11, finding 10: "College Field Hockey" is not the hockey
/// a viewer means by the word, and the server now stores it as field
/// hockey too).
const List<String> teamSportNames = [
  'football',
  'basketball',
  'hockey',
  'baseball',
  'soccer',
  'softball',
  'volleyball',
  'lacrosse',
  'golf',
  'tennis',
  'rugby',
  'cricket',
  'wrestling',
  'field hockey',
  'water polo',
  'beach volleyball',
];

/// Other names a league or a category gives a sport in [teamSportNames]
/// (the server's `SportAliases`).
const Map<String, String> _teamSportAliases = {
  'ice hockey': 'hockey',
  'sand volleyball': 'beach volleyball',
  'fútbol': 'soccer',
  'futbol': 'soccer',
};

/// Every name above as its words, the longest first, so a longer name takes
/// its words before a shorter one inside it can ("field hockey" before
/// "hockey").
final List<(List<String>, String)> _sportNamesLongestFirst = [
  for (final s in teamSportNames) (s.split(' '), s),
  for (final a in _teamSportAliases.entries) (a.key.split(' '), a.value),
]..sort((a, b) => b.$1.length.compareTo(a.$1.length));

final RegExp _notALetter = RegExp(r'[^a-z\u00e0-\u00ff]+');

/// Every sport [text] names, read whole and never by its last word alone,
/// the way the server reads it (`WatchForRules.SportsNamedIn`): a longer
/// name wins over a shorter one inside it, the shorter one still counts
/// where the text names it apart ("Field Hockey and Ice Hockey" names
/// both), and a soccer word beats "football".
Set<String> _sportsNamedIn(String? text) {
  final words = (text ?? '')
      .toLowerCase()
      .split(_notALetter)
      .where((w) => w.isNotEmpty)
      .toList();
  final taken = List<bool>.filled(words.length, false);
  final found = <String>{};
  for (final (name, sport) in _sportNamesLongestFirst) {
    for (var i = 0; i + name.length <= words.length; i++) {
      var hit = true;
      for (var j = 0; j < name.length && hit; j++) {
        hit = !taken[i + j] && words[i + j] == name[j];
      }
      if (!hit) continue;
      for (var j = 0; j < name.length; j++) {
        taken[i + j] = true;
      }
      found.add(sport);
    }
  }
  if (found.contains('soccer')) found.remove('football');
  return found;
}

/// The one sport [text] names, or null when it names none or more than one.
String? _sportNamedIn(String? text) {
  final found = _sportsNamedIn(text);
  return found.length == 1 ? found.first : null;
}

/// The sport [team] plays, the one the server stores on the rule the
/// button makes (`WatchForRules.SportFor` of the category and the league
/// the record sheet sends): the recorder's subject word for the league
/// ("football"; "sports event" names none), else the league as the guide
/// writes it ("NFL Football", "College Basketball", "Women's College
/// Volleyball"). A league naming a longer sport that holds the subject
/// word is that sport ("hockey" with "College Field Hockey" is field
/// hockey). Null when neither names exactly one sport.
TeamSport? teamSportOf(UnifiedGuideTeam team) {
  final league = team.league.toLowerCase();
  final fromCategory = _sportNamedIn(team.category);
  final fromLeague = _sportNamedIn(team.league);
  final sport = fromCategory != null &&
          fromLeague != null &&
          fromCategory != fromLeague &&
          ' $fromLeague '.contains(' $fromCategory ')
      ? fromLeague
      : fromCategory ?? fromLeague;
  if (sport == null) return null;
  final words = league.split(_notALetter).toSet();
  final side = words.contains('women') || words.contains('womens')
      ? TeamSportSide.women
      : words.contains('men') || words.contains('mens')
      ? TeamSportSide.men
      : null;
  return TeamSport(sport, side: side);
}

/// [sport] in the viewer's words: "football", "women's basketball".
/// [withSide] false leaves the side off ("basketball"), the shorter form a
/// row too narrow for the whole of it says.
String teamSportWords(
  TeamSport sport,
  AppLocalizations l10n, {
  bool withSide = true,
}) {
  final name = l10n.liveControlTeamSport(sport.sport.replaceAll(' ', '_'));
  if (!withSide) return name;
  return switch (sport.side) {
    TeamSportSide.women => l10n.liveControlTeamSportWomens(name),
    TeamSportSide.men => l10n.liveControlTeamSportMens(name),
    null => name,
  };
}

/// One button of block E for [WatchForTeam], as the overlay draws it.
@immutable
class WatchForTeamButton {
  const WatchForTeamButton({
    required this.team,
    required this.onSelect,
    this.fullTeam,
    this.shortTeam,
    this.sport,
    this.shortSport,
    this.watching = false,
    this.onStop,
  });

  /// One button for [choice], its sport in the viewer's words.
  factory WatchForTeamButton.of(
    WatchForTeam choice, {
    required AppLocalizations l10n,
    required VoidCallback onSelect,
    bool watching = false,
    VoidCallback? onStop,
  }) {
    final sport = choice.sport;
    final full = choice.team.name.trim();
    return WatchForTeamButton(
      team: choice.label,
      fullTeam: full.isEmpty || full == choice.label ? null : full,
      shortTeam: choice.shortLabel,
      sport: sport == null ? null : teamSportWords(sport, l10n),
      shortSport: sport == null
          ? null
          : teamSportWords(sport, l10n, withSide: false),
      watching: watching,
      onSelect: onSelect,
      onStop: onStop,
    );
  }

  /// The short team name the button is labelled with.
  final String team;

  /// The team's whole name, the server's ("Riverside Lions"), said when the
  /// row holds it at full size (the owner 2026-11-10: "Watch for Riverside Lions
  /// football" where there is room); [team] then the guide's [shortTeam]
  /// when it does not. Null when it is no longer than [team].
  final String? fullTeam;

  /// [WatchForTeam.shortLabel]: what the button says when the row is too
  /// narrow for [team].
  final String? shortTeam;

  /// The team's sport as the button says it after the name, in the viewer's
  /// language ("football", "women's basketball": [teamSportWords]). Null:
  /// the button names the team alone.
  final String? sport;

  /// [sport] without whose competition it is ("basketball"), said when the
  /// row cannot hold [sport]. Null or the same words when there is no
  /// shorter form.
  final String? shortSport;

  /// True once the household watches for this team (its Team rule exists):
  /// the button says "Watching Lions" beside a filled star (the owner 2026-11-10;
  /// it was the search screens' check), and Select offers to stop (the owner
  /// 2026-11-02, round 14).
  final bool watching;

  /// Creates the rule ([watching] false).
  final VoidCallback onSelect;

  /// Removes the rule, after the overlay's own "Stop watching Lions?" step.
  /// Null when this profile may not change it: the watching state is still
  /// drawn, and Select says why instead ([onSelect] then explains).
  final VoidCallback? onStop;
}

/// The teams of [info], in the order its title names them ("Minnesota
/// Vikings at Riverside Lions": Vikings, then Lions), or none.
List<WatchForTeam> watchForTeamsFor(
  LiveProgramInfo info,
  List<UnifiedGuideTeam> guideTeams,
) {
  if (!info.isSports || guideTeams.isEmpty) return const [];
  final fixture = readSportsFixture(
    programName: info.name,
    episodeTitle: info.episodeTitle,
    overview: info.overview,
    isSports: true,
    teams: guideTeams,
  );
  if (fixture == null) return const [];
  final index = TeamNameIndex.fromGuide(guideTeams);
  final teams = <WatchForTeam>[];
  for (final team in fixture.teams) {
    if (team.name.trim().isEmpty) return const [];
    final label = index.labelFor(team.name, league: team.league).trim();
    final said = label.isEmpty ? team.name.trim() : label;
    teams.add(
      WatchForTeam(
        team: team,
        label: said,
        shortLabel: index.shortestNameFor(
          team.name,
          league: team.league,
          than: said,
        ),
        sport: teamSportOf(team),
      ),
    );
  }
  return teams.length == 2 ? teams : const [];
}

/// Creates the team rule for [choice] through [watchForTeam] (the record
/// repository's, the same call the record sheet's team row makes) and says
/// what happened: "Watching for Lions games" when it worked, the
/// repository's own sentence when it did not. [ruleId] is the rule the
/// server made, so the button can say "Watching" before the server's list
/// catches up.
Future<({bool ok, String message, String? ruleId})> watchForTeamNow(
  WatchForTeam choice, {
  required Future<RecordActionResult> Function({
    required String teamName,
    String? league,
    String? category,
  })
  watchForTeam,
  required AppLocalizations l10n,
}) async {
  final result = await watchForTeam(
    teamName: choice.team.name,
    league: choice.team.league,
    category: choice.team.category,
  );
  return (
    ok: result.ok,
    ruleId: result.ok ? result.seriesRuleId : null,
    message: result.ok ? _teamGames(choice, l10n, stopped: false) : result.message,
  );
}

/// "Watching for Lions football games" / "Stopped watching for Lions
/// football games": the line after a press, naming the sport the button
/// named (the team alone when no sport could be read).
String _teamGames(
  WatchForTeam choice,
  AppLocalizations l10n, {
  required bool stopped,
}) {
  final sport = choice.sport;
  if (sport == null) {
    return stopped
        ? l10n.liveControlStoppedWatchingForTeam(choice.label)
        : l10n.liveControlWatchingForTeam(choice.label);
  }
  final words = teamSportWords(sport, l10n);
  return stopped
      ? l10n.liveControlStoppedWatchingForTeamSport(choice.label, words)
      : l10n.liveControlWatchingForTeamSport(choice.label, words);
}

/// What the button says once a team's rule is gone: "Stopped watching for
/// Lions games", or the repository's own sentence when it could not.
Future<({bool ok, String message})> stopWatchingForTeamNow(
  WatchForTeam choice, {
  required String ruleId,
  required Future<bool> Function(String ruleId) deleteRule,
  required AppLocalizations l10n,
}) async {
  final ok = await deleteRule(ruleId);
  return (
    ok: ok,
    message: ok
        ? _teamGames(choice, l10n, stopped: true)
        : l10n.liveControlStopWatchingFailed,
  );
}

/// One standing rule the drawer's Watch for buttons stand for.
@immutable
class WatchForRule {
  const WatchForRule({
    required this.id,
    required this.sourceSystem,
    this.canChange = true,
  });

  final String id;
  final String sourceSystem;

  /// False when the server says this profile may not change it (a household
  /// rule under an age limit): the button still says "Watching", and does
  /// not offer to stop.
  final bool canChange;
}

/// Which of the drawer's Watch for subjects already have a rule: a team's
/// Team rule, a programme title's Watch for phrase.
///
/// Read from the household's rule list (`GET /UnifiedSearch/Rules`), plus
/// what this player itself just created or removed, because the server's
/// list is a snapshot that can trail a change (unified_search_repository
/// `rules()`).
///
/// A change made here stands until a list from the server takes it over:
/// one that agrees with it, at once; one that does not, only when it was
/// read [localWindow] or more after the change, by when the list is the
/// truth again. It is never dropped by the clock alone: the list in hand
/// may be from before the press, and believing that one again turned
/// "Watching Lions" back into "Watch for Lions" twenty minutes into a game
/// (found 2026-11-10; the list was read once per programme). A list asked
/// for after a rule was made or stopped somewhere else takes over at once
/// from what was done here before that ([noteChangedElsewhere]).
class WatchForRuleIndex {
  WatchForRuleIndex({DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;

  /// How long a create or remove made here outranks a list from the server
  /// that disagrees with it.
  static const Duration localWindow = Duration(minutes: 20);

  Map<String, WatchForRule> _server = const {};
  final Map<String, ({WatchForRule? rule, DateTime at})> _local = {};

  static String teamKey(String name, String? league) =>
      'team|${teamNameKey(name)}|${(league ?? '').trim().toLowerCase()}';
  static String phraseKey(String title) => 'phrase|${teamNameKey(title)}';

  /// When a rule was last made or stopped somewhere else (another screen of
  /// this app, while the player stays up behind it).
  DateTime? _changedElsewhereAt;

  /// A rule was made or stopped somewhere else just now. A list asked for
  /// after this is newer than anything this player did before it, so that
  /// list takes over from those at once, agreeing or not: Vikings followed
  /// here and stopped in the Recording Manager three minutes later said
  /// "Watching Vikings" for the rest of the twenty minutes (found
  /// 2026-11-10).
  void noteChangedElsewhere() => _changedElsewhereAt = _clock();

  /// The moment a read of the list is sent, for [replaceServerRules].
  DateTime readSent() => _clock();

  /// Takes the household's rules as the server listed them just now.
  /// [sentAt] is when that read was sent ([readSent]); without it the list
  /// is not known to be newer than a change made elsewhere.
  void replaceServerRules(
    Iterable<UnifiedRuleOrRequest> rules, {
    DateTime? sentAt,
  }) {
    final next = <String, WatchForRule>{};
    for (final r in rules) {
      if (r.sourceSystem.toLowerCase() == 'seerr' || r.id.isEmpty) continue;
      final kind = (r.kind ?? '').toLowerCase();
      final rule = WatchForRule(
        id: r.id,
        sourceSystem: r.sourceSystem,
        canChange: r.canChange,
      );
      if (kind == 'team') {
        next[teamKey(r.title, r.league)] = rule;
      } else if (kind == 'phrase') {
        next[phraseKey(r.title)] = rule;
      }
    }
    _server = next;
    final now = _clock();
    final elsewhere = _changedElsewhereAt;
    final afterElsewhere =
        elsewhere != null && sentAt != null && !sentAt.isBefore(elsewhere);
    _local.removeWhere((key, local) {
      final agrees = (next[key] == null) == (local.rule == null);
      final overtaken = afterElsewhere && !local.at.isAfter(elsewhere);
      return agrees || overtaken || now.difference(local.at) >= localWindow;
    });
  }

  WatchForRule? _lookup(String key) {
    final local = _local[key];
    return local != null ? local.rule : _server[key];
  }

  /// [team]'s rule. A rule stored without a league (an older server) stands
  /// for the team in every league; one with a league only for that league,
  /// because the server limits a team rule to the team's sport.
  WatchForRule? teamRule(UnifiedGuideTeam team) =>
      _lookup(teamKey(team.name, team.league)) ??
      _lookup(teamKey(team.name, null));

  /// The Watch for phrase on [title] ("Watch for "Quiet Harbor"").
  WatchForRule? phraseRule(String title) =>
      title.trim().isEmpty ? null : _lookup(phraseKey(title));

  void noteTeamCreated(UnifiedGuideTeam team, String id) =>
      _local[teamKey(team.name, team.league)] = (
        rule: WatchForRule(id: id, sourceSystem: sourceSystemForWatchRule(id)),
        at: _clock(),
      );

  void noteTeamRemoved(UnifiedGuideTeam team) {
    final at = _clock();
    _local[teamKey(team.name, team.league)] = (rule: null, at: at);
    _local[teamKey(team.name, null)] = (rule: null, at: at);
  }

  void notePhraseCreated(String title, String id) =>
      _local[phraseKey(title)] = (
        rule: WatchForRule(id: id, sourceSystem: sourceSystemForWatchRule(id)),
        at: _clock(),
      );

  void notePhraseRemoved(String title) =>
      _local[phraseKey(title)] = (rule: null, at: _clock());
}

/// The system that owns a rule this player just made, from its id's shape
/// (the repository's own reading: "wf-" ids are the Watch for engine's).
String sourceSystemForWatchRule(String id) =>
    UnifiedSearchRepository.sourceSystemForRuleId(id);

/// The widths block E's buttons are drawn at in [available]: each its own
/// [natural] width while they all fit; otherwise the widest are cut down to
/// one common width, so the short ones keep their words whole and only the
/// longest gives way (round 14: four equal shares cut "Watch for
/// Mississippi State" with a third of the row empty).
List<double> allotBlockEWidths(List<double> natural, double available) {
  if (natural.isEmpty) return const [];
  final total = natural.fold<double>(0, (a, w) => a + w);
  if (!available.isFinite || total <= available) return List.of(natural);
  if (available <= 0) return List.filled(natural.length, 0);
  final sorted = List.of(natural)..sort();
  var spent = 0.0;
  var cap = available / natural.length;
  for (var i = 0; i < sorted.length; i++) {
    final left = sorted.length - i;
    final even = (available - spent) / left;
    if (sorted[i] >= even) {
      cap = even;
      break;
    }
    spent += sorted[i];
  }
  return [for (final w in natural) w < cap ? w : cap];
}

/// One form of a block E button's words: with the team's name as the band
/// says it ([full]), and with the guide's shorter name for the team
/// ([short]; the same words when it has none).
@immutable
class BlockEWords {
  const BlockEWords(this.full, [String? short])
      : short = short ?? full,
        fullSizeOnly = false;

  /// A form said only while the row holds it comfortably at full size, and
  /// otherwise passed over for the next (never shrunk, never shortened): a
  /// team's whole name, "Watch for Riverside Lions football" (the owner 2026-11-10:
  /// the full name where there is room).
  const BlockEWords.atFullSizeOnly(this.full)
      : short = full,
        fullSizeOnly = true;

  final String full;
  final String short;

  /// See [BlockEWords.atFullSizeOnly].
  final bool fullSizeOnly;
}

/// A row is comfortable while its buttons' measured widths, and this much
/// over, fit: the television draws a button a little wider than it measures
/// (round 14), so the shorter name is taken a little early.
const double blockEComfort = 1.15;

/// The least a button's words are counted on to shrink to and still be
/// whole. The words themselves shrink to 80 percent before they are cut;
/// the 5 percent between is for what the television draws wider.
const double blockEWholeScale = 0.85;

/// What block E's buttons say in [room] (the owner 2026-11-10: the team buttons
/// say the sport).
///
/// Each button offers its words in forms, the most said first: a team
/// button "Watch for Highland Grizzlies women's basketball" (the whole name,
/// said only at full size: [BlockEWords.atFullSizeOnly]), "Watch for Highland
/// women's basketball", then "... basketball", then the team alone; any
/// other button its one label. The row says the
/// first form it holds whole: at full size with the names as the band says
/// them while it is comfortable ([blockEComfort]), otherwise with the
/// guide's shorter names, shrunk if it must be but never below
/// [blockEWholeScale]. So a sport is given up only when keeping it would
/// cut a name, and the last form is drawn as round 14 drew it (the shorter
/// names, the widest cut to a common width).
///
/// [widthOf] is a button's width with these words on it, of which [plate]
/// is not words (the gap, the plate, the icon).
List<String> chooseBlockEWords(
  List<List<BlockEWords>> buttons, {
  required double room,
  required double plate,
  required double Function(String words) widthOf,
}) {
  if (buttons.isEmpty) return const [];
  assert(buttons.every((b) => b.isNotEmpty));
  final forms = buttons.fold<int>(1, (n, b) => math.max(n, b.length));
  List<String> said(int form, {required bool short}) => [
    for (final b in buttons)
      () {
        final words = b[math.min(form, b.length - 1)];
        return short ? words.short : words.full;
      }(),
  ];
  bool comfortable(List<double> natural) =>
      natural.fold<double>(0, (a, w) => a + w) * blockEComfort <= room;
  bool whole(List<double> natural) {
    final widths = allotBlockEWidths(natural, room);
    for (var i = 0; i < natural.length; i++) {
      final words = natural[i] - plate;
      if (words <= 0 || widths[i] >= natural[i]) continue;
      if ((widths[i] - plate) / words < blockEWholeScale) return false;
    }
    return true;
  }

  var shortest = said(forms - 1, short: true);
  for (var form = 0; form < forms; form++) {
    final full = said(form, short: false);
    if (comfortable([for (final l in full) widthOf(l)])) return full;
    final fullSizeOnly = buttons.any(
      (b) => form < b.length && b[form].fullSizeOnly,
    );
    if (fullSizeOnly && form < forms - 1) continue;
    shortest = said(form, short: true);
    if (form == forms - 1) break;
    final natural = [for (final l in shortest) widthOf(l)];
    if (comfortable(natural) || whole(natural)) return shortest;
  }
  return shortest;
}
