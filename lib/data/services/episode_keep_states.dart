import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../repositories/unified_search_repository.dart';

/// TiVo's state for each episode on a show page, from
/// `GET /UnifiedSearch/Keep?itemIds=` (the design notes
/// section 5: "the per-item call for a show page's episode list: one batch per
/// visible page, draw TiVo's icon from `State`, read `StateLabel` for
/// VoiceOver").
///
/// Each episode card asks for its own id as it is built ([want]); the asks of
/// one frame are gathered into ONE batch call (a microtask, which runs after
/// the frame's build has finished), so a season of twenty-four episodes is
/// one request, not twenty-four. No timer, so a widget test that builds an
/// episode card leaves nothing pending. An answer is trusted for
/// [freshness] (the clean-up's own pass is every fifteen minutes) and then
/// asked again the next time a card is built.
///
/// Silent on failure, like every keep read in the app: an episode the server
/// did not answer for carries no mark. Only recordings come back at all
/// (`UnifiedSearchRepository.keepMarksFor` drops anything the storage policy
/// cannot see), so a film library's episodes never carry one.
class EpisodeKeepStates extends ChangeNotifier {
  EpisodeKeepStates({
    Future<Map<String, KeepMark>> Function(Set<String> ids)? fetch,
    DateTime Function()? now,
  })  : _fetchOverride = fetch,
        _now = now ?? DateTime.now;

  static EpisodeKeepStates instance = EpisodeKeepStates();

  static const Duration freshness = Duration(minutes: 10);

  final Future<Map<String, KeepMark>> Function(Set<String> ids)? _fetchOverride;
  final DateTime Function() _now;

  final _marks = <String, KeepMark>{};
  final _askedAt = <String, DateTime>{};
  final _pending = <String>{};
  bool _flushQueued = false;

  /// How many batch calls have gone out (tests).
  @visibleForTesting
  int batches = 0;

  static String _key(String id) => id.replaceAll('-', '').toLowerCase();

  /// The server's answer for [itemId], or null for none.
  KeepMark? markFor(String? itemId) =>
      itemId == null || itemId.isEmpty ? null : _marks[_key(itemId)];

  /// Asks for [itemId]'s state with the rest of this build's asks, unless an
  /// answer for it is still fresh or already on its way. Safe to call from
  /// `build`: it only queues a microtask.
  void want(String? itemId) {
    if (itemId == null || itemId.isEmpty) return;
    final key = _key(itemId);
    final asked = _askedAt[key];
    if (asked != null && _now().difference(asked) < freshness) return;
    if (!_pending.add(itemId)) return;
    _askedAt[key] = _now();
    if (!_flushQueued) {
      _flushQueued = true;
      scheduleMicrotask(_flush);
    }
  }

  /// Takes a mark the app has just written (a Keep from a menu), so the card
  /// changes at once. A reply without a state is forgotten instead, and the
  /// next build asks the server.
  void put(KeepMark mark) {
    if (mark.itemId.isEmpty) return;
    final key = _key(mark.itemId);
    if (mark.state == null) {
      _marks.remove(key);
      _askedAt.remove(key);
    } else {
      _marks[key] = mark;
      _askedAt[key] = _now();
    }
    notifyListeners();
  }

  Future<void> _flush() async {
    _flushQueued = false;
    if (_pending.isEmpty) return;
    final ids = Set<String>.of(_pending);
    _pending.clear();
    batches++;
    Map<String, KeepMark> got;
    try {
      got = await (_fetchOverride ?? _defaultFetch)(ids);
    } catch (_) {
      got = const <String, KeepMark>{};
    }
    var changed = false;
    final byKey = {for (final e in got.entries) _key(e.key): e.value};
    for (final id in ids) {
      final key = _key(id);
      final mark = byKey[key];
      if (mark == null) {
        changed |= _marks.remove(key) != null;
      } else {
        final had = _marks[key];
        _marks[key] = mark;
        changed |= had == null ||
            had.state != mark.state ||
            had.stateLabel != mark.stateLabel ||
            had.kept != mark.kept;
      }
    }
    if (changed) notifyListeners();
  }

  static Future<Map<String, KeepMark>> _defaultFetch(Set<String> ids) {
    if (!GetIt.instance.isRegistered<MediaServerClient>()) {
      return Future.value(const <String, KeepMark>{});
    }
    return UnifiedSearchRepository(GetIt.instance<MediaServerClient>())
        .keepMarksFor(ids);
  }

  @visibleForTesting
  void debugReset() {
    _flushQueued = false;
    _marks.clear();
    _askedAt.clear();
    _pending.clear();
    batches = 0;
  }
}
