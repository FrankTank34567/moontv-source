import 'package:flutter/material.dart';

import '../../../../data/services/antenna_tuner_use.dart';
import '../../../sound/app_sounds.dart';
import '../../../widgets/live_tv/recording_action_words.dart';
import '../../../widgets/overlay_sheet.dart';
import '../widgets/live_tv_confirm_dialog.dart';

/// The words of the question a refused antenna tune asks, when every
/// antenna tuner is taken and the server can say by what.
///
/// the owner, 2026-09-26: "Yes do the stop a recording question but say what
/// recording". So the question names each recording and the channel it is
/// on, names a channel somebody is watching on another television without
/// offering to stop it, and says the one thing a person about to press Stop
/// most needs to hear: what has been recorded so far is kept.
///
/// WHICH RECORDING, WHEN THERE ARE SEVERAL: the viewer chooses. Each
/// recording gets its own answer, named, in the order they began; nothing is
/// chosen for them, because the one that matters least is a judgement only
/// the household can make.
// TODO(l10n)
abstract final class TunerConflictWords {
  /// Nothing on screen names a tuner (STANDING-RULES rule 13); the aerial
  /// is a real thing a viewer knows.
  static const String title = 'The antenna is busy';

  /// A recording whose programme this profile may not be told (its age
  /// limit) is "a recording" on its channel.
  static String recordingLine(TunerRecording r) => r.nameShown
      ? '${r.name} is recording on ${r.channelName}.'
      : 'Something is recording on ${r.channelName} right now.';

  static String viewerLine(TunerViewer v) =>
      'Someone is watching ${v.channelName} on another TV.';

  /// The body of the box: who has the tuners, then the question.
  static String message(AntennaTunerUse use, String wantedChannel) {
    final lines = <String>[
      for (final r in use.recordings) recordingLine(r),
      for (final v in use.viewers) viewerLine(v),
    ];
    final what = lines.join(' ');
    // Only the recordings this profile may stop are offered (a profile with
    // an age limit stops only what it made).
    final stoppable = use.recordings.where((r) => r.canStop).length;
    if (stoppable == 0) {
      return '$what $wantedChannel can play when one of them stops.';
    }
    return use.recordings.length == 1
        ? '$what Stop that recording and watch $wantedChannel? '
            'What has recorded so far is kept.'
        : '$what Stop one of these recordings and watch $wantedChannel? '
            'What has recorded so far is kept.';
  }

  /// The answer that changes nothing. Holds the focus.
  static String get keep => leaveItRecordingLabel;

  /// The answer that stops the one recording there is.
  static String get stopAndWatch => '$stopRecordingLabel and watch';

  /// With several recordings, one answer per recording, named.
  static String stopNamed(TunerRecording r) => r.nameShown
      ? 'Stop ${r.name} and watch'
      : 'Stop the recording on ${r.channelName} and watch';

  /// With only other televisions to name there is nothing to stop.
  static const String understood = 'OK';
}

/// Asks the question in the Live TV section's one question box and answers
/// the recording the viewer chose to stop, or null for "Keep recording",
/// Back, or a box with nothing to stop in it.
///
/// "Keep recording" comes first, holds the focus and makes the falling tone;
/// a stop answer makes the rising one (the `AppSounds` rule, as
/// `showLiveTvConfirmDialog` does).
Future<TunerRecording?> askToFreeATuner(
  BuildContext context, {
  required AntennaTunerUse use,
  required String channelName,
}) {
  // The answers: only recordings this profile may stop.
  final recordings = use.recordings.where((r) => r.canStop).toList();
  if (recordings.length == 1 &&
      use.recordings.length == 1 &&
      use.viewers.isEmpty) {
    // The common case, in the app's own two-answer question.
    final only = recordings.single;
    return showLiveTvConfirmDialog(
      context,
      title: TunerConflictWords.title,
      message: TunerConflictWords.message(use, channelName),
      keepLabel: TunerConflictWords.keep,
      confirmLabel: TunerConflictWords.stopAndWatch,
    ).then((stop) => stop == true ? only : null);
  }
  // The same box with the answers this case needs: one per recording, or
  // only "OK" when there is nothing here the viewer may stop.
  return showFocusRestoringDialog<TunerRecording>(
    context: context,
    builder: (dialogContext) {
      void keep() {
        AppSounds.back();
        Navigator.of(dialogContext).pop();
      }

      void stop(TunerRecording r) {
        AppSounds.chose();
        Navigator.of(dialogContext).pop(r);
      }

      return LiveTvConfirmDialog(
        title: TunerConflictWords.title,
        message: TunerConflictWords.message(use, channelName),
        actions: [
          LiveTvDialogAction(
            label: recordings.isEmpty
                ? TunerConflictWords.understood
                : TunerConflictWords.keep,
            onPressed: keep,
          ),
          if (recordings.length == 1 && use.recordings.length == 1)
            LiveTvDialogAction(
              label: TunerConflictWords.stopAndWatch,
              destructive: true,
              onPressed: () => stop(recordings.single),
            )
          else
            for (final r in recordings)
              LiveTvDialogAction(
                label: TunerConflictWords.stopNamed(r),
                destructive: true,
                onPressed: () => stop(r),
              ),
        ],
      );
    },
  );
}
