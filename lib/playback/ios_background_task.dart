import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Time from iOS to finish one piece of work after the app leaves the screen:
/// `UIApplication.beginBackgroundTask` / `endBackgroundTask` over
/// [channelName] (the native end is `PlaybackBackgroundTasks` in
/// `ios/Runner/AppDelegate.swift`).
///
/// WHY. iOS suspends an app a few seconds after it goes to the background,
/// and once it is suspended no Dart code runs and no request goes out. The
/// phone stops a live channel when the app goes to the background
/// (LiveTvPlayerScreen, TODO 2026-10-06): the Stopped report naming the live
/// stream, or one close, is what gives the tuner back. Background audio kept
/// the process alive while the channel's sound played, but the stop is what
/// ends that sound, so without a task the report raced the suspension. A
/// report that loses that race is carried to the next launch by the pending
/// stop the service keeps, and the server holds the stream until then (an
/// antenna one about ten minutes, an IPTV one until it is closed).
///
/// HOW. [run] asks for a task, starts the work at once, and ends the task
/// when the work is done or after [limit], whichever is first. iOS may also say time is up
/// first: the native side then ends the task itself, as iOS requires, and
/// tells Dart (`expired`), so the task is never ended twice. The work is not
/// cancelled by either; it simply carries on for as long as iOS lets the
/// process run, and the pending stop is the fallback.
///
/// No entitlement, no background mode, no BGTaskScheduler identifier: an
/// app may always ask for this short grace. iPhone and iPad only; the Apple
/// TV has its own path (PlaybackBackgroundStop). Where the channel has no
/// native end (tvOS, Android, tests) the work just runs.
class IosBackgroundTask {
  IosBackgroundTask({
    MethodChannel? channel,
    this.limit = const Duration(seconds: 20),
  }) : _channel = channel ?? const MethodChannel(channelName);

  /// Shared with `PlaybackBackgroundTasks` in `ios/Runner/AppDelegate.swift`.
  static const String channelName = 'moontv/ios_background_task';
  static const String beginMethod = 'begin';
  static const String endMethod = 'end';

  /// Native to Dart: iOS ended the task with this id (an int argument).
  static const String expiredMethod = 'expired';

  /// The one the app uses. Replaceable for tests.
  static IosBackgroundTask instance = IosBackgroundTask();

  /// The longest the app holds a task. Under iOS's own allowance (about 30
  /// seconds after the app leaves the screen), so in the ordinary case the
  /// app ends it, not iOS.
  final Duration limit;

  final MethodChannel _channel;
  bool _listening = false;

  /// Tasks begun and not yet ended, by native id.
  final Set<int> _open = <int>{};

  /// Ids iOS ended (expiry) while the work still ran.
  final Set<int> _expired = <int>{};

  @visibleForTesting
  Set<int> get openTasks => Set.unmodifiable(_open);

  void _listen() {
    if (_listening) return;
    _listening = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == expiredMethod) {
        final id = call.arguments;
        if (id is int && _open.remove(id)) _expired.add(id);
        return null;
      }
      throw MissingPluginException('No handler for ${call.method}');
    });
  }

  /// Runs [work] inside a background task named [name] and returns its
  /// result. The task is ended exactly once: when [work] completes (value or
  /// error), or at [limit]; never after iOS has ended it.
  ///
  /// The task is asked for first and not waited on: the request is on its
  /// way to the platform thread before the work sends anything, and the
  /// work (a stop the server is waiting for) is never held up by the
  /// channel. Work that finishes before the answer ends the task as soon as
  /// the answer comes.
  Future<T> run<T>(String name, Future<T> Function() work) async {
    _listen();
    var finished = false;
    int? granted;
    Timer? cap;
    unawaited(_begin(name).then((id) {
      if (id == null) return;
      granted = id;
      if (finished) {
        _end(id);
      } else {
        cap = Timer(limit, () => _end(id));
      }
    }));
    try {
      return await work();
    } finally {
      finished = true;
      cap?.cancel();
      final id = granted;
      if (id != null) _end(id);
    }
  }

  Future<int?> _begin(String name) async {
    try {
      final id = await _channel.invokeMethod<int>(beginMethod, {'name': name});
      // A refused task comes back as null (UIBackgroundTaskInvalid).
      if (id == null || id < 0) return null;
      _open.add(id);
      return id;
    } on MissingPluginException {
      return null;
    } catch (e) {
      debugPrint('IosBackgroundTask: begin failed: $e');
      return null;
    }
  }

  void _end(int id) {
    if (_expired.remove(id)) return;
    if (!_open.remove(id)) return;
    unawaited(
      _channel.invokeMethod<void>(endMethod, id).catchError((Object e) {
        debugPrint('IosBackgroundTask: end failed: $e');
      }),
    );
  }
}
