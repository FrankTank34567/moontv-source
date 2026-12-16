/// One app-wide signal that something about recording just changed: a Watch
/// For rule was made, stopped or edited, a one-off recording was set, or a
/// request was sent.
///
/// the owner, 2026-10-04 (searching "ward nine"): a Watch For rule set from search took
/// the better part of a day to show in the Recording Manager. Part of that was
/// the server listing rules from a snapshot (fixed on the server: a rule is now
/// listed within one request of being made). The rest was here: nothing told
/// the Recording Manager, the show page's rule row or the search screen to read
/// again after an action taken somewhere else, so each showed what it read when
/// it opened.
///
/// [UnifiedSearchRepository] bumps this after every write that succeeded. Each
/// screen that shows rule state listens and re-reads, debounced, so a burst of
/// writes (a priority move is several) costs one read.
///
/// **Who made the change.** Every bump names its [lastOrigin], which is the
/// repository instance that made the write. A screen that made the write itself
/// already shows the result it was handed, so it ignores its own bumps and
/// only re-reads for changes made elsewhere. That is also what stops a screen
/// reloading underneath its own multi-step write.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

class RecordingChanges extends ChangeNotifier {
  RecordingChanges();

  /// The app's one signal, from the service locator (registered in
  /// `app_module.dart` before any screen exists).
  ///
  /// When nothing is registered, which is only ever a test that did not ask
  /// for it, each caller gets a signal of its own that nothing else hears.
  /// That is deliberate: a process-wide fallback would carry one test's bumps
  /// into the next test's view models and leave timers running after it.
  static RecordingChanges get instance {
    final getIt = GetIt.instance;
    if (getIt.isRegistered<RecordingChanges>()) {
      return getIt<RecordingChanges>();
    }
    return RecordingChanges();
  }

  int _generation = 0;

  /// Counts every bump. A cache stamped with the generation it was filled at
  /// is stale once this has moved, without having to listen.
  int get generation => _generation;

  Object? _lastOrigin;

  /// What made the latest change: the repository instance that wrote it, or
  /// null when the writer did not say.
  Object? get lastOrigin => _lastOrigin;

  /// Something changed. [origin] is the writer, so it can recognise its own
  /// change.
  void bump({Object? origin}) {
    _generation++;
    _lastOrigin = origin;
    notifyListeners();
  }
}

/// Calls [action] once, [delay] after the last of a burst of [trigger] calls.
///
/// Small on purpose: every listener of [RecordingChanges] wants the same
/// shape, and a Timer per screen is easy to leak.
class ChangeDebouncer {
  ChangeDebouncer(this.action, {this.delay = defaultDelay});

  /// Long enough to fold a priority move (one write per rule it passes) into
  /// one re-read, short enough that a viewer arriving at the list sees it.
  static const Duration defaultDelay = Duration(milliseconds: 400);

  final VoidCallback action;
  final Duration delay;
  Timer? _timer;

  void trigger() {
    _timer?.cancel();
    _timer = Timer(delay, () {
      _timer = null;
      action();
    });
  }

  bool get isPending => _timer != null;

  /// Must be called from the owner's dispose, or a widget test ends with a
  /// timer still pending.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }
}
