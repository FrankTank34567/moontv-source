import 'package:server_core/server_core.dart';

/// Recently Deleted and the per-rule "Keep until I delete", as the screens
/// ask for them (the design notes in the server scripts).
///
/// NEVER THROWS. A server without the routes (no plugin, an older plugin, a
/// site whose trash has not ticked: 404 or 503) reads as null, and every
/// caller must read null as "draw none of this", which is how the Recordings
/// screen stays exactly what it was where the feature is not there.
class RecentlyDeletedRepository {
  RecentlyDeletedRepository(this._client);

  final MediaServerClient _client;

  RecentlyDeletedApi? get _api {
    final api = _client.unifiedSearchApi;
    return api is RecentlyDeletedApi ? api as RecentlyDeletedApi : null;
  }

  /// True when this server's client can ask at all.
  bool get canAsk => _api != null;

  /// The listing, or null when it could not be read.
  Future<RecentlyDeletedListing?> listing() async {
    final api = _api;
    if (api == null) return null;
    try {
      return await api.recentlyDeleted();
    } catch (_) {
      return null;
    }
  }

  /// Recover one. Null when the request did not reach an answer.
  Future<RecycleActionResult?> recover(String key) async {
    final api = _api;
    if (api == null || key.isEmpty) return null;
    try {
      return await api.restoreDeleted(key);
    } catch (_) {
      return null;
    }
  }

  /// Permanently delete one. Only after the viewer said Yes.
  Future<RecycleActionResult?> purge(String key) async {
    final api = _api;
    if (api == null || key.isEmpty) return null;
    try {
      return await api.purgeDeleted(key);
    } catch (_) {
      return null;
    }
  }

  /// Permanently delete a batch, for "Delete all". Null when the request did
  /// not reach an answer at all (the caller then counts every key as failed).
  Future<RecyclePurgeAllResult?> purgeAll(List<String> keys) async {
    final api = _api;
    if (api == null || keys.isEmpty) return null;
    try {
      return await api.purgeAllDeleted(keys);
    } catch (_) {
      return null;
    }
  }

  /// A queued request's answer, or null.
  Future<RecycleActionResult?> request(String requestId) async {
    final api = _api;
    if (api == null || requestId.isEmpty) return null;
    try {
      return await api.recycleRequest(requestId);
    } catch (_) {
      return null;
    }
  }
}
