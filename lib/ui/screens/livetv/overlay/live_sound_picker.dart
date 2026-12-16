import 'package:flutter/material.dart';

import '../../../../playback/live_sound.dart';
import '../../../widgets/track_selector_dialog.dart';

/// The Sound list over the live picture (MIXED-LANGUAGE-AUDIO-2026-10-05
/// section 6): Automatic, Standard, Front speakers only, Center speaker only,
/// with the one-line help under it. Automatic says what it is doing when it
/// has changed the sound ("Automatic: front speakers"), so a wrong guess is
/// one row away from Standard.
List<TrackOption> liveSoundOptions(LiveSoundMode mode) => [
      for (final row in LiveSoundChoice.values)
        TrackOption(
          label: LiveSoundWords.row(row),
          subtitle: row == LiveSoundChoice.automatic
              ? LiveSoundWords.automaticDoing(mode)
              : null,
        ),
    ];

/// The help line under the list.
class LiveSoundHelp extends StatelessWidget {
  const LiveSoundHelp({super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 6),
        child: Text(
          LiveSoundWords.help,
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withValues(alpha: 0.6),
          ),
        ),
      );
}

/// Shows the list and returns the row picked, or null when the viewer backed
/// out. [selected] is the row marked (null marks none: a house choice the
/// list does not offer); [mode] is the instruction in force.
Future<LiveSoundChoice?> showLiveSoundPicker(
  BuildContext context, {
  required LiveSoundChoice? selected,
  required LiveSoundMode mode,
  bool useRootNavigator = false,
}) async {
  final index = await TrackSelectorDialog.show(
    context,
    title: LiveSoundWords.sound,
    options: liveSoundOptions(mode),
    selectedIndex: selected?.index,
    footer: const LiveSoundHelp(),
    useRootNavigator: useRootNavigator,
  );
  if (index == null || index < 0 || index >= LiveSoundChoice.values.length) {
    return null;
  }
  return LiveSoundChoice.values[index];
}
