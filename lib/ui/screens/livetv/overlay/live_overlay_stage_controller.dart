import 'dart:async';

import 'package:flutter/foundation.dart';

import 'live_overlay_constants.dart';
import '../../../../util/mtv_probe.dart';

/// The three visible states over full-screen video (spec §4.1). Video and
/// audio never stop in any of them.
///
/// A STAGE is how much panel is drawn. It is not the same thing as a rung of
/// the Down ladder: [statusBar] carries two rungs, one for each
/// [LiveOverlayZone]. See [LiveOverlayRung].
enum LiveOverlayStage {
  /// Clean video, nothing drawn.
  clean,

  /// The status-bar unit: channel line, timeline, title, episode line,
  /// control row. [LiveOverlayConstants.stage1Height] tall -- 182 px on
  /// Apple TV, 254 elsewhere. (The 240 in this comment's earlier life was
  /// never the shipped number on either canvas.)
  statusBar,

  /// Everything in [statusBar] pinned where it was, plus the description /
  /// chips / up-next / recording-state / secondary-row blocks below it.
  /// [LiveOverlayConstants.stage2Height] tall -- 414 px on Apple TV, 600
  /// elsewhere.
  expanded,
}

/// Where the focus ring sits inside the status-bar unit.
///
/// the owner, 2026-09-19: *"the playback bar should be a selection between the
/// video and the bottom drawer. Pressing down once = partial popup with
/// playback bar selected ... Then down once more gets the buttons, down again
/// gets the full details drawer"*.
///
/// The bar and the control row used to be one rung of the ladder: one Down
/// drew both and put the ring on Play/Pause. They are now two rungs of the
/// same stage. The stage count is unchanged, because a zone is not a level in
/// the sense §4.5 means -- nothing new is opened and nothing new has to be
/// backed out of -- but it IS a rung, and §4.5's own promise is that a ladder
/// unwinds in exactly the number of presses it took to climb. So Up and Menu
/// both move a RUNG, not a stage. See [LiveOverlayRung].
enum LiveOverlayZone {
  /// The timeline. Select is Play/Pause, Left/Right skip, a held Left/Right
  /// scrubs, and on Apple TV the touch surface drags the playhead.
  bar,

  /// The control row. Unchanged from the row that has always been here.
  controls,
}

/// One position on the Down ladder: what a viewer reaches with N presses of
/// Down from clean video, and what N presses of Up or Menu unwind.
///
/// This exists so the ladder is ONE list in ONE place, in order, rather than
/// arithmetic spread over a stage enum and a zone enum. Everything that has
/// to answer "how far down are we" asks [LiveOverlayStageController.rung].
enum LiveOverlayRung {
  /// Clean video.
  clean,

  /// The status bar is out and the ring is on the timeline.
  bar,

  /// The status bar is out and the ring is on the control row.
  controls,

  /// The details drawer is out. The ring stays on the control row the viewer
  /// came down through; a further Down goes into the drawer's own content,
  /// which is text navigation rather than a rung (spec §4.5).
  drawer,
}

/// What a Menu press meant (spec §4.5): every press goes up exactly one level.
enum LiveOverlayMenuOutcome {
  /// The record sheet closed; nothing was sent.
  closedSheet,

  /// A collapse happened (2 -> 1, or 1 -> 0).
  collapsed,

  /// Menu at stage 0: the only press that ends video.
  exitPlayback,
}

typedef OverlayTimerFactory = Timer Function(Duration, void Function());

Timer _realTimer(Duration duration, void Function() callback) =>
    Timer(duration, callback);

/// Owns the stage machine and the auto-hide timer, nothing visual. Pure Dart
/// apart from [ChangeNotifier], so the whole §4.1 / §4.5 / §4.6 transition
/// table is unit-testable without a device.
///
/// Rules encoded here, straight from the spec:
///  - any press at stage 0 shows the status bar; Down from the bar expands;
///    Up or Menu collapse one level; the expanded stage never drops to clean
///    directly;
///  - Menu at stage 0 is the *only* press that leaves playback, and it takes at
///    least three presses to reach from stage 2;
///  - stage 1 auto-hides after [autoHideSeconds] of no input, unless paused or
///    the record sheet is open; the sheet never auto-hides;
///  - stage 2 collapses to clean video after [expandedIdle] with no key press
///    while PLAYING (OLED burn-in, the owner 2026-09-27); paused, it stays;
///  - the paused peek (and the lips) stows after [pausePeekIdle] with no key
///    press, and any press brings it back ([noteKeyPress]);
///  - Up at stage 0 is harmless: it shows the bar.
class LiveOverlayStageController extends ChangeNotifier {
  LiveOverlayStageController({
    int autoHideSeconds = LiveOverlayConstants.defaultAutoHideSeconds,
    OverlayTimerFactory timerFactory = _realTimer,
    bool Function()? holdBar,
  })  : _autoHideSeconds = autoHideSeconds,
        _timerFactory = timerFactory,
        _holdBar = holdBar;

  /// Asked each time the status bar's clock would start: true keeps the bar
  /// up until a press takes it down. The hosts answer "the viewer chose
  /// Never hide the status bar AND VoiceOver or Switch Control is running"
  /// (the owner, 2026-10-05, HIG audit section 5 item 5;
  /// `UserPreferences.liveTvStatusBarNeverHidesForScreenReader`). Only the
  /// bar: the expanded drawer still closes after [expandedIdle] while
  /// playing, and nothing else here changes.
  final bool Function()? _holdBar;

  /// Starts the clock again from now under the current rules, for a host
  /// told that the screen reader went on or off while the bar was up
  /// (`didChangeAccessibilityFeatures`): a bar held for VoiceOver that is
  /// turned off goes by itself again; one VoiceOver turns on stays.
  void rearmAutoHide() => _rearm();

  final OverlayTimerFactory _timerFactory;

  LiveOverlayStage _stage = LiveOverlayStage.clean;
  LiveOverlayStage get stage => _stage;

  /// Which half of the status-bar unit holds the ring. Only meaningful while
  /// [stage] is not [LiveOverlayStage.clean]; it is reset to
  /// [LiveOverlayZone.bar] every time the overlay goes away, so the next
  /// reveal always starts on rung 1 whatever the viewer did last time.
  LiveOverlayZone _zone = LiveOverlayZone.bar;
  LiveOverlayZone get zone => _zone;

  /// How far down the ladder the viewer is. THE one place the stage and the
  /// zone are combined; nothing else should do that arithmetic.
  LiveOverlayRung get rung => switch (_stage) {
        LiveOverlayStage.clean => LiveOverlayRung.clean,
        LiveOverlayStage.statusBar => _zone == LiveOverlayZone.bar
            ? LiveOverlayRung.bar
            : LiveOverlayRung.controls,
        LiveOverlayStage.expanded => LiveOverlayRung.drawer,
      };

  /// True while the ring belongs on the timeline rather than the control row.
  /// False over clean video, where the ring belongs to nobody.
  bool get barHoldsRing =>
      _stage == LiveOverlayStage.statusBar && _zone == LiveOverlayZone.bar;

  bool _barSelectable = true;

  /// Whether the status bar is actually DRAWING a timeline this frame.
  ///
  /// Three of the overlay's shapes have no bar at all: a live programme with
  /// no listing behind it, a channel that has not tuned yet, and the result
  /// message that replaces the title rows. On those the bar rung does not
  /// exist, and Down goes straight from clean video to the control row as it
  /// always did.
  ///
  /// THIS IS THE DEAD-RUNG GUARD, and it is the reason the ladder asks
  /// instead of assuming. the owner's rule: a control that does nothing is worse
  /// than no control, and a ring drawn on a bar that is not there is the
  /// 2026-09-13 defect again in a new place -- a press that visibly lands
  /// somewhere and then does nothing at all.
  bool get isBarSelectable => _barSelectable;

  /// Told by the overlay on every build, because whether a bar is drawn can
  /// change under a viewer who is standing on it: a listing arrives, a tune
  /// completes, a result message takes the rows. When the bar goes away
  /// beneath the ring, the ring moves to the control row in the same frame.
  void setBarSelectable(bool selectable) {
    if (_barSelectable == selectable) return;
    _barSelectable = selectable;
    if (!selectable && _zone == LiveOverlayZone.bar) {
      // The bar went away under the ring. Move the ring off it, and REMEMBER
      // that the viewer did not ask for this, so it can be undone when the
      // bar comes back.
      _zoneDisplacedByMissingBar = true;
      _zone = LiveOverlayZone.controls;
      notifyListeners();
      return;
    }
    if (selectable && _zoneDisplacedByMissingBar &&
        _zone == LiveOverlayZone.controls) {
      // MEASURED 2026-09-19, in top_menu_guide_in_host_test: a tune shows
      // the status bar a frame or more before there is a timeline to draw
      // on it, so the bar rung does not exist yet and the ring is pushed
      // down to the buttons. When the listing lands the bar appears -- and
      // without this the ring stayed on the buttons for the rest of the
      // session.
      //
      // That is not a cosmetic miss. Tuning a channel and pressing Down is
      // the single commonest thing anybody does in this app, and it is
      // exactly the press the owner's request is about: "pressing down once =
      // partial popup with playback bar selected". Leaving the ring on the
      // buttons would have meant the headline behaviour silently did not
      // happen on the one path that matters most, while every unit test
      // that built the overlay with a programme already loaded passed.
      //
      // Only a DISPLACED ring comes back. A viewer who walked down to the
      // buttons themselves has [_zoneDisplacedByMissingBar] cleared by
      // [_setZone], and nothing moves under them.
      _zoneDisplacedByMissingBar = false;
      _zone = LiveOverlayZone.bar;
      notifyListeners();
      return;
    }
    notifyListeners();
  }

  /// True while the ring is on the control row ONLY because there was no bar
  /// to stand on, rather than because the viewer walked down to it. Cleared
  /// the moment the viewer moves the rung themselves, so the restore above
  /// can never take a control away from somebody who chose it.
  bool _zoneDisplacedByMissingBar = false;

  /// The zone a fresh entry to the status bar lands on: the bar when there is
  /// one, the control row when there is not.
  LiveOverlayZone get _entryZone =>
      _barSelectable ? LiveOverlayZone.bar : LiveOverlayZone.controls;

  bool _paused = false;
  bool get isPaused => _paused;

  bool _sheetOpen = false;
  bool get isSheetOpen => _sheetOpen;

  /// Paused over clean video with no sheet up: the drawer PEEKS.
  ///
  /// Since 2026-09-26 this is the condition for the peeked drawer
  /// ([LivePlaybackOverlay] draws the status-bar unit up to the programme's
  /// name, the control row still under the edge of the screen) as well as
  /// for the top menu's cue. the owner: *"Pausing should bring up the progress bar,
  /// just not focused on it so you can see at a glance where you are while
  /// paused. It should do that everywhere."* The stage stays
  /// [LiveOverlayStage.clean], which is the whole trick: nothing takes the
  /// ring, so Play/Pause, Select and the arrows mean exactly what they meant
  /// over the paused picture before. The name is kept from the lip-and-chevron
  /// hint the peek replaced (see [setPaused]); the lip is now only the
  /// fallback when there is nothing to peek with.
  bool get pauseHintVisible => _peekWanted && !_peekStowed;

  /// Paused over clean video with no sheet: the peek WOULD show, whether or
  /// not it has been stowed for idleness.
  bool get _peekWanted =>
      _paused && !_sheetOpen && _stage == LiveOverlayStage.clean;

  /// How long the paused peek (and the top lip beside it) stays up with no
  /// key press before it slides back under the edge of the screen.
  ///
  /// the owner, 2026-09-27, OLED burn-in question 1: *"Slide down after 2min, back
  /// on any press"*. The peek is static: the same glass, the same channel row
  /// and the same lip at exactly the same pixels every pause, and the
  /// screensaver only arrives at its own timeout (5 min by default, up to
  /// 30). The screensaver timing is unchanged by this.
  ///
  /// How it leaves is how it leaves on resume: [pauseHintVisible] goes false
  /// and the overlay takes the drawer's own collapse (a fade under Reduce
  /// Motion); the lips take their own slide out.
  static const Duration pausePeekIdle = Duration(minutes: 2);

  /// How long the expanded drawer stays out while PLAYING with no key press
  /// before it collapses to clean video.
  ///
  /// the owner, 2026-09-27, question 2: collapse after about 60 s. Before this the
  /// drawer never hid on its own, and while something plays the app's
  /// screensaver is not armed, so a drawer left out stayed for the whole
  /// film. While PAUSED it still never collapses: the screensaver covers a
  /// pause.
  static const Duration expandedIdle = Duration(seconds: 60);

  /// How many overlays are on screen for this controller and watching the
  /// keys ([attachIdleWatch]). The two idle clocks ([pausePeekIdle],
  /// [expandedIdle]) run only while one is: they exist to take things OFF
  /// the screen, so with nothing drawn there is nothing for them to do, and
  /// "any key press" can only be heard by a mounted overlay. (It also means
  /// a controller built bare, as dozens of tests build one, never leaves a
  /// two-minute timer running behind it.)
  int _idleWatchers = 0;

  bool get _idleClocksOn => _idleWatchers > 0;

  /// The overlay is on screen and will report key presses ([noteKeyPress]).
  /// Called by [LivePlaybackOverlay] when it mounts.
  void attachIdleWatch() {
    _idleWatchers++;
    if (_idleWatchers != 1 || _disposed) return;
    _syncPeekIdle();
    if (_stage == LiveOverlayStage.expanded && _hideTimer == null) _rearm();
  }

  /// The overlay has gone (the live host's guide takes its place). The idle
  /// clocks stop and a stowed peek is forgotten; the next overlay starts
  /// them again from its own first frame.
  void detachIdleWatch() {
    if (_idleWatchers == 0) return;
    _idleWatchers--;
    if (_idleWatchers != 0 || _disposed) return;
    _syncPeekIdle();
    if (_stage == LiveOverlayStage.expanded) _cancelTimer();
  }

  bool _peekStowed = false;

  /// True while the peek is wanted but has been put away for idleness.
  bool get isPeekStowed => _peekStowed;

  Timer? _peekTimer;

  /// Whether the peek's idle clock is running (test/diagnostic hook).
  bool get isPeekIdleArmed => _peekTimer?.isActive == true;

  /// A key was pressed, any key, anywhere while this controller's overlay is
  /// mounted. Wired to [HardwareKeyboard] by the overlay, AFTER the focus
  /// tree has had the press, and it never consumes it.
  ///
  /// WHAT THE FIRST PRESS AFTER THE PEEK HAS GONE DOES: exactly what it
  /// would have done with the peek up, and the peek comes back as well. the owner
  /// asked for Apple's default (2026-09-27). Apple's own description of its
  /// player's remote (Apple TV User Guide, "Control playback",
  /// support.apple.com/guide/tv/control-playback-atvb120650e1/tvos) gives
  /// every button one meaning and no "wake only" first press: Play/Pause and
  /// a click play or pause, left and right skip 10 seconds, resting a finger
  /// or pressing up shows the controls, Back hides them. The HIG (Remotes)
  /// says the same of Play/Pause: "people expect pressing the Play/Pause
  /// button to play, pause, or resume playback". So nothing is swallowed
  /// here: a press that resumes takes the peek away because it resumed, a
  /// skip lands and the peek comes back showing where it landed, and Up
  /// over the paused picture still opens the bar.
  ///
  /// Also restarts the expanded drawer's [expandedIdle] clock.
  void noteKeyPress() {
    if (_disposed) return;
    final wasStowed = _peekStowed;
    _peekStowed = false;
    _syncPeekIdle(restart: true);
    if (_stage == LiveOverlayStage.expanded) _rearm();
    if (wasStowed) {
      mtvProbe('MTV-OSD peek-wake reason=key');
      notifyListeners();
    }
  }

  /// Keeps the peek's idle clock in step with whether the peek is wanted.
  /// Not wanted: no clock, and the next pause starts un-stowed. Wanted and
  /// already counting: left alone unless [restart] (a key press, a fresh
  /// pause), so an unrelated rebuild cannot keep a peek up for ever.
  void _syncPeekIdle({bool restart = false}) {
    if (_disposed || !_peekWanted || !_idleClocksOn) {
      _peekTimer?.cancel();
      _peekTimer = null;
      _peekStowed = false;
      return;
    }
    if (_peekStowed) return;
    if (!restart && _peekTimer?.isActive == true) return;
    _peekTimer?.cancel();
    _peekTimer = _timerFactory(pausePeekIdle, () {
      _peekTimer = null;
      if (_disposed || !_peekWanted || _peekStowed) return;
      mtvProbe('MTV-OSD peek-stow after=${pausePeekIdle.inSeconds}s');
      _peekStowed = true;
      notifyListeners();
    });
  }

  /// How far the bottom drawer stands off the bottom edge of the screen where
  /// it is heading, in logical px, as [LivePlaybackOverlay] last laid it out:
  /// 0 over clean video, the peek's height while paused, the status bar's or
  /// the tray's height when the viewer has one up. Slot rows included.
  ///
  /// Published by the overlay after the frame it decides a new height in, so
  /// a host can keep what it floats over the picture clear of the drawer (the
  /// tracking timer, the skip card, the subtitles) without restating the
  /// overlay's arithmetic. A separate notifier rather than [notifyListeners],
  /// because the overlay listens to this controller and must not rebuild
  /// itself over its own report.
  final ValueNotifier<double> drawerHeight = ValueNotifier<double>(0);

  /// The overlay's report into [drawerHeight]. Ignored once this controller
  /// is disposed: the overlay reports 0 after the frame it leaves the tree
  /// in (the live host's guide takes its place), and by then a host that is
  /// itself going may already have disposed this.
  void reportDrawerHeight(double height) {
    if (_disposed || drawerHeight.value == height) return;
    drawerHeight.value = height;
  }

  int _autoHideSeconds;
  int get autoHideSeconds => _autoHideSeconds;

  Timer? _hideTimer;
  bool _disposed = false;

  bool get isVisible => _stage != LiveOverlayStage.clean;
  bool get isExpanded => _stage == LiveOverlayStage.expanded;

  /// Whether the auto-hide clock is currently armed (test/diagnostic hook).
  bool get isAutoHideArmed => _hideTimer?.isActive == true;

  /// Panel height for a stage, in logical px (spec §4.1 table). The status
  /// bar stage adds [LiveOverlayConstants.statusBarSafeAreaLift] so the
  /// control row clears Apple's 60 pt bottom safe area (audit B1).
  static double heightFor(LiveOverlayStage stage) => switch (stage) {
        LiveOverlayStage.clean => 0,
        LiveOverlayStage.statusBar => LiveOverlayConstants.stage1Height +
            LiveOverlayConstants.statusBarSafeAreaLift,
        LiveOverlayStage.expanded => LiveOverlayConstants.stage2Height,
      };

  /// Scrim opacity for a stage (spec §4.1: 55% at stage 1, 72% at stage 2).
  static double scrimFor(LiveOverlayStage stage) => switch (stage) {
        LiveOverlayStage.clean => 0,
        LiveOverlayStage.statusBar => LiveOverlayConstants.stage1ScrimOpacity,
        LiveOverlayStage.expanded => LiveOverlayConstants.stage2ScrimOpacity,
      };

  /// Animation length for a transition (spec §4.6: collapsing is always faster
  /// than expanding; Reduce Motion replaces every slide/grow with a 120 ms
  /// crossfade).
  static Duration transitionDuration(
    LiveOverlayStage from,
    LiveOverlayStage to, {
    bool reduceMotion = false,
  }) {
    if (reduceMotion) return LiveOverlayConstants.reduceMotionCrossfade;
    if (from == to) return Duration.zero;
    if (to.index > from.index) {
      return to == LiveOverlayStage.expanded
          ? LiveOverlayConstants.expandToStage2
          : LiveOverlayConstants.expandToStage1;
    }
    return to == LiveOverlayStage.statusBar
        ? LiveOverlayConstants.collapseToStage1
        : LiveOverlayConstants.collapseToStage0;
  }

  void setAutoHideSeconds(int seconds) {
    if (seconds == _autoHideSeconds) return;
    _autoHideSeconds = seconds;
    _rearm();
  }

  /// Play/Pause state feeds the auto-hide rule: when paused, stage 1 never
  /// auto-hides (Design Principles §6: no pause-screen anything, and nothing vanishes under
  /// a viewer who just pressed pause).
  void setPaused(bool paused) {
    if (_paused == paused) return;
    _paused = paused;
    // PAUSING NO LONGER MOVES THE STAGE. Owner, 2026-09-14: "pausing doesnt
    // need to bring up the status bar right away. maybe a visual nudge that
    // the status bar exists? a down arrow that reminds that its there, but
    // only fades in when the media is paused."
    //
    // This reverses his own instruction of 2026-09-12 ("pausing should simply
    // pull out the tray"), and the reversal is the better call: a pause is
    // usually somebody answering the door, not somebody asking what is on. The
    // old behaviour covered the picture with a panel they did not request, and
    // it is also what produced the stranded-tray bug of 2026-09-13, where one
    // Pause then Play pinned the drawer open for the rest of the session.
    //
    // What replaces it is [pauseHintVisible]: a down-chevron that fades in
    // while paused over clean video, saying the bar is there without taking
    // the screen. Nothing is pulled out, so nothing has to be put back, and
    // the whole `_pausePulledTrayOut` restore dance is gone with it.
    //
    // AND AGAIN, 2026-09-26, the half of the 2026-09-12 request that was right
    // coming back without the half that was wrong. the owner: "Pausing should bring
    // up the progress bar, just not focused on it so you can see at a glance
    // where you are while paused." So [pauseHintVisible] now raises the
    // drawer's PEEK (the unit to the programme's name, no control row) and
    // STILL does not move the stage: the reason for 2026-09-14 was the ring
    // being taken, and a peek takes nothing. Resume takes it away because
    // this flag goes false; there is no stage to put back.
    //
    // A tray the VIEWER opened with Down is untouched by pause and resume,
    // exactly as before. Menu or Up is how they close it (spec §4.5). What
    // changed on 2026-09-27 is only its clock: see [expandedIdle].
    //
    // A fresh pause is a fresh peek: never stowed, and its idle clock starts
    // from the press that paused.
    _peekStowed = false;
    _rearm();
    _syncPeekIdle(restart: true);
    notifyListeners();
  }

  /// Any input while the bar or the drawer is showing restarts its clock.
  void touch() {
    if (_stage != LiveOverlayStage.clean) _rearm();
  }

  /// Bumped every time something asks the visible overlay to take focus back
  /// onto its control row. The overlay watches this exactly as it watches the
  /// stage, so a host that has just pulled focus back to its own root node (a
  /// dismissed Skip card, a closed dialog, a reclaim after a route popped) can
  /// hand it on without reaching into the overlay's own focus nodes.
  int _controlFocusRequests = 0;
  int get controlFocusRequests => _controlFocusRequests;

  /// Ask the overlay to put focus back where the ring is drawn for the
  /// CURRENT rung -- the timeline at [LiveOverlayZone.bar], the control row
  /// at [LiveOverlayZone.controls]. The name predates the bar rung and is
  /// kept because both hosts and a shelf of tests call it; what it means is
  /// "the ring is yours again", not "the control row specifically".
  ///
  /// Measured 2026-09-13 on the owner's recording: with the bar on
  /// screen and focus parked on the host's root node, Select reached the
  /// host's catch-all and only restarted the clock, so the programme would
  /// not pause however many times it was pressed. A ring on a control that
  /// cannot be activated is the defect; this is how a host says "the ring is
  /// yours again".
  ///
  /// Does nothing over clean video: there is no row to focus, and the root
  /// node is where the next press belongs.
  void requestControlFocus() {
    if (_stage == LiveOverlayStage.clean) return;
    _controlFocusRequests++;
    _rearm();
    notifyListeners();
  }

  /// "Put the controls back and give me the ring", in one call, whether or
  /// not the bar happens to be on screen at the moment it is asked.
  ///
  /// THIS EXISTS BECAUSE THE TWO HALVES CANNOT BE WRITTEN SEPARATELY WITHOUT
  /// GETTING IT WRONG, and they were. the owner, 2026-09-21: *"When a back to the
  /// program button or advert button is on the screen, I'm not always able to
  /// press down or up away from it to the drawers."* Down from an offer card
  /// called [requestControlFocus] on its own, and that early-returns over
  /// clean video -- correctly, there is no row to focus. But the bar
  /// auto-hides out from under a card while the viewer stands on it, so about
  /// five seconds after the card took the ring the same press stopped doing
  /// anything, with nothing on screen having changed to say why. That is the
  /// whole of his "not always".
  ///
  /// The order is load bearing and it is why this is one method. [_setStage]
  /// notifies SYNCHRONOUSLY, so by the time [requestControlFocus] runs on the
  /// line below, the stage is already [LiveOverlayStage.statusBar] and the
  /// clean-video guard no longer applies. Showing also re-arms the auto-hide
  /// clock, which is the right answer and not a side effect to apologise for:
  /// the viewer has just asked for the controls, so the five seconds start
  /// again from the press.
  ///
  /// [reason] names the call site for the `MTV-OSD show` probe, exactly as
  /// [showStatusBar] does.
  void showAndFocusControls({String reason = 'unspecified'}) {
    if (_stage == LiveOverlayStage.clean) showStatusBar(reason: reason);
    requestControlFocus();
  }

  /// Any press from clean video: show the status bar. Returns true if the
  /// press was consumed by that (so the caller does not also act on it).
  bool revealIfHidden() {
    if (_stage != LiveOverlayStage.clean) {
      touch();
      return false;
    }
    // A reveal lands on rung 1, the bar, like every other way in -- or on
    // the control row when this shape has no bar to stand on.
    _zone = _entryZone;
    _setStage(LiveOverlayStage.statusBar, reason: 'select-reveal');
    return true;
  }

  /// Down goes down exactly one RUNG: clean -> bar -> controls -> drawer.
  /// At the drawer it returns false and focus moves within the panel instead,
  /// exactly as it always did at stage 2.
  ///
  /// Returns true when the rung changed. NOTE that this is no longer the same
  /// as "the stage changed": bar -> controls moves the ring inside one stage
  /// and still returns true, because the question every caller is really
  /// asking is "did the press do something".
  bool pressDown() {
    switch (_stage) {
      case LiveOverlayStage.clean:
        // Rung 1 is the BAR, not the buttons. This is the whole of the owner's
        // request: "Pressing down once = partial popup with playback bar
        // selected." On a shape with no bar the rung does not exist and this
        // lands on the control row, exactly as it always did.
        _zone = _entryZone;
        _setStage(LiveOverlayStage.statusBar);
        return true;
      case LiveOverlayStage.statusBar:
        if (_sheetOpen) return false;
        if (_zone == LiveOverlayZone.bar) {
          _setZone(LiveOverlayZone.controls);
          return true;
        }
        _setStage(LiveOverlayStage.expanded);
        return true;
      case LiveOverlayStage.expanded:
        return false;
    }
  }

  /// Up unwinds one RUNG: drawer -> controls -> bar -> clean. At stage 0 it
  /// opens the bar, so an accidental Up is harmless (spec §4.5).
  ///
  /// Up and [pressMenu] walk the same rungs in the same order. the owner's rule,
  /// 2026-09-19: *"a viewer must never need a different number of presses to
  /// get out than to get in."* Three Downs reach the drawer, so three Ups and
  /// three Menus leave it.
  bool pressUp() {
    switch (_stage) {
      case LiveOverlayStage.clean:
        _zone = _entryZone;
        _setStage(LiveOverlayStage.statusBar);
        return true;
      case LiveOverlayStage.statusBar:
        if (_sheetOpen) return false;
        if (_zone == LiveOverlayZone.controls && _barSelectable) {
          _setZone(LiveOverlayZone.bar);
          return true;
        }
        _setStage(LiveOverlayStage.clean);
        return true;
      case LiveOverlayStage.expanded:
        // Coming back up out of the drawer lands on the buttons, which is the
        // rung the viewer came down through.
        _zoneDisplacedByMissingBar = false;
        _zone = LiveOverlayZone.controls;
        _setStage(LiveOverlayStage.statusBar);
        return true;
    }
  }

  /// Menu goes up exactly one RUNG, everywhere (Design Principles §1 /
  /// spec §4.5), and only the rung over clean video ends playback.
  ///
  /// THE PRICE OF THE NEW RUNG, stated where it is paid: leaving the drawer
  /// is now three Menu presses to clean video and a fourth to end the
  /// programme, where it used to be two and a third. That is the cost of the
  /// ladder the owner asked for, and it is charged here rather than hidden by
  /// letting Menu skip the bar rung -- a Menu that skipped would mean a
  /// viewer needs fewer presses to get out than they used to get in, which is
  /// the one thing §4.5 exists to prevent.
  ///
  /// The common case is UNCHANGED: from the bar it is one Menu to clean video
  /// and a second to leave, exactly as it has always been from the status
  /// bar.
  LiveOverlayMenuOutcome pressMenu() {
    if (_sheetOpen) {
      closeSheet();
      return LiveOverlayMenuOutcome.closedSheet;
    }
    switch (_stage) {
      case LiveOverlayStage.expanded:
        _zoneDisplacedByMissingBar = false;
        _zone = LiveOverlayZone.controls;
        _setStage(LiveOverlayStage.statusBar);
        return LiveOverlayMenuOutcome.collapsed;
      case LiveOverlayStage.statusBar:
        if (_zone == LiveOverlayZone.controls && _barSelectable) {
          _setZone(LiveOverlayZone.bar);
          return LiveOverlayMenuOutcome.collapsed;
        }
        _setStage(LiveOverlayStage.clean);
        return LiveOverlayMenuOutcome.collapsed;
      case LiveOverlayStage.clean:
        return LiveOverlayMenuOutcome.exitPlayback;
    }
  }

  /// Programmatic show of the status bar (e.g. after a tune: "the new channel
  /// is full-screen with Stage 1 showing for 5 s", spec §6.4).
  /// [reason] names the call site, and is printed whenever this actually
  /// brings the bar back from clean video.
  ///
  /// The owner reports the drawer "blinks back into plave every so often"
  /// while he is testing, and it cannot be reproduced to order because it
  /// happens inside his own session. There are a dozen paths that show the
  /// bar, one of which is a catch-all on any key at all, so the next
  /// occurrence has to identify itself from his own log rather than wait for
  /// someone to watch it happen.
  void showStatusBar({String reason = 'unspecified'}) =>
      _setStage(LiveOverlayStage.statusBar, reason: reason);

  void hide({String reason = 'unspecified'}) =>
      _setStage(LiveOverlayStage.clean, reason: reason);

  /// Straight to the drawer, from any rung: a remote's Info button
  /// (`lib/input/remote_command.dart`). Arrives on the control rung, the one
  /// the viewer would have come down through, so Up and Menu unwind from
  /// here exactly as they do after three Downs. Nothing while the record
  /// sheet is up, which owns the remote.
  void expandDetail({String reason = 'info'}) {
    if (_sheetOpen) return;
    _zoneDisplacedByMissingBar = false;
    _zone = LiveOverlayZone.controls;
    _setStage(LiveOverlayStage.expanded, reason: reason);
  }

  /// Back from the drawer to the status bar, as Up from the drawer does. The
  /// second press of Info.
  void collapseDetail() {
    if (_stage != LiveOverlayStage.expanded) return;
    _zoneDisplacedByMissingBar = false;
    _zone = LiveOverlayZone.controls;
    _setStage(LiveOverlayStage.statusBar);
  }

  /// The record sheet rises from the control row at stage 1 and never
  /// auto-hides (spec §5.2, §4.6).
  void openSheet() {
    if (_sheetOpen) return;
    // The sheet sits over stage 1 (spec §5.1). Opened from stage 2 it used
    // to leave block A-E painted underneath, two layers of text reading
    // through each other (owner's screenshot, 2026-09-12). Any stage
    // collapses to the status bar first; closing lands there too.
    if (_stage != LiveOverlayStage.statusBar) _stage = LiveOverlayStage.statusBar;
    // The sheet rises from the control row and closing it lands back there,
    // so the rung underneath it is the control rung whatever opened it.
    _zoneDisplacedByMissingBar = false;
    _zone = LiveOverlayZone.controls;
    _sheetOpen = true;
    _cancelTimer();
    _syncPeekIdle();
    notifyListeners();
  }

  /// Closing the sheet lands on stage 1 (spec §4.5: "Record sheet -> Menu ->
  /// Stage 1, sheet gone").
  void closeSheet() {
    // After dispose there is nobody to tell (a list closed after its host
    // went).
    if (!_sheetOpen || _disposed) return;
    _sheetOpen = false;
    _stage = LiveOverlayStage.statusBar;
    _zoneDisplacedByMissingBar = false;
    _zone = LiveOverlayZone.controls;
    _rearm();
    notifyListeners();
  }

  /// Move the ring between the two halves of the status-bar unit. The stage
  /// does not change, so nothing animates and no panel grows: this is one
  /// rung, not one level, and it costs the same as walking along the control
  /// row. Timings and the curve are untouched by it (spec §4.6).
  void _setZone(LiveOverlayZone next) {
    // The viewer has chosen a rung. Whatever the bar did earlier is no
    // longer something to undo on their behalf.
    _zoneDisplacedByMissingBar = false;
    if (_zone == next) {
      _rearm();
      return;
    }
    _zone = next;
    _rearm();
    notifyListeners();
  }

  void _setStage(LiveOverlayStage next, {String reason = 'unspecified'}) {
    // Nothing to hand over any more: pausing no longer pulls the tray out, so
    // every stage on screen is one the viewer asked for. See [setPaused].
    // The reappearance the owner is chasing is exactly this transition, so
    // this is the only one worth a line. Moves between the bar and the tray
    // are him, and he can see himself make them.
    if (_stage == LiveOverlayStage.clean && next != LiveOverlayStage.clean) {
      mtvProbe('MTV-OSD show reason=$reason to=${next.name} '
          'paused=$_paused sheet=$_sheetOpen autoHide=${_autoHideSeconds}s');
    }
    if (_stage == next) {
      _rearm();
      return;
    }
    _stage = next;
    // The ladder forgets where the viewer was as soon as the overlay is off
    // the screen, exactly as the control row already forgets which button
    // they were on. Every way back in starts at rung 1.
    if (next == LiveOverlayStage.clean) {
      _zoneDisplacedByMissingBar = false;
      _zone = _entryZone;
    }
    _rearm();
    notifyListeners();
  }

  void _rearm() {
    _cancelTimer();
    if (_disposed) return;
    // The other half of the owner's sentence is "it appears to never time
    // out". Every reason the clock declines to run is named here, on screen
    // in his own log, so a drawer that stays up says why it stayed up.
    _syncPeekIdle();
    if (_stage == LiveOverlayStage.expanded) {
      // Paused, the drawer stays out: the viewer is reading it, and the
      // app's screensaver is armed while paused. Playing, it goes after
      // [expandedIdle] with no key press (the owner, 2026-09-27).
      if (_paused || _sheetOpen) {
        mtvProbe('MTV-OSD no-timer stage=expanded '
            'reason=${_paused ? 'paused' : 'sheet-open'}');
        return;
      }
      if (!_idleClocksOn) return;
      _hideTimer = _timerFactory(expandedIdle, () {
        _hideTimer = null;
        if (_disposed) return;
        if (_stage != LiveOverlayStage.expanded || _paused || _sheetOpen) {
          return;
        }
        mtvProbe('MTV-OSD hide reason=expanded-idle '
            'after=${expandedIdle.inSeconds}s');
        _stage = LiveOverlayStage.clean;
        _zoneDisplacedByMissingBar = false;
        _zone = _entryZone;
        _syncPeekIdle();
        notifyListeners();
      });
      return;
    }
    if (_stage != LiveOverlayStage.statusBar) return;
    if (_paused || _sheetOpen) {
      mtvProbe('MTV-OSD no-timer stage=statusBar '
          'reason=${_paused ? 'paused' : 'sheet-open'}');
      return;
    }
    // 0 still means "no clock" HERE, for callers that build a controller
    // directly (dozens of tests do, to hold the bar still). It can no longer
    // come from the viewer: "Never" left the picker on 2026-09-27 and a
    // stored or synced 0 is repaired to 8 before any player reads it
    // (`normalizeOverlayAutoHideSeconds`, preference_constants.dart).
    if (_autoHideSeconds <= 0) {
      mtvProbe('MTV-OSD no-timer stage=statusBar reason=zero-seconds');
      return;
    }
    if (_holdBar?.call() ?? false) {
      mtvProbe('MTV-OSD no-timer stage=statusBar reason=screen-reader-never');
      return;
    }
    _hideTimer = _timerFactory(Duration(seconds: _autoHideSeconds), () {
      _hideTimer = null;
      if (_disposed) return;
      if (_stage != LiveOverlayStage.statusBar || _paused || _sheetOpen) return;
      mtvProbe('MTV-OSD hide reason=timeout after=${_autoHideSeconds}s');
      _stage = LiveOverlayStage.clean;
      _zone = _entryZone;
      _syncPeekIdle();
      notifyListeners();
    });
  }

  void _cancelTimer() {
    _hideTimer?.cancel();
    _hideTimer = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelTimer();
    _peekTimer?.cancel();
    _peekTimer = null;
    drawerHeight.dispose();
    super.dispose();
  }
}
