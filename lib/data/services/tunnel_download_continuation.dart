import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../platform/ios_storage.dart';

/// Downloads away from home carry on in the background (the owner, 2026-10-17:
/// "downloads away from home can be a background task").
///
/// WHY. Away from home a download reaches the TV server through the listener
/// at 127.0.0.1 inside Moon TV's own process (download_route.dart), so the
/// system's download daemon cannot carry it: when iOS suspends Moon TV the
/// listener stops. iOS 26 added `BGContinuedProcessingTask` for exactly this
/// kind of work: something the person started with a tap, that runs on in the
/// background with a Live Activity showing its progress, which the person can
/// stop. While it runs, Moon TV is not suspended, so the tunnel, its loopback
/// listener and the in-process download keep going.
///
/// WHAT APPLE ALLOWS, AND THE LIMITS (BGContinuedProcessingTask, iOS 26 SDK
/// headers and "Performing long-running tasks on iOS and iPadOS"):
///   * iOS and iPadOS 26 or later only; older systems keep the short grace
///     period ([IosStorage.beginBackgroundGrace]) and the old sentence.
///   * It must be started while Moon TV is on screen, in answer to the
///     person's own action (the Download tap). A download that starts later
///     with the app already in the background is covered only if a task is
///     already running.
///   * The system shows the title and subtitle in a Live Activity, with the
///     progress Moon TV reports; the person can stop it there.
///   * The system can end it at any time under load, heat or low battery, and
///     ends first the tasks whose progress does not move. Progress is
///     reported for every download it carries.
///   * Swiping Moon TV away in the app switcher ends it, without telling the
///     app.
///   * No limit on its length is documented; none is promised either.
///   * Moon TV asks with the "fail" strategy: if iOS cannot run it at once it
///     says so, and the row keeps the "only while Moon TV is open" sentence
///     rather than a promise iOS may not keep.
///
/// ONE TASK FOR ALL. One Live Activity carries every away-from-home download
/// at once ("2 downloads, 40%"): it starts with the first and ends a few
/// seconds after the last, so a queue moving to its next item keeps it.
enum BackgroundContinuation {
  /// No away-from-home download is running.
  idle,

  /// Asked iOS; no answer yet.
  asking,

  /// iOS carries the downloads on in the background.
  running,

  /// Not on this system (before iOS 26, or not an iPhone or iPad).
  unsupported,

  /// iOS said no for now (busy, or background work turned off).
  refused,

  /// It ran and was stopped: by the person in the Live Activity, or by iOS.
  stopped,
}

/// The native side, replaceable in tests.
abstract class ContinuedTaskPlatform {
  /// Asks for the task. Answers `submitted`, `running`, `unsupported` or
  /// `refused`.
  Future<String> begin({required String title, required String subtitle});

  /// [completed] of [total] units (a thousandth each), and the line under
  /// the title.
  Future<void> progress({
    required int completed,
    required int total,
    required String subtitle,
  });

  Future<void> end({required bool success});

  /// Called when iOS ends the task early (the person stopped it, or the
  /// system did).
  void onStopped(void Function() handler);
}

class IosContinuedTaskPlatform implements ContinuedTaskPlatform {
  const IosContinuedTaskPlatform();

  @override
  Future<String> begin({required String title, required String subtitle}) =>
      IosStorage.beginContinuedDownload(title: title, subtitle: subtitle);

  @override
  Future<void> progress({
    required int completed,
    required int total,
    required String subtitle,
  }) => IosStorage.continuedDownloadProgress(
    completed: completed,
    total: total,
    subtitle: subtitle,
  );

  @override
  Future<void> end({required bool success}) =>
      IosStorage.endContinuedDownload(success: success);

  @override
  void onStopped(void Function() handler) =>
      IosStorage.onContinuedDownloadStopped(handler);
}

/// The words iOS shows in its Live Activity.
abstract final class ContinuedDownloadWords {
  static const String title = 'Moon TV downloads';

  static String subtitle({
    required List<String> names,
    required double? fraction,
  }) {
    final what = names.length == 1
        ? names.single
        : '${names.length} downloads';
    if (fraction == null) return what;
    final pct = (fraction * 100).clamp(0, 99).floor();
    return '$what, $pct%';
  }
}

class TunnelDownloadContinuation extends ChangeNotifier {
  TunnelDownloadContinuation({
    ContinuedTaskPlatform? platform,
    this.endGrace = const Duration(seconds: 3),
    this.progressEvery = const Duration(seconds: 1),
  }) : _platform = platform ?? const IosContinuedTaskPlatform() {
    _platform.onStopped(_onStopped);
  }

  static TunnelDownloadContinuation? _instance;
  static TunnelDownloadContinuation get instance =>
      _instance ??= TunnelDownloadContinuation();
  @visibleForTesting
  static set instance(TunnelDownloadContinuation value) => _instance = value;

  /// The units the Live Activity's progress is counted in, per download.
  static const int unitsPerDownload = 1000;

  final ContinuedTaskPlatform _platform;

  /// How long after the last download ends the task is kept, so the next one
  /// in the queue starts inside it.
  final Duration endGrace;

  /// The Live Activity is told at most this often.
  final Duration progressEvery;

  BackgroundContinuation _state = BackgroundContinuation.idle;
  BackgroundContinuation get state => _state;

  /// The downloads carried, in the order they started, with their progress
  /// (null: not known yet).
  final Map<String, ({String name, double? fraction})> _items = {};
  Timer? _endTimer;
  DateTime? _lastProgressAt;

  void _set(BackgroundContinuation s) {
    if (_state == s) return;
    _state = s;
    notifyListeners();
  }

  /// An away-from-home download has started (on screen: the person just
  /// tapped Download, or Moon TV came back and carried one on).
  void started(String itemId, String name) {
    _endTimer?.cancel();
    _endTimer = null;
    _items[itemId] = (name: name, fraction: _items[itemId]?.fraction);
    switch (_state) {
      case BackgroundContinuation.running:
      case BackgroundContinuation.asking:
        unawaited(_sendProgress(force: true));
        return;
      case BackgroundContinuation.idle:
      case BackgroundContinuation.unsupported:
      case BackgroundContinuation.refused:
      case BackgroundContinuation.stopped:
        break;
    }
    _set(BackgroundContinuation.asking);
    unawaited(_ask());
  }

  Future<void> _ask() async {
    String answer;
    try {
      answer = await _platform.begin(
        title: ContinuedDownloadWords.title,
        subtitle: _subtitle(),
      );
    } catch (_) {
      answer = 'refused';
    }
    if (_items.isEmpty) {
      // Everything finished while iOS was being asked.
      if (answer == 'submitted' || answer == 'running') {
        unawaited(_platform.end(success: true).catchError((Object _) {}));
      }
      _set(BackgroundContinuation.idle);
      return;
    }
    switch (answer) {
      case 'submitted':
      case 'running':
        _set(BackgroundContinuation.running);
        unawaited(_sendProgress(force: true));
      case 'unsupported':
        _set(BackgroundContinuation.unsupported);
      default:
        _set(BackgroundContinuation.refused);
    }
  }

  /// [fraction] of [itemId] is done (null or negative: not known).
  void progress(String itemId, double? fraction) {
    final item = _items[itemId];
    if (item == null) return;
    final f = fraction == null || fraction < 0 ? null : fraction.clamp(0.0, 1.0);
    _items[itemId] = (name: item.name, fraction: f);
    unawaited(_sendProgress());
  }

  /// An away-from-home download ended: finished ([success]), failed, or held
  /// for the app to come back.
  void ended(String itemId, {required bool success}) {
    if (_items.remove(itemId) == null) return;
    if (_items.isNotEmpty) {
      unawaited(_sendProgress(force: true));
      return;
    }
    _endTimer?.cancel();
    _endTimer = Timer(endGrace, () {
      _endTimer = null;
      if (_items.isNotEmpty) return;
      final wasRunning = _state == BackgroundContinuation.running ||
          _state == BackgroundContinuation.asking;
      _set(BackgroundContinuation.idle);
      if (wasRunning) {
        unawaited(_platform.end(success: success).catchError((Object _) {}));
      }
    });
  }

  void _onStopped() {
    if (_state != BackgroundContinuation.running &&
        _state != BackgroundContinuation.asking) {
      return;
    }
    _set(_items.isEmpty
        ? BackgroundContinuation.idle
        : BackgroundContinuation.stopped);
  }

  String _subtitle() => ContinuedDownloadWords.subtitle(
    names: [for (final i in _items.values) i.name],
    fraction: _fraction(),
  );

  double? _fraction() {
    if (_items.isEmpty) return null;
    final known = [
      for (final i in _items.values)
        if (i.fraction != null) i.fraction!,
    ];
    if (known.isEmpty) return null;
    // Unknown ones count as not started, so the bar never runs ahead.
    return known.fold<double>(0, (a, b) => a + b) / _items.length;
  }

  Future<void> _sendProgress({bool force = false}) async {
    if (_state != BackgroundContinuation.running) return;
    final now = DateTime.now();
    final last = _lastProgressAt;
    if (!force && last != null && now.difference(last) < progressEvery) {
      return;
    }
    _lastProgressAt = now;
    final total = _items.length * unitsPerDownload;
    final completed = ((_fraction() ?? 0) * total).floor();
    try {
      await _platform.progress(
        completed: completed,
        total: total,
        subtitle: _subtitle(),
      );
    } catch (_) {}
  }

  @visibleForTesting
  int get carried => _items.length;

  @override
  void dispose() {
    _endTimer?.cancel();
    super.dispose();
  }
}
