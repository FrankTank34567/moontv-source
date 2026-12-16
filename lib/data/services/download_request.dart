/// The server request for a phone-friendly copy (DOWNLOADS-2026-10-10
/// section 2): Jellyfin's progressive `/Videos/{id}/stream.mp4`, the way
/// Streamyfin downloads, with the audio track the player would have chosen.
library;

import '../../util/audio_track_logic.dart';
import '../models/download_quality.dart';

String _encode(Map<String, String> params) => params.entries
    .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
    .join('&');

/// The token is NOT in the query: every engine sends it in the
/// `Authorization` and `X-Emby-Token` headers, and the URL is what the
/// system's download daemon persists and logs (audit 2026-10-11, D-2).
/// [queryToken] is the one exception, for the web build, where the browser
/// fetches the URL itself and no header can be set.
String buildTranscodedDownloadUrl({
  required String baseUrl,
  required String itemId,
  required DownloadQuality quality,
  String? mediaSourceId,
  int? audioStreamIndex,
  String? playSessionId,
  String? deviceId,
  String? queryToken,
}) {
  final params = <String, String>{
    'Static': 'false',
    'VideoCodec': quality.videoCodec,
    'AudioCodec': quality.audioCodec,
    if (quality.videoBitRate != null)
      'VideoBitRate': quality.videoBitRate.toString(),
    if (quality.audioBitRate != null)
      'AudioBitRate': quality.audioBitRate.toString(),
    if (quality.maxWidth != null) 'MaxWidth': quality.maxWidth.toString(),
    if (quality.audioChannels != null)
      'AudioChannels': quality.audioChannels.toString(),
    'MediaSourceId': ?mediaSourceId,
    if (audioStreamIndex != null)
      'AudioStreamIndex': audioStreamIndex.toString(),
    if (playSessionId != null) 'PlaySessionId': playSessionId,
    if (playSessionId != null && deviceId != null) 'DeviceId': deviceId,
    'ApiKey': ?queryToken,
  };
  return '$baseUrl/Videos/$itemId/stream.${quality.container}?${_encode(params)}';
}

/// The item's audio streams (the first media source's, else the item's).
List<Map<String, dynamic>> audioStreamsOf(Map<String, dynamic> metadata) {
  List<dynamic>? streams;
  final sources = metadata['MediaSources'];
  if (sources is List && sources.isNotEmpty && sources.first is Map) {
    streams = (sources.first as Map)['MediaStreams'] as List?;
  }
  streams ??= metadata['MediaStreams'] as List?;
  return [
    for (final s in streams ?? const [])
      if (s is Map && s['Type'] == 'Audio') s.cast<String, dynamic>(),
  ];
}

/// The audio track a transcoded download carries: the player's own rule
/// ([computeEffectiveAudioIndex]) with the profile's language settings, so a
/// recording with English and Spanish keeps the household's language. Null
/// when the item has one track or none (the server's choice is then the same).
int? chooseDownloadAudioIndex(
  Map<String, dynamic> metadata, {
  required String preferredAudioLanguage,
  required String fallbackAudioLanguage,
  required bool preferDefaultAudioTrack,
  required bool preferAudioDescription,
}) {
  final audio = audioStreamsOf(metadata);
  if (audio.length < 2) return null;
  return computeEffectiveAudioIndex(
    audioStreams: audio,
    preferredAudioLanguage: preferredAudioLanguage,
    fallbackAudioLanguage: fallbackAudioLanguage,
    preferDefaultAudioTrack: preferDefaultAudioTrack,
    preferAudioDescription: preferAudioDescription,
  );
}

/// An antenna-style source (MPEG-2, interlaced, or above 8 Mb/s): big on a
/// phone and decoded in software, so the quality sheet recommends Standard.
bool isBroadcastSource(Map<String, dynamic> metadata) {
  final sources = metadata['MediaSources'];
  Map? source;
  if (sources is List && sources.isNotEmpty && sources.first is Map) {
    source = sources.first as Map;
  }
  final streams = (source?['MediaStreams'] ?? metadata['MediaStreams']);
  if (streams is List) {
    for (final s in streams) {
      if (s is! Map || s['Type'] != 'Video') continue;
      final codec = (s['Codec'] ?? '').toString().toLowerCase();
      if (codec == 'mpeg2video' || s['IsInterlaced'] == true) return true;
    }
  }
  final bitrate = (source?['Bitrate'] as num?)?.toInt() ?? 0;
  return bitrate > 8000000;
}
