import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';
import '../util/subtitle_language_filter.dart';

/// When this app takes Jellyfin's per-item audio and subtitle memory as the
/// viewer's choice. Handoff spec: .spec/HANDOFF-SHARED-STATE-2026-09-25.md,
/// section 2; the storage itself is described on
/// `rememberedTracksFromServer` (packages/playback_core).
///
/// The rule: the item is partly watched (its user data has a resume
/// position). That is exactly the handoff case, "stopped on one device,
/// resumed on another", and it is also when the memory is certain to exist:
/// Jellyfin writes it from progress reports, and a resume position exists
/// only after progress reports carrying PositionTicks have been accepted, from
/// the same reports that carry the track indexes.
///
/// Not for an item never started (the Default fields are then the server's
/// language rules, and this app's own rules and per-series choice decide as
/// before) or one watched to the end (Jellyfin zeroes the position; the
/// device-local memory is also cleared on completion, see
/// ItemMutationRepository.setPlayed and PlaybackManager._onTrackCompleted, so
/// a rewatch starts from the viewer's defaults as it always has).
class ServerTrackMemory {
  const ServerTrackMemory._();

  static bool applies(dynamic item) {
    Map<String, dynamic>? raw;
    if (item is AggregatedItem) {
      raw = item.rawData;
    } else if (item is Map<String, dynamic>) {
      raw = item;
    }
    final userData = raw?['UserData'];
    if (userData is! Map) return false;
    final ticks = userData['PlaybackPositionTicks'];
    return ticks is num && ticks > 0;
  }

  /// The remembered tracks as an item's own MediaSources carry them (a
  /// user-aware GET of the item runs the same
  /// MediaSourceManager.SetDefaultAudioAndSubtitleStreamIndices as
  /// PlaybackInfo). For the item page, which shows the track before anything
  /// is played. Null fields when [applies] is false, the source is not
  /// listed, or the index is not one of the source's streams.
  static ({int? audio, int? subtitle}) fromItem(
    AggregatedItem item, {
    String? mediaSourceId,
  }) {
    const none = (audio: null, subtitle: null);
    if (!applies(item)) return none;
    final sources = item.rawData['MediaSources'];
    if (sources is! List || sources.isEmpty) return none;
    Map? source;
    for (final s in sources) {
      if (s is! Map) continue;
      if (mediaSourceId == null ||
          mediaSourceId.isEmpty ||
          s['Id'] == mediaSourceId) {
        source = s;
        break;
      }
    }
    if (source == null) return none;
    final streams = (source['MediaStreams'] as List? ?? const [])
        .whereType<Map>()
        .map((e) => e.cast<String, dynamic>())
        .toList();
    return rememberedTracksFromServer(
      applies: true,
      audioStreams: streams.where((s) => s['Type'] == 'Audio').toList(),
      // Only a subtitle the app offers (subtitle_language_filter.dart).
      subtitleStreams: visibleSubtitleStreams(
        streams.where((s) => s['Type'] == 'Subtitle').toList(),
      ),
      requestedAudioStreamIndex: null,
      requestedSubtitleStreamIndex: null,
      serverAudioStreamIndex: source['DefaultAudioStreamIndex'] as int?,
      serverSubtitleStreamIndex: source['DefaultSubtitleStreamIndex'] as int?,
    );
  }
}
