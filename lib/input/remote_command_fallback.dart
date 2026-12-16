import '../ui/navigation/destinations.dart';
import 'channel_number_entry.dart';
import 'remote_command.dart';
import 'remote_command_defaults.dart';
import 'remote_play.dart';

/// What a remote command does on a screen that has no handler of its own:
/// home, the recordings list, a detail page, the settings.
///
/// Installed by `lib/app.dart` as [RemoteCommandRouter.fallback] on Apple TV.
/// Everything it needs from the app is passed in, so the rules are testable
/// without a router or a device.
///
/// The table is design 4.4's "REC / HOME / DETAIL" column:
///
///  * Guide opens the guide the way the menu does (live television underneath
///    it, so Back lands on the picture: `NavigationX.navigateToGuide`).
///  * Recordings opens the recordings list.
///  * Exit is Back.
///  * Channel up and down are left to the focused list, which already pages
///    on Page Up and Page Down (Flutter's default scroll shortcuts).
///  * A digit, or the "123" button, starts live television and dials
///    (DEFAULT AWAITING THE OWNER, [RemoteCommandDefaults.digitsFromMenusStartLiveTv]).
///  * Play and Play/Pause play what has focus, when it is something that
///    plays (the owner, 2026-09-24: "pressing play on anything should jump to
///    playing it"; `remote_play.dart`). A Play KEY on a playable card never
///    gets here, the card answers it on its way up; this is the command door
///    (Now Playing), and the same targets answer it. Nothing playable in
///    focus: nothing, as before.
///  * Everything else does nothing here.
///
/// On a player screen this does nothing at all. Each player host owns its
/// remote and answers every command it is offered; a key that got past one
/// is a key it chose to let go, and must not turn into a navigation.
class AppRemoteCommandFallback with RemoteCommandHandler {
  AppRemoteCommandFallback({
    required this.currentPath,
    required this.isPlayerRoute,
    required this.openGuide,
    required this.push,
    required this.back,
    bool Function()? playFocused,
  }) : playFocused = playFocused ?? RemotePlay.playFocused;

  final String Function() currentPath;
  final bool Function() isPlayerRoute;
  final void Function() openGuide;
  final void Function(String route) push;
  final void Function() back;

  /// Plays what has focus; false when it is nothing that plays. The app's is
  /// [RemotePlay.playFocused]; a test passes its own.
  final bool Function() playFocused;

  @override
  String get remoteCommandScreen => 'app';

  @override
  RemoteCommandResult handleRemoteCommand(RemoteCommandEvent event) {
    final command = event.command;
    // Digits typed while live television is still opening join the number
    // that opened it, on any screen, the player's loader included.
    if (command.isDigit && PendingChannelNumber.isPending) {
      if (event.isStart) PendingChannelNumber.append('${command.digit}');
      return RemoteCommandResult.acted;
    }
    if (isPlayerRoute()) return RemoteCommandResult.reserved;
    if (!event.isStart) return RemoteCommandResult.passed;

    switch (command) {
      case RemoteCommand.guide:
        if (currentPath() == Destinations.liveTvGuide) {
          return RemoteCommandResult.reserved;
        }
        openGuide();
        return RemoteCommandResult.acted;
      case RemoteCommand.recordings:
        if (currentPath() == Destinations.liveTvRecordings) {
          return RemoteCommandResult.reserved;
        }
        push(Destinations.liveTvRecordings);
        return RemoteCommandResult.acted;
      case RemoteCommand.exit:
        back();
        return RemoteCommandResult.acted;
      case RemoteCommand.channelUp:
      case RemoteCommand.channelDown:
      case RemoteCommand.pageUp:
      case RemoteCommand.pageDown:
        // Left to the focused list: Page Up and Page Down already scroll it.
        return RemoteCommandResult.passed;
      case RemoteCommand.enterChannelNumber:
        if (!RemoteCommandDefaults.digitsFromMenusStartLiveTv) {
          return RemoteCommandResult.reserved;
        }
        _startLiveTv('');
        return RemoteCommandResult.acted;
      case RemoteCommand.play:
      case RemoteCommand.playPause:
        return playFocused()
            ? RemoteCommandResult.acted
            : RemoteCommandResult.reserved;
      case RemoteCommand.info:
        // See [RemoteCommandDefaults.infoInMenusActivatesFocused]: the only
        // general "open the focused card" is pressing it, and on a Play
        // button that plays. Reserved until there is a real details action.
        return RemoteCommandResult.reserved;
      default:
        if (command.isDigit) {
          if (!RemoteCommandDefaults.digitsFromMenusStartLiveTv) {
            return RemoteCommandResult.reserved;
          }
          _startLiveTv('${command.digit}');
          return RemoteCommandResult.acted;
        }
        return RemoteCommandResult.reserved;
    }
  }

  /// Live television, with the number waiting for it. `/live-tv` resumes the
  /// channel this device last tuned, or opens the guide when there is none
  /// (`app_router.dart`); either screen takes the waiting number when it
  /// comes up.
  void _startLiveTv(String first) {
    PendingChannelNumber.start(first);
    push(Destinations.liveTv);
  }
}
