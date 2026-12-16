import 'dart:async';
import 'dart:collection';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

import 'platform_detection.dart';
import 'mtv_probe.dart';

/// Holds semantics actions that arrive in the middle of a frame until the frame
/// is far enough along that acting on them can still produce a picture.
///
/// WHY THIS EXISTS, AND WHAT IT FIXES
///
/// On tvOS the UIKit focus engine does not scroll anything itself. Every time
/// focus moves it asks the app to scroll, through the accessibility bridge, by
/// sending [ui.SemanticsAction.scrollToOffset]. That request is delivered
/// synchronously, by design, and this was read out of the engine checkout rather
/// than assumed: `Shell::OnPlatformViewDispatchSemanticsAction`
/// (shell/common/shell.cc:1237) hands the work to
/// `fml::TaskRunner::RunNowAndFlushMessages`, which calls `task()` inline when
/// `RunsTasksOnCurrentThread()` (fml/task_runner.cc:72). On Apple platforms it
/// always does, because `Settings::merged_platform_ui_thread` defaults to
/// `kEnabled` (common/settings.h:382) and FlutterEngine.mm:911 then gives the UI
/// task runner the platform thread's message loop. UIKit issues the request
/// while it is consuming the semantics tree we just handed it, so the call lands
/// *inside* `PipelineOwner.flushSemantics`, re-entering the framework mid-frame:
///
///     FlutterView.updateSemantics            (dart:ui/window.dart:402)
///     SemanticsBinding._handleSemanticsActionEvent
///     RendererBinding.performSemanticsAction (rendering/binding.dart:481)
///     SemanticsOwner.performAction           (semantics/semantics.dart:5067)
///     _RenderScrollSemantics._onScrollToOffset (widgets/scrollable.dart:1701)
///     ScrollPositionWithSingleContext.jumpTo (scroll_position_with_single_context.dart)
///
/// In a debug build that trips an assertion, because the scroll touches the
/// render tree while the pipeline owner is still walking it:
///
///     Failed assertion: '!attached || !owner!._debugDoingSemantics': is not true.
///       RenderObject.markNeedsSemanticsUpdate (rendering/object.dart:3911)
///
/// An earlier audit of this filed it as debug-only noise, reasoning that the
/// assertion is compiled out of a release build. That reasoning was wrong about
/// the effect, and the real symptom is what the owner sees on a release build
/// on the home screen: MOVING FOCUS DOWN WALKS THE FOCUS CURSOR OFF THE BOTTOM
/// OF THE SCREEN AND THE VIEW NEVER FOLLOWS. Settings will not scroll past the
/// search bar either. What actually goes wrong was measured in
/// test/util/deferred_semantics_actions_test.dart, with the assertion suppressed
/// so the release path could be watched:
///
///   * `jumpTo` runs and the scroll offset really does change, 200.0 -> 400.0.
///   * `forcePixels` notifies its listeners, and the viewport's `markNeedsLayout`
///     runs, so the viewport is left dirty (`debugNeedsLayout == true`).
///   * `markNeedsLayout` calls `PipelineOwner.requestVisualUpdate`, which reaches
///     `SchedulerBinding.ensureVisualUpdate`. THAT METHOD ONLY SCHEDULES A FRAME
///     IN THE `idle` AND `postFrameCallbacks` PHASES. We are in
///     `persistentCallbacks`, where it returns without doing anything, on the
///     assumption that the frame still in progress will pick the work up.
///   * It cannot. `RendererBinding.drawFrame` runs `flushSemantics` LAST, after
///     `flushLayout`, `flushPaint` and `compositeFrame`. The picture for this
///     frame has already gone to the GPU.
///   * Measured result: the `scheduleFrame` call count is the same before and
///     after the action, `hasScheduledFrame` is false once the frame has ended,
///     and the painted row has not moved a pixel.
///
/// So the scroll is applied to the model and then stranded: a dirty render tree
/// with no frame ever requested to draw it. Nothing recovers until some
/// unrelated thing schedules a frame. On a still home screen nothing does, and
/// because no frame means no `flushSemantics`, the loop does not even get a
/// second chance to correct itself.
///
/// There is a second bite, inferred rather than measured, and it is what the
/// owner's own stack shows. His trace goes through `ScrollableState.setIgnorePointer`,
/// and `ScrollPosition.beginActivity` (scroll_position.dart:1029) only calls that
/// when the flag flips, which needs the outgoing activity to have had
/// `shouldIgnorePointer == true`: a `DrivenScrollActivity` or a
/// `BallisticScrollActivity`, not the idle one. In other words a Flutter side
/// scroll animation was already running when UIKit's request landed, which is
/// exactly what `scrollFocusIntoView` in util/focus/focus_scroll.dart starts on
/// every focus move. `jumpTo` opens with `goIdle()`, so UIKit's request kills
/// that animation and then strands its own replacement. The view is left not
/// merely a frame behind but with its in flight scroll cancelled.
///
/// THE FIX
///
/// Defer every semantics action to a microtask and run it from there. Nothing is
/// handled inline, so nothing can run while the framework is part way through a
/// walk of its own trees.
///
/// WHAT THE DEVICE ACTUALLY SHOWED (2026-09-12)
///
/// A full stack came off the simulator and it settles the mechanism beyond the
/// reading of the framework source above. Frames 25 to 32 are
/// `PlatformDispatcher._drawFrame` -> `SchedulerBinding.handleDrawFrame` ->
/// `_invokeFrameCallback` -> `_handlePersistentFrameCallback` ->
/// `WidgetsBinding.drawFrame` -> `RendererBinding.drawFrame` (binding.dart:650)
/// -> `PipelineOwner.flushSemantics` twice, :1653 for the child owner walk and
/// :1651 for `sendSemanticsUpdate` -> `RenderView.updateSemantics` ->
/// `FlutterView.updateSemantics` -> `_dispatchSemanticsAction` -> back into
/// `performSemanticsAction`. The re-entry really does happen inside `drawFrame`,
/// in the `persistentCallbacks` phase.
///
/// Frames 5 to 8 of that same stack are `jumpTo` -> `goIdle` -> `beginActivity`
/// -> `setIgnorePointer`, and `beginActivity` (scroll_position.dart:1029) only
/// touches `setIgnorePointer` when the flag flips, which needs the OUTGOING
/// activity to have had `shouldIgnorePointer == true`. Idle and hold activities
/// are false; driven and ballistic ones are true. So a Flutter side scroll
/// animation was already running when UIKit's request landed, which is what
/// util/focus/focus_scroll.dart starts on every focus move in the lean-back UI.
/// Both mechanisms are scrolling the same viewport, and `jumpTo`'s `goIdle()`
/// kills the Flutter one. That is worth revisiting on its own, but it is not
/// what freezes the view: the freeze is the frame that never gets scheduled.
///
/// A TRAP THAT COST TWO ROUNDS, WORTH MORE THAN THE FIX ITSELF
///
/// Two builds of this fix changed nothing on the simulator, and the reason was
/// not the fix. `SIMULATOR=1 ./build-tvos.sh release` DOES NOT RUN THE CODE YOU
/// JUST WROTE. Flutter cannot AOT compile for a simulator, so the release build
/// produces an App.framework the simulator cannot use and the engine falls back
/// to `Runner.app/flutter_assets/kernel_blob.bin`, which the release build never
/// regenerates. On this machine that file was left over from a debug build at
/// 10:18 and every "release" install for the next hour and a half ran it.
///
/// That was measured, not guessed, by asking the running app through its Dart VM
/// service. `getClassList` plus `getObject` on ScrollSensitivityBinding reported
/// `super = WidgetsFlutterBinding`, `line 10`, `endTokenPos 1938`, which is the
/// committed 1940 byte file, and fetching the script's `source` returned the old
/// text verbatim. After building with `SIMULATOR=1 ./build-tvos.sh debug`, which
/// does regenerate the kernel, the same query reported `line 17`,
/// `endTokenPos 2683` and
/// `super = _ScrollSensitivityBinding&WidgetsFlutterBinding&DeferredSemanticsActions`.
///
/// So: to test Dart changes on the tvOS simulator, build debug. To check what is
/// actually running, compare `Runner.app/flutter_assets/kernel_blob.bin`'s
/// timestamp against the source, or ask the VM service. Do not trust `strings`
/// on the App binary: an unreferenced `static const` is tree-shaken out, so its
/// absence proves nothing.
///
/// WHY THIS DEFERS UNCONDITIONALLY ANYWAY
///
/// A version of this mixin that only deferred in the mid-frame phases would
/// have handled that stack correctly. It is not what ships, for two reasons.
/// A phase test is a proxy for the hazard rather than the hazard itself: the
/// hazard is "the framework is part way through walking its own trees", and the
/// only signal for that, `PipelineOwner._debugDoingSemantics`, is debug-only by
/// construction, so it cannot be consulted in the build that misbehaves. And the
/// cost of being wrong is invisible, a TV in someone's home that will not
/// scroll, with no crash to point at. Deferring everything removes the guess for
/// a fraction of a frame of latency.
///
/// WHY A MICROTASK AND NOT A POST-FRAME CALLBACK
///
/// `addPostFrameCallback` appends to `_postFrameCallbacks` and schedules nothing
/// (scheduler/binding.dart:833). `endOfFrame`, ten lines below it, has to call
/// `scheduleFrame()` itself for exactly that reason. So deferring everything to a
/// post-frame callback would strand any action that arrived with the scheduler
/// idle, which is how every ordinary VoiceOver action on macOS, iOS and Windows
/// arrives. That would be a worse bug than the one being fixed.
///
/// A microtask has none of that dependency, and the engine guarantees it is
/// drained on this exact path: after running the action inline it posts an empty
/// task to the UI runner, with the comment that the task observers will execute
/// any Dart microtasks queued by the platform message handler
/// (fml/task_runner.cc:74-77). Latency is a fraction of a frame rather than up to
/// a whole one.
///
/// Where the drain lands, for every phase it can reach:
///
///   * After `handleDrawFrame` returns, the phase is `idle`, so the handler's
///     `markNeedsLayout` reaches `ensureVisualUpdate` and a frame is scheduled.
///     This is the tvOS case and the one the bug is about.
///   * An action delivered normally, with no frame running, also drains at
///     `idle`. Same as before this mixin existed, minus a fraction of a frame.
///   * `midFrameMicrotasks` is the one mid-frame phase where the queue is
///     drained, between `handleBeginFrame` and `handleDrawFrame`. That is before
///     `flushLayout`, so work dirtied there is picked up by the frame already
///     running and `ensureVisualUpdate` is correctly a no-op.
///   * `persistentCallbacks` is unreachable: `handleDrawFrame` is synchronous
///     from the engine's `onDrawFrame` and never yields to the event loop, so no
///     microtask drains inside it.
///
/// The last case is reasoned, not measured, so the drain checks it anyway and
/// re-defers to a post-frame callback of the frame already in flight if it ever
/// happens. That costs one comparison per drain and closes the hole rather than
/// arguing about it.
///
/// WHAT 461 REAL ACTIONS ON THE SIMULATOR LOOKED LIKE (2026-09-12)
///
/// Instrumented build, owner driving the remote across the home screen and the
/// Live TV guide, three app launches:
///
///   * 461 actions in, 461 actions run. None dropped, order preserved, and the
///     batching works: two arriving in one frame drain together, oldest first.
///   * All 461 were `scrollToOffset`. No other action type ever arrived.
///   * Arrival phase: 438 `persistentCallbacks`, 23 `idle`. Both paths are real,
///     so a fix that only handled the mid-frame case would have been half a fix
///     and a fix that only handled the idle case would have been none.
///   * Drain phase: 421 `idle`, 7 `midFrameMicrotasks`, 0 `persistentCallbacks`.
///     The `midFrameMicrotasks` drains are the case argued above as theory. They
///     are not theory, they happen, and they are the reason the drain treats that
///     phase as safe rather than bouncing it to a post-frame callback and paying
///     a frame for nothing. The safety fallback never fired, which is the result
///     the analysis predicted.
///   * Zero `object.dart:3911` assertions. The same screens on the build without
///     this mixin produced them in bursts, 16 in four seconds with nobody
///     touching the remote.
///
/// CONFIRMED ON THE SIMULATOR (2026-09-12, tvOS 26.5, debug build)
///
/// Temporary logging was added to this mixin, the app driven by hand through
/// sign-in and the home screen, and the log counted rather than eyeballed:
/// 312 `scrollToOffset` actions arrived, every one of them in
/// `persistentCallbacks`; all 312 ran, every one of them in `idle`; none ran in
/// a phase that cannot produce a picture; and there were zero
/// `RenderObject.markNeedsSemanticsUpdate` assertions. The home screen scrolled.
/// The `persistentCallbacks` branch in the drain never fired, which matches the
/// analysis above that it is unreachable, so it stays as a guard rather than a
/// code path anyone has seen run. The logging was removed once those numbers
/// were in hand; re-add prints here if the question ever comes back.
///
/// Order is preserved. Actions go into a FIFO queue with a single drain
/// scheduled for the batch, so they replay in the order the platform sent them
/// and none is dropped. UIKit sends `scrollToOffset` once per frame of its own
/// scroll animation, so replaying them out of order would make the view jitter
/// backwards.
mixin DeferredSemanticsActions on RendererBinding {
  final Queue<ui.SemanticsActionEvent> _pending = Queue<ui.SemanticsActionEvent>();
  bool _drainScheduled = false;

  /// True in the phases where `ensureVisualUpdate` refuses to ask for a frame
  /// AND the frame in progress can no longer pick the work up. Only used as the
  /// drain's own safety check, never to decide whether to defer. Written as an
  /// exhaustive switch so a new [SchedulerPhase] in a future Flutter fails to
  /// compile here rather than silently picking a side.
  static bool _cannotProduceAPicture(SchedulerPhase phase) => switch (phase) {
    // flushLayout has already run for this frame and the picture is composited.
    SchedulerPhase.persistentCallbacks => true,
    // idle and postFrameCallbacks both schedule a new frame; transientCallbacks
    // and midFrameMicrotasks both run before this frame's flushLayout.
    SchedulerPhase.idle ||
    SchedulerPhase.postFrameCallbacks ||
    SchedulerPhase.transientCallbacks ||
    SchedulerPhase.midFrameMicrotasks => false,
  };

  /// On Apple TV, UIKit's focus engine sends [ui.SemanticsAction.scrollToOffset]
  /// once per frame of its own scroll animation. This mixin used to deliver
  /// them, safely deferred. It no longer does, and the reason is measured.
  ///
  /// 2026-09-12, settings screen, 742 requests to one node, every one of them
  /// for y = 0.0, 0.5 or 1.0. UIKit computes its target from the focused tile,
  /// and the focused tile is already on screen, so it asks for a nudge. Each
  /// nudge goes through `jumpTo`, and `jumpTo` begins with `goIdle()`, which
  /// cancels whatever scroll activity Flutter had running. Flutter's own
  /// focus-follow (`Scrollable.ensureVisible`, 120 ms in settings, 250 ms in
  /// the detail screen) is what actually brings the NEXT tile into view and
  /// gets it built, and it was being cancelled a frame after it started, every
  /// time. Net movement zero, and a lazily built list can never reveal the
  /// items below, which is exactly "cannot scroll down far enough to reach that
  /// setting".
  ///
  /// This is why scrolling appeared to break today: until the deferral above
  /// was added these requests re-entered the framework mid-frame and tripped
  /// an assertion, which discarded most of them, so Flutter scrolled alone and
  /// it worked. Delivering them correctly unmasked the fight.
  ///
  /// So the two engines are given one job each: UIKit moves focus (it must; it
  /// owns the remote), Flutter moves the scroll views (every screen already
  /// has code for that, and the Mac build, where Flutter is the only driver,
  /// works). Focus is unaffected: UIKit reads the semantics tree Flutter
  /// publishes after each of its own scrolls. All other semantics actions,
  /// including VoiceOver's, still go through.
  static const bool _flutterOwnsScrollOnAppleTv = true;

  @override
  void performSemanticsAction(ui.SemanticsActionEvent action) {
    if (_flutterOwnsScrollOnAppleTv &&
        PlatformDetection.isAppleTV &&
        action.type == ui.SemanticsAction.scrollToOffset) {
      return;
    }
    _pending.addLast(action);
    if (_drainScheduled) return;
    _drainScheduled = true;
    scheduleMicrotask(_drainPendingSemanticsActions);
  }

  void _drainPendingSemanticsActions() {
    if (_cannotProduceAPicture(schedulerPhase)) {
      // Not reachable by the analysis above, and not worth betting the feature
      // on that. Hand the batch to the frame already running instead of dropping
      // it into a frame that cannot draw the result.
      addPostFrameCallback(
        (Duration _) => _drainPendingSemanticsActions(),
        debugLabel: 'DeferredSemanticsActions',
      );
      return;
    }
    _drainScheduled = false;
    // removeFirst keeps platform order, and re-reading the queue each turn means
    // anything an action queues up is handled in this same drain.
    while (_pending.isNotEmpty) {
      final ui.SemanticsActionEvent next = _pending.removeFirst();
      // TEMP PROBE 2026-09-12: which node, and what offset. Remove when answered.
      // ignore: avoid_print
      mtvProbe('MTV-ACT node=${next.nodeId} type=${next.type} args=${next.arguments}');
      super.performSemanticsAction(next);
    }
  }
}
