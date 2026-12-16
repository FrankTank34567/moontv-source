import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../sound/app_sounds.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/live_tv/live_mark.dart';
import '../../widgets/live_tv/recording_status_mark.dart';
import '../../widgets/offline_aware_image.dart';
import '../livetv/channel_display_name.dart';
import 'search_ground.dart';
import 'unified_result_row.dart';

/// Where this server keeps the team's mark, as an absolute URL, or null when
/// there is nothing to draw.
///
/// The server sends `LogoUrl` as one of its own paths
/// ("/UnifiedSearch/TeamLogo/nfl-football/riverside-lions") and only when it
/// actually holds the artwork, so null here means "draw the monogram", never
/// "the picture failed". Anything that is not a path on this server is refused
/// rather than loaded: the mark comes from the household's own server or it
/// does not come at all, and nothing in this screen may reach out to a site on
/// the internet for a picture.
String? teamLogoUrl(UnifiedSearchResult team, {required String baseUrl}) =>
    teamLogoUrlForPath(team.logoUrl, baseUrl: baseUrl);

/// The same for a mark's path on its own (a Home card carries the path, not
/// the tile), with the same refusal of anything not on this server.
String? teamLogoUrlForPath(String? logoPath, {required String baseUrl}) {
  final path = logoPath?.trim() ?? '';
  if (!path.startsWith('/')) return null;
  final base = baseUrl.trim();
  if (base.isEmpty) return null;
  return '${base.endsWith('/') ? base.substring(0, base.length - 1) : base}$path';
}

/// The headers that fetch a mark.
///
/// Measured against the live server on 2026-09-13, because this is the part
/// that quietly draws nothing when it is wrong: `Authorization: MediaBrowser
/// Token="..."` answers 200 image/png, while `X-Emby-Token` answers 401 and so
/// does `?api_key=`, which this Jellyfin no longer accepts. The same header
/// every other call in the app already sends, in other words.
Map<String, String> teamLogoHeaders(String? accessToken) {
  final token = accessToken?.trim() ?? '';
  if (token.isEmpty) return const {};
  return {'Authorization': 'MediaBrowser Token="$token"'};
}

/// The team tile: what a viewer who typed "lions" was actually asking for.
///
/// Drawn as a header plus a stack of ordinary focus stops rather than as one
/// composite widget, so it shares the On TV list's single-column d-pad model
/// instead of inventing a second one inside itself. The header is not
/// focusable; the Watch For row and each game row are.
///
/// THE MARK, AND WHY THE MONOGRAM STAYS
/// ------------------------------------
/// the owner, 2026-09-13: *"the teams in the search dont have team icons"*. The
/// server now holds real artwork for the teams this week's guide names and
/// says so per team, so the tile shows the mark when there is one. It is not a
/// picture the tile goes looking for: [logoUrl] is only ever the path the
/// server itself put in the result.
///
/// The monogram is not deleted by that and is not a loading spinner either. It
/// is what a team with no artwork gets, permanently and by design: measured on
/// this household's guide, 2026-09-13, 105 of the 118 teams named by it have a
/// mark and the other 13 do not, and the server sends no [logoUrl] for exactly
/// those. It is also what stands while the picture is being fetched and what
/// comes back if the fetch fails, so this tile never draws an empty box.
class TeamTileHeader extends StatelessWidget {
  final UnifiedSearchResult team;

  /// The team's mark as an absolute URL on this server, from [teamLogoUrl], or
  /// null when the server holds no artwork for this team. Resolved by the
  /// screen rather than read out of a service here, so the header stays a
  /// widget that can be built from a payload alone.
  final String? logoUrl;

  /// What fetches it. The mark's route is behind the server's ordinary auth:
  /// measured 2026-09-13, `Authorization: MediaBrowser Token="..."` answers
  /// 200 image/png and BOTH the `X-Emby-Token` header and the `?api_key=`
  /// query answer 401, so an unauthenticated image widget draws nothing.
  final Map<String, String>? logoHeaders;

  const TeamTileHeader({
    super.key,
    required this.team,
    this.logoUrl,
    this.logoHeaders,
  });

  /// Black or white lettering, whichever the team's own colour can actually
  /// carry. Picked from relative luminance rather than a guess, because these
  /// colours run from Riverside's pale blue to Penn State's near-black navy and
  /// one fixed choice is unreadable on half of them.
  static Color _inkFor(Color background) =>
      background.computeLuminance() > 0.5 ? Colors.black : Colors.white;

  /// The monogram square at text scale 1. Not text itself, so it is a real
  /// bound, but it holds lettering and therefore grows with the text scale.
  static const double _monogramSize = 76;

  /// The ground a mark is drawn on, and why it is light rather than the team's
  /// own colour or the screen's dark pane.
  ///
  /// The marks are transparent PNGs authored for a white page. Measured over
  /// all 101 of them the server served on 2026-09-13: six are effectively
  /// solid black to the eye (Penn State, Wake Forest, California, the Yankees,
  /// Tampa Bay and Utah State all sit under 0.02 relative luminance) and not
  /// one is predominantly light, the lightest being Pittsburgh with 44 percent
  /// of its mark above 0.75. So a dark plate loses six teams outright and a
  /// light plate loses none. Penn State's own colour is that same near-black
  /// navy, which is why the team colour cannot be the plate either.
  static const Color _plate = Color(0xFFF7F7F7);

  /// How much of the square is margin around the mark. Marks are cropped tight
  /// and a badge that touches its own corners reads as a mistake.
  static const double _plateInset = 0.12;

  @override
  Widget build(BuildContext context) {
    final name = team.teamName ?? team.title;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.spaceLg,
        top: AppSpacing.spaceXs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _mark(context),
          const SizedBox(width: AppSpacing.spaceLg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    // The same card title size the show and film cards use.
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSize2xl,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (team.league != null)
                  Text(
                    team.league!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                      fontSize: AppTypography.fontSizeMd,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// The team's mark, or its monogram. One square either way, the same size
  /// and the same corner, so a list of teams stays a list of one shape.
  Widget _mark(BuildContext context) {
    // The monogram is lettering, so the square it sits in grows with the
    // viewer's text size instead of clipping it. Same primitive the Recording
    // Manager's glyph gutter uses. The mark takes the same square, because a
    // team with artwork and a team without have to line up in one column.
    final size = scaledForTouch(context, _monogramSize, max: 120);
    final url = logoUrl;
    if (url == null) return _monogramSquare(size);
    return OfflineAwareImage(
      imageUrl: url,
      httpHeaders: logoHeaders,
      width: size,
      height: size,
      // The marks are 500 px square and this draws one at 76 points. Decoding
      // to the size actually painted is the same rule every other bounded
      // image in the app uses, taken from the same function rather than from
      // a constant guessed here.
      memCacheWidth: BoundedNetworkImage.cacheWidthFor(
        size,
        MediaQuery.devicePixelRatioOf(context),
      ),
      // The plate is painted by imageBuilder and so exists only once real
      // artwork has decoded. Before that, and after a failure, what stands is
      // the monogram on the team's own colour: the tile is never a pale empty
      // square waiting for something that may not come.
      imageBuilder: (context, provider) => Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(size * _plateInset),
        decoration: BoxDecoration(
          color: _plate,
          borderRadius: AppRadius.circular(AppSpacing.spaceLg),
        ),
        child: Image(image: provider, fit: BoxFit.contain),
      ),
      placeholder: (context, _) => _monogramSquare(size),
      errorWidget: (context, _, _) => _monogramSquare(size),
    );
  }

  /// Two letters on the team's own colour: the tile for a team the server
  /// holds no artwork for, and the thing that stands in for a mark that is
  /// still arriving or never arrived.
  Widget _monogramSquare(double size) {
    final argb = team.monogram?.argb;
    final background = argb != null
        ? Color(argb)
        : AppColorScheme.surfaceVariant;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.circular(AppSpacing.spaceLg),
      ),
      child: Text(
        team.monogram?.letters ?? '',
        style: TextStyle(
          color: _inkFor(background),
          fontSize: AppTypography.fontSize2xl,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

/// The tile's one action, worded by the server ("Watch for every Riverside Lions
/// game"), and the same row once the rule exists.
///
/// The rule is "Watch for" in every string a viewer sees here. Never
/// "OnePass", never "Season Pass".
class TeamWatchForRow extends StatelessWidget {
  final UnifiedTeamRuleOffer offer;

  /// True once this household is watching for the team, whether the server
  /// said so or this screen just created the rule.
  final bool watching;

  /// True while a create or remove is in flight, or during the settling
  /// window after one succeeded (spec §5.4: the server has no idempotency on
  /// the ordinary RecordSeries path and a remote double-press is easy).
  final bool busy;

  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;
  final VoidCallback onSelect;

  const TeamWatchForRow({
    super.key,
    required this.offer,
    required this.watching,
    required this.busy,
    required this.onSelect,
    this.focusNode,
    this.onKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    // TODO(l10n)
    final label = watching
        ? 'Watching for every ${offer.query} game'
        : (offer.label.isEmpty
              ? 'Watch for every ${offer.query} game'
              : offer.label);
    // TODO(l10n)
    final hint = watching ? 'Press to stop watching' : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        focusNode: focusNode,
        onKeyEvent: onKeyEvent,
        // Starts or stops a standing recording: the rising tone.
        onSelect: busy
            ? null
            : () {
                AppSounds.chose();
                onSelect();
              },
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: watching ? '$label. $hint' : label,
        child: searchResultSurface(
          context,
          selected: watching,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spaceLg,
              vertical: AppSpacing.spaceLg,
            ),
            child: Row(
              children: [
                // Shape first: the glyph carries the state, not the colour.
                Text(
                  watching ? '✓' : '+',
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSizeLg,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: AppSpacing.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColorScheme.onSurface,
                          fontSize: AppTypography.fontSizeLg,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (hint != null)
                        Text(
                          hint,
                          style: TextStyle(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.6,
                            ),
                            fontSize: AppTypography.fontSizeSm,
                          ),
                        ),
                    ],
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

/// Whether [game] is on at [now] by the one rule for what is on (start
/// included, end excluded; `programmeOnAt`). The server's `IsLive` was read
/// when the search ran and never moves on, so with both times known the
/// clock decides; a replay is never on now.
@visibleForTesting
bool teamGameOnNow(UnifiedTeamGame game, DateTime now) {
  if (game.isReplay) return false;
  final start = game.startUtc;
  final end = game.endUtc;
  if (start == null || end == null) return game.isLive;
  final at = now.toUtc();
  return !at.isBefore(start) && at.isBefore(end);
}

/// One upcoming or live game on a team tile.
class TeamGameRow extends StatelessWidget {
  final UnifiedTeamGame game;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;
  final VoidCallback onSelect;

  const TeamGameRow({
    super.key,
    required this.game,
    required this.onSelect,
    this.focusNode,
    this.onKeyEvent,
  });

  /// "Sat 6:00 PM", "Today 6:00 PM", "Tomorrow 6:00 PM": the way the time
  /// would be said out loud, not an ISO stamp.
  static String? whenLabel(UnifiedTeamGame game) => unifiedAirLabelFor(
    game.startUtc,
  );

  // TODO(l10n)
  static const String replayWord = 'Replay';

  /// What the row's right side says: "Replay" before the time for a re-air
  /// of a game already played (never NOW, the owner 2026-10-31), else the time.
  static String? sideLabel(UnifiedTeamGame game) {
    final when = whenLabel(game);
    if (!game.isReplay) return when;
    return when == null ? replayWord : '$replayWord · $when';
  }

  /// "vs Minnesota" when this team hosts, "at Minnesota" when it travels.
  /// Falls back to the programme title when the guide named no opponent.
  static String opponentLabel(UnifiedTeamGame game) {
    if (game.opponent.isEmpty) return game.title;
    return game.isHome ? 'vs ${game.opponent}' : 'at ${game.opponent}';
  }

  /// "1234 WEEE-TV News (Seaside MS)": the number then the channel's name
  /// with the encoding's vocabulary taken off. A lineup glues the delivery
  /// format to the name ("(720p)", "(1080i)", "HD"); it is machinery, and
  /// the viewer never meets it (STANDING-RULES 13).
  static String channelLabel(UnifiedTeamGame game) => displayChannelLabel(
    name: game.channelName ?? '',
    number: game.channelNumber,
  );

  @override
  Widget build(BuildContext context) {
    final when = sideLabel(game);
    final channel = channelLabel(game);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        focusNode: focusNode,
        onKeyEvent: onKeyEvent,
        onSelect: onSelect,
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: [
          opponentLabel(game),
          ?when,
          if (channel.isNotEmpty) channel,
          // The recording state must reach a screen reader too, not only the
          // glyph (§5: colour and shape are never the only carriers).
          if (game.alreadyRecording) 'Recording',
          if (teamGameOnNow(game, DateTime.now())) 'On now',
        ].join('. '),
        child: searchResultSurface(
          context,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spaceLg,
              vertical: AppSpacing.spaceMd,
            ),
            child: Row(
              children: [
                // The app's one recording mark, beside the title and sized
                // to it, as on the guide and the status bar. It was a bare
                // text character, which the tvOS font may not have. Silent:
                // the row's own label already says "Recording".
                if (game.alreadyRecording) ...[
                  const RecordingStatusMark(
                    RecordingMark.willRecord,
                    textSize: AppTypography.fontSizeLg,
                  ),
                  const SizedBox(width: AppSpacing.spaceSm),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        opponentLabel(game),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColorScheme.onSurface,
                          fontSize: AppTypography.fontSizeLg,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (channel.isNotEmpty)
                        Text(
                          channel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.55,
                            ),
                            fontSize: AppTypography.fontSizeXs,
                          ),
                        ),
                    ],
                  ),
                ),
                if (teamGameOnNow(game, DateTime.now()))
                  Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.spaceMd),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // The app's one "on now" mark, not the recording
                        // red dot it used to borrow; the tile's label
                        // already says "On now", so it is silent.
                        const LiveMark(textSize: AppTypography.fontSizeXs),
                        const SizedBox(width: AppSpacing.spaceSm),
                        Text(
                          // TODO(l10n)
                          'NOW',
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
                else if (when != null)
                  Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.spaceMd),
                    child: Text(
                      when,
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

/// A game on a team tile rendered as an ordinary result, so selecting it opens
/// the same action sheet every other programme opens rather than a second one
/// that behaves almost the same.
///
/// The two teams travel in the description, because that is where the action
/// sheet reads a fixture from. Without them the sheet on a game reached from
/// the Riverside Lions tile offered to watch for "NFL Football", which is every
/// NFL game there will ever be: the same fault the owner reported in the listings
/// band on 2026-09-13, one path over. The sentence is not invented, it is the
/// team and the opponent the server already sent, written the way this guide's
/// own listings write a fixture.
UnifiedSearchResult teamGameAsResult(
  UnifiedSearchResult team,
  UnifiedTeamGame game,
) {
  final home = team.teamName ?? team.title;
  final fixture = game.opponent.isEmpty
      ? null
      : (game.isHome
            ? '$home vs ${game.opponent}'
            : '$home at ${game.opponent}');
  return UnifiedSearchResult(
    source: team.source,
    matchedField: team.matchedField,
    title: game.title.isEmpty ? home : game.title,
    subtitle: TeamGameRow.opponentLabel(game),
    description: fixture,
    isSports: true,
    channelName: game.channelName,
    channelNumber: game.channelNumber,
    startUtc: game.startUtc,
    endUtc: game.endUtc,
    programId: game.programId,
    channelId: game.channelId,
    coverage: team.coverage,
    availableActions: team.availableActions,
  );
}

/// Zero upcoming games is a real answer, not an error and not a refusal.
///
/// TIVO-DESIGN-PRINCIPLES.md §3b: a standing rule is allowed to exist with no
/// current matches, and the gap is phrased as patience. The Watch For action
/// above this line still works, which is the whole point.
class TeamNothingScheduled extends StatelessWidget {
  const TeamNothingScheduled({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.spaceMd,
        left: AppSpacing.spaceXs,
      ),
      child: Text(
        // TODO(l10n)
        'Nothing scheduled yet. Still watching.',
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.6),
          fontSize: AppTypography.fontSizeMd,
          height: 1.35,
        ),
      ),
    );
  }
}
