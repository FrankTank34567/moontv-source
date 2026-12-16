import 'package:flutter/services.dart';

import '../../../util/platform_detection.dart';

/// The AirPlay route picker, which lives on the platform channel the cast
/// picker has always used. Google Cast was removed from this fork, so nothing
/// else is left on this channel.
class NativeCastChannel {
  static const MethodChannel _channel = MethodChannel(
    'com.moonfin/native_cast',
  );

  const NativeCastChannel();

  static bool get _supported => PlatformDetection.isMobile;

  Future<void> showAirPlayRoutePicker() async {
    if (!_supported) {
      return;
    }
    await _channel.invokeMethod<void>('showAirPlayRoutePicker');
  }

  /// Tells the native side a video screen is up and wants the picture
  /// handed over the moment the route becomes an Apple TV, from the
  /// button's sheet or Control Center alike (the owner 2026-11-07: a pick made
  /// while the sheet stayed open sent the sound alone for thirteen seconds).
  Future<void> setAirPlayHandOffWanted(bool wanted) async {
    if (!PlatformDetection.isIOS) return;
    try {
      await _channel.invokeMethod<void>('setAirPlayHandOffWanted', {
        'wanted': wanted,
      });
    } catch (_) {
      // An older native side without the method: the sheet's own arming
      // still works.
    }
  }

  /// The phone's Wi-Fi interface as the system names it (`name`) and its
  /// IPv4 address (`address`), for the AirPlay relay (round 19); null when
  /// the system reports no Wi-Fi path. Never cellular, never a VPN.
  Future<Map<String, dynamic>?> airPlayRelayInterface() async {
    if (!PlatformDetection.isIOS) return null;
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'airPlayRelayInterface',
      );
      return raw;
    } catch (_) {
      // An older native side without the method: dart:io's list decides.
      return null;
    }
  }

  Future<bool> isAirPlayRoutePickerAvailable() async {
    if (!_supported) {
      return false;
    }
    return await _channel.invokeMethod<bool>('isAirPlayRoutePickerAvailable') ??
        false;
  }
}
