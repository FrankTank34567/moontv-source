import 'package:flutter/foundation.dart' show precisionErrorTolerance;
import 'package:flutter/physics.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../../../util/mtv_probe.dart';
import '../../../util/system_motion.dart';

/// The one focus-driven scroll in the app: a glide that retargets.
///
/// the owner, 2026-09-25: *"the scrolling of focus on all glass panels is jerky."*
/// Every focus scroll used to be `Scrollable.ensureVisible` with a duration,
/// which is `ScrollPosition.animateTo`: a fresh 150 ms ease-out from wherever
/// the list happens to be. Three things made that jerky on the television.
///
///  1. **Every press restarted the animation.** Holding Down on the remote
///     repeats faster than 150 ms, so the list never finished a glide: each
///     repeat threw the current one away and started a new ease-out, which
///     begins at its top speed. The list went fast, slowed, snapped back to
///     fast, slowed, on every repeat. That sawtooth is the jerk.
///  2. **Two scrolls per press.** Flutter's own directional traversal calls
///     `Scrollable.ensureVisible` with `Duration.zero` before anyone else
///     sees the focus change ([FocusTraversalPolicy.defaultTraversalRequestFocusCallback]),
///     so a row that was partly off screen was first JUMPED into view, and
///     then, a frame later, the wrapper's animated centring took over from
///     the jumped position. The Live TV section policy now hands its focus
///     requests to [reveal] instead (`LiveTvSectionTraversalPolicy`).
///  3. **Three durations.** 150 ms in `FocusableWrapper`, 160 ms in the
///     Recording Manager's move, 120 ms in the Recording options rows. Every
///     caller comes through here now, so there is one motion.
///
/// The glide is a critically damped spring ([spring]) run as a
/// [ScrollActivity] of its own. A new target while it is running does not
/// replace the activity; it re-aims the same spring from the current
/// position AND the current velocity, so a repeat press bends the motion
/// instead of breaking it. From rest it covers a row in about 180 ms, close
/// to the ease-out it replaces; it cannot overshoot from rest, and from a
/// repeat it overshoots by a point or two at most and settles. Reduce Motion
/// (and VoiceOver, through [systemReduceMotion]) makes it a jump, as before.
///
/// Every scrollable above the target is glided, as `ensureVisible` walks
/// them: a card in a strip inside a page scrolls the strip and the page.
///
/// ### The probe
///
/// Each glide writes one `MTV-SCROLL` line when it ends, and one
/// `MTV-SCROLL-FRAMES` line when the engine's frame timings for it arrive
/// (they come in batches, up to a second later), at most four of each a
/// second. Debug and profile builds only, through [mtvProbe]:
///
///     MTV-SCROLL v ms=176 dist=84 retargets=0 ticks=11 expected=11 settled=1
///     MTV-SCROLL-FRAMES v n=11 late=0 worst=9.8ms
///
/// `ticks` is how many frames the glide was given; `expected` is how many the
/// display could have shown in that time; `late` is how many of the engine's
/// frames for it took longer than one refresh; `worst` is the slowest. A
/// glide with `late` above zero on a still list is the frost's cost, not the
/// motion's, and that is the number to read on the Apple TV.
class FocusGlide {
  FocusGlide._();

  /// Critically damped: the fastest approach with no bounce. Stiffness 1400
  /// on unit mass settles a row's distance in about 180 ms from rest.
  static final SpringDescription spring = SpringDescription.withDampingRatio(
    mass: 1,
    stiffness: 1400,
    ratio: 1,
  );

  /// When the spring is close enough to stop; the last half point is set
  /// exactly. Looser than the physics default so a glide ends promptly
  /// rather than creeping for frames nobody can see.
  static const Tolerance tolerance = Tolerance(distance: 0.5, velocity: 25);

  /// Reveals [context]'s box in every scrollable above it.
  ///
  /// [alignment] and [alignmentPolicy] mean what they mean to
  /// `Scrollable.ensureVisible`. [margin] grows the box that must be
  /// revealed, so a row that lifts and casts a shadow when focused is
  /// brought in with room for both rather than flush against the edge.
  static void reveal(
    BuildContext context, {
    double alignment = 0.5,
    ScrollPositionAlignmentPolicy alignmentPolicy =
        ScrollPositionAlignmentPolicy.explicit,
    EdgeInsets margin = EdgeInsets.zero,
  }) {
    final first = context.findRenderObject();
    if (first == null || !first.attached) return;
    if (first is RenderBox && !first.hasSize) return;
    final instant = systemReduceMotion(context);
    // THE SAME WALK `Scrollable.ensureVisible` MAKES, level by level. At the
    // first level the thing revealed is the focused box itself. At each
    // level out, it is the scrollable just walked out of (a strip inside a
    // page: the page reveals the STRIP), and the focused box is only the
    // part of it that must be seen. Revealing the focused box against the
    // outer viewport instead asks the strip's viewport for a vertical
    // offset, which it cannot give; the page then never moved (the
    // Recordings screen's strips, live_tv_section_page_identity_test).
    RenderObject? target;
    var level = context;
    var scrollable = Scrollable.maybeOf(context);
    while (scrollable != null) {
      final object = level.findRenderObject();
      if (object == null || !object.attached) return;
      Rect? rect;
      if (target != null && target != object) {
        // The framework's own arithmetic for the part of the inner
        // scrollable that holds the focused box.
        rect = MatrixUtils.transformRect(
          target.getTransformTo(object),
          object.paintBounds.intersect(target.paintBounds),
        );
      }
      if (margin != EdgeInsets.zero && object is RenderBox) {
        final box = rect ?? (Offset.zero & object.size);
        rect = Rect.fromLTRB(
          box.left - margin.left,
          box.top - margin.top,
          box.right + margin.right,
          box.bottom + margin.bottom,
        );
      }
      _revealIn(
        scrollable.position,
        object,
        alignment: alignment,
        alignmentPolicy: alignmentPolicy,
        rect: rect,
        instant: instant,
      );
      target ??= object;
      level = scrollable.context;
      scrollable = Scrollable.maybeOf(level);
    }
  }

  /// The offset [position] would have to be at, or null for "leave it".
  /// The same arithmetic as `ScrollPosition.ensureVisible`, kept here so the
  /// two never disagree about where a row belongs.
  static double? targetFor(
    ScrollPosition position,
    RenderObject object, {
    required double alignment,
    required ScrollPositionAlignmentPolicy alignmentPolicy,
    Rect? rect,
  }) {
    final viewport = RenderAbstractViewport.maybeOf(object);
    if (viewport == null || !position.hasPixels) return null;
    if (!position.hasContentDimensions) return null;
    double clamp(double v) =>
        v.clamp(position.minScrollExtent, position.maxScrollExtent).toDouble();
    // A reversed axis swaps what "start" and "end" mean, as the framework's
    // own _applyAxisDirectionToAlignmentPolicy does.
    var policy = alignmentPolicy;
    if (axisDirectionIsReversed(position.axisDirection)) {
      policy = switch (policy) {
        ScrollPositionAlignmentPolicy.keepVisibleAtStart =>
          ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ScrollPositionAlignmentPolicy.keepVisibleAtEnd =>
          ScrollPositionAlignmentPolicy.keepVisibleAtStart,
        ScrollPositionAlignmentPolicy.explicit =>
          ScrollPositionAlignmentPolicy.explicit,
      };
    }
    double reveal(double a) => viewport
        .getOffsetToReveal(object, a, rect: rect, axis: position.axis)
        .offset;
    switch (policy) {
      case ScrollPositionAlignmentPolicy.explicit:
        return clamp(reveal(alignment));
      case ScrollPositionAlignmentPolicy.keepVisibleAtEnd:
        final t = clamp(reveal(1.0));
        return t < position.pixels ? position.pixels : t;
      case ScrollPositionAlignmentPolicy.keepVisibleAtStart:
        final t = clamp(reveal(0.0));
        return t > position.pixels ? position.pixels : t;
    }
  }

  static void _revealIn(
    ScrollPosition position,
    RenderObject object, {
    required double alignment,
    required ScrollPositionAlignmentPolicy alignmentPolicy,
    required Rect? rect,
    required bool instant,
  }) {
    final target = targetFor(
      position,
      object,
      alignment: alignment,
      alignmentPolicy: alignmentPolicy,
      rect: rect,
    );
    if (target == null) return;
    if (instant) {
      if ((target - position.pixels).abs() >= 0.5) position.jumpTo(target);
      return;
    }
    final running = _running[position];
    if (running != null) {
      // The whole point: bend the glide that is already running.
      running.retarget(target);
      return;
    }
    if ((target - position.pixels).abs() < 0.5) return;
    if (position is! ScrollActivityDelegate) {
      // Not a standard position; the plain animation is still one motion.
      position.animateTo(
        target,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
      );
      return;
    }
    position.beginActivity(_FocusGlideActivity(
      position as ScrollActivityDelegate,
      position: position,
      to: target,
    ));
  }

  /// The glide running on each position, if any. An [Expando] rather than
  /// `ScrollPosition.activity`, which is protected; a glide registers itself
  /// when it starts and leaves when it is disposed, so a position holds at
  /// most one and a disposed position holds nothing.
  static final Expando<_FocusGlideActivity> _running =
      Expando<_FocusGlideActivity>('FocusGlide');

  /// Whether [position] is being glided right now. For tests.
  @visibleForTesting
  static bool isGliding(ScrollPosition position) => _running[position] != null;

  /// How many times the running glide on [position] has been re-aimed, or
  /// null when none is running. For tests.
  @visibleForTesting
  static int? retargetsOf(ScrollPosition position) =>
      _running[position]?._retargets;

  /// Forgets when the probe last wrote, so a test that reads the probe is
  /// not silenced by a glide in the test before it (the limit is wall-clock
  /// time, and tests run faster than it).
  @visibleForTesting
  static void resetProbeRateLimit() => _GlideProbe._resetRateLimit();
}

/// The glide itself: one [Ticker] for the activity's whole life, driving a
/// [SpringSimulation] that [retarget] replaces in place. Modelled on the
/// framework's `DrivenScrollActivity`, which is what `animateTo` runs, with
/// one deliberate difference: the clock is never restarted. A first draft
/// re-aimed by restarting an [AnimationController], and a restarted ticker
/// reports elapsed zero on its next frame, so every re-aim cost one frame of
/// no motion, and a press per frame froze the list outright. The ticker here
/// runs on; a re-aim only notes where on its clock the new spring began.
class _FocusGlideActivity extends ScrollActivity {
  _FocusGlideActivity(
    super.delegate, {
    required this.position,
    required double to,
  }) : _x = position.pixels {
    _probe = mtvProbes ? _GlideProbe(position.axis, position.pixels) : null;
    FocusGlide._running[position] = this;
    // From rest. A glide that follows another glide is a retarget of it, not
    // a new activity, so it keeps the velocity; anything else that was
    // moving the list (a drag, a fling) is not something to carry on from.
    _aim(to, 0);
    _ticker = position.context.vsync.createTicker(_onTick)..start();
  }

  final ScrollPosition position;
  late final Ticker _ticker;
  _GlideProbe? _probe;

  /// Where the glide is and how fast it is going, as of the last frame.
  double _x;
  double _v = 0;

  /// The spring in force, and the ticker time it was started at.
  late Simulation _sim;
  Duration _simStart = Duration.zero;
  Duration _elapsed = Duration.zero;

  double _target = 0;
  int _retargets = 0;
  bool _disposed = false;
  bool _settled = false;

  void _aim(double to, double velocity) {
    _target = to;
    _sim = SpringSimulation(
      FocusGlide.spring,
      _x,
      to,
      velocity,
      tolerance: FocusGlide.tolerance,
    );
    _simStart = _elapsed;
  }

  /// Re-aims the running spring at [to] from where it is and how fast it is
  /// going, so the motion stays continuous.
  void retarget(double to) {
    if ((to - _target).abs() < 0.5) return;
    _retargets++;
    _probe?.retargets++;
    _aim(to, _v);
  }

  void _onTick(Duration elapsed) {
    if (_disposed) return;
    _elapsed = elapsed;
    final t = (elapsed - _simStart).inMicroseconds / Duration.microsecondsPerSecond;
    _x = _sim.x(t);
    _v = _sim.dx(t);
    _probe?.tick(_x);
    // Overscroll means the list's edge stopped the motion; end it there,
    // as DrivenScrollActivity does.
    if (delegate.setPixels(_x).abs() >= precisionErrorTolerance) {
      delegate.goIdle();
      return;
    }
    if (_sim.isDone(t)) _end();
  }

  void _end() {
    _settled = true;
    // The spring stops within its tolerance; the last half point is set
    // exactly so the row lands where it was aimed.
    if ((position.pixels - _target).abs() < 1) delegate.setPixels(_target);
    delegate.goBallistic(_v);
  }

  @override
  void dispatchOverscrollNotification(
    ScrollMetrics metrics,
    BuildContext context,
    double overscroll,
  ) {
    OverscrollNotification(
      metrics: metrics,
      context: context,
      overscroll: overscroll,
      velocity: velocity,
    ).dispatch(context);
  }

  /// False, unlike a driven animation: a glide is short and a click or tap
  /// during it should land.
  @override
  bool get shouldIgnorePointer => false;

  @override
  bool get isScrolling => true;

  @override
  double get velocity => _v;

  @override
  void dispose() {
    _disposed = true;
    if (identical(FocusGlide._running[position], this)) {
      FocusGlide._running[position] = null;
    }
    // Ended by settling, or replaced by whatever came next (a drag, a jump,
    // a new activity): either way this glide is over and the probe reports.
    _probe?.finish(settled: _settled);
    _probe = null;
    _ticker.dispose();
    super.dispose();
  }
}

/// The `MTV-SCROLL` measurement of one glide. Debug and profile builds only;
/// never constructed in release ([mtvProbes]).
class _GlideProbe {
  _GlideProbe(this.axis, double pixels) : _last = pixels {
    _hookTimings();
  }

  final Axis axis;
  final Stopwatch _watch = Stopwatch()..start();
  double _last;
  double travelled = 0;
  int ticks = 0;
  int retargets = 0;
  int? firstFrame;
  int? lastFrame;

  /// At most this often per line kind; the rest are counted, not written.
  static const Duration _minGap = Duration(milliseconds: 250);
  static final Stopwatch _sinceStart = Stopwatch()..start();
  static Duration? _lastScrollLine;
  static Duration? _lastFramesLine;
  static int _skippedScroll = 0;
  static int _skippedFrames = 0;

  static void _resetRateLimit() {
    _lastScrollLine = null;
    _lastFramesLine = null;
    _skippedScroll = 0;
    _skippedFrames = 0;
  }

  /// The engine's frame timings, kept for attribution. Registered once;
  /// timings arrive in batches, up to a second after the frames.
  static bool _hooked = false;
  static final List<FrameTiming> _timings = <FrameTiming>[];
  static final List<_GlideProbe> _waiting = <_GlideProbe>[];
  static const int _keep = 600;

  static void _hookTimings() {
    if (_hooked) return;
    _hooked = true;
    SchedulerBinding.instance.addTimingsCallback((timings) {
      _timings.addAll(timings);
      if (_timings.length > _keep) {
        _timings.removeRange(0, _timings.length - _keep);
      }
      _flushWaiting();
    });
  }

  void tick(double pixels) {
    ticks++;
    travelled += (pixels - _last).abs();
    _last = pixels;
    final n = WidgetsBinding.instance.platformDispatcher.frameData.frameNumber;
    if (n >= 0) {
      firstFrame ??= n;
      lastFrame = n;
    }
  }

  static double _refreshHz() {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    if (views.isEmpty) return 60;
    final hz = views.first.display.refreshRate;
    return hz > 0 ? hz : 60;
  }

  void finish({required bool settled}) {
    _watch.stop();
    final ms = _watch.elapsedMilliseconds;
    final expected = (ms * _refreshHz() / 1000).round();
    final now = _sinceStart.elapsed;
    if (_lastScrollLine != null && now - _lastScrollLine! < _minGap) {
      _skippedScroll++;
    } else {
      _lastScrollLine = now;
      final skipped = _skippedScroll > 0 ? ' skipped=$_skippedScroll' : '';
      _skippedScroll = 0;
      mtvProbe(
        'MTV-SCROLL ${axis == Axis.vertical ? 'v' : 'h'} ms=$ms '
        'dist=${travelled.round()} retargets=$retargets ticks=$ticks '
        'expected=$expected settled=${settled ? 1 : 0}$skipped',
      );
    }
    // The frame line waits for the engine's timings for these frames. On a
    // build with no frame numbers (tests) there is nothing to wait for.
    if (firstFrame != null && lastFrame != null) {
      _waiting.add(this);
      _flushWaiting();
    }
  }

  static void _flushWaiting() {
    if (_waiting.isEmpty || _timings.isEmpty) return;
    final newest = _timings.last.frameNumber;
    _waiting.removeWhere((probe) {
      if (probe.lastFrame! > newest) return false;
      probe._writeFrames();
      return true;
    });
  }

  void _writeFrames() {
    final budget = Duration(microseconds: (1000000 / _refreshHz()).round());
    var n = 0, late = 0;
    Duration worst = Duration.zero;
    for (final t in _timings) {
      if (t.frameNumber < firstFrame! || t.frameNumber > lastFrame!) continue;
      n++;
      final span = t.totalSpan;
      if (span > budget) late++;
      if (span > worst) worst = span;
    }
    final now = _sinceStart.elapsed;
    if (_lastFramesLine != null && now - _lastFramesLine! < _minGap) {
      _skippedFrames++;
      return;
    }
    _lastFramesLine = now;
    final skipped = _skippedFrames > 0 ? ' skipped=$_skippedFrames' : '';
    _skippedFrames = 0;
    mtvProbe(
      'MTV-SCROLL-FRAMES ${axis == Axis.vertical ? 'v' : 'h'} n=$n late=$late '
      'worst=${(worst.inMicroseconds / 1000).toStringAsFixed(1)}ms$skipped',
    );
  }
}
