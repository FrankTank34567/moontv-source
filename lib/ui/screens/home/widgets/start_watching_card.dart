import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/services/live_sports.dart'
    show isLiveSportItem, kLiveSportsLiveWord;
import '../../../../util/sports_game_title.dart';
import '../../../widgets/bounded_network_image.dart';
import '../../../widgets/focus/focus_theme.dart';
import '../../../widgets/team_matchup_artwork.dart';
import '../home_reason.dart' show homeTeamCardReason;
import '../in_progress_recording_start.dart';
import '../start_watching_row.dart';
import '../your_team_cards.dart';

/// One tile in the Start Watching row.
///
/// **Text-first on purpose.** TIVO-DESIGN-PRINCIPLES.md §5 is the whole design:
/// "large type on a flat dark field -- never a poster grid or dashboard for a
/// decision", and §6 puts "poster carousels as primary navigation for a
/// decision screen" on the refuse list. So the artwork is a small band at the
/// top and the three lines of text under it are the card: why it is here, what
/// it is, and where it came from.
///
/// **The status vocabulary is one dot.** §5 again: four coloured dots carried
/// every state TiVo had, "zero words required to scan a whole list". This row
/// needs two of them.
///
///  * A filled red dot means recording now. That is the only state a viewer has
///    to read, and it is the one §5 assigns red to.
///  * A hollow dot means the box guessed this one. §4: everything guessed was
///    "visually marked ... so 'what I asked for' vs 'what it guessed' was never
///    ambiguous". Next Up is the only guessed band, so it is the only band that
///    gets the hollow dot and the dimmed label.
///  * Everything the household chose carries no dot at all. Nothing is being
///    announced about it: they asked for it, it is here.
///
/// **No spoilers.** No score, no final-score badge, no total duration, no
/// remaining time, and no progress bar on anything sporting or anything being
/// recorded right now -- see [startWatchingShowsProgress]. A bar that stops
/// three quarters of the way along a recorded game says the game ended early,
/// which is a score by another route.
class StartWatchingCard extends StatelessWidget {
  const StartWatchingCard({
    super.key,
    required this.item,
    required this.isFocused,
    required this.use24Hour,
    required this.uiScale,
    this.imageUrl,
    this.focusColor,
    this.onTap,
    this.onLongPress,
    this.now,
    this.teamLogoBaseUrl,
    this.teamLogoHeaders,
  });

  /// The server a followed team's marks hang off, and the header that fetches
  /// them, for the matchup picture ([yourTeamCardArt]).
  final String? teamLogoBaseUrl;
  final Map<String, String>? teamLogoHeaders;

  final AggregatedItem item;
  final bool isFocused;
  final bool use24Hour;

  /// The moment the card reads "on now" and "time left" against. Null means
  /// the real clock; tests pass a fixed one.
  final DateTime? now;

  /// The app's desktop/TV UI scale, so this card grows with every other row.
  final double uiScale;

  final String? imageUrl;
  final Color? focusColor;
  final VoidCallback? onTap;

  /// Press and hold. This row is the top one on the home screen and the one a
  /// viewer most wants to clear a finished show out of, so it must offer the
  /// same context menu every other card does. It was missing until 2026-09-20:
  /// the row draws its own tiles and the long press was simply never wired,
  /// which read to the owner as "no press and hold on the top most row".
  final VoidCallback? onLongPress;

  /// Key on the filled red dot. Red means recording now and nothing else.
  static const recordingDotKey = ValueKey('startWatching.recordingDot');

  /// Key on the hollow dot that marks an item the box guessed.
  static const inferredMarkKey = ValueKey('startWatching.inferredMark');

  /// Key on the progress bar, which a sporting event never gets.
  static const progressKey = ValueKey('startWatching.progress');

  static const Color recordingDotColor = Color(0xFFE5484D);

  static double cardWidth(double uiScale) => kStartWatchingCardWidth * uiScale;

  static double artworkHeight(double uiScale) => 148.0 * uiScale;

  /// The card's full height, worked out from the text scale rather than
  /// guessed, so the row reserves exactly what it draws at 1.0 and at 1.3.
  static double cardHeight(BuildContext context, double uiScale) {
    final scaler = MediaQuery.textScalerOf(context);
    double line(double size) => scaler.scale(size) * 1.32;
    return artworkHeight(uiScale) +
        10.0 +
        line(AppTypography.fontSizeSm) +
        2.0 +
        line(AppTypography.fontSizeLg) +
        2.0 +
        line(AppTypography.fontSizeSm) +
        10.0 +
        10.0;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final scaler = MediaQuery.textScalerOf(context);
    double line(double size) => scaler.scale(size) * 1.32;

    final kind = startWatchingKindOf(item);
    final inferred = kind != null && kindIsInferred(kind);
    // Red means recording now, whichever band the card came through: a
    // recording still being made can reach the row as Resume when the
    // recordings list did not answer in time (it timed out on the TV
    // 2026-09-27 20:19:24). A followed team's card says whose game it is.
    final recordingNow = kind == StartWatchingKind.recordingNow ||
        (kind != StartWatchingKind.yourTeam &&
            homeCardStatusFor(item, now: now) != null);
    // One reading of the clock for both lines, so "on now" and the time left
    // never disagree with each other.
    final at = now ?? DateTime.now();
    final label = startWatchingLabel(item, use24Hour: use24Hour, now: at);
    // A Live sports tile's time is on its picture (the chip) and in its
    // subtitle, so its label line says why it is here instead: whose game
    // (HOME-REDESIGN-2026-10-24 slice 1, home_reason.dart).
    final team = isLiveSportItem(item) ? startWatchingTeamOf(item) : null;
    final labelLine = team == null ? label : homeTeamCardReason(team);
    final subtitle = startWatchingSubtitle(item, now: at);
    // A recorded game is called by the server's title for it, the matchup and
    // when it was on (`sports_game_title.dart`); anything else by its name.
    final title = sportsGameTitle(item.rawData) ?? item.name;
    final width = cardWidth(uiScale);
    final resolvedFocusColor = FocusTheme.resolveColor(context, focusColor);

    final labelColor = inferred
        ? scheme.onSurface.withValues(alpha: 0.62)
        : scheme.onSurface.withValues(alpha: 0.92);

    final card = Container(
      width: width,
      decoration: FocusTheme.focusDecoration(
        isFocused: isFocused,
        radius: 10.0,
        color: resolvedFocusColor,
        backgroundColor: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
        card: true,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: width,
            height: artworkHeight(uiScale),
            child: isLiveSportItem(item)
                ? _withWhenChip(_artwork(scheme), label)
                : _artwork(scheme),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: line(AppTypography.fontSizeSm),
                  child: Row(
                    children: [
                      if (recordingNow)
                        _dot(filled: true, key: recordingDotKey),
                      if (inferred && !recordingNow)
                        _dot(
                          filled: false,
                          key: inferredMarkKey,
                          color: scheme.onSurface.withValues(alpha: 0.62),
                        ),
                      Expanded(
                        child: Text(
                          labelLine,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: AppTypography.fontSizeSm,
                            fontWeight: FontWeight.w600,
                            color: labelColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                SizedBox(
                  height: line(AppTypography.fontSizeLg),
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: AppTypography.fontSizeLg,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                SizedBox(
                  height: line(AppTypography.fontSizeSm),
                  child: subtitle == null
                      ? const SizedBox.shrink()
                      : Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: AppTypography.fontSizeSm,
                            color: scheme.onSurface.withValues(alpha: 0.66),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    final lifted = AnimatedScale(
      scale: isFocused ? FocusTheme.cardScale : 1.0,
      duration: FocusTheme.durationFor(context),
      child: card,
    );

    return Semantics(
      button: true,
      label: [
        labelLine,
        // The chip's time, which the label line no longer carries.
        if (labelLine != label) label,
        title,
        ?subtitle,
        // The red dot's words, when the label does not already say them.
        if (recordingNow && kind != StartWatchingKind.recordingNow)
          'Recording now',
      ].join(', '),
      child: onTap == null && onLongPress == null
          ? lifted
          : GestureDetector(
              onTap: onTap,
              onLongPress: onLongPress,
              onSecondaryTap: onLongPress,
              child: lifted,
            ),
    );
  }

  Widget _dot({required bool filled, required Key key, Color? color}) {
    final resolved = color ?? recordingDotColor;
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Container(
        key: key,
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? resolved : null,
          border: filled ? null : Border.all(color: resolved, width: 1.5),
        ),
      ),
    );
  }

  /// The key of the time on a Live sports card's picture.
  static const whenChipKey = ValueKey('startWatching.whenChip');

  /// A Live sports card's time, on its picture (the owner, 2026-10-17: "it should
  /// show what time/date on the team matchup card"): "LIVE" on red while it
  /// is on, else the start ("7:30 PM", "Tomorrow 1:00 PM") on dark. Drawn
  /// over the picture, never into it, so it is always the clock's answer.
  Widget _withWhenChip(Widget artwork, String when) {
    final live = when == kLiveSportsLiveWord;
    return Stack(
      fit: StackFit.expand,
      children: [
        artwork,
        Positioned(
          left: 8 * uiScale,
          top: 8 * uiScale,
          child: ExcludeSemantics(
            child: Container(
              key: whenChipKey,
              padding: EdgeInsets.symmetric(
                horizontal: 8 * uiScale,
                vertical: 3 * uiScale,
              ),
              decoration: BoxDecoration(
                color: live
                    ? recordingDotColor
                    : Colors.black.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(6 * uiScale),
              ),
              child: Text(
                when,
                maxLines: 1,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: AppTypography.fontSizeSm,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _artwork(ColorScheme scheme) {
    final url = imageUrl;
    // A followed team's game with no picture of its own: both clubs' colours
    // and marks, the way the recording will look. See `your_team_cards.dart`.
    final teamArt = yourTeamCardArt(item, imageUrl: url);
    if (teamArt != null) {
      return TeamMatchupArtwork(
        art: teamArt,
        baseUrl: teamLogoBaseUrl,
        logoHeaders: teamLogoHeaders,
      );
    }
    final fallback = ColoredBox(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.85),
      child: Center(
        child: Icon(
          Icons.play_arrow_rounded,
          size: 36 * uiScale,
          color: scheme.onSurface.withValues(alpha: 0.35),
        ),
      ),
    );

    final picture = (url == null || url.isEmpty)
        ? fallback
        : BoundedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => fallback,
          );

    if (!startWatchingShowsProgress(item)) return picture;

    final percent = ((item.playedPercentage ?? 0) / 100).clamp(0.0, 1.0);
    return Stack(
      fit: StackFit.expand,
      children: [
        picture,
        Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            key: progressKey,
            height: 4,
            child: LinearProgressIndicator(
              value: percent,
              backgroundColor: Colors.black.withValues(alpha: 0.45),
            ),
          ),
        ),
      ],
    );
  }
}
