import 'package:server_core/server_core.dart';

import '../../util/platform_detection.dart';
import '../viewmodels/recordings_view_model.dart';
import 'recording_badge_service.dart';

/// The app's one [RecordingBadgeService]: the ledger of recordings already
/// seen in Recordings, which the Top Shelf's New Recordings row reads. Apple
/// TV only: [instance] stays null everywhere else.
///
/// It no longer puts anything on the icon (the owner 2026-11-19: "the icon badge
/// counts ALERTS ONLY"; the old recordings number and its switch were
/// removed). See recording_badge_service.dart.
abstract final class AppRecordingBadge {
  static RecordingBadgeService? instance;

  static void install() {
    if (!PlatformDetection.isAppleTV || instance != null) return;
    instance = RecordingBadgeService();
  }
}

/// Which server and user a ledger belongs to.
String recordingBadgeAccount(MediaServerClient client) =>
    '${client.baseUrl}|${client.userId ?? ''}';

/// The ids of [items] that have finished: not being recorded right now.
Set<String> finishedRecordingIds(Iterable<RecordingItem> items) => {
  for (final item in items)
    if (item.id.isNotEmpty && !item.isRecordingNow) item.id,
};
