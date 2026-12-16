import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../widgets/focus/focus_lift.dart' show focusLiftRingKey;
import '../../../../widgets/focus/focus_theme.dart';
import '../../../../widgets/focus/viewer_focus_color.dart';

/// The guide's focus lift: the poster lift ([FocusTheme.cardScale]) for a
/// cell that is much wider than it is tall.
///
/// [FocusLift] scales a box uniformly about its centre, so a box's growth is
/// set by its WIDTH. A guide cell is a strip: a two hour programme is several
/// hundred points wide and only a row tall, and a channel cell is three times
/// as wide as it is tall. Scaled uniformly, the wide ones would either cover
/// half the row or, capped to fit, grow a point or two top and bottom, which
/// is the lift an older viewer could not find from across the room (the owner,
/// 2026-09-24: "give the cell a stronger lift").
///
/// So the guide grows its cells by the same number of points on EVERY side,
/// set by the HEIGHT: `growth = height * (cardScale - 1) / 2`, the growth a
/// poster's edge gets from the poster lift in proportion to its height. The
/// contents scale by the same poster factor, so the words grow as a poster's
/// artwork does, and are laid out in the width that scales back to the grown
/// box. Nothing around the cell moves: this is paint, hit testing follows it,
/// and layout is untouched.
///
///  * **Card Focus Expansion off.** No lift; the caller passes
///    `maxGrowth: 0` (channel cells) or does not float the cell (programmes).
///  * **Reduce Motion.** The lift still happens, in one frame
///    ([FocusTheme.durationFor]).
class EpgCellLift extends StatelessWidget {
  const EpgCellLift({
    super.key,
    required this.focused,
    required this.child,
    this.radius = FocusTheme.defaultBorderRadius,
    this.maxGrowth,
    this.lightAndRing = true,
  });

  /// Whether the cell is showing focus right now.
  final bool focused;

  final Widget child;

  /// Corner radius of the illumination and the ring.
  final double radius;

  /// The most the cell may grow past each of its edges, in logical pixels,
  /// or null for the full lift. Zero keeps it still.
  final double? maxGrowth;

  /// False for a cell that already draws its own light and ring (the
  /// programme cell carries both inside its box).
  final bool lightAndRing;

  @override
  Widget build(BuildContext context) {
    Widget lit = child;
    if (lightAndRing) {
      // Exactly [FocusLift]'s light and ring: the app's illumination, and
      // [FocusTheme.outlineBorder] in the viewer's Focus Border Color, drawn
      // only when [FocusTheme.showOutline] says so.
      final ring = FocusTheme.outlineBorder(
        isFocused: focused,
        color: viewerFocusColor(),
      );
      lit = Stack(
        clipBehavior: Clip.none,
        fit: StackFit.passthrough,
        children: [
          child,
          ?FocusTheme.illuminationOverlay(isFocused: focused, radius: radius),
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
    }
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: focused ? 1.0 : 0.0),
      duration: FocusTheme.durationFor(context),
      curve: Curves.easeOut,
      builder: (context, t, child) =>
          EpgCellLiftBox(progress: t, maxGrowth: maxGrowth, child: child),
      child: lit,
    );
  }
}

/// The paint half of [EpgCellLift], driven by a progress the caller owns.
/// The guide's floating programme cell drives it from its own controller.
class EpgCellLiftBox extends SingleChildRenderObjectWidget {
  const EpgCellLiftBox({
    super.key,
    required this.progress,
    this.maxGrowth,
    super.child,
  });

  /// 0 at rest, 1 fully lifted.
  final double progress;

  /// See [EpgCellLift.maxGrowth].
  final double? maxGrowth;

  @override
  RenderEpgCellLift createRenderObject(BuildContext context) =>
      RenderEpgCellLift(
        progress: progress,
        scale: FocusTheme.cardScale,
        maxGrowth: maxGrowth,
      );

  @override
  void updateRenderObject(BuildContext context, RenderEpgCellLift renderObject) {
    renderObject
      ..progress = progress
      ..scale = FocusTheme.cardScale
      ..maxGrowth = maxGrowth;
  }
}

/// Grows its child by [growth] points past every edge: the child is laid out
/// [contentSize] and painted scaled by [currentScale] about this box's
/// centre. Its own size, and so every neighbour, is untouched; hit testing
/// follows the painted box.
class RenderEpgCellLift extends RenderProxyBox {
  RenderEpgCellLift({
    required double progress,
    required double scale,
    double? maxGrowth,
  }) : _progress = progress,
       _scale = scale,
       _maxGrowth = maxGrowth;

  double _progress;
  set progress(double value) {
    if (value == _progress) return;
    _progress = value;
    // The content's width depends on the growth, so this is a layout, of
    // this box's child only: this box's own size never changes with it.
    markNeedsLayout();
  }

  double _scale;
  set scale(double value) {
    if (value == _scale) return;
    _scale = value;
    markNeedsLayout();
  }

  double? _maxGrowth;
  set maxGrowth(double? value) {
    if (value == _maxGrowth) return;
    _maxGrowth = value;
    markNeedsLayout();
  }

  /// The growth past each edge of a fully lifted cell.
  double get fullGrowth {
    if (!hasSize || size.height <= 0) return 0;
    final natural = size.height * (_scale - 1) / 2;
    final cap = _maxGrowth;
    if (cap == null) return natural;
    return cap < natural ? (cap < 0 ? 0 : cap) : natural;
  }

  /// The growth past each edge being painted this frame.
  double get growth => fullGrowth * _progress;

  /// The scale the contents are painted at this frame.
  double get currentScale =>
      !hasSize || size.height <= 0 ? 1.0 : 1.0 + 2 * growth / size.height;

  /// The scale the contents reach fully lifted.
  double get fullScale =>
      !hasSize || size.height <= 0 ? 1.0 : 1.0 + 2 * fullGrowth / size.height;

  /// The box the lifted cell is painted in, in this box's coordinates.
  Rect get liftedRect {
    final g = growth;
    return Rect.fromLTRB(-g, -g, size.width + g, size.height + g);
  }

  Size _contentSize = Size.zero;

  /// The size the contents are laid out at: this box's height, and the width
  /// that scales back to the grown box.
  Size get contentSize => _contentSize;

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    if (constraints.isTight) {
      size = constraints.biggest;
    } else {
      child.layout(constraints, parentUsesSize: true);
      size = child.size;
    }
    final s = currentScale;
    final g = growth;
    _contentSize = s == 1.0
        ? size
        : Size((size.width + 2 * g) / s, size.height);
    child.layout(BoxConstraints.tight(_contentSize));
  }

  Matrix4 _transform() {
    final s = currentScale;
    return Matrix4.identity()
      ..translateByDouble(size.width / 2, size.height / 2, 0, 1)
      ..scaleByDouble(s, s, 1, 1)
      ..translateByDouble(
        -_contentSize.width / 2,
        -_contentSize.height / 2,
        0,
        1,
      );
  }

  bool get _identity => currentScale == 1.0 && _contentSize == size;

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child == null) return;
    if (_identity) {
      layer = null;
      context.paintChild(child!, offset);
      return;
    }
    layer = context.pushTransform(
      needsCompositing,
      offset,
      _transform(),
      (context, offset) => context.paintChild(child!, offset),
      oldLayer: layer is TransformLayer ? layer! as TransformLayer : null,
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    if (!_identity) transform.multiply(_transform());
  }

  /// The lifted cell answers a pointer anywhere it is painted, including the
  /// band it has grown into, because that is where it is on screen.
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (!hasSize || !liftedRect.contains(position)) return false;
    if (hitTestChildren(result, position: position) || hitTestSelf(position)) {
      result.add(BoxHitTestEntry(this, position));
      return true;
    }
    return false;
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final child = this.child;
    if (child == null) return false;
    if (_identity) return child.hitTest(result, position: position);
    return result.addWithPaintTransform(
      transform: _transform(),
      position: position,
      hitTest: (result, position) => child.hitTest(result, position: position),
    );
  }

  @override
  Rect get paintBounds => liftedRect;
}

/// Places a floating guide cell in the grid's lift layer, over the slot it
/// belongs to: [cellTransform] and [cellSize] are that slot's, from
/// [OverlayPortal.overlayChildLayoutBuilder], so it follows the grid as it
/// scrolls.
///
/// Clipped to the grid, except that a cell whose own edge is inside the grid
/// may grow [bleed] past it there (the top row lifts over the time header's
/// rule, the first column over the channel divider). A cell that runs off
/// the grid, a long film scrolled half out of view, is still cut at the
/// grid's edge, as the unlifted cell is.
class EpgFloatingCellPlacement extends SingleChildRenderObjectWidget {
  const EpgFloatingCellPlacement({
    super.key,
    required this.cellTransform,
    required this.cellSize,
    required this.bleed,
    super.child,
  });

  final Matrix4 cellTransform;
  final Size cellSize;
  final double bleed;

  @override
  RenderEpgFloatingCellPlacement createRenderObject(BuildContext context) =>
      RenderEpgFloatingCellPlacement(
        cellTransform: cellTransform,
        cellSize: cellSize,
        bleed: bleed,
      );

  @override
  void updateRenderObject(
    BuildContext context,
    RenderEpgFloatingCellPlacement renderObject,
  ) {
    renderObject
      ..cellTransform = cellTransform
      ..cellSize = cellSize
      ..bleed = bleed;
  }
}

class RenderEpgFloatingCellPlacement extends RenderProxyBox {
  RenderEpgFloatingCellPlacement({
    required Matrix4 cellTransform,
    required Size cellSize,
    required double bleed,
  }) : _cellTransform = cellTransform,
       _cellSize = cellSize,
       _bleed = bleed;

  Matrix4 _cellTransform;
  set cellTransform(Matrix4 value) {
    if (value == _cellTransform) return;
    _cellTransform = value;
    markNeedsPaint();
  }

  Size _cellSize;
  set cellSize(Size value) {
    if (value == _cellSize) return;
    _cellSize = value;
    markNeedsLayout();
  }

  double _bleed;
  set bleed(double value) {
    if (value == _bleed) return;
    _bleed = value;
    markNeedsPaint();
  }

  final LayerHandle<ClipRectLayer> _clipLayer = LayerHandle<ClipRectLayer>();
  final LayerHandle<TransformLayer> _transformLayer =
      LayerHandle<TransformLayer>();

  @override
  void performLayout() {
    size = constraints.biggest;
    child?.layout(BoxConstraints.tight(_cellSize));
  }

  /// Where the cell may be painted, in this layer's coordinates.
  Rect get clipRect {
    final grid = Offset.zero & size;
    final cell = MatrixUtils.transformRect(
      _cellTransform,
      Offset.zero & _cellSize,
    );
    const eps = 0.5;
    return Rect.fromLTRB(
      cell.left >= grid.left - eps ? grid.left - _bleed : grid.left,
      cell.top >= grid.top - eps ? grid.top - _bleed : grid.top,
      cell.right <= grid.right + eps ? grid.right + _bleed : grid.right,
      cell.bottom <= grid.bottom + eps ? grid.bottom + _bleed : grid.bottom,
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final child = this.child;
    if (child == null) return;
    _clipLayer.layer = context.pushClipRect(
      needsCompositing,
      offset,
      clipRect,
      (context, offset) {
        _transformLayer.layer = context.pushTransform(
          needsCompositing,
          offset,
          _cellTransform,
          (context, offset) => context.paintChild(child, offset),
          oldLayer: _transformLayer.layer,
        );
      },
      oldLayer: _clipLayer.layer,
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    transform.multiply(_cellTransform);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final child = this.child;
    if (child == null || !clipRect.contains(position)) return false;
    return result.addWithPaintTransform(
      transform: _cellTransform,
      position: position,
      hitTest: (result, position) => child.hitTest(result, position: position),
    );
  }

  @override
  void dispose() {
    _clipLayer.layer = null;
    _transformLayer.layer = null;
    super.dispose();
  }
}
