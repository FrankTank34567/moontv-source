import 'package:server_core/server_core.dart';

import '../../../data/utils/recording_coverage.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../screens/livetv/overlay/watch_for_teams.dart';
import 'recording_action_words.dart';

/// The canonical rows of the program action list (spec §8), in their fixed
/// order. The client owns this order; it never trusts the server's token order.
enum ProgramActionKind {
  /// Row 1: "Watch" / "Watch {channel} now" / "Play". Always first, pre-focused.
  watch,

  /// Row 1b, straight under Watch and only while something is already
  /// playing and the programme is on now: "Watch in the small picture", or
  /// the same words when the row is the one the guide's corner preview
  /// is showing ("Two pictures",
  /// lib/playback/two_pictures/two_pictures_controller.dart).
  watchInSmallPicture,

  /// Row 2: "Record this showing" (or "Don't record this showing").
  recordThisShowing,
  dontRecordThisShowing,

  /// Row 3: "Record every episode" (or "Stop recording every episode", or
  /// "Manage in Recording Manager" when a stop would cascade).
  recordEveryEpisode,
  stopEveryEpisode,
  manageWatchFor,

  /// Row 4: Watch For "{Title}" anywhere.
  watchForAnywhere,

  /// Row 4 on a sporting event, once per team: Watch for every {Team} game.
  /// [ProgramActionItem.teamName] says which team.
  watchForTeam,

  /// Row 5: Request it.
  request,

  /// Row 6: More like this / Less like this (opens the two-item rating sheet).
  rate,

  /// Row 7: Go to {ChannelNumber} {ChannelName}.
  goToChannel,

  /// Row 8, and last on every list that has a recording row at all: the one
  /// door into the one options screen (the owner, 2026-09-13).
  moreOptions,
}

/// A `SearchResult`-shaped subject. Jellyfin program DTOs are mapped into this
/// shape client-side (spec §8: "It takes a SearchResult-shaped object").
class ProgramActionSubject {
  final String title;
  final String? programId;
  final String? channelId;
  final String? channelName;
  final String? channelNumber;
  final String? seriesId;
  final int? tmdbId;
  final String? mediaType;
  final DateTime? startUtc;
  final DateTime? endUtc;
  final String coverage;
  final List<String> availableActions;
  final bool hasTimer;
  final bool hasSeriesTimer;
  final String? timerId;
  final String? seriesTimerId;
  final int? tvHeadendEventId;
  final UnifiedResultSource source;
  final bool isMovie;

  /// The three things a sporting event's two teams can be read out of. A live
  /// game's title is the sport ("NFL Football"), never the game, so these are
  /// what a rule about the game has to be built from.
  final String? episodeTitle;
  final String? overview;
  final bool isSports;

  /// On CALM! TV (the owner, 2026-10-04: "Calm TV should not be recordable from
  /// any menu"). [buildProgramActions] then offers no row that records,
  /// stops a recording, or sets up a rule, exactly as for a profile that
  /// cannot record; watching, the small picture and rating stay.
  final bool isCalmChannel;

  const ProgramActionSubject({
    required this.title,
    this.programId,
    this.channelId,
    this.channelName,
    this.channelNumber,
    this.seriesId,
    this.tmdbId,
    this.mediaType,
    this.startUtc,
    this.endUtc,
    this.coverage = UnifiedCoverage.unknown,
    this.availableActions = const [],
    this.hasTimer = false,
    this.hasSeriesTimer = false,
    this.timerId,
    this.seriesTimerId,
    this.tvHeadendEventId,
    this.source = UnifiedResultSource.unknown,
    this.isMovie = false,
    this.episodeTitle,
    this.overview,
    this.isSports = false,
    this.isCalmChannel = false,
  });

  factory ProgramActionSubject.fromSearchResult(UnifiedSearchResult result) {
    return ProgramActionSubject(
      title: result.title,
      programId: result.programId,
      channelId: result.channelId,
      channelName: result.channelName,
      channelNumber: result.channelNumber,
      seriesId: result.seriesId,
      tmdbId: result.tmdbId,
      mediaType: result.mediaType,
      startUtc: result.startUtc,
      endUtc: result.endUtc,
      coverage: result.coverage,
      availableActions: result.availableActions,
      tvHeadendEventId: result.tvHeadendEventId,
      source: result.source,
      isMovie: result.isMovie,
      episodeTitle: result.subtitle,
      overview: result.description,
      isSports: result.isSports,
      isCalmChannel: result.isCalmChannel,
    );
  }

  factory ProgramActionSubject.fromGuideProgram(
    GuideProgram program, {
    GuideChannel? channel,
  }) {
    final raw = program.rawData;
    return ProgramActionSubject(
      title: program.name,
      programId: program.id.isEmpty ? null : program.id,
      channelId: program.channelId.isEmpty ? null : program.channelId,
      channelName: channel?.name ?? raw['ChannelName']?.toString(),
      channelNumber: channel?.number ?? raw['ChannelNumber']?.toString(),
      seriesId: raw['SeriesId']?.toString(),
      startUtc: program.startDate.toUtc(),
      endUtc: program.endDate.toUtc(),
      hasTimer: program.hasTimer,
      hasSeriesTimer: program.hasSeriesTimer,
      timerId: raw['TimerId']?.toString(),
      seriesTimerId: raw['SeriesTimerId']?.toString(),
      source: UnifiedResultSource.jellyfinGuide,
      isMovie: program.isMovie,
      episodeTitle: program.episodeTitle ?? raw['EpisodeTitle']?.toString(),
      overview: program.overview ?? raw['Overview']?.toString(),
      isSports: program.isSports,
      // The channel's server tag, or the name the plugin goes by when the
      // channel is not in hand.
      isCalmChannel: (channel?.isCalmChannel ?? false) ||
          isCalmChannelName(channel?.name ?? raw['ChannelName']?.toString()),
    );
  }

  bool get isTmdbOnly => source == UnifiedResultSource.tmdb;
  bool get isLibraryItem =>
      source == UnifiedResultSource.jellyfinLibrary ||
      coverage == UnifiedCoverage.alreadyInLibrary;
  bool get hasChannel => channelId != null && channelId!.isNotEmpty;
  bool get hasProgramId => programId != null && programId!.isNotEmpty;
  bool get hasSeriesId => seriesId != null && seriesId!.isNotEmpty;

  bool isAiringAt(DateTime nowUtc) {
    final s = startUtc;
    final e = endUtc;
    if (s == null || e == null) return false;
    return !nowUtc.isBefore(s) && nowUtc.isBefore(e);
  }

  bool hasEndedAt(DateTime nowUtc) {
    final e = endUtc;
    return e != null && !nowUtc.isBefore(e);
  }

  String get channelLabel {
    final n = channelNumber ?? '';
    final name = channelName ?? '';
    if (n.isEmpty) return name;
    if (name.isEmpty) return n;
    return '$n $name';
  }
}

class ProgramActionItem {
  final ProgramActionKind kind;
  final String label;

  /// The coverage phrase sub-line (Plan §3.1 "Coverage is always surfaced").
  final String? subLabel;
  final bool isDestructive;

  /// The team a [ProgramActionKind.watchForTeam] row is about, its league,
  /// and the recorder's subject word for that league. Null on every other row.
  final String? teamName;
  final String? teamLeague;
  final String? teamCategory;

  const ProgramActionItem({
    required this.kind,
    required this.label,
    this.subLabel,
    this.isDestructive = false,
    this.teamName,
    this.teamLeague,
    this.teamCategory,
  });

  @override
  String toString() => 'ProgramActionItem($kind, "$label")';
}

/// What the action list may offer for "Two pictures" (row 1b).
enum SmallPictureOffer {
  /// Nothing is playing, or this box draws one picture: no row.
  none,

  /// "Watch in the small picture".
  watchInSmallPicture,

  /// The guide's corner preview is already showing this channel: the same
  /// words, "Watch in the small picture" (the owner 2026-10-31: "Keep it on
  /// screen" was "too abstract for what the button does"); the preview's
  /// stream is the one that stays.
  keepOnScreen,

  /// The multi-picture grid is up: "Add to the pictures" (the channel joins
  /// the grid as one more picture).
  addToPictures,
}

/// Row 1b's words, in the app's language ([currentAppLocalizations]): the
/// guide and the team card read them without a context, and the guide
/// matches a row against [addToPicturesLabel].
String get watchInSmallPictureLabel =>
    currentAppLocalizations().programActionWatchInSmallPicture;

/// The grid's row 1b: the channel becomes one more picture.
String get addToPicturesLabel =>
    currentAppLocalizations().programActionAddToPictures;

/// Builds the rows in canonical order (spec §8 table), skipping rows whose gate
/// is false. Row 1 is always Watch/Play when a watch is possible.
///
/// [standingRulesAvailable] is the cached "server included a
/// StandingRuleOffer" boolean; null (not yet known) counts as available so the
/// row is offered and the server answers honestly.
/// [canStopSeries] is false when `GET /LiveTv/SeriesTimers` shows another
/// timer with the same name (the delete-cascade hazard, spec §5.4).
///
/// [teams] are the two teams playing when the subject is a sporting event and
/// both could be read from the listing (`readSportsFixture`). They replace the
/// every-episode and Watch For rows with one row per team, because a live
/// game's title in this guide is the sport and nothing else: a rule on "NFL
/// Football" catches every NFL game there will ever be. Empty means the teams
/// could not be read, and the list is then exactly what it always was.
///
/// [canRecord] is false for a profile whose server policy does not allow
/// recording (EnableLiveTvManagement off: Kids and Guest, 2026-09-27). Every
/// row that would set up, change or stop a recording is left out (record this
/// showing, every episode, Watch For, a team's games, and the options door
/// behind them), rather than offered and then refused. Watching, requesting,
/// rating and going to the channel stay. The server refuses those writes
/// either way; this is only what the list offers.
///
/// A subject on CALM! TV ([ProgramActionSubject.isCalmChannel]) is treated
/// the same way for every profile: Calm is never recorded (the owner, 2026-10-04).
///
/// [canStopShowing] and [canChangeSeries] are what the server lets this
/// profile change (RecordSheetRights, 2026-10-05): a profile with an age
/// limit may stop only the bookings and rules it made. False leaves out the
/// row that would stop that booking, or every row about that rule (Stop
/// every episode and the manager door alike), instead of offering what the
/// server would refuse with "This recording belongs to the household".
List<ProgramActionItem> buildProgramActions(
  ProgramActionSubject s, {
  required DateTime nowUtc,
  bool? standingRulesAvailable,
  bool openedFromGuide = false,
  bool canStopSeries = true,
  bool ratingAvailable = true,
  List<UnifiedGuideTeam> teams = const [],
  SmallPictureOffer smallPicture = SmallPictureOffer.none,
  bool canRecord = true,
  bool canStopShowing = true,
  bool canChangeSeries = true,
  AppLocalizations? l10n,
}) {
  final words = l10n ?? currentAppLocalizations();
  final items = <ProgramActionItem>[];
  final mayRecord = canRecord && !s.isCalmChannel;
  final coverage = coveragePhrase(s.coverage, channelLabel: s.channelLabel);
  final fixture = standingRulesAvailable != false && teams.length == 2
      ? teams
      : null;

  // Which row leads, and therefore which row the cursor lands on.
  //
  // the owner's contextual table, 2026-09-13: a guide cell for a FUTURE programme
  // leads with "Record this showing". That is not a special case bolted on --
  // it is the same rule the rest of the list follows, which is that row 1 is
  // whatever the viewer is most likely to have come for. On something airing
  // now that is watching it; on something that has not started, watching it is
  // not even possible and "Watch KAAA now" tunes a channel away from the thing
  // just chosen. So the record row leads there instead.
  //
  // The list pre-focuses row 1, which is what makes this a focus decision and
  // not only an ordering one: the ring has to be on the row that will fire.
  final airingNow = s.isAiringAt(nowUtc);
  // A subject with no start time is not known to be in the future, so it keeps
  // the ordinary order. "Has not started" has to be something the listing
  // actually says, not something inferred from a missing field.
  final watchRowLeads = airingNow || !s.hasChannel || s.startUtc == null;

  // Row 1 -- Watch / Play. Hidden only for TMDb-only results.
  void addWatchRow() {
    if (s.isTmdbOnly) return;
    if (s.isLibraryItem && !s.hasChannel) {
      items.add(ProgramActionItem(
        kind: ProgramActionKind.watch,
        label: words.play,
        subLabel: coverage,
      ));
    } else if (s.hasChannel) {
      items.add(ProgramActionItem(
        kind: ProgramActionKind.watch,
        label: airingNow
            ? words.watch
            : s.channelLabel.isEmpty
            ? words.programActionWatchThisChannelNow
            : words.programActionWatchChannelNow(s.channelLabel),
        subLabel: null,
      ));
    }
  }

  // Row 2 -- Record this showing.
  final ended = s.hasEndedAt(nowUtc);
  final canRecordOnce = s.availableActions.contains(UnifiedActionToken.recordOnce) ||
      (s.hasProgramId && !ended);
  void addRecordOnceRow() {
    if (!mayRecord) return;
    if (s.hasTimer && s.timerId != null && s.timerId!.isNotEmpty) {
      // Already set to record: the only row is stopping it, and only for a
      // booking this profile may change.
      if (!canStopShowing) return;
      items.add(ProgramActionItem(
        kind: ProgramActionKind.dontRecordThisShowing,
        label: stopRecordingLabel,
        isDestructive: true,
      ));
    } else if (canRecordOnce && !ended) {
      items.add(ProgramActionItem(
        kind: ProgramActionKind.recordThisShowing,
        label:
            fixture == null ? recordThisShowingLabel : recordThisGameLabel,
        subLabel: coverage ?? words.programActionThisChannel,
      ));
    }
  }

  // Row 1b -- "Two pictures". Only for a channel's programme on now, only
  // when the caller says something is playing to put it beside, and never
  // before the Watch row it is the quieter sibling of.
  void addSmallPictureRow() {
    if (smallPicture == SmallPictureOffer.none) return;
    if (!s.hasChannel || !airingNow) return;
    items.add(ProgramActionItem(
      kind: ProgramActionKind.watchInSmallPicture,
      // Words that say what happens (the owner 2026-10-31), never "keep".
      label: smallPicture == SmallPictureOffer.addToPictures
          ? addToPicturesLabel
          : watchInSmallPictureLabel,
    ));
  }

  if (watchRowLeads) {
    addWatchRow();
    addSmallPictureRow();
    addRecordOnceRow();
  } else {
    addRecordOnceRow();
    addWatchRow();
    addSmallPictureRow();
  }

  // Row 3 -- Record every episode.
  final canRecordSeries =
      s.availableActions.contains(UnifiedActionToken.recordSeries) ||
          s.hasProgramId ||
          s.hasSeriesId;
  if (!mayRecord) {
    // Neither "record every episode" nor stopping one: this profile cannot
    // change recordings, so the row would only ever be refused.
  } else if (s.hasSeriesTimer) {
    if (!canChangeSeries) {
      // The household's rule: nothing here may change it.
    } else if (canStopSeries) {
      items.add(ProgramActionItem(
        kind: ProgramActionKind.stopEveryEpisode,
        label: words.recordSheetStopEveryEpisode,
        isDestructive: true,
      ));
    } else {
      items.add(ProgramActionItem(
        kind: ProgramActionKind.manageWatchFor,
        label: manageInRecordingManagerLabel,
      ));
    }
  } else if (canRecordSeries && fixture == null) {
    items.add(ProgramActionItem(
      kind: ProgramActionKind.recordEveryEpisode,
      label: recordEveryEpisodeLabel,
      subLabel: coverage,
    ));
  }

  // Row 4 -- one row per team on a game, otherwise Watch For "{Title}".
  if (!mayRecord) {
    // A standing rule is a recording too.
  } else if (fixture != null) {
    for (final team in fixture) {
      // The sport, as the record sheet says it (the owner 2026-11-10: the guide
      // and search action list must match the record sheet): "Watch for
      // every Riverside Lions football game", in the list's own words.
      final sport = teamSportOf(team);
      items.add(ProgramActionItem(
        kind: ProgramActionKind.watchForTeam,
        label: watchForTeamLabel(
          team.name,
          sport: sport == null ? null : teamSportWords(sport, words),
        ),
        subLabel: watchForDefaultCoverage,
        teamName: team.name,
        teamLeague: team.league,
        teamCategory: team.category,
      ));
    }
  } else if (standingRulesAvailable != false && s.title.trim().isNotEmpty) {
    items.add(ProgramActionItem(
      kind: ProgramActionKind.watchForAnywhere,
      label: watchForEveryTimeLabel(s.title),
      // The reach of the rule this row would create, not the reach a rule of
      // this kind used to have.
      subLabel: watchForDefaultCoverage,
    ));
  }

  // Row 5 -- Request it.
  if (s.availableActions.contains(UnifiedActionToken.request) && s.tmdbId != null) {
    items.add(ProgramActionItem(
      kind: ProgramActionKind.request,
      label: words.entityCardRequestIt,
      subLabel: coverageHeadline(
        UnifiedCoverage.requestOnlyUntilCentralServer,
      ),
    ));
  }

  // Row 6 -- More like this / Less like this.
  if (ratingAvailable && s.hasProgramId) {
    items.add(ProgramActionItem(
      kind: ProgramActionKind.rate,
      label: words.programActionMoreOrLessLikeThis,
    ));
  }

  // Row 7 -- Go to {channel}.
  if (s.hasChannel && !openedFromGuide) {
    items.add(ProgramActionItem(
      kind: ProgramActionKind.goToChannel,
      label: s.channelLabel.isEmpty
          ? words.programActionGoToTheChannel
          : words.programActionGoToChannel(s.channelLabel),
    ));
  }

  // Last, and only where there is something about recording to change. The
  // one door into the one options screen; a list that offered no recording row
  // at all (a TMDb-only result, an airing that has already ended) has nothing
  // for it to open.
  final offersRecording = items.any((i) =>
      i.kind == ProgramActionKind.recordThisShowing ||
      i.kind == ProgramActionKind.dontRecordThisShowing ||
      i.kind == ProgramActionKind.recordEveryEpisode ||
      i.kind == ProgramActionKind.stopEveryEpisode ||
      i.kind == ProgramActionKind.watchForAnywhere ||
      i.kind == ProgramActionKind.watchForTeam);
  if (offersRecording) {
    items.add(ProgramActionItem(
      kind: ProgramActionKind.moreOptions,
      label: moreOptionsLabel,
      subLabel: moreOptionsSubLabel,
    ));
  }

  // Eight, not seven. The cap went up by exactly one row and that row is the
  // depth gesture: every context has to end somewhere the viewer can change
  // how the thing records, or the sheet is a set of verbs with no settings
  // behind them. Nothing else was added, and TIVO 5's own lists ran to ten.
  assert(items.length <= 8, 'A list never exceeds 8 rows');
  return items;
}

