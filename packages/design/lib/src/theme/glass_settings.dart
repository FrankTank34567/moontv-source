import 'package:liquid_glass_widgets/liquid_glass_widgets.dart'
    show GlassQuality;

import 'theme_registry.dart';

/// Rendering tier for glass surfaces, from richest to cheapest.
///
/// [liquid] and [frost] draw a real backdrop blur. [sheen] fakes the frosted
/// look with translucent tints, a hairline and a top highlight, using no blur
/// at all, which keeps it cheap on weak GPUs such as Android TV boxes running
/// Skia. [solid] is the flat fallback used by non-glass themes.
enum GlassTier { liquid, frost, sheen, solid }

/// Session-wide glass configuration for the design package.
///
/// The design package cannot see platform detection or user preferences, so
/// the app resolves the tier (GlassCapability.apply) at startup and on every
/// Glass Quality or interface-style change, then pushes it here, following
/// the same convention as ThemeRegistry.active.
class GlassSettings {
  GlassSettings._();

  // GPU cost of BackdropFilter scales with sigma while perceived frost
  // barely changes above 18, so both blur tiers share the same ceiling.
  static const double liquidSigmaCap = 18;
  static const double frostSigmaCap = 18;

  static GlassTier tier = GlassTier.solid;

  /// Settings > Accessibility > Display > Reduce Transparency, read natively
  /// on Apple TV and pushed by GlassCapability.apply, which then resolves the
  /// tier to [GlassTier.sheen] so no surface blurs what sits behind it.
  /// glassPane also reads it directly to make sheen panes near-opaque, since
  /// the setting asks for less see-through, not merely less blur.
  static bool reduceTransparency = false;

  /// Under [reduceTransparency], draw a sheen pane on the dark glass ground
  /// alone ([GlassRecipe.opaqueSheenTint] under the veil) instead of on the
  /// caller's fallback colour at full strength.
  ///
  /// Set by GlassCapability.apply on iPhone and iPad only (HIG audit
  /// 2026-10-05, H5). There the normal tier is liquid, which never shows the
  /// fallback, so the fallbacks are mid-greys (the navbar colour preference,
  /// the guide's filter strip) that nobody had seen. Drawn opaque under
  /// Reduce Transparency they turned the tab bar into a light grey slab with
  /// its labels at 2.9:1 and the selected one at 1.6:1, measured on the iOS
  /// 27 simulator against 8.1:1 and 5.7:1 on the glass. The opaque form of a
  /// dark glass pane is dark. The Apple TV leaves this false: its sheen tier
  /// always shows the fallback, so its look under the setting is unchanged.
  static bool reduceTransparencyDarkGround = false;

  /// Settings > Accessibility > Display > Increase Contrast, mirrored from
  /// AccessibilityFeatures.highContrast by GlassCapability.apply so the
  /// design package, which has no BuildContext at its call sites, can raise
  /// scrim opacity under every pane.
  static bool highContrast = false;

  /// Whether the root GlassBackdrop may animate. The app leaves it off on
  /// every tier because the drift redraws the full-screen bloom stack each
  /// frame, which was a major thermal cost.
  static bool animatedBackdrop = false;

  /// When true, blur tiers delegate the frosted layer of every pane to the
  /// liquid_glass_widgets renderer instead of a raw BackdropFilter, with
  /// quality governed by the app's GlassAdaptiveScope. Pushed by
  /// GlassCapability.apply, like [tier]. Sheen and solid always stay on the
  /// hand-rolled path because zero blur is cheaper than anything the
  /// package offers.
  static bool usePackageRenderer = false;

  /// The adaptive scope's settled quality, pushed by the app whenever the
  /// scope steps up or down. Only meaningful while [usePackageRenderer] is
  /// true. Lets sigma caps and the root backdrop track device pressure.
  static GlassQuality packageQuality = GlassQuality.standard;

  /// Settings > Accessibility > Motion > Reduce Motion, mirrored by the app
  /// (GlassCapability.apply reads the dispatcher's `reduceMotion` bit, the
  /// one Apple platforms set, as well as `disableAnimations`). While it is on
  /// the specular highlight still changes with focus but stops animating:
  /// Apple says Reduce Motion "decreases the intensity of some effects and
  /// disables any elastic properties" (WWDC25 219).
  static bool reduceMotion = false;

  /// How long a glass highlight may take to change. Zero under Reduce Motion.
  static Duration get motionDuration =>
      reduceMotion ? Duration.zero : const Duration(milliseconds: 180);

  /// How long a pane takes to form out of, or melt back into, its
  /// neighbour (`GlassMorph`). Zero under Reduce Motion, which Apple says
  /// "disables any elastic properties": the pane is simply there, a cut.
  static Duration get morphDuration =>
      reduceMotion ? Duration.zero : const Duration(milliseconds: 280);

  /// The internal kill switch for the Liquid Glass look. Code only: there is
  /// no viewer toggle for it (the owner, 2026-09-26, decision D6: "Liquid Glass
  /// should be the setting when 'glass' is selected as the look in the app
  /// settings"). The viewer's choice is the look itself; see [liquidLook].
  /// This stays so the look can be switched off in one place if the
  /// television says no, and as a test hook. The adaptive throttle does not
  /// use it: under GPU pressure only the lens pass drops ([lensActive]).
  static bool liquidGlass = true;

  /// Whether the Liquid Glass look is on right now: the active look is Glass
  /// ([ThemeSpec.isGlass], the Glass theme or a custom theme built on it)
  /// and the kill switch is on. What it adds: edge lensing through the design
  /// package's own backdrop shader, a light-aware specular highlight that
  /// brightens on focus, luminosity adaptation, the two-layer shadow, panes
  /// that merge with their neighbours inside a `GlassGroup`, and panes that
  /// form and dissolve (`GlassMorph`, `GlassPresence`) instead of popping.
  ///
  /// Every other look (Moonfin, Neon Pulse, 8-Bit Hero) keeps the surfaces it
  /// had: on Apple TV that is the earlier flat frost (package renderer or raw
  /// blur under a white veil), elsewhere whatever that look drew before.
  /// Read at build time, so a change of look reaches every pane on the
  /// rebuild the theme change already causes.
  static bool get liquidLook => liquidGlass && ThemeRegistry.active.isGlass;

  /// Whether the lens shader may run: the liquid look is on and the adaptive
  /// scope has not throttled to minimal. Under the throttle the pane keeps
  /// its blur, highlight and hairline and drops only the lens pass, which is
  /// the one extra GPU pass the look adds.
  static bool get lensActive =>
      liquidLook &&
      !(usePackageRenderer && packageQuality == GlassQuality.minimal);

  /// Called when a liquid pane (one that draws a real backdrop pass) enters
  /// or leaves the tree, with the number now live. The app's MTV-GLASS probe
  /// hangs off this in profile and debug builds; the design package itself
  /// never logs.
  static void Function(int livePanes, {required bool lens})? onLiquidPaneMounted;
  static void Function(int livePanes)? onLiquidPaneUnmounted;

  /// Called when a `GlassGroup` starts drawing its merge bridges with a real
  /// backdrop pass (the one extra pass grouping may cost), with how many
  /// such bridge layers are now live. The MTV-GLASS probe samples frame cost
  /// from it the same way it does for a pane.
  static void Function(int liveBackdropBridges)? onGlassBridgeMounted;

  /// True when the current tier renders a real BackdropFilter.
  static bool get blursBackdrop =>
      tier == GlassTier.liquid || tier == GlassTier.frost;

  /// True when the root GlassBackdrop should collapse its bloom stack into a
  /// single gradient pass. Always on sheen, and under the package renderer
  /// once the adaptive scope has throttled down to minimal, since a device
  /// under pressure shouldn't pay for six full-screen draws either.
  static bool get cheapBackdrop =>
      tier == GlassTier.sheen ||
      (usePackageRenderer && packageQuality == GlassQuality.minimal);

  /// Clamps a requested blur sigma to the current tier's budget.
  static double capSigma(double requested) => capSigmaFor(tier, requested);

  /// Sigma ceiling once the adaptive scope has throttled to minimal. Keeps
  /// the raw BackdropFilter call sites (toolbars, media bar, detail scrims)
  /// under the same pressure response as package-rendered panes without
  /// touching those call sites, since they all clamp through [capSigma].
  static const double minimalSigmaCap = 10;

  static double capSigmaFor(GlassTier tier, double requested) {
    switch (tier) {
      case GlassTier.liquid:
      case GlassTier.frost:
        final tierCap =
            tier == GlassTier.liquid ? liquidSigmaCap : frostSigmaCap;
        final throttled =
            usePackageRenderer && packageQuality == GlassQuality.minimal;
        final cap = throttled && minimalSigmaCap < tierCap
            ? minimalSigmaCap
            : tierCap;
        return requested > cap ? cap : requested;
      case GlassTier.sheen:
      case GlassTier.solid:
        return 0;
    }
  }

  /// Sigma for decorative blurs of a widget's own image, where the blur is
  /// part of the artwork treatment. Blur tiers get the normal cap; sheen
  /// keeps a reduced blur instead of dropping the effect, because these
  /// images look broken when shown sharp.
  static double decorativeSigma(double requested) {
    if (blursBackdrop) return capSigma(requested);
    return requested > 12 ? 12 : requested;
  }
}
