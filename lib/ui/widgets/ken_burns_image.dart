import 'package:flutter/widgets.dart';

import '../../util/system_motion.dart';

/// A slow scale-up (the Ken Burns effect) applied to [child] over [duration],
/// running once from 1.0 to [endScale].
///
/// Gated on Reduce Motion. Apple's accessibility guidance names zooming and
/// scaling directly: "ensure your app or game responds by reducing automatic
/// and repetitive animations, including zooming, scaling, and peripheral
/// motion". When the viewer has asked for less motion the child is painted at
/// its neutral 1.0 scale and the controller is never started, so nothing
/// creeps for the minutes or hours a backdrop or a screensaver slide can be
/// on screen.
///
/// 1.0 rather than [endScale] is the resting state on purpose: the end state
/// crops the frame, and a backdrop whose subject sits near an edge would lose
/// it. The gate reads [systemReduceMotion], which is right on Apple TV where
/// `MediaQuery.disableAnimationsOf` is inert.
class KenBurnsImage extends StatefulWidget {
  const KenBurnsImage({
    super.key,
    required this.duration,
    required this.child,
    this.endScale = 1.1,
    this.curve = Curves.linear,
    this.clip = true,
  });

  /// How long the zoom takes end to end.
  final Duration duration;

  final Widget child;

  /// Scale reached when the zoom completes.
  final double endScale;

  /// Shape of the zoom over [duration].
  final Curve curve;

  /// Whether to clip the child to its own bounds while it grows.
  final bool clip;

  @override
  State<KenBurnsImage> createState() => _KenBurnsImageState();
}

class _KenBurnsImageState extends State<KenBurnsImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  /// Null until the first [didChangeDependencies], so the first read always
  /// counts as a change and starts (or deliberately does not start) the zoom.
  bool? _reduceMotion;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _scale = Tween<double>(begin: 1.0, end: widget.endScale).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // didChangeDependencies is always followed by build, so writing the field
    // directly is enough; no setState is needed or wanted here.
    final reduce = systemReduceMotion(context);
    if (reduce == _reduceMotion) return;
    _reduceMotion = reduce;
    if (reduce) {
      _controller.stop();
      _controller.value = 0.0;
    } else {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant KenBurnsImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _maybeClip(Widget child) =>
      widget.clip ? ClipRect(child: child) : child;

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion ?? false) {
      return _maybeClip(widget.child);
    }
    return _maybeClip(ScaleTransition(scale: _scale, child: widget.child));
  }
}
