/// The Dart half of Apple TV background app refresh
/// (`tvos/Runner/BackgroundRefresh.swift`).
///
/// When tvOS wakes Moon TV for a refresh, native asks here over
/// `moonfin/appletv_background` (`refresh`) and waits for the answer. This
/// runs the two jobs that make the home screen honest while the app is not
/// open, side by side, inside a budget shorter than the system's own limit:
///
///  * the Top Shelf rows, reloaded from the household's own server and
///    rewritten (`TopShelfService`), so what finished overnight is on the
///    shelf in the morning;
///  * the number on the app icon (`RecordingBadgeService`).
///
/// It answers `{shelf: bool, badge: int, ms: int, timedOut: bool}`; `badge`
/// is -1 when no number was set. Native reports success to tvOS when either
/// job did its work.
///
/// ZERO TRACKING. Both jobs talk only to the household's own server, with
/// the requests the app makes anyway when it is open.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../util/mtv_probe.dart';

/// The wire, shared with `tvos/Runner/BackgroundRefresh.swift` (`Wire`) and
/// `tvos/Runner/Info.plist` (`BGTaskSchedulerPermittedIdentifiers`). Pinned
/// by `test/data/services/background_refresh_protocol_drift_test.dart`.
abstract final class BackgroundRefreshWire {
  static const String channel = 'moonfin/appletv_background';
  static const String ready = 'ready';
  static const String refresh = 'refresh';
  static const String shelf = 'shelf';
  static const String badge = 'badge';
  static const String elapsedMs = 'ms';
  static const String timedOut = 'timedOut';
  static const String taskIdentifier = 'com.moontv.app.refresh';
}

class BackgroundRefreshService {
  BackgroundRefreshService({
    required this.refreshShelf,
    required this.refreshBadge,
    this.budget = defaultBudget,
    MethodChannel channel = const MethodChannel(BackgroundRefreshWire.channel),
    void Function(String line)? probeSink,
  }) : _channel = channel,
       _probeSink = probeSink;

  /// tvOS gives an app refresh a short time that neither the 27 SDK headers
  /// nor this code state; about thirty seconds is the figure commonly
  /// reported, and it has not been measured on the box. Answer inside that,
  /// so native can still report to tvOS before the task expires (native
  /// logs `reason=expired` if it does not).
  static const Duration defaultBudget = Duration(seconds: 25);

  /// Reloads the shelf's rows and rewrites the cache. True when it wrote.
  final Future<bool> Function() refreshShelf;

  /// Sets the icon number. The number set, or null when none was.
  final Future<int?> Function() refreshBadge;

  final Duration budget;
  final MethodChannel _channel;
  final void Function(String line)? _probeSink;

  bool _attached = false;

  /// Starts answering native and tells it so. Idempotent.
  void attach() {
    if (_attached) return;
    _attached = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == BackgroundRefreshWire.refresh) return handleRefresh();
      return null;
    });
    unawaited(
      _channel
          .invokeMethod<void>(BackgroundRefreshWire.ready)
          .catchError(
            // No native side (a test, a platform without it).
            (Object _) {},
          ),
    );
  }

  /// One refresh. Never throws: a job that fails or runs out of time is
  /// reported as not done, and the other job's result still counts.
  @visibleForTesting
  Future<Map<String, Object?>> handleRefresh() async {
    final watch = Stopwatch()..start();
    var timedOut = false;

    Future<T?> guarded<T>(Future<T> Function() job) async {
      try {
        return await job().timeout(budget);
      } on TimeoutException {
        timedOut = true;
        return null;
      } catch (_) {
        return null;
      }
    }

    final results = await Future.wait<Object?>([
      guarded<bool>(refreshShelf),
      guarded<int?>(refreshBadge),
    ]);
    final shelf = results[0] == true;
    final badge = results[1] is int ? results[1]! as int : -1;
    final reply = <String, Object?>{
      BackgroundRefreshWire.shelf: shelf,
      BackgroundRefreshWire.badge: badge,
      BackgroundRefreshWire.elapsedMs: watch.elapsedMilliseconds,
      BackgroundRefreshWire.timedOut: timedOut,
    };
    _probe(
      'MTV-BG dart shelf=$shelf badge=$badge '
      'ms=${watch.elapsedMilliseconds} timedOut=$timedOut',
    );
    return reply;
  }

  void _probe(String line) {
    final sink = _probeSink;
    if (sink != null) {
      sink(line);
    } else if (mtvProbes) {
      debugPrint(line);
    }
  }
}
