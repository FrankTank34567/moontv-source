import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../auth/repositories/user_repository.dart';

/// The Recording Manager's two halves (the owner, 2026-10-23: "On the recording
/// manager I should be able to switch between antenna recording and
/// requests").
enum RecordingManagerTab {
  /// The standing rules: what the antenna records, in its one order.
  antenna,

  /// What was asked for from the library: arrived and on the way.
  requests,
}

/// Which half of the Recording Manager this person last chose, kept on the
/// device under the person's Jellyfin id like [CollapsedSections] keeps its
/// folds, so one person's choice does not change the screen for the next
/// person to sign in. A person who never chose starts on the antenna
/// recordings, the screen's first job.
class RecordingManagerTabMemory {
  RecordingManagerTabMemory({PreferenceStore? store, String? Function()? userId})
      : _storeOverride = store,
        _userIdOverride = userId;

  static RecordingManagerTabMemory instance = RecordingManagerTabMemory();

  final PreferenceStore? _storeOverride;
  final String? Function()? _userIdOverride;

  /// Chosen this session before the store answered (or with no store).
  final Map<String, RecordingManagerTab> _memory =
      <String, RecordingManagerTab>{};

  PreferenceStore? get _store {
    if (_storeOverride != null) return _storeOverride;
    final getIt = GetIt.instance;
    return getIt.isRegistered<PreferenceStore>()
        ? getIt<PreferenceStore>()
        : null;
  }

  String get _person {
    if (_userIdOverride != null) return _userIdOverride() ?? 'anyone';
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) return 'anyone';
    return getIt<UserRepository>().currentUser?.id ?? 'anyone';
  }

  String get _key => 'recording_manager_tab_v1_$_person';

  String get _slot => '${identityHashCode(_store)}:$_person';

  RecordingManagerTab read() {
    final cached = _memory[_slot];
    if (cached != null) return cached;
    String? stored;
    try {
      stored = _store?.getString(_key);
    } catch (_) {
      stored = null; // a store not opened yet reads as "never chose"
    }
    final tab = stored == RecordingManagerTab.requests.name
        ? RecordingManagerTab.requests
        : RecordingManagerTab.antenna;
    return _memory[_slot] = tab;
  }

  Future<void> write(RecordingManagerTab tab) async {
    _memory[_slot] = tab;
    try {
      await _store?.setString(_key, tab.name);
    } catch (_) {
      // Kept for this session; the next start reads "never chose".
    }
  }

  @visibleForTesting
  void debugForget() => _memory.clear();
}
