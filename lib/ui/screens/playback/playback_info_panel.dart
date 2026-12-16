import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../playback/info/playback_info.dart';
import '../../widgets/player_chrome/player_glass_pane.dart';
import '../livetv/overlay/live_overlay_constants.dart';

/// Stage 2 of the playback overlay for a film, episode or recording on the
/// Flutter players (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.3, adapted for library
/// items; the adaptation is documented on [PlaybackInfo]).
///
/// Grows upward above the transport rows, which never move (spec §4.6); the
/// caller animates the height. Read-only and unfocusable ([ExcludeFocus]) so
/// it can never take focus from the transport controls: Down scrolls the
/// description through [overviewScroll], Up and Back collapse it, all handled
/// by the player's key handler.
///
/// Every string comes from [PlaybackInfo], the same module the native tvOS
/// panel is fed from, so the two cannot disagree about what an item says.
///
/// Glass (batch W1-M): the player's pane over the picture, [PlayerGlassPane]
/// (the zero-blur sheen, reinforced; near-opaque under Reduce Transparency,
/// the high contrast scrim under Increase Contrast; the theme's surface where
/// the glass look is off). It was a flat black at the spec's Stage 2 depth
/// that read neither setting. The words are the theme's own text colour.
class PlaybackInfoPanel extends StatelessWidget {
  const PlaybackInfoPanel({
    super.key,
    required this.info,
    required this.strings,
    required this.overviewScroll,
    required this.positionStream,
    required this.initialPosition,
    required this.duration,
    required this.rate,
    required this.formatClock,
    this.qualityLine,
  });

  final PlaybackInfo info;
  final PlaybackInfoStrings strings;

  /// Owned by the player so its Down/Up presses can move it one line.
  final ScrollController overviewScroll;
  final Stream<Duration> positionStream;
  final Duration initialPosition;
  final Duration duration;
  final double rate;

  /// Wall-clock formatter honouring the 12/24-hour preference.
  final String Function(DateTime) formatClock;

  /// The picture and sound as they are playing, like "4K Dolby Vision ·
  /// English Atmos" (`playingQualityLine`), drawn last in the faint ink the
  /// live TV detail panel gives its own quality line (the owner, 2026-10-17: films
  /// and episodes should show it the way live TV does). Null draws nothing.
  final String? qualityLine;

  /// The quality line, for tests.
  static const qualityLineKey = ValueKey('PlaybackInfoPanel.qualityLine');

  /// The panel's three inks: the theme's own text colour at full, 70% and
  /// 54%, the same steps the fixed whites here used to be.
  static Color get _ink => AppColorScheme.onSurface;
  static Color get _dim => AppColorScheme.onSurface.withValues(alpha: 0.7);
  static Color get _faint => AppColorScheme.onSurface.withValues(alpha: 0.54);

  /// One description line, in logical px, for the player's scroll step.
  static double overviewLineHeight(BuildContext context) {
    final scaler =
        MediaQuery.maybeTextScalerOf(context) ?? TextScaler.noScaling;
    return scaler.scale(AppTypography.fontSizeSm) * 1.35;
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final size = media.size;
    final headroom = size.height - 200;
    if (headroom < 96) return const SizedBox.shrink();
    final share = size.height * 0.55;
    final maxHeight = headroom < share ? headroom : share;
    final scale =
        media.textScaler.scale(AppTypography.fontSizeSm) /
        AppTypography.fontSizeSm;
    final chips = info.detailChips(strings);
    final episodeLine = info.episodeLineParts().join(PlaybackInfo.separator);
    final cast = info.castLine(strings);
    final director = info.directorLine(strings);
    final upNext = info.upNext;

    // A tray below the rows (owner's ruling, 2026-09-12), no soft top, since
    // the rows above it carry their own scrim.
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.spaceXs),
      child: PlayerGlassPane(
        key: PlayerGlassPane.infoPanelKey,
        cornerRadius: 8,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceLg,
            AppSpacing.spaceMd,
            AppSpacing.spaceLg,
            AppSpacing.spaceMd,
          ),
          child: SizedBox(
            width: double.infinity,
            child: ExcludeFocus(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxHeight),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, episodeLine),
                    const SizedBox(height: AppSpacing.spaceSm),
                    Flexible(child: _buildBlockA(scale)),
                    if (chips.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.spaceMd),
                        child: _buildChips(chips),
                      ),
                    if (upNext != null)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.spaceMd),
                        child: _line(
                          '${strings.upNext}${PlaybackInfo.separator}'
                          '${upNext.line}',
                        ),
                      ),
                    if (cast != null || director != null)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.spaceSm),
                        child: _line(
                          [?cast, ?director].join(PlaybackInfo.separator),
                        ),
                      ),
                    if (qualityLine case final quality?
                        when quality.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.spaceSm),
                        // The live detail panel's quality line, as it is
                        // there: one line, faint, the body size.
                        child: Text(
                          quality,
                          key: qualityLineKey,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _faint,
                            fontSize: AppTypography.fontSizeSm,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Title, then the episode line, then how much is left and when it ends.
  /// The last line ticks with the playhead; nothing else rebuilds.
  Widget _buildHeader(BuildContext context, String episodeLine) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          info.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: _ink,
            fontSize: AppTypography.fontSize2xl,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (episodeLine.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.spaceXs),
          Text(
            episodeLine,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: _ink,
              fontSize: AppTypography.fontSizeMd,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        StreamBuilder<Duration>(
          stream: positionStream,
          initialData: initialPosition,
          builder: (context, snap) {
            final position = snap.data ?? initialPosition;
            final left = PlaybackInfo.remainingLabel(
              position,
              duration,
              strings,
              rate: rate,
            );
            final ends = PlaybackInfo.endsAt(
              DateTime.now(),
              position,
              duration,
              rate: rate,
            );
            final parts = <String>[
              if (left.isNotEmpty) left,
              if (ends != null) strings.endsAtLabel(formatClock(ends)),
            ];
            if (parts.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(top: AppSpacing.spaceXs),
              child: Text(
                parts.join(PlaybackInfo.separator),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _dim,
                  fontSize: AppTypography.fontSizeSm,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  /// Block A: the description beside its art. The text lives in a scroll
  /// view the player drives one line per press; the visible window is six
  /// lines at the default text size, fewer as the OS text size grows.
  Widget _buildBlockA(double scale) {
    final text = info.descriptionText;
    final maxLines = scale >= 1.6
        ? 3
        : (scale >= 1.3 ? 4 : LiveOverlayConstants.overviewMaxLines);
    final lineHeight = AppTypography.fontSizeSm * scale * 1.35;
    final body = ConstrainedBox(
      constraints: BoxConstraints(maxHeight: lineHeight * maxLines + 2),
      child: SingleChildScrollView(
        controller: overviewScroll,
        physics: const NeverScrollableScrollPhysics(),
        child: Text(
          text ?? strings.noOverview,
          style: TextStyle(
            color: text == null ? _faint : _ink,
            fontSize: AppTypography.fontSizeSm,
            height: 1.35,
          ),
        ),
      ),
    );
    final art = info.artUrl;
    return LayoutBuilder(
      builder: (context, constraints) {
        final showArt =
            art.isNotEmpty && constraints.maxWidth >= 420 && scale < 1.5;
        if (!showArt) {
          return SizedBox(width: double.infinity, child: body);
        }
        final artWidth = (constraints.maxWidth * 0.22).clamp(96.0, 220.0);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: AppRadius.circular(6),
              child: SizedBox(
                width: artWidth,
                height: artWidth * 9 / 16,
                child: CachedNetworkImage(
                  imageUrl: art,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => const SizedBox.shrink(),
                  errorWidget: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.spaceMd),
            Expanded(child: body),
          ],
        );
      },
    );
  }

  Widget _buildChips(List<String> chips) {
    return Wrap(
      spacing: AppSpacing.spaceXs,
      runSpacing: AppSpacing.spaceXs,
      children: [
        for (final chip in chips)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: _ink.withValues(alpha: 0.14),
              borderRadius: AppRadius.circular(6),
            ),
            child: Text(
              chip,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: _ink, fontSize: AppTypography.fontSizeXs),
            ),
          ),
      ],
    );
  }

  Widget _line(String text) => Text(
    text,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(color: _dim, fontSize: AppTypography.fontSizeSm),
  );
}
