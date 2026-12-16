/// The ONE number on Moon TV's icon: the active emergency alerts ON the badge
/// for this device, and nothing else (the owner 2026-11-19: "the icon badge counts
/// ALERTS ONLY"; the server scripts docs/EMERGENCY-ALERTS-API.md section 7.3).
///
/// Until 2026-11-19 this added a new-recordings part to the alerts; that part
/// and its setting were removed (recording_badge_service.dart), so the icon
/// can never mix the two. The name stays because every write of the icon
/// still goes through here, one place, so nothing else can set it behind the
/// alerts' back. Writing goes through `moonfin/appletv_badge`
/// (tvos/Runner/AppBadgeChannel.swift and its iOS twin), which never prompts
/// and sets nothing without permission.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'recording_badge_service.dart' show AppBadgeWire;

class AppBadgeCombiner extends ChangeNotifier {
  AppBadgeCombiner({
    MethodChannel channel = const MethodChannel(AppBadgeWire.channel),
  }) : _channel = channel;

  /// The app's one writer of the icon.
  static final AppBadgeCombiner shared = AppBadgeCombiner();

  /// The highest number written.
  static const int maxCount = 999;

  final MethodChannel _channel;

  int _alerts = 0;
  int? _written;

  /// The alerts ON the badge for this device.
  int get alerts => _alerts;

  /// What the icon shows: the alerts, nothing else.
  int get total => _alerts.clamp(0, maxCount);

  /// The alerts number is [count]. Written when it changed, or always with
  /// [force] (launch and every refresh: the correction path, in case a push,
  /// an older build's recordings number or anything else left a different
  /// number on the icon).
  Future<void> setAlerts(int count, {bool force = false}) async {
    final c = count.clamp(0, maxCount);
    final changed = c != _alerts;
    _alerts = c;
    if (changed) notifyListeners();
    await _write(force: force);
  }

  Future<void> _write({required bool force}) async {
    final t = total;
    if (!force && _written == t) return;
    _written = t;
    try {
      await _channel.invokeMethod<bool>(AppBadgeWire.setCount, {
        AppBadgeWire.count: t,
      });
    } on PlatformException {
      // The number stays as it was.
    } on MissingPluginException {
      // No native side (not an Apple build, or a test).
    }
  }

  @visibleForTesting
  void debugReset() {
    _alerts = 0;
    _written = null;
  }
}
