import 'package:flutter/services.dart';

import '../platform_detection.dart';
import 'dpad_keys.dart';

/// The one place that states what each button on a TV remote means in this
/// app. `.spec/REMOTE-BUTTON-MAP.md` is the prose version of this file and the
/// two are meant to be read together; change both or neither.
///
/// Handling is spread across screens because each screen knows what "back" or
/// "select" means inside it. What must not be spread out is the *rule*, so the
/// rules live here as constants and predicates that screens consult rather
/// than re-deciding.
///
/// THIS FILE IS THE SIRI REMOTE'S HALF. Every other button a remote can send
/// an Apple TV (Guide, Info, the channel keys, digits, the colours, the
/// "123" button, skip, fast forward, stop and the rest) goes through the
/// remote command layer in `lib/input/`, added 2026-09-23: one device-agnostic
/// `RemoteCommand` per thing tvOS can deliver, a pure key table
/// (`remote_command_map.dart`), every choice as data in
/// `remote_command_defaults.dart`, and a router that hands each command to the
/// screen that owns the remote. That layer never claims a key from the sets
/// below (`RemoteCommandMap.isSiriKey`), so nothing here changes because it
/// exists. `.spec/REMOTE-BUTTON-MAP.md` has both halves in prose.
class RemoteButtonMap {
  const RemoteButtonMap._();

  // ---------------------------------------------------------------------
  // THE CLEAN PICTURE: nothing drawn over the video
  // ---------------------------------------------------------------------

  /// The one rule Back obeys everywhere over a picture (the owner, 2026-11-22, on
  /// the design drift review H3). A CALM! break counts as a thing that came
  /// onto the screen, and so does the sound rule's fade (the owner 2026-11-23), a
  /// picked-out picture or the grid's control row. The table below is this sentence, cell by cell.
  static const String backRule =
      'Back undoes the last thing that came onto the screen; with nothing on '
      'it, live TV opens the guide and a recording leaves.';

  /// The one rule of every multi-picture mode (the owner, 2026-11-22, review M1).
  static const String multiPictureRule =
      'Select on a picture makes it the big one, with the sound, and keeps '
      'the others. Holding Select is that picture\'s menu, and Full screen '
      'and Close are in it. Back never closes a picture.';

  /// What each Siri Remote button does over the clean picture, in each mode
  /// the viewer can be in. `.spec/REMOTE-BUTTON-MAP.md` ("The clean
  /// picture") prints the same table, word for word; the test that walks it
  /// (test/util/remote_button_map_table_test.dart) fails when the two
  /// disagree, when a cell is missing, or when a Back cell breaks
  /// [backRule]. Change the behaviour, this table and the spec together.
  static const Map<CleanPictureButton, Map<CleanPictureMode, CleanPictureCell>>
      cleanPicture = {
    CleanPictureButton.back: {
      CleanPictureMode.liveTv: CleanPictureCell(
        'Opens the guide, the channel still playing behind it. Back in the '
        'guide puts the picture back.',
        pinnedBy: ['test/livetv/live_back_guide_picture_test.dart'],
      ),
      CleanPictureMode.calmBreak: CleanPictureCell(
        'Ends the break: the commercials come back ("Press Back to watch '
        'them") and that break is not covered again. On live TV it is the '
        'only way out. A second Back opens the guide, as on any live '
        'channel.',
        pinnedBy: ['test/livetv/live_calm_over_live_test.dart'],
      ),
      CleanPictureMode.quietBreak: CleanPictureCell(
        'Brings the commercials\' sound back on the picture with the card, '
        'and that break is not faded again. A second Back does what Back '
        'does without it. It never closes a picture.',
        pinnedBy: [
          'test/livetv/live_calm_pictures_host_test.dart',
          'test/playback/live_quiet_elsewhere_test.dart',
        ],
      ),
      CleanPictureMode.twoPictures: CleanPictureCell(
        'Lets go of a picked-out small picture, or puts a moving one down. '
        'With nothing picked out, the guide. It never closes a picture.',
        pinnedBy: ['test/two_pictures/small_picture_interact_test.dart'],
      ),
      CleanPictureMode.grid: CleanPictureCell(
        'Closes the control row. With it shut, the guide over the grid. It '
        'never closes a picture.',
        pinnedBy: ['test/ui/screens/playback/grid/grid_remote_test.dart'],
      ),
      CleanPictureMode.recordingOrFilm: CleanPictureCell(
        'Leaves for the screen it came from. In the last 3 minutes of a '
        'recording it asks keep or delete first.',
        pinnedBy: ['test/playback/end_of_show_test.dart'],
      ),
    },
    CleanPictureButton.up: {
      CleanPictureMode.liveTv: CleanPictureCell(
        'The top menu, with Home in it.',
        pinnedBy: ['test/livetv/live_back_guide_picture_test.dart'],
      ),
      CleanPictureMode.calmBreak: CleanPictureCell(
        'The top menu. The break goes on under it.',
        pinnedBy: ['test/ui/widgets/playback/calm_break_overlay_test.dart'],
      ),
      CleanPictureMode.quietBreak: CleanPictureCell(
        'As without it. The sound stays faded until the program is back.',
      ),
      CleanPictureMode.twoPictures: CleanPictureCell(
        'Big and small: picks out the small picture, and a second Up is the '
        'top menu. Side by side: the top menu.',
        pinnedBy: ['test/two_pictures/small_picture_interact_test.dart'],
      ),
      CleanPictureMode.grid: CleanPictureCell(
        'Moves the highlight up. From the top row, the top menu.',
        pinnedBy: ['test/ui/screens/playback/grid/grid_remote_test.dart'],
      ),
      CleanPictureMode.recordingOrFilm: CleanPictureCell('The top menu.'),
    },
    CleanPictureButton.select: {
      CleanPictureMode.liveTv: CleanPictureCell(
        'Brings up the bar. With the bar up, it presses the control under '
        'the ring.',
      ),
      CleanPictureMode.calmBreak: CleanPictureCell(
        'On live TV there is no control, so nothing: Back is the way out. On '
        'a recording, presses "Go to the program" when the setting offers '
        'it, which goes past the commercials. With no control, nothing.',
        pinnedBy: [
          'test/livetv/live_calm_over_live_test.dart',
          'test/l10n/calm_words_test.dart',
        ],
      ),
      CleanPictureMode.quietBreak: CleanPictureCell(
        'As without it. A picture made the big one is heard at once.',
        pinnedBy: ['test/livetv/live_calm_pictures_host_test.dart'],
      ),
      CleanPictureMode.twoPictures: CleanPictureCell(
        'On the picked-out or highlighted picture: it becomes the big one, '
        'with the sound, and the other stays. Nothing picked out: as on live '
        'TV.',
        pinnedBy: ['test/two_pictures/small_picture_interact_test.dart'],
      ),
      CleanPictureMode.grid: CleanPictureCell(
        'That picture becomes the big one, with the sound, and the others '
        'stay (four equal pictures become one big and three small). The add '
        'tile opens the guide to pick.',
        pinnedBy: ['test/ui/screens/playback/grid/grid_remote_test.dart'],
      ),
      CleanPictureMode.recordingOrFilm: CleanPictureCell(
        'Brings up the bar, as on live TV.',
      ),
    },
    CleanPictureButton.holdSelect: {
      CleanPictureMode.liveTv: CleanPictureCell('The last channel.'),
      CleanPictureMode.calmBreak: CleanPictureCell('Nothing.'),
      CleanPictureMode.quietBreak: CleanPictureCell('As without it.'),
      CleanPictureMode.twoPictures: CleanPictureCell(
        'That picture\'s menu, with Full screen and Close in it. Nothing '
        'picked out in big and small: the last channel, as on live TV.',
        pinnedBy: ['test/two_pictures/small_picture_interact_test.dart'],
      ),
      CleanPictureMode.grid: CleanPictureCell(
        'That picture\'s menu, with Full screen and Close in it.',
        pinnedBy: ['test/ui/screens/playback/grid/grid_remote_test.dart'],
      ),
      CleanPictureMode.recordingOrFilm: CleanPictureCell(
        'Nothing more than Select.',
      ),
    },
    CleanPictureButton.playPause: {
      CleanPictureMode.liveTv: CleanPictureCell('Pauses, and plays again.'),
      CleanPictureMode.calmBreak: CleanPictureCell(
        'Refused with a click.',
        pinnedBy: ['test/ui/widgets/playback/calm_break_overlay_test.dart'],
      ),
      CleanPictureMode.quietBreak: CleanPictureCell('As without it.'),
      CleanPictureMode.twoPictures: CleanPictureCell(
        'Pauses the big picture, and plays it again.',
      ),
      CleanPictureMode.grid: CleanPictureCell(
        'Nothing pauses. One line says Full screen is in the picture\'s '
        'menu.',
        pinnedBy: ['test/ui/screens/playback/grid/grid_host_wiring_test.dart'],
      ),
      CleanPictureMode.recordingOrFilm: CleanPictureCell(
        'Pauses, and plays again.',
      ),
    },
    CleanPictureButton.leftRight: {
      CleanPictureMode.liveTv: CleanPictureCell(
        'Skips 10 seconds back or ahead. With "Left and right on the '
        'clickpad change channels" on, the next or previous channel.',
      ),
      CleanPictureMode.calmBreak: CleanPictureCell(
        'Refused with a click.',
        pinnedBy: ['test/ui/widgets/playback/calm_break_overlay_test.dart'],
      ),
      CleanPictureMode.quietBreak: CleanPictureCell(
        'As without it. When the sound moves to another picture, this one '
        'is silent as always and its card goes.',
        pinnedBy: ['test/livetv/live_calm_pictures_host_test.dart'],
      ),
      CleanPictureMode.twoPictures: CleanPictureCell(
        'Big and small: skips, or lets go of a picked-out small picture. '
        'Side by side: moves the highlight and the sound.',
        pinnedBy: ['test/two_pictures/small_picture_interact_test.dart'],
      ),
      CleanPictureMode.grid: CleanPictureCell(
        'Moves the highlight. At an edge, the edge click.',
        pinnedBy: ['test/ui/screens/playback/grid/grid_remote_test.dart'],
      ),
      CleanPictureMode.recordingOrFilm: CleanPictureCell(
        'Skips 10 seconds back or ahead.',
      ),
    },
  };

  /// Keys that mean "go back one step".
  ///
  /// On Apple TV the Menu button reaches Dart as [LogicalKeyboardKey.escape]
  /// (the engine's menu press recognizer) plus a `popRoute` platform message.
  /// The rest of the set covers Android TV, Tizen, gamepads and desktop.
  static Set<LogicalKeyboardKey> get backKeys => backKeySet;

  /// Keys that activate whatever holds focus.
  static Set<LogicalKeyboardKey> get selectKeys => selectKeySet;

  /// Keys that open a context menu for whatever holds focus.
  static Set<LogicalKeyboardKey> get contextMenuKeys => contextMenuKeySet;

  /// Keys that mean play or pause.
  ///
  /// The Siri Remote's play/pause button arrives as
  /// [LogicalKeyboardKey.mediaPlayPause]; infrared and HDMI-CEC remotes and
  /// some gamepads send the separate play and pause keys instead.
  ///
  /// The separate play and pause keys are also remote commands (`play`,
  /// `pause` in `lib/input/remote_command.dart`), which is how the playback
  /// hosts answer them: Play plays and Pause pauses. `mediaPlayPause` is the
  /// Siri Remote's and stays out of that layer.
  static final Set<LogicalKeyboardKey> playPauseKeys = <LogicalKeyboardKey>{
    LogicalKeyboardKey.mediaPlayPause,
    LogicalKeyboardKey.mediaPlay,
    LogicalKeyboardKey.mediaPause,
    LogicalKeyboardKey.play,
    LogicalKeyboardKey.pause,
  };

  static bool isPlayPauseKey(LogicalKeyboardKey key) =>
      playPauseKeys.contains(key);

  /// How long Select must be held before it counts as a long press.
  ///
  /// Matches [LongPressSelectKeyHandler] in `key_event_utils.dart`, which is
  /// what actually implements it.
  static const Duration longPressSelect = Duration(milliseconds: 500);

  /// Whether Back at the app's root should be intercepted by the app.
  ///
  /// Everywhere but Apple TV, yes: Android TV, Tizen and desktop answer the
  /// root Back with the quit confirmation, which is their convention.
  ///
  /// On Apple TV, no, since 2026-09-26 (the owner: "Exit straight no hold back
  /// sheet"; audit C2). Apple's Human Interface Guidelines make Back the
  /// system's way out of an app: "Returns to previous screen. Exits to Apple
  /// TV Home Screen." So the app declines the press at its first screen
  /// (`didPopRoute` in lib/app.dart returns false) and the framework hands it
  /// to the engine as `SystemNavigator.pop`, which in the flutter-tvos engine
  /// asks tvOS to suspend the app to the Home Screen.
  ///
  /// This returned false once before and was put back to true: four
  /// arrangements measured on 2026-09-13 all left the viewer on the home
  /// screen with a dead Back. The cause, found 2026-09-26 by reading the
  /// engine binary: the engine suspends only when its FlutterViewController
  /// is the window's root, and this app wraps it in the gamepad host, so the
  /// engine fell into a dismiss that does nothing for a child.
  /// `tvos/Runner/MoonTvFlutterViewController.swift` now finishes that branch,
  /// and if tvOS still does not take the press it says so and the old hint
  /// comes up instead (lib/app.dart, `moontv/root_back`), so the press is
  /// never dead. `.spec/REMOTE-BUTTON-MAP.md` has the whole history.
  static bool get interceptsBackAtRoot => !PlatformDetection.isAppleTV;

  /// Whether a Menu press belongs to tvOS rather than to the app.
  ///
  /// True only at the app's own first screen with nothing layered over it,
  /// which is the one case Apple's guidelines reserve for the system: Menu
  /// there returns the viewer to the Apple TV Home Screen. Anything stacked
  /// over that screen, and anything this cannot answer, is the app's, because
  /// the cost of the two mistakes is not the same. Answering a press that was
  /// the system's leaves a viewer where they are, which is a nuisance.
  /// Handing over a press that was the app's throws them out of the app, which
  /// is not.
  ///
  /// The arguments are in the order `_onHardwareKeyEvent` in lib/app.dart
  /// unwinds the layers, so the two cannot disagree about what counts as a
  /// step back.
  ///
  /// Platform is the caller's to check, not this function's: only Apple TV has
  /// a Menu button and only Apple TV asks. Keeping it out is also what lets
  /// the rule be tested in a run that is not compiled as Apple TV.
  static bool menuBelongsToSystem({
    required bool screensaverVisible,
    required bool keyboardVisible,
    required bool overlaySheetOpen,
    required bool inlineBackHandler,
    required bool playerRoute,
    required bool hasNavigator,
    required bool pagelessRouteOnTop,
    required bool routerCanPop,
  }) {
    if (screensaverVisible) return false;
    if (keyboardVisible) return false;
    if (overlaySheetOpen) return false;
    if (inlineBackHandler) return false;
    if (playerRoute) return false;
    if (!hasNavigator) return false;
    if (pagelessRouteOnTop) return false;
    return !routerCanPop;
  }

  // Press and hold Back belongs to tvOS, like the TV button below, and the
  // app does not plan to take it. Apple: "people press and hold the Back
  // button to go to the Home Screen from any location" (Human Interface
  // Guidelines, Remotes). The `holdBackReturnsHome = false` placeholder that
  // stood here for a planned "held Back returns to the app's home screen"
  // was read by nothing and was removed 2026-09-25
  // (`.spec/APPLE-REMOTE-INPUT-DOCS-2026-09-24.md` section 3 item 7).

  /// Whether the TV button is delivered to the app.
  ///
  /// NO, and it cannot be. UIKit routes it in the system before any app sees a
  /// press. Verified in two places rather than assumed:
  ///
  ///  * `UIPress.h` in the tvOS 26.5 SDK. The whole `UIPressType` enum is
  ///    UpArrow, DownArrow, LeftArrow, RightArrow, Select, Menu, PlayPause,
  ///    PageUp, PageDown, TVRemoteOneTwoThree and TVRemoteFourColors. There is
  ///    no TV or Home value; the last two are the "123" and four-colour
  ///    buttons on third-party television remotes (accepted since 2026-09-23
  ///    through `tvos/Runner/MoonTvFlutterViewController.swift`, see
  ///    `lib/input/`).
  ///  * The flutter-tvos engine binary. The press types
  ///    `FlutterTvRemotePlugin` handles are exactly arrowUp, arrowDown,
  ///    arrowLeft, arrowRight, pageUp, pageDown, menu, select and playPause.
  ///
  /// Do not try to implement it.
  static const bool receivesTvButton = false;
}

/// The modes the viewer can be in with nothing drawn over the picture, in
/// the order the spec's table prints them.
enum CleanPictureMode {
  liveTv('Plain live TV'),
  calmBreak('During a CALM! break'),

  /// CALM!'s sound rule (the owner 2026-11-23): the picture with the sound is in
  /// a break no clip can cover (a small picture, side by side, the grid, no
  /// room), so its commercials' sound has faded and its card says so.
  quietBreak('Commercial sound faded'),
  twoPictures('Two pictures'),
  grid('Grid'),
  recordingOrFilm('Recording or film');

  const CleanPictureMode(this.heading);

  /// The column heading in `.spec/REMOTE-BUTTON-MAP.md`.
  final String heading;
}

/// The Siri Remote's buttons, in the order the spec's table prints them.
enum CleanPictureButton {
  back('Back'),
  up('Up'),
  select('Select'),
  holdSelect('Hold Select'),
  playPause('Play/Pause'),
  leftRight('Left, Right');

  const CleanPictureButton(this.heading);

  /// The row heading in `.spec/REMOTE-BUTTON-MAP.md`.
  final String heading;
}

/// One cell: what the press does, in the viewer's words, and the tests that
/// pin that behaviour.
class CleanPictureCell {
  const CleanPictureCell(this.does, {this.pinnedBy = const []});

  final String does;
  final List<String> pinnedBy;
}
