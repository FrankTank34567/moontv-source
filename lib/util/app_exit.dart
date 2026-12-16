import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:window_manager/window_manager.dart';

import '../data/database/offline_database.dart';
import 'platform_detection.dart';

class AppExit {
  static const MethodChannel _platformChannel = MethodChannel(
    'org.moonfin.androidtv/platform',
  );

  static bool _toreDown = false;

  /// Releases native resources that would otherwise be killed mid-operation
  /// when the process exits. Most importantly it closes the drift/SQLite
  /// database so its background isolate shuts down gracefully instead of
  /// aborting (SIGABRT) during teardown. Idempotent and safe to call from
  /// every exit path 
  static Future<void> prepareForExit() async {
    if (_toreDown) return;
    _toreDown = true;
    if (GetIt.instance.isRegistered<OfflineDatabase>()) {
      try {
        await GetIt.instance<OfflineDatabase>().close();
      } catch (_) {}
    }
  }

  static Future<void> closeApp() async {
    await prepareForExit();

    if (PlatformDetection.isAndroid) {
      try {
        final handled =
            await _platformChannel.invokeMethod<bool>('exitApp') ?? false;
        if (handled) return;
      } catch (e, st) {
        debugPrint('[AppExit] Android platform channel error: $e\n$st');
      }
    }

    // Apple TV has no branch here on purpose.
    //
    // This used to call the tvOS 'exitApp' method channel, which ran exit(0).
    // Apple, Technical Q&A QA1561: "Do not call the exit function.
    // Applications calling exit will appear to the user to have crashed,
    // rather than performing a graceful termination and animating back to the
    // Home screen."
    // https://developer.apple.com/library/archive/qa/qa1561/_index.html
    //
    // tvOS publishes no API for an app to suspend itself, so there is nothing
    // to put in its place here. The way out of this app on Apple TV is Back
    // on its first screen, which since 2026-09-26 the app hands to tvOS
    // (RemoteButtonMap.interceptsBackAtRoot): the framework's
    // SystemNavigator.pop reaches the engine, which suspends the app to the
    // Home Screen the way the system does (see
    // tvos/Runner/MoonTvFlutterViewController.swift). Nothing on Apple TV
    // calls this method; if something ever does, the SystemNavigator.pop
    // below takes that same graceful path, never exit(0).

    if (PlatformDetection.isDesktop) {
      try {
        await windowManager.close();
        return;
      } catch (_) {}
    }

    await SystemNavigator.pop();
  }
}
