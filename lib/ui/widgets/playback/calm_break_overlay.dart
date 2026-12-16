import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/utils/media_segment_wording.dart';
import '../../../emergency_alerts/alert_conditions.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/idiom/glass_capability.dart';
import '../../../util/system_motion.dart';
import '../../screens/livetv/overlay/live_sound_cues.dart';
import '../../screens/livetv/overlay/viewer_focus_color.dart';
import '../adaptive/adaptive_glass.dart';
import '../focus/focus_lift.dart';
import '../focus/focus_theme.dart';
import '../live_tv/live_calm_chip.dart';
import '../oled/oled_shift.dart';
import '../weather/conditions_line.dart';

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV).
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// Everything drawn over a Calm vista: the mark in the corner, a ring that
/// empties as the break runs down, and in one of the two states a control.
///
/// HOW LONG IS SHOWN AS A RING AND NOT AS DIGITS. the owner asked for a countdown
/// and then, on reading it back, asked for "a circle around the play symbol
/// on the button to skip that slowly goes away counterclockwise". He is
/// right and the ring is the better answer for this audience: a digit
/// changing once a second is a metronome, it pulls the eye off the vista
/// and turns waiting into counting, and this feature exists to be calm. A
/// ring is read at a glance and is not read at all in the ordinary case.
/// The sentence still exists, in [calmReturnCountdown], and it is what a
/// screen reader says for the ring, because an emptying arc tells somebody
/// who cannot see it nothing whatsoever.
///
/// TWO STATES, AND ONLY ONE OF THEM HAS A CONTROL.
///
/// With "Yes, and offer to skip" the viewer is promised a way past, so on a
/// recording one control is drawn, it holds the ring from the moment it appears, and one
/// press of Select takes it. A control that is offered and cannot be
/// reached in one press is worse than no control at all. The depleting ring
/// sits around that control's play glyph, where the owner asked for it. Over live
/// television there is never a control, whatever the setting (the owner,
/// 2026-11-23: "Drop the control (only for live calm)"): nothing past the
/// commercials exists yet to go to, so the live host draws the second state
/// and Back is the only way out.
///
/// With "Yes, always" there is still NOTHING TO PRESS, and that is
/// absolute. What changed on 2026-09-19 is that the state is no longer
/// blank: the owner asked for "the same circle or something similar during the
/// yes always". So that state is the mark and the ring and nothing else --
/// no capsule, no glass, no play glyph, because a play symbol with no
/// button behind it is a control that does nothing, which for
/// viewers is the worst thing on this list. The ring
/// there is drawn in the same white as the words rather than in the focus
/// colour, because colour is how this player says "this can take the ring",
/// and nothing in that state can.
///
/// WHAT THE REMOTE DOES DURING A BREAK IS ONE TABLE, [calmBreakKeyFor], and
/// the reasoning lives on it rather than here: Select resumes, Up brings the
/// top drawer down, Back is the host's, the arrows and the transport keys are
/// refused with a click, and nothing whatsoever reaches the engine.
///
/// BACK IS NOT HANDLED HERE IN EITHER STATE, and that is not an oversight.
/// It is the host's, through its root key handler and its `PopScope`, for
/// exactly the reason the failure card gives for doing the same: the remote
/// must never be dead. In both states Back puts the programme back on, and
/// in neither does it end the programme.
///
/// WHAT REDRAWS, AND WHAT DOES NOT. The ring is a `CustomPaint` inside a
/// `RepaintBoundary`, repainted from a `ValueNotifier` and never through
/// `setState`. Nothing above it rebuilds while the break runs: not this
/// overlay, not the capsule, not its backdrop blur, and not the platform
/// view the vista is playing on, which is a sibling in the host's stack.
/// One `Semantics` node rebuilds about five times across a whole break,
/// when the spoken sentence changes band.
/// What one press of the remote means while a Calm vista is on the engine.
///
/// **THIS TABLE IS THE WHOLE DECISION, AND IT IS A TABLE ON PURPOSE.** What
/// stood here until 2026-09-21 was a bare `return KeyEventResult.handled;` as
/// the last statement of the card's key handler, so every key that was not
/// Select or Back was eaten in silence -- including Up, which by then had
/// somewhere to go, and including the four arrows on the "Yes, always" state
/// where there is no card at all and the remote therefore answered nothing but
/// Back for the length of the break. the owner, 2026-09-21: *"When a back to the
/// program button or advert button is on the screen, I'm not always able to
/// press down or up away from it to the drawers."*
///
/// A blanket `handled` is not a decision, it is the absence of one, and it
/// hides the next key somebody adds. So every key now names itself here, and
/// adding one is an edit to this function rather than an accident.
///
/// THE HAZARD THIS PROTECTS, unchanged and still real: under the Calm layer
/// the engine is playing a VISTA, not the programme. Anything that reached
/// the transport row would act on the clip -- an arrow would scrub the beach,
/// Play/Pause would park the engine on it -- and the household would be left
/// staring at a frozen still with no idea what they did. The manager is also
/// frozen (`PlaybackManager.freezeReporting`), so the bottom bar cannot even
/// say a true position while a break runs. Nothing here may reach it.
///
/// Used by BOTH layers of the break, which is why it is a free function and
/// not a method: the card's own handler (`_CalmBreakOverlayState._handleKey`)
/// when the setting offers a control, and the host's root key handler
/// (`appletv_player_host_screen.dart`, the `_calmShowing` clause) in the
/// "Yes, always" state where nothing is drawn to hold the ring. One table, so
/// the two layers cannot drift.
enum CalmBreakKey {
  /// Select: put the programme back on. Only the card can do this; at the
  /// host root in the "Yes, always" state there is deliberately nothing to
  /// press, so the host swallows it.
  resume,

  /// Up: bring the top drawer down. SAFE DURING A BREAK, which is the fact
  /// that makes this whole change possible: `TopMenuController.open()` sets a
  /// bool and notifies a listener. It touches no engine, no route and no
  /// manager, so it cannot scrub, pause or lose the vista, and the programme
  /// comes back underneath it exactly when it would have anyway.
  openTopMenu,

  /// Heard, and refused out loud. Down, Left and Right, and the transport
  /// keys on a keyboard or a paired remote: there is genuinely nowhere for
  /// them to go from here, and a silent no-op on a Siri Remote is
  /// indistinguishable from a dead remote -- which in these the households
  /// means a telephone call. `LiveSoundCues.edge()` is the click the rest of
  /// this app already uses for exactly that sentence: "I heard you, there is
  /// nothing that way."
  ///
  /// **DOWN IS THE ONE THAT WAS ARGUED ABOUT, so here is the decision and
  /// what it beat.** Down from the advert card reaches the transport row, and
  /// the obvious symmetry would have Down do the same from here.
  ///
  ///  * REJECTED, reach the transport row. It is the hazard itself. The row
  ///    acts on whatever the engine is playing, and during a break that is
  ///    the vista: the timeline would scrub the beach and Play/Pause would
  ///    park the engine on it, with no `_calmShowing` clause anywhere in
  ///    `_togglePlayPause` to stop it.
  ///  * REJECTED, show a reduced bottom stage that cannot seek. The bar
  ///    cannot tell the truth during a break: the host calls
  ///    `PlaybackManager.freezeReporting` at the start of one precisely so
  ///    the bar is not "lying about a position over a vista". A bar with its
  ///    controls taken away and a frozen time in it is a fourth state of a
  ///    surface that has three, built for at most three minutes, and every
  ///    line of it is a line that can go wrong over a household's programme.
  ///  * REJECTED, move the ring to the resume control. It is already there --
  ///    the host gives it the ring on the first frame of the break -- so
  ///    Down would be a press that changes nothing and says nothing, which
  ///    is the defect being fixed rather than a fix for it.
  ///  * CHOSEN, refuse it and say so. There is genuinely nothing below a
  ///    vista, the break is at most a few minutes, and both live answers are
  ///    already one press away and stay lit: Select resumes, Back resumes,
  ///    Up opens the drawer. The click is the difference between "nothing
  ///    down there" and "this remote has stopped working".
  refuse,

  /// Back: not ours in either state. The host owns it, through its root
  /// handler and its `PopScope`, and it is what puts the programme back on.
  passToHost,

  /// Swallowed in silence. Everything not named above -- a keyboard letter, a
  /// context-menu press, a number. These are not gestures this surface has
  /// refused, they are presses that mean nothing here at all, and clicking at
  /// every one of them would spend the cue's meaning on noise.
  swallow,
}

/// The table itself. Pure, so the list can be pinned in a unit test instead
/// of inferred from a pumped widget -- the same reason
/// `AppleTvPlayerHostScreen.backOutcome` is pulled out of `_onMenu`.
CalmBreakKey calmBreakKeyFor(LogicalKeyboardKey key) {
  if (key.isBackKey) return CalmBreakKey.passToHost;
  if (key.isSelectKey) return CalmBreakKey.resume;
  if (key.isUpKey) return CalmBreakKey.openTopMenu;
  if (key.isDownKey || key.isLeftKey || key.isRightKey) {
    return CalmBreakKey.refuse;
  }
  // The transport family, named rather than left to the catch-all, because
  // these are the presses that WOULD have reached the engine and the ones a
  // viewer is most likely to try during a break.
  if (key == LogicalKeyboardKey.mediaPlayPause ||
      key == LogicalKeyboardKey.mediaPlay ||
      key == LogicalKeyboardKey.mediaPause ||
      key == LogicalKeyboardKey.mediaFastForward ||
      key == LogicalKeyboardKey.mediaRewind ||
      key == LogicalKeyboardKey.mediaStop ||
      key == LogicalKeyboardKey.mediaTrackNext ||
      key == LogicalKeyboardKey.mediaTrackPrevious) {
    return CalmBreakKey.refuse;
  }
  return CalmBreakKey.swallow;
}

class CalmBreakOverlay extends StatefulWidget {
  const CalmBreakOverlay({
    super.key,
    required this.visible,
    required this.offerSkip,
    required this.onResume,
    this.startedAt,
    this.endsAt,
    this.clock = DateTime.now,
    this.onUp,
    this.edgeCue = LiveSoundCues.edge,
    this.focusNode,
    this.bottomOffset = 120,
    this.card = kLiveCalmCardText,
    this.use24Hour,
    this.conditionsForTest,
    this.conditionsClockForTest,
  });

  /// For tests (a picture with a fixed time): the conditions and the clock
  /// the weather line reads, instead of the home's answer and this device's
  /// clock. Neither host gives them.
  @visibleForTesting
  final AlertConditions Function()? conditionsForTest;
  @visibleForTesting
  final DateTime Function()? conditionsClockForTest;

  /// How the weather line in the mark's corner writes its time. Null (both
  /// hosts) is the household's own clock setting, the one the top bar and
  /// the screensaver use.
  final bool? use24Hour;

  /// The weather line in the mark's corner; absent with no fresh conditions.
  static const Key conditionsKey = ValueKey<String>('calm-break-conditions');

  /// The one message during the break, top right (the owner 2026-11-22, "New card
  /// only": "Your commercials are being replaced. Be CALM!" over "Press Back
  /// to watch them"), shown for the whole break. Null draws none: live TV's
  /// host draws its own copy, which also stands aside for its drawer, guide
  /// and menus. The old top-left "Be Calm!" and its subtitle are no longer
  /// drawn anywhere; the ring alone stays in that corner when there is no
  /// control to hang it on.
  final LiveCalmCardText? card;

  /// Whether a Calm clip is on the screen right now.
  final bool visible;

  /// Whether the setting promises a way past. False draws no control; it
  /// still draws the mark and the ring.
  final bool offerSkip;

  /// Put the programme back. Wired to the very same call the break's own
  /// end makes, so the control cannot drift from what waiting would do.
  final VoidCallback onResume;

  /// When the break began and when its own timer will fire, from
  /// `CalmInterludeController`.
  ///
  /// THE RING IS A PURE FUNCTION OF THESE TWO AND THE CLOCK, and that is
  /// the whole reason it is given instants rather than a duration to count.
  /// Nothing about the picture is in it. A vista that ends and is replaced
  /// by a fresh one mid-break moves neither, so the ring cannot restart
  /// when the picture changes: it tracks the BREAK.
  ///
  /// [endsAt] is the LATEST the programme can come back, never a prediction
  /// of when it will. Three other things end an interlude and every one of
  /// them is earlier; when one fires the host drops [visible], the whole
  /// subtree goes and the ring goes with it, which is why an early return
  /// cannot leave a stale gauge behind: there is nothing left to be stale.
  ///
  /// Either being null means the break's shape is not known, and then no
  /// ring is drawn at all. A missing gauge is honest; a guessed one is not.
  final DateTime? startedAt;
  final DateTime? endsAt;

  /// Injected so a test can move time without moving the wall clock.
  /// `flutter_test` fakes the async clock but not `DateTime.now`.
  final DateTime Function() clock;

  /// Bring the host's top drawer down. See [CalmBreakKey.openTopMenu] for why
  /// this one destination is safe over a vista when the transport row is not.
  ///
  /// WIRED BY THE HOST TO ITS OWN `TopMenuController`, and it has to be: the
  /// drawer on the two overlay player hosts is a field on the host, opened
  /// from exactly one place, its own root key handler. `TopMenuSurface.open`
  /// -- the other mechanism in this app -- is NOT in the tree on either of
  /// them, so a call to it from inside this card would find no ancestor,
  /// return false, and do nothing at all. A card that "opens the drawer" and
  /// silently does not is the shipped defect, not a fix for it.
  ///
  /// Null where there is no drawer above (the non-Apple-TV player screen).
  /// Then Up is refused out loud rather than swallowed, because a dead press
  /// and a dead remote look the same from an armchair.
  final VoidCallback? onUp;

  /// The click for a press that was heard and refused. Injected for the same
  /// reason [clock] is: so a test can count them.
  final VoidCallback edgeCue;

  final FocusNode? focusNode;

  final double bottomOffset;

  /// How long the mark ("Be Calm!", its line, and the ring beside it when
  /// there is no control) stays before it fades away.
  ///
  /// the owner, 2026-09-27, OLED burn-in question 4: fade after 20 seconds. A
  /// break can run to 15 minutes (`kCalmMaximumBreak`) and the mark sat at
  /// the same top-left pixels, with a blurred shadow, for all of it.
  ///
  /// ANY KEY PRESS DURING THE BREAK BRINGS IT BACK for another 20 seconds
  /// (decided 2026-09-27, not asked): somebody who picks up the remote during
  /// a break is usually asking "what is this, and how long?", and the mark
  /// and its ring are the only answer on the screen. The press still does
  /// exactly what [calmBreakKeyFor] says; this only watches.
  ///
  /// The control ("Back to the programme") does NOT fade: it holds the ring,
  /// and a control that disappears is a remote that seems dead. It takes the
  /// OLED protection shift instead.
  static const Duration markLinger = Duration(seconds: 20);

  /// The fade itself: unhurried, it is leaving a vista. Under Reduce Motion
  /// it is the short crossfade every other Reduce Motion change uses (a fade
  /// is not motion, so it stays a fade rather than a cut).
  static const Duration markFade = Duration(milliseconds: 1200);
  static const Duration markFadeReduceMotion = Duration(milliseconds: 120);

  /// The mark's fading layer, for tests.
  static const Key markKey = ValueKey<String>('calm-break-mark');

  @override
  State<CalmBreakOverlay> createState() => _CalmBreakOverlayState();
}

class _CalmBreakOverlayState extends State<CalmBreakOverlay> {
  static const double _capsuleRadius = 26;

  /// Title safe on the 1324 x 744.5 canvas Apple TV really gives Flutter:
  /// 3.6 per cent in from the side and 6.4 per cent down, both inside
  /// Apple's own overscan margin.
  static const double _markInset = 48;

  /// Around the play glyph. Furniture on a control, so it is small.
  static const double _ringOnControl = 34;

  /// Standing on its own with no button under it, where it is the only
  /// thing on the screen saying how much longer. The household this was
  /// built for was chosen for poor eyesight, so it is not small.
  static const double _ringAlone = 44;

  bool _focused = false;

  /// Whether the mark is up. See [CalmBreakOverlay.markLinger].
  bool _markShown = true;
  Timer? _markTimer;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_noteKey);
    _armMark();
  }

  @override
  void didUpdateWidget(covariant CalmBreakOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.visible && widget.visible) {
      _markShown = true;
      _armMark();
    } else if (oldWidget.visible && !widget.visible) {
      _markTimer?.cancel();
      _markTimer = null;
    }
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_noteKey);
    _markTimer?.cancel();
    super.dispose();
  }

  void _armMark() {
    _markTimer?.cancel();
    _markTimer = null;
    if (!widget.visible) return;
    _markTimer = Timer(CalmBreakOverlay.markLinger, () {
      _markTimer = null;
      if (mounted) setState(() => _markShown = false);
    });
  }

  /// Watches every key-down during the break, whoever handles it, and brings
  /// the mark back. Never consumes anything: what a key does during a break
  /// is [calmBreakKeyFor]'s decision, and the host's in the "Yes, always"
  /// state.
  bool _noteKey(KeyEvent event) {
    if (event is! KeyDownEvent || !mounted || !widget.visible) return false;
    if (!_markShown) setState(() => _markShown = true);
    _armMark();
    return false;
  }

  /// The remote, while the ring is on this control.
  ///
  /// EVERY ANSWER COMES FROM [calmBreakKeyFor], which is where the reasoning
  /// lives and which the host's own Calm clause reads as well. This method is
  /// only the two things a table cannot say: which phase of the press acts,
  /// and what to do when there is no drawer above to open.
  ///
  /// WHICH PHASE ACTS, AND WHY THE OLD FIRST LINE WAS WRONG. This used to
  /// open `if (event is! KeyDownEvent) return KeyEventResult.handled;`, so a
  /// key-UP and a key-REPEAT were swallowed whatever key they belonged to --
  /// including Back, whose key-down this card deliberately passes on. Saying
  /// "handled" about a press you did not handle is the shape of defect that
  /// froze the guide's fast scroll (a swallowed key release), and it is a lie
  /// the next reader has to disprove. The disposition is now taken from the
  /// KEY, so every phase of one press gets the same answer; only the ACTION
  /// is gated on key-down, which is also what keeps a held arrow from
  /// machine-gunning the refusal click.
  KeyEventResult _handleKey(KeyEvent event) {
    // Repeats deliberately do not act. Nothing here is a thing you can do
    // twice: the drawer's `open` is idempotent by design, resume is a
    // one-shot, and a refusal wants one click and not thirty.
    final acts = event is KeyDownEvent;
    switch (calmBreakKeyFor(event.logicalKey)) {
      case CalmBreakKey.passToHost:
        return KeyEventResult.ignored;
      case CalmBreakKey.resume:
        if (acts) widget.onResume();
        return KeyEventResult.handled;
      case CalmBreakKey.openTopMenu:
        final open = widget.onUp;
        if (open == null) {
          // No drawer above on this platform. Refused out loud, never
          // silently, and never passed down: below this card is a transport
          // row that would act on the vista.
          if (acts) widget.edgeCue();
          return KeyEventResult.handled;
        }
        if (acts) open();
        return KeyEventResult.handled;
      case CalmBreakKey.refuse:
        if (acts) widget.edgeCue();
        return KeyEventResult.handled;
      case CalmBreakKey.swallow:
        return KeyEventResult.handled;
    }
  }

  bool get _haveBreak => widget.startedAt != null && widget.endsAt != null;

  @override
  Widget build(BuildContext context) {
    if (!widget.visible) return const SizedBox.shrink();

    return Positioned.fill(
      child: Stack(
        children: [
          // Top left, the corner a television has put its identity in for
          // fifty years. A viewer of this age reads a mark there as "what
          // you are watching", never as "something to do", and it is the
          // furthest point on the screen from the one thing that can hold
          // the focus ring, so it cannot be mistaken for its neighbour.
          Positioned(
            top: _markInset,
            left: _markInset,
            child: IgnorePointer(
              child: OledShift(
                // At 0 the layer paints nothing at all, shadows included.
                child: AnimatedOpacity(
                  key: CalmBreakOverlay.markKey,
                  opacity: _markShown ? 1 : 0,
                  duration: systemReduceMotion(context)
                      ? CalmBreakOverlay.markFadeReduceMotion
                      : CalmBreakOverlay.markFade,
                  curve: Curves.easeInOut,
                  child: _mark(context),
                ),
              ),
            ),
          ),
          if (widget.card != null)
            Positioned(
              top: 48,
              right: 64,
              child: IgnorePointer(
                child: OledShift(child: LiveCalmChip(text: widget.card!)),
              ),
            ),
          if (widget.offerSkip)
            Positioned(
              right: 24,
              bottom: widget.bottomOffset,
              child: OledShift(child: _resumeControl(context)),
            ),
        ],
      ),
    );
  }

  bool _use24Hour(BuildContext context) {
    final given = widget.use24Hour;
    if (given != null) return given;
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      return GetIt.instance<UserPreferences>().get(
        UserPreferences.use24HourClock,
      );
    }
    return MediaQuery.alwaysUse24HourFormatOf(context);
  }

  /// "Be Calm!", and in the state with no control the ring beside it.
  Widget _mark(BuildContext context) {
    // Legibility over an arbitrary vista is the whole problem here, and the
    // answer the rest of this player already uses for it is a soft shadow,
    // not a panel: a panel would read as a button. Not full white either,
    // for the same reason the pause hint is not -- it must not compete with
    // the picture -- unless the household has asked for less transparency,
    // in which case every bit of contrast is theirs.
    //
    // Increase Contrast asks for the same full ink (glass batch W1-M): the
    // mark is words over an arbitrary picture, and that setting is a viewer
    // saying the words need every bit of contrast there is.
    final solid = GlassCapability.systemReduceTransparency ||
        GlassSettings.reduceTransparency ||
        GlassSettings.highContrast;
    final ink = Colors.white.withValues(alpha: solid ? 1 : 0.92);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // The ring only comes up here in the state that has no control to
        // hang it on. It trails the words rather than leading them: a round
        // glyph placed BEFORE a label is the shape of a button, and this
        // state may not contain one.
        if (!widget.offerSkip && _haveBreak) ...[
          CalmBreakRing(
            startedAt: widget.startedAt!,
            endsAt: widget.endsAt!,
            clock: widget.clock,
            diameter: _ringAlone,
            stroke: 3.5,
            color: ink,
            trackColor: Colors.white.withValues(alpha: solid ? 0.34 : 0.22),
            reduceMotion: systemReduceMotion(context),
          ),
          const SizedBox(width: 18),
        ],
        // THE WEATHER WHERE THE HOME IS, in the mark's corner (the owner
        // 2026-11-28, one of the four places he chose): "34° Partly cloudy"
        // and under it whose word it is with the CLOCK TIME it was observed
        // or heard, never "12 min ago", so the words stay true over a
        // recording, a paused picture or a rewound one. Drawn only while the
        // conditions are under 90 minutes old; nothing, and no room,
        // otherwise. The conditions only: what the radio's voice said about
        // watches and warnings is not drawn over a vista, and is never an
        // alert.
        //
        // It is part of the mark, so it has the mark's manners and costs
        // nothing new: it shifts with OLED protection, fades with the mark
        // after [CalmBreakOverlay.markLinger] and comes back with it on a key
        // press, takes no focus and no pointer, and is its own layer, so the
        // fade composites it instead of drawing its shadow again each frame.
        RepaintBoundary(
          child: ConditionsLine(
            key: CalmBreakOverlay.conditionsKey,
            withSource: true,
            alignEnd: false,
            use24Hour: _use24Hour(context),
            read: widget.conditionsForTest,
            now: widget.conditionsClockForTest,
            style: TextStyle(
              color: ink,
              fontSize: _typeAtFloor(24),
              fontWeight: FontWeight.w600,
              shadows: const [Shadow(blurRadius: 8, color: Colors.black54)],
            ),
          ),
        ),
      ],
    );
  }

  /// The one control, "Back to the programme".
  ///
  /// Glass batch W1-M: it sits over the vista, which is video, so its pane
  /// is the zero-blur sheen (`adaptiveGlass(overVideo: true)`) until the
  /// on-TV frost check (decision R3); near-opaque under Reduce Transparency,
  /// the high contrast scrim under Increase Contrast. Focus is the app's one
  /// focus language ([FocusLift]): the capsule lifts and lights, the ring
  /// appears only when the viewer asked for one, in the viewer's Focus Border
  /// Color, and the lift shadow comes with it. Under Reduce Motion all of it
  /// arrives in one frame. It used to take the shadow and the gated ring but
  /// neither the lift nor the light.
  Widget _resumeControl(BuildContext context) {
    final focusColor = viewerFocusColor();
    final reduceMotion = systemReduceMotion(context);
    final opaque = GlassCapability.systemReduceTransparency ||
        GlassSettings.reduceTransparency;
    final paneColor = opaque
        ? AppColorScheme.surface
        : AppColorScheme.surface.withValues(alpha: 0.55);
    final paneTint =
        opaque ? null : AppColorScheme.surface.withValues(alpha: 0.18);
    // No node means nothing can hold focus (a mouse driven build), so it
    // stays lit, exactly as the skip card does.
    final lit = widget.focusNode == null || _focused;

    return Material(
      color: Colors.transparent,
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (hasFocus) {
          if (_focused != hasFocus && mounted) {
            setState(() => _focused = hasFocus);
          }
        },
        onKeyEvent: (_, event) => _handleKey(event),
        child: InkWell(
          onTap: widget.onResume,
          borderRadius: AppRadius.circular(_capsuleRadius),
          // Lift and light follow real focus only. Without a node (a pointer
          // build) the capsule keeps its shadow, as a button, but does not
          // sit there lifted.
          child: FocusLift(
            focused: widget.focusNode != null && _focused,
            radius: _capsuleRadius,
            ringColor: focusColor,
            child: AnimatedContainer(
              duration: FocusTheme.durationFor(context),
              // The lift shadow only: the ring, when it is wanted, is the
              // lift's, so it is drawn once and in the viewer's colour.
              decoration: FocusTheme.focusDecoration(
                isFocused: lit,
                radius: _capsuleRadius,
              ),
              child: adaptiveGlass(
                context: context,
                overVideo: true,
                cornerRadius: _capsuleRadius,
                blur: opaque ? 0 : 24,
                fallbackColor: paneColor,
                tint: paneTint,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // THE GLYPH KEEPS ITS FULL SIZE AND ITS FULL COLOUR and
                      // the ring is a thin quiet arc OUTSIDE it, because the
                      // one thing this must not become is a spinner. A ring
                      // that reads as "wait" on a control that means "press
                      // me" would be worse than no ring at all. What says
                      // pressable is unchanged: the lit capsule, the focus
                      // decoration, the solid play glyph and the words.
                      SizedBox(
                        width: _ringOnControl,
                        height: _ringOnControl,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            if (_haveBreak)
                              CalmBreakRing(
                                startedAt: widget.startedAt!,
                                endsAt: widget.endsAt!,
                                clock: widget.clock,
                                diameter: _ringOnControl,
                                stroke: 2.5,
                                color: focusColor.withValues(alpha: 0.6),
                                trackColor: focusColor.withValues(alpha: 0.16),
                                reduceMotion: reduceMotion,
                              ),
                            Icon(
                              Icons.play_arrow_rounded,
                              color: focusColor,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 9),
                      Text(
                        calmResumeLabel(),
                        style: TextStyle(
                          color: AppColorScheme.onSurface,
                          fontSize: _typeAtFloor(15),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// An arc that empties counterclockwise as the break runs down.
///
/// IT TRACKS THE BREAK AND NOTHING ELSE. What is drawn is
/// `(endsAt - now) / (endsAt - startedAt)`, a pure function of two fixed
/// instants and the clock, with no accumulated state anywhere in it. That
/// is deliberate and it is the thing most likely to have been got wrong:
/// a vista that runs out mid-break is replaced by a fresh one, and the ring
/// must not so much as flicker when that happens. It cannot, because there
/// is nothing in it for a new clip to reset.
///
/// WHICH WAY IT GOES. The arc is drawn from twelve o'clock clockwise by the
/// fraction remaining, so the gap that opens grows counterclockwise from
/// the top, which is the owner's "slowly goes away counterclockwise".
///
/// UNDER REDUCE MOTION IT STEPS INSTEAD OF SWEEPING. A slow continuous
/// sweep at the edge of vision is precisely what that setting exists to
/// suppress, and for somebody who has turned it on it is worse slow than
/// fast. Taking the gauge away entirely would withhold the one thing the owner
/// asked for, so instead it moves in twelve steps, like a clock hand rather
/// than a second hand: a three minute break changes it every fifteen
/// seconds. It is also the cheaper path, because there is no
/// `AnimationController` and therefore no frame asked for on the twelve or
/// so seconds in between.
class CalmBreakRing extends StatefulWidget {
  const CalmBreakRing({
    super.key,
    required this.startedAt,
    required this.endsAt,
    required this.diameter,
    required this.stroke,
    required this.color,
    required this.trackColor,
    required this.reduceMotion,
    this.clock = DateTime.now,
  });

  final DateTime startedAt;
  final DateTime endsAt;
  final double diameter;
  final double stroke;
  final Color color;
  final Color trackColor;
  final bool reduceMotion;
  final DateTime Function() clock;

  /// How many steps the Reduce Motion ring moves in over a whole break.
  static const int reduceMotionSteps = 12;

  /// How often the ring redraws when Reduce Motion is OFF.
  ///
  /// Not a vsync pump. See `_arm` for the measurement that led here: this
  /// overlay is composited over a platform view decoding a 4K60 HDR vista,
  /// and a frame per vsync for a three minute break was audible and visible
  /// as stutter. At 500 ms the arc moves about one degree per tick on a three
  /// minute break, which is below what an eye resolves at viewing distance,
  /// and costs 360 frames instead of 10,800.
  ///
  /// Turn this down if the ring ever looks steppy on a very SHORT break,
  /// where each tick is a larger fraction of the arc; 250 ms is still two
  /// orders of magnitude cheaper than a pump.
  static const Duration pumpInterval = Duration(milliseconds: 500);

  @override
  State<CalmBreakRing> createState() => _CalmBreakRingState();
}

class _CalmBreakRingState extends State<CalmBreakRing>
    // Not the Single variant: the break's shape can change under this (a
    // programme that ends the interlude and starts another), and that
    // needs a second controller on the same State.
    with TickerProviderStateMixin {
  /// What the painter listens to. Written per frame while the break runs,
  /// and a `ValueNotifier` only tells anyone when the value has actually
  /// moved, so the last stretch of a finished break notifies nobody.
  final _left = ValueNotifier<double>(1);

  /// What a screen reader says. Changes about five times in a whole break.
  final _spoken = ValueNotifier<String>('');

  /// One controller, over the break's real remaining time. It is the frame
  /// pump; the CLOCK is the truth. Reading the clock rather than the
  /// controller's own value is what makes the ring exact in a test and
  /// keeps a dropped frame from becoming a wrong gauge.
  AnimationController? _pump;

  /// The Reduce Motion path: no continuous animation at all.
  Timer? _step;

  int _band = -1;

  Duration get _total {
    final t = widget.endsAt.difference(widget.startedAt);
    return t > Duration.zero ? t : const Duration(seconds: 1);
  }

  Duration get _remaining {
    final left = widget.endsAt.difference(widget.clock());
    return left.isNegative ? Duration.zero : left;
  }

  @override
  void initState() {
    super.initState();
    _read();
    _arm();
  }

  @override
  void didUpdateWidget(covariant CalmBreakRing old) {
    super.didUpdateWidget(old);
    // ONLY THE BREAK'S OWN SHAPE MAY RE-ARM THIS. Anything else rebuilding
    // this widget -- and the host rebuilds it whenever the picture changes,
    // which is exactly what a fresh vista mid-break does -- must leave the
    // gauge exactly where it is. Note what is NOT in this list: [clock].
    // It is only ever read, so a caller that hands down a fresh closure on
    // every build cannot restart the ring, which is the single most likely
    // way this would have been got wrong.
    if (old.startedAt != widget.startedAt ||
        old.endsAt != widget.endsAt ||
        old.reduceMotion != widget.reduceMotion) {
      _read();
      _arm();
      return;
    }
    _read();
  }

  @override
  void dispose() {
    _step?.cancel();
    _step = null;
    _pump?.dispose();
    _pump = null;
    _left.dispose();
    _spoken.dispose();
    super.dispose();
  }

  void _arm() {
    _step?.cancel();
    _step = null;
    _pump?.dispose();
    _pump = null;

    final total = _total;
    final left = _remaining;
    if (left <= Duration.zero) return;

    if (widget.reduceMotion) {
      // A step every twelfth of the break, with a floor so a very short
      // break does not turn this into a ticker after all.
      var every = total ~/ CalmBreakRing.reduceMotionSteps;
      if (every < const Duration(seconds: 2)) {
        every = const Duration(seconds: 2);
      }
      _step = Timer.periodic(every, (_) => _onStep());
      return;
    }

    // THE RING NO LONGER RUNS ON A VSYNC PUMP. Corrected 2026-09-19.
    //
    // It used to be an AnimationController with `duration: total`, which asks
    // for a Flutter frame EVERY VSYNC for the whole length of the break:
    // five to eleven thousand composites over the `moonfin/aether_video`
    // platform view, while that view is decoding a 4K60 10-bit HDR vista at
    // 35 to 60 Mbps. the owner, on the television: *"jellyfish audio is crackling
    // and stuttering during playback during a calm commercial replacement"*,
    // and *"niagra is doing the skipping during a break too, and the video is
    // stuttering as well"*.
    //
    // THE MEASUREMENT THAT SETTLED IT. He then played the same two files
    // straight from the library, outside any break: *"Jelly fish plays
    // beautifully by itself, the image is smooth and stunning, and the audio
    // is mesmerizing. Same with niagra."* Identical file, identical bitrate,
    // identical decoder, no stutter. The only thing a break adds is this
    // overlay, and the only thing this overlay does continuously is pump
    // frames. It also scaled the right way: calm-moon-01 at 2160p30 stuttered
    // only slightly where the 2160p60 files stuttered badly.
    //
    // A COUNTDOWN DOES NOT NEED SIXTY FRAMES A SECOND. Over a three minute
    // break, one tick every 500 ms moves the arc by about one degree. That is
    // below what an eye resolves on a ring this size at three metres, and it
    // is 360 frames instead of 10,800. The Reduce Motion path above stays
    // coarser still, because it is answering a different question: there the
    // household has asked for as little movement as possible, not for cheap
    // movement.
    // Read the clock NOW, before the first tick. The pump this replaced
    // called back on the frame it started, so the arc was already correct
    // when the ring appeared; a bare Timer.periodic does not fire for half a
    // second, which would show a full ring on a break that is half gone.
    // Three tests caught exactly that.
    _read();
    _step = Timer.periodic(CalmBreakRing.pumpInterval, (_) => _onStep());
  }

  void _onStep() {
    if (!mounted) return;
    if (_remaining <= Duration.zero) {
      _step?.cancel();
      _step = null;
    }
    _read();
  }

  /// One read of the clock. Integer maths per frame and no allocation
  /// unless the spoken sentence has moved band.
  void _read() {
    final left = _remaining;
    var fraction = left.inMicroseconds / _total.inMicroseconds;
    if (widget.reduceMotion) {
      // Rounded UP to the next step, so a stepped ring never shows less
      // time left than there is.
      const steps = CalmBreakRing.reduceMotionSteps;
      fraction = (fraction * steps).ceil() / steps;
    }
    _left.value = fraction.clamp(0.0, 1.0);

    final band = _bandOf(left);
    if (band != _band) {
      _band = band;
      _spoken.value = calmReturnCountdown(left);
    }
  }

  /// A cheap integer stand-in for the sentence, so the sentence itself is
  /// only built when it would differ.
  int _bandOf(Duration left) {
    final s = left.isNegative ? 0 : left.inSeconds;
    if (s <= kCalmCountdownMoment) return 0;
    if (s <= 60) return 1;
    return 1 + (s + 59) ~/ 60;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: _spoken,
      builder: (context, spoken, child) => Semantics(
        // Read on demand, never announced: `liveRegion` here would have
        // VoiceOver interrupt the household every time the sentence moved,
        // which is the opposite of what this feature is for.
        label: spoken,
        container: true,
        child: child,
      ),
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.square(widget.diameter),
          painter: CalmRingPainter(
            left: _left,
            stroke: widget.stroke,
            color: widget.color,
            trackColor: widget.trackColor,
          ),
        ),
      ),
    );
  }
}

/// Public so a test can read the fraction it is drawing and pin which way
/// round the arc goes, which is the one thing about it the owner asked for by
/// name and the one thing a golden would not say out loud.
class CalmRingPainter extends CustomPainter {
  CalmRingPainter({
    required this.left,
    required this.stroke,
    required this.color,
    required this.trackColor,
  }) : super(repaint: left);

  final ValueListenable<double> left;
  final double stroke;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height)
        .deflate(stroke / 2 + 0.5);
    if (rect.width <= 0 || rect.height <= 0) return;

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = trackColor;
    // The whole circle, faintly, so the ring reads as "part of it is gone"
    // rather than as an arc of unknown length.
    canvas.drawArc(rect, 0, math.pi * 2, false, track);

    final fraction = left.value.clamp(0.0, 1.0);
    if (fraction <= 0) return;

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    // From twelve o'clock, clockwise, for as much as is left. The gap that
    // opens therefore grows counterclockwise from the top.
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * fraction,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(CalmRingPainter old) =>
      old.left != left ||
      old.stroke != stroke ||
      old.color != color ||
      old.trackColor != trackColor;
}
