/// Where this device is, for its emergency alerts (the owner, 2026-11-22: "TVs,
/// phones and iPads follow where the device itself is").
///
/// Apple TV, iPhone and iPad only, through the alerts channel
/// (`AlertsLocation` in tvos/ and ios/Runner/AlertsOutsideChannel.swift):
/// When In Use, never Always; one approximate fix at a time; the point is
/// rounded to 0.01 degree (about 1 km) natively, before Dart sees it, and is
/// rounded again here so nothing finer can ever be sent. It goes only to the
/// household's own server. Elsewhere (Android, the Mac, the web) there is no
/// location and the device follows its server's place.
library;

import 'package:flutter/services.dart';

import '../util/platform_detection.dart';
import 'emergency_alert_outside_service.dart' show AlertsOutsideWire;

/// What the system says about this app's location permission.
enum AlertLocationStatus { unavailable, notDetermined, denied, restricted, authorized }

/// A rounded point.
typedef AlertPoint = ({double lat, double lon});

/// The device's location (tests replace it).
abstract class AlertLocationSource {
  Future<AlertLocationStatus> status();

  /// Asks once (the system's prompt, with the Info.plist's words); the
  /// answer. When the person has answered before, the answer without a
  /// prompt.
  Future<AlertLocationStatus> request();

  /// One fix, rounded to 0.01 degree; null with no permission, no fix, or a
  /// fix that took too long.
  Future<AlertPoint?> current();

  /// Rounded to 0.01 degree: the only form a point is kept or sent in.
  static AlertPoint round(double lat, double lon) =>
      (lat: (lat * 100).roundToDouble() / 100, lon: (lon * 100).roundToDouble() / 100);

  static AlertLocationSource platform() =>
      PlatformDetection.isAppleTV || PlatformDetection.isIOS
          ? const _NativeAlertLocation()
          : const _NoLocation();
}

class _NoLocation implements AlertLocationSource {
  const _NoLocation();
  @override
  Future<AlertLocationStatus> status() async => AlertLocationStatus.unavailable;
  @override
  Future<AlertLocationStatus> request() async => AlertLocationStatus.unavailable;
  @override
  Future<AlertPoint?> current() async => null;
}

class _NativeAlertLocation implements AlertLocationSource {
  const _NativeAlertLocation();

  static const MethodChannel _channel = MethodChannel(AlertsOutsideWire.channel);

  static AlertLocationStatus _of(Object? s) => switch (s) {
        'notDetermined' => AlertLocationStatus.notDetermined,
        'denied' => AlertLocationStatus.denied,
        'restricted' => AlertLocationStatus.restricted,
        'authorized' => AlertLocationStatus.authorized,
        _ => AlertLocationStatus.unavailable,
      };

  @override
  Future<AlertLocationStatus> status() async {
    try {
      return _of(await _channel.invokeMethod<String>(AlertsOutsideWire.locationStatus));
    } catch (_) {
      return AlertLocationStatus.unavailable;
    }
  }

  @override
  Future<AlertLocationStatus> request() async {
    try {
      return _of(await _channel.invokeMethod<String>(AlertsOutsideWire.requestLocation));
    } catch (_) {
      return AlertLocationStatus.unavailable;
    }
  }

  @override
  Future<AlertPoint?> current() async {
    try {
      final m = await _channel
          .invokeMapMethod<String, Object?>(AlertsOutsideWire.currentLocation)
          .timeout(const Duration(seconds: 40));
      final lat = m?['lat'], lon = m?['lon'];
      if (lat is! num || lon is! num) return null;
      if (lat.abs() > 90 || lon.abs() > 180) return null;
      return AlertLocationSource.round(lat.toDouble(), lon.toDouble());
    } catch (_) {
      return null;
    }
  }
}
