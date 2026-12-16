import 'dart:async';
import 'dart:collection';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../data/models/trickplay_info.dart';
import '../util/memory_pressure.dart';
import '../util/mtv_probe.dart';
import '../util/scoped_redirects_http.dart';
import 'scrub_still_source.dart';

/// Builds the URL of sprite sheet [imageIndex] for the item being played, or
/// null when this item cannot address that sheet.
///
/// A callback rather than a client plus an item id, so this file never has to
/// know which server type is in use: both `JellyfinImageApi` and
/// `EmbyImageApi` already implement `getTrickplayTileImageUrl`
/// (`packages/server_core/lib/src/api/image_api.dart:43`) and the host closes
/// over whichever one it has.
typedef TrickplaySheetUrlBuilder = String? Function(int imageIndex);

/// Fetches one sprite sheet. Returns null on any failure; never throws.
///
/// Injected so a test can COUNT fetches. That is the only way to prove the
/// sheet cache works: an assertion that a picture came back passes just as
/// well when every scrub tick re-downloads the same 3200x1340 JPEG.
typedef TrickplaySheetFetcher =
    Future<Uint8List?> Function(String url, Map<String, String> headers);

/// How many decoded sheets to hold. One stock Jellyfin sheet is a 10x10 grid,
/// so at the shipped 10 s interval it covers about sixteen minutes; three
/// covers a scan of nearly an hour without a refetch. Measured on this
/// household's server 2026-09-14: `<trickplay folder>/09/09bc...`
/// holds `0.jpg` through `7.jpg` in a single `320 - 10x10` directory, and
/// `file 0.jpg` reports 3200x1340, so one decoded sheet is a few megabytes of
/// texture. Unbounded growth across a feature film is not affordable.
const int kTrickplaySheetCacheSize = 3;

Future<Uint8List?> _httpGetSheet(
  String url,
  Map<String, String> headers,
) async {
  try {
    // Redirects by hand, so the token headers never leave the server's
    // origin (privacy audit 2026-11-15).
    final client = http.Client();
    final http.Response response;
    try {
      response = await getWithScopedRedirects(
        client,
        Uri.parse(url),
        headers: headers,
      );
    } finally {
      client.close();
    }
    if (response.statusCode != 200) {
      // The one place the server's answer is visible. 404 is "no sheet at
      // this index" (an item with no trickplay never gets here: its manifest
      // is empty and `canProvideStills` is false); 401 is the token.
      if (mtvProbes) {
        mtvProbe(
          'MTV-TRICKPLAY http status=${response.statusCode} '
          'url=${mtvRedactUrl(url)}',
        );
      }
      return null;
    }
    final bytes = response.bodyBytes;
    return bytes.isEmpty ? null : bytes;
  } catch (e) {
    if (mtvProbes) {
      mtvProbe('MTV-TRICKPLAY http error=${e.runtimeType} url=${mtvRedactUrl(url)}');
    }
    return null;
  }
}

/// [ScrubStillSource] over Jellyfin's trickplay sprite sheets.
///
/// **Why this exists.** The Apple TV hosts get their scrub picture from the
/// engine's own segment cache (`AppleTvScrubStills`), and that source reports
/// `canProvideStills == false` whenever there is no native session with a
/// segment cache -- which is every playback that runs on the software path.
/// the owner photographed exactly that on 2026-09-14: a held scan on a recording
/// drew its moving time label over a frozen frame and no picture at all.
///
/// **Why it is a fallback and not a replacement.** The engine's still is the
/// actual decoded frame at that instant; a tile is up to `Interval / 2` away
/// from where the viewer is pointing. So the engine wins wherever it answers.
///
/// **What it cannot do.** Live television has no tiles and never will: the
/// content did not exist when extraction would have run. And coverage is thin
/// even for files. Measured on this household's server 2026-09-14 over
/// `ssh <server>`: `find <trickplay folder> -mindepth 2 -maxdepth
/// 2 -type d | wc -l` returned 29, against 1708 video files under
/// `/mnt/pve/library/media` and 20 under `/mnt/pve/library/dvr/recordings`.
/// So this draws a picture on a small minority of items today and must fail
/// as quietly as a miss from the engine does.
///
/// **The scrub path never waits on the network.** [stillAt] answers out of the
/// decoded-sheet cache or returns null immediately, starting the fetch behind
/// itself. A sheet that lands afterwards fires [sheetArrived] so the host can
/// ask again -- without that, a sheet arriving after a grab latched would
/// never be drawn, because `ScrubStillController.moveTo` is only reached from
/// a scan tick and the ticks stop when the grab latches
/// (`transport_scan.dart`, `holdCadence` = 200 ms).
class TrickplayScrubStills implements ScrubStillSource {
  TrickplayScrubStills({
    required this.info,
    required TrickplaySheetUrlBuilder sheetUrl,
    this.headers = const <String, String>{},
    this.duration = Duration.zero,
    TrickplaySheetFetcher? fetch,
    this.cacheSize = kTrickplaySheetCacheSize,
    MemoryPressure? memoryPressure,
  }) : _sheetUrl = sheetUrl,
       _fetch = fetch,
       _memory = memoryPressure ?? MemoryPressure.instance {
    _memoryShedSub = _memory.sheds.listen((_) => _shed());
  }

  /// The item's trickplay metadata, or null when the server published none.
  /// Null is the ordinary case and is what makes [canProvideStills] false.
  final TrickplayInfo? info;

  /// Headers every sheet request carries. `serverImageHeaders` plus the
  /// `Authorization: MediaBrowser Token="..."` scheme, which is not optional:
  /// the note on the household's server records that Jellyfin 12 rejects both
  /// the `api_key=` query parameter and the `X-Emby-Token` header.
  final Map<String, String> headers;

  /// How many decoded sheets to keep while memory is not short.
  final int cacheSize;

  /// How many decoded sheets to keep while memory is short: the one the
  /// scan is on. Fix F7 of `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md`
  /// (row I12). A sheet decodes to a 3200x1340 texture, so three are about
  /// 51 MB, held exactly when a scrub is also filling the engine's own
  /// buffers. Dropping the other two costs a refetch if the scan goes back
  /// to them.
  static const int constrainedCacheSize = 1;

  final MemoryPressure _memory;
  StreamSubscription<MemoryShed>? _memoryShedSub;

  /// [cacheSize], or [constrainedCacheSize] while
  /// [MemoryPressure.isConstrained] (the ten minutes after a warning).
  int get _effectiveCacheSize => _memory.isConstrained
      ? math.min(cacheSize, constrainedCacheSize)
      : cacheSize;

  /// The item's length, used only to clamp the tail.
  ///
  /// Mutable because the host builds this when the item resolves and the
  /// engine reports the duration on its own schedule.
  Duration duration;

  final TrickplaySheetUrlBuilder _sheetUrl;
  final TrickplaySheetFetcher? _fetch;

  /// Decoded sheets, least recently used first (insertion order is the LRU
  /// order because a hit re-inserts).
  final LinkedHashMap<int, ui.Image> _sheets = LinkedHashMap<int, ui.Image>();
  final Set<int> _inFlight = <int>{};

  /// Sheet indexes that failed. Remembered so a dead sheet is not retried on
  /// every one of the 200 ms hold ticks, which would be a request storm
  /// against the server for a picture that is never coming.
  final Set<int> _failed = <int>{};

  final _SheetNotifier _sheetArrived = _SheetNotifier();
  bool _disposed = false;

  /// The sheet the last cache hit came from, so a hit is written down once
  /// per sheet change rather than five times a second for the whole scan.
  int? _lastHitSheet;

  /// The sheet last reported as still downloading or already failed, for
  /// the same reason.
  int? _lastWaitSheet;

  /// Fires when a sheet has been fetched and decoded, so the host can re-ask
  /// for the still it has already asked for once and been told null.
  Listenable get sheetArrived => _sheetArrived;

  /// Sheet indexes fetched so far, for tests.
  @visibleForTesting
  List<int> get cachedSheetIndexes => _sheets.keys.toList(growable: false);

  /// Whether a sheet is still being fetched or decoded, for tests. A decode
  /// is engine work on another thread: it is over when it is over, not after
  /// some number of event-loop turns, so a test waits for THIS to turn false.
  @visibleForTesting
  bool get debugSheetInFlight => _inFlight.isNotEmpty;

  /// Test seam. The host builds its source inside `initState`, so a widget
  /// test that drives the whole screen has nowhere to pass a fetcher in.
  /// Null means the real network.
  @visibleForTesting
  static TrickplaySheetFetcher? debugFetcherOverride;

  @override
  bool get canProvideStills {
    final i = info;
    return i != null && i.isValid;
  }

  @override
  Future<Uint8List?> stillAt(Duration position) async {
    final i = info;
    if (_disposed || i == null || !i.isValid) return null;
    final resolution = i.resolveTile(_clamp(position));
    final index = resolution.imageIndex;
    if (index < 0) return null;

    final cached = _sheets.remove(index);
    if (cached != null) {
      // Re-insert so the most recently used sheet is last and eviction takes
      // from the far end of the scan.
      _sheets[index] = cached;
      if (mtvProbes && _lastHitSheet != index) {
        _lastHitSheet = index;
        mtvProbe(
          'MTV-TRICKPLAY hit sheet=$index pos=${position.inMilliseconds} '
          'cached=${_sheets.keys.toList()}',
        );
      }
      return _crop(cached, resolution, index);
    }

    _requestSheet(index, position);
    // NOT `await`: a scrub that waits on a 3 MB sheet stops answering the
    // arrows, and the viewer's input is the thing that must never lag.
    return null;
  }

  /// Keeps a position on a thumbnail that exists.
  ///
  /// Measured 2026-09-14: Jellyfin pads the LAST sheet out to the full grid,
  /// so `file 0.jpg`, `6.jpg` and `7.jpg` of an 8-sheet item all reported
  /// 3200x1340. An index past the real thumbnail count therefore lands on a
  /// real but EMPTY cell rather than failing, and a blank rectangle is worse
  /// than no picture. `video_player_screen.dart:5451-5453` clamps the same way
  /// for the same reason.
  Duration _clamp(Duration position) {
    if (position < Duration.zero) return Duration.zero;
    if (duration > Duration.zero && position >= duration) {
      return Duration(milliseconds: duration.inMilliseconds - 1);
    }
    return position;
  }

  void _requestSheet(int index, Duration position) {
    if (_disposed) return;
    if (_inFlight.contains(index) || _failed.contains(index)) {
      // "late" is a sheet still on its way: the still asked for now will be
      // answered by the `sheetArrived` re-poke once it lands. "dead" is a
      // sheet that already failed and will not be asked for again.
      if (mtvProbes && _lastWaitSheet != index) {
        _lastWaitSheet = index;
        mtvProbe(
          'MTV-TRICKPLAY ${_inFlight.contains(index) ? 'late' : 'dead'} '
          'sheet=$index pos=${position.inMilliseconds}',
        );
      }
      return;
    }
    final url = _sheetUrl(index);
    if (url == null || url.isEmpty) {
      if (mtvProbes) mtvProbe('MTV-TRICKPLAY no-url sheet=$index');
      _failed.add(index);
      return;
    }
    _inFlight.add(index);
    if (mtvProbes) {
      mtvProbe(
        'MTV-TRICKPLAY fetch sheet=$index pos=${position.inMilliseconds} '
        'url=${mtvRedactUrl(url)} inFlight=${_inFlight.length}',
      );
    }
    unawaited(_loadSheet(index, url));
  }

  Future<void> _loadSheet(int index, String url) async {
    ui.Image? decoded;
    var byteCount = 0;
    final clock = Stopwatch()..start();
    try {
      final fetch = _fetch ?? debugFetcherOverride ?? _httpGetSheet;
      final bytes = await fetch(url, headers);
      byteCount = bytes?.length ?? 0;
      if (bytes != null && bytes.isNotEmpty) decoded = await _decode(bytes);
    } catch (_) {
      decoded = null;
    }
    _inFlight.remove(index);
    if (_disposed) {
      decoded?.dispose();
      return;
    }
    if (decoded == null) {
      if (mtvProbes) {
        mtvProbe(
          'MTV-TRICKPLAY failed sheet=$index bytes=$byteCount '
          'ms=${clock.elapsedMilliseconds}',
        );
      }
      _failed.add(index);
      return;
    }
    _store(index, decoded);
    if (mtvProbes) {
      mtvProbe(
        'MTV-TRICKPLAY arrived sheet=$index bytes=$byteCount '
        'ms=${clock.elapsedMilliseconds} '
        'size=${decoded.width}x${decoded.height} cached=${_sheets.keys.toList()}',
      );
    }
    _sheetArrived.notify();
  }

  Future<ui.Image> _decode(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    try {
      final frame = await codec.getNextFrame();
      return frame.image;
    } finally {
      codec.dispose();
    }
  }

  void _store(int index, ui.Image image) {
    _sheets.remove(index)?.dispose();
    _sheets[index] = image;
    _trimTo(_effectiveCacheSize);
  }

  /// Disposes the least recently used sheets until [limit] are left.
  void _trimTo(int limit) {
    while (_sheets.length > limit && _sheets.isNotEmpty) {
      final oldest = _sheets.keys.first;
      _sheets.remove(oldest)?.dispose();
    }
  }

  /// A memory warning: keep only the sheet used last.
  void _shed() {
    if (_disposed) return;
    final before = _sheets.length;
    _trimTo(constrainedCacheSize);
    if (mtvProbes) {
      mtvProbe('MTV-TRICKPLAY shed sheets=$before -> ${_sheets.length}');
    }
  }

  /// One thumbnail out of the sheet, as PNG bytes.
  ///
  /// PNG rather than JPEG because `dart:ui` encodes nothing else, and both
  /// draw sites take encoded bytes through `Image.memory`
  /// (`scan_picture_overlay.dart:108`, `live_playback_overlay.dart:2186`), so
  /// keeping the `Future<Uint8List?>` contract costs the overlay no change.
  Future<Uint8List?> _crop(
    ui.Image sheet,
    TrickplayTileResolution res,
    int index,
  ) async {
    final width = res.thumbWidth.round();
    final height = res.thumbHeight.round();
    if (width <= 0 || height <= 0) return null;
    final source = res.sourceRect;
    // A sheet smaller than its metadata claims would otherwise be cropped
    // into transparent space, which draws as a hole in the frame.
    if (source.right > sheet.width + 0.5 ||
        source.bottom > sheet.height + 0.5 ||
        source.left < -0.5 ||
        source.top < -0.5) {
      if (mtvProbes) {
        mtvProbe(
          'MTV-TRICKPLAY crop-outside sheet=$index cell=$source '
          'sheetSize=${sheet.width}x${sheet.height}',
        );
      }
      return null;
    }
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder).drawImageRect(
      sheet,
      source,
      ui.Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
      ui.Paint(),
    );
    final picture = recorder.endRecording();
    try {
      final image = await picture.toImage(width, height);
      try {
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        if (data == null) return null;
        return data.buffer.asUint8List();
      } finally {
        image.dispose();
      }
    } catch (_) {
      return null;
    } finally {
      picture.dispose();
    }
  }

  void dispose() {
    _disposed = true;
    _memoryShedSub?.cancel();
    _memoryShedSub = null;
    for (final image in _sheets.values) {
      image.dispose();
    }
    _sheets.clear();
    _inFlight.clear();
    _failed.clear();
    _sheetArrived.dispose();
  }
}

class _SheetNotifier extends ChangeNotifier {
  void notify() => notifyListeners();
}

/// Two still sources, the first one preferred.
///
/// [primary] is the engine, whose picture is the actual decoded frame at that
/// instant; [fallback] is trickplay, whose tile is up to `Interval / 2` away.
/// So the engine is asked first and trickplay only answers where the engine
/// cannot.
///
/// Capability is evaluated PER CALL, never cached: the engine's
/// `supportsScrubStills` is rewritten on every state event
/// (`appletv_backend.dart:299`) and forced false on teardown (`:319`), so a
/// composite that decided once at construction would be wrong within a
/// second of a route change.
class PreferredScrubStills implements ScrubStillSource {
  PreferredScrubStills({required this.primary, this.fallback});

  final ScrubStillSource primary;

  /// Replaced as items change, so the one [ScrubStillController] built in
  /// `initState` survives a whole queue.
  ScrubStillSource? fallback;

  @override
  bool get canProvideStills =>
      primary.canProvideStills || (fallback?.canProvideStills ?? false);

  @override
  Future<Uint8List?> stillAt(Duration position) async {
    if (primary.canProvideStills) {
      final bytes = await primary.stillAt(position);
      if (bytes != null) return bytes;
    }
    final second = fallback;
    if (second == null || !second.canProvideStills) return null;
    return second.stillAt(position);
  }
}
