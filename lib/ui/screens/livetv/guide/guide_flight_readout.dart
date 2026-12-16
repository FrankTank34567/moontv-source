import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../widgets/adaptive/adaptive_glass.dart';
import '../overlay/live_overlay_constants.dart';
import 'guide_lineup.dart';

/// What the viewer navigates by once the guide is flying.
///
/// WHY THIS EXISTS
///
/// Above the reading tiers the channel *name* is unreadable by definition, so
/// the spec (§7.2, tier 3) hands the navigation to a large channel-number
/// readout, "the equivalent of a physical guide's page numbers". On an
/// 851-channel lineup a number alone is not enough: this one runs from N.1 on
/// the aerial through 1xxx and 2xxx into 3xxx, and "2xxx" on its own says
/// nothing about how much further there is to go. So the readout carries
/// three things, in the order the eye needs them:
///
///  1. the band -- which part of the lineup this is (see [GuideLineupBand]);
///  2. the number, at the spec's size, which is the thing being steered by;
///  3. how far through the lineup the viewer is, as a bar and a count.
///
/// The channel name sits under the number in small type. At full speed it is
/// a blur, which is fine: it becomes readable during the settle glide, which
/// is exactly when the viewer wants it.
///
/// Large type, one focus state, no motion of its own: design principles §5.
///
/// THE PANE IS SHEEN GLASS, NEVER A REAL BLUR (glass audit Part 1 section 5
/// item 6, batch W1-F). The readout only exists while the guide is flying,
/// over rows moving at up to thirty a second, and often over the live picture
/// too. A blur there would cost a backdrop pass on every frame of the fastest
/// scroll the guide does and would show smeared rows; the sheen tier draws the
/// glass veil, highlight and hairline with no blur at all. It goes near-opaque
/// under Reduce Transparency and takes the high contrast scrim under Increase
/// Contrast, both inside `glassPane`. It was a flat 82% black box.
class GuideFlightReadout extends StatelessWidget {
  final String? channelNumber;
  final String channelName;

  /// Zero-based position of [channelNumber] in the list being flown.
  final int position;
  final int total;

  const GuideFlightReadout({
    super.key,
    required this.channelNumber,
    required this.channelName,
    required this.position,
    required this.total,
  });

  /// Outer width, and the width of the progress bar inside its padding.
  static const double _width = GuideLayoutConstants.channelColumnWidth - 16;
  static const double _horizontalPadding = 14;
  static const double _barWidth = _width - _horizontalPadding * 2;

  static const double _radius = 16;

  /// The tier the pane draws at: sheen wherever the glass look is on, the
  /// flat fallback where it is off. See the class note for why never frost.
  @visibleForTesting
  static GlassTier get paneTier => adaptiveGlassTier() == GlassTier.solid
      ? GlassTier.solid
      : GlassTier.sheen;

  /// The "12 of 851" line: the constants' size, but never under the TV floor.
  static double get _positionFontSize => math.max(
    GuideLayoutConstants.readoutPositionFontSize,
    AppTypography.fontSizeSm,
  );

  @override
  Widget build(BuildContext context) {
    final band = GuideLineupBand.labelFor(channelNumber);
    final number = (channelNumber ?? '').trim();
    final progress = total <= 1
        ? 0.0
        : (position / (total - 1)).clamp(0.0, 1.0);

    final ink = AppColorScheme.onSurface;
    // Explicit width, because this sits in the fixed-width channel column and
    // the progress bar needs a width to be a fraction of.
    return SizedBox(
      width: _width,
      child: glassPane(
        tier: paneTier,
        reinforced: true,
        cornerRadius: AppColorScheme.isPixel ? 0 : _radius,
        fallbackColor: AppColorScheme.surface.withValues(
          alpha: GlassSettings.reduceTransparency ? 1 : 0.9,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: _horizontalPadding,
          vertical: 12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (band.isNotEmpty)
              Text(
                band.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: ink.withValues(alpha: 0.72),
                  fontSize: GuideLayoutConstants.readoutBandFontSize,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            Text(
              number.isEmpty ? channelName : number,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ink,
                fontSize: GuideLayoutConstants.tier3ReadoutFontSize,
                fontWeight: FontWeight.w700,
                height: 1.05,
              ),
            ),
            if (number.isNotEmpty)
              Text(
                channelName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: ink.withValues(alpha: 0.85),
                  fontSize: GuideLayoutConstants.readoutNameFontSize,
                ),
              ),
            const SizedBox(height: 10),
            // Where in the lineup this is. The bar is the part that reads at a
            // glance while things are moving; the count is for afterwards.
            // Both widths are computed rather than fractional so the bar cannot
            // depend on how the surrounding column happens to be constrained.
            ClipRRect(
              borderRadius: AppRadius.circular(
                GuideLayoutConstants.readoutBarHeight / 2,
              ),
              child: SizedBox(
                width: _barWidth,
                height: GuideLayoutConstants.readoutBarHeight,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    SizedBox(
                      width: _barWidth,
                      height: GuideLayoutConstants.readoutBarHeight,
                      child: ColoredBox(color: AppColorScheme.rangeTrack),
                    ),
                    SizedBox(
                      width: (_barWidth * progress).clamp(2.0, _barWidth),
                      height: GuideLayoutConstants.readoutBarHeight,
                      child: ColoredBox(color: AppColorScheme.rangeProgress),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              // TODO(l10n)
              '${position + 1} of $total',
              maxLines: 1,
              style: TextStyle(
                color: ink.withValues(alpha: 0.72),
                fontSize: _positionFontSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
