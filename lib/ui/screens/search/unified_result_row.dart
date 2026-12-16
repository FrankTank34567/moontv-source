import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/server_refusal.dart';
import '../../../data/utils/profile_rights.dart';
import '../../../data/repositories/stopped_rules.dart';
import '../../../data/services/recording_changes.dart';
import '../../../data/utils/sports_fixture.dart';
import '../../../data/viewmodels/unified_search_view_model.dart';
import '../../navigation/destinations.dart';
import '../../widgets/request_quality_sheet.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/live_tv/live_mark.dart';
import '../../widgets/live_tv/program_action_list.dart';
import '../../widgets/overlay_sheet.dart';
import '../livetv/channel_display_name.dart';
import '../livetv/recording_options_route.dart';
import 'search_detail_line.dart';
import 'search_ground.dart';

/// One radius for every row drawn from a [UnifiedSearchResult], wherever it is
/// drawn. Both the main search screen's "On TV" tab and the "Watch for
/// this" screen use these, so a programme row looks and behaves the same in
/// both places rather than being reimplemented once per screen.
const double kUnifiedRowRadius = kSearchRowRadius;

/// Whether this programme is on the air right now.
///
/// Measured on the device 2026-09-12, and the reason this is not `canWatch`:
/// a "lions" search returned 106 results, 91 of which carried the `watch`
/// action while exactly ONE was actually airing. `watch` means "there is a
/// channel to tune", which the Jellyfin guide sets on everything it returns;
/// it says nothing about when. Badging all 91 ON NOW told the viewer a film
/// airing in a fortnight was on at that moment. Spec section 8 draws the same
/// line: the Watch row reads "Watch" only when StartUtc <= now < EndUtc, and
/// "Watch {channel} now" otherwise.
bool unifiedResultIsLive(UnifiedSearchResult result) {
  final start = result.startUtc;
  final end = result.endUtc;
  if (start == null || end == null) return false;
  final now = DateTime.now().toUtc();
  return !start.isAfter(now) && end.isAfter(now);
}

/// When this programme airs, in the words a household uses: "Sat 6:00 PM", or
/// "Today 6:00 PM" for later the same day. Null when the result carries no
/// start time, which is every library and TMDb result.
String? unifiedResultAirLabel(UnifiedSearchResult result) =>
    unifiedAirLabelFor(result.startUtc);

/// The same wording for any start time, so a team tile's games and an ordinary
/// programme row cannot drift into saying the hour two different ways.
String? unifiedAirLabelFor(DateTime? startUtc) {
  final start = startUtc?.toLocal();
  if (start == null) return null;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(start.year, start.month, start.day);
  final time = DateFormat('h:mm a').format(start);
  if (day == today) return 'Today $time';
  if (day == today.add(const Duration(days: 1))) return 'Tomorrow $time';
  return '${DateFormat('EEE').format(start)} $time';
}

/// The line under a guide programme found by the app's own search (a server
/// without the household's search): where and when its next airing is,
/// "2 PBS Kids \u00b7 Tomorrow 7:00 PM", or "On now" in place of the time while
/// it airs. [raw] is the server's programme item. Null when it says neither.
String? searchProgrammeLine(Map<String, dynamic> raw, {DateTime? now}) {
  final start = DateTime.tryParse(raw['StartDate']?.toString() ?? '');
  final end = DateTime.tryParse(raw['EndDate']?.toString() ?? '');
  final at = (now ?? DateTime.now()).toUtc();
  final live = start != null &&
      end != null &&
      !start.toUtc().isAfter(at) &&
      end.toUtc().isAfter(at);
  final channel = displayChannelLabel(
    name: raw['ChannelName']?.toString() ?? '',
    number: raw['ChannelNumber']?.toString(),
  );
  final parts = <String>[
    if (channel.isNotEmpty) channel,
    if (live) 'On now' else ?unifiedAirLabelFor(start?.toUtc()),
  ];
  return parts.isEmpty ? null : parts.join('  \u00b7  ');
}

/// "Season 27, Episode 13 - The Long Night \u00b7 1234 Night Desk": which
/// episode this is and where it comes from, in the household's own words.
///
/// The guide puts the episode's own name in `Subtitle` (the plugin maps it
/// from Jellyfin's `EpisodeTitle`), so it is the episode title here, not a
/// second description.
String? unifiedResultDetailLine(UnifiedSearchResult result) =>
    searchResultDetailLine(
      season: result.seasonNumber,
      episode: result.episodeNumber,
      episodeTitle: result.subtitle,
      channelName: result.channelName,
      channelNumber: result.channelNumber,
    );

/// A single plugin search result, as a focusable row.
///
/// Extracted from `unified_search_action_screen.dart` so [SearchScreen]'s
/// "On TV" tab could show the same rows. It was a bare Focus + GestureDetector
/// once, which meant Enter/Select on a remote did nothing at all and only a
/// mouse could open a result. [FocusableWrapper] is the app's shared primitive:
/// it carries the one focus state (TIVO-DESIGN-PRINCIPLES.md §5, honouring the
/// user's focus colour) and it activates on click, tap AND select.
class UnifiedResultRow extends StatelessWidget {
  final UnifiedSearchResult result;
  final FocusNode? focusNode;
  final VoidCallback onTap;

  /// Attached to the row's [FocusableWrapper] when the caller drives d-pad
  /// navigation itself, as the search screen's tab does.
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;

  /// Artwork for this result, when the screen could work one out.
  ///
  /// the owner, 2026-09-20: *"the universal search should show the card for the
  /// show/movie instead of just words"*. This row had no picture in it at
  /// all: a title, a detail line, and an on-now dot. The one place artwork
  /// already appeared in these results was the grouped-title header, and only
  /// for a title the household already owned.
  ///
  /// The URL is worked out by the caller, because only the screen can do the
  /// join: the unified search payload carries no image tag and no library
  /// item id, so a picture comes either from matching the title against the
  /// ordinary library search running beside it, or from a guide programme's
  /// own id. See the map the search screen builds.
  final String? imageUrl;

  /// Draw the frame even when [imageUrl] is null.
  ///
  /// A column of rows where only some have a picture has a ragged text edge,
  /// which reads as broken rather than as sparse. Reserving the space keeps
  /// one edge. The action screen leaves this false, so its row is unchanged.
  final bool reserveImage;

  /// Square, not 16:9 and not 2:3. This one frame has to hold three different
  /// shapes -- a wide guide still, a tall library poster, a channel logo --
  /// and a square crops all three tolerably where either rectangle slices one
  /// of them badly.
  static const double _artSide = 72;

  const UnifiedResultRow({
    super.key,
    required this.result,
    required this.onTap,
    this.focusNode,
    this.onKeyEvent,
    this.imageUrl,
    this.reserveImage = false,
  });

  @override
  Widget build(BuildContext context) {
    final airLabel = unifiedResultAirLabel(result);
    final detail = unifiedResultDetailLine(result);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        focusNode: focusNode,
        onSelect: onTap,
        onKeyEvent: onKeyEvent,
        autoScroll: true,
        // Settings' card focus expansion, with Reduce Motion beating it. The
        // row used to pin this off, which made it the one list in the app that
        // ignored the setting.
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: [result.title, ?detail, ?airLabel].join('. '),
        // A result is content: glass on the other looks, a plain card on
        // Liquid Glass. See searchResultSurface.
        child: searchResultSurface(
          context,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spaceLg,
              vertical: AppSpacing.spaceMd,
            ),
            child: Row(
              children: [
                if (imageUrl != null || reserveImage) ...[
                  ClipRRect(
                    borderRadius: AppRadius.circular(kUnifiedRowRadius),
                    child: SizedBox(
                      width: _artSide,
                      height: _artSide,
                      child: imageUrl == null
                          ? const SizedBox.shrink()
                          : BoundedNetworkImage(
                              imageUrl: imageUrl!,
                              fit: BoxFit.cover,
                              // Nothing, never a broken-image box (design 2).
                              errorBuilder: (_, _, _) =>
                                  const SizedBox.shrink(),
                            ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.spaceLg),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        result.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColorScheme.onSurface,
                          fontSize: AppTypography.fontSizeLg,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (detail != null)
                        Text(
                          // One line: which episode this is, and where it
                          // comes from. Two lines are allowed when the OS text
                          // size grows, rather than an ellipsis that eats the
                          // channel (owner, 2026-09-13).
                          detail,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.7,
                            ),
                            fontSize: AppTypography.fontSizeSm,
                            height: 1.3,
                          ),
                        ),
                    ],
                  ),
                ),
                if (unifiedResultIsLive(result))
                  Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.spaceMd),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Shape first, colour never the only signal (§5):
                        // the app's one "on now" mark, not the recording
                        // red dot it used to borrow. Silent: the row's own
                        // label already says "On now".
                        const LiveMark(textSize: AppTypography.fontSizeXs),
                        const SizedBox(width: AppSpacing.spaceSm),
                        Text(
                          // TODO(l10n)
                          'ON NOW',
                          style: TextStyle(
                            color: AppColorScheme.onSurface,
                            fontSize: AppTypography.fontSizeXs,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  )
                else if (airLabel != null)
                  Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.spaceMd),
                    child: Text(
                      airLabel,
                      style: TextStyle(
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                        fontSize: AppTypography.fontSizeSm,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Whether this result can be tuned right now, and the channel to tune.
///
/// Derived from the clock, NEVER from the `watch` token. Spec §0 finding 1,
/// measured in the plugin's own source: `TvHeadendClient.cs:147-151` attaches
/// `watch` only when `start > now`, so the token is on every FUTURE programme
/// and on none of the ones actually airing -- the exact opposite of what a
/// client would need it for. Read literally, "Watch first" disappears from the
/// one row a viewer can act on, which is what the owner hit on 2026-09-13
/// searching "lions": the game that was on offered only a series recording.
String? unifiedResultChannelToTune(UnifiedSearchResult result) {
  final channelId = result.channelId;
  if (channelId == null || channelId.isEmpty) return null;
  return channelId;
}

/// The action list's subject, with the lineup's delivery tag already taken off
/// the channel name so "(720p)" cannot reach the sheet (STANDING-RULES 13).
ProgramActionSubject unifiedActionSubject(UnifiedSearchResult result) =>
    ProgramActionSubject(
      title: result.title,
      // The three fields a game's two teams are read out of. Search's rows are
      // where the fault the owner reported on 2026-09-13 showed itself, so they are
      // carried here exactly as the guide's own rows carry them.
      episodeTitle: result.subtitle,
      overview: result.description,
      isSports: result.isSports,
      isCalmChannel: result.isCalmChannel,
      programId: result.programId,
      channelId: result.channelId,
      channelName: result.channelName == null
          ? null
          : displayChannelName(result.channelName!),
      channelNumber: result.channelNumber,
      seriesId: result.seriesId,
      tmdbId: result.tmdbId,
      mediaType: result.mediaType,
      startUtc: result.startUtc,
      endUtc: result.endUtc,
      coverage: result.coverage,
      availableActions: result.availableActions,
      timerId: result.timerId,
      hasTimer: result.timerId != null,
      tvHeadendEventId: result.tvHeadendEventId,
      source: result.source,
      isMovie: result.isMovie,
    );

/// The canonical rows for one search result (spec §8), in the client's own
/// fixed order, with the rows this screen cannot honour removed rather than
/// left on screen doing nothing.
///
/// [teams] is the guide's own team index, the whole of it, as the server
/// derives it. the owner, 2026-09-13: *"the watch for button on sports also just
/// watches for the title of the program, it shoudnt"*. He is right, and on
/// this guide it is worse than untidy: every one of this Sunday's games is
/// titled "NFL Football" or "Live: NFL Football", so the rule that row wrote
/// was a rule on every NFL game that will ever be broadcast. Given the index,
/// [readSportsFixture] reads the two teams playing out of the listing, and the
/// row becomes one Watch For per team. When it cannot read a fixture -- an
/// empty index, a title that is not a league, a description that names nobody
/// -- the list is exactly what it always was, which is the honest outcome
/// rather than a guess.
List<ProgramActionItem> unifiedResultActions(
  UnifiedSearchResult result, {
  required DateTime nowUtc,
  bool? standingRulesAvailable,
  List<UnifiedGuideTeam> teams = const [],
  bool canRecord = true,
}) {
  final subject = unifiedActionSubject(result);
  final fixture = readSportsFixture(
    programName: subject.title,
    episodeTitle: subject.episodeTitle,
    overview: subject.overview,
    isSports: subject.isSports,
    teams: teams,
  );
  return buildProgramActions(
    subject,
    nowUtc: nowUtc,
    standingRulesAvailable: standingRulesAvailable,
    ratingAvailable: subject.hasProgramId,
    teams: fixture?.teams ?? const [],
    canRecord: canRecord,
  ).where((item) {
    switch (item.kind) {
      case ProgramActionKind.watch:
        // "Play" for a library row is dropped here: the plugin's library rows
        // carry a name and a type and no Jellyfin id (Search/Hints mapping),
        // so there is nothing to play. The entity card offers Play, because
        // it joins the id from the ordinary library search.
        return subject.hasChannel;
      case ProgramActionKind.recordThisShowing:
        // The only one-off path this client has from search is the TVHeadend
        // event id. A Jellyfin-guide row needs the native /LiveTv/Timers call,
        // which the unified API does not expose, so the row would be dead.
        return result.tvHeadendEventId != null;
      case ProgramActionKind.goToChannel:
        // Needs an "open the guide at this channel" destination this app does
        // not have. Row 1 already tunes it.
        return false;
      default:
        return true;
    }
  }).toList();
}

/// The action picker for one plugin result, shared by every screen that shows a
/// [UnifiedResultRow]: the "On TV" tab's rows, the airings under a show or film
/// card, the team card's games, and the "Watch for this" screen.
///
/// Row 1 is Watch and it is pre-focused, so Select then Select tunes -- the
/// same two presses as the guide (spec §6.4, §8). The order is the client's
/// and is never taken from the server's token order.
Future<void> showUnifiedResultActions({
  required BuildContext context,
  required UnifiedSearchViewModel viewModel,
  required UnifiedSearchResult result,
}) async {
  // One menu at a time (ProgramMenuGate): a second hold while a game's teams
  // are being read used to open a second menu that Back could not close.
  final chosen = await ProgramMenuGate.run<ProgramActionItem>(
    () => _askUnifiedResultAction(context, viewModel, result),
  );
  if (chosen == null || !context.mounted) return;
  await _runUnifiedResultAction(context, viewModel, result, chosen);
}

/// The menu for [result]: reads what it needs, shows it, and resolves with the
/// row chosen, or null for Back or nothing to offer.
Future<ProgramActionItem?> _askUnifiedResultAction(
  BuildContext context,
  UnifiedSearchViewModel viewModel,
  UnifiedSearchResult result,
) async {
  final nowUtc = DateTime.now().toUtc();
  // Held by the repository for as long as the screen that owns it, and warmed
  // the moment a game appears in the results, so by the time a press arrives
  // this is usually in hand. Worst case it is one call of about 120 ms before
  // the sheet opens, measured against this server. An empty answer simply
  // means no row here can be about a team.
  final teams = result.isSports
      ? await viewModel.guideTeams()
      : const <UnifiedGuideTeam>[];
  if (!context.mounted) return null;
  final items = unifiedResultActions(
    result,
    nowUtc: nowUtc,
    // Null means "not known yet", which the builder treats as available so the
    // server answers honestly rather than the row being hidden on a guess.
    standingRulesAvailable: viewModel.standingRuleOffer != null ? true : null,
    teams: teams,
    // The server already leaves record actions off a guide row for a profile
    // that cannot record, but the list adds a record row for any row with a
    // programme id; this keeps it off too.
    canRecord: ProfileRights.current().canRecord,
  );
  if (items.isEmpty) return null;

  return showProgramActionList(
    context,
    title: result.title,
    subtitle: [
      ?unifiedResultDetailLine(result),
      if (unifiedResultIsLive(result)) 'On now' else ?unifiedResultAirLabel(result),
    ].join('  \u00b7  '),
    items: items,
  );
}

Future<void> _runUnifiedResultAction(
  BuildContext context,
  UnifiedSearchViewModel viewModel,
  UnifiedSearchResult result,
  ProgramActionItem chosen,
) async {
  switch (chosen.kind) {
    case ProgramActionKind.watch:
      final channelId = unifiedResultChannelToTune(result);
      if (channelId == null) {
        // TODO(l10n)
        showUnifiedMessageDialog(
          context: context,
          message: "There's no channel to tune for this one.",
        );
        return;
      }
      context.push(Destinations.liveTvChannel(channelId));
      return;

    case ProgramActionKind.rate:
      final direction = await showRatingSheet(context, title: result.title);
      if (direction == null || !context.mounted) return;
      final api = GetIt.instance<MediaServerClient>().unifiedSearchApi;
      if (api == null) return;
      String message;
      try {
        final response = await api.rate(
          direction: direction,
          programId: result.programId,
          channelId: result.channelId,
          channelName: result.channelName,
          channelNumber: result.channelNumber,
          seriesId: result.seriesId,
          title: result.title,
        );
        message = response.message;
      } catch (_) {
        // TODO(l10n)
        message = "Couldn't save that right now.";
      }
      if (!context.mounted) return;
      showUnifiedMessageDialog(context: context, message: message);
      return;

    case ProgramActionKind.recordEveryEpisode:
    case ProgramActionKind.watchForAnywhere:
      final message = await _recordSeriesFrom(
        result,
        // Row 3 is the title-anchored rule; row 4 is the fulltext one that
        // matches the phrase anywhere in the guide (spec §8 rows 3 and 4).
        titleOnly: chosen.kind == ProgramActionKind.recordEveryEpisode,
      );
      if (!context.mounted) return;
      showUnifiedMessageDialog(context: context, message: message);
      return;

    // A game: the rule is about the team, never about the listing's title,
    // which for live sport in this guide is only ever the sport. Word for word
    // the request the guide's own record sheet sends for the same press
    // (live_tv_record_repository.watchForTeam), so a rule started here and a
    // rule started there are one thing in the Recording Manager rather than
    // two that look alike.
    case ProgramActionKind.watchForTeam:
      final message = await _recordSeriesFrom(
        result,
        titleOnly: false,
        query: chosen.teamName,
        category: chosen.teamCategory,
        kind: 'Team',
        league: chosen.teamLeague,
      );
      if (!context.mounted) return;
      showUnifiedMessageDialog(context: context, message: message);
      return;

    case ProgramActionKind.recordThisShowing:
      final ok = await viewModel.recordOnce(result);
      if (!context.mounted) return;
      showUnifiedActionConfirmation(
        context: context,
        viewModel: viewModel,
        ok: ok,
      );
      return;

    case ProgramActionKind.request:
      // The full-quality switch and its cost, and "Put it in Fitness", where
      // the house offers them (request_quality_sheet.dart); elsewhere the one
      // press, as before.
      final tmdbId = result.tmdbId;
      var choice = RequestChoice.standard;
      if (tmdbId != null) {
        final chosen = await chooseRequestQuality(
          context,
          tmdbId: tmdbId,
          mediaType: result.mediaType ?? 'movie',
          title: result.title,
        );
        if (chosen == null || !context.mounted) return;
        choice = chosen;
      }
      var ok = await viewModel.requestMedia(
        result,
        fullQuality: choice.fullQuality,
        fitness: choice.fitness,
      );
      if (!context.mounted) return;
      // Refused for want of the second yes (a large copy the server's own
      // look found): asked with a real yes, then sent again once.
      if (!ok && tmdbId != null) {
        final again = await confirmRefusedRequest(
          context,
          tmdbId: tmdbId,
          mediaType: result.mediaType ?? 'movie',
          title: result.title,
        );
        if (!context.mounted) return;
        // Asked and answered Cancel: the viewer's own no, not a failure.
        if (again == false) return;
        if (again == true) {
          ok = await viewModel.requestMedia(
            result,
            fullQuality: choice.fullQuality,
            fitness: choice.fitness,
          );
          if (!context.mounted) return;
        }
      }
      showUnifiedActionConfirmation(
        context: context,
        viewModel: viewModel,
        ok: ok,
      );
      return;

    // Gated off for a search result: nothing here sets hasTimer/hasSeriesTimer
    // from a server flag this client can act on, and row 7 is filtered above.
    case ProgramActionKind.moreOptions:
      // The one door into the one options screen. A search result is a title
      // like any other, so this is the same destination the guide and the
      // player reach, and the same one the Recording Manager opens.
      unawaited(openRecordingOptions(context, title: result.title));
      return;

    case ProgramActionKind.dontRecordThisShowing:
    case ProgramActionKind.stopEveryEpisode:
    case ProgramActionKind.manageWatchFor:
    case ProgramActionKind.goToChannel:
    // Two pictures: search never offers the row (no smallPicture passed).
    case ProgramActionKind.watchInSmallPicture:
      return;
  }
}

/// Writes a standing rule and hands back the server's own sentence, which is
/// shown verbatim wherever it wrote one (spec §5.3).
Future<String> _recordSeriesFrom(
  UnifiedSearchResult result, {
  required bool titleOnly,
  String? query,
  String? category,
  String? kind,
  String? league,
}) async {
  final api = GetIt.instance<MediaServerClient>().unifiedSearchApi;
  // TODO(l10n) -- no BuildContext reaches this helper, so the sentence stays
  // here in English. It is the twin of the arb key watchForUnavailableForThis;
  // keep the two identical. Standing rule 13: it used to read "This server
  // can't keep a watch like that." and named a thing the household has never
  // heard of. Say what they can and cannot do instead, and never put the
  // server, the plugin or the API back in.
  if (api == null) {
    return "This one can't be added to the Recording Manager.";
  }
  final subject = (query ?? '').trim().isEmpty ? result.title : query!.trim();
  try {
    final response = await api.recordSeries(
      query: subject,
      titleOnly: titleOnly,
      maxCount: result.isMovie ? 1 : 10,
      category: category,
      kind: kind,
      league: league,
    );
    // Straight to the server rather than through the repository, so the
    // app-wide signal is bumped here by hand: the Recording Manager and the
    // search cards re-read on it (recording_changes.dart).
    if (response.id != null) {
      clearStopped();
      RecordingChanges.instance.bump();
    }
    final message = response.message.trim();
    if (message.isNotEmpty) return message;
    return UnifiedSearchViewModel.coverageMessage(
      response.coverage,
      subject,
    );
  } catch (e) {
    // A deliberate refusal (age limit, a profile that may not record) is shown
    // in the server's own words. TODO(l10n) for the fallback.
    return refusalMessageOf(e) ??
        "Couldn't set that up right now. Try again in a moment.";
  }
}

/// Screen 3 of the design: one full-screen-feeling card, plain language, one
/// button. The server's own sentence when it wrote one, a fallback when it did
/// not, and never a sentence about server configuration.
void showUnifiedActionConfirmation({
  required BuildContext context,
  required UnifiedSearchViewModel viewModel,
  required bool ok,
}) => showUnifiedMessageDialog(
  context: context,
  message: ok
      ? (viewModel.confirmationMessage ?? "We'll take care of it.")
      : (viewModel.actionError ?? "Couldn't do that right now."),
);

/// One plain-language card with one button, for anything this screen has to
/// say back to the viewer. The server's own sentence wherever it wrote one.
void showUnifiedMessageDialog({
  required BuildContext context,
  required String message,
}) {
  showFocusRestoringDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      backgroundColor: AppColorScheme.surface,
      content: Text(
        message,
        style: TextStyle(
          color: AppColorScheme.onSurface,
          fontSize: AppTypography.fontSizeLg,
        ),
        textAlign: TextAlign.center,
      ),
      actions: [
        adaptiveDialogAction(
          isDefault: true,
          autofocus: true,
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
