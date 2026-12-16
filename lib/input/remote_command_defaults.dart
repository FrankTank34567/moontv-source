import 'package:flutter/services.dart';

import 'remote_command.dart';

/// Every remote-command decision that is a CHOICE rather than a fact, in one
/// place, as data.
///
/// Facts live in `remote_command_map.dart`: a Guide key is the guide, a digit
/// key is that digit, a Fast Forward key is fast forward. What lives here is
/// what somebody decided, and could decide differently without touching any
/// logic: which F-key a keyboard-profile remote should send for Guide, what
/// Stop means on live television.
///
/// **Every item marked DEFAULT AWAITING THE OWNER was chosen by the design
/// (`.spec/REMOTE-COMMANDS-DESIGN.md` section 4.4) and has not been
/// confirmed.** They are written so that changing one is changing one value.
abstract final class RemoteCommandDefaults {
  // ---------------------------------------------------------------------
  // Keys that are a choice
  // ---------------------------------------------------------------------

  /// Keyboard keys that carry no meaning of their own, given one.
  ///
  /// A keyboard-profile remote (a universal remote set up as a keyboard, a
  /// "Windows Computer" device in a Harmony activity) can only send keyboard
  /// keys, and a keyboard has no Guide or Record key. F1 to F4 are the four
  /// colours in the order the Channels app documents, which is the only
  /// published practice for such remotes on Apple TV; F5 onward are this
  /// app's own. They are commands the Apple TV accepts, not a device profile.
  static final Map<LogicalKeyboardKey, RemoteCommand> keyAssignments =
      <LogicalKeyboardKey, RemoteCommand>{
    LogicalKeyboardKey.f1: RemoteCommand.colourBlue,
    LogicalKeyboardKey.f2: RemoteCommand.colourRed,
    LogicalKeyboardKey.f3: RemoteCommand.colourGreen,
    LogicalKeyboardKey.f4: RemoteCommand.colourYellow,
    LogicalKeyboardKey.f5: RemoteCommand.guide,
    LogicalKeyboardKey.f6: RemoteCommand.info,
    LogicalKeyboardKey.f7: RemoteCommand.recordings,
    LogicalKeyboardKey.f8: RemoteCommand.record,
    LogicalKeyboardKey.f9: RemoteCommand.exit,
    LogicalKeyboardKey.f10: RemoteCommand.live,
    LogicalKeyboardKey.f11: RemoteCommand.channelUp,
    LogicalKeyboardKey.f12: RemoteCommand.channelDown,
    // DEFAULT AWAITING THE OWNER. The design names Home and End as keys a remote
    // can carry but gives them no meaning; these are the television reading
    // of "beginning" and "end".
    LogicalKeyboardKey.home: RemoteCommand.startOver,
    LogicalKeyboardKey.end: RemoteCommand.live,
    // DEFAULT AWAITING THE OWNER. The DOM "TV" key, which only a synthesiser can
    // emit on Apple TV (the real TV button is the system's).
    LogicalKeyboardKey.tv: RemoteCommand.live,
    // DEFAULT AWAITING THE OWNER. F13, the first F-key the design left unmapped
    // (design 4.3), puts the picture in the corner: the Stage 0 trigger for
    // system Picture in Picture (.spec/TVOS-CAPABILITIES-AND-PIP-2026-09-24.md
    // 1.7). There is no on-screen control for it yet.
    LogicalKeyboardKey.f13: RemoteCommand.pictureInPicture,
  };

  // ---------------------------------------------------------------------
  // Decisions awaiting the owner
  // ---------------------------------------------------------------------

  /// DEFAULT AWAITING THE OWNER. Guide pressed while a recording or a film plays
  /// leaves the player for the guide (TiVo does the same). The alternative is
  /// to do nothing there.
  static const bool guideFromPlaybackLeavesPlayer = true;

  /// DEFAULT AWAITING THE OWNER. Channel up and down while a recording or a film
  /// plays do nothing. Apple's page/channel reading is for live television,
  /// and the obvious other meaning (next episode) is too costly for an
  /// accidental press.
  static const bool channelKeysInRecordingReserved = true;

  /// DEFAULT AWAITING THE OWNER. A digit pressed on the home screen, the recordings
  /// list or any other menu starts live television and dials that channel.
  /// The alternative is to do nothing there.
  static const bool digitsFromMenusStartLiveTv = true;

  /// What each colour button does until this television is told otherwise
  /// in Settings > Live TV > Remote buttons.
  ///
  /// the owner, 2026-09-24 (Q9, "What should Red, Green, Yellow and Blue do?"):
  /// "Assignable". Each colour is now a choice kept on this Apple TV
  /// (`UserPreferences.remoteRedButton` and its three siblings), and the
  /// values here are only where a television starts. Before the choice
  /// existed every colour did nothing anywhere (this map was empty); the
  /// starting jobs below are the design's own proposal for them
  /// (`.spec/REMOTE-COMMANDS-DESIGN.md` 4.4: red record, green live, yellow
  /// start over, blue subtitles), each an existing control. Blue turns
  /// subtitles on or off in one press rather than opening the list, because
  /// one press is the point of a colour button. Setting all four to
  /// [ColourButtonAction.nothing] here puts back the old behaviour.
  static const Map<RemoteCommand, ColourButtonAction> colourButtons =
      <RemoteCommand, ColourButtonAction>{
    RemoteCommand.colourRed: ColourButtonAction.record,
    RemoteCommand.colourGreen: ColourButtonAction.live,
    RemoteCommand.colourYellow: ColourButtonAction.startOver,
    RemoteCommand.colourBlue: ColourButtonAction.subtitles,
  };

  /// DEFAULT AWAITING THE OWNER. Stop on live television pauses the picture. The
  /// alternative, false here, is that Stop leaves live television.
  static const bool stopInLiveTvPauses = true;

  /// DEFAULT AWAITING THE OWNER. Next and previous track are skip forward and skip
  /// back, the same move as the arrows. False here restores the old meaning
  /// in a recording or film (the next or previous item in the queue); on live
  /// television they then do nothing, and they never change channel.
  static const bool trackButtonsSkip = true;

  /// DESIGN DEFAULT, not marked for the owner but a judgement all the same. Info on
  /// a menu screen does nothing. The design proposed "open the focused card",
  /// and the only general way to do that is to press whatever is focused,
  /// which on a Play button would start playback. Reserved until a real
  /// "details" action exists for the focused thing.
  static const bool infoInMenusActivatesFocused = false;

  // ---------------------------------------------------------------------
  // Timing
  // ---------------------------------------------------------------------

  /// The same command through two doors inside this window counts once. The
  /// engine and the app both register Now Playing targets, and which fires
  /// first on hardware is unmeasured (design 4.6 item 3).
  static const Duration dedupWindow = Duration(milliseconds: 200);

  /// A Now Playing fast forward or rewind that has begun and not ended after
  /// this long is a HELD button, and grabs the scan like a held arrow.
  static const Duration heldThreshold = Duration(milliseconds: 400);

  /// How long a typed channel number waits for the next digit before tuning.
  static const Duration channelEntryTimeout = Duration(milliseconds: 2500);

  /// How long "No channel 1234" stays up.
  static const Duration channelEntryMissLinger = Duration(seconds: 2);

  /// Digits in a channel number, not counting the sub-channel point. The
  /// lineup's highest numbers are four digits (the thousands band).
  static const int channelEntryMaxDigits = 4;

  /// How long a number typed on a menu screen waits for live television to
  /// open and take it.
  static const Duration pendingChannelNumberMaxAge = Duration(seconds: 15);
}

/// The jobs a colour button can be given, in the order the choice lists
/// them. Each but [nothing] and [subtitles] is exactly another button of the
/// remote: a colour set to [guide] is the Guide button, on every screen, so
/// it can never do something that button would not.
enum ColourButtonAction {
  nothing(null),
  guide(RemoteCommand.guide),
  recordings(RemoteCommand.recordings),
  live(RemoteCommand.live),
  skipBack(RemoteCommand.skipBackward),
  skipForward(RemoteCommand.skipForward),
  subtitles(RemoteCommand.subtitlesOnOff),
  record(RemoteCommand.record),
  startOver(RemoteCommand.startOver);

  const ColourButtonAction(this.command);

  /// The command a colour set to this sends instead of its own, or null for
  /// [nothing] (the colour's own command goes on, and every screen reserves
  /// it).
  final RemoteCommand? command;
}
