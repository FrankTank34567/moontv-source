/// The Home row preview's stream request (home_screen.dart
/// `_startSharedPreview`), and where its start point goes.
///
/// A preview starts at the resume point, or three minutes in for a title of
/// fifteen minutes or more. On a progressive transcode (`stream`, media_kit
/// and Media3) that is `StartTimeTicks` on the URL. The Apple preview player
/// asks for HLS (`master.m3u8`), and Jellyfin refuses every segment of an
/// HLS request carrying `StartTimeTicks` ("StartTimeTicks is not allowed",
/// HTTP 400), so no preview ever played there (2026-12-06). There the URL
/// starts at the beginning and the player seeks once the stream is open, the
/// way CALM!'s crossfade picture does ([AppleTvPreviewPlayer.openAt]).
///
/// The choice follows what the player is and the form of stream it asks
/// for, never the model of the device: every Apple TV, the A12 included,
/// takes the same path.
library;

/// Whether the preview's start is a seek after the stream opens rather
/// than part of the URL: true for an HLS request, which is what the Apple
/// preview player asks for everywhere but the web.
bool homePreviewSeeksAfterOpen({
  required bool web,
  required bool applePreviewPlayer,
}) => !web && applePreviewPlayer;

/// The preview's URL, or '' when the server address or the item will not
/// make one. [startPosition] goes on the URL only where
/// [homePreviewSeeksAfterOpen] is false; otherwise the caller seeks to it.
String homePreviewUrl({
  required String baseUrl,
  required String itemId,
  required String playSessionId,
  required Duration startPosition,
  required bool web,
  required bool applePreviewPlayer,
  String deviceId = '',
  String? accessToken,
  String? mediaSourceId,
  int? audioStreamIndex,
}) {
  if (itemId.isEmpty) return '';

  final baseUri = Uri.tryParse(baseUrl.trim());
  if (baseUri == null || !baseUri.hasScheme || baseUri.host.isEmpty) {
    return '';
  }

  final seeks = homePreviewSeeksAfterOpen(
    web: web,
    applePreviewPlayer: applePreviewPlayer,
  );
  final startTicks = seeks ? 0 : startPosition.inMicroseconds * 10;
  final params = <String, String>{
    'Static': 'false',
    // The transcode is registered against these two, and stopping it later
    // looks it up the same way.
    'PlaySessionId': playSessionId,
    if (deviceId.isNotEmpty) 'DeviceId': deviceId,
    'videoCodec': 'h264',
    'audioCodec': 'aac',
    'maxVideoBitDepth': '8',
    'videoBitRate': '4000000',
    'maxWidth': '1280',
    'maxHeight': '720',
    'audioBitRate': '96000',
    'audioChannels': '2',
    'subtitleMethod': 'Drop',
    if (web) 'container': 'mp4',
    if (web) 'TranscodingContainer': 'mp4',
    if (startTicks > 0) 'StartTimeTicks': '$startTicks',
    'MediaSourceId': ?mediaSourceId,
    'AudioStreamIndex': ?audioStreamIndex?.toString(),
    'ApiKey': ?accessToken,
  };

  final normalizedBasePath = baseUri.path.endsWith('/')
      ? baseUri.path.substring(0, baseUri.path.length - 1)
      : baseUri.path;
  // AVPlayer never reaches readyToPlay on a growing progressive transcode,
  // so the preview stays blank until the open times out. HLS is the form
  // AVFoundation reads natively, so the Apple preview player asks for the
  // segmented version of the same request.
  final streamPath = web
      ? 'stream.mp4'
      : applePreviewPlayer
      ? 'master.m3u8'
      : 'stream';
  final fullPath = '$normalizedBasePath/Videos/$itemId/$streamPath';

  return baseUri.replace(path: fullPath, queryParameters: params).toString();
}
