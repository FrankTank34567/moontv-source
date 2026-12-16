// An HLS presentation for AVPlayer built from YouTube's separate video and
// audio files.
//
// WHY THIS EXISTS (measured 2026-10-10 from the Mac, trailer giXco2jaZ_4):
// none of the Innertube clients the resolver asks returns `hlsManifestUrl`
// any more. IOS answers OK with 28 adaptive files and no manifest, ANDROID
// with the same plus ONE file that has sound in it (itag 18, 360p), and the
// others refuse. So "the highest quality file with sound" is 360p, which is
// the low quality the owner saw (2026-10-05). The 1080p H.264 picture (itag 137)
// and the AAC sound (itag 140) are there, as two fragmented MP4 files whose
// segment index (`sidx`) YouTube names by byte range (`indexRange`).
//
// AVPlayer cannot open two files as one, and it cannot read DASH, but it
// reads HLS with fragmented MP4 segments addressed by byte range (HLS
// version 7: EXT-X-MAP + EXT-X-BYTERANGE). So this reads each file's segment
// index, writes the playlists, and serves them from a loopback-only server.
// The segments themselves come straight from YouTube: only the playlists
// (a few kilobytes) are served here. AVPlayer then adapts between the H.264
// renditions (1080p down to 360p) as the network allows.
//
// Pure dart:io on purpose, so `tool/youtube_hls_probe.dart` can run the same
// code on the Mac and an AVFoundation check can open what it serves.
//
// CUT SHORT AT ABOUT A MINUTE (measured 2026-11-13 from the Mac, trailer
// AyIZ9tiiN8I, after the owner's Odyssey trailer froze at 1:00 on the new Apple
// TV): YouTube now serves the adaptive files the IOS and ANDROID clients
// name only near their start. Every byte range past roughly the first minute
// answers 403 (the AAC sound from its 59.9 s segment on, the 1080p picture a
// little later), on a fresh address too, and so did trailer giXco2jaZ_4. A
// presentation built from them plays a minute and then waits for ever on a
// segment it will never get. So [YouTubeHlsBridge.publish] now reads the
// LAST segment of the sound and of the best picture before it hands an
// address back, and refuses ([YouTubeCutShortException]) when YouTube does.
// The single 360p file with sound (itag 18) still reads to its last byte,
// and [YouTubeHlsBridge.fileReachesEnd] is the same check for a single file.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

/// One adaptive file from an Innertube `adaptiveFormats` entry.
class YouTubeAdaptiveFile {
  const YouTubeAdaptiveFile({
    required this.itag,
    required this.url,
    required this.codecs,
    required this.isVideo,
    required this.bandwidth,
    required this.initStart,
    required this.initEnd,
    required this.indexStart,
    required this.indexEnd,
    this.width,
    this.height,
    this.fps,
    this.isDrc = false,
    this.isDefaultAudio = true,
  });

  final int itag;
  final String url;
  final String codecs;
  final bool isVideo;
  final int bandwidth;
  final int initStart;
  final int initEnd;
  final int indexStart;
  final int indexEnd;
  final int? width;
  final int? height;
  final int? fps;

  /// YouTube's "dynamic range compressed" copy of the sound.
  final bool isDrc;

  /// False for a dubbed or described track that is not the video's own.
  final bool isDefaultAudio;

  /// Reads one entry, or null when it lacks anything a playlist needs.
  static YouTubeAdaptiveFile? fromFormat(Map<String, dynamic> f) {
    final url = f['url'];
    final mime = f['mimeType'];
    final itag = f['itag'];
    if (url is! String || mime is! String || itag is! int) return null;
    int? n(Object? v) => v is int ? v : (v is String ? int.tryParse(v) : null);
    final init = f['initRange'];
    final index = f['indexRange'];
    if (init is! Map || index is! Map) return null;
    final initStart = n(init['start']);
    final initEnd = n(init['end']);
    final indexStart = n(index['start']);
    final indexEnd = n(index['end']);
    if (initStart == null || initEnd == null || indexStart == null ||
        indexEnd == null) {
      return null;
    }
    final codecs = RegExp(r'codecs="([^"]+)"').firstMatch(mime)?.group(1);
    if (codecs == null) return null;
    final lower = mime.toLowerCase();
    // Only MP4 can be an HLS fragmented-MP4 segment; WebM cannot.
    if (!lower.startsWith('video/mp4') && !lower.startsWith('audio/mp4')) {
      return null;
    }
    final track = f['audioTrack'];
    return YouTubeAdaptiveFile(
      itag: itag,
      url: url,
      codecs: codecs,
      isVideo: lower.startsWith('video/'),
      bandwidth: n(f['bitrate']) ?? n(f['averageBitrate']) ?? 0,
      initStart: initStart,
      initEnd: initEnd,
      indexStart: indexStart,
      indexEnd: indexEnd,
      width: n(f['width']),
      height: n(f['height']),
      fps: n(f['fps']),
      isDrc: f['isDrc'] == true,
      isDefaultAudio:
          track is! Map || track['audioIsDefault'] != false,
    );
  }
}

/// The renditions to offer: every H.264 picture up to [maxHeight] lines,
/// best first, and the one AAC-LC sound (the video's own, not the
/// compressed-range copy). Null when there is no H.264 picture or no AAC.
///
/// H.264 only: it is what every Apple device decodes in hardware. The VP9
/// and AV1 files YouTube also lists (and its only 4K) are WebM or AV1, which
/// the A12 in the household's Apple TVs does not decode in hardware.
({List<YouTubeAdaptiveFile> video, YouTubeAdaptiveFile audio})?
    chooseHlsRenditions(
  List<Map<String, dynamic>> adaptiveFormats, {
  int maxHeight = 1080,
}) {
  final files = adaptiveFormats
      .map(YouTubeAdaptiveFile.fromFormat)
      .whereType<YouTubeAdaptiveFile>()
      .toList();
  final byHeight = <int, YouTubeAdaptiveFile>{};
  for (final f in files) {
    if (!f.isVideo || !f.codecs.startsWith('avc1')) continue;
    final h = f.height ?? 0;
    if (h <= 0 || h > maxHeight) continue;
    final had = byHeight[h];
    if (had == null || f.bandwidth > had.bandwidth) byHeight[h] = f;
  }
  if (byHeight.isEmpty) return null;
  final video = byHeight.values.toList()
    ..sort((a, b) => (b.height ?? 0).compareTo(a.height ?? 0));

  YouTubeAdaptiveFile? audio;
  int rank(YouTubeAdaptiveFile f) =>
      (f.isDefaultAudio ? 4 : 0) +
      (f.isDrc ? 0 : 2) +
      (f.codecs == 'mp4a.40.2' ? 1 : 0);
  for (final f in files) {
    if (f.isVideo || !f.codecs.startsWith('mp4a')) continue;
    if (audio == null ||
        rank(f) > rank(audio) ||
        (rank(f) == rank(audio) && f.bandwidth > audio.bandwidth)) {
      audio = f;
    }
  }
  if (audio == null) return null;
  return (video: video, audio: audio);
}

/// One media segment of a fragmented MP4 file.
class FragmentRange {
  const FragmentRange(this.offset, this.length, this.seconds);
  final int offset;
  final int length;
  final double seconds;
}

/// Reads an ISO BMFF `sidx` box ([bytes] is the file's `indexRange`, which
/// starts at byte [indexStart] of the file) into the segments it indexes.
///
/// Throws [FormatException] for anything that is not a single-level sidx.
List<FragmentRange> parseSidx(Uint8List bytes, int indexStart) {
  final data = ByteData.sublistView(bytes);
  if (bytes.length < 32) throw const FormatException('sidx too short');
  var p = 0;
  var boxSize = data.getUint32(p);
  final type = ascii.decode(bytes.sublist(4, 8), allowInvalid: true);
  if (type != 'sidx') throw FormatException('expected sidx, found $type');
  p = 8;
  if (boxSize == 1) {
    boxSize = data.getUint64(p);
    p += 8;
  }
  final version = data.getUint8(p);
  p += 4; // version + flags
  p += 4; // reference_ID
  final timescale = data.getUint32(p);
  p += 4;
  if (timescale == 0) throw const FormatException('sidx timescale 0');
  int firstOffset;
  if (version == 0) {
    p += 4; // earliest_presentation_time
    firstOffset = data.getUint32(p);
    p += 4;
  } else {
    p += 8;
    firstOffset = data.getUint64(p);
    p += 8;
  }
  p += 2; // reserved
  final count = data.getUint16(p);
  p += 2;
  if (p + count * 12 > bytes.length) {
    throw const FormatException('sidx truncated');
  }
  // The first segment starts right after the sidx box, plus first_offset.
  var offset = indexStart + boxSize + firstOffset;
  final out = <FragmentRange>[];
  for (var i = 0; i < count; i++) {
    final ref = data.getUint32(p);
    final duration = data.getUint32(p + 4);
    p += 12;
    if (ref & 0x80000000 != 0) {
      throw const FormatException('nested sidx not supported');
    }
    final size = ref & 0x7fffffff;
    out.add(FragmentRange(offset, size, duration / timescale));
    offset += size;
  }
  if (out.isEmpty) throw const FormatException('sidx has no segments');
  return out;
}

/// The media playlist for one file.
String buildMediaPlaylist(YouTubeAdaptiveFile file, List<FragmentRange> parts) {
  final target = parts.map((p) => p.seconds).reduce(math.max).ceil();
  final b = StringBuffer()
    ..writeln('#EXTM3U')
    ..writeln('#EXT-X-VERSION:7')
    ..writeln('#EXT-X-TARGETDURATION:${math.max(1, target)}')
    ..writeln('#EXT-X-MEDIA-SEQUENCE:0')
    ..writeln('#EXT-X-PLAYLIST-TYPE:VOD')
    ..writeln('#EXT-X-INDEPENDENT-SEGMENTS')
    ..writeln('#EXT-X-MAP:URI="${file.url}",'
        'BYTERANGE="${file.initEnd - file.initStart + 1}@${file.initStart}"');
  for (final p in parts) {
    b
      ..writeln('#EXTINF:${p.seconds.toStringAsFixed(3)},')
      ..writeln('#EXT-X-BYTERANGE:${p.length}@${p.offset}')
      ..writeln(file.url);
  }
  b.writeln('#EXT-X-ENDLIST');
  return b.toString();
}

/// The master playlist: one variant per picture, all sharing the sound.
/// [mediaUri] names a file's media playlist.
String buildMasterPlaylist(
  List<YouTubeAdaptiveFile> video,
  YouTubeAdaptiveFile audio,
  String Function(YouTubeAdaptiveFile) mediaUri,
) {
  final b = StringBuffer()
    ..writeln('#EXTM3U')
    ..writeln('#EXT-X-VERSION:7')
    ..writeln('#EXT-X-INDEPENDENT-SEGMENTS')
    ..writeln('#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="aud",NAME="Main",'
        'DEFAULT=YES,AUTOSELECT=YES,URI="${mediaUri(audio)}"');
  for (final v in video) {
    final res = (v.width != null && v.height != null)
        ? ',RESOLUTION=${v.width}x${v.height}'
        : '';
    final rate = v.fps != null ? ',FRAME-RATE=${v.fps!.toStringAsFixed(3)}' : '';
    b
      ..writeln('#EXT-X-STREAM-INF:BANDWIDTH=${v.bandwidth + audio.bandwidth},'
          'CODECS="${v.codecs},${audio.codecs}"$res$rate,AUDIO="aud"')
      ..writeln(mediaUri(v));
  }
  return b.toString();
}

/// Reads [length] bytes of [url] from [start]. Replaceable in tests.
typedef RangeFetcher = Future<Uint8List> Function(
  String url,
  int start,
  int end,
);

/// The whole length of [url] in bytes, or null when the answer does not say.
/// Replaceable in tests.
typedef LengthFetcher = Future<int?> Function(String url);

/// A byte range the server answered with an HTTP status other than 200/206.
class RangeRefusedException extends HttpException {
  RangeRefusedException(this.statusCode, {Uri? uri})
      : super('range $statusCode', uri: uri);

  final int statusCode;

  /// A 4xx: the server will not serve these bytes (YouTube says 403 past
  /// the part of a file it lets this client read). A 5xx is a fault, not a
  /// refusal, and says nothing about whether the file reads to the end.
  bool get isRefusal => statusCode >= 400 && statusCode < 500;
}

/// YouTube would not serve the end of a file, so anything built on it stops
/// part way. [itag] names the file, [statusCode] what YouTube answered.
class YouTubeCutShortException implements Exception {
  const YouTubeCutShortException(this.itag, this.statusCode);
  final int itag;
  final int statusCode;

  @override
  String toString() => 'YouTubeCutShortException(itag $itag, $statusCode)';
}

Future<Uint8List> _httpRange(String url, int start, int end) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
  try {
    final req = await client.getUrl(Uri.parse(url));
    req.headers.set(HttpHeaders.rangeHeader, 'bytes=$start-$end');
    final res = await req.close().timeout(const Duration(seconds: 5));
    if (res.statusCode != 206 && res.statusCode != 200) {
      throw RangeRefusedException(res.statusCode, uri: Uri.parse(url));
    }
    final builder = BytesBuilder(copy: false);
    await for (final chunk in res.timeout(const Duration(seconds: 5))) {
      builder.add(chunk);
      if (builder.length > end - start) break;
    }
    final all = builder.takeBytes();
    return all.length > end - start + 1
        ? Uint8List.sublistView(all, 0, end - start + 1)
        : all;
  } finally {
    client.close(force: true);
  }
}

/// Asks for the first byte only and reads the length from `Content-Range`
/// (`bytes 0-0/7372753`). YouTube does not answer a suffix range
/// (`bytes=-16` is 416), so this is how its length is learned.
Future<int?> _httpLength(String url) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
  try {
    final req = await client.getUrl(Uri.parse(url));
    req.headers.set(HttpHeaders.rangeHeader, 'bytes=0-0');
    final res = await req.close().timeout(const Duration(seconds: 5));
    final range = res.headers.value(HttpHeaders.contentRangeHeader);
    final length = res.headers.contentLength;
    await res.drain<void>().timeout(const Duration(seconds: 5));
    if (res.statusCode == 206 && range != null) {
      final slash = range.lastIndexOf('/');
      return slash < 0 ? null : int.tryParse(range.substring(slash + 1));
    }
    if (res.statusCode == 200) return length >= 0 ? length : null;
    throw RangeRefusedException(res.statusCode, uri: Uri.parse(url));
  } finally {
    client.close(force: true);
  }
}

/// The loopback server that hands AVPlayer the playlists.
///
/// Listens on 127.0.0.1 only, on a port the system picks, and answers only
/// paths under a random token per presentation, so nothing else on the
/// device or the network can read or guess them. It keeps the last
/// [_keep] presentations; YouTube's file addresses expire after about six
/// hours anyway.
class YouTubeHlsBridge {
  YouTubeHlsBridge({RangeFetcher? fetch, LengthFetcher? length})
      : _fetch = fetch ?? _httpRange,
        _length = length ?? _httpLength;

  static final YouTubeHlsBridge instance = YouTubeHlsBridge();

  static const _keep = 6;

  /// How many bytes the end-of-file check asks for.
  static const _tailBytes = 16;
  final RangeFetcher _fetch;
  final LengthFetcher _length;
  HttpServer? _server;
  Future<HttpServer>? _starting;
  final _presentations = <String, _Presentation>{};
  final _random = math.Random.secure();

  /// Publishes [video] + [audio] and returns the master playlist's address.
  ///
  /// The segment index of the best picture and of the sound is read before
  /// this returns, so an address handed back is one whose first rendition
  /// can be written. The other pictures' indexes are read when AVPlayer
  /// first asks for them.
  ///
  /// The last segment of the sound and of the best picture is then asked
  /// for (a few bytes of it). When YouTube refuses either, this throws
  /// [YouTubeCutShortException] instead of handing back a presentation that
  /// would stop part way (see the note at the top of this file). A network
  /// fault on that check is not a refusal: the address is handed back.
  Future<Uri> publish(
    List<YouTubeAdaptiveFile> video,
    YouTubeAdaptiveFile audio,
  ) async {
    final server = await _ensureServer();
    final token = List.generate(16, (_) => _random.nextInt(256))
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    final p = _Presentation(video, audio);
    final indexes = await Future.wait([_index(p, audio), _index(p, video.first)]);
    await Future.wait([
      _lastSegmentReadable(audio, indexes[0]),
      _lastSegmentReadable(video.first, indexes[1]),
    ]);
    _presentations[token] = p;
    while (_presentations.length > _keep) {
      _presentations.remove(_presentations.keys.first);
    }
    return Uri.parse(
      'http://127.0.0.1:${server.port}/yt/$token/master.m3u8',
    );
  }

  /// Stops the server and forgets every presentation (tests).
  Future<void> close() async {
    _presentations.clear();
    final s = _server;
    _server = null;
    _starting = null;
    await s?.close(force: true);
  }

  /// Whether the single file [url] can be read to its last byte: false only
  /// when the server refuses (a 4xx) the first byte or the last few, true
  /// when it serves them and when it could not be told (a network fault, an
  /// address that is not http), so a check that fails never costs a trailer
  /// that would have played. [contentLength] saves asking for the length.
  Future<bool> fileReachesEnd(String url, {int? contentLength}) async {
    try {
      final length = contentLength ?? await _length(url);
      if (length == null || length <= 0) return true;
      await _fetch(url, math.max(0, length - _tailBytes), length - 1);
      return true;
    } on RangeRefusedException catch (e) {
      return !e.isRefusal;
    } catch (_) {
      return true;
    }
  }

  /// Throws [YouTubeCutShortException] when the last of [parts] is refused.
  Future<void> _lastSegmentReadable(
    YouTubeAdaptiveFile f,
    List<FragmentRange> parts,
  ) async {
    final last = parts.last;
    final end = last.offset + last.length - 1;
    try {
      await _fetch(f.url, math.max(last.offset, end - _tailBytes + 1), end);
    } on RangeRefusedException catch (e) {
      if (e.isRefusal) throw YouTubeCutShortException(f.itag, e.statusCode);
    } catch (_) {
      // Could not be told; the player's own stall watch covers it.
    }
  }

  /// A failed read is forgotten, so AVPlayer's next request tries again.
  Future<List<FragmentRange>> _index(_Presentation p, YouTubeAdaptiveFile f) =>
      p.index[f.itag] ??= () async {
        try {
          final bytes = await _fetch(f.url, f.indexStart, f.indexEnd);
          return parseSidx(bytes, f.indexStart);
        } catch (_) {
          p.index.remove(f.itag);
          rethrow;
        }
      }();

  Future<String> _media(_Presentation p, YouTubeAdaptiveFile f) async =>
      buildMediaPlaylist(f, await _index(p, f));

  Future<HttpServer> _ensureServer() {
    final s = _server;
    if (s != null) return Future.value(s);
    return _starting ??= () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen(_handle, onError: (_) {});
      _server = server;
      return server;
    }();
  }

  Future<void> _handle(HttpRequest req) async {
    final res = req.response;
    try {
      final seg = req.uri.pathSegments;
      final p = seg.length == 3 && seg[0] == 'yt'
          ? _presentations[seg[1]]
          : null;
      String? body;
      if (p != null) {
        if (seg[2] == 'master.m3u8') {
          body = buildMasterPlaylist(p.video, p.audio, (f) => '${f.itag}.m3u8');
        } else {
          final itag = int.tryParse(seg[2].replaceFirst('.m3u8', ''));
          final file = [...p.video, p.audio]
              .where((f) => f.itag == itag)
              .firstOrNull;
          if (file != null) body = await _media(p, file);
        }
      }
      if (body == null) {
        res.statusCode = HttpStatus.notFound;
      } else {
        res.headers.contentType =
            ContentType('application', 'vnd.apple.mpegurl', charset: 'utf-8');
        res.write(body);
      }
    } catch (_) {
      res.statusCode = HttpStatus.badGateway;
    }
    await res.close();
  }
}

class _Presentation {
  _Presentation(this.video, this.audio);
  final List<YouTubeAdaptiveFile> video;
  final YouTubeAdaptiveFile audio;
  final index = <int, Future<List<FragmentRange>>>{};
}
