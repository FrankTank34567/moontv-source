import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../preference/user_preferences.dart';
import 'remote_command.dart';
import 'remote_command_defaults.dart';

/// What the red, green, yellow and blue buttons do on this television.
///
/// the owner, 2026-09-24 (Q9, "What should Red, Green, Yellow and Blue do?"):
/// "Assignable". Each colour is given one [ColourButtonAction] in Settings >
/// Live TV > Remote buttons, kept on this Apple TV only (see
/// [UserPreferences.remoteRedButton] for why it is not synced).
///
/// A colour given a job is another button: [RemoteCommandRouter.dispatch]
/// swaps the colour's command for [commandFor] before any screen sees it, so
/// Red set to Guide is the Guide button on every screen, and the Remote
/// buttons page describes it with the same table. A colour set to Nothing
/// keeps its own command, which every screen reserves.
abstract final class RemoteColourButtons {
  /// The four, in the order a remote prints them.
  static const List<RemoteCommand> colours = <RemoteCommand>[
    RemoteCommand.colourRed,
    RemoteCommand.colourGreen,
    RemoteCommand.colourYellow,
    RemoteCommand.colourBlue,
  ];

  /// Where [colour]'s choice is kept, or null for a command that is not one
  /// of the four.
  static EnumPreference<ColourButtonAction>? preferenceFor(
    RemoteCommand colour,
  ) =>
      switch (colour) {
        RemoteCommand.colourRed => UserPreferences.remoteRedButton,
        RemoteCommand.colourGreen => UserPreferences.remoteGreenButton,
        RemoteCommand.colourYellow => UserPreferences.remoteYellowButton,
        RemoteCommand.colourBlue => UserPreferences.remoteBlueButton,
        _ => null,
      };

  /// What [colour] has been given. The stored choice when the app's
  /// preferences are up, otherwise where it starts
  /// ([RemoteCommandDefaults.colourButtons]).
  static ColourButtonAction actionFor(RemoteCommand colour) {
    final pref = preferenceFor(colour);
    if (pref == null) return ColourButtonAction.nothing;
    final getIt = GetIt.instance;
    if (getIt.isRegistered<UserPreferences>()) {
      return getIt<UserPreferences>().get(pref);
    }
    return pref.defaultValue;
  }

  /// The command [colour] stands for, or null when it has no job (or is not
  /// a colour).
  static RemoteCommand? commandFor(RemoteCommand colour) =>
      actionFor(colour).command;
}
