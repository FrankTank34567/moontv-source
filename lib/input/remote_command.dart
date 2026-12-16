/// The remote command model: what a button MEANS, with no remote in it.
///
/// the owner, 2026-09-23: "i dont want the app to have harmony specific mapping, id
/// like the app to accept all commands that can be given to an apple tv, then
/// i can map those commands to any remote in the future". And: "theres skip
/// and fast forward buttons too".
///
/// tvOS gives a foreground app exactly four ways to receive a remote button
/// (`.spec/REMOTE-COMMANDS-DESIGN.md` section 2): a press type, a hardware
/// keyboard key, the Guide user activity, and a Now Playing command. Every
/// value below is something one of those four can carry. Which button on
/// which remote sends it is not this file's business, and nothing in the app
/// is allowed to know.
///
/// The layers, in order:
///
///  * [RemoteCommandMap] (`remote_command_map.dart`) turns a key event or a
///    native message into a [RemoteCommandEvent]. A pure table.
///  * [RemoteCommandDefaults] (`remote_command_defaults.dart`) holds every
///    choice that is a choice rather than a fact: which F-key means Guide,
///    what Stop does on live TV. Data, in one place.
///  * [RemoteCommandRouter] (`remote_command_router.dart`) hands an event to
///    the screen that owns the remote, then to the app-wide fallback, applies
///    the guards, drops a duplicate, and writes the `MTV-CMD` probe line.
///  * Each screen decides what a command does there, as a
///    [RemoteCommandHandler].
///
/// THE SIRI REMOTE IS NOT PART OF THIS. Arrows, Select, Menu/Back, Play/Pause
/// and the context-menu keys are never turned into commands, so everything
/// the Siri Remote does is exactly what it did before this layer existed.
library;

/// Everything a remote can ask of the app.
enum RemoteCommand {
  guide,
  info,
  recordings,
  exit,
  record,
  channelUp,
  channelDown,

  /// Nothing maps to these by default: a page key from a remote arrives as
  /// [channelUp]/[channelDown], which is Apple's own reading of it
  /// ("While your content plays, change the channel when your app receives
  /// pageUp or pageDown"). They exist so a future remote whose page keys
  /// should never change channel can be given them in the defaults.
  pageUp,
  pageDown,

  digit0,
  digit1,
  digit2,
  digit3,
  digit4,
  digit5,
  digit6,
  digit7,
  digit8,
  digit9,

  /// The sub-channel point in `N.1`. Keypad decimal only.
  channelSeparator,

  /// The "123" button (tvOS press type 32). Apple: "an app should provide UI
  /// to enter a specific channel number".
  enterChannelNumber,

  /// The "four colours" button (tvOS press type 33): ONE press type for all
  /// four, with no way to tell them apart.
  colours,
  colourRed,
  colourGreen,
  colourYellow,
  colourBlue,

  play,
  pause,
  playPause,
  stop,

  /// Fast forward and rewind: the scan, one rung per press.
  fastForward,
  rewind,

  /// The end of a held fast forward or rewind (a key coming up, or a Now
  /// Playing seek ending).
  scanEnd,

  skipForward,
  skipBackward,
  nextTrack,
  previousTrack,
  live,
  startOver,

  /// Put the picture in the corner (system Picture in Picture), or close the
  /// corner window when it is up. Apple TV only, and only where the source
  /// can do it; everywhere else it does nothing. No remote has a button that
  /// means this, so it arrives only through a key given it in
  /// [RemoteCommandDefaults.keyAssignments].
  pictureInPicture,

  /// Turn subtitles on, or off when they are on, in one press. No remote has
  /// a button that means this and no key carries it: it is a job a colour
  /// button can be given (`ColourButtonAction.subtitles`), and the router
  /// hands it on in place of that colour.
  subtitlesOnOff,

  /// Something arrived that nothing here names. Logged, never thrown.
  unknown;

  /// The digit this command types, or null.
  int? get digit => switch (this) {
        digit0 => 0,
        digit1 => 1,
        digit2 => 2,
        digit3 => 3,
        digit4 => 4,
        digit5 => 5,
        digit6 => 6,
        digit7 => 7,
        digit8 => 8,
        digit9 => 9,
        _ => null,
      };

  bool get isDigit => digit != null;

  static RemoteCommand forDigit(int n) => switch (n) {
        0 => digit0,
        1 => digit1,
        2 => digit2,
        3 => digit3,
        4 => digit4,
        5 => digit5,
        6 => digit6,
        7 => digit7,
        8 => digit8,
        9 => digit9,
        _ => throw ArgumentError.value(n, 'n', 'not a digit'),
      };

  bool get isColour =>
      this == colourRed ||
      this == colourGreen ||
      this == colourYellow ||
      this == colourBlue;
}

/// Which of tvOS's four doors a command came through.
enum RemoteCommandSource {
  /// A hardware keyboard key (`UIPress.key`), delivered by Flutter as a key.
  key,

  /// A press type Flutter has no recognizer for (the "123" and colour
  /// buttons), carried by `MoonTvFlutterViewController`.
  press,

  /// The Guide button's `TVUserActivityTypeBrowsingChannelGuide`.
  userActivity,

  /// `MPRemoteCommandCenter`: only while this app is the Now Playing app.
  nowPlaying,
}

enum RemoteCommandPhase {
  /// A key went down.
  down,

  /// The keyboard's own repeat of a held key.
  repeat,

  /// A key came up.
  up,

  /// A native press or command began.
  begin,

  /// A native press or command ended (or was cancelled).
  end;

  /// The edge a screen acts on: a key going down or a native command
  /// beginning.
  bool get isStart => this == down || this == begin;
}

/// One command, with where it came from, for the handler and the probe line.
class RemoteCommandEvent {
  const RemoteCommandEvent({
    required this.command,
    required this.source,
    required this.name,
    this.raw,
    this.hid,
    this.phase = RemoteCommandPhase.begin,
  });

  final RemoteCommand command;
  final RemoteCommandSource source;

  /// What the door called it: a key's table name, a Now Playing command's
  /// name, `press`, `guide`. Never typed text.
  final String name;

  /// The door's own number: a press type, a logical key id, a skip interval.
  final int? raw;

  /// The USB HID usage of a key, when there is one.
  final int? hid;

  final RemoteCommandPhase phase;

  bool get isStart => phase.isStart;
  bool get isRepeat => phase == RemoteCommandPhase.repeat;

  /// How far a Now Playing skip asked to go, or null to use the screen's own.
  ///
  /// `skipForwardCommand` and `skipBackwardCommand` carry an interval
  /// (`MPSkipIntervalCommandEvent.interval`), which the native side sends as
  /// [raw] in whole seconds (`AetherPlayerWrapper.swift`). The Siri Remote's
  /// skip, the phone's and Control Center's send the card's own preferred
  /// interval (10 s, `skipForwardMs`/`skipBackMs`); Siri asked for "skip
  /// forward 90 seconds" is expected to send 90. the owner, 2026-09-26: honour it.
  /// Until then both hosts ignored it and skipped their own ten seconds.
  ///
  /// Only for that door and those two commands: a key's [raw] is a logical
  /// key id, never a length. Zero or less is "no opinion" (what the native
  /// live screen used to send), and the screen's own skip applies.
  Duration? get skipInterval {
    if (source != RemoteCommandSource.nowPlaying) return null;
    if (command != RemoteCommand.skipForward &&
        command != RemoteCommand.skipBackward) {
      return null;
    }
    final seconds = raw;
    if (seconds == null || seconds <= 0) return null;
    return Duration(seconds: seconds);
  }

  /// The same event carrying a different command. The router uses it to turn
  /// a Now Playing `next` into the command the defaults say it means.
  RemoteCommandEvent withCommand(RemoteCommand next) => RemoteCommandEvent(
        command: next,
        source: source,
        name: name,
        raw: raw,
        hid: hid,
        phase: phase,
      );

  @override
  String toString() =>
      'RemoteCommandEvent(${command.name} ${source.name} $name ${phase.name})';
}

/// What a screen did with a command.
enum RemoteCommandResult {
  /// It did something.
  acted,

  /// It is this screen's command and it deliberately does nothing here. The
  /// press is still the screen's: a key caller carries on with its own
  /// existing handling of the key, exactly as before this layer existed.
  reserved,

  /// Not this screen's; offer it to the next one down, then the fallback.
  passed,

  /// A guard was up (screensaver, cold open, text entry, Calm, top menu).
  dropped,

  /// The same command arrived through a second door inside the dedup window.
  duplicate;

  /// True when a key caller should stop and report the key handled.
  bool get stopsKey => this == acted || this == duplicate;
}

/// Why a command was dropped rather than delivered.
enum RemoteCommandGuard {
  screensaver,
  coldOpen,
  textInput,

  /// A Calm clip is playing in place of the programme: nothing may reach the
  /// transport (`calm_break_overlay.dart`'s table is the rule).
  calm,

  /// The top menu owns the remote while it is down.
  topMenu,

  /// A full-screen emergency alert owns the remote until it is dismissed.
  emergencyAlert,
}

/// A screen that owns the remote while it is mounted.
///
/// Screens push themselves onto [RemoteCommandRouter] in `initState` and
/// remove themselves in `dispose`. A command goes to the top one first; one
/// that returns [RemoteCommandResult.passed] is offered to the next one down
/// and finally to the app-wide fallback.
mixin RemoteCommandHandler {
  /// For the probe line: `live`, `vod`, `guide`, `app`.
  String get remoteCommandScreen;

  /// A guard this screen has up right now, or null. Checked before
  /// [handleRemoteCommand].
  RemoteCommandGuard? get remoteCommandGuard => null;

  /// The one command a screen lets through its own guard, or false for all
  /// (the default). The live host's Calm over a live break lets Live
  /// through: it ends Calm and puts the programme back at live
  /// (CALM-OVER-LIVE-DESIGN-2026-11-21 section 5).
  bool remoteCommandPassesGuard(RemoteCommandEvent event) => false;

  RemoteCommandResult handleRemoteCommand(RemoteCommandEvent event);
}
