import 'package:flutter/services.dart';

/// The iPhone's or iPad's name and model, from the Runner's own channel
/// (`deviceName` on com.moonfin/ios_storage, ios/Runner/AppDelegate.swift).
///
/// Instead of device_info_plus `iosInfo` (privacy audit 2026-11-15 (e)),
/// which also reads `identifierForVendor`: the app wants the name and nothing
/// else. Since iOS 16 an app without Apple's user-assigned-device-name
/// entitlement is told the generic model name ("iPhone") as the name.
class IosDeviceName {
  static const MethodChannel channel = MethodChannel('com.moonfin/ios_storage');

  /// `(name, model)`; nulls when the host does not answer.
  static Future<({String? name, String? model})> read() async {
    try {
      final raw = await channel.invokeMapMethod<String, dynamic>('deviceName');
      return (
        name: raw?['name'] as String?,
        model: raw?['model'] as String?,
      );
    } catch (_) {
      return (name: null, model: null);
    }
  }
}
