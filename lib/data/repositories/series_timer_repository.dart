import 'package:server_core/server_core.dart';

import '../viewmodels/series_recordings_view_model.dart';

/// Jellyfin's own `/LiveTv/SeriesTimers`, wrapped so the standing-rule manager
/// has one place to read and write series timers from.
///
/// This is the *writable* half of the manager. The Unified Search plugin's
/// `/Rules` endpoint describes every standing rule but can only reprioritise
/// and delete -- it has no rule-update action at all. Everything a rule's
/// settings can actually change goes through here, including for a TVHeadend
/// rule: the server plugin publishes each autorec as a Jellyfin series timer
/// (`TvHeadendDvrService`), and that service's `UpdateSeriesTimerAsync` writes
/// the keep-count straight back into TVHeadend.
///
/// Every method degrades quietly rather than throwing, matching the convention
/// [UnifiedSearchRepository] already uses -- a server with no Live TV at all
/// simply reports an empty list.
class SeriesTimerRepository {
  final MediaServerClient _client;

  const SeriesTimerRepository(this._client);

  Future<List<SeriesTimerItem>> list() async {
    try {
      final response = await _client.liveTvApi.getSeriesTimers();
      final items = (response['Items'] as List?) ?? const [];
      return items
          .whereType<Map<String, dynamic>>()
          .map(SeriesTimerItem.fromJson)
          .toList(growable: false);
    } catch (_) {
      return const <SeriesTimerItem>[];
    }
  }

  /// Sends the WHOLE timer back with the edited fields replaced. Jellyfin
  /// replaces rather than merges, so a partial body would silently reset
  /// everything it omitted.
  Future<bool> update(String id, Map<String, dynamic> body) async {
    try {
      await _client.liveTvApi.updateSeriesTimer(id, body);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> cancel(String id) async {
    try {
      await _client.liveTvApi.cancelSeriesTimer(id);
      return true;
    } catch (_) {
      return false;
    }
  }
}
