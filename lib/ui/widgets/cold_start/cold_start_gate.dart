import 'dart:async';

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/widgets.dart';

import '../../../util/system_motion.dart';
import 'cold_open_assets.dart';
import 'cold_open_playback.dart';
import 'cold_open_screen.dart';
import 'cold_open_skip.dart';
import 'cold_start_loading_screen.dart';
import '../../../util/mtv_probe.dart';

/// Whether the app is still doing the work a cold start has to finish before
/// Home is usable: dependency registration, session restore, and the first
/// data fetch -- and, separately, whether the screen has been up long enough
/// to have been seen.
///
/// The screen is up for `max(work, minimum)`, not `min`. That is the whole
/// point of it: the owner asked for a loading animation "when the app first
/// opens", which means they want to see one. With a warm disk cache home
/// hydrates in well under a second, and a screen that leaves the instant the
/// work is done is a screen nobody ever looks at. [minimumHold] is the floor;
/// the work is the ceiling; whichever is longer wins.
///
/// One shot and process wide. It starts closed, opens exactly once, and can
/// never close again, which is what makes this a cold-start screen rather than
/// a loading spinner: an app that is merely resumed from the background is the
/// same process, the gate is already open, and nothing is drawn.
class ColdStartGate extends ValueNotifier<bool> {
  ColdStartGate() : super(false);

  /// The one the app uses. Tests build their own instead.
  static final ColdStartGate instance = ColdStartGate();

  /// THE FIRST TUNABLE. How long the mark has to arrive: the set, the aerial,
  /// the tube and the crescent, plus a beat of stillness at the end.
  ///
  /// 1350ms, unchanged in substance since the 1800ms floor of 2026-09-13
  /// minus the hand-off that was carved out of it. It is a CONSTANT and the
  /// floor is derived from it, not the other way round, so that lengthening
  /// the hand-off can never quietly compress the arrival to pay for it. the owner
  /// has now watched the arrival twice and not complained about its pace; it
  /// is the part that is finished.
  static const Duration arrivalWindow = Duration(milliseconds: 1350);

  /// THE SECOND TUNABLE. How long before the gate opens the screen is told
  /// that it is about to, and therefore exactly how long the hand-off runs.
  ///
  /// 1300ms, raised from 455 on 2026-09-13 after the owner watched it on the panel:
  /// "the bloom's animation might need to be longer by a second or two ... it
  /// seemed too fast to even notice what was happening."
  ///
  /// The number is not a guess and it is not from UI motion guidance, which
  /// argues the other way: Nielsen Norman put interface animation at 100-400ms
  /// and call 500ms "a real drag", Material 3's longest duration token is
  /// 1000ms, and Android's splash screen API targets 500-1500ms while
  /// recommending the animation itself stay under 1000ms. By those, 1300ms is
  /// long. They are all about a control responding to a press, which this is
  /// not: nobody is waiting on a tap here, they are waiting on the app, and
  /// the nearest genre guidance -- splash screens -- puts the whole thing
  /// under two to three seconds with the animation up to about 1.5s.
  ///
  /// What actually decided it is the research on WHY it was invisible, which
  /// is not that it was fast. Simons, Franconeri and Reimer, "Change Blindness
  /// in the Absence of a Visual Disruption" (Perception, 2000), made large,
  /// plainly visible changes slowly and continuously and found people missed
  /// them more than 40% of the time: a smooth, low-contrast, spatially uniform
  /// change over a big area is the textbook thing the eye does not register.
  /// That is a description of the old 455ms wash at peak alpha 0.26, and it
  /// means MORE TIME ALONE WOULD HAVE MADE IT WORSE. What the eye is tuned to
  /// is a transient: abrupt luminance change captures attention, and the
  /// magnitude of that capture scales with the size of the luminance step.
  ///
  /// So the length is here to give a travelling luminance front room to cross
  /// the panel and to give the crest a beat to be seen, and the drama is doing
  /// the rest. 1300ms is the bottom of the 1.2-1.8s region rather than the
  /// top, deliberately: a longer wash starts walking back towards the
  /// gradual-change case the research warns about.
  static const Duration handoffLead = Duration(milliseconds: 1300);

  /// How long the mark stays up on a genuine cold start even when there is
  /// nothing left to wait for. DERIVED: the arrival plus the hand-off, 2650ms.
  ///
  /// Raised from 1800 on 2026-09-13 to buy the longer bloom, with the owner's
  /// explicit allowance for a longer animation here. Derived rather than
  /// tunable so the two halves cannot drift and so the arrival cannot be
  /// silently squeezed: to change the floor, change one of the two halves and
  /// say which.
  static Duration get minimumHold => arrivalWindow + handoffLead;

  /// Last resort. Startup that never reports itself finished (an unreachable
  /// server, a session restore that hangs past its own timeouts) must not trap
  /// the viewer behind a logo, so the screen lifts on its own and shows
  /// whatever the app did get to.
  static const Duration safetyTimeout = Duration(seconds: 20);

  Stopwatch? _clock;
  Timer? _handoffFloorTimer;
  Timer? _openTimer;
  Timer? _safetyTimer;
  bool _workDone = false;

  /// True until [beginHold] says otherwise, so a gate nothing is holding (a
  /// unit test driving the home view model, say) opens the moment the work
  /// reports in rather than waiting on a timer that was never started.
  bool _handoffFloorElapsed = true;
  String _reason = 'none';
  int _workDoneAtMs = 0;
  int _handoffAtMs = 0;
  bool _reported = false;
  Duration _lead = Duration.zero;
  Duration _hold = Duration.zero;

  final ValueNotifier<bool> _handingOff = ValueNotifier<bool>(false);

  /// Goes true exactly [effectiveHandoffLead] before the gate opens, and never
  /// goes back. The screen listens to this to start its hand-off, which is the
  /// only thing that makes the light stop spreading at the same instant Home
  /// appears rather than near it.
  ValueListenable<bool> get handingOff => _handingOff;

  /// The lead this gate is actually running with: [handoffLead], except that
  /// it is clamped to the hold it lives inside, and zero under Reduce Motion
  /// where there is no hand-off to make room for.
  Duration get effectiveHandoffLead => _lead;

  /// True once the startup work is done and the screen is gone.
  bool get isReady => value;

  /// Starts the clock, at the moment the screen actually reaches the screen.
  ///
  /// Idempotent, and a no-op once the gate is open.
  ///
  /// [lead] is how much of [minimum] belongs to the hand-off rather than to
  /// the arrival. It is clamped to the hold, because a hand-off longer than
  /// the hold it lives inside would begin before the screen did.
  void beginHold({Duration? minimum, Duration? timeout, Duration? lead}) {
    if (value || _clock != null) return;
    final hold = minimum ?? minimumHold;
    final wanted = lead ?? handoffLead;
    _hold = hold;
    _lead = wanted < Duration.zero
        ? Duration.zero
        : (wanted > hold ? hold : wanted);
    _clock = Stopwatch()..start();
    _handoffFloorElapsed = false;
    _handoffFloorTimer = Timer(hold - _lead, () {
      _handoffFloorElapsed = true;
      _settle();
    });
    _safetyTimer = Timer(
      timeout ?? safetyTimeout,
      () => _beginHandoff('timeout'),
    );
  }

  /// Lengthens the lead of a hold that is already running, when the picture
  /// the lead was sized for has been replaced by one that needs longer.
  ///
  /// The one caller is the cold open falling back from the clip to the
  /// painted animation. The hold was begun with the clip's 500ms dissolve,
  /// and the painted animation's hand-off is a 1300ms travelling wash: run in
  /// 500ms it is the wash the owner said on 2026-09-13 "seemed too fast to even
  /// notice what was happening" (TODO.md 16634-16641). The hold keeps its
  /// length; the hand-off starts earlier inside it.
  ///
  /// Only ever lengthens, and only before the hand-off has begun: once the
  /// screen has been told to hand off, the moment Home appears is already
  /// promised. Clamped to the hold, as [beginHold] clamps. A no-op on a gate
  /// nothing is holding, or one already open. Returns the lead now in force.
  Duration lengthenHandoffLead(Duration lead) {
    final clock = _clock;
    if (value || _handingOff.value || clock == null) return _lead;
    final wanted = lead > _hold ? _hold : lead;
    if (wanted <= _lead) return _lead;
    _lead = wanted;
    if (_handoffFloorElapsed) return _lead;
    _handoffFloorTimer?.cancel();
    final left = _hold - _lead - clock.elapsed;
    _handoffFloorTimer = Timer(left.isNegative ? Duration.zero : left, () {
      _handoffFloorElapsed = true;
      _settle();
    });
    return _lead;
  }

  /// Declares the startup work finished, naming what finished it. Safe to call
  /// from anywhere, any number of times; only the first call does anything.
  ///
  /// This does not necessarily take the screen away: it takes it away once the
  /// minimum has also elapsed.
  void markReady(String reason) {
    if (value || _workDone) return;
    _workDone = true;
    _reason = reason;
    _workDoneAtMs = _clock?.elapsedMilliseconds ?? 0;
    _settle();
  }

  void _settle() {
    if (value || _handingOff.value || !_workDone || !_handoffFloorElapsed) {
      return;
    }
    _beginHandoff(_reason);
  }

  /// Takes the cold open away NOW, naming what took it.
  ///
  /// The one route that does not hand off. Every other route into [_open]
  /// spends a lead dissolving the picture into Home, because the picture is
  /// finishing and a cut would be a jolt. A skip is the opposite: the viewer
  /// has pressed a button to say they have seen enough of it, and half a
  /// second of the thing they just dismissed fading politely away is the
  /// splash refusing to leave. Immediate, and the floor, the safety timeout
  /// and any hand-off already counting down are all cancelled with it.
  ///
  /// Idempotent, and a no-op once the gate is open. It does NOT stop the
  /// cold-open sound: that is an `AudioServicesPlaySystemSound` fired at the
  /// native layer and there is nothing to stop it with, so a skip at 200ms
  /// leaves the sting running into Home. See the report in TODO.md.
  void skip(String reason) {
    if (value) return;
    if (_clock == null) {
      value = true;
      return;
    }
    _reason = reason;
    _handoffAtMs = _clock!.elapsedMilliseconds;
    _handoffFloorTimer?.cancel();
    _handoffFloorTimer = null;
    _safetyTimer?.cancel();
    _safetyTimer = null;
    _openTimer?.cancel();
    _openTimer = null;
    _handingOff.value = true;
    _open();
  }

  /// Tells the screen the gate is about to open, and opens it a lead later.
  ///
  /// This is the one place the gate opens from. Every route in -- the work
  /// finishing, the floor expiring on work that finished early, the safety
  /// timeout on work that never reported at all -- goes through the same
  /// hand-off, so there is no path on which Home appears by a cut.
  void _beginHandoff(String reason) {
    if (value || _handingOff.value) return;
    // Null when nothing ever held this gate, i.e. it is not driving a screen
    // (a unit test exercising the home view model). Nothing to hand off from,
    // so do not make it wait for one.
    if (_clock == null) {
      value = true;
      return;
    }
    _reason = reason;
    _handoffAtMs = _clock!.elapsedMilliseconds;
    _handoffFloorTimer?.cancel();
    _handoffFloorTimer = null;
    _safetyTimer?.cancel();
    _safetyTimer = null;
    _handingOff.value = true;
    _openTimer = Timer(_lead, _open);
  }

  void _open() {
    if (value) return;
    final shown = _clock?.elapsedMilliseconds;
    _openTimer?.cancel();
    _openTimer = null;
    _clock?.stop();
    if (shown != null) _report(shown);
    value = true;
  }

  /// One greppable line per launch, so the next build can be measured rather
  /// than eyeballed.
  ///
  ///     MTV-COLD shown=1800 workDone=1213 handoff=1345 reason=homeLoaded artwork=preloaded
  ///
  /// `shown` is how long the mark was on screen, `workDone` how far into that
  /// the startup work finished, `handoff` when the light started spreading,
  /// `reason` what finished it, and `artwork` whether the mark was ready
  /// before the first frame. `shown` far above `workDone` means the floor is
  /// doing the work; `shown` equal to `workDone` means startup is the slow
  /// part and the floor never applied. `shown - handoff` is always the lead,
  /// and that is the check that the bloom lined up with app ready.
  void _report(int shownMs) {
    if (_reported) return;
    _reported = true;
    // ignore: avoid_print
    mtvProbe('MTV-COLD shown=$shownMs workDone=$_workDoneAtMs '
        'handoff=$_handoffAtMs reason=$_reason '
        'artwork=${ColdStartLoadingScreen.artworkState.name}');
  }

  @override
  void dispose() {
    _handoffFloorTimer?.cancel();
    _openTimer?.cancel();
    _safetyTimer?.cancel();
    _clock?.stop();
    _handingOff.dispose();
    super.dispose();
  }
}

/// Draws the cold open ([ColdOpenScreen]) over [child] until the gate opens.
///
/// Sits above MaterialApp so it covers every route, including the startup
/// splash and Home's own first paint, and so it exists from the very first
/// frame rather than from whenever the router settles. [child] stays mounted
/// and running underneath the whole time: the screen hides the startup work,
/// it does not defer it. Holding the screen for [ColdStartGate.minimumHold]
/// therefore delays nothing except the moment the viewer sees Home.
///
/// The screen takes no focus and no pointers, so the routes underneath keep
/// their own initial focus and are ready the instant it lifts.
class ColdStartLoadingLayer extends StatefulWidget {
  const ColdStartLoadingLayer({
    super.key,
    required this.child,
    this.gate,
    this.minimumHold,
    this.safetyTimeout,
    this.handoffLead,
    this.playbackFactory,
    this.clipPath,
  });

  final Widget child;

  /// Defaults to [ColdStartGate.instance].
  final ColdStartGate? gate;

  /// Defaults to [ColdStartGate.minimumHold]. Tests shorten it.
  final Duration? minimumHold;

  /// Defaults to [ColdStartGate.safetyTimeout].
  final Duration? safetyTimeout;

  /// Defaults to [ColdStartGate.handoffLead], and to zero under Reduce
  /// Motion. Tests shorten it alongside [minimumHold].
  final Duration? handoffLead;

  /// Test seam, handed straight to [ColdOpenScreen]: builds the clip player.
  final ColdOpenPlaybackFactory? playbackFactory;

  /// Test seam, handed straight to [ColdOpenScreen]: the staged clip path.
  final String? clipPath;

  @override
  State<ColdStartLoadingLayer> createState() => _ColdStartLoadingLayerState();
}

class _ColdStartLoadingLayerState extends State<ColdStartLoadingLayer> {
  ColdStartGate get _gate => widget.gate ?? ColdStartGate.instance;

  bool _held = false;

  /// The hold this launch is actually running, resolved once in
  /// [didChangeDependencies]. Needed again at build time to tell the cold
  /// open how much arrival it has.
  Duration _hold = ColdStartGate.minimumHold;

  /// ANY PRESS TAKES IT AWAY.
  ///
  /// Four seconds is a long time to hold the households of viewers
  /// in front of a logo several times an evening, and the remote in their
  /// hand is the obvious thing to reach for. So every key the Siri Remote can
  /// send -- Select, Menu, Play/Pause, a swipe that arrives as a direction --
  /// ends the cold open at once, and is then eaten so it does not also open
  /// whatever Home had focused. See [ColdOpenSkipListener].
  late final ColdOpenSkipListener _skip = ColdOpenSkipListener(
    isColdOpenUp: () => !_gate.isReady,
    onSkip: () => _gate.skip('remote'),
  );

  @override
  void initState() {
    super.initState();
    // Nothing to skip if the gate is already open, which on a resume from
    // the background is always: the gate is one shot and process wide. A
    // resumed app that eats the first press is a dead remote.
    if (_gate.isReady) return;
    _skip.attach();
    _gate.addListener(_onGateChanged);
  }

  void _onGateChanged() {
    if (!_gate.isReady) return;
    _gate.removeListener(_onGateChanged);
    // ColdOpenSkipListener detaches itself when the press that skipped is
    // released; this is for every other way the gate opens -- the floor, the
    // work finishing, the safety timeout -- where there is no press in
    // flight to wait for.
    if (_gate.value) _skip.detachIfIdle();
  }

  @override
  void dispose() {
    _gate.removeListener(_onGateChanged);
    _skip.detach();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Held from here rather than from initState because the lead depends on
    // Reduce Motion, and that needs the dependencies resolved. Same frame
    // either way; beginHold is idempotent regardless.
    if (_held) return;
    _held = true;
    // Under Reduce Motion there is no hand-off to make room for, so there is
    // no reason to make anybody wait for one. The screen is a still picture
    // for the whole hold and Home arrives the moment the hold is over.
    final reduceMotion = systemReduceMotion(context);
    // WHICH COLD OPEN, AND THEREFORE WHICH FLOOR. Resolved synchronously and
    // once, because the gate's floor has to be set on the first frame and
    // the clip cannot be opened that fast. It does not depend on the clip
    // succeeding: if the player falls over the picture changes to the
    // painted animation and the floor stays where it was, which is why
    // ColdOpenScreen clamps the painted arrival rather than stretching it.
    final videoColdOpen = !reduceMotion && coldOpenVideoSupported;
    _hold =
        widget.minimumHold ??
        (videoColdOpen
            ? ColdOpenAssets.clipDuration
            : ColdStartGate.minimumHold);
    _gate.beginHold(
      minimum: _hold,
      timeout: widget.safetyTimeout,
      lead: reduceMotion
          ? Duration.zero
          : (widget.handoffLead ??
                (videoColdOpen
                    ? ColdOpenAssets.handoffLead
                    : ColdStartGate.handoffLead)),
    );
  }

  /// The clip could not be played and the painted animation is taking over.
  /// Its hand-off wash gets the length it was given, not the clip's dissolve.
  /// A lead a test set explicitly is left as it is. Returns the lead in
  /// force, which the cold open hands the painted animation directly: no
  /// rebuild of this layer is needed, and none could be asked for safely,
  /// because a clip that was never staged falls back during the cold open's
  /// own first build.
  Duration _onPaintedFallback() {
    if (widget.handoffLead != null) return _gate.effectiveHandoffLead;
    return _gate.lengthenHandoffLead(ColdStartGate.handoffLead);
  }

  @override
  Widget build(BuildContext context) {
    // The child sits at a fixed slot with a fixed sibling count, so opening
    // the gate swaps only the overlay. Restructuring here would remount the
    // whole app, which is the one thing a startup screen must never do.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ValueListenableBuilder<bool>(
        valueListenable: _gate,
        builder: (context, ready, child) {
          return Stack(
            fit: StackFit.expand,
            children: [
              child!,
              ready
                  ? const SizedBox.shrink()
                  : IgnorePointer(
                      child: ColdOpenScreen(
                        arrival: _hold - _gate.effectiveHandoffLead,
                        handoff: _gate.handingOff,
                        handoffLead: _gate.effectiveHandoffLead,
                        onPaintedFallback: _onPaintedFallback,
                        playbackFactory: widget.playbackFactory,
                        clipPath: widget.clipPath,
                      ),
                    ),
            ],
          );
        },
        child: widget.child,
      ),
    );
  }
}
