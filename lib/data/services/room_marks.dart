import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../repositories/recently_deleted_repository.dart';

/// Which recordings the clean-up may remove to make room, for every screen
/// that lists recordings (TiVo's yellow and yellow "!" marks, the owner 2026-10-05:
/// "just like tivo does it").
///
/// One app-wide copy of the latest Recently Deleted answer's `DeletingSoon`
/// rows, keyed by item id, so the Recordings strips and the Home cards draw
/// the same mark for the same recording. Empty, and so drawing nothing, on a
/// server without the routes, before the first answer, and while there is room
/// (the queue is empty then, which is the truth and TiVo's behaviour too).
///
/// Only the two yellow states are held. A row the forecast merely lists
/// (`WouldGoFirst`) is in no danger while there is room and carries no mark,
/// as an ordinary TiVo recording carries none.
class RoomMarks extends ChangeNotifier {
  RoomMarks._();

  static final RoomMarks instance = RoomMarks._();

  /// How long an answer is trusted before [refreshIfStale] asks again. The
  /// clean-up's own pass is every fifteen minutes.
  static const Duration freshness = Duration(minutes: 10);

  Map<String, RoomState> _states = const <String, RoomState>{};
  DateTime? _at;
  Future<void>? _inFlight;

  /// Recordings marked to keep in this app since the last answer. The
  /// clean-up's plan is re-read on its own schedule, so its next answer may
  /// still list one; a recording the viewer just kept never shows yellow.
  final Set<String> _keptHere = <String>{};

  static String normalise(String id) => id.replaceAll('-', '').toLowerCase();

  /// The yellow state for [itemId], or null for no mark.
  RoomState? stateFor(String? itemId) {
    if (itemId == null || itemId.isEmpty) return null;
    final id = normalise(itemId);
    if (_keptHere.contains(id)) return null;
    return _states[id];
  }

  /// Takes the marks from a fresh answer.
  void update(RecentlyDeletedListing listing) {
    final next = <String, RoomState>{
      for (final row in listing.deletingSoon)
        if (row.itemId != null && row.state.mayBeRemoved && !row.kept)
          normalise(row.itemId!): row.state,
    };
    _at = DateTime.now();
    if (mapEquals(next, _states)) return;
    _states = next;
    notifyListeners();
  }

  /// No answer (no routes, or the server could not be read): no marks. A mark
  /// that outlived its answer would be a claim nobody made.
  void clear() {
    _at = DateTime.now();
    if (_states.isEmpty) return;
    _states = const <String, RoomState>{};
    notifyListeners();
  }

  /// The viewer kept [itemId] from this app.
  void markKept(String itemId) {
    if (itemId.isEmpty) return;
    if (_keptHere.add(normalise(itemId)) && _states.containsKey(normalise(itemId))) {
      notifyListeners();
    }
  }

  /// The viewer set [itemId] back to "until space is needed".
  void markUnkept(String itemId) {
    if (itemId.isEmpty) return;
    if (_keptHere.remove(normalise(itemId)) &&
        _states.containsKey(normalise(itemId))) {
      notifyListeners();
    }
  }

  /// Asks once when the last answer is older than [freshness]. Never throws.
  Future<void> refreshIfStale(RecentlyDeletedRepository repo) {
    final at = _at;
    if (at != null && DateTime.now().difference(at) < freshness) {
      return Future<void>.value();
    }
    final running = _inFlight;
    if (running != null) return running;
    if (!repo.canAsk) {
      clear();
      return Future<void>.value();
    }
    final future = () async {
      try {
        final listing = await repo.listing();
        if (listing == null) {
          clear();
        } else {
          update(listing);
        }
      } finally {
        _inFlight = null;
      }
    }();
    _inFlight = future;
    return future;
  }

  @visibleForTesting
  void resetForTest() {
    _states = const <String, RoomState>{};
    _at = null;
    _inFlight = null;
    _keptHere.clear();
  }
}
