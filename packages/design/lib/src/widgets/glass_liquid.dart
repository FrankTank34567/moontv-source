import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import '../theme/glass_settings.dart';
import '../theme/system_accessibility.dart';

/// The Liquid Glass layers every pane shares (2026-09-26, see
/// `.spec/LIQUID-GLASS-2026-09-26.md`). `glassPane` composes them; nothing
/// else should build them directly.
///
/// What Apple's material does and which layer does it here:
///
///  * lensing at the rim ("the primary way Liquid Glass visually defines
///    itself"): [GlassLensLayer], a backdrop shader on Impeller;
///  * luminosity adaptation ("adjusts the luminosity of background
///    content"): the same shader;
///  * a specular highlight that answers light and interaction ("the
///    material illuminates from within" when touched): [GlassSpecularLayer],
///    drawn in Dart so it works on every tier and brightens on focus;
///  * focus: [GlassFocusScope], set by the app's focus halo, read by the
///    highlight.
///
/// The blur, veil, hairline, scrims and shadow stay in `glass_recipe.dart`.

/// Where the light sits: up and to the left, the same corner Apple's
/// highlights favour and the one the app's [FocusElevation.illumination]
/// already lights from. A unit vector pointing from the light into the pane.
const Offset glassLightDirection = Offset(0.5, 0.8660254);

/// The one lens shader program, loaded once at start-up.
class GlassLens {
  GlassLens._();

  static const String assetPath =
      'packages/moonfin_design/shaders/glass_lens.frag';

  static ui.FragmentProgram? _program;
  static bool _loading = false;
  static Object? _loadError;

  /// Test hook: forces the answer to "may the shader filter run here".
  /// Null asks dart:ui, which says yes only under Impeller.
  @visibleForTesting
  static bool? shaderFilterSupportedOverride;

  /// Whether dart:ui can take a fragment shader as an image filter on this
  /// backend. True under Impeller (the tvOS engine is Impeller only:
  /// `slimpeller = true` in its args.gn), false under Skia and in tests.
  static bool get shaderFilterSupported =>
      shaderFilterSupportedOverride ?? ui.ImageFilter.isShaderFilterSupported;

  /// Whether the program has loaded.
  static bool get ready => _program != null;

  /// Why the last load failed, for the diagnostic report. Null when it has
  /// not failed.
  static Object? get loadError => _loadError;

  /// Whether a pane built now would lens: the look is on, the backend can
  /// run the filter and the program is loaded.
  static bool get available =>
      GlassSettings.lensActive && shaderFilterSupported && ready;

  /// Loads the program. Safe to call more than once and never throws: a
  /// pane without the lens is still a pane.
  static Future<void> warmUp() async {
    if (_program != null || _loading) return;
    if (!shaderFilterSupported) return;
    _loading = true;
    try {
      _program = await ui.FragmentProgram.fromAsset(assetPath);
      _loadError = null;
    } catch (e) {
      _loadError = e;
    } finally {
      _loading = false;
    }
  }

  /// Test hook: a load that failed with [error].
  @visibleForTesting
  static set debugLoadError(Object? error) => _loadError = error;

  @visibleForTesting
  static void resetForTest() {
    _program = null;
    _loading = false;
    _loadError = null;
    shaderFilterSupportedOverride = null;
  }

  /// A fresh shader from the program, or null when the lens cannot run.
  static ui.FragmentShader? newShader() => available ? _program!.fragmentShader() : null;
}

/// How strongly a pane lenses. Apple gives no numbers; these were picked so
/// the rim reads as a bent edge at ten feet without turning text near the
/// edge to soup. The band is in logical pixels.
class GlassLensTuning {
  const GlassLensTuning({
    this.band = 14,
    this.strength = 0.55,
    this.compression = 0.6,
    this.rimTint = 0.5,
  });

  final double band;
  final double strength;
  final double compression;
  final double rimTint;

  static const GlassLensTuning standard = GlassLensTuning();

  /// For a pane over a bright, busy picture: the same lens, harder
  /// luminosity compression.
  static const GlassLensTuning reinforced =
      GlassLensTuning(compression: 0.85);
}

/// The backdrop of a liquid pane: one [BackdropFilter] whose filter is the
/// blur composed with the lens shader, under the veil.
///
/// One backdrop read per pane per frame, the same as the flat frost had; the
/// lens is a second fragment pass over that read, not a second read. When
/// the shader cannot run (Skia, tests, the adaptive throttle at minimal, or
/// a failed load) the layer is the plain blur and [usesShader] is false, so
/// the pane degrades to the earlier frost rather than to nothing.
///
/// A covered pane builds no backdrop at all: while its subtree's tickers are
/// off ([TickerMode], which the Navigator turns off for every route under an
/// opaque one, and `Visibility` for a hidden child it keeps) the layer is
/// only its veil, holds no shader, and is not counted in [livePanes]. The
/// device report of 2026-09-26 read `panes=3..44` while the live picture was
/// up: the home screen's panes, still mounted under the player route. They
/// come back as glass the frame their route is uncovered.
class GlassLensLayer extends StatefulWidget {
  const GlassLensLayer({
    super.key,
    required this.sigma,
    required this.cornerRadius,
    required this.veil,
    this.tuning = GlassLensTuning.standard,
    this.grouped = false,
  });

  /// Blur sigma, already capped by the caller.
  final double sigma;

  /// Corner radius in logical pixels; the shader gets it in physical pixels.
  final double cornerRadius;

  /// The veil laid over the filtered backdrop.
  final Color veil;

  final GlassLensTuning tuning;

  /// Join the nearest [BackdropGroup] so sibling panes share one read.
  final bool grouped;

  /// How many lens layers are drawing a backdrop right now (for the probe):
  /// in the tree and not covered ([backdropActive]).
  static int get livePanes => _live;
  static int _live = 0;

  /// Whether a layer at [context] may read the backdrop: false while its
  /// subtree's tickers are off, which is how Flutter marks a route covered
  /// by an opaque one and a child `Visibility` keeps but hides. Such a pane
  /// is not on screen, so a backdrop pass there is work nobody sees.
  static bool backdropActive(BuildContext context) =>
      TickerMode.valuesOf(context).enabled;

  @override
  State<GlassLensLayer> createState() => _GlassLensLayerState();
}

class _GlassLensLayerState extends State<GlassLensLayer> {
  ui.FragmentShader? _shader;

  /// Whether this layer is drawing its backdrop: counted in
  /// [GlassLensLayer.livePanes] and reported to the probe.
  bool _active = false;

  /// Whether this layer is running the lens shader.
  bool get usesShader => _shader != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _setActive(GlassLensLayer.backdropActive(context));
  }

  void _setActive(bool active) {
    if (active == _active) return;
    _active = active;
    if (active) {
      _shader ??= GlassLens.newShader();
      GlassLensLayer._live++;
      GlassSettings.onLiquidPaneMounted
          ?.call(GlassLensLayer._live, lens: usesShader);
    } else {
      GlassLensLayer._live--;
      GlassSettings.onLiquidPaneUnmounted?.call(GlassLensLayer._live);
      _shader?.dispose();
      _shader = null;
    }
  }

  @override
  void dispose() {
    _setActive(false);
    super.dispose();
  }

  ui.ImageFilter _filter(BuildContext context, double presence) {
    // A pane forming or dissolving (GlassPresence below 1) bends and blurs
    // less: Apple's glass appears "by gradually modulating the light bending
    // and lensing", not by fading.
    final sigma = widget.sigma * presence;
    final blur = ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma);
    final shader = _shader;
    if (shader == null) return blur;
    final dpr = MediaQuery.maybeDevicePixelRatioOf(context) ??
        View.of(context).devicePixelRatio;
    final t = widget.tuning;
    // Slots 0 and 1 are uSize, which the engine fills with the texture size.
    shader
      ..setFloat(0, 0)
      ..setFloat(1, 0)
      ..setFloat(2, widget.cornerRadius * dpr)
      ..setFloat(3, t.band * dpr)
      ..setFloat(4, t.strength * presence)
      ..setFloat(5, t.compression * presence)
      ..setFloat(6, glassLightDirection.dx)
      ..setFloat(7, glassLightDirection.dy)
      ..setFloat(8, t.rimTint * presence)
      ..setFloat(9, 0);
    try {
      return ui.ImageFilter.compose(
        outer: ui.ImageFilter.shader(shader),
        inner: blur,
      );
    } catch (_) {
      // The contract check failed (it should not: the shader declares uSize
      // first and one sampler). Blur alone rather than no pane.
      return blur;
    }
  }

  @override
  Widget build(BuildContext context) {
    final presence = GlassPresence.of(context);
    final veil = _LensVeil(
      color: GlassPresence.scale(widget.veil, presence),
      usesShader: usesShader,
    );
    if (!_active) return veil;
    final filter = _filter(context, presence);
    final grouped = widget.grouped && BackdropGroup.of(context) != null;
    return grouped
        ? BackdropFilter.grouped(filter: filter, child: veil)
        : BackdropFilter(filter: filter, child: veil);
  }
}

/// The veil box, carrying [usesShader] so a test or the probe can read what
/// the layer is really doing.
class _LensVeil extends StatelessWidget {
  const _LensVeil({required this.color, required this.usesShader});

  final Color color;
  final bool usesShader;

  @override
  Widget build(BuildContext context) => ColoredBox(color: color);
}

/// Reads whether the lens layer under [element] is running the shader.
@visibleForTesting
bool glassLensLayerUsesShader(Element lensLayerElement) {
  bool found = false;
  lensLayerElement.visitChildren((child) {
    final w = child.widget;
    if (w is _LensVeil) found = w.usesShader;
  });
  return found;
}

/// How far the panes inside it have formed, from 0 (not there) to 1 (a whole
/// pane). Every layer of a pane reads it: the blur and the lens scale with
/// it, the veil, tint and scrims thin with it, the highlight and hairline
/// dim with it and the content fades in over its second half. So a pane
/// that appears inside one condenses out of the backdrop rather than
/// fading in as a flat sheet, which is how Apple describes glass
/// appearing ("gradually modulating the light bending and lensing").
///
/// Absent, a pane is whole (1). [GlassMorph] and [GlassPresenceTransition]
/// set it; both leave it at 1 under Reduce Motion and on the looks that are
/// not Liquid Glass.
class GlassPresence extends InheritedWidget {
  const GlassPresence({super.key, required this.value, required super.child});

  final double value;

  static double of(BuildContext context) =>
      (context.dependOnInheritedWidgetOfExactType<GlassPresence>()?.value ??
              1.0)
          .clamp(0.0, 1.0);

  /// [color] with its alpha scaled by [presence]. The same colour object
  /// when whole, so a whole pane is exactly the pane it was.
  static Color scale(Color color, double presence) => presence >= 1
      ? color
      : color.withValues(alpha: color.a * presence.clamp(0.0, 1.0));

  /// How opaque a pane's content is at [presence]: nothing for the first
  /// third, while the glass condenses, then up to whole.
  static double contentOpacity(double presence) =>
      ((presence - 0.35) / 0.65).clamp(0.0, 1.0);

  @override
  bool updateShouldNotify(GlassPresence oldWidget) => oldWidget.value != value;
}

/// Drives [GlassPresence] from a route or other animation, so a dialog or a
/// panel that opens over the screen forms its glass as it arrives and
/// dissolves it as it leaves. Under Reduce Motion, or on a look that is not
/// Liquid Glass, it is only [child]: the pane is simply there.
class GlassPresenceTransition extends StatelessWidget {
  const GlassPresenceTransition({
    super.key,
    required this.animation,
    required this.child,
  });

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!GlassSettings.liquidLook || GlassSettings.reduceMotion) return child;
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) => GlassPresence(
        value: Curves.easeOut.transform(animation.value.clamp(0.0, 1.0)),
        child: child!,
      ),
    );
  }
}

/// Tells the panes inside it that they are focused, so their highlight
/// brightens. The app's focus halo sets it; a pane that is not inside a
/// focusable never sees one and stays at rest.
class GlassFocusScope extends InheritedWidget {
  const GlassFocusScope({
    super.key,
    required this.focused,
    required super.child,
  });

  final bool focused;

  static bool of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<GlassFocusScope>()
          ?.focused ??
      false;

  @override
  bool updateShouldNotify(GlassFocusScope oldWidget) =>
      oldWidget.focused != focused;
}

/// The specular highlight: a light-facing arc along the rim and a soft bloom
/// in the lit corner. At rest it is faint; on focus it brightens (Apple: the
/// material "illuminates from within" on interaction). The change is
/// animated over [GlassSettings.motionDuration], which Reduce Motion makes
/// zero, so the highlight still tells focus but no longer moves.
///
/// Reduce Bright Effects and Dim Flashing Lights damp it the way they damp
/// the focus illumination, since it is the same kind of bright sweep.
class GlassSpecularLayer extends StatelessWidget {
  const GlassSpecularLayer({
    super.key,
    required this.cornerRadius,
    this.focusedOverride,
  });

  final double cornerRadius;

  /// Test hook and escape hatch: null reads [GlassFocusScope].
  final bool? focusedOverride;

  /// Highlight strength at rest and when focused.
  static const double restIntensity = 0.35;
  static const double focusIntensity = 1.0;

  static bool get _damped =>
      SystemAccessibility.reduceBrightEffects ||
      SystemAccessibility.dimFlashingLights;

  @override
  Widget build(BuildContext context) {
    final focused = focusedOverride ?? GlassFocusScope.of(context);
    final target =
        (focused ? focusIntensity : restIntensity) * GlassPresence.of(context);
    final duration = GlassSettings.motionDuration;
    return IgnorePointer(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(end: target),
        duration: duration,
        curve: Curves.easeOut,
        builder: (context, intensity, _) => CustomPaint(
          painter: GlassSpecularPainter(
            radius: cornerRadius,
            intensity: _damped ? intensity * 0.5 : intensity,
          ),
        ),
      ),
    );
  }
}

/// Paints the highlight. Two strokes and one blob, no filters.
class GlassSpecularPainter extends CustomPainter {
  const GlassSpecularPainter({required this.radius, required this.intensity});

  final double radius;

  /// 0 to 1: how lit the pane is right now.
  final double intensity;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rect = Offset.zero & size;
    final r = math.min(radius, math.min(size.width, size.height) / 2);
    final rrect = RRect.fromRectAndRadius(rect.deflate(0.75), Radius.circular(r));

    // The light comes from up-left, so the arc is brightest there and fades
    // to nothing on the far side: a sweep centred on the pane.
    final lightAngle = math.atan2(-glassLightDirection.dy, -glassLightDirection.dx);
    final arcAlpha = (0.18 + 0.52 * intensity).clamp(0.0, 1.0);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 + 1.0 * intensity
      ..shader = SweepGradient(
        center: Alignment.center,
        startAngle: 0,
        endAngle: math.pi * 2,
        transform: GradientRotation(lightAngle - math.pi / 2),
        colors: [
          const Color(0x00FFFFFF),
          Color.fromRGBO(255, 255, 255, arcAlpha),
          const Color(0x00FFFFFF),
          const Color(0x00FFFFFF),
          const Color(0x00FFFFFF),
        ],
        stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
      ).createShader(rect);
    canvas.drawRRect(rrect, arc);

    // The bloom: a soft pool of light in the lit corner.
    final bloomAlpha = (0.05 + 0.13 * intensity).clamp(0.0, 1.0);
    final bloomCentre = Offset(size.width * 0.18, size.height * 0.1);
    final bloomRadius = math.max(size.width, size.height) * 0.45;
    final bloom = Paint()
      ..shader = RadialGradient(
        colors: [
          Color.fromRGBO(255, 255, 255, bloomAlpha),
          const Color(0x00FFFFFF),
        ],
      ).createShader(Rect.fromCircle(center: bloomCentre, radius: bloomRadius));
    canvas.save();
    canvas.clipRRect(rrect);
    canvas.drawRect(rect, bloom);
    canvas.restore();
  }

  @override
  bool shouldRepaint(GlassSpecularPainter oldDelegate) =>
      oldDelegate.radius != radius || oldDelegate.intensity != intensity;
}
