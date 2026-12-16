import 'package:flutter/services.dart';

import 'remote_colour_buttons.dart';
import 'remote_command.dart';
import 'remote_command_defaults.dart';
import 'remote_command_map.dart';

/// What the "Remote buttons" page in Settings > Live TV says, as data.
///
/// the owner, 2026-09-23: "id like the app to accept all commands that can be given
/// to an apple tv, then i can map those commands to any remote in the
/// future". The audit of 2026-09-24 (section 4) found the one missing piece
/// for that plan: nothing on the television says what each button does, so
/// the only way to learn that F5 is Guide was to read a Dart file.
///
/// **Built from the tables, so it cannot drift from them.**
///
///  * Which buttons are listed: every [RemoteButton] one of whose commands a
///    door can deliver ([deliverable]), which is worked out from
///    [RemoteCommandMap.commandForKey] and [RemoteCommandMap.fromNative].
///  * Which keyboard key carries each one: [keyboardKeysFor], which asks the
///    same [RemoteCommandMap.commandForKey] every screen asks. That is the
///    one lookup a remap would change (`remote_command_map.dart`,
///    `commandForKey`, which reads [RemoteCommandDefaults.keyAssignments]
///    first). A later remap that overlays a saved map there changes this
///    page with it, and nothing here needs to know.
///  * What it does on each kind of screen: [effectOn], an exhaustive switch
///    over [RemoteCommand], so a new command does not compile until someone
///    says what it does everywhere; it reads the same
///    [RemoteCommandDefaults] choices the screens read.
///
/// [effectOn] is written from the four handlers, which are imperative and
/// cannot be read back mechanically: the live host's
/// `handleRemoteCommand` (`appletv_livetv_overlay_host_screen.dart`), the
/// guide's (`live_tv_guide_screen.dart`, which watches the highlighted
/// programme on Play and passes pause, stop and Recordings to the live host
/// underneath), the film and recording host's
/// (`appletv_player_host_screen.dart`), and [AppRemoteCommandFallback]
/// (`remote_command_fallback.dart`) for home and every other menu, where Play
/// plays what is highlighted (`remote_play.dart`). When one
/// of those changes what a command does, this is the table to change with
/// it; `test/input/remote_button_guide_test.dart` pins the rows that follow a
/// default.
///
/// No words live here. The page turns each value into a sentence in the
/// viewer's language.
abstract final class RemoteButtonGuide {
  /// The kinds of screen the page describes, in the order it lists them.
  static const List<RemoteScreenKind> screens = <RemoteScreenKind>[
    RemoteScreenKind.liveTv,
    RemoteScreenKind.guide,
    RemoteScreenKind.playback,
    RemoteScreenKind.home,
    RemoteScreenKind.menus,
  ];

  /// Keyboard keys a remote set up as a keyboard can send, which the page
  /// names on a button's small second line. The number keys are named once,
  /// on the Numbers row, rather than here.
  ///
  /// Every key given a meaning in [RemoteCommandDefaults.keyAssignments] is
  /// included (so an assignment added there appears here), then the function
  /// keys and the keyboard keys whose meaning is a fact of the table.
  static List<LogicalKeyboardKey> get keyboardKeys => <LogicalKeyboardKey>{
        ...RemoteCommandMap.functionKeys,
        ...RemoteCommandDefaults.keyAssignments.keys,
        LogicalKeyboardKey.pageUp,
        LogicalKeyboardKey.pageDown,
        LogicalKeyboardKey.numpadDecimal,
      }.where((k) => keyCapName(k) != null).toList();

  /// What a key's cap says, or null for a key a keyboard does not have (the
  /// DOM `tv` key, which only a synthesiser can send). Printed as it is on
  /// the key, in any language.
  static String? keyCapName(LogicalKeyboardKey key) {
    final f = RemoteCommandMap.functionKeys.indexOf(key);
    if (f >= 0) return 'F${f + 1}';
    if (key == LogicalKeyboardKey.pageUp) return 'Page Up';
    if (key == LogicalKeyboardKey.pageDown) return 'Page Down';
    if (key == LogicalKeyboardKey.home) return 'Home';
    if (key == LogicalKeyboardKey.end) return 'End';
    // The number pad's point only: the main keyboard's full stop is not in
    // the table, so a remote has to send this one.
    if (key == LogicalKeyboardKey.numpadDecimal) return 'Keypad .';
    return null;
  }

  /// The keyboard keys that mean [button], through the same lookup every
  /// screen uses. The number keys are one entry, '0-9'.
  static List<String> keyboardKeysFor(RemoteButton button) {
    final names = <String>[
      for (final key in keyboardKeys)
        if (button.commands.contains(RemoteCommandMap.commandForKey(key)))
          keyCapName(key)!,
    ];
    if (button == RemoteButton.numbers &&
        RemoteCommandMap.commandForKey(LogicalKeyboardKey.digit0) ==
            RemoteCommand.digit0) {
      names.insert(0, '0-9');
    }
    return names;
  }

  /// How many keys [names] stands for, for the singular or plural wording:
  /// '0-9' is ten.
  static int keyCount(List<String> names) =>
      names.fold(0, (n, name) => n + (name == '0-9' ? 10 : 1));

  /// Native messages the app is known to be sent (the shapes
  /// `remote_command_protocol_drift_test.dart` pins against the Swift).
  static const List<Map<String, Object>> _nativeDoors = <Map<String, Object>>[
    {'source': 'press', 'name': 'press', 'raw': 32},
    {'source': 'press', 'name': 'press', 'raw': 33},
    {'source': 'userActivity', 'name': 'guide'},
    {'source': 'nowPlaying', 'name': 'play'},
    {'source': 'nowPlaying', 'name': 'pause'},
    {'source': 'nowPlaying', 'name': 'togglePlayPause'},
    {'source': 'nowPlaying', 'name': 'stop'},
    {'source': 'nowPlaying', 'name': 'seekForward', 'phase': 'begin'},
    {'source': 'nowPlaying', 'name': 'seekBackward', 'phase': 'begin'},
    {'source': 'nowPlaying', 'name': 'skipForward'},
    {'source': 'nowPlaying', 'name': 'skipBackward'},
    {'source': 'nowPlaying', 'name': 'nextTrack'},
    {'source': 'nowPlaying', 'name': 'previousTrack'},
  ];

  /// Every command some door can deliver today: a key in the table (facts or
  /// assignments), or a native message.
  static Set<RemoteCommand> deliverable() {
    final out = <RemoteCommand>{};
    for (final key in <LogicalKeyboardKey>{
      ...RemoteCommandMap.tableKeys,
      ...RemoteCommandDefaults.keyAssignments.keys,
    }) {
      final command = RemoteCommandMap.commandForKey(key);
      if (command != null) out.add(command);
    }
    for (final payload in _nativeDoors) {
      out.add(RemoteCommandMap.fromNative(payload).command);
    }
    out
      ..remove(RemoteCommand.unknown)
      ..remove(RemoteCommand.scanEnd);
    return out;
  }

  /// The buttons the page lists, in its order: those with at least one
  /// command a door can deliver.
  static List<RemoteButton> listed() {
    final can = deliverable();
    return [
      for (final button in RemoteButton.values)
        if (button.commands.any(can.contains)) button,
    ];
  }

  /// What [button] does on [screen]. For the Numbers row, what a digit does.
  static RemoteButtonEffect effectOf(
    RemoteButton button,
    RemoteScreenKind screen,
  ) =>
      effectOn(button.commands.first, screen);

  /// What [command] does on [screen], from the handlers named in the class
  /// note. [RemoteButtonEffect.nothing] is a command the screen reserves or
  /// does not answer.
  static RemoteButtonEffect effectOn(
    RemoteCommand command,
    RemoteScreenKind screen,
  ) {
    const nothing = RemoteButtonEffect.nothing;
    final live = screen == RemoteScreenKind.liveTv;
    final guide = screen == RemoteScreenKind.guide;
    final playback = screen == RemoteScreenKind.playback;
    // Home and every other menu are the same handler (the fallback).
    final menu =
        screen == RemoteScreenKind.home || screen == RemoteScreenKind.menus;
    final digitsStartLiveTv = RemoteCommandDefaults.digitsFromMenusStartLiveTv;

    RemoteButtonEffect channel({required bool up}) {
      if (live) {
        return up
            ? RemoteButtonEffect.nextChannel
            : RemoteButtonEffect.previousChannel;
      }
      if (guide) {
        return up
            ? RemoteButtonEffect.pageUpGuide
            : RemoteButtonEffect.pageDownGuide;
      }
      // A recording or film: reserved (channelKeysInRecordingReserved).
      if (playback) return nothing;
      // Menus leave it to the focused list's own Page Up and Page Down.
      return up ? RemoteButtonEffect.pageUpList : RemoteButtonEffect.pageDownList;
    }

    RemoteButtonEffect digit() {
      if (live) return RemoteButtonEffect.typeChannel;
      if (guide) return RemoteButtonEffect.jumpToChannel;
      if (menu && digitsStartLiveTv) {
        return RemoteButtonEffect.startLiveTvOnChannel;
      }
      return nothing;
    }

    // Pause and Stop in the guide are passed to the live host under it,
    // which answers them while covered. Play in the guide watches the
    // highlighted programme (the owner, 2026-09-24).
    final picture = live || guide || playback;

    RemoteButtonEffect track({required bool next}) {
      if (live) {
        if (!RemoteCommandDefaults.trackButtonsSkip) return nothing;
        return next ? RemoteButtonEffect.skipForward : RemoteButtonEffect.skipBack;
      }
      if (playback) {
        if (RemoteCommandDefaults.trackButtonsSkip) {
          return next
              ? RemoteButtonEffect.skipForward
              : RemoteButtonEffect.skipBack;
        }
        return next
            ? RemoteButtonEffect.nextEpisode
            : RemoteButtonEffect.previousEpisode;
      }
      return nothing;
    }

    RemoteButtonEffect colour(RemoteCommand c) {
      // A colour given a job is that job's button on every screen (the
      // router swaps it, `remote_colour_buttons.dart`); one set to Nothing
      // is reserved everywhere.
      final given = RemoteColourButtons.commandFor(c);
      return given == null ? nothing : effectOn(given, screen);
    }

    return switch (command) {
      RemoteCommand.guide => live || menu
          ? RemoteButtonEffect.openGuide
          : guide
              ? RemoteButtonEffect.closeGuide
              : RemoteCommandDefaults.guideFromPlaybackLeavesPlayer
                  ? RemoteButtonEffect.leaveForGuide
                  : nothing,
      RemoteCommand.info => live || playback
          ? RemoteButtonEffect.showDetails
          : guide
              ? RemoteButtonEffect.programChoices
              // Reserved on menus (infoInMenusActivatesFocused).
              : nothing,
      RemoteCommand.recordings => RemoteButtonEffect.openRecordings,
      RemoteCommand.record => live
          ? RemoteButtonEffect.recordChoices
          : guide
              ? RemoteButtonEffect.programChoices
              : nothing,
      RemoteCommand.exit => live
          ? RemoteButtonEffect.clearScreen
          : guide
              ? RemoteButtonEffect.closeGuide
              : playback
                  ? RemoteButtonEffect.clearScreenOrStop
                  : RemoteButtonEffect.goBack,
      RemoteCommand.channelUp || RemoteCommand.pageUp => channel(up: true),
      RemoteCommand.channelDown || RemoteCommand.pageDown => channel(up: false),
      RemoteCommand.digit0 ||
      RemoteCommand.digit1 ||
      RemoteCommand.digit2 ||
      RemoteCommand.digit3 ||
      RemoteCommand.digit4 ||
      RemoteCommand.digit5 ||
      RemoteCommand.digit6 ||
      RemoteCommand.digit7 ||
      RemoteCommand.digit8 ||
      RemoteCommand.digit9 =>
        digit(),
      RemoteCommand.channelSeparator =>
        live || guide ? RemoteButtonEffect.channelPoint : nothing,
      RemoteCommand.enterChannelNumber => live
          ? RemoteButtonEffect.channelNumberBox
          : guide
              ? RemoteButtonEffect.channelNumberPad
              : menu && digitsStartLiveTv
                  ? RemoteButtonEffect.startLiveTvWithNumberBox
                  : nothing,
      // One press type for all four, with no way to tell them apart.
      RemoteCommand.colours => nothing,
      RemoteCommand.colourRed ||
      RemoteCommand.colourGreen ||
      RemoteCommand.colourYellow ||
      RemoteCommand.colourBlue =>
        colour(command),
      // the owner, 2026-09-24: "pressing play on anything should jump to playing
      // it". On home and the menus Play plays what is highlighted; it was
      // nothing there.
      RemoteCommand.play => menu
          ? RemoteButtonEffect.playHighlighted
          : guide
              ? RemoteButtonEffect.watchProgramOrNow
              : picture
                  ? RemoteButtonEffect.play
                  : nothing,
      RemoteCommand.pause => picture ? RemoteButtonEffect.pause : nothing,
      RemoteCommand.playPause => menu
          ? RemoteButtonEffect.playHighlighted
          : picture
              ? RemoteButtonEffect.playOrPause
              : nothing,
      RemoteCommand.stop => live || guide
          ? (RemoteCommandDefaults.stopInLiveTvPauses
              ? RemoteButtonEffect.pause
              : RemoteButtonEffect.leaveLiveTv)
          : playback
              ? RemoteButtonEffect.stopAndLeave
              : nothing,
      RemoteCommand.fastForward =>
        live || playback ? RemoteButtonEffect.fastForward : nothing,
      RemoteCommand.rewind =>
        live || playback ? RemoteButtonEffect.rewind : nothing,
      // The end of a held fast forward or rewind; not a button.
      RemoteCommand.scanEnd => nothing,
      RemoteCommand.skipForward =>
        live || playback ? RemoteButtonEffect.skipForward : nothing,
      RemoteCommand.skipBackward =>
        live || playback ? RemoteButtonEffect.skipBack : nothing,
      RemoteCommand.nextTrack => track(next: true),
      RemoteCommand.previousTrack => track(next: false),
      RemoteCommand.live => live ? RemoteButtonEffect.backToLive : nothing,
      RemoteCommand.startOver => live
          ? RemoteButtonEffect.startOverLive
          : playback
              ? RemoteButtonEffect.backToBeginning
              : nothing,
      RemoteCommand.pictureInPicture =>
        live || playback ? RemoteButtonEffect.pictureInCorner : nothing,
      // Only ever a colour's job. Nothing in the guide: it is passed to the
      // live host underneath, which while covered answers only Recordings
      // and the transport, so the subtitles nobody can see are left alone.
      RemoteCommand.subtitlesOnOff =>
        live || playback ? RemoteButtonEffect.subtitlesOnOff : nothing,
      RemoteCommand.unknown => nothing,
    };
  }
}

/// A kind of screen, as the page names them.
enum RemoteScreenKind { liveTv, guide, playback, home, menus }

/// A button as a remote labels it, and the commands it sends.
///
/// Every [RemoteCommand] but [RemoteCommand.unknown],
/// [RemoteCommand.scanEnd] (the release of fast forward or rewind, not a
/// button) and [RemoteCommand.subtitlesOnOff] (a job a colour button can be
/// given, not a button) belongs to exactly one of these;
/// `test/input/remote_button_guide_test.dart` fails when a command is added
/// without one. The order is the page's.
enum RemoteButton {
  guide([RemoteCommand.guide]),
  info([RemoteCommand.info]),
  recordings([RemoteCommand.recordings]),
  record([RemoteCommand.record]),
  exit([RemoteCommand.exit]),
  channelUp([RemoteCommand.channelUp]),
  channelDown([RemoteCommand.channelDown]),
  pageUp([RemoteCommand.pageUp]),
  pageDown([RemoteCommand.pageDown]),
  numbers([
    RemoteCommand.digit0,
    RemoteCommand.digit1,
    RemoteCommand.digit2,
    RemoteCommand.digit3,
    RemoteCommand.digit4,
    RemoteCommand.digit5,
    RemoteCommand.digit6,
    RemoteCommand.digit7,
    RemoteCommand.digit8,
    RemoteCommand.digit9,
  ]),
  dot([RemoteCommand.channelSeparator]),
  oneTwoThree([RemoteCommand.enterChannelNumber]),
  play([RemoteCommand.play]),
  pause([RemoteCommand.pause]),
  playPause([RemoteCommand.playPause]),
  stop([RemoteCommand.stop]),
  fastForward([RemoteCommand.fastForward]),
  rewind([RemoteCommand.rewind]),
  skipForward([RemoteCommand.skipForward]),
  skipBack([RemoteCommand.skipBackward]),
  next([RemoteCommand.nextTrack]),
  previous([RemoteCommand.previousTrack]),
  live([RemoteCommand.live]),
  startOver([RemoteCommand.startOver]),
  pictureInPicture([RemoteCommand.pictureInPicture]),
  colours([RemoteCommand.colours]),
  red([RemoteCommand.colourRed]),
  green([RemoteCommand.colourGreen]),
  yellow([RemoteCommand.colourYellow]),
  blue([RemoteCommand.colourBlue]);

  const RemoteButton(this.commands);

  final List<RemoteCommand> commands;
}

/// What a button does on one kind of screen. Each is one sentence on the
/// page.
enum RemoteButtonEffect {
  nothing,
  openGuide,
  closeGuide,
  leaveForGuide,
  showDetails,
  programChoices,
  openRecordings,
  recordChoices,
  clearScreen,
  clearScreenOrStop,
  goBack,
  nextChannel,
  previousChannel,
  pageUpGuide,
  pageDownGuide,
  pageUpList,
  pageDownList,
  typeChannel,
  jumpToChannel,
  startLiveTvOnChannel,
  channelPoint,
  channelNumberBox,
  channelNumberPad,
  startLiveTvWithNumberBox,
  play,
  pause,
  playOrPause,

  /// Plays the highlighted thing, as Select and then Play would.
  playHighlighted,

  /// In the guide: watches the highlighted programme if it is on now,
  /// otherwise brings the guide back to now.
  watchProgramOrNow,
  stopAndLeave,
  leaveLiveTv,
  fastForward,
  rewind,
  skipForward,
  skipBack,
  nextEpisode,
  previousEpisode,
  backToLive,
  startOverLive,
  backToBeginning,
  pictureInCorner,
  subtitlesOnOff,
}
