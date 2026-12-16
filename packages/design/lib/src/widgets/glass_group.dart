import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../theme/glass_settings.dart';
import 'glass_liquid.dart';

/// Glass grouping and morphing (2026-09-26, decision D4: "merging panels
/// should flow into one another"). See `.spec/LIQUID-GLASS-2026-09-26.md`.
///
/// Apple's `GlassEffectContainer(spacing:)` "combines multiple Liquid Glass
/// shapes into a single shape that can morph", and its spacing is "the
/// distance between elements at which they begin to merge". The package
/// this app depends on has the same idea (`LiquidGlassBlendGroup`), but it
/// only works inside its own premium renderer, which captures the screen
/// every frame and is not what `glassPane` draws, so this is the app's own,
/// built on the same pane primitive:
///
///  * [GlassGroup] holds panes that sit together. Where two of them come
///    within [GlassGroup.spacing] of each other a glass neck grows between
///    them, thin when they are far, full when they touch, so neighbours read
///    as one piece of glass. The necks follow the panes as they move (a
///    focused control lifting toward its neighbour, a pane sliding in).
///  * [GlassMorph] makes a pane appear by condensing out of the edge it
///    comes from and disappear by melting back into it, instead of popping.
///    Inside a group its neck to the neighbour it grows from is drawn every
///    frame, so it flows out of that neighbour.
///
/// Cost, on an A12: all the necks of a group are one path and one draw.
/// On a blur tier that draw is one backdrop pass, and at most
/// [GlassGroup.maxBackdropBridges] of those run at once in the whole app;
/// any other group draws its necks as a plain veil with no backdrop read.
/// Sheen panes (over video, Reduce Transparency) never read the backdrop, so
/// neither do their necks, nor the necks of a group with one sheen member.
/// A covered group (its route under an opaque one) reads none either. The
/// pass is reported through [GlassSettings.onGlassBridgeMounted], which the
/// MTV-GLASS probe samples.
///
/// Only on the Liquid Glass look ([GlassSettings.liquidLook]): on every
/// other look a group is its child and a morph is a plain show or hide, so
/// those looks keep the surfaces they had.

/// One pane's outline, in the group's coordinates.
@immutable
class GlassGroupShape {
  const GlassGroupShape(this.rect, this.radius);

  final Rect rect;
  final double radius;

  bool closeTo(GlassGroupShape other) =>
      (rect.left - other.rect.left).abs() < 0.5 &&
      (rect.top - other.rect.top).abs() < 0.5 &&
      (rect.right - other.rect.right).abs() < 0.5 &&
      (rect.bottom - other.rect.bottom).abs() < 0.5 &&
      (radius - other.radius).abs() < 0.5;

  @override
  String toString() => 'GlassGroupShape($rect, r=$radius)';
}

/// The necks joining every pair of [shapes] whose facing edges are within
/// [spacing], as one path, or null when no pair is close enough.
///
/// Two panes side by side (their vertical extents overlap) are joined
/// across the horizontal gap; two panes stacked (their horizontal extents
/// overlap) across the vertical gap. Panes that only meet at a corner, or
/// already overlap, get no neck. The neck starts inside each pane, where the
/// pane is full height past its rounded corner, and pinches toward the
/// middle of the gap: at the spacing it has no waist at all, and it grows
/// with the square of the closeness until, with the panes touching, it
/// fills the notch their rounded corners leave and the two read as one.
Path? glassBridgePath(List<GlassGroupShape> shapes, double spacing) {
  if (spacing <= 0 || shapes.length < 2) return null;
  Path? out;
  for (var i = 0; i < shapes.length; i++) {
    for (var j = i + 1; j < shapes.length; j++) {
      final neck = _neck(shapes[i], shapes[j], spacing);
      if (neck == null) continue;
      (out ??= Path()).addPath(neck, Offset.zero);
    }
  }
  return out;
}

/// How many necks [glassBridgePath] would draw for [shapes].
int glassBridgeCount(List<GlassGroupShape> shapes, double spacing) {
  if (spacing <= 0) return 0;
  var n = 0;
  for (var i = 0; i < shapes.length; i++) {
    for (var j = i + 1; j < shapes.length; j++) {
      if (_neck(shapes[i], shapes[j], spacing) != null) n++;
    }
  }
  return n;
}

/// The closeness below which a neck is not drawn at all: it would be a
/// hairline nobody can see.
const double _minCloseness = 0.04;

Path? _neck(GlassGroupShape a, GlassGroupShape b, double spacing) {
  final ar = a.rect;
  final br = b.rect;
  final overlapX = math.min(ar.right, br.right) - math.max(ar.left, br.left);
  final overlapY = math.min(ar.bottom, br.bottom) - math.max(ar.top, br.top);
  if (overlapY > 0 && overlapX <= 0) {
    // Side by side: work in (u = x, v = y).
    final first = ar.center.dx <= br.center.dx ? a : b;
    final second = identical(first, a) ? b : a;
    return _neckAlong(
      firstFar: first.rect.right,
      firstRadius: _radiusOf(first),
      secondNear: second.rect.left,
      secondRadius: _radiusOf(second),
      bandStart: math.max(ar.top, br.top),
      bandEnd: math.min(ar.bottom, br.bottom),
      spacing: spacing,
      horizontal: true,
    );
  }
  if (overlapX > 0 && overlapY <= 0) {
    // Stacked: work in (u = y, v = x).
    final first = ar.center.dy <= br.center.dy ? a : b;
    final second = identical(first, a) ? b : a;
    return _neckAlong(
      firstFar: first.rect.bottom,
      firstRadius: _radiusOf(first),
      secondNear: second.rect.top,
      secondRadius: _radiusOf(second),
      bandStart: math.max(ar.left, br.left),
      bandEnd: math.min(ar.right, br.right),
      spacing: spacing,
      horizontal: false,
    );
  }
  return null;
}

double _radiusOf(GlassGroupShape s) =>
    s.radius.clamp(0.0, math.min(s.rect.width, s.rect.height) / 2);

Path? _neckAlong({
  required double firstFar,
  required double firstRadius,
  required double secondNear,
  required double secondRadius,
  required double bandStart,
  required double bandEnd,
  required double spacing,
  required bool horizontal,
}) {
  final gap = math.max(0.0, secondNear - firstFar);
  if (gap > spacing) return null;
  final closeness = 1 - gap / spacing;
  if (closeness < _minCloseness) return null;
  final half = (bandEnd - bandStart) / 2;
  if (half <= 0) return null;
  final mid = (bandStart + bandEnd) / 2;
  final w2 = closeness * closeness;
  // The waist at the middle of the gap, and the height at each pane's edge.
  final waist = half * 0.9 * w2;
  final edge = waist + (half - waist) * w2;
  final u0 = firstFar - firstRadius;
  final u1 = firstFar;
  final um = (firstFar + secondNear) / 2;
  final u2 = secondNear;
  final u3 = secondNear + secondRadius;

  Offset p(double u, double v) => horizontal ? Offset(u, v) : Offset(v, u);

  final path = Path();
  // One side of the neck, first pane to second, then back along the other.
  var s = p(u0, mid - half);
  path.moveTo(s.dx, s.dy);
  void curve(double ua, double ha, double ub, double hb, double sign) {
    final d = (ub - ua) / 2;
    final c1 = p(ua + d, mid + sign * ha);
    final c2 = p(ub - d, mid + sign * hb);
    final e = p(ub, mid + sign * hb);
    path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, e.dx, e.dy);
  }

  curve(u0, half, u1, edge, -1);
  curve(u1, edge, um, waist, -1);
  curve(um, waist, u2, edge, -1);
  curve(u2, edge, u3, half, -1);
  s = p(u3, mid + half);
  path.lineTo(s.dx, s.dy);
  curve(u3, half, u2, edge, 1);
  curve(u2, edge, um, waist, 1);
  curve(um, waist, u1, edge, 1);
  curve(u1, edge, u0, half, 1);
  path.close();
  return path;
}

/// What a member's neck is drawn with, so a neck matches the panes it joins.
@immutable
class GlassBridgeStyle {
  const GlassBridgeStyle({required this.fill, required this.sigma});

  /// The pane's veil, tint and scrims flattened into one colour.
  final Color fill;

  /// The pane's blur. Zero for a sheen pane: its neck reads no backdrop.
  final double sigma;

  @override
  bool operator ==(Object other) =>
      other is GlassBridgeStyle && other.fill == fill && other.sigma == sigma;

  @override
  int get hashCode => Object.hash(fill, sigma);
}

/// A group of glass panes that merge where they touch or come close. See
/// the library comment above.
class GlassGroup extends StatefulWidget {
  const GlassGroup({
    super.key,
    required this.child,
    this.spacing = defaultSpacing,
  });

  /// Apple gives no default; this is the distance at which two panes in the
  /// app's usual 16 pt rhythm start to reach for each other only when one
  /// of them lifts toward the other.
  static const double defaultSpacing = 12;

  /// At most this many bridge layers read the backdrop at once, app wide.
  /// The cap on the extra cost grouping may add on an A12.
  static const int maxBackdropBridges = 1;

  /// The necks of a group, keyed so a test can find them.
  static const Key bridgeKey = ValueKey<String>('glass-group-bridges');

  /// The most panes one group tracks, the same ceiling Apple-style blend
  /// groups use; panes past it still draw, they just do not merge.
  static const int maxMembers = 16;

  /// The distance at which neighbouring panes begin to merge.
  final double spacing;

  final Widget child;

  /// Bridge layers drawing a real backdrop pass right now.
  static int get liveBackdropBridges => _GlassBridgeLayerState._backdrops;

  @override
  State<GlassGroup> createState() => _GlassGroupState();
}

class _GlassGroupState extends State<GlassGroup> {
  late final GlassGroupController _controller =
      GlassGroupController(spacing: widget.spacing);

  @override
  void didUpdateWidget(GlassGroup oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.spacing = widget.spacing;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Other looks keep their surfaces: the group is its child. The child
    // keeps the same place in the tree either way (the last child of the
    // stack), so a change of look does not rebuild what is inside.
    final liquid = GlassSettings.liquidLook;
    return _GlassGroupScope(
      controller: liquid ? _controller : null,
      child: Stack(
        fit: StackFit.passthrough,
        clipBehavior: Clip.none,
        children: [
          if (liquid)
            Positioned.fill(
              child: _BridgeAnchor(
                controller: _controller,
                child: IgnorePointer(
                  child: _GlassBridgeLayer(controller: _controller),
                ),
              ),
            ),
          _GlassMemberNesting(inside: false, child: widget.child),
        ],
      ),
    );
  }
}

/// The group's shared state: its members, its anchor and the necks.
class GlassGroupController extends ChangeNotifier {
  GlassGroupController({required double spacing}) : _spacing = spacing;

  double _spacing;
  double get spacing => _spacing;
  set spacing(double value) {
    if (value == _spacing) return;
    _spacing = value;
    markDirty();
  }

  final List<_RenderGlassMember> _members = [];
  _RenderBridgeAnchor? _anchor;

  List<GlassGroupShape> _shapes = const [];
  Path? _path;
  int _count = 0;
  GlassBridgeStyle? _style;
  bool _scheduled = false;
  bool _disposed = false;

  /// The panes' outlines as last measured, in the group's coordinates.
  List<GlassGroupShape> get shapes => _shapes;

  /// The necks, or null when no two panes are close enough.
  Path? get path => _path;

  /// How many necks there are.
  int get bridgeCount => _count;

  /// What the necks are drawn with: the first member's style.
  GlassBridgeStyle? get style => _style;

  void _add(_RenderGlassMember m) {
    if (!_members.contains(m)) _members.add(m);
    markDirty();
  }

  void _remove(_RenderGlassMember m) {
    _members.remove(m);
    markDirty();
  }

  /// Re-measures the members after this frame. Called when a member paints,
  /// joins or leaves, so the necks follow panes that move and grow.
  void markDirty() {
    if (_scheduled || _disposed) return;
    _scheduled = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (!_disposed) _measure();
    });
    SchedulerBinding.instance.ensureVisualUpdate();
  }

  void _measure() {
    final anchor = _anchor;
    final shapes = <GlassGroupShape>[];
    GlassBridgeStyle? style;
    if (anchor != null && anchor.attached && anchor.hasSize) {
      for (final m in _members) {
        if (shapes.length >= GlassGroup.maxMembers) break;
        if (!m.attached || !m.hasSize || m.size.isEmpty) continue;
        final transform = m.getTransformTo(anchor);
        final rect =
            MatrixUtils.transformRect(transform, Offset.zero & m.size);
        final scale = m.size.width > 0 ? rect.width / m.size.width : 1.0;
        shapes.add(GlassGroupShape(rect, m.radius * scale));
        style ??= m.style;
        // One sheen member (a pane over the live picture, which a backdrop
        // pass cannot sample) and the necks read no backdrop either: a neck
        // reaching toward it lies over that picture too.
        if (m.style.sigma == 0 && style.sigma != 0) {
          style = GlassBridgeStyle(fill: style.fill, sigma: 0);
        }
      }
    }
    final same = shapes.length == _shapes.length &&
        List.generate(shapes.length, (i) => shapes[i].closeTo(_shapes[i]))
            .every((e) => e) &&
        style == _style;
    if (same) return;
    _shapes = shapes;
    _style = style;
    _path = glassBridgePath(shapes, _spacing);
    _count = glassBridgeCount(shapes, _spacing);
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class _GlassGroupScope extends InheritedWidget {
  const _GlassGroupScope({required this.controller, required super.child});

  final GlassGroupController? controller;

  static GlassGroupController? of(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<_GlassGroupScope>()
      ?.controller;

  @override
  bool updateShouldNotify(_GlassGroupScope oldWidget) =>
      oldWidget.controller != controller;
}

/// Whether a pane is already inside a member pane. Only the outermost pane
/// joins a group: a pane on a pane is glass on glass, which Apple avoids and
/// which would otherwise put a neck inside its own parent.
class _GlassMemberNesting extends InheritedWidget {
  const _GlassMemberNesting({required this.inside, required super.child});

  final bool inside;

  static bool insideMember(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_GlassMemberNesting>()
          ?.inside ??
      false;

  @override
  bool updateShouldNotify(_GlassMemberNesting oldWidget) =>
      oldWidget.inside != inside;
}

/// Wraps a pane so it joins the nearest [GlassGroup]. `glassPane` puts every
/// non-solid pane in one; outside a group, or on another look, it is only
/// [child].
class GlassGroupMember extends StatelessWidget {
  const GlassGroupMember({
    super.key,
    required this.radius,
    required this.style,
    required this.child,
  });

  final double radius;
  final GlassBridgeStyle style;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final controller = _GlassGroupScope.of(context);
    if (controller == null || _GlassMemberNesting.insideMember(context)) {
      return child;
    }
    return _GlassMemberNesting(
      inside: true,
      child: _GlassMemberRender(
        controller: controller,
        radius: radius,
        style: style,
        child: child,
      ),
    );
  }
}

class _GlassMemberRender extends SingleChildRenderObjectWidget {
  const _GlassMemberRender({
    required this.controller,
    required this.radius,
    required this.style,
    super.child,
  });

  final GlassGroupController controller;
  final double radius;
  final GlassBridgeStyle style;

  @override
  _RenderGlassMember createRenderObject(BuildContext context) =>
      _RenderGlassMember(controller, radius, style);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderGlassMember renderObject,
  ) {
    renderObject
      ..controller = controller
      ..radius = radius
      ..style = style;
  }
}

class _RenderGlassMember extends RenderProxyBox {
  _RenderGlassMember(this._controller, this.radius, this.style);

  GlassGroupController _controller;
  set controller(GlassGroupController value) {
    if (identical(value, _controller)) return;
    if (attached) _controller._remove(this);
    _controller = value;
    if (attached) _controller._add(this);
  }

  double radius;
  GlassBridgeStyle style;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _controller._add(this);
  }

  @override
  void detach() {
    _controller._remove(this);
    super.detach();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // A member that paints may have moved or grown; the group re-measures
    // once after the frame and redraws the necks only if something changed.
    _controller.markDirty();
    super.paint(context, offset);
  }
}

/// The group's own box, which the members are measured against.
class _BridgeAnchor extends SingleChildRenderObjectWidget {
  const _BridgeAnchor({required this.controller, super.child});

  final GlassGroupController controller;

  @override
  _RenderBridgeAnchor createRenderObject(BuildContext context) =>
      _RenderBridgeAnchor(controller);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderBridgeAnchor renderObject,
  ) {
    renderObject.controller = controller;
  }
}

class _RenderBridgeAnchor extends RenderProxyBox {
  _RenderBridgeAnchor(this._controller);

  GlassGroupController _controller;
  set controller(GlassGroupController value) {
    if (identical(value, _controller)) return;
    if (identical(_controller._anchor, this)) _controller._anchor = null;
    _controller = value;
    if (attached) _controller._anchor = this;
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _controller._anchor = this;
    _controller.markDirty();
  }

  @override
  void detach() {
    if (identical(_controller._anchor, this)) _controller._anchor = null;
    super.detach();
  }

  @override
  void performLayout() {
    super.performLayout();
    _controller.markDirty();
  }
}

class _GlassBridgeLayer extends StatefulWidget {
  const _GlassBridgeLayer({required this.controller});

  final GlassGroupController controller;

  @override
  State<_GlassBridgeLayer> createState() => _GlassBridgeLayerState();
}

class _GlassBridgeLayerState extends State<_GlassBridgeLayer> {
  /// Bridge layers holding a backdrop pass, app wide.
  static int _backdrops = 0;

  bool _holdsBackdrop = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_changed);
  }

  @override
  void didUpdateWidget(_GlassBridgeLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_changed);
      widget.controller.addListener(_changed);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _release();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _release() {
    if (!_holdsBackdrop) return;
    _holdsBackdrop = false;
    _backdrops--;
  }

  /// Takes the backdrop slot if [want] and one is free; gives it back when
  /// not wanted. True when this layer holds it.
  bool _claim(bool want) {
    if (!want) {
      _release();
      return false;
    }
    if (_holdsBackdrop) return true;
    if (_backdrops >= GlassGroup.maxBackdropBridges) return false;
    _holdsBackdrop = true;
    _backdrops++;
    GlassSettings.onGlassBridgeMounted?.call(_backdrops);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final path = controller.path;
    final style = controller.style;
    if (path == null || style == null || controller.bridgeCount == 0) {
      _claim(false);
      return const SizedBox.expand();
    }
    final presence = GlassPresence.of(context);
    final fill = GlassPresence.scale(style.fill, presence);
    // A covered group (a route under an opaque one) holds no backdrop slot,
    // so it never takes the app's one neck pass from the screen on top.
    final backdrop = _claim(
      style.sigma > 0 &&
          GlassSettings.lensActive &&
          GlassLensLayer.backdropActive(context),
    );
    Widget body = ColoredBox(color: fill);
    if (backdrop) {
      final sigma = style.sigma * presence;
      final blur = ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma);
      body = BackdropGroup.of(context) != null
          ? BackdropFilter.grouped(filter: blur, child: body)
          : BackdropFilter(filter: blur, child: body);
    }
    return ClipPath(
      key: GlassGroup.bridgeKey,
      clipper: _PathClipper(path),
      child: body,
    );
  }
}

class _PathClipper extends CustomClipper<Path> {
  const _PathClipper(this.path);

  final Path path;

  @override
  Path getClip(Size size) => path;

  @override
  bool shouldReclip(_PathClipper oldClipper) =>
      !identical(oldClipper.path, path);
}

/// A pane that condenses into place and melts away instead of popping.
///
/// [visible] shows or hides [child]; [animateOnMount] has it form the first
/// time it is built. [alignment] is the edge it comes from, the one next to
/// whatever it belongs to (a sheet that rises from the playback bar comes
/// from [Alignment.bottomCenter]): the pane is squashed against that edge and
/// swells out of it, overshooting a touch the way liquid does, while its
/// glass condenses ([GlassPresence]) and its words arrive last. Inside a
/// [GlassGroup] its neck to the pane beside it is redrawn every frame, so it
/// visibly flows out of that neighbour.
///
/// Under Reduce Motion it is a cut, and on the looks that are not Liquid
/// Glass it is a plain show or hide, as before.
class GlassMorph extends StatefulWidget {
  const GlassMorph({
    super.key,
    required this.child,
    this.visible = true,
    this.animateOnMount = true,
    this.alignment = Alignment.center,
  });

  final Widget child;
  final bool visible;
  final bool animateOnMount;
  final Alignment alignment;

  /// The squash a pane starts from, along the axis it grows on and across.
  static const double startAlong = 0.35;
  static const double startAcross = 0.9;

  /// The scale a pane is drawn at, [t] of the way formed, growing from
  /// [alignment].
  static Offset scaleAt(double t, Alignment alignment) {
    final along = startAlong + (1 - startAlong) * t;
    final across = startAcross + (1 - startAcross) * t;
    if (alignment.y != 0 && alignment.x == 0) return Offset(across, along);
    if (alignment.x != 0 && alignment.y == 0) return Offset(along, across);
    final both = 0.85 + 0.15 * t;
    return Offset(both, both);
  }

  @override
  State<GlassMorph> createState() => _GlassMorphState();
}

class _GlassMorphState extends State<GlassMorph>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static bool get _animates =>
      GlassSettings.liquidLook && !GlassSettings.reduceMotion;

  @override
  void initState() {
    super.initState();
    final formed = widget.visible ? 1.0 : 0.0;
    _controller = AnimationController(
      vsync: this,
      duration: GlassSettings.morphDuration,
      value: _animates && widget.visible && widget.animateOnMount
          ? 0.0
          : formed,
    );
    if (_controller.value != formed) _controller.forward();
  }

  @override
  void didUpdateWidget(GlassMorph oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.visible == widget.visible) return;
    _controller.duration = GlassSettings.morphDuration;
    if (!_animates) {
      _controller.value = widget.visible ? 1.0 : 0.0;
    } else if (widget.visible) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!GlassSettings.liquidLook) {
      return widget.visible ? widget.child : const SizedBox.shrink();
    }
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final raw = _controller.value;
        if (raw <= 0 && !widget.visible) return const SizedBox.shrink();
        // The same two widgets whether moving or settled, so the pane keeps
        // its state when the morph ends; settled, the transform is identity.
        final grow = raw >= 1 ? 1.0 : Curves.easeOutBack.transform(raw);
        final scale = GlassMorph.scaleAt(grow, widget.alignment);
        return GlassPresence(
          value: raw >= 1 ? 1.0 : Curves.easeOut.transform(raw),
          child: Transform(
            alignment: widget.alignment,
            transform: Matrix4.diagonal3Values(scale.dx, scale.dy, 1),
            child: child,
          ),
        );
      },
    );
  }
}
