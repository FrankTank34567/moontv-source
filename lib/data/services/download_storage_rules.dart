/// Storage care for downloads (DOWNLOADS-2026-10-10 section 6, the owner: "automatically
/// ensuring that the app doesn't take up all the space on the phone").
///
/// Pure rules, so the numbers that keep a phone usable are pinned by tests and
/// not spread through the download service. Bytes are decimal here because
/// iOS shows storage in decimal units (Settings > General > iPhone Storage):
/// 1 GB is 1,000,000,000 bytes.
library;

import '../../util/platform_detection.dart';

const int kGigabyte = 1000 * 1000 * 1000;

/// The device's storage as the system reports it. [availableBytes] is iOS's
/// `volumeAvailableCapacityForImportantUsage`, the figure Apple asks an app to
/// check before a download the person asked for.
class DeviceStorage {
  const DeviceStorage({
    required this.totalBytes,
    required this.availableBytes,
    this.deviceWord = 'iPhone',
  });

  final int totalBytes;
  final int availableBytes;

  /// What the device calls itself in iOS's own words ("iPhone", "iPad").
  final String deviceWord;
}

/// What the household set for this device.
class DownloadStorageSettings {
  const DownloadStorageSettings({
    this.capGb = kDownloadCapAutomatic,
    this.legacyLimitMb = 0,
  });

  /// [kDownloadCapAutomatic], [kDownloadCapNone], or a limit in GB.
  final int capGb;

  /// The older synced limit in MB (Settings > Downloads > Storage limit). 0 is
  /// none. When set, the stricter of the two limits applies.
  final int legacyLimitMb;
}

const int kDownloadCapAutomatic = -1;
const int kDownloadCapNone = 0;

/// The limits offered in Download Settings, in GB.
const List<int> kDownloadCapChoicesGb = [10, 25, 50, 100, 250];

/// Automatic limit: the lower of 20% of the device or 50 GB.
int automaticCapBytes(int totalBytes) {
  final fifth = totalBytes ~/ 5;
  const fixed = 50 * kGigabyte;
  return fifth < fixed ? fifth : fixed;
}

/// Free space downloads never take: the larger of 5 GB or 10% of the device.
int freeSpaceFloorBytes(int totalBytes) {
  const fixed = 5 * kGigabyte;
  final tenth = totalBytes ~/ 10;
  return tenth > fixed ? tenth : fixed;
}

/// The limit in bytes that applies, or null for no limit. With no device
/// figures (a platform that does not report them) Automatic means no limit
/// of its own, and only the legacy MB limit can apply.
int? effectiveCapBytes(
  DownloadStorageSettings settings,
  DeviceStorage? device,
) {
  int? cap;
  if (settings.capGb > 0) {
    cap = settings.capGb * kGigabyte;
  } else if (settings.capGb == kDownloadCapAutomatic && device != null) {
    cap = automaticCapBytes(device.totalBytes);
  }
  if (settings.legacyLimitMb > 0) {
    // Decimal, like kGigabyte and what iOS shows (audit 2026-10-11, D-6): the
    // old binary megabyte made 1000 MB and 1 GB two different limits.
    final legacy = settings.legacyLimitMb * 1000 * 1000;
    cap = cap == null || legacy < cap ? legacy : cap;
  }
  return cap;
}

enum StorageVerdictKind { fits, overLimit, lowSpace }

class StorageVerdict {
  const StorageVerdict._(this.kind, {this.limitBytes, this.floorBytes});

  const StorageVerdict.fits() : this._(StorageVerdictKind.fits);

  final StorageVerdictKind kind;
  final int? limitBytes;
  final int? floorBytes;

  bool get fits => kind == StorageVerdictKind.fits;
}

/// Whether a download of about [estimateBytes] may start.
///
/// [usedBytes] is what finished downloads hold; [pendingBytes] is what
/// downloads already admitted still have to write. Both count, or several
/// downloads admitted together could each pass against the same figures.
StorageVerdict admitDownload({
  required int estimateBytes,
  required int usedBytes,
  required int pendingBytes,
  required DownloadStorageSettings settings,
  DeviceStorage? device,
}) {
  final estimate = estimateBytes < 0 ? 0 : estimateBytes;
  final cap = effectiveCapBytes(settings, device);
  if (cap != null && usedBytes + pendingBytes + estimate > cap) {
    return StorageVerdict._(StorageVerdictKind.overLimit, limitBytes: cap);
  }
  if (device != null) {
    final floor = freeSpaceFloorBytes(device.totalBytes);
    if (device.availableBytes - pendingBytes - estimate < floor) {
      return StorageVerdict._(StorageVerdictKind.lowSpace, floorBytes: floor);
    }
  }
  return const StorageVerdict.fits();
}

/// The sentence a refused download shows, in the words iOS uses for storage.
String storageRefusalMessage(
  StorageVerdict verdict, {
  String deviceWord = 'iPhone',
}) {
  switch (verdict.kind) {
    case StorageVerdictKind.fits:
      return '';
    case StorageVerdictKind.overLimit:
      return 'Downloads are limited to ${formatStorageBytes(verdict.limitBytes ?? 0)} '
          'on this $deviceWord. Delete watched downloads, or raise the limit '
          'in Download Settings.';
    case StorageVerdictKind.lowSpace:
      return 'Not enough space. Moon TV always leaves '
          '${formatStorageBytes(verdict.floorBytes ?? 0)} free on this '
          '$deviceWord. Delete downloads, or free up space in Settings > '
          'General > $deviceWord Storage.';
  }
}

/// The sentence a download stopped for space shows.
String stoppedForSpaceMessage({String deviceWord = 'iPhone'}) =>
    'Stopped: $deviceWord storage is low. Free up space, then tap Retry.';

/// Whether a running download must stop because the device fell below the
/// floor (another app filled it, or the estimate was short).
bool mustStopForSpace(DeviceStorage device) =>
    device.availableBytes < freeSpaceFloorBytes(device.totalBytes);

/// The size to plan for when the server gives none: an hour of Standard.
const int kUnknownDownloadEstimateBytes = 1400 * 1000 * 1000;

/// "Remove watched downloads" choices, in days. 0 is Never.
const List<int> kRemoveWatchedChoicesDays = [0, 1, 7, 30];

/// Whether a download watched at [watchedAt] is due for automatic removal.
bool watchedDownloadExpired({
  required DateTime? watchedAt,
  required int removeAfterDays,
  required DateTime now,
}) {
  if (watchedAt == null || removeAfterDays <= 0) return false;
  return !now.isBefore(watchedAt.add(Duration(days: removeAfterDays)));
}

/// Bytes the way iOS writes them in Settings: decimal units, one decimal
/// place under 100 and none when it is 0 ("3.2 GB", "25 GB", "845 MB").
String formatStorageBytes(int bytes) {
  if (bytes < 1000) return '$bytes bytes';
  const units = ['KB', 'MB', 'GB', 'TB'];
  var value = bytes / 1000;
  var unit = 0;
  while (value >= 1000 && unit < units.length - 1) {
    value /= 1000;
    unit++;
  }
  var text = value >= 100 ? value.round().toString() : value.toStringAsFixed(1);
  if (text.endsWith('.0')) text = text.substring(0, text.length - 2);
  return '$text ${units[unit]}';
}

/// The old device-wide "Storage Limit" in MB as it still applies here: never
/// on an iPhone or iPad (the owner, 2026-11-21: only the per-device limit is drawn
/// and enforced there; the old one was synced to every phone and shown as
/// MB/1024 while enforced as 1000x1000), [storedMb] elsewhere.
int legacyDownloadLimitMbHere(int storedMb) =>
    PlatformDetection.isIOS ? 0 : storedMb;
