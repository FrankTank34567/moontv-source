import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../repositories/unified_search_repository.dart';

/// The end-of-show list for one episode (2026-12-06,
/// [EndOfShowWatchedPreview]), asked at the start of a recording so it is
/// ready by the end, and asked again at the end when the server answers
/// quickly (who watched what can change during an hour).
///
/// Never throws. Null means "not known": the plain end-of-show question is
/// asked, exactly as before.
class EndOfShowWatchedLoader {
  EndOfShowWatchedLoader._();

  /// The most episodes held at once (the owner 2026-11-14: nothing grows without
  /// bound). A player holds one; a few more cover a queue.
  static const int maxHeld = 8;

  /// How long the end waits for a fresh answer before using the one asked
  /// at the start: no longer than the question already waits for its other
  /// answer (`RecentlyDeletedAvailability.answer`), and asked beside it.
  static const Duration freshWait = Duration(milliseconds: 1500);

  static final Map<String, _Held> _held = <String, _Held>{};

  /// Stands in for the server in a test.
  @visibleForTesting
  static Future<EndOfShowWatchedPreview?> Function(
    MediaServerClient client,
    String itemId,
  )?
  debugAsk;

  static String _key(MediaServerClient client, String itemId) {
    String base;
    try {
      base = client.baseUrl;
    } catch (_) {
      base = '';
    }
    return '$base|$itemId';
  }

  static Future<EndOfShowWatchedPreview?> _ask(
    MediaServerClient client,
    String itemId,
  ) async {
    try {
      final ask = debugAsk;
      if (ask != null) return await ask(client, itemId);
      return await UnifiedSearchRepository(
        client,
      ).endOfShowWatchedPreview(itemId);
    } catch (_) {
      return null;
    }
  }

  /// Asks now, for the start of a recording. Asking again for the same
  /// episode while it is held does nothing.
  static void start(MediaServerClient client, String itemId) {
    if (itemId.isEmpty) return;
    final key = _key(client, itemId);
    if (_held.containsKey(key)) return;
    while (_held.length >= maxHeld) {
      _held.remove(_held.keys.first);
    }
    final held = _Held();
    _held[key] = held;
    unawaited(
      _ask(client, itemId).then((answer) {
        held.answer = answer;
        held.done = true;
      }),
    );
  }

  /// The list at the end: a fresh answer when one comes within [wait],
  /// otherwise the one asked at the start (null when there is none).
  static Future<EndOfShowWatchedPreview?> answer(
    MediaServerClient client,
    String itemId, {
    Duration wait = freshWait,
  }) async {
    if (itemId.isEmpty) return null;
    final key = _key(client, itemId);
    final fresh = await _ask(
      client,
      itemId,
    ).timeout(wait, onTimeout: () => null);
    if (fresh != null) {
      _held.remove(key);
      _held[key] = _Held()
        ..answer = fresh
        ..done = true;
      return fresh;
    }
    final held = _held[key];
    return held != null && held.done ? held.answer : null;
  }

  @visibleForTesting
  static int get heldCount => _held.length;

  @visibleForTesting
  static void resetForTest() {
    _held.clear();
    debugAsk = null;
  }
}

class _Held {
  EndOfShowWatchedPreview? answer;
  bool done = false;
}
