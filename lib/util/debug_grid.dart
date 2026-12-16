// DIAGNOSTIC ONLY. NEVER IN A RELEASE.
//
// The test remote's `/grid` endpoint: up to three more moving pictures over
// the big one, with no grid UI, to measure what each costs the Apple TV
// (the server scripts the design notes, section 11,
// Phase 0). Reachable only from lib/util/debug_remote_server.dart's request
// handler, which a release build compiles away with the rest of the remote;
// the native engines (AppleTvDiagGridChannel) are compiled only into the
// profile build that carries the remote (MOONTV_DIAG_GRID, build-tvos.sh,
// with a binary check either way).
//
//   /grid?slot=1&channelId=<id>&name=KAAA&rendition=full|remux|540|converted&lowres=0|1
//   /grid?slot=1&close=1        /grid?closeAll=1        /grid?status=1
//
// rendition: `full` asks for what the big picture asks for (the raw stream,
// the engine decodes it); `540` asks the server for H.264 at 960 x 540 and
// 1.5 Mbit/s, the tile rendition the design proposes; `converted` is today's
// small-picture conversion (H.264, 4 Mbit/s, full size). lowres=1 asks the
// engine's software decoder for a half-size decode (MPEG-2 antenna only).
//
// Each slot's stream is a real lease hold, so the tuner count, the journal
// of opens and every close behave exactly as for the small picture.
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import '../playback/appletv_backend.dart';
import '../playback/live_stream_lease.dart';
import '../playback/two_pictures/two_pictures_policy.dart';
import 'mtv_probe.dart';

const MethodChannel _grid = MethodChannel('moonfin/diag_grid');

class _GridSlot {
  _GridSlot(this.handle, this.rendition);
  final LiveStreamLeaseHandle handle;
  final String rendition;
}

final Map<int, _GridSlot> _slots = <int, _GridSlot>{};

/// The 540 rendition's ask: Jellyfin's dynamic HLS honours MaxWidth and
/// MaxHeight on the transcode URL it hands back.
String gridSmallRenditionUrl(String url) {
  final uri = Uri.parse(url);
  final q = Map<String, String>.of(uri.queryParameters);
  q['MaxWidth'] = '960';
  q['MaxHeight'] = '540';
  return uri.replace(queryParameters: q).toString();
}

Future<void> handleDebugGrid(HttpRequest req) async {
  final q = req.uri.queryParameters;
  String answer;
  try {
    if (q['status'] == '1') {
      answer = '${await _grid.invokeMethod<String>('status')} '
          'lease=${_slots.keys.map((s) => 'g$s:${_slots[s]!.rendition}').join(',')}';
    } else if (q['closeAll'] == '1') {
      for (final slot in _slots.keys.toList()) {
        await _closeSlot(slot);
      }
      answer = 'ok closed all';
    } else {
      final slot = int.tryParse(q['slot'] ?? '') ?? 0;
      if (slot < 1 || slot > 3) {
        answer = 'usage: /grid?slot=1..3&channelId=..&rendition=full|540|converted&lowres=0|1';
      } else if (q['close'] == '1') {
        await _closeSlot(slot);
        answer = 'ok closed g$slot';
      } else {
        answer = await _openSlot(
          slot,
          channelId: q['channelId'] ?? '',
          name: q['name'] ?? '',
          rendition: q['rendition'] ?? 'full',
          lowres: int.tryParse(q['lowres'] ?? '0') ?? 0,
          // The channel's startup cushion in seconds (CALM! TV: 8, what the
          // full-screen payload carries); absent = the engine's own start.
          // The remote builds a bare item, so the caller names it.
          liveStartupCushionSeconds: double.tryParse(q['cushion'] ?? ''),
        );
      }
    }
  } catch (e) {
    answer = 'grid error: $e';
  }
  mtvProbe('MTV-GRID remote ${req.uri.query} -> $answer');
  req.response.write(answer);
  await req.response.close();
}

Future<String> _openSlot(
  int slot, {
  required String channelId,
  required String name,
  required String rendition,
  required int lowres,
  double? liveStartupCushionSeconds,
}) async {
  if (channelId.isEmpty) return 'no channelId';
  await _closeSlot(slot);
  final lease = GetIt.instance<LiveStreamLease>();
  final resolver = GetIt.instance<MediaStreamResolver>();
  final client = GetIt.instance<MediaServerClient>();
  final converted = rendition == 'converted';
  final small = rendition == '540';
  // What the big picture plays for an internet channel once its direct path
  // fails (PlaybackManager's fallback): Jellyfin's HLS of the stream, codecs
  // copied, no bitrate cap. The direct path of a pluto-proxy channel is the
  // server's own loopback and 404s from the TV (finding, 2026-10-30).
  final remux = rendition == 'remux';
  final item = AggregatedItem(
    id: channelId,
    serverId: client.baseUrl,
    rawData: <String, dynamic>{
      'Id': channelId,
      'Name': name.isEmpty ? channelId : name,
      'Type': 'TvChannel',
    },
  );
  // The device profile the big picture sends (PlaybackManager): without it
  // Jellyfin answers an M3U channel with its upstream path and no managed
  // live stream (measured 2026-10-30 run4: a pluto-proxy gate URL on the
  // server's own loopback, rebased to the server, 404, a black slot).
  final forceTranscode = converted || small || remux;
  final profile = GetIt.instance.isRegistered<AppleTvBackend>()
      ? GetIt.instance<AppleTvBackend>().getDeviceProfile(
          useProgressiveTranscode: forceTranscode,
        )
      : null;
  final handle = await lease.acquire(
    channelId: channelId,
    channelName: name.isEmpty ? channelId : name,
    purpose: LiveStreamPurpose('Grid picture $slot'),
    open: () => resolver.resolve(
      item,
      deviceProfile: profile,
      maxStreamingBitrate: converted
          ? TwoPicturesPolicy.convertedMaxBitrate
          : (small ? 1500000 : null),
      enableDirectPlay: !forceTranscode,
      enableDirectStream: !forceTranscode,
      enableTranscoding: true,
    ),
  );
  final r = handle.resolution;
  final url = small ? gridSmallRenditionUrl(r.streamUrl) : r.streamUrl;
  _slots[slot] = _GridSlot(handle, rendition);
  mtvProbe('MTV-GRID resolved g$slot channel=${name.isEmpty ? channelId : name} '
      'rendition=$rendition method=${r.playMethod.name} '
      'joined=${handle.joinedExistingStream} pic=g$slot');
  final answer = await _grid.invokeMethod<String>('open', <String, Object?>{
    'slot': slot,
    'url': url,
    if (r.requestHeaders.isNotEmpty) 'headers': r.requestHeaders,
    'lowres': lowres,
    'label': '${name.isEmpty ? channelId : name}/$rendition${lowres > 0 ? '/lowres$lowres' : ''}',
    'liveStartupCushionSeconds': ?liveStartupCushionSeconds,
  });
  return '${answer ?? 'no answer'} method=${r.playMethod.name}';
}

Future<void> _closeSlot(int slot) async {
  final held = _slots.remove(slot);
  try {
    await _grid.invokeMethod<String>('close', <String, Object?>{'slot': slot});
  } on MissingPluginException {
    // A build without the native grid: nothing to stop.
  }
  if (held == null) return;
  if (held.rendition != 'full' &&
      GetIt.instance.isRegistered<PlayerService>()) {
    try {
      await GetIt.instance<PlayerService>().stopTranscoding(
        held.handle.resolution,
      );
    } catch (_) {}
  }
  await held.handle.release();
}
