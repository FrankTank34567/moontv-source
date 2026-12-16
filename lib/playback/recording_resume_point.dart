import 'package:get_it/get_it.dart';

import '../data/services/log_service.dart';
import 'live_recording_source.dart';
import 'recording_resume_store.dart';

/// Where a recording starts when the viewer presses Play on its detail
/// screen (timeshift Stage 4, the design notes section 2.7).
///
/// Two places know where the viewer got to, and on a recording they
/// disagree:
///
///  * The server's `PlaybackPositionTicks`. Right for a film. Useless for a
///    recording still being written: the item has no `RunTimeTicks`, and
///    Jellyfin's `UpdatePlayState` treats a stop on an item with no runtime
///    as played to the end, so every stop leaves `Played = true` and the
///    position at 0. Measured 2026-09-24 on the Handy House S07E01
///    `.ts` after two sessions, one of them left at 14 minutes: PlayCount 2,
///    PlaybackPositionTicks 0, Played true. After the `.ts` to `.mkv` remux
///    the item id changes and the new item has no position either.
///  * [RecordingResumeStore], filed by the live host every 15 s and on the
///    way out, under the recording's FILE NAME, on the recording's own axis.
///
/// So for anything that looks like a recording the store is asked first,
/// and asked whether or not the detail screen thinks there is progress. The
/// server's figure is the fallback, and only when the caller is resuming;
/// Start over beats both.
class RecordingResumePoint {
  RecordingResumePoint._();

  /// A recording, finished or not, as far as the item itself can say
  /// without its `Path`: still typed `Recording`, or a video that came off
  /// a channel (`ChannelId`) or a timer (`TimerId`). A library film has
  /// neither.
  static bool looksLikeARecording(Map<String, dynamic> raw) {
    if (raw['Type']?.toString() == 'Recording') return true;
    if (raw['MediaType']?.toString() != 'Video') return false;
    final channel = raw['ChannelId']?.toString();
    final timer = raw['TimerId']?.toString();
    return (channel != null && channel.isNotEmpty) ||
        (timer != null && timer.isNotEmpty);
  }

  /// The place to start at, or null for the beginning.
  ///
  /// [resume] is what the detail screen concluded from the server's own
  /// figures (`watchStateOf(item).hasProgress`); [serverPosition] is that
  /// figure. [fetchWithPath] re-reads the item with `Fields=Path` when
  /// [rawData] carries no `Path` (a recordings-list row does not), and is
  /// only called when the store has anything filed at all.
  static Future<Duration?> resolve({
    required Map<String, dynamic> rawData,
    required Duration? serverPosition,
    required bool resume,
    bool startOver = false,
    bool quiet = false,
    RecordingResumeStore? store,
    Future<Map<String, dynamic>?> Function()? fetchWithPath,
  }) async {
    if (startOver) return null;
    // The server's figure counts only when the screen read progress off it;
    // the store below is consulted either way. Under the rule this replaces
    // (b6be8955d) the store was only opened when `resume` was already true,
    // which on a recording the server had reset to 0 was never.
    final server = resume ? serverPosition : null;
    if (!looksLikeARecording(rawData)) {
      return _finishedRecordingPlace(rawData, server, store, quiet);
    }
    try {
      final places = store ?? RecordingResumeStore();
      if (await places.isEmpty) return server;
      var key = LiveRecordingSource.resumeKeyFor(rawData);
      if (key == null && fetchWithPath != null) {
        key = LiveRecordingSource.resumeKeyFor(await fetchWithPath());
      }
      if (key == null) {
        if (!quiet) {
          _log('Recording resume lookup: item carries no file name, '
              'server=${_seconds(server)}');
        }
        return server;
      }
      final filed = await places.lookup(key);
      if (!quiet) {
        _log('Recording resume lookup: key="$key" filed=${_seconds(filed)} '
            'server=${_seconds(server)} start=${_seconds(filed ?? server)}');
      }
      return filed ?? server;
    } catch (_) {
      return server;
    }
  }

  /// The remuxed `.mkv` of a recording, opened before anyone has played it.
  ///
  /// TIMESHIFT-STAGE3-ACCEPTANCE step 7, the partway case (round 11): the
  /// server lists the finished file as an ordinary episode or film, typed
  /// `Episode` or `Movie` with no channel and no timer, exactly like a file
  /// out of the library (`isDvrRecording` in recordings_view_model.dart can
  /// only tell them apart by folder). [looksLikeARecording] says no, so the
  /// place the live host filed for the `.ts` was never asked for, and a
  /// viewer who stopped part way through a recording and came back after the
  /// remux started again at the beginning.
  ///
  /// So a place is used for an item that does not look like a recording only
  /// when it was filed for a file of the same name IN THE SAME FOLDER (the
  /// remux writes the `.mkv` beside the `.ts`), never for a library file that
  /// merely shares the name, and only while the server has nothing of its
  /// own for this item (no position, not played): once the finished file has
  /// been played, its own position is the one that counts. The item's own
  /// `Path` only; nothing is fetched for it.
  static Future<Duration?> _finishedRecordingPlace(
    Map<String, dynamic> rawData,
    Duration? server,
    RecordingResumeStore? store,
    bool quiet,
  ) async {
    if (rawData['MediaType']?.toString() != 'Video' &&
        rawData['Type']?.toString() != 'Episode' &&
        rawData['Type']?.toString() != 'Movie') {
      return server;
    }
    final userData = rawData['UserData'];
    if (userData is Map) {
      final ticks = (userData['PlaybackPositionTicks'] as num?)?.toInt() ?? 0;
      if (userData['Played'] == true || ticks > 0) return server;
    }
    final key = LiveRecordingSource.resumeKeyFor(rawData);
    final folder = LiveRecordingSource.resumeFolderFor(rawData);
    if (key == null || folder == null) return server;
    try {
      final places = store ?? RecordingResumeStore();
      if (await places.isEmpty) return server;
      if (await places.lookupFolder(key) != folder) return server;
      final filed = await places.lookup(key);
      if (filed == null) return server;
      if (!quiet) {
        _log('Recording resume lookup: key="$key" filed=${_seconds(filed)} '
            'server=${_seconds(server)} start=${_seconds(filed)} '
            '(the finished file, same folder)');
      }
      return filed;
    } catch (_) {
      return server;
    }
  }

  static String _seconds(Duration? d) => d == null ? 'none' : '${d.inSeconds}s';

  static void _log(String message) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().log(LogCategory.playback, message);
  }
}
