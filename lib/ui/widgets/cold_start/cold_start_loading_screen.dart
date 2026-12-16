import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart' show AppColorScheme;

import '../../screens/livetv/overlay/live_sound_cues.dart';

import '../../../util/system_motion.dart';
import 'cold_start_gate.dart';

/// Whether the mark was in memory in time to be drawn from the first frame.
enum ColdStartArtwork {
  /// Compiled by `ColdStartLoadingScreen.preload()` before `runApp`. The normal
  /// case, and the only one in which the whole arrival animation is seen.
  preloaded,

  /// Arrived after the screen was already up (`late` is a reserved word).
  /// The mark is drawn settled rather than part way through an entrance
  /// nobody saw begin.
  arrivedLate,

  /// Never arrived. The screen is the right colour and nothing else.
  missing,
}

/// The full-screen mark the app shows while a cold start finishes.
///
/// The artwork is the cold open's own cartoon set, in the three pieces this
/// screen animates: the aerial, the cabinet with its tube dark, and the
/// crescent. They are rendered by tools/make-brand-art.py from
/// tools/cold_open_render.py, FRONT-ON and from far away, so that the picture
/// sits on the same 1024-unit grid the original SVG mark used (the renderer's
/// set was built from that SVG: the glass is still <rect x="194" y="308"
/// width="484" height="264"> and the aerial still pivots at (512, 245)), and
/// every number in [_Grid] below still means what it meant. the owner, 2026-11-08:
/// the old 2D mark was to be replaced everywhere a viewer sees it.
///
/// HOW IT IS DRAWN. The three layers are decoded once, before `runApp`, into
/// `ui.Image`s (1536 square, about 1.5 device pixels per grid unit on a 1080p
/// television) and every frame is one `CustomPainter` drawing those three
/// bitmaps into the 1024 grid under a scale transform. Painting it by hand
/// rather than stacking `Opacity` and `DecoratedBox` widgets is what makes
/// the light behave: the phosphor is clipped to the glass, the bloom spills
/// past the cabinet and eventually past the mark altogether, and the whole
/// thing costs a known and countable number of canvas operations (see
/// [ColdStartFrame.layerCount] and [ColdStartFrame.fullScreenFills]).
///
/// A 1950s set waking up, and then filling the room. The cabinet arrives and
/// its walnut warms from cold, the aerial tips in and settles with weight, the
/// tube strikes a line and opens it into a picture, scanlines and the curve of
/// the glass show while the picture is unstable and go as it settles, the
/// crescent rises with the screen light catching its edge -- and then the
/// light comes out of the tube and washes the whole panel in the app's own
/// colours, so that Home arrives out of that wash rather than by a cut.
/// Nothing spins, bounces twice or counts: the audience is the households of
/// viewers sitting three metres from a television, and a television
/// turning on is the right register.
///
/// It is up for `max(work, ColdStartGate.minimumHold)`. The choreography is
/// timed off that same floor: the mark itself lands at [ColdStartFrame.markLandsAt]
/// of it, gets a beat to sit still, and the wash then opens out to reach the
/// corners exactly as the floor expires. If startup is still running at that
/// point the wash recedes again over [_releaseDuration] and the mark idles,
/// breathing, until the work finishes -- a set flaring and settling back,
/// which is the one thing that can happen here without the hold ever being
/// extended past the floor.
///
/// Under Reduce Motion (see [systemReduceMotion]) no controller is created at
/// all, there is no wash and no bloom, and the mark is drawn once, settled,
/// for the same minimum.
class ColdStartLoadingScreen extends StatefulWidget {
  const ColdStartLoadingScreen({
    super.key,
    this.debugArtwork,
    this.arrival,
    this.handoff,
    this.handoffLead,
  });

  /// Test seam: supplies the three layers' PNG bytes instead of reading the
  /// bundle. Null in the app, and only consulted when [preload] has not
  /// already put a decoded mark in memory.
  final ColdStartArtworkBytes? debugArtwork;

  /// How long the mark has to arrive before the hand-off can start. Defaults
  /// to [ColdStartGate.arrivalWindow].
  final Duration? arrival;

  /// The gate saying it is about to open. The hand-off runs on this and on
  /// nothing else, which is what makes the light stop spreading at the same
  /// instant Home appears. Null when no gate is driving this screen, in which
  /// case the mark arrives and then idles and there is no hand-off at all.
  final ValueListenable<bool>? handoff;

  /// How long the hand-off has. Defaults to [ColdStartGate.handoffLead], and
  /// must be the same number the gate is counting down, or the light finishes
  /// spreading at the wrong moment. The gate owns it; this is handed the
  /// gate's own value.
  final Duration? handoffLead;

  static ColdStartArtworkBytes? _source;
  static _MarkLayers? _layers;
  static Future<void>? _inFlight;
  static int _liveScreens = 0;

  /// Whether the mark was ready before the first frame. Reported on the
  /// MTV-COLD probe line so a build can be measured rather than eyeballed.
  static ColdStartArtwork artworkState = ColdStartArtwork.missing;

  /// Reads the three layers and decodes them so the screen has them
  /// synchronously on its very first build.
  ///
  /// Call this as early in `main` as the binding allows. Image decoding is
  /// asynchronous, so without a preload the mark arrives a frame or two after
  /// the ground does and the first slice of the animation is spent on an
  /// empty screen. The three files are a few hundred kilobytes and already in
  /// the app bundle, so this resolves long before the rest of startup does;
  /// it is started, never awaited, and can never hold the app up.
  static Future<void> preload() async {
    if (_layers != null) return;
    await (_inFlight ??= _compile());
  }

  static Future<void> _compile() async {
    try {
      final source = _source ??= await ColdStartArtworkBytes.fromBundle();
      _layers = await _MarkLayers.compile(source);
    } catch (_) {
      // No artwork is still a correctly coloured screen, which is the part
      // that matters. Never let a bundle miss become a crash on launch.
      _inFlight = null;
    }
  }

  /// Decodes [bytes] as though they had come out of the bundle, for tests.
  /// Decoding is asynchronous, so this has to be awaited inside
  /// `tester.runAsync`.
  @visibleForTesting
  static Future<void> debugPreloadArtwork(ColdStartArtworkBytes bytes) {
    releaseArtwork();
    _source = bytes;
    return preload();
  }

  /// Drops the compiled pictures. Called when the last screen goes, which on
  /// a real launch is once and for ever: the gate is one shot, so holding
  /// three display lists and a noise tile for the life of the process would
  /// be holding them for nothing.
  @visibleForTesting
  static void releaseArtwork() {
    _layers?.dispose();
    _layers = null;
    _source = null;
    _inFlight = null;
    artworkState = ColdStartArtwork.missing;
  }

  /// The mark's side, as a fraction of the shorter edge of the screen, which
  /// on any television is its height.
  ///
  /// HALF. Raised from 0.34 on 2026-09-13, after the owner watched 0.34 on the
  /// panel: "te tv itself should be much bigger than the old cold start."
  /// The old number was defended as broadcaster-ident size and the arithmetic
  /// was sound, but it was arithmetic and he was looking at the television.
  ///
  /// 0.50 is 1.47x the old in linear size and 2.16x the area, which is a
  /// different size rather than a nudge. On a 55 inch 16:9 panel the picture
  /// is 685mm tall, so the mark's box is 342mm and at three metres it subtends
  /// 6.5 degrees, up from 4.4. The set inside that box is smaller than the box
  /// -- the artwork's ink runs y 40..946 of its 1024 grid, and the cabinet
  /// itself only y 212..946 -- so the walnut stands about 245mm tall, 36% of
  /// the picture height, and the whole mark is 23% of the picture width. It
  /// reads as an object standing in the room at three metres, and it is
  /// nowhere near filling the screen, which matters because the bloom is what
  /// fills the screen. The mark still never grows during the sequence: the
  /// panel is taken by the light coming off the set, not by inflating a logo.
  static const markFraction = 0.50;

  /// Only catch the extremes. The fraction is the rule; these stop a tiny
  /// window from getting an illegible mark and a very large one from getting
  /// an absurd one.
  static const _markMin = 200.0;
  static const _markMax = 900.0;

  /// When the mark itself has finished arriving, measured from the first
  /// frame.
  ///
  /// Short of the arrival window on purpose: the mark lands, sits still for a
  /// beat, and only then can the light open out. the owner watched a build where the
  /// crescent was still moving as the floor expired and the ending read as
  /// clipped.
  static Duration get markComplete => Duration(
    microseconds:
        (ColdStartGate.arrivalWindow.inMicroseconds *
                ColdStartFrame.markLandsAt)
            .round(),
  );

  /// The earliest the whole thing can be over: the arrival, the beat of rest,
  /// and the hand-off, which on a launch where the work finished inside the
  /// floor is exactly [ColdStartGate.minimumHold]. A slower startup pushes the
  /// hand-off later, never earlier, and never shortens it.
  static Duration get washComplete =>
      ColdStartGate.arrivalWindow + ColdStartGate.handoffLead;

  @override
  State<ColdStartLoadingScreen> createState() => _ColdStartLoadingScreenState();
}

class _ColdStartLoadingScreenState extends State<ColdStartLoadingScreen>
    with TickerProviderStateMixin {
  /// The arrival: everything up to the mark standing still. It is NOT the
  /// hand-off, which is a separate controller the gate starts, because the
  /// hand-off has to land on a moment only the gate knows.
  Duration get _introDuration => widget.arrival ?? ColdStartGate.arrivalWindow;

  Duration get _washDuration => widget.handoffLead ?? ColdStartGate.handoffLead;

  /// The idle. Slow on purpose: this is a pilot light, not a progress bar.
  static const _breathDuration = Duration(milliseconds: 4200);

  AnimationController? _intro;
  AnimationController? _wash;
  AnimationController? _breath;
  Listenable? _repaint;

  _MarkLayers? _layers;

  /// The mark was not there when this first built, so the arrival animation
  /// had already begun without it. Showing the tail of an entrance the viewer
  /// never saw the start of looks like a glitch, so a late mark is drawn
  /// settled instead: a still mark beats an empty ground.
  bool _artworkArrivedLate = false;
  bool _reduceMotion = false;
  bool _motionResolved = false;

  @override
  void initState() {
    super.initState();
    // The set warming up. Fired here rather than from the gate because this is
    // the widget that knows the animation has actually begun, and the sound is
    // timed against that animation: the thunk lands with `_strike`, the
    // degauss runs under `_open` and `_stabilise`. Never awaited, and it
    // sounds once per launch whatever the gate builds.
    unawaited(LiveSoundCues.coldStart());
    ColdStartLoadingScreen._liveScreens++;
    final ready = ColdStartLoadingScreen._layers;
    if (ready != null) {
      _layers = ready;
      ColdStartLoadingScreen.artworkState = ColdStartArtwork.preloaded;
    } else {
      unawaited(_awaitArtwork());
    }
  }

  Future<void> _awaitArtwork() async {
    final injected = widget.debugArtwork;
    if (injected != null) {
      await ColdStartLoadingScreen.debugPreloadArtwork(injected);
    } else {
      await ColdStartLoadingScreen.preload();
    }
    final layers = ColdStartLoadingScreen._layers;
    if (!mounted || layers == null) return;
    ColdStartLoadingScreen.artworkState = ColdStartArtwork.arrivedLate;
    setState(() {
      _layers = layers;
      _artworkArrivedLate = true;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Read once. The mark must not restart because a platform flag was
    // reported a frame late, and a cold start is far too short to be worth
    // reacting to a mid-flight settings change.
    if (_motionResolved) return;
    _motionResolved = true;
    _reduceMotion = systemReduceMotion(context);
    if (_reduceMotion) return;
    final wash = _wash = AnimationController(
      vsync: this,
      duration: _washDuration,
    );
    final intro = _intro = AnimationController(
      vsync: this,
      duration: _introDuration,
    )..forward();
    final breath = _breath = AnimationController(
      vsync: this,
      duration: _breathDuration,
    )..repeat(reverse: true);
    _repaint = Listenable.merge([intro, wash, breath]);
    // The hand-off runs on the gate and on nothing else. Until the gate says
    // it is about to open, the mark arrives and then idles: for a tenth of a
    // second on a warm launch, or for as long as a cold server takes.
    widget.handoff?.addListener(_onHandoff);
    _onHandoff();
  }

  void _onHandoff() {
    if (widget.handoff?.value ?? false) _wash?.forward();
  }

  @override
  void dispose() {
    widget.handoff?.removeListener(_onHandoff);
    _intro?.dispose();
    _wash?.dispose();
    _breath?.dispose();
    if (--ColdStartLoadingScreen._liveScreens <= 0) {
      ColdStartLoadingScreen._liveScreens = 0;
      ColdStartLoadingScreen.releaseArtwork();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final layers = _layers;
    // Painted from the resolved theme, so the first frame is already the
    // household's own background rather than a white flash. The launch
    // storyboard has already put this colour up before Flutter starts; this is
    // the same colour taking over from it, which is why there is no seam.
    final background = AppColorScheme.background;
    if (layers == null) return ColoredBox(color: background);

    // Light on a light ground reads as haze rather than as a lit tube, and a
    // full-panel wash on one would be genuinely unpleasant. Every theme this
    // app ships is dark, so this is a guard, not a feature.
    final headroom = (1.0 - background.computeLuminance() * 3.2).clamp(
      0.25,
      1.0,
    );
    final dpr = MediaQuery.devicePixelRatioOf(context);

    return ColoredBox(
      color: background,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final shortest = math.min(
            constraints.maxWidth.isFinite ? constraints.maxWidth : 0,
            constraints.maxHeight.isFinite ? constraints.maxHeight : 0,
          );
          final mark = (shortest * ColdStartLoadingScreen.markFraction).clamp(
            ColdStartLoadingScreen._markMin,
            ColdStartLoadingScreen._markMax,
          );
          // The painter owns the whole screen, because by the end the light
          // does. It is the only thing in the tree that changes, so it gets
          // its own layer and a repainting frame never touches the app
          // mounted underneath it.
          return RepaintBoundary(
            child: CustomPaint(
              isComplex: false,
              willChange: !_reduceMotion,
              painter: _MarkPainter(
                layers: layers,
                mark: mark,
                headroom: headroom,
                devicePixelRatio: dpr,
                // Reduce Motion, or a mark that turned up after its own
                // entrance: the settled frame, and no wash either way.
                intro: _artworkArrivedLate ? null : _intro,
                wash: _wash,
                breath: _breath,
                repaint: _artworkArrivedLate ? _breath : _repaint,
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// The choreography
// ---------------------------------------------------------------------------

/// Every number the painter needs for one frame, derived from the intro's
/// progress, the idle's phase and how far the wash has been released.
///
/// Split out from the painting so the timings can be read, and tested, on
/// their own: that the beats run in the order a television wakes up in, that
/// the mark lands at [markLandsAt] with room to spare inside the floor, that
/// the wash opens rather than blinks, and that [layerCount] and
/// [fullScreenFills] -- which are literally the branches the painter takes,
/// not a model of them -- are zero everywhere they can be.
@immutable
class ColdStartFrame {
  const ColdStartFrame._({
    required this.cabinetAlpha,
    required this.cabinetScale,
    required this.cabinetRise,
    required this.warmth,
    required this.aerialAlpha,
    required this.aerialAngle,
    required this.tubeOpen,
    required this.tubeWidth,
    required this.strike,
    required this.glow,
    required this.scanlines,
    required this.curvature,
    required this.moonAlpha,
    required this.moonRise,
    required this.rim,
    required this.wash,
    required this.washSpread,
  });

  // The arrival, as fractions of the intro controller, whose duration is
  // ColdStartGate.arrivalWindow: the floor MINUS the hand-off lead, 1345ms at
  // the current 1800 and 455. Milliseconds in the comments are from the first
  // frame at those numbers. Fractions rather than absolute times, so that
  // changing either constant compresses the sequence instead of truncating it.
  //
  // The hand-off is deliberately NOT on this timeline. It is a separate
  // controller the gate starts, because the only moment it can correctly land
  // on is one the gate knows and the screen does not.

  /// 0 - 301ms. The set arrives, barely moving.
  static const _cabinetIn = (0.0, 0.224);

  /// 0 - 439ms. And settles onto its legs, with one small overshoot.
  static const _cabinetSettle = (0.0, 0.326);

  /// 0 - 539ms. The walnut warms from cold: desaturated and blue at
  /// switch-on, full colour once the set is running.
  static const _warm = (0.0, 0.401);

  /// 140 - 360ms. The aerial fades in,
  static const _aerialIn = (0.104, 0.268);

  /// 140 - 650ms, and tips upright, overshooting once with the weight of a
  /// metal rod before coming to rest.
  static const _aerialSettle = (0.104, 0.483);

  /// 360 - 480ms. The tube strikes: a bright line across the middle of the
  /// glass, the way a valve set does before it has a picture.
  static const _strike = (0.268, 0.357);

  /// 439 - 760ms. The line opens vertically into a picture,
  static const _open = (0.326, 0.565);

  /// 760 - 1060ms, overshooting in brightness and settling to a steady
  /// phosphor.
  static const _stabilise = (0.565, 0.788);

  /// 360 - 1100ms. Scanlines and the curve of the glass show while the picture
  /// is unstable, and go once it is not.
  static const _scanIn = (0.268, 0.445);
  static const _scanOut = (0.565, 0.818);

  /// 730 - 1260ms. The crescent rises into the light.
  static const _moonIn = (0.543, 0.684);
  static const _moonRise = (0.543, 0.937);

  /// 790 - 1260ms. The screen light catches its leading edge, and lets go as
  /// it settles.
  static const _rimIn = (0.587, 0.773);
  static const _rimOut = (0.847, 0.937);

  /// 1260ms of 1345. The mark is complete and still, with 85ms of the arrival
  /// window left over. What follows is the hand-off, not the mark, and it may
  /// be a moment away or many seconds away depending on the server.
  static const markLandsAt = 0.937;

  // The hand-off, as fractions of ITS controller, whose duration is
  // ColdStartGate.handoffLead.

  // The hand-off has a shape, not a ramp: it rises, it CRESTS, and it resolves
  // to a lit field that Home then appears out of. The crest is deliberately
  // not at the end. Three reasons. Home paints over the last frame, so
  // whatever is on screen at the very end is replaced rather than seen, and
  // putting the most dramatic instant there spends it on nothing. Cutting
  // from peak luminance straight to Home is the same jarring step this screen
  // avoids at the other end. And an event needs an offset as well as an onset
  // to read as having completed; a crest with nothing after it reads as an
  // interruption.

  /// 0 - 806ms of 1300. The rise: the light leaves the tube and takes the
  /// room, on a sine ease with zero derivative at the start so it cannot
  /// blink on.
  static const _washOn = (0.0, 0.62);

  /// 806 - 910ms. The crest holds near peak. Short, but it is the frame the
  /// whole thing exists for and it needs to be still long enough to be read.
  static const _washHold = (0.62, 0.70);

  /// 910 - 1261ms. Resolve: back down to a lit field, not to nothing.
  static const _washOff = (0.70, 0.97);

  /// Where it resolves to, as a fraction of the crest. Well above the old
  /// peak of 0.26, so the room is still visibly full of light when Home
  /// arrives and the hand-off reads as continuous rather than as a cut.
  static const _washRest = 0.45;

  /// Peak brightness of the tube, as a multiple of the settled phosphor. A
  /// tube that arrives exactly at its final brightness looks switched on
  /// rather than warmed up.

  static const _overshoot = 1.18;

  final double cabinetAlpha;
  final double cabinetScale;

  /// Fraction of the mark's side that the whole set -- cabinet and the aerial
  /// bolted to it -- is still below its rest.
  final double cabinetRise;

  /// 0 cold, 1 the walnut at full colour.
  final double warmth;

  final double aerialAlpha;

  /// Radians off upright. Negative is anticlockwise; it crosses zero once.
  final double aerialAngle;

  /// Fraction of the glass's height that has a picture in it.
  final double tubeOpen;

  /// Fraction of the glass's width the picture has reached.
  final double tubeWidth;

  /// The strike line across the middle of the glass.
  final double strike;

  /// The phosphor: 1 is the steady level, above 1 during the warm-up
  /// overshoot, modulated by the idle breath once the arrival is over.
  final double glow;

  final double scanlines;

  /// How pronounced the curve of the glass reads. 1 while the picture is
  /// unstable, a small steady value after.
  final double curvature;

  final double moonAlpha;

  /// Fraction of the mark's side the crescent is still below its rest.
  /// Negative once, at the top of its single overshoot.
  final double moonRise;

  /// The screen light on the crescent's leading edge.
  final double rim;

  /// The full-panel wash, 0 to 1 of its peak alpha. Driven by the gate, not
  /// by the arrival: it is 0 for as long as the app is still starting up.
  final double wash;

  /// How far the wash has spread, 0 at the tube and 1 past the far corner of
  /// the panel.
  final double washSpread;

  /// The frame at arrival progress [p], with the idle at phase [breath] and
  /// the gate's hand-off [handoff] of the way through its own lead.
  factory ColdStartFrame.at(double p, double breath, [double handoff = 0.0]) {
    final settleIn = _eased(p, _cabinetSettle, _backOut(1.2));
    final aerial = _eased(p, _aerialSettle, _backOut(2.2));
    final rise = _eased(p, _moonRise, _backOut(1.6));

    // Brightness: nothing, then the strike, then the picture opening past its
    // final level, then easing back down to it.
    double glow;
    if (p <= _open.$1) {
      glow = _eased(p, _strike, Curves.easeOut) * 0.55;
    } else if (p <= _stabilise.$1) {
      glow = 0.55 + (_overshoot - 0.55) * _eased(p, _open, Curves.easeOutCubic);
    } else {
      glow =
          _overshoot -
          (_overshoot - 1.0) * _eased(p, _stabilise, Curves.easeInOut);
    }
    // Rise, crest, resolve.
    final double washIn;
    if (handoff <= _washHold.$1) {
      washIn = _eased(handoff, _washOn, Curves.easeInOutSine);
    } else if (handoff <= _washOff.$1) {
      washIn = 1.0;
    } else {
      washIn =
          1.0 -
          (1.0 - _washRest) * _eased(handoff, _washOff, Curves.easeInOutSine);
    }
    // The mark breathes only in the gap between landing and the gate calling
    // time: nothing pulses during the arrival, and nothing pulses during the
    // hand-off. Off within the first 195ms of the hand-off and stays off --
    // tied to the hand-off having STARTED, not to how bright it is, or the
    // breath comes back as the wash resolves and the set is quietly pulsing
    // underneath the one moment that is supposed to be still.
    final idleWeight =
        _eased(p, (markLandsAt, 1.0), Curves.easeInOut) *
        (1.0 - _eased(handoff, (0.0, 0.15), Curves.easeInOut));
    final idle =
        1.0 - 0.10 * idleWeight * (1.0 - Curves.easeInOut.transform(breath));

    final strikeUp = _eased(p, (_strike.$1, _strike.$1 + 0.05), Curves.easeOut);
    final strikeDown = _eased(p, (_strike.$2, _stabilise.$1), Curves.easeInOut);

    return ColdStartFrame._(
      cabinetAlpha: _eased(p, _cabinetIn, Curves.easeOut),
      cabinetScale: 0.955 + 0.045 * settleIn,
      cabinetRise: 0.030 * (1.0 - settleIn),
      warmth: _eased(p, _warm, Curves.easeInOut),
      aerialAlpha: _eased(p, _aerialIn, Curves.easeOut),
      aerialAngle: -0.16 * (1.0 - aerial),
      tubeOpen: _eased(p, _open, Curves.easeOutCubic),
      tubeWidth:
          0.18 +
          0.82 * _eased(p, (_strike.$1, _open.$1 + 0.03), Curves.easeOutCubic),
      strike: strikeUp * (1.0 - strikeDown),
      glow: glow * idle,
      scanlines:
          _eased(p, _scanIn, Curves.easeOut) *
          (1.0 - _eased(p, _scanOut, Curves.easeInOut)),
      curvature: 1.0 - 0.62 * _eased(p, _stabilise, Curves.easeInOut),
      moonAlpha: _eased(p, _moonIn, Curves.easeOut),
      // 0.20 rather than the old 0.17 because the start point moved with the
      // crescent. It has to begin far enough down that the glass clip hides
      // most of it, or a moonrise starts with the moon already risen. At 205
      // units the crescent's ink starts at y=542 against a glass bottom of
      // 572, so a sliver shows and the rest comes up into the light.
      moonRise: 0.20 * (1.0 - rise),
      rim:
          _eased(p, _rimIn, Curves.easeOut) *
          (1.0 - _eased(p, _rimOut, Curves.easeInOut)),
      wash: washIn,
      // Still decelerating when the lead runs out, so the last frame before
      // Home appears is the slowest one rather than the fastest.
      washSpread: Curves.easeOutCubic.transform(handoff.clamp(0.0, 1.0)),
    );
  }

  /// The mark complete and at rest, with no hand-off at all: what Reduce
  /// Motion draws for the whole of the hold, and what a mark that arrived
  /// after its own entrance draws.
  factory ColdStartFrame.settled([double breath = 0.5]) =>
      ColdStartFrame.at(markLandsAt, breath);

  /// How many `saveLayer` calls this frame costs.
  ///
  /// This is the branch the painter takes, not a description of it: a layer
  /// exists only where something is part way through fading in or being
  /// colour-shifted, which is to say only during the arrival. Once the mark
  /// has landed this is 0, and both the hand-off wash and the idle that covers
  /// a slow startup run with no offscreen buffer anywhere.
  int get layerCount =>
      (needsCabinetLayer ? 1 : 0) +
      (needsAerialLayer ? 1 : 0) +
      (needsMoonLayer ? 1 : 0) +
      (needsRimLayer ? 1 : 0);

  /// Whether the group is drawn at all this frame. A group that has not
  /// started arriving is skipped outright, layer and all, which is why these
  /// have to be part of the count rather than assumed.
  bool get drawsCabinet => cabinetAlpha > 0;
  bool get drawsAerial => aerialAlpha > 0;
  bool get drawsMoon => moonAlpha > 0;

  bool get needsCabinetLayer =>
      drawsCabinet && (cabinetAlpha < 1.0 || warmth < 1.0);
  bool get needsAerialLayer => drawsAerial && aerialAlpha < 1.0;
  bool get needsMoonLayer => drawsMoon && moonAlpha < 1.0;
  bool get needsRimLayer => drawsMoon && rim > 0.004;

  /// How many times this frame shades something the size of the whole panel.
  ///
  /// The wash and the dither that goes with it are the only draws on this
  /// screen that can be that big, they are both a single rectangle each, and
  /// each is drawn only over the circle the light has actually reached. So
  /// this is 0 for the whole arrival and for the whole of however long the
  /// app takes to start, and 2 only for the last stretch of the hand-off.
  int get fullScreenFills => wash > 0.004 ? 2 : 0;
}

/// [curve] applied across the sub-range [span] of a 0..1 timeline.
double _eased(double t, (double, double) span, Curve curve) {
  if (t <= span.$1) return 0;
  if (t >= span.$2) return 1;
  return curve.transform((t - span.$1) / (span.$2 - span.$1));
}

/// A curve that overshoots its target once and settles. [s] is how far: about
/// five per cent of the travel per unit.
///
/// One overshoot and no more. A physical object with mass does this; a spring
/// with a cartoon on the end of it bounces twice, which is the register this
/// screen must not be in.
Curve _backOut(double s) => _BackOutCurve(s);

class _BackOutCurve extends Curve {
  const _BackOutCurve(this.s);

  final double s;

  @override
  double transformInternal(double t) {
    final u = t - 1.0;
    return 1.0 + (s + 1.0) * u * u * u + s * u * u;
  }
}

// ---------------------------------------------------------------------------
// The painting
// ---------------------------------------------------------------------------

/// Geometry of the mark, in the artwork's own 1024-unit grid. These read
/// straight off the SVG mark the set was built from (tools/moontv_logo.svg,
/// the source of record for the renderer's proportions) rather than being
/// guessed, and the front-on render puts the set back on exactly this grid.
class _Grid {
  /// The glass. `<rect x="194" y="308" width="484" height="264" rx="52">`.
  static final glass = RRect.fromLTRBR(
    194,
    308,
    678,
    572,
    const Radius.circular(52),
  );
  static const glassCentre = Offset(436, 440);

  /// Where the aerial's rods meet the cabinet, which is what it pivots on.
  static const aerialPivot = Offset(512, 245);

  /// How far, and which way, the rim copy of the crescent is nudged: 6 grid
  /// units along the crescent's own bright limb, which is the outer disc's
  /// centre minus the cut disc's, normalised, and points down and to the left.
  ///
  /// **Why it is no longer derived.** The rim used to take its direction from
  /// `glassCentre - moonCentre`, on the premise that the crescent floated off
  /// the screen and was lit BY it. That premise is gone.
  ///
  /// The crescent moved onto the glass on 2026-09-14. It was drawn at
  /// `cx="512" cy="405" r="132"`, centred on the middle of the 1024 grid, but
  /// the screen is not in the middle of the grid: the speaker grille takes the
  /// right-hand 152 units of the cabinet, so the glass is centred on x=436. Its
  /// ink also ran from y=273 against a glass that starts at y=308, so 35 units
  /// of it sat on the walnut. the owner: *"the cold open moon is wierdly not in the
  /// tv screen."* It is now `cx="444" cy="440" r="103"`, centred on the glass.
  ///
  /// With the crescent on the glass those two points are 8 units apart, so the
  /// derived vector became noise. A crescent's lit limb is its thick outer edge
  /// whatever is behind it, which is what this is. See the CRESCENT PLACEMENT
  /// note in the SVG.
  static const crescentLimbNudge = Offset(-5.1738, 3.0384);

  /// Bounds, in grid units, of each group's ink. A `saveLayer` costs its
  /// area, so it is worth knowing where the ink actually is.
  static const aerialInk = Rect.fromLTRB(250, 20, 774, 300);
  static const setInk = Rect.fromLTRB(80, 200, 944, 960);

  /// Measured, not guessed: the crescent's ink is 341.2, 337.2 to 531.2, 543.0
  /// after the move. Padded by 10 for the rim copy's nudge and antialiasing.
  static const moonInk = Rect.fromLTRB(331, 327, 541, 553);
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({
    required this.layers,
    required this.mark,
    required this.headroom,
    required this.devicePixelRatio,
    required this.intro,
    required this.wash,
    required this.breath,
    required super.repaint,
  });

  final _MarkLayers layers;

  /// The side of the mark itself, in logical pixels. The painter's box is the
  /// whole screen.
  final double mark;

  /// How much of the glow the background can take before it reads as haze.
  final double headroom;

  final double devicePixelRatio;

  /// Null under Reduce Motion and for a mark that arrived late: the frame is
  /// drawn settled, and there is no hand-off.
  final Animation<double>? intro;

  /// The gate's hand-off, 0 until it says the gate is about to open.
  final Animation<double>? wash;

  final Animation<double>? breath;

  @override
  void paint(Canvas canvas, Size size) {
    final b = breath?.value ?? 0.5;
    final f = intro == null
        ? ColdStartFrame.settled(b)
        : ColdStartFrame.at(intro!.value, b, wash?.value ?? 0.0);

    final scale = mark / 1024.0;
    final origin = Offset(
      (size.width - mark) / 2,
      (size.height - mark) / 2,
    );
    final tube = origin + _Grid.glassCentre * scale;

    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.scale(scale);
    // The set arrives as ONE object: the aerial is bolted to the cabinet, so
    // it rides the same rise and the same settle and only its own tipping is
    // its own. Giving them separate arrivals leaves the rods hanging a few
    // pixels off the walnut for the first third of a second, which at 4K is
    // ten device pixels of daylight and reads as two layers rather than a
    // television.
    canvas.translate(512, 512 + f.cabinetRise * 1024);
    canvas.scale(f.cabinetScale);
    canvas.translate(-512, -512);
    _paintAerial(canvas, f);
    _paintCabinet(canvas, f);
    _paintTube(canvas, f);
    canvas.restore();

    // From here on, screen space: the light is not part of the artwork and by
    // the end of the sequence it is very much bigger than it.
    _paintSpill(canvas, size, f, tube);
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.scale(scale);
    _paintCrescent(canvas, f);
    canvas.restore();
    final lit = _paintWash(canvas, size, f, tube);
    _paintDither(canvas, f, lit);
  }

  void _paintAerial(Canvas canvas, ColdStartFrame f) {
    if (!f.drawsAerial) return;
    canvas.save();
    canvas.translate(_Grid.aerialPivot.dx, _Grid.aerialPivot.dy);
    canvas.rotate(f.aerialAngle);
    canvas.translate(-_Grid.aerialPivot.dx, -_Grid.aerialPivot.dy);
    if (f.needsAerialLayer) {
      // Bounded to the rods, not to the mark: a layer costs its area.
      canvas.saveLayer(
        _Grid.aerialInk,
        Paint()..color = Color.fromRGBO(0, 0, 0, f.aerialAlpha),
      );
    }
    layers.draw(canvas, layers.antenna);
    if (f.needsAerialLayer) canvas.restore();
    canvas.restore();
  }

  void _paintCabinet(Canvas canvas, ColdStartFrame f) {
    if (!f.drawsCabinet) return;
    if (f.needsCabinetLayer) {
      // One layer carries both the fade and the cold walnut, because a second
      // one would cost a second offscreen buffer for nothing.
      canvas.saveLayer(
        _Grid.setInk,
        Paint()
          ..color = Color.fromRGBO(0, 0, 0, f.cabinetAlpha)
          ..colorFilter = ColorFilter.matrix(_warmMatrix(f.warmth)),
      );
    }
    layers.draw(canvas, layers.tvSet);
    if (f.needsCabinetLayer) canvas.restore();
  }

  /// Everything inside the glass: the phosphor, the strike line, the
  /// scanlines and the curve of the tube. All of it clipped to the glass, so
  /// the light never runs across the walnut -- which is what gives away a glow
  /// drawn as one rectangle over the whole mark.
  void _paintTube(Canvas canvas, ColdStartFrame f) {
    final glow = f.glow * headroom;
    if (glow <= 0.001) return;

    final glass = _Grid.glass;
    final outer = glass.outerRect;
    final centre = _Grid.glassCentre;

    canvas.save();
    canvas.clipRRect(glass);
    // The picture opens out of a line. Clipping rather than fading is what
    // makes it read as a tube rather than as a lamp.
    final halfH = math.max(outer.height / 2 * f.tubeOpen, 1.6);
    final halfW = outer.width / 2 * f.tubeWidth;
    canvas.clipRect(
      Rect.fromCenter(
        center: centre,
        width: halfW * 2,
        height: halfH * 2 + 3.2,
      ),
    );

    // Phosphor. Six stops rather than three: a low-alpha ramp across 250
    // logical pixels of a 4K panel is exactly where an eight-bit gradient
    // shows its steps, and shaping the falloff stops any one step spreading
    // wide enough to read as a ring. The dither pass finishes the job.
    final radius = outer.width * (0.36 + 0.26 * f.tubeOpen);
    canvas.drawRect(
      outer,
      Paint()
        ..shader = ui.Gradient.radial(centre, radius, <Color>[
          _phosphorCore.withValues(alpha: 0.52 * glow),
          _phosphorCore.withValues(alpha: 0.40 * glow),
          _phosphorMid.withValues(alpha: 0.26 * glow),
          _phosphorMid.withValues(alpha: 0.13 * glow),
          _phosphorEdge.withValues(alpha: 0.05 * glow),
          _phosphorEdge.withValues(alpha: 0.0),
        ], const <double>[0.0, 0.22, 0.45, 0.66, 0.86, 1.0])
        ..blendMode = BlendMode.plus,
    );

    // The strike: the bright line a valve set puts up before it has a picture.
    if (f.strike > 0.004) {
      canvas.drawRect(
        Rect.fromCenter(center: centre, width: halfW * 2, height: 5.0),
        Paint()
          ..shader = ui.Gradient.linear(
            Offset(centre.dx - halfW, centre.dy),
            Offset(centre.dx + halfW, centre.dy),
            <Color>[
              _phosphorCore.withValues(alpha: 0.0),
              _phosphorCore.withValues(alpha: 0.95 * f.strike * headroom),
              _phosphorCore.withValues(alpha: 0.0),
            ],
            const <double>[0.0, 0.5, 1.0],
          )
          ..blendMode = BlendMode.plus
          ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 2.2),
      );
    }

    // Scanlines. Sixteen across the glass, which at the size the mark is drawn
    // is about fourteen device pixels of period: visible as lines on a 4K
    // panel, far too coarse to shimmer. They are gone by the time the picture
    // is stable, so nothing permanent is asked of the panel.
    if (f.scanlines > 0.004) {
      const period = 264.0 / 16.0;
      final dark = 0.30 * f.scanlines;
      canvas.drawRect(
        outer,
        Paint()
          ..shader = ui.Gradient.linear(
            Offset(0, outer.top),
            Offset(0, outer.top + period),
            <Color>[
              const Color(0x00000000),
              Color.fromRGBO(0, 0, 0, dark),
              Color.fromRGBO(0, 0, 0, dark),
              const Color(0x00000000),
            ],
            const <double>[0.0, 0.34, 0.66, 1.0],
            TileMode.repeated,
          ),
      );
    }

    // The curve of the glass: a tube is not flat, and the corners of a
    // spherical face are always further from the gun than the middle is.
    canvas.drawRect(
      outer,
      Paint()
        ..shader = ui.Gradient.radial(
          centre.translate(0, -18),
          outer.width * 0.62,
          <Color>[
            const Color(0x00000000),
            Color.fromRGBO(0, 0, 0, 0.10 * f.curvature),
            Color.fromRGBO(0, 0, 0, 0.46 * f.curvature),
          ],
          const <double>[0.0, 0.62, 1.0],
        ),
    );

    // THE FLARE. During the hand-off the tube goes white from the middle out,
    // inside its own glass, BEFORE the room does. The order is what makes it
    // read as the set doing this rather than as a light being turned on
    // somewhere behind it: the picture blows out, and then what is in the
    // picture comes out into the room.
    if (f.wash > 0.004) {
      final flare = (f.wash * headroom).clamp(0.0, 1.0);
      canvas.drawRect(
        outer,
        Paint()
          ..shader = ui.Gradient.radial(centre, outer.width * 0.78, <Color>[
            _washCore.withValues(alpha: 0.88 * flare),
            _washCore.withValues(alpha: 0.72 * flare),
            _washNear.withValues(alpha: 0.48 * flare),
          ], const <double>[0.0, 0.45, 1.0])
          ..blendMode = BlendMode.plus,
      );
    }
    canvas.restore();
  }

  /// The light that leaves the tube and lands on the cabinet. Small, constant,
  /// and in front of the walnut because that is where it falls.
  void _paintSpill(Canvas canvas, Size size, ColdStartFrame f, Offset tube) {
    final glow = f.glow * headroom * f.tubeOpen;
    if (glow <= 0.001) return;
    final radius = mark * 0.62;
    canvas.drawRect(
      Rect.fromCircle(center: tube, radius: radius).intersect(
        Offset.zero & size,
      ),
      Paint()
        ..shader = ui.Gradient.radial(tube, radius, <Color>[
          _phosphorMid.withValues(alpha: 0.17 * glow),
          _phosphorMid.withValues(alpha: 0.10 * glow),
          _phosphorEdge.withValues(alpha: 0.045 * glow),
          _phosphorEdge.withValues(alpha: 0.014 * glow),
          _phosphorEdge.withValues(alpha: 0.0),
        ], const <double>[0.0, 0.28, 0.52, 0.78, 1.0])
        ..blendMode = BlendMode.plus,
    );
  }

  void _paintCrescent(Canvas canvas, ColdStartFrame f) {
    if (!f.drawsMoon) return;
    canvas.save();
    // The crescent is a picture ON the tube, so the tube is what bounds it.
    // Without this the rise begins on the walnut and the moon slides up over
    // the cabinet and the lower grille before reaching the screen, which is
    // the same complaint the placement fix answered, just in motion.
    canvas.clipRRect(_Grid.glass);
    canvas.translate(0, f.moonRise * 1024);

    // The phosphor catching its limb. The same display list drawn once more,
    // nudged along the crescent's own bright edge and flattened to white, so a
    // fringe of it shows there and the crescent itself covers the rest. A mask
    // would want a second offscreen buffer; this wants none beyond the one the
    // fade is already paying for.
    if (f.needsRimLayer) {
      const nudge = _Grid.crescentLimbNudge;
      canvas.saveLayer(
        _Grid.moonInk,
        Paint()
          ..colorFilter = ColorFilter.mode(
            _phosphorCore.withValues(
              alpha: 0.85 * f.rim * f.moonAlpha * headroom,
            ),
            BlendMode.srcIn,
          )
          ..blendMode = BlendMode.plus,
      );
      canvas.translate(nudge.dx, nudge.dy);
      layers.draw(canvas, layers.moon);
      canvas.restore();
    }

    if (f.needsMoonLayer) {
      canvas.saveLayer(
        _Grid.moonInk,
        Paint()..color = Color.fromRGBO(0, 0, 0, f.moonAlpha),
      );
    }
    layers.draw(canvas, layers.moon);
    if (f.needsMoonLayer) canvas.restore();
    canvas.restore();
  }

  /// The closing beat: the light comes out of the tube and takes the panel.
  ///
  /// It is the app's own gradient -- the crescent's four stops, which are the
  /// stops the household sees on every screen after this one -- so what fills
  /// the television is the product's colour and not a white flash. It is drawn
  /// only over the circle the light has actually reached, so the frames that
  /// shade the whole of 3840 x 2160 are the last handful and not the whole
  /// sequence. Returns the lit rectangle, for the dither pass.
  Rect _paintWash(Canvas canvas, Size size, ColdStartFrame f, Offset tube) {
    final screen = Offset.zero & size;
    if (f.wash <= 0.004) {
      return Rect.fromCircle(center: tube, radius: mark * 0.62).intersect(
        screen,
      );
    }
    // The light travels as a circle, and while it is still travelling that
    // circle has an edge somewhere on the panel. So the outermost stop is
    // TRANSPARENT, and the colour is carried by the stop inside it: the
    // leading edge is a fade, never a cut. With a rim alpha of 0.09 instead,
    // the spread shows as a faint purple ring crossing the screen, which at
    // the size the mark is now drawn reaches about six parts in 255 at its
    // worst -- the same order as the dither square that had to be fixed.
    //
    // The radius overshoots the far corner by a quarter so that the corner
    // lands at 0.80 of the gradient, where there is still colour, rather than
    // out in the transparent stop.
    final corner = _cornerDistance(size, tube) / 0.80;
    final radius = ui.lerpDouble(mark * 0.55, corner, f.washSpread)!;
    final a = f.wash * headroom;
    final lit = Rect.fromCircle(center: tube, radius: radius).intersect(screen);
    canvas.drawRect(
      lit,
      Paint()
        ..shader = ui.Gradient.radial(tube, radius, <Color>[
          // A near-white core, not a tint. At the crest this is 0.74 additive
          // over a near-black ground, which puts the middle of the panel at
          // roughly three quarters luminance and CONSUMES the set: the walnut
          // and the crescent are inside it, so the light does not pass over
          // the television, it swallows it. The previous peak was 0.26 of a
          // mid-tone, which the owner's answer to was "couldnt even tell it
          // happened".
          _washCore.withValues(alpha: 0.74 * a),
          _washCore.withValues(alpha: 0.66 * a),
          _washNear.withValues(alpha: 0.52 * a),
          _washMid.withValues(alpha: 0.40 * a),
          // THE FRONT. A bright band a fixed fraction of the way out, so it
          // travels outward as the radius grows and sweeps across the panel.
          // This is the transient: a smooth uniform fade is the stimulus
          // people demonstrably fail to notice, and a moving luminance edge is
          // what the eye is actually tuned to.
          _washCrest.withValues(alpha: 0.62 * a),
          _washFar.withValues(alpha: 0.26 * a),
          // Transparent rim, so the leading edge is always a fade, never a cut.
          _washEdge.withValues(alpha: 0.0),
        ], const <double>[0.0, 0.16, 0.42, 0.68, 0.84, 0.93, 1.0])
        ..blendMode = BlendMode.plus,
    );
    return lit;
  }

  /// One device pixel of noise over the lit area.
  ///
  /// Every ramp on this screen is a wide, very low alpha gradient on a near
  /// black ground, and the last one covers 3840 x 2160 of it. That is the
  /// textbook case for eight-bit banding: the steps are one part in 255 and
  /// they are tens of device pixels apart, so they read as rings on a real
  /// television. A tile of plus-blended noise at one part in 255, locked to
  /// the device pixel grid so it never scales into visible grain, breaks the
  /// contours without being visible as noise and without its own rectangular
  /// edge being visible either.
  void _paintDither(Canvas canvas, ColdStartFrame f, Rect lit) {
    final tile = layers.dither;
    if (tile == null || lit.isEmpty) return;
    final strength = math.max(f.glow, f.wash * 1.4) * headroom;
    if (strength <= 0.02) return;
    final texel = 1.0 / devicePixelRatio;
    canvas.drawRect(
      lit,
      Paint()
        ..shader = ui.ImageShader(
          tile,
          TileMode.repeated,
          TileMode.repeated,
          Matrix4.diagonal3Values(texel, texel, 1).storage,
        )
        ..color = Color.fromRGBO(255, 255, 255, strength.clamp(0.0, 1.0))
        ..blendMode = BlendMode.plus,
    );
  }

  static double _cornerDistance(Size size, Offset from) {
    var worst = 0.0;
    for (final corner in <Offset>[
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ]) {
      worst = math.max(worst, (corner - from).distance);
    }
    return worst;
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.layers != layers ||
      old.mark != mark ||
      old.headroom != headroom ||
      old.devicePixelRatio != devicePixelRatio ||
      old.intro != intro ||
      old.wash != wash ||
      old.breath != breath;
}

/// The phosphor of a monochrome set is not white. These are the blue-white of
/// a P4 tube, cooling towards the edge of the glass.
const _phosphorCore = Color(0xFFD8E6FF);
const _phosphorMid = Color(0xFF9FBDF0);
const _phosphorEdge = Color(0xFF5C7FC4);

/// The wash is the mark's own gradient, `moonGrad` in
/// tools/moontv_logo.svg, read from the tube outwards: the same four
/// stops the crescent is filled with, so the panel fills with the product's
/// colour rather than with light.
///
/// Re-measured 2026-09-19 off frame 95 of the cold open's 4K master, at the
/// same time `moonGrad` was. They are no longer the app's accent stops: the
/// clip's crescent runs cyan at the top into violet at the bottom, and the
/// bloom that precedes it is cyan, so cyan is what is nearest the tube. The
/// loading screen is the frame immediately BEFORE the clip plays, so a
/// disagreement here is the one mismatch a viewer is guaranteed to see.
/// Change these and `moonGrad` together or the mark and its own wash part
/// company.
///
/// [_washCore] and [_washCrest] are not from the mark. They are what a tube
/// actually does when it is driven past its picture: the middle goes to
/// paper-white with the blue cast of the phosphor still in it. Pure white
/// would be harsher than this and would lose the family resemblance to the
/// rest of the app in the one frame everybody remembers.
const _washCore = Color(0xFFEAF6FF);
const _washCrest = Color(0xFFDCF2FF);
const _washNear = Color(0xFF10F2F3);
const _washMid = Color(0xFF49AFFA);
const _washFar = Color(0xFF805EF7);
const _washEdge = Color(0xFF8D46F6);

/// A colour matrix that goes from cold ([t] 0) to the walnut's own colour
/// ([t] 1): desaturated, dark and blue when the set is not yet running.
List<double> _warmMatrix(double t) {
  if (t >= 1.0) return _identityMatrix;
  final s = 0.42 + 0.58 * t; // saturation
  final b = 0.62 + 0.38 * t; // brightness
  final blue = (1.0 - t) * 12.0; // a cold cast, in 0..255
  const lr = 0.2126, lg = 0.7152, lb = 0.0722;
  return <double>[
    b * (lr + s * (1 - lr)), b * (lg * (1 - s)), b * (lb * (1 - s)), 0, 0, //
    b * (lr * (1 - s)), b * (lg + s * (1 - lg)), b * (lb * (1 - s)), 0, 0, //
    b * (lr * (1 - s)), b * (lg * (1 - s)), b * (lb + s * (1 - lb)), 0, blue, //
    0, 0, 0, 1, 0,
  ];
}

const _identityMatrix = <double>[
  1, 0, 0, 0, 0, //
  0, 1, 0, 0, 0, //
  0, 0, 1, 0, 0, //
  0, 0, 0, 1, 0,
];

// ---------------------------------------------------------------------------
// The artwork
// ---------------------------------------------------------------------------

/// The PNG bytes of the three layers, read from the bundle or handed in by
/// a test.
class ColdStartArtworkBytes {
  const ColdStartArtworkBytes({
    required this.antenna,
    required this.tvSet,
    required this.moon,
  });

  /// Where the layers live. Made by tools/make-brand-art.py; the same
  /// renderer and the same set as the cold open clips and the app icons.
  static const antennaAsset = 'assets/images/brand/mark_antenna.png';
  static const setAsset = 'assets/images/brand/mark_set.png';
  static const moonAsset = 'assets/images/brand/mark_moon.png';

  final Uint8List antenna;
  final Uint8List tvSet;
  final Uint8List moon;

  static Future<ColdStartArtworkBytes> fromBundle() async {
    final loaded = await Future.wait(<Future<ByteData>>[
      rootBundle.load(antennaAsset),
      rootBundle.load(setAsset),
      rootBundle.load(moonAsset),
    ]);
    return ColdStartArtworkBytes(
      antenna: loaded[0].buffer.asUint8List(),
      tvSet: loaded[1].buffer.asUint8List(),
      moon: loaded[2].buffer.asUint8List(),
    );
  }
}

/// The mark's three layers, decoded.
///
/// The aerial, the cabinet with the tube dark, and the crescent, each a
/// square bitmap that covers the whole 1024-unit grid, so drawing one is
/// drawing it into `Rect(0, 0, 1024, 1024)` of the painter's grid space and
/// the grid geometry in [_Grid] lands on it. The draw order is aerial, set,
/// crescent, as it always was; the crescent is clipped to the glass by the
/// painter, which is why it is its own layer.
class _MarkLayers {
  const _MarkLayers({
    required this.antenna,
    required this.tvSet,
    required this.moon,
    required this.dither,
  });

  /// The aerial: the two rods and nothing else.
  final ui.Image antenna;

  /// The television with its tube dark and no rods.
  final ui.Image tvSet;

  /// The crescent alone.
  final ui.Image moon;

  /// 64 x 64 of deterministic low-amplitude noise. Null if it could not be
  /// made, in which case the gradients are drawn undithered rather than not
  /// at all.
  final ui.Image? dither;

  /// The whole grid, which every layer covers.
  static const grid = Rect.fromLTWH(0, 0, 1024, 1024);

  static final Paint _layerPaint = Paint()
    ..filterQuality = FilterQuality.medium
    ..isAntiAlias = true;

  /// Draws [layer] into the grid. The source is the bitmap's whole extent;
  /// the scale transform already on the canvas takes the grid to the panel.
  void draw(Canvas canvas, ui.Image layer) {
    canvas.drawImageRect(
      layer,
      Rect.fromLTWH(0, 0, layer.width.toDouble(), layer.height.toDouble()),
      grid,
      _layerPaint,
    );
  }

  static Future<_MarkLayers> compile(ColdStartArtworkBytes bytes) async {
    final images = await Future.wait(<Future<ui.Image>>[
      _decode(bytes.antenna),
      _decode(bytes.tvSet),
      _decode(bytes.moon),
    ]);
    ui.Image? dither;
    try {
      dither = await _makeDither();
    } catch (_) {
      dither = null;
    }
    return _MarkLayers(
      antenna: images[0],
      tvSet: images[1],
      moon: images[2],
      dither: dither,
    );
  }

  static Future<ui.Image> _decode(Uint8List png) async {
    final codec = await ui.instantiateImageCodec(png);
    try {
      final frame = await codec.getNextFrame();
      return frame.image;
    } finally {
      codec.dispose();
    }
  }

  void dispose() {
    antenna.dispose();
    tvSet.dispose();
    moon.dispose();
    dither?.dispose();
  }

  /// A tile of white noise at one part in 255, premultiplied. 16KB, built
  /// once, drawn as a repeating shader.
  static Future<ui.Image> _makeDither() {
    const n = 64;
    final pixels = Uint8List(n * n * 4);
    var seed = 0x9E3779B9;
    for (var i = 0; i < n * n; i++) {
      // A plain LCG. The tile has to come out the same on every launch, so
      // that no two sets in the same house disagree about it.
      seed = (seed * 1664525 + 1013904223) & 0xFFFFFFFF;
      // ONE part in 255, never more. The tile is drawn as a rectangle and a
      // rectangle has an edge; at two or three parts in 255 that edge is a
      // faintly brighter square around the mark on a dark panel, which is a
      // worse artefact than the banding it was there to fix. One LSB is both
      // the standard dither amplitude and below the threshold at which its
      // own boundary can be seen.
      final v = (seed >> 24) & 0x01;
      pixels[i * 4] = v;
      pixels[i * 4 + 1] = v;
      pixels[i * 4 + 2] = v;
      pixels[i * 4 + 3] = v;
    }
    final done = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      pixels,
      n,
      n,
      ui.PixelFormat.rgba8888,
      done.complete,
    );
    return done.future;
  }
}
