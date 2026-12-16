import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../brand_assets.dart';

import '../../../util/system_motion.dart';

class PlayerLoadingOverlay extends StatefulWidget {
  const PlayerLoadingOverlay({
    super.key,
    this.label,
    this.logoSize = 180,
    this.labelSpacing = 60,
  });

  final String? label;
  final double logoSize;
  final double labelSpacing;

  @override
  State<PlayerLoadingOverlay> createState() => _PlayerLoadingOverlayState();
}

class _PlayerLoadingOverlayState extends State<PlayerLoadingOverlay>
    with TickerProviderStateMixin {
  /// The two end stops of the crescent's gradient (cyan into violet, in that
  /// order, because that is the order the crescent reads in), the same stops
  /// the renderer paints on the tube of the mark drawn above the label.
  static const _labelGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF10F2F3), Color(0xFF8D46F6)],
  );

  late final AnimationController _logoController;
  late final AnimationController _labelController;
  late final Animation<double> _labelOpacity;
  late final Animation<double> _labelScale;

  /// Null until the first [didChangeDependencies], so the first read always
  /// counts as a change and decides whether the loops ever start.
  bool? _reduceMotion;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );
    _labelController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    final pulseCurve = CurvedAnimation(
      parent: _labelController,
      curve: Curves.easeInOut,
    );
    _labelOpacity = Tween<double>(begin: 0.4, end: 1.0).animate(pulseCurve);
    _labelScale = Tween<double>(begin: 0.98, end: 1.0).animate(pulseCurve);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduce Motion: both loops here repeat forever while a stream buffers,
    // one of them a full Y-axis spin. Apple asks for repetitive animation to
    // be dropped, so the logo sits still and the label rests fully visible at
    // its natural size. didChangeDependencies is always followed by build, so
    // no setState is needed.
    final reduce = systemReduceMotion(context);
    if (reduce == _reduceMotion) return;
    _reduceMotion = reduce;
    if (reduce) {
      _logoController.stop();
      _logoController.value = 0.0;
      _labelController.stop();
      _labelController.value = 1.0;
    } else {
      _logoController.repeat();
      _labelController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _labelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.label?.trim();
    final hasLabel = label != null && label.isNotEmpty;
    final uppercaseLabel = hasLabel ? label.toUpperCase() : null;
    final reduceMotion = _reduceMotion ?? false;

    // The mark is the cold open's own cartoon set, rendered on transparency
    // by tools/make-brand-art.py (the owner, 2026-11-08: the old 2D mark goes
    // everywhere a viewer sees it). 1024 square, so it is crisp at the 180
    // logical pixels the player asks for on a 3x panel.
    final Widget logo = Image.asset(
      moonTvMarkAsset,
      width: widget.logoSize,
      height: widget.logoSize,
      filterQuality: FilterQuality.medium,
    );

    Widget? labelWidget;
    if (hasLabel) {
      labelWidget = ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) {
          return _labelGradient.createShader(bounds);
        },
        child: Text(
          uppercaseLabel!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 6,
          ),
        ),
      );
      if (!reduceMotion) {
        labelWidget = FadeTransition(
          opacity: _labelOpacity,
          child: ScaleTransition(scale: _labelScale, child: labelWidget),
        );
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (reduceMotion)
          logo
        else
          AnimatedBuilder(
            animation: _logoController,
            builder: (context, child) {
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(_logoController.value * 2 * math.pi),
                child: child,
              );
            },
            child: logo,
          ),
        if (labelWidget != null) ...[
          SizedBox(height: widget.labelSpacing),
          labelWidget,
        ],
      ],
    );
  }
}
