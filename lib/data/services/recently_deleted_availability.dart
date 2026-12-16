import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../repositories/recently_deleted_repository.dart';

/// Whether a server keeps deleted recordings in Recently Deleted.
///
/// The end-of-show question promises "You can get it back from Recently
/// Deleted" only where that is true. A server without it (no plugin, an older
/// plugin, a site whose trash is not set up: the listing reads null, see
/// [RecentlyDeletedRepository]) gets the plain "gone for good" wording and the
/// usual Are you sure.
///
/// Asked once per server and remembered for [ttl], so a player can ask at the
/// start of a recording and have the answer ready by the end of it.
class RecentlyDeletedAvailability {
  RecentlyDeletedAvailability._();

  static const Duration ttl = Duration(minutes: 10);

  static final Map<String, _Answer> _answers = <String, _Answer>{};
  static final Map<String, Future<bool>> _asking = <String, Future<bool>>{};

  @visibleForTesting
  static DateTime Function() now = DateTime.now;

  static String _key(MediaServerClient client) {
    try {
      return client.baseUrl;
    } catch (_) {
      return '';
    }
  }

  /// The answer already held for [client]'s server, or null when not known
  /// (never asked, or older than [ttl]).
  static bool? known(MediaServerClient client) {
    final answer = _answers[_key(client)];
    if (answer == null) return null;
    if (now().difference(answer.at) > ttl) return null;
    return answer.available;
  }

  /// Asks the server, unless the answer is already held. Never throws; a
  /// question that cannot be answered reads as false.
  static Future<bool> check(MediaServerClient client) {
    final held = known(client);
    if (held != null) return Future<bool>.value(held);
    final key = _key(client);
    final inFlight = _asking[key];
    if (inFlight != null) return inFlight;
    final asking = () async {
      var available = false;
      try {
        final repository = RecentlyDeletedRepository(client);
        if (repository.canAsk) {
          available = await repository.listing() != null;
        }
      } catch (_) {
        available = false;
      }
      _answers[key] = _Answer(available, now());
      return available;
    }();
    _asking[key] = asking;
    return asking.whenComplete(() => _asking.remove(key));
  }

  /// The answer, waiting at most [wait] for one that is not yet held. Late
  /// answers read as false: the wording then promises nothing.
  static Future<bool> answer(
    MediaServerClient client, {
    Duration wait = const Duration(milliseconds: 1500),
  }) {
    final held = known(client);
    if (held != null) return Future<bool>.value(held);
    return check(client).timeout(wait, onTimeout: () => false);
  }

  /// Holds [available] for [client]'s server as though it had been asked.
  @visibleForTesting
  static void debugRemember(MediaServerClient client, bool available) {
    _answers[_key(client)] = _Answer(available, now());
  }

  @visibleForTesting
  static void resetForTest() {
    _answers.clear();
    _asking.clear();
    now = DateTime.now;
  }
}

class _Answer {
  const _Answer(this.available, this.at);
  final bool available;
  final DateTime at;
}
