import 'dart:async';
import '../../util/platform_detection.dart';
import '../../util/system_motion.dart';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../screensaver/screensaver_controller.dart';

class SeasonalEffects extends StatefulWidget {
  final String effect;

  const SeasonalEffects({super.key, required this.effect});

  /// Glyph layouts and particle paints since start, for the tests: a glyph
  /// is laid out once and painted many times.
  @visibleForTesting
  static int debugGlyphLayouts = 0;
  @visibleForTesting
  static int debugParticlePaints = 0;

  @override
  State<SeasonalEffects> createState() => _SeasonalEffectsState();
}

/// How often the particles move. 30 a second, not the screen's 60: the
/// leaves drift slowly, and every frame they ask for makes the whole screen
/// (its glass panes too) be drawn again (the owner, 2026-10-24: "it scrolls choppy").
const Duration kSeasonalFrame = Duration(milliseconds: 33);

/// The most particles on screen at once: 60 elsewhere, 24 on a television,
/// where every one is a glyph drawn over the whole Home.
int seasonalParticleCap() => PlatformDetection.isTV ? 24 : 60;

class _SeasonalEffectsState extends State<SeasonalEffects>
    with WidgetsBindingObserver {
  final _particles = <_Particle>[];
  final _random = Random();
  Timer? _frameTimer;
  Timer? _spawnTimer;

  /// Repaints the painter only: no rebuild of this widget per frame.
  final _repaint = _Repaint();
  bool _running = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    try {
      if (GetIt.instance.isRegistered<ScreensaverController>()) {
        _screensaver = GetIt.instance<ScreensaverController>().visible;
        _screensaver!.addListener(_onScreensaverChanged);
      }
    } catch (_) {
      // No screensaver to follow: the effect runs by the other rules.
      _screensaver = null;
    }
  }

  /// The in-app screensaver's "is it up" flag. The screensaver is drawn over
  /// the whole app without turning TickerMode off, so without this the
  /// particles kept moving for the screensaver's whole hour under a black
  /// screen (Fable review 2026-11-29, M-L5).
  ValueNotifier<bool>? _screensaver;

  void _onScreensaverChanged() {
    if (mounted) _syncRunning();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncRunning();
  }

  /// Runs while the screen is in front (TickerMode: a route over Home turns
  /// it off), the app is in front, and Reduce Motion is off. Nothing ticks
  /// otherwise, so an idle Home under another screen asks for no frames.
  void _syncRunning() {
    final shouldRun = TickerMode.valuesOf(context).enabled &&
        !systemReduceMotion(context) &&
        !(_screensaver?.value ?? false) &&
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.paused &&
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.hidden;
    if (shouldRun == _running) return;
    _running = shouldRun;
    _frameTimer?.cancel();
    _spawnTimer?.cancel();
    _frameTimer = null;
    _spawnTimer = null;
    if (!shouldRun) return;
    _frameTimer = Timer.periodic(kSeasonalFrame, (_) => _updateParticles());
    _spawnTimer = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (_particles.length < seasonalParticleCap()) _spawnParticle();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (mounted) _syncRunning();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _screensaver?.removeListener(_onScreensaverChanged);
    _frameTimer?.cancel();
    _spawnTimer?.cancel();
    _repaint.dispose();
    super.dispose();
  }

  void _spawnParticle() {
    final config = _configFor(widget.effect);
    if (config == null) return;

    _particles.add(_Particle(
      x: _random.nextDouble(),
      y: config.spawnFromTop ? -0.05 : _random.nextDouble(),
      dx: (_random.nextDouble() - 0.5) * config.horizontalSpeed,
      dy: config.fallSpeed + _random.nextDouble() * config.fallSpeedVariance,
      // Whole points, so the glyph cache below holds a handful of sizes.
      size: (config.minSize + _random.nextDouble() * (config.maxSize - config.minSize)).roundToDouble(),
      rotation: _random.nextDouble() * 2 * pi,
      rotationSpeed: (_random.nextDouble() - 0.5) * config.rotationSpeed,
      // Four steps of opacity, for the same reason.
      opacity: (0.4 + _random.nextInt(4) * 0.2).clamp(0.0, 1.0),
      color: config.colors[_random.nextInt(config.colors.length)],
      symbol: config.symbols.isNotEmpty
          ? config.symbols[_random.nextInt(config.symbols.length)]
          : null,
    ));
    if (_particles.length == 1 && mounted) setState(() {});
  }

  void _updateParticles() {
    if (!mounted || !_running) return;
    final dt = kSeasonalFrame.inMicroseconds / 1e6;
    _particles.removeWhere((p) => p.y > 1.1 || p.x < -0.1 || p.x > 1.1);
    for (final p in _particles) {
      p.x += p.dx * dt;
      p.y += p.dy * dt;
      p.rotation += p.rotationSpeed * dt;
    }
    _repaint.bump();
  }

  _EffectConfig? _configFor(String effect) {
    return switch (effect) {
      'snow' => _EffectConfig(
          colors: [Colors.white, Colors.white70, Colors.lightBlue.shade100],
          symbols: ['❄', '❅', '❆', '•'],
          fallSpeed: 0.08,
          fallSpeedVariance: 0.04,
          horizontalSpeed: 0.02,
          rotationSpeed: 1.0,
          minSize: 8,
          maxSize: 18,
          spawnFromTop: true,
        ),
      'fireworks' => _EffectConfig(
          colors: [
            Colors.red, Colors.yellow, Colors.orange,
            Colors.blue, Colors.green, Colors.purple,
          ],
          symbols: ['✦', '✧', '★', '◆', '●'],
          fallSpeed: -0.15,
          fallSpeedVariance: 0.2,
          horizontalSpeed: 0.15,
          rotationSpeed: 3.0,
          minSize: 6,
          maxSize: 14,
          spawnFromTop: false,
        ),
      'confetti' => _EffectConfig(
          colors: [
            Colors.red, Colors.blue, Colors.green, Colors.yellow,
            Colors.pink, Colors.orange, Colors.purple, Colors.cyan,
          ],
          symbols: ['■', '●', '▲', '◆'],
          fallSpeed: 0.12,
          fallSpeedVariance: 0.06,
          horizontalSpeed: 0.08,
          rotationSpeed: 4.0,
          minSize: 6,
          maxSize: 12,
          spawnFromTop: true,
        ),
      'leaves' => _EffectConfig(
          colors: [
            const Color(0xFFD2691E), const Color(0xFF8B4513),
            const Color(0xFFFF8C00), const Color(0xFFDAA520),
            const Color(0xFF228B22),
          ],
          symbols: ['🍂', '🍁', '🍃'],
          fallSpeed: 0.06,
          fallSpeedVariance: 0.03,
          horizontalSpeed: 0.04,
          rotationSpeed: 1.5,
          minSize: 14,
          maxSize: 22,
          spawnFromTop: true,
        ),
      _ => null,
    };
  }

  /// A viewer who turns Reduce Motion on mid-session should see the leaves
  /// stop at once, not at the next launch.
  @override
  void didChangeAccessibilityFeatures() {
    if (mounted) {
      _syncRunning();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    // Reduce Motion. Apple's guidance names "automatic and repetitive
    // animations ... and peripheral motion", which is a precise description of
    // sixty leaves drifting over the home screen. Measured on the tvOS 26.5
    // simulator on 2026-09-12 with the setting on: the leaves kept falling,
    // because the app's other checks used MediaQuery.disableAnimationsOf and on
    // Apple TV that bit is never set (see lib/util/system_motion.dart). The
    // controller and spawn timer still tick behind this; painting nothing is
    // the part that matters to the viewer, and it keeps the change small.
    if (systemReduceMotion(context)) return const SizedBox.shrink();
    if (_particles.isEmpty) {
      return const SizedBox.shrink();
    }

    // Its own layer: a particle moving repaints the particles, never the
    // rows under them.
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _ParticlePainter(_particles, repaint: _repaint),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _Particle {
  double x, y, dx, dy;
  double size;
  double rotation, rotationSpeed;
  double opacity;
  Color color;
  String? symbol;

  _Particle({
    required this.x,
    required this.y,
    required this.dx,
    required this.dy,
    required this.size,
    required this.rotation,
    required this.rotationSpeed,
    required this.opacity,
    required this.color,
    this.symbol,
  });
}

class _EffectConfig {
  final List<Color> colors;
  final List<String> symbols;
  final double fallSpeed;
  final double fallSpeedVariance;
  final double horizontalSpeed;
  final double rotationSpeed;
  final double minSize;
  final double maxSize;
  final bool spawnFromTop;

  const _EffectConfig({
    required this.colors,
    required this.symbols,
    required this.fallSpeed,
    required this.fallSpeedVariance,
    required this.horizontalSpeed,
    required this.rotationSpeed,
    required this.minSize,
    required this.maxSize,
    required this.spawnFromTop,
  });
}

class _Repaint extends ChangeNotifier {
  void bump() => notifyListeners();
}

/// Draws the particles. A glyph is laid out once per symbol, size, colour
/// and opacity step and kept ([_glyphs]); a frame only paints them. The old
/// painter laid out a TextPainter for every particle on every frame.
class _ParticlePainter extends CustomPainter {
  _ParticlePainter(this.particles, {required Listenable repaint})
      : super(repaint: repaint);

  final List<_Particle> particles;

  static final Map<String, TextPainter> _glyphs = <String, TextPainter>{};

  static TextPainter _glyph(String symbol, double size, Color color) {
    final key = '$symbol|${size.round()}|${color.toARGB32()}';
    return _glyphs.putIfAbsent(key, () {
      if (_glyphs.length > 400) _glyphs.clear();
      SeasonalEffects.debugGlyphLayouts++;
      return TextPainter(
        text: TextSpan(
          text: symbol,
          style: TextStyle(fontSize: size, color: color),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
    });
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      SeasonalEffects.debugParticlePaints++;
      final offset = Offset(p.x * size.width, p.y * size.height);
      final color = p.color.withValues(alpha: p.opacity);
      if (p.symbol != null && p.symbol!.length <= 2) {
        final tp = _glyph(p.symbol!, p.size, color);
        canvas.save();
        canvas.translate(offset.dx, offset.dy);
        canvas.rotate(p.rotation);
        tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
        canvas.restore();
      } else {
        canvas.drawCircle(offset, p.size / 2, Paint()..color = color);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => false;
}
