import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

/// Asks the signed-in server whether it has the household's Unified Search
/// plugin, the piece behind Watch For, record every time from a title, the
/// suggestions, rating a programme, Recently Deleted, Keep, Discover and
/// phone pairing.
///
/// WHY THIS EXISTS (2026-11-14, the stock-server test). On Jellyfin
/// [MediaServerClient.unifiedSearchApi] was never null, so every gate that
/// asked "is there an api" said yes on a plain Jellyfin with no plugins, and
/// the app offered buttons that could only fail ("Couldn't set that up. Try
/// again in a moment."). The session asks once at sign-in and whenever a
/// session is restored ([refresh]); once the server has said 404 the client
/// answers null from `unifiedSearchApi` (see [UnifiedSearchPresenceHost]), so
/// every existing "this server has no plugin" path is taken without each
/// caller learning anything new.
///
/// The answer lives on the client, which is per server. Until it is in, the
/// api is offered as it always was, so a household server, where the plugin
/// always answers, is never treated as missing it: the question can only take
/// features away on a server that said 404. A server that could not be
/// reached says nothing and changes nothing.
class UnifiedSearchPresence {
  UnifiedSearchPresence._();

  /// Bumped whenever an answer changes, so a screen built before the answer
  /// came can rebuild.
  static final ValueNotifier<int> changes = ValueNotifier<int>(0);

  static UnifiedSearchPresenceHost? _host(MediaServerClient client) =>
      client is UnifiedSearchPresenceHost
          ? client as UnifiedSearchPresenceHost
          : null;

  /// True (the plugin is there), false (the server said it has none, or the
  /// client never had the api), or null (not asked yet, or not reachable).
  static bool? known(MediaServerClient client) {
    final host = _host(client);
    if (host != null) {
      final present = host.unifiedSearchPresent;
      if (present != null) return present;
    }
    return client.unifiedSearchApi == null ? false : null;
  }

  /// Whether the signed-in server's plugin features may be offered, for a
  /// control that does not go through `unifiedSearchApi` to decide: false
  /// only once that server has said it has no plugin. True where no client is
  /// registered (most widget tests) or the client cannot be asked, so nothing
  /// changes there.
  static bool get activeOffered {
    final forced = debugActiveOffered;
    if (forced != null) return forced;
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return true;
    try {
      return _host(getIt<MediaServerClient>())?.unifiedSearchPresent != false;
    } catch (_) {
      return true;
    }
  }

  /// True only when [client]'s server itself said it has no such plugin (the
  /// sign-in probe read 404). A client that never had the api, or cannot be
  /// asked, is not taken as having said so.
  static bool saidNoPlugin(MediaServerClient client) =>
      _host(client)?.unifiedSearchPresent == false;

  /// Stands in for [activeOffered] in a widget test whose harness client
  /// cannot be asked (a mock). Null: ask the client.
  @visibleForTesting
  static bool? debugActiveOffered;

  /// Asks [client]'s server now. Never throws.
  static Future<bool?> refresh(MediaServerClient client) async {
    final host = _host(client);
    if (host == null) return known(client);
    final before = known(client);
    bool? after;
    try {
      await host.probeUnifiedSearch();
    } catch (_) {}
    after = known(client);
    if (after != before) changes.value++;
    return after;
  }
}
