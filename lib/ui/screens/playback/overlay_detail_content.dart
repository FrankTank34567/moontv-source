import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../playback/info/playback_overlay_model.dart';
import '../livetv/overlay/live_overlay_constants.dart';

/// The content of the Stage 2 tray (spec §4.3 blocks A to D), for any kind
/// of content, from an [OverlayDetail]. The owner's ruling (2026-09-12): the
/// Stage 1 unit slides up as one piece and the detail appears below it,
/// inside the tray. So this widget positions nothing and owns no scrim; the
/// overlay's tray gives it a slot and this fills it, top to bottom:
///
///  - block A: the mark or poster beside the description, up to
///    [LiveOverlayConstants.overviewMaxLines] lines visible; the description
///    scrolls one line per press through [descriptionScroll] when the host
///    drives it, and a text hint says when there is more;
///  - block B: the chips, one line, dropped from the right rather than
///    wrapped or shrunk (TIVO-DESIGN-PRINCIPLES §6);
///  - block C: the up-next heading and lines;
///  - block D: the state line (recording state for live, cast for library),
///    dim when [OverlayDetail.stateLineIsDim].
///
/// Block E (the rating and Watch For buttons) is the overlay's own, because it
/// takes focus; this widget is read-only and unfocusable.
class OverlayDetailContent extends StatelessWidget {
  const OverlayDetailContent({
    super.key,
    required this.detail,
    this.descriptionScroll,
    this.noDescriptionText = 'No description available.', // TODO(l10n)
    this.moreHintText = '▾ Down for more', // TODO(l10n)
    this.showMoreHint = false,
  });

  final OverlayDetail detail;
  final ScrollController? descriptionScroll;
  final String noDescriptionText;

  /// A glyph and a word, never colour alone: shown while the description has
  /// lines below the visible window.
  final String moreHintText;
  final bool showMoreHint;

  /// One description line, in logical px, for a host's scroll step.
  static const double lineHeight = LiveOverlayConstants.bodyFontSize * 1.3;

  @override
  Widget build(BuildContext context) {
    final description = detail.description?.trim() ?? '';
    final dim = Colors.white.withValues(alpha: 0.75);
    final art = detail.artUrl;
    final chips = detail.chips;
    final upNextHeading = detail.upNextHeading;
    final state = detail.stateLine;

    return ExcludeFocus(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (art != null && art.isNotEmpty) ...[
                ClipRRect(
                  borderRadius: AppRadius.circular(6),
                  child: SizedBox(
                    width: LiveOverlayConstants.programArtWidth,
                    height: LiveOverlayConstants.programArtHeight,
                    child: CachedNetworkImage(
                      imageUrl: art,
                      fit: BoxFit.cover,
                      // Spec §4.3 block A: no placeholder box, the column
                      // simply reads as empty until the picture arrives.
                      placeholder: (_, _) => const SizedBox.shrink(),
                      errorWidget: (_, _, _) => const SizedBox.shrink(),
                    ),
                  ),
                ),
                const SizedBox(width: 28),
              ],
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxHeight:
                            lineHeight * LiveOverlayConstants.overviewMaxLines +
                            2,
                      ),
                      child: SingleChildScrollView(
                        controller: descriptionScroll,
                        physics: const NeverScrollableScrollPhysics(),
                        child: Text(
                          description.isEmpty ? noDescriptionText : description,
                          style: TextStyle(
                            color: description.isEmpty
                                ? Colors.white.withValues(alpha: 0.55)
                                : Colors.white,
                            fontSize: LiveOverlayConstants.bodyFontSize,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ),
                    if (chips.isNotEmpty || showMoreHint) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              chips.join(' · '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: dim,
                                fontSize: LiveOverlayConstants.bodyFontSize,
                              ),
                            ),
                          ),
                          if (showMoreHint) ...[
                            const SizedBox(width: 24),
                            Text(
                              moreHintText,
                              style: TextStyle(
                                color: dim,
                                fontSize: LiveOverlayConstants.bodyFontSize,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (upNextHeading != null && detail.upNextLines.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              '$upNextHeading: ${detail.upNextLines.join('  ·  ')}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: dim,
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
          ],
          if (state != null && state.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              state,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: detail.stateLineIsDim
                    ? Colors.white.withValues(alpha: 0.55)
                    : Colors.white,
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
