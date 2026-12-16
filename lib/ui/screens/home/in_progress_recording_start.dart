import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/log_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../playback/appletv_backend.dart';
import '../../../playback/in_progress_recording.dart';
import '../../../playback/in_progress_recording_open.dart';
import '../../../playback/live_recording_join.dart';
import '../../../playback/live_recording_source.dart';
import '../../../playback/recording_resume_point.dart';
import '../../sound/app_sounds.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/platform_detection.dart';
import '../../../util/playback_time_label.dart';
import '../../navigation/destinations.dart';
import '../../widgets/item_status_dot.dart';
import '../../widgets/overlay_sheet.dart';
import '../livetv/widgets/live_tv_confirm_dialog.dart';
import '../playback/appletv_livetv_overlay_host_screen.dart';

/// A card on Home for something that is being recorded right now: Select
/// (or Play) asks how to watch it, then opens the recording in the live
/// host, rewindable to its first frame whichever answer was given.
///
/// the owner, 2026-09-27 22:30 local time: "up next / continue watching for things that
/// are recording should show a visible red circle on the card, then offer to
/// start from beginning or join live. start from beginning as default". On
/// the saved place: "Adding resume works, I like that". The red circle is
/// the app's one recording-now glyph (`ItemStatusDot`, `ItemStatus
/// .recordingNow`) on a poster card, and the dot a Start Watching card
/// already draws; this file is the question and what happens after it.
///
/// The words, in the order shown ([InProgressRecordingOpen.choices]), the
/// first holding focus ([InProgressRecordingOpen.defaultChoiceFor]): with a
/// saved place, Resume from <time>, Start from the beginning, Join live;
/// without one, Start from the beginning, Join live. the owner, 2026-09-27:
/// "Resume should be the default if you've already started watching a
/// recording."
abstract final class RecordingStartWords {
  // TODO(l10n): move to app_en.arb with the rest of Home's row words.
  static const String beginning = 'Start from the beginning';
  static const String live = 'Join live';
  static String resumeFrom(Duration at) =>
      'Resume from ${formatPlaybackDuration(at)}';

  static String title(String name) =>
      name.trim().isEmpty ? 'Recording now' : '${name.trim()} is recording now';

  /// Says the one thing a viewer who picks "Join live" needs to know: the
  /// beginning is not lost.
  static const String message = 'You can go back to the beginning at any time.';

  static String labelFor(RecordingStartChoice choice, {Duration? resumeAt}) {
    switch (choice) {
      case RecordingStartChoice.beginning:
        return beginning;
      case RecordingStartChoice.resume:
        return resumeFrom(resumeAt ?? Duration.zero);
      case RecordingStartChoice.live:
        return live;
    }
  }
}

/// True when a Home card for [item] asks how to watch it: Apple TV with the
/// live host in use, and [item] being recorded now. Anything else keeps the
/// card's own Select.
bool offersRecordingStartChoice(AggregatedItem item) {
  if (!PlatformDetection.isAppleTV) return false;
  if (!AppleTvLiveTvOverlayHostScreen.isPreferred) return false;
  if (!GetIt.instance.isRegistered<AppleTvBackend>()) return false;
  return InProgressRecording.isRecordingNow(item.rawData);
}

/// The status glyph a Home card draws for [item]: recording now while it is
/// being recorded and its booked end has not passed, else nothing. The booked
/// end guards a row read before the recording stopped, so a finished
/// recording does not keep a red glyph on the screen until Home reloads (a
/// static glyph is fine on the panel, one that outlives its meaning is not).
ItemStatus? homeCardStatusFor(AggregatedItem item, {DateTime? now}) {
  final raw = item.rawData;
  final at = now ?? DateTime.now();
  if (!InProgressRecording.isRecordingNow(raw, now: at)) return null;
  final end = DateTime.tryParse(raw['EndDate']?.toString() ?? '');
  if (end != null && !at.toUtc().isBefore(end.toUtc())) return null;
  return ItemStatus.recordingNow;
}

/// Asks how to watch the recording called [name]. [resumeAt] adds "Resume
/// from <time>". Null is Back (nothing is opened). The first answer holds
/// focus and is [InProgressRecordingOpen.defaultChoiceFor]: Resume when
/// [resumeAt] is given, else Start from the beginning.
Future<RecordingStartChoice?> askHowToWatchRecording(
  BuildContext context, {
  required String name,
  Duration? resumeAt,
}) {
  final choices = InProgressRecordingOpen.choices(hasResume: resumeAt != null);
  return showFocusRestoringDialog<RecordingStartChoice>(
    context: context,
    builder: (dialogContext) => LiveTvConfirmDialog(
      title: RecordingStartWords.title(name),
      message: RecordingStartWords.message,
      actions: [
        for (final choice in choices)
          LiveTvDialogAction(
            label: RecordingStartWords.labelFor(choice, resumeAt: resumeAt),
            onPressed: () {
              AppSounds.chose();
              Navigator.of(dialogContext).pop(choice);
            },
          ),
      ],
    ),
  );
}

/// How long Home waits for the saved place before asking without it. The
/// store is on the TV; only a row that carries no file name costs a request.
const Duration kRecordingPlaceLookupBudget = Duration(seconds: 2);

/// How long Home waits for the TV to say how much room the ring has.
const Duration kRecordingBudgetLookup = Duration(seconds: 2);

/// Select (or Play) on a Home card for a recording that is still being
/// made: ask, then open it in the live host at the place chosen. When the
/// recording's file cannot be used this way the item page opens instead,
/// without starting anything, so its own Play (which knows the other route)
/// is one press away.
///
/// [filedPlace], [byteBudget] and [client] are seams for tests; the
/// defaults read the resume store, the native side and the item's server.
Future<void> openInProgressRecordingFromHome(
  BuildContext context,
  AggregatedItem item, {
  Future<Duration?> Function()? filedPlace,
  Future<int?> Function()? byteBudget,
  MediaServerClient? client,
}) async {
  final server = client ?? _clientFor(item);
  Duration? filed;
  try {
    filed = await (filedPlace ?? () => _filedPlace(server, item))().timeout(
      kRecordingPlaceLookupBudget,
    );
  } catch (_) {
    filed = null;
  }
  if (!context.mounted) return;
  final resumeAt = InProgressRecordingOpen.resumeOffer(
    filed: filed,
    recorded: InProgressRecording.recordedSoFar(item.rawData),
  );
  final choice = await askHowToWatchRecording(
    context,
    name: item.name,
    resumeAt: resumeAt,
  );
  if (choice == null || !context.mounted) return;
  final key = LiveRecordingSource.resumeKeyFor(item.rawData);
  _log(
    'Recording start chosen from Home: key="${key ?? '-'}" '
    'choice=${choice.name} resumeOffered='
    '${resumeAt == null ? 'none' : '${resumeAt.inSeconds}s'}',
  );

  ({LiveRecordingSource? source, String why}) result;
  try {
    final budget =
        await (byteBudget ??
                () => GetIt.instance<AppleTvBackend>()
                    .recordingSourceBudgetBytes())()
            .timeout(kRecordingBudgetLookup);
    result = await InProgressRecordingOpen.resolve(
      client: server,
      item: item,
      byteBudgetBytes: budget,
      resumeFrom: InProgressRecordingOpen.resumeFromFor(
        choice,
        rawData: item.rawData,
        resumeAt: resumeAt,
      ),
    ).timeout(LiveRecordingJoin.resolveBudget);
  } catch (e) {
    result = (source: null, why: 'no answer (${e.runtimeType})');
  }
  if (!context.mounted) return;
  final source = result.source;
  if (source == null) {
    mtvProbe('MTV-REC home open fell back to the item page: ${result.why}');
    context.push(
      Destinations.item(
        item.id,
        serverId: item.serverId.isEmpty ? null : item.serverId,
      ),
    );
    return;
  }
  mtvProbe(
    'MTV-REC home open item=${item.id} choice=${choice.name}: '
    '${result.why}',
  );
  await context.push(
    Destinations.liveTvPlayer,
    extra: <String, dynamic>{
      'recording': source,
      'atLive': choice == RecordingStartChoice.live,
    },
  );
}

MediaServerClient _clientFor(AggregatedItem item) {
  final fallback = GetIt.instance<MediaServerClient>();
  if (item.serverId.isEmpty ||
      !GetIt.instance.isRegistered<MediaServerClientFactory>()) {
    return fallback;
  }
  return GetIt.instance<MediaServerClientFactory>().getClientIfExists(
        item.serverId,
      ) ??
      fallback;
}

Future<Duration?> _filedPlace(MediaServerClient client, AggregatedItem item) =>
    RecordingResumePoint.resolve(
      rawData: item.rawData,
      serverPosition: null,
      resume: false,
      quiet: true,
      fetchWithPath: () => client.itemsApi
          .getItem(item.id, fields: 'Path')
          .timeout(const Duration(seconds: 4)),
    );

void _log(String message) {
  if (!GetIt.instance.isRegistered<LogService>()) return;
  GetIt.instance<LogService>().log(LogCategory.playback, message);
}
