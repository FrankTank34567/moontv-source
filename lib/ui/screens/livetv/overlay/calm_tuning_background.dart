import 'package:flutter/material.dart';

/// A calm night sky with the brand crescent at its centre, standing in for
/// [kFailureTestCardAsset] behind [ChannelTuningNotice] when CALM! TV is
/// what's coming up.
///
/// the owner, 2026-09-22: the shared test card ([kFailureTestCardAsset]) is a grid
/// of crosshairs and calibration wedges -- exactly right for every OTHER
/// wait, where the point is "the machinery is working, hold on", and exactly
/// wrong for a channel whose whole point is to be restful. Asked for
/// something that keeps the branding but reads as distinctly calm rather
/// than distinctly technical, then asked that it be made with ElevenLabs'
/// image generation rather than hand-drawn.
///
/// [kCalmTuningAsset] was first an ElevenLabs generation. Since 2026-11-16 it
/// is drawn by `tools/make-brand-art.py --only failure` (calm_tuning_bg), so
/// no outside service's terms reach it: the mark's own crescent and moonGrad
/// gradient (cyan easing into violet, tools/moontv_logo.svg) on an indigo to
/// near-black field, with everything the test card has that this one
/// deliberately does not -- no grid, no crosshairs, no tick marks, no wedges.
/// Just the mark, glowing, on a plain dark sky with a few soft stars.
///
/// Deliberately no motion. [PlaybackFailureOverlay]'s whole card family is
/// still on purpose -- nothing loops, pulses or scans -- so there is nothing
/// here Reduce Motion would ever need to turn off.
const String kCalmTuningAsset = 'assets/images/failure/calm_tuning_bg.png';

class CalmTuningBackground extends StatelessWidget {
  const CalmTuningBackground({super.key});

  @override
  Widget build(BuildContext context) {
    // Decoration only: VoiceOver has nothing to say about it (audit D3).
    return Image.asset(
      kCalmTuningAsset,
      excludeFromSemantics: true,
      fit: BoxFit.cover,
      alignment: Alignment.center,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
    );
  }
}
