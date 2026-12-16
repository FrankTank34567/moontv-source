import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../util/system_motion.dart';

/// Drifts its child slowly around the screen, bouncing off the edges, so a
/// logo or clock left up for hours never sits on the same pixels.
///
/// Under Reduce Motion it does not drift. The child is parked and, so that it
/// still never burns into one place, it moves to a new spot every
/// [reduceMotionHop] in a single frame, with no travel in between. The clock
/// and logo ticker used to run for hours whatever the viewer had asked for.
class BouncingBox extends StatefulWidget {
  const BouncingBox({
    super.key,
    required this.childWidth,
    required this.childHeight,
    required this.child,
  });

  final double childWidth;
  final double childHeight;
  final Widget child;

  /// How long the child stays parked in one spot under Reduce Motion.
  static const Duration reduceMotionHop = Duration(minutes: 1);

  @override
  State<BouncingBox> createState() => _BouncingBoxState();
}

class _BouncingBoxState extends State<BouncingBox>
    with SingleTickerProviderStateMixin {
  static const _speed = 30.0;
  static const _margin = 20.0;

  final _random = Random();
  late final Ticker _ticker;
  Timer? _hopTimer;
  Duration _lastElapsed = Duration.zero;
  double _x = 0;
  double _y = 0;
  double _dx = 1;
  double _dy = 1;
  bool _initialized = false;

  /// The room the child had at the last layout, for a Reduce Motion hop.
  double _spanX = 0;
  double _spanY = 0;

  @override
  void initState() {
    super.initState();
    _dx = _random.nextBool() ? 1 : -1;
    _dy = _random.nextBool() ? 1 : -1;
    _ticker = createTicker(_onTick);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncMotion();
  }

  @override
  void dispose() {
    _hopTimer?.cancel();
    _ticker.dispose();
    super.dispose();
  }

  /// Drift, or park and hop, to match the viewer's Reduce Motion setting.
  /// Called on every build as well: the system's Reduce Motion bit does not
  /// ride on MediaQuery, so a change to it alone never reaches
  /// didChangeDependencies.
  void _syncMotion() {
    final reduce = systemReduceMotion(context);
    if (reduce) {
      if (_ticker.isActive) _ticker.stop();
      _hopTimer ??= Timer.periodic(BouncingBox.reduceMotionHop, (_) => _hop());
    } else {
      _hopTimer?.cancel();
      _hopTimer = null;
      if (!_ticker.isActive) {
        _lastElapsed = Duration.zero;
        _ticker.start();
      }
    }
  }

  void _hop() {
    if (!mounted || !_initialized) return;
    setState(() {
      _x = _margin + _random.nextDouble() * _spanX;
      _y = _margin + _random.nextDouble() * _spanY;
    });
  }

  void _onTick(Duration elapsed) {
    final dt = (elapsed - _lastElapsed).inMicroseconds / 1e6;
    _lastElapsed = elapsed;
    if (!_initialized || dt <= 0 || dt > 1) {
      setState(() {});
      return;
    }
    setState(() {
      _x += _dx * _speed * dt;
      _y += _dy * _speed * dt;
    });
  }

  @override
  Widget build(BuildContext context) {
    _syncMotion();
    return LayoutBuilder(
      builder: (context, constraints) {
        final minX = _margin;
        final minY = _margin;
        final maxX = constraints.maxWidth - widget.childWidth - _margin;
        final maxY = constraints.maxHeight - widget.childHeight - _margin;
        if (maxX <= minX || maxY <= minY) {
          return widget.child;
        }
        _spanX = maxX - minX;
        _spanY = maxY - minY;
        if (!_initialized) {
          _x = minX + _random.nextDouble() * (maxX - minX);
          _y = minY + _random.nextDouble() * (maxY - minY);
          _initialized = true;
        }
        if (_x <= minX) {
          _x = minX;
          _dx = 1;
        } else if (_x >= maxX) {
          _x = maxX;
          _dx = -1;
        }
        if (_y <= minY) {
          _y = minY;
          _dy = 1;
        } else if (_y >= maxY) {
          _y = maxY;
          _dy = -1;
        }
        return Stack(
          children: [
            Positioned(
              left: _x,
              top: _y,
              width: widget.childWidth,
              height: widget.childHeight,
              child: widget.child,
            ),
          ],
        );
      },
    );
  }
}
