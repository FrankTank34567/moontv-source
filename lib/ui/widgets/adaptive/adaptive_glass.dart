import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/idiom/glass_capability.dart';
import 'still_frame_backed.dart';

/// Whether a real blur has been seen to frost the live video on an Apple TV.
///
/// False until the device check in `.spec/GLASS-AUDIT-PART2-2026-09-24.md`
/// ("The one device check before any real frost goes over live video") has
/// been run on the owner's Apple TV and passed. From the engine source, a Flutter
/// blur reaches an iOS platform view only as a pure `ImageFilter.blur`, and
/// the package renderer's frost is a composed filter, so a frost pane over
/// `moonfin/aether_video` is expected to show the picture unblurred under a
/// 12% veil. Until that is measured, every pane over video draws the sheen
/// tier instead: the glass veil, highlight and hairline with no blur, which
/// is also the variant nearest Apple's "clear glass plus dimming" over media.
///
/// Flip this to true only with the device result in hand.
const bool kFrostOverVideoVerified = false;

/// Full glass over the PAUSED picture (D1, the owner 2026-09-26: "full glass").
///
/// the owner's rule: glass stays off moving video, but a paused picture is a still
/// and may carry glass. The paused picture on Apple TV is the
/// `moonfin/aether_video` platform view, which a Flutter backdrop filter
/// reaches only as a pure blur, never as the composed lens filter. So the
/// paused frame is handed to Flutter as a texture (`StillFrameLayer`,
/// stage 1 of `.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md`), and a pane
/// over the paused picture draws the full tier (blur, and the lens on the
/// liquid tier) exactly while that texture is drawn ([StillFrameBacked]).
/// Without the texture (a capture that found nothing, a frame let go under
/// memory pressure, the picture moving again) it draws the sheen tier like
/// any pane over video (R3).
///
/// The kill switch: false puts every such pane back to sheen, whatever the
/// television does.
const bool kLiquidOverStill = true;

/// The tier [adaptiveGlass] draws at, exposed so tests and the few call sites
/// that paint their own backdrop can agree with it.
///
/// Solid when the glass look is off (a non-glass theme under Interface Style
/// Material). Otherwise the session tier from [GlassSettings], except that a
/// pane [overVideo] never blurs until [kFrostOverVideoVerified], and one over
/// the paused picture ([pictureStill]) blurs only while the paused frame is a
/// Flutter texture ([kLiquidOverStill], [StillFrameBacked]).
///
/// While a panel is open over a paused picture ([PanelOverPictureOpen]),
/// every pane that does not say [overVideo] is taken to be over the paused
/// picture: full glass over the still, sheen once the picture moves.
GlassTier adaptiveGlassTier({bool overVideo = false, bool pictureStill = false}) {
  if (!GlassCapability.glassLookActive) return GlassTier.solid;
  final tier = GlassSettings.tier;
  final overStill =
      pictureStill || (!overVideo && PanelOverPictureOpen.isOpen);
  if (!overVideo && !overStill) return tier;
  final verified = overStill
      ? kLiquidOverStill && StillFrameBacked.isBacked
      : kFrostOverVideoVerified;
  if (!verified && (tier == GlassTier.frost || tier == GlassTier.liquid)) {
    return GlassTier.sheen;
  }
  return tier;
}

/// Renders [child] on a glass pane when the glass look applies (Apple idiom,
/// leanback Apple styling, or the glass theme on any platform), at the tier
/// resolved for this device: frost or liquid blur on capable hardware,
/// zero-blur sheen on TV boxes and web, flat [fallbackColor] otherwise.
///
/// Reduce Transparency and Increase Contrast are handled inside `glassPane`:
/// the first drops the tier to a near-opaque sheen, the second lays the high
/// contrast scrim under the content.
///
/// [reinforced] adds the dark scrim for a pane that has to hold text over a
/// bright or moving picture. [shadow] drops the panel shadow under it.
/// [overVideo] marks a pane that sits over the live video platform view; see
/// [kFrostOverVideoVerified] for why that pins it to sheen. [pictureStill]
/// says the video behind it is paused (a still frame), which the owner's rule
/// allows glass over; see [kLiquidOverStill] for when it gets it.
///
/// Pass [context] where available so real blurs join the surrounding
/// [BackdropGroup] and share a single backdrop pass.
Widget adaptiveGlass({
  required Widget child,
  required Color fallbackColor,
  double cornerRadius = 16,
  double blur = 16,
  Color? tint,
  bool reinforced = false,
  bool shadow = false,
  bool overVideo = false,
  bool pictureStill = false,
  BuildContext? context,
}) {
  return glassPane(
    tier: adaptiveGlassTier(overVideo: overVideo, pictureStill: pictureStill),
    fallbackColor: fallbackColor,
    cornerRadius: cornerRadius,
    sigma: blur,
    tint: tint,
    reinforced: reinforced,
    shadow: shadow,
    context: context,
    child: child,
  );
}
