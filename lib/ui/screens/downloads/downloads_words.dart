import '../../../data/services/download_storage_rules.dart';
import '../../../data/services/tunnel_download_continuation.dart';

/// The Downloads screen's words (DOWNLOADS-2026-10-10 section 5), in the style
/// iOS uses for storage. English in code, like the other 2026-10 screens.
abstract final class DownloadsWords {
  static const String title = 'Downloads';
  static const String downloading = 'Downloading';
  static const String movies = 'Movies';
  static const String shows = 'TV Shows';
  static const String other = 'Other';
  static const String empty = 'No Downloads';
  static const String emptyDetail =
      'Films, episodes and recordings you download appear here and play '
      'without a connection.';
  static const String waiting = 'Waiting';
  static const String preparing = 'Preparing';
  static const String finishing = 'Finishing';
  static const String watched = 'Watched';
  static const String deleteDownload = 'Delete Download';
  static const String deleteWatched = 'Delete Watched';
  static const String deleteAll = 'Delete All Downloads';
  static const String settings = 'Download Settings';
  static const String cancel = 'Cancel';
  static const String retry = 'Retry';
  static const String dismiss = 'Dismiss';
  static const String delete = 'Delete';
  static const String moreActions = 'More';

  static const String couldNotDelete =
      "That couldn't be deleted. Try again in a moment.";
  static const String didNotFinish = "This download didn't finish. Try again.";
  static const String signInAgain =
      'This download needs you to sign in again.';
  static const String noLongerThere = 'This is no longer there to download.';
  static const String tookTooLong = 'This download took too long. Try again.';
  static const String interrupted = 'This download was interrupted. Try again.';

  /// What a failed download's row says. The service's own sentences (the
  /// storage limit, Wi-Fi only, waiting for the app) are shown as they are;
  /// anything in the words of the machinery (status codes, exception names,
  /// content types) becomes one plain sentence (Fable review 2026-11-29,
  /// D-L3).
  static String failure(String error) {
    final e = error.toLowerCase();
    if (e.contains('(401)') || e.contains('unauthorized')) return signInAgain;
    if (e.contains('(404)') || e.contains('file missing')) return noLongerThere;
    if (e.contains('timed out') || e.contains('timeout')) return tookTooLong;
    if (e.startsWith('interrupted')) return interrupted;
    final machinery = RegExp(
      r'exception|error|\(\d{3}\)|http|content-|errno|socket|null|'
      r'download failed|stack|instance of|subtype|[{}]|\d{3} ',
    );
    return machinery.hasMatch(e) ? didNotFinish : error;
  }
  static const String foregroundOnly =
      'Away from home, continues only while Moon TV is open.';

  /// iOS 26+ carries it on (a continued background task, the owner 2026-10-17).
  static const String continuesInBackground =
      'Away from home, continues in the background. iOS shows its progress '
      'and can stop it if the iPhone needs to save power.';

  /// iOS said no for now.
  static const String backgroundRefused =
      'iOS could not continue this in the background just now. It continues '
      'while Moon TV is open.';

  /// It ran in the background and was stopped there.
  static const String backgroundStopped =
      'Stopped in the background. It carries on when Moon TV is open again.';

  /// The note under a download that goes to the house from away from home.
  static String awayFromHome(BackgroundContinuation state) => switch (state) {
    BackgroundContinuation.running ||
    BackgroundContinuation.asking => continuesInBackground,
    BackgroundContinuation.refused => backgroundRefused,
    BackgroundContinuation.stopped => backgroundStopped,
    BackgroundContinuation.idle ||
    BackgroundContinuation.unsupported => foregroundOnly,
  };
  static const String limitTitle = 'Limit for Downloads';
  static const String removeWatchedTitle = 'Remove Watched Downloads';
  static const String removeWatchedDetail =
      'Downloads the profile that made them has finished are removed after '
      'this long.';

  static String deleteWatchedQuestion(int count) => count == 1
      ? 'Delete 1 watched download?'
      : 'Delete $count watched downloads?';

  static String deleteAllQuestion(int count) =>
      count == 1 ? 'Delete 1 download?' : 'Delete all $count downloads?';

  static String usedLine(int usedBytes, int? capBytes) => capBytes == null
      ? 'Downloads use ${formatStorageBytes(usedBytes)}'
      : 'Downloads use ${formatStorageBytes(usedBytes)} of '
            '${formatStorageBytes(capBytes)}';

  static String availableLine(DeviceStorage device) =>
      '${formatStorageBytes(device.availableBytes)} available on '
      '${device.deviceWord}. Moon TV always leaves '
      '${formatStorageBytes(freeSpaceFloorBytes(device.totalBytes))} free.';

  static String capChoice(int capGb, {int? deviceTotalBytes}) {
    if (capGb == kDownloadCapNone) return 'No Limit';
    if (capGb == kDownloadCapAutomatic) {
      if (deviceTotalBytes == null) return 'Automatic';
      return 'Automatic (${formatStorageBytes(automaticCapBytes(deviceTotalBytes))})';
    }
    return '$capGb GB';
  }

  static String removeWatchedChoice(int days) => switch (days) {
    <= 0 => 'Never',
    1 => 'After 1 Day',
    _ => 'After $days Days',
  };

  static String progressLine({
    required int bytesReceived,
    int? estimateBytes,
    int? etaSeconds,
  }) {
    final parts = <String>[
      if (estimateBytes != null && estimateBytes > 0)
        '${formatStorageBytes(bytesReceived)} of about '
            '${formatStorageBytes(estimateBytes)}'
      else if (bytesReceived > 0)
        formatStorageBytes(bytesReceived),
      if (etaSeconds != null && etaSeconds > 0) _timeLeft(etaSeconds),
    ];
    return parts.join(' · ');
  }

  static String _timeLeft(int seconds) {
    if (seconds >= 3600) {
      final h = seconds ~/ 3600;
      final m = (seconds % 3600) ~/ 60;
      return '$h hr $m min left';
    }
    if (seconds >= 60) return '${seconds ~/ 60} min left';
    return 'Less than a minute left';
  }
}
