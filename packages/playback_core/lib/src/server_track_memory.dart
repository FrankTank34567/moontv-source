/// Jellyfin's per-item track memory, as far as a start can see it.
///
/// Handoff spec: .spec/HANDOFF-SHARED-STATE-2026-09-25.md, section 2.
///
/// Where it lives: Jellyfin's user data for the item, columns
/// AudioStreamIndex and SubtitleStreamIndex. They are not in the API's
/// UserItemDataDto (checked against the household server's served OpenAPI,
/// Jellyfin 12.1.0, 2026-09-25) and there is no endpoint that writes them.
/// Every client writes them the way Jellyfin web does, through the
/// AudioStreamIndex / SubtitleStreamIndex of its progress reports
/// (POST /Sessions/Playing/Progress; SessionManager.UpdatePlaybackSettings,
/// only while the user's RememberAudioSelections / RememberSubtitleSelections
/// are on; both are on for this household's users). Every client reads them
/// back as MediaSourceInfo.DefaultAudioStreamIndex / DefaultSubtitleStreamIndex
/// in PlaybackInfo and in an item's MediaSources
/// (MediaSourceManager.SetDefaultAudioStreamIndex / SetDefaultSubtitleStreamIndex).
///
/// Those Default fields also carry the server's language default when
/// nothing was remembered, so [applies] (decided by the app from the item,
/// see lib/playback/server_track_memory.dart) says whether they are a choice.
///
/// Returns the remembered audio and subtitle index, each null when there is
/// none this start should take:
/// * nothing when [applies] is false;
/// * nothing for a kind this start already asked the server for
///   ([requestedAudioStreamIndex] / [requestedSubtitleStreamIndex]), because
///   the server's answer then echoes the request, not its memory;
/// * nothing for an index this source does not carry. A subtitle of -1 is
///   "subtitles off" and is kept.
({int? audio, int? subtitle}) rememberedTracksFromServer({
  required bool applies,
  required List<Map<String, dynamic>> audioStreams,
  required List<Map<String, dynamic>> subtitleStreams,
  required int? requestedAudioStreamIndex,
  required int? requestedSubtitleStreamIndex,
  required int? serverAudioStreamIndex,
  required int? serverSubtitleStreamIndex,
}) {
  if (!applies) return (audio: null, subtitle: null);

  int? audio;
  if (requestedAudioStreamIndex == null &&
      serverAudioStreamIndex != null &&
      audioStreams.any((s) => s['Index'] == serverAudioStreamIndex)) {
    audio = serverAudioStreamIndex;
  }

  int? subtitle;
  if (requestedSubtitleStreamIndex == null &&
      serverSubtitleStreamIndex != null &&
      (serverSubtitleStreamIndex == -1 ||
          subtitleStreams.any((s) => s['Index'] == serverSubtitleStreamIndex))) {
    subtitle = serverSubtitleStreamIndex;
  }

  return (audio: audio, subtitle: subtitle);
}
