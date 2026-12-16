import 'dart:ui';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lgw;

import '../theme/glass_settings.dart';
import 'glass_group.dart';
import 'glass_liquid.dart';

export 'glass_group.dart';
export 'glass_liquid.dart';

/// The single visual recipe shared by every glass surface in the app, so
/// Apple TV, desktop and Android TV render the same look at different costs.
class GlassRecipe {
  GlassRecipe._();

  /// White veil laid over the blurred backdrop on frost/liquid tiers.
  static const veil = Color(0x1FFFFFFF);

  /// The veil for a pane whose surface colour is light (a light theme): the
  /// glass darkens instead of whitening, so its content stays legible.
  /// Apple: glass "has no inherent color, and instead takes on colors from
  /// the content directly behind it", and its labels go "darker when the
  /// underlying content is light, and lighter when it's dark". The app has no
  /// per-pixel read of the backdrop from Dart, so the theme surface stands in
  /// for it here and the lens shader does the per-pixel luminosity work.
  static const darkVeil = Color(0x1F000000);

  /// Picks [veil] or [darkVeil] from the fallback surface colour.
  static Color veilFor(Color fallbackColor) =>
      fallbackColor.computeLuminance() > 0.5 ? darkVeil : veil;

  /// The hairline under Increase Contrast: a full white 2 px border. Apple:
  /// the setting "makes elements predominantly black or white and highlights
  /// them with a contrasting border".
  static const hairlineHighContrast = Color(0xE6FFFFFF);
  static const double hairlineWidth = 1;
  static const double hairlineWidthHighContrast = 2;

  /// The close, dark contact shadow under a floating pane. With
  /// [panelShadow] it makes two layers: Apple's glass casts a shadow that
  /// deepens with the size of the element; the ambient one is the depth, the
  /// contact one is the edge sitting on the ground.
  static const contactShadow = BoxShadow(
    color: Color(0x40000000),
    blurRadius: 4,
    offset: Offset(0, 1),
  );

  /// Stronger veil used when no blur backs the surface (web, sheen tier).
  static const webVeil = Color(0x40FFFFFF);
  static const sheenVeil = Color(0x24FFFFFF);

  /// Opacity multiplier applied to the caller's fallback color to form the
  /// translucent base of a sheen pane (lets the background show through).
  static const sheenBaseOpacity = 0.62;

  /// Dark base under every sheen pane; carries the legibility work that the
  /// backdrop blur would otherwise do on frost/liquid tiers.
  static const sheenTint = Color(0x66101620);

  static const hairlineTop = Color(0x59FFFFFF);
  static const hairlineBottom = Color(0x0FFFFFFF);

  static const reinforceScrim = Color(0x73000000);

  /// Sheen base under Reduce Transparency: the pane keeps its tint but stops
  /// showing what is behind it, which is what the setting asks for.
  static const opaqueSheenTint = Color(0xF2101620);

  /// Extra dark scrim laid under the content of every pane when Increase
  /// Contrast is on, so text on glass clears the higher ratio Apple asks for
  /// ("provide a higher contrast color scheme when Increase Contrast is on").
  static const highContrastScrim = Color(0x8C000000);

  static const topHighlight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.35],
    colors: [Color(0x14FFFFFF), Color(0x00FFFFFF)],
  );

  static const panelShadow = BoxShadow(
    color: Color(0x59000000),
    blurRadius: 18,
    offset: Offset(0, 10),
  );

  static const double panelSigma = 14;
}

/// Renders [child] on a glass pane of the requested [tier].
///
/// - [GlassTier.solid]: flat [fallbackColor].
/// - [GlassTier.sheen]: zero-blur fake frost built from a translucent base
///   derived from [fallbackColor], a white veil, a top highlight and a
///   gradient hairline.
/// - [GlassTier.frost]/[GlassTier.liquid]: real backdrop blur (joined to the
///   nearest [BackdropGroup] when [context] is provided) under the same veil,
///   highlight and hairline.
Widget glassPane({
  required GlassTier tier,
  required Color fallbackColor,
  Widget? child,
  double cornerRadius = 12,
  double sigma = GlassRecipe.panelSigma,
  Color? tint,
  Color? veilOverride,
  bool reinforced = false,
  bool shadow = false,
  EdgeInsetsGeometry? padding,
  BuildContext? context,
}) {
  final radius = BorderRadius.circular(cornerRadius);
  final content =
      padding == null ? child : Padding(padding: padding, child: child);

  switch (tier) {
    case GlassTier.solid:
      return DecoratedBox(
        decoration: BoxDecoration(color: fallbackColor, borderRadius: radius),
        child: content,
      );
    case GlassTier.sheen:
      // Scaled-down fallback over a dark tint, under a white veil: keeps the
      // pane legible over bright artwork without any blur to hide it.
      final reduceTransparency = GlassSettings.reduceTransparency;
      final scaled = fallbackColor.withValues(
        alpha: reduceTransparency
            ? (GlassSettings.reduceTransparencyDarkGround ? 0 : fallbackColor.a)
            : fallbackColor.a * GlassRecipe.sheenBaseOpacity,
      );
      final base = Color.alphaBlend(
        scaled,
        reduceTransparency ? GlassRecipe.opaqueSheenTint : GlassRecipe.sheenTint,
      );
      final veil =
          veilOverride ?? (kIsWeb ? GlassRecipe.webVeil : GlassRecipe.sheenVeil);
      final sheenFill = Color.alphaBlend(veil, base);
      return _pane(
        radius: radius,
        cornerRadius: cornerRadius,
        shadow: shadow,
        backdrop: _PresenceBox(color: sheenFill),
        tint: tint,
        reinforced: reinforced,
        content: content,
        bridge: GlassBridgeStyle(
          fill: _bridgeFill(sheenFill, tint, reinforced),
          sigma: 0,
        ),
      );
    case GlassTier.frost:
    case GlassTier.liquid:
      final capped = GlassSettings.capSigmaFor(tier, sigma);
      final frostVeil = veilOverride ?? GlassRecipe.veilFor(fallbackColor);
      Widget frost;
      if (GlassSettings.liquidLook) {
        // The Liquid Glass backdrop: one BackdropFilter whose filter is the
        // blur composed with the lens shader (Impeller), under a veil that
        // follows the surface's brightness. Where the shader cannot run the
        // same layer is the plain blur, so nothing below has to know.
        frost = GlassLensLayer(
          sigma: capped,
          cornerRadius: cornerRadius,
          veil: frostVeil,
          tuning: reinforced
              ? GlassLensTuning.reinforced
              : GlassLensTuning.standard,
          grouped: context != null,
        );
      } else if (GlassSettings.usePackageRenderer) {
        // Package-backed frosted layer. Quality resolves from the app's
        // ambient GlassAdaptiveScope, so panes cheapen under GPU and thermal
        // pressure and recover when the device cools. Settings match the raw
        // path, same veil and sigma with no lens distortion or specular
        // extras, and Moonfin's own highlight, hairline and scrim still draw
        // on top in _pane.
        frost = _CoveredBackdrop(
          veil: veilOverride ?? GlassRecipe.veil,
          backdrop: lgw.GlassContainer(
            shape: lgw.LiquidRoundedRectangle(borderRadius: cornerRadius),
            settings: lgw.LiquidGlassSettings(
              glassColor: veilOverride ?? GlassRecipe.veil,
              blur: capped,
              thickness: 0,
              chromaticAberration: 0,
              saturation: 1.0,
              glowIntensity: 0,
              lightIntensity: 0,
              shadowElevation: 0,
            ),
          ),
        );
      } else {
        final blur = ImageFilter.blur(sigmaX: capped, sigmaY: capped);
        frost = ColoredBox(color: veilOverride ?? GlassRecipe.veil);
        final grouped = context != null && BackdropGroup.of(context) != null;
        frost = _CoveredBackdrop(
          veil: veilOverride ?? GlassRecipe.veil,
          backdrop: grouped
              ? BackdropFilter.grouped(filter: blur, child: frost)
              : BackdropFilter(filter: blur, child: frost),
        );
      }
      return _pane(
        radius: radius,
        cornerRadius: cornerRadius,
        shadow: shadow,
        backdrop: frost,
        tint: tint,
        reinforced: reinforced,
        content: content,
        bridge: GlassBridgeStyle(
          fill: _bridgeFill(frostVeil, tint, reinforced),
          sigma: capped,
        ),
      );
  }
}

/// A frost layer that stands down while its pane is covered
/// ([GlassLensLayer.backdropActive]): the veil alone, no backdrop pass. The
/// liquid look's [GlassLensLayer] does the same for itself.
class _CoveredBackdrop extends StatelessWidget {
  const _CoveredBackdrop({required this.veil, required this.backdrop});

  final Color veil;
  final Widget backdrop;

  @override
  Widget build(BuildContext context) => GlassLensLayer.backdropActive(context)
      ? backdrop
      : ColoredBox(color: veil);
}

/// The colour a group's neck is filled with to match a pane: its base or
/// veil with its tint and reinforce scrim laid over, as the pane stacks them.
Color _bridgeFill(Color base, Color? tint, bool reinforced) {
  var fill = base;
  if (tint != null) fill = Color.alphaBlend(tint, fill);
  if (reinforced) fill = Color.alphaBlend(GlassRecipe.reinforceScrim, fill);
  return fill;
}

/// A flat layer of a pane whose alpha follows [GlassPresence], so a forming
/// pane's tint and scrims thicken with its glass. Whole, it is exactly a
/// [ColoredBox] of [color].
class _PresenceBox extends StatelessWidget {
  const _PresenceBox({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) =>
      ColoredBox(color: GlassPresence.scale(color, GlassPresence.of(context)));
}

/// A pane's content, faded in over the second part of [GlassPresence] so the
/// words arrive after the glass has formed. Whole, it paints its child with
/// no layer at all.
class _PresenceContent extends SingleChildRenderObjectWidget {
  const _PresenceContent({super.child});

  @override
  _RenderPresenceContent createRenderObject(BuildContext context) =>
      _RenderPresenceContent(
        GlassPresence.contentOpacity(GlassPresence.of(context)),
      );

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderPresenceContent renderObject,
  ) {
    renderObject.opacity =
        GlassPresence.contentOpacity(GlassPresence.of(context));
  }
}

class _RenderPresenceContent extends RenderProxyBox {
  _RenderPresenceContent(this._opacity);

  double _opacity;
  set opacity(double value) {
    if (value == _opacity) return;
    final wasWhole = _opacity >= 1;
    _opacity = value;
    if (wasWhole != (value >= 1)) markNeedsCompositingBitsUpdate();
    markNeedsPaint();
  }

  @override
  bool get alwaysNeedsCompositing => child != null && _opacity < 1;

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child == null) return;
    if (_opacity >= 1) {
      layer = null;
      context.paintChild(child!, offset);
      return;
    }
    if (_opacity <= 0) {
      layer = null;
      return;
    }
    layer = context.pushOpacity(
      offset,
      (_opacity * 255).round(),
      super.paint,
      oldLayer: layer as OpacityLayer?,
    );
  }
}

/// The hairline, dimmed with [GlassPresence].
class _PresenceHairline extends StatelessWidget {
  const _PresenceHairline({required this.radius});

  final double radius;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: GlassHairlinePainter(
      radius: radius,
      highContrast: GlassSettings.highContrast,
      opacity: GlassPresence.of(context),
    ),
  );
}

/// The pane's shadow, which deepens with [GlassPresence] as the pane forms.
class _PresenceShadow extends StatelessWidget {
  const _PresenceShadow({
    required this.radius,
    required this.shadows,
    required this.child,
  });

  final BorderRadius radius;
  final List<BoxShadow> shadows;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = GlassPresence.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: p >= 1
            ? shadows
            : [
                for (final s in shadows)
                  s.copyWith(color: GlassPresence.scale(s.color, p)),
              ],
      ),
      child: child,
    );
  }
}

Widget _pane({
  required BorderRadius radius,
  required double cornerRadius,
  required bool shadow,
  required Widget backdrop,
  required Color? tint,
  required bool reinforced,
  required Widget? content,
  required GlassBridgeStyle bridge,
}) {
  final surface = Stack(
    fit: StackFit.passthrough,
    children: [
      Positioned.fill(child: backdrop),
      if (tint != null) Positioned.fill(child: _PresenceBox(color: tint)),
      if (reinforced)
        const Positioned.fill(
          child: _PresenceBox(color: GlassRecipe.reinforceScrim),
        ),
      if (GlassSettings.highContrast)
        const Positioned.fill(
          child: _PresenceBox(color: GlassRecipe.highContrastScrim),
        ),
      if (content != null) _PresenceContent(child: content),
      const Positioned.fill(
        child: IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: GlassRecipe.topHighlight),
          ),
        ),
      ),
      // The specular highlight sits above the content and under the
      // hairline, so a focused pane lights up without washing its text.
      if (GlassSettings.liquidLook)
        Positioned.fill(child: GlassSpecularLayer(cornerRadius: cornerRadius)),
      Positioned.fill(
        child: IgnorePointer(child: _PresenceHairline(radius: cornerRadius)),
      ),
    ],
  );

  final clipped = ClipRRect(borderRadius: radius, child: surface);
  // Joins the nearest GlassGroup, if any, so neighbouring panes merge.
  final Widget pane = !shadow
      ? clipped
      : _PresenceShadow(
          radius: radius,
          shadows: GlassSettings.liquidLook
              ? const [GlassRecipe.contactShadow, GlassRecipe.panelShadow]
              : const [GlassRecipe.panelShadow],
          child: clipped,
        );
  return GlassGroupMember(radius: cornerRadius, style: bridge, child: pane);
}

class GlassHairlinePainter extends CustomPainter {
  const GlassHairlinePainter({
    required this.radius,
    this.highContrast = false,
    this.opacity = 1,
  });

  final double radius;

  /// How far the pane has formed ([GlassPresence]); the line dims with it.
  final double opacity;

  /// Increase Contrast: a solid 2 px white border instead of the faint
  /// gradient hairline.
  final bool highContrast;

  double get strokeWidth => highContrast
      ? GlassRecipe.hairlineWidthHighContrast
      : GlassRecipe.hairlineWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(strokeWidth / 2),
      Radius.circular(radius),
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    if (highContrast) {
      paint.color = GlassPresence.scale(GlassRecipe.hairlineHighContrast, opacity);
    } else {
      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          GlassPresence.scale(GlassRecipe.hairlineTop, opacity),
          GlassPresence.scale(GlassRecipe.hairlineBottom, opacity),
        ],
      ).createShader(rect);
    }
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(GlassHairlinePainter oldDelegate) =>
      oldDelegate.radius != radius ||
      oldDelegate.highContrast != highContrast ||
      oldDelegate.opacity != opacity;
}
