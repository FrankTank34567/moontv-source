import 'package:server_core/server_core.dart';

import '../../../../data/repositories/live_tv_record_repository.dart';
import '../../../../data/utils/recording_coverage.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/current_app_localizations.dart';
import '../../../widgets/live_tv/recording_action_words.dart';
import 'live_program_info.dart';
import 'watch_for_teams.dart';

/// The rows of the record sheet and their two "undo" variants (spec §5.2
/// table, §5.4).
enum RecordSheetRow {
  recordThisShowing,
  dontRecordThisShowing,
  recordEveryEpisode,
  stopEveryEpisode,
  manageWatchFor,
  watchForAnywhere,

  /// One of the two teams playing in the game on screen. Two rows share this
  /// value, one per team; [RecordSheetOption.teamName] says which.
  watchForTeam,

  /// Closes the sheet and changes nothing. The row directly under a
  /// destructive one that holds focus, so an accidental press has somewhere
  /// obvious to go.
  leaveItRecording,

  /// Extends the showing that is recording now, for a programme running long.
  keepRecordingIfLong,

  /// The one door into the one options screen. Last on every sheet.
  moreOptions,
}

class RecordSheetOption {
  final RecordSheetRow row;
  final String label;
  final String subLabel;
  final bool isDestructive;

  /// The team this row is about, on a [RecordSheetRow.watchForTeam] row and
  /// nowhere else. It is the name a standing rule is created with.
  final String? teamName;

  /// The team's league, and the recorder's subject word for it. Both go back
  /// with the rule so it is filed exactly the way the team tile files one: the
  /// league is what tells two teams that share a nickname apart.
  final String? teamLeague;
  final String? teamCategory;

  /// The team's sport, read from its league the way the drawer's team
  /// buttons read it ([teamSportOf]), on a [RecordSheetRow.watchForTeam] row
  /// whose league names exactly one. [label] says it, and so does the line
  /// after a press ([recordSheetResultMessage]). Null: neither does.
  final TeamSport? teamSport;

  const RecordSheetOption({
    required this.row,
    required this.label,
    required this.subLabel,
    this.isDestructive = false,
    this.teamName,
    this.teamLeague,
    this.teamCategory,
    this.teamSport,
  });

  /// The rows that create standing rules; they are the ones locked for 3 s
  /// after a success and while a request is in flight (spec §5.4 double-press
  /// guard).
  bool get createsStandingRule =>
      row == RecordSheetRow.recordEveryEpisode ||
      row == RecordSheetRow.watchForAnywhere ||
      row == RecordSheetRow.watchForTeam;

  /// Rows that only move the viewer somewhere, or deliberately do nothing.
  /// They send no request, so they are never locked and never reported on.
  bool get isNavigationOnly =>
      row == RecordSheetRow.moreOptions ||
      row == RecordSheetRow.manageWatchFor ||
      row == RecordSheetRow.leaveItRecording;
}

/// "Tonight 7:30–8:30" / "Today 11:00–12:00" / "Tue 7:30–8:30" for row 1's
/// sub-line. Evening starts at 17:00 local. [l10n] defaults to the app's
/// language ([currentAppLocalizations]): the sheet is built without a
/// context.
String describeShowing(
  LiveProgramInfo program,
  DateTime nowLocal,
  String Function(DateTime) formatTime, [
  AppLocalizations? l10n,
]) {
  final words = l10n ?? currentAppLocalizations();
  final start = program.startLocal;
  final sameDay = start.year == nowLocal.year &&
      start.month == nowLocal.month &&
      start.day == nowLocal.day;
  final String day;
  if (sameDay) {
    day = start.hour >= 17 ? words.recordSheetTonight : words.entityCardToday;
  } else {
    day = words.recordSheetWeekdayShort('${start.weekday}');
  }
  return '$day ${formatTime(start)}–${formatTime(program.endLocal)}';
}

/// Builds the sheet rows for a program. Order is fixed: one-time first (the
/// likeliest accidental press is the cheapest mistake), then the standing
/// rules one press further (spec §5.2 rationale).
///
/// [canStopSeries] false = another live series timer shares this title, so a
/// delete would cascade (HANDOFF 1i); the row becomes "Manage in Recording
/// Manager" instead of "Stop".
/// [standingRulesAvailable] false = the plugin is not installed on this
/// server; the standing-rule rows are then omitted (the every-episode row
/// still works via Jellyfin's own series timer).
///
/// [teams] are the two teams playing, when the programme is a sporting event
/// and both could be read from the listing (see `readSportsFixture`). A game
/// gets a rule per team instead of a rule on its title, because the title of
/// a game in this guide is the sport: "NFL Football" on all eleven of this
/// Sunday's games. A rule on that would record every one of them for ever,
/// which is never what the press meant. When the teams could not be read the
/// list is empty and the sheet is exactly what it always was.
///
/// [canChangeShowing] and [canChangeSeries] are what the server lets the
/// signed-in profile do to the recording and the every-episode rule already
/// on this programme (see `record_sheet_rights.dart`): a profile with an age
/// limit may add recordings but change only its own (the owner, 2026-10-04). False
/// leaves out the rows that would change it ("Stop recording", "Keep
/// recording if it runs long", "Stop recording every episode", the manager
/// row) and the options door, whose edits land on that same rule; the rows
/// that add something stay.
List<RecordSheetOption> buildRecordSheetOptions(
  LiveProgramInfo program, {
  required DateTime nowLocal,
  required String Function(DateTime) formatTime,
  bool canStopSeries = true,
  bool standingRulesAvailable = true,
  List<UnifiedGuideTeam> teams = const [],
  bool canChangeShowing = true,
  bool canChangeSeries = true,
  AppLocalizations? l10n,
}) {
  final words = l10n ?? currentAppLocalizations();
  final options = <RecordSheetOption>[];
  final showing = describeShowing(program, nowLocal, formatTime, words);
  final fixture = standingRulesAvailable && teams.length == 2 ? teams : null;

  // The order is the owner's contextual table, 2026-09-13, approved as written. One
  // obvious action first and holding focus, then depth under it, then the way
  // out to the one options screen. What differs by context is which action is
  // obvious, not the shape.
  if (program.hasTimer && !canChangeShowing) {
    // Recording now, and the household's: nothing here may change it, and
    // "Record this showing" would only make a second booking of the same
    // showing. The bar already says it is recording.
  } else if (program.hasTimer) {
    // Recording now. The destructive row leads because it is what the press
    // was almost certainly for, and the row under it is the way back out of a
    // press that was not.
    options.add(RecordSheetOption(
      row: RecordSheetRow.dontRecordThisShowing,
      label: stopRecordingLabel,
      subLabel: words.recordSheetShowingThisChannel(showing),
      isDestructive: true,
    ));
    options.add(RecordSheetOption(
      row: RecordSheetRow.leaveItRecording,
      label: leaveItRecordingLabel,
      subLabel: words.recordSheetNothingChanges,
    ));
    options.add(RecordSheetOption(
      row: RecordSheetRow.keepRecordingIfLong,
      label: keepRecordingIfLongLabel,
      // The number is the one the row really writes: fifteen extra minutes of
      // end padding. Naming it means the viewer knows what they got.
      subLabel: words.recordSheetFifteenMinutesMore,
    ));
  } else if (!program.hasEndedAt(nowLocal)) {
    options.add(RecordSheetOption(
      row: RecordSheetRow.recordThisShowing,
      // On a game, "this showing" is the game.
      label: fixture == null ? recordThisShowingLabel : recordThisGameLabel,
      subLabel: words.recordSheetShowingThisChannel(showing),
    ));
  }

  // Under the one-time action: the standing rules, broadest first. A game gets
  // a rule per team instead of a rule on its title, because the title of a
  // game in this guide is the sport -- "NFL Football" on all eleven of this
  // Sunday's games -- and a rule on that would record every one of them for
  // ever, which is never what the press meant.
  if (fixture != null) {
    for (final team in fixture) {
      // The sport, as the drawer's team button says it (the owner 2026-11-10):
      // "Watch for every Riverside Lions football game", in the sheet's own
      // words.
      final sport = teamSportOf(team);
      options.add(RecordSheetOption(
        row: RecordSheetRow.watchForTeam,
        label: watchForTeamLabel(
          team.name,
          sport: sport == null ? null : teamSportWords(sport, words),
        ),
        subLabel: watchForDefaultCoverage,
        teamName: team.name,
        teamLeague: team.league,
        teamCategory: team.category,
        teamSport: sport,
      ));
    }
  } else if (standingRulesAvailable && program.name.trim().isNotEmpty) {
    options.add(RecordSheetOption(
      row: RecordSheetRow.watchForAnywhere,
      label: watchForEveryTimeLabel(program.name),
      // Not "any antenna channel" any more. The same rule, written today,
      // reaches an internet channel when no aerial one carries it.
      subLabel: watchForDefaultCoverage,
    ));
  }

  // Then the narrower standing rule, which follows the programme itself. It is
  // second because it reaches less than the row above: the broader answer is
  // the one more households mean, and the one TIVO 3b argues for.
  if (program.hasSeriesTimer && !canChangeSeries) {
    // Every episode is already being recorded, by the household's rule.
  } else if (program.hasSeriesTimer) {
    if (canStopSeries) {
      options.add(RecordSheetOption(
        row: RecordSheetRow.stopEveryEpisode,
        label: words.recordSheetStopEveryEpisode,
        subLabel: words.recordSheetKeepsRecorded,
        isDestructive: true,
      ));
    } else {
      options.add(RecordSheetOption(
        row: RecordSheetRow.manageWatchFor,
        label: manageInRecordingManagerLabel,
        subLabel: words.recordSheetSameName,
      ));
    }
  } else if (fixture == null) {
    options.add(RecordSheetOption(
      row: RecordSheetRow.recordEveryEpisode,
      label: recordEveryEpisodeLabel,
      subLabel: words.recordSheetWhereverBest,
    ));
  }

  // Last on every context, and the only door into the one options screen
  // (the owner, 2026-09-13). It replaced "Manage recordings", which went to the list
  // of everything rather than to this programme; that list is still reachable,
  // one press further on, from the bottom of the screen this row opens.
  //
  // Skipped when the duplicate-title branch above already sent the viewer to
  // the manager, so the sheet never shows two ways out at once.
  final householdSeries = program.hasSeriesTimer && !canChangeSeries;
  if (!householdSeries &&
      !options.any((o) => o.row == RecordSheetRow.manageWatchFor)) {
    options.add(RecordSheetOption(
      row: RecordSheetRow.moreOptions,
      label: moreOptionsLabel,
      subLabel: moreOptionsSubLabel,
    ));
  }

  return options;
}

/// The programme title with the feed's own "Live: " / "New: " prefix taken
/// off, for the sheet's heading. The prefix is a property of which copy of the
/// listing this is, not of the programme, and it reads as noise on a heading
/// that already sits over a picture that is plainly live.
String recordSheetHeading(String programName) {
  var name = programName.trim();
  for (final prefix in const ['Live: ', 'New: ']) {
    if (name.toLowerCase().startsWith(prefix.toLowerCase())) {
      name = name.substring(prefix.length).trim();
    }
  }
  return name.isEmpty ? programName.trim() : name;
}


/// The line shown after a row of the sheet is pressed, for [result].
///
/// The server's own sentence, verbatim (spec §5.3), except on a team row
/// that says a sport and worked: that line names the sport the row named,
/// in the drawer's own words, "Watching for Riverside Lions football games"
/// (the owner 2026-11-10), as the drawer's own team buttons do after a press. The
/// sport is what says which of a school's rules this was, and the server's
/// sentence is not known to say it.
String recordSheetResultMessage(
  RecordSheetOption option,
  RecordActionResult result,
  AppLocalizations l10n,
) {
  final sport = option.teamSport;
  final team = option.teamName?.trim() ?? '';
  if (!result.ok ||
      option.row != RecordSheetRow.watchForTeam ||
      sport == null ||
      team.isEmpty) {
    return result.message;
  }
  return l10n.liveControlWatchingForTeamSport(
    team,
    teamSportWords(sport, l10n),
  );
}
