import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../playback/failure/failure_test_card.dart';
import 'calm_tuning_background.dart';
import 'live_overlay_constants.dart';

/// What the viewer sees while a live channel is coming up, instead of black.
///
/// the owner, 2026-09-20, having got CALM! TV playing at last: *"calm tv plays now
/// but takes a while to load and the screen is black"*, then *"a tuner card
/// like the other ones that says something witty about how your calm is
/// coming?"*
///
/// **A BLACK SCREEN IS NOT A NEUTRAL STATE, it is an ambiguous one.** For the
/// households this is for, black is indistinguishable from a broken
/// television, and the honest answer to "is anything happening" is yes. This
/// card says so, on the same test card picture the two failure surfaces use
/// ([kFailureTestCardAsset]), so a wait and a fault look like members of the
/// same family rather than two unrelated events.
///
/// CALM! IS THE ONE EXCEPTION. the owner, 2026-09-22: the family picture is a grid
/// of crosshairs and calibration wedges, which is exactly right for saying
/// "the machinery is working" and exactly wrong for a channel whose whole
/// point is to be restful. When [isCalm] is true this draws
/// [CalmTuningBackground] instead -- the same brand mark, the same
/// gradient, none of the test-pattern furniture -- so CALM! stops looking
/// like a diagnostic screen without stopping looking like Moon TV.
///
/// WHY THE WAIT IS REAL AND NOT A BUG TO BE FIXED AWAY. Measured 2026-09-20:
/// the Calm masters run from 13 Mbps (calm-cardinal-01) to 49 Mbps
/// (calm-moon-01) of 4K HEVC, passed through untouched by design, so there is
/// a genuine buffer to fill before the first frame. The card covers the wait
/// truthfully rather than pretending it away.
///
/// Deliberately has NO control on it. There is nothing for the viewer to do
/// but wait a moment, and a button that only means "stop waiting" invites a
/// press that makes things worse. Back still leaves, because the host answers
/// Back above this in the tree.
class ChannelTuningNotice extends StatelessWidget {
  /// "N.1 KAAA", or just the name when there is no number.
  final String channelLabel;

  /// True for CALM! TV, which gets its own words. See
  /// [GuideChannel.isCalmChannel]: the server tags the channel, because the
  /// client cannot tell one channel from another by looking.
  final bool isCalm;

  const ChannelTuningNotice({
    super.key,
    required this.channelLabel,
    this.isCalm = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final headline = isCalm ? l10n.calmTuning : l10n.channelTuning(channelLabel);
    final hint = isCalm ? l10n.calmTuningHint : l10n.channelTuningHint;

    return Stack(
      fit: StackFit.expand,
      children: [
        if (isCalm)
          const CalmTuningBackground()
        else
          // Decoration only: the words over it say what is happening
          // (audit D3).
          Image.asset(
            kFailureTestCardAsset,
            excludeFromSemantics: true,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            filterQuality: FilterQuality.medium,
            gaplessPlayback: true,
          ),
        // The generated sky (CalmTuningBackground) leaves its lower band
        // clear -- so, unlike the family's flat 0xCC scrim, this only needs
        // to darken toward the bottom, where the words actually sit, and can
        // leave the glow alone everywhere above that.
        if (isCalm)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xCC000000)],
                stops: [0.5, 1.0],
              ),
            ),
          )
        else
          // The same full scrim ChannelNotPlayingNotice uses, and for the
          // same reason: the failure card's narrow bottom band is sized for
          // two lines at scale 1.0 and overflows at 1.3, which
          // tv_canvas_overflow_test catches. Dimming the whole card holds at
          // every text scale.
          const ColoredBox(
            color: Color(0xCC000000),
            child: SizedBox.expand(),
          ),
        Align(
          // Dead centre for the ordinary card, same as always. Calm's words
          // move down into the sky's clear lower band instead of sitting on
          // top of the glow, which is the whole point of composing the art
          // with room down there.
          alignment: isCalm ? const Alignment(0, 0.72) : Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 96),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  headline,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: LiveOverlayConstants.channelRowFontSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  hint,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: LiveOverlayConstants.bodyFontSize,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
