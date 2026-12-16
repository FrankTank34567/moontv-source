import 'package:flutter/services.dart';

import '../data/services/download_storage_rules.dart';
import '../util/platform_detection.dart';

class IosStorage {
  static const _channel = MethodChannel('com.moonfin/ios_storage');

  /// Keeps [path] (a file, or a folder and everything in it) out of iCloud
  /// and computer backups.
  static Future<void> excludeFromBackup(String path) async {
    if (!PlatformDetection.isIOS) return;
    try {
      await _channel.invokeMethod('excludeFromBackup', {'path': path});
    } catch (_) {}
  }

  /// The device's total size and the space available for something the person
  /// asked for (`volumeAvailableCapacityForImportantUsage`), or null off iOS
  /// or when the system does not answer.
  static Future<DeviceStorage?> volumeSpace() async {
    if (!PlatformDetection.isIOS) return null;
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'volumeSpace',
      );
      final total = (raw?['total'] as num?)?.toInt() ?? 0;
      final important = (raw?['important'] as num?)?.toInt() ?? 0;
      if (total <= 0) return null;
      final model = raw?['model'] as String?;
      return DeviceStorage(
        totalBytes: total,
        availableBytes: important,
        deviceWord: model == null || model.isEmpty ? 'iPhone' : model,
      );
    } catch (_) {
      return null;
    }
  }

  /// Asks iOS for its short grace period after the app leaves the screen
  /// (about 30 s), so a download through the in-app tunnel survives a quick
  /// app switch. [endBackgroundGrace] hands it back.
  static Future<void> beginBackgroundGrace() async {
    if (!PlatformDetection.isIOS) return;
    try {
      await _channel.invokeMethod('beginBackgroundGrace');
    } catch (_) {}
  }

  static Future<void> endBackgroundGrace() async {
    if (!PlatformDetection.isIOS) return;
    try {
      await _channel.invokeMethod('endBackgroundGrace');
    } catch (_) {}
  }

  // Away-from-home downloads as a BGContinuedProcessingTask (iOS 26+, the owner
  // 2026-10-17); lib/data/services/tunnel_download_continuation.dart.

  /// Asks iOS to carry the away-from-home downloads on in the background.
  /// Answers `submitted`, `running`, `unsupported` or `refused`.
  static Future<String> beginContinuedDownload({
    required String title,
    required String subtitle,
  }) async {
    if (!PlatformDetection.isIOS) return 'unsupported';
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'beginContinuedDownload',
        {'title': title, 'subtitle': subtitle},
      );
      return raw?['state'] as String? ?? 'refused';
    } on MissingPluginException {
      return 'unsupported';
    } catch (_) {
      return 'refused';
    }
  }

  static Future<void> continuedDownloadProgress({
    required int completed,
    required int total,
    required String subtitle,
  }) async {
    if (!PlatformDetection.isIOS) return;
    try {
      await _channel.invokeMethod('continuedDownloadProgress', {
        'completed': completed,
        'total': total,
        'subtitle': subtitle,
      });
    } catch (_) {}
  }

  static Future<void> endContinuedDownload({required bool success}) async {
    if (!PlatformDetection.isIOS) return;
    try {
      await _channel.invokeMethod('endContinuedDownload', {
        'success': success,
      });
    } catch (_) {}
  }

  static void Function()? _onContinuedStopped;

  /// [handler] runs when iOS ends the task early: the person stopped it in
  /// the Live Activity, or the system did.
  static void onContinuedDownloadStopped(void Function() handler) {
    _onContinuedStopped = handler;
    if (!PlatformDetection.isIOS) return;
    try {
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'continuedDownloadStopped') {
          _onContinuedStopped?.call();
        }
        return null;
      });
    } catch (_) {}
  }
}
