import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../widgets/adaptive/adaptive_glass.dart';

/// The overlay family's ground over the live picture, drawn with the glass
/// recipe instead of flat black.
///
/// HIG audit 2026-10-05 H15 (glass audit Part 1 items 1, 8 and 10): the bar's
/// ground was a `Colors.black` gradient over a flat black fill, the one panel
/// over the picture that was not the material every other pane over it now
/// is (the record sheet, the drawer pill, the guide strip, the toast). HIG
/// Materials: "Only use clear Liquid Glass for components that appear over
/// visually rich backgrounds ... such as photos and videos", and "If the
/// underlying content is bright, consider adding a dark dimming layer".
///
/// What it is: the sheen pane's own layers, in its order, as one colour, so
/// a full-width band can wear it (a pane has rounded corners and a hairline
/// all round; the band runs edge to edge and fades in at its top):
///
///  1. [GlassRecipe.sheenTint], the dark blue-black under every sheen pane;
///  2. black at a strength solved below (the pane's scaled fallback colour);
///  3. [GlassRecipe.sheenVeil], the white veil that makes it glass rather
///     than a tint;
///  4. [GlassRecipe.reinforceScrim] when the band carries text the veil alone
///     cannot keep legible (stage 2 and the tray), as `reinforced: true`
///     does on the record sheet;
///  5. [GlassRecipe.highContrastScrim] under Increase Contrast, as every
///     pane does.
///
/// LEGIBILITY IS PINNED, NOT GUESSED. The old ground's strength was tuned on
/// the television over bright pictures (0.55 under the bar, 0.72 at stage 2,
/// 0.82 to 0.92 under the tray: owner, 2026-09-12 and 09-13). Layer 2 is
/// solved so the material lets through exactly as much of a WHITE picture as
/// the flat black did ([groundOverWhite] equals `1 - strength`): white words
/// on it read the same over the brightest scene, where it matters. Over a
/// dark scene it is the glass's lifted blue-black instead of a hole.
///
/// Under Reduce Transparency it is opaque, top fade included: nothing reads
/// through (HIG Accessibility; the audit's "no translucent band").
Color overVideoGround(double strength) {
  if (strength <= 0) return const Color(0x00000000);
  final s = strength.clamp(0.0, 1.0);
  if (GlassSettings.reduceTransparency) {
    var opaque = Color.alphaBlend(
      Color.fromRGBO(0, 0, 0, s),
      GlassRecipe.opaqueSheenTint,
    ).withValues(alpha: 1);
    if (GlassSettings.highContrast) {
      opaque = Color.alphaBlend(GlassRecipe.highContrastScrim, opaque);
    }
    return opaque;
  }
  final target = 1 - s;
  var reinforced = false;
  // The veil's floor: even full black under it lets more of a white picture
  // through than a deep stage needs, which is exactly when the pane recipe
  // reinforces.
  if (groundOverWhite(_layers(1, reinforced: false)) > target) {
    reinforced = true;
  }
  var lo = 0.0;
  var hi = 1.0;
  for (var i = 0; i < 24; i++) {
    final mid = (lo + hi) / 2;
    if (groundOverWhite(_layers(mid, reinforced: reinforced)) > target) {
      lo = mid;
    } else {
      hi = mid;
    }
  }
  var ground = _layers(hi, reinforced: reinforced);
  if (GlassSettings.highContrast) {
    ground = Color.alphaBlend(GlassRecipe.highContrastScrim, ground);
  }
  return ground;
}

/// The recipe's layers 1 to 4 with black at [base] under the veil.
Color _layers(double base, {required bool reinforced}) {
  var c = GlassRecipe.sheenTint;
  c = Color.alphaBlend(Color.fromRGBO(0, 0, 0, base), c);
  c = Color.alphaBlend(GlassRecipe.sheenVeil, c);
  if (reinforced) c = Color.alphaBlend(GlassRecipe.reinforceScrim, c);
  return c;
}

/// How much of a white picture [ground] lets through, 0 to 1: the mean of
/// its three channels drawn over white. A flat black ground at strength `s`
/// gives `1 - s`.
double groundOverWhite(Color ground) {
  final over = Color.alphaBlend(ground, const Color(0xFFFFFFFF));
  return (over.r + over.g + over.b) / 3;
}

/// The same over a black picture: what the ground looks like over a dark
/// scene.
double groundOverBlack(Color ground) {
  final over = Color.alphaBlend(ground, const Color(0xFF000000));
  return (over.r + over.g + over.b) / 3;
}

/// The small readouts over the picture (the tracking timer, the number being
/// dialled) on the record sheet's pane instead of flat black at 62 percent
/// (HIG audit H15): sheen over the moving picture (decision R3), reinforced
/// for the large figures on it, opaque under Reduce Transparency, with the
/// high contrast scrim and border under Increase Contrast. Square under the
/// Pixel theme like every other corner.
Widget overVideoChip({
  Key? key,
  required BuildContext context,
  required Widget child,
  double radius = 14,
}) {
  return KeyedSubtree(
    key: key,
    child: adaptiveGlass(
      context: context,
      overVideo: true,
      reinforced: true,
      cornerRadius: AppColorScheme.isPixel ? 0 : radius,
      fallbackColor: Color.fromRGBO(
        0,
        0,
        0,
        GlassSettings.reduceTransparency ? 1 : 0.62,
      ),
      child: child,
    ),
  );
}
