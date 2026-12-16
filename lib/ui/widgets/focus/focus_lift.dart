import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'focus_theme.dart';
import 'viewer_focus_color.dart';

/// The tvOS focus treatment for a control that owns its own [Focus] and
/// draws its own box: lift, illumination, and the ring only when it is
/// wanted.
///
/// [FocusableWrapper] does exactly this for the controls it wraps. The nav
/// pill entries, the settings tiles and the segmented control each own their
/// focus node and key handling, so they cannot be wrapped; they used to show
/// focus by filling themselves solid white and turning their content black,
/// with no lift and no light. This is the wrapper's visual half on its own,
/// so those controls speak the same focus language as the rest of the app:
///
///  * **Lift.** The box scales up by [FocusTheme.scale] around its centre,
///    painted rather than laid out, so nothing around it moves. See
///    [maxGrowth] for a box too wide to take the whole lift.
///  * **Illumination.** [FocusTheme.illuminationOverlay] over the child, the
///    half of Apple's focus model that still reads on a black ground.
///  * **Ring.** [FocusTheme.outlineBorder], so it appears only when
///    [FocusTheme.showOutline] says so (Increase Contrast, Button Shapes,
///    Differentiate Without Colour, the outline preference, or a theme whose
///    ring is its identity), in the viewer's own focus colour.
///  * **Reduce Motion.** The lift still happens; it arrives in one frame
///    ([FocusTheme.durationFor]).
class FocusLift extends StatelessWidget {
  const FocusLift({
    super.key,
    required this.focused,
    required this.child,
    this.radius = FocusTheme.defaultBorderRadius,
    this.ringColor,
    this.maxGrowth,
    this.card = false,
    this.illuminate = true,
  });

  /// Whether the control is showing focus right now. Callers pass the value
  /// already gated to D-pad and keyboard input where they gate it.
  final bool focused;

  final Widget child;

  /// Corner radius of the illumination and the ring. Square under the Pixel
  /// theme, through [AppRadius].
  final double radius;

  /// The ring colour. Null is the viewer's Focus Border Color.
  final Color? ringColor;

  /// The most the box may grow past its own edge on each side, in logical
  /// pixels, or null for the full [FocusTheme.scale].
  ///
  /// A settings row is as wide as the panel less a 12 px margin, and the
  /// panel clips. Lifted by 10% it would grow about 28 px each side and be
  /// cut off by the panel's own edge, so a row lifts only as far as its
  /// margin allows. The illumination is unchanged, and it is the part that
  /// carries focus on a dark ground.
  final double? maxGrowth;

  /// Poster and thumbnail cards take the gentler card illumination.
  final bool card;

  /// False for a control that already lights itself some other way.
  final bool illuminate;

  @override
  Widget build(BuildContext context) {
    // On a phone or tablet, focus shows only while a keyboard is in use
    // (FocusTheme.visible); a television always shows it.
    final showing = FocusTheme.visible(context, focused);
    final ring = FocusTheme.outlineBorder(
      isFocused: showing,
      color: ringColor ?? viewerFocusColor(),
    );
    final lit = Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        child,
        if (illuminate)
          ?FocusTheme.illuminationOverlay(
            isFocused: showing,
            radius: radius,
            card: card,
          ),
        if (ring != null)
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                key: focusLiftRingKey,
                decoration: BoxDecoration(
                  borderRadius: AppRadius.circular(radius),
                  border: ring,
                ),
              ),
            ),
          ),
      ],
    );
    final target = card ? FocusTheme.cardScale : FocusTheme.scale;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: showing ? 1.0 : 0.0),
      duration: FocusTheme.durationFor(context),
      curve: Curves.easeOut,
      builder: (context, t, child) => _LiftPaint(
        progress: t,
        maxScale: target,
        maxGrowth: maxGrowth,
        child: child,
      ),
      child: lit,
    );
  }
}

/// The ring [FocusLift] draws when [FocusTheme.showOutline] is on. Exposed so
/// a test can find it without reaching into the widget's private tree.
const focusLiftRingKey = ValueKey<String>('focus_lift_ring');

class _LiftPaint extends SingleChildRenderObjectWidget {
  const _LiftPaint({
    required this.progress,
    required this.maxScale,
    required this.maxGrowth,
    super.child,
  });

  final double progress;
  final double maxScale;
  final double? maxGrowth;

  @override
  RenderFocusLift createRenderObject(BuildContext context) => RenderFocusLift(
    progress: progress,
    maxScale: maxScale,
    maxGrowth: maxGrowth,
  );

  @override
  void updateRenderObject(BuildContext context, RenderFocusLift renderObject) {
    renderObject
      ..progress = progress
      ..maxScale = maxScale
      ..maxGrowth = maxGrowth;
  }
}

/// Paints its child scaled about its centre by [currentScale]. Layout, hit
/// testing and every neighbour are untouched; only the paint grows.
class RenderFocusLift extends RenderProxyBox {
  RenderFocusLift({
    required double progress,
    required double maxScale,
    double? maxGrowth,
  }) : _progress = progress,
       _maxScale = maxScale,
       _maxGrowth = maxGrowth;

  double _progress;
  set progress(double value) {
    if (value == _progress) return;
    _progress = value;
    markNeedsPaint();
  }

  double _maxScale;
  set maxScale(double value) {
    if (value == _maxScale) return;
    _maxScale = value;
    markNeedsPaint();
  }

  double? _maxGrowth;
  set maxGrowth(double? value) {
    if (value == _maxGrowth) return;
    _maxGrowth = value;
    markNeedsPaint();
  }

  /// The scale a fully focused box reaches here: [FocusTheme.scale], or less
  /// when [FocusLift.maxGrowth] caps it for this box's width.
  double get fullScale {
    final cap = _maxGrowth;
    if (cap == null || !hasSize) return _maxScale;
    final width = size.width;
    if (width <= 0) return _maxScale;
    final capped = 1.0 + (2 * cap) / width;
    return capped < _maxScale ? capped : _maxScale;
  }

  /// The scale being painted this frame.
  double get currentScale => 1.0 + (fullScale - 1.0) * _progress;

  Matrix4 _transform() {
    final s = currentScale;
    final cx = size.width / 2;
    final cy = size.height / 2;
    return Matrix4.identity()
      ..translateByDouble(cx, cy, 0, 1)
      ..scaleByDouble(s, s, 1, 1)
      ..translateByDouble(-cx, -cy, 0, 1);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child == null) return;
    if (currentScale == 1.0) {
      layer = null;
      super.paint(context, offset);
      return;
    }
    layer = context.pushTransform(
      needsCompositing,
      offset,
      _transform(),
      super.paint,
      oldLayer: layer is TransformLayer ? layer! as TransformLayer : null,
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    if (currentScale != 1.0) transform.multiply(_transform());
  }
}
