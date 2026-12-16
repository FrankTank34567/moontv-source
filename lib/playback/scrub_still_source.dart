import 'dart:async';

import '../util/mtv_probe.dart';

import 'package:flutter/foundation.dart';

/// A source of single still pictures at arbitrary points in the buffer the
/// player is already holding.
///
/// On Apple TV this is `AetherEngine.scrubThumbnail(atSeconds:)`, which
/// decodes from segment bytes ALREADY resident in the engine's own cache. It
/// opens no second connection, issues no seek, and restarts no producer, so
/// it is the only way to get a picture of some other moment without
/// disturbing the picture on screen. Verified in the engine source
/// 2026-09-13 (`AetherEngine+ScrubThumbnail.swift`,
/// `AetherEngine+Live.swift`, `HLSVideoEngine.scrubThumbnailSource`).
///
/// For LIVE television this is the only image there is. Jellyfin's trickplay
/// tiles are generated for library items after the fact; live content did not
/// exist until now, so no tile can exist for it.
///
/// The rest of that paragraph is kept verbatim because it is the premise the
/// Apple TV scrub picture was designed on, and because it has since been
/// overtaken. It read: "Measured on the household's own server 2026-09-13: 15
/// items have tiles, every one of them a file under `/media`, and not one of
/// the DVR recordings under `/dvr/recordings` has any. So even recorded
/// television here falls back to this path."
///
/// For RECORDINGS that is now inverted. Re-measured 2026-09-14 at 19:34 local time
/// over `ssh <server>` then a shell in the container, against the snapshot
/// `jellyfin.db.bak-20260914-145326` opened read-only so nothing on the live
/// box was touched:
///   `select distinct b.Path from TrickplayInfos t join BaseItems b on
///    b.Id = t.ItemId`  ->  35 items, 20 under `/dvr/recordings`, 15 under
///    `/media`.
///   `find /dvr/recordings -type f \( -name '*.ts' -o -name '*.mkv' -o
///    -name '*.mp4' \) | wc -l`  ->  20.
/// Twenty tiled recordings against twenty recording files: the counts match,
/// so extraction has reached the DVR. Caveat, because the two numbers do not
/// line up perfectly: `find <trickplay folder> -mindepth 2
/// -maxdepth 2 -type d | wc -l` returned 29 at 19:34, fewer than the 35 rows
/// in the 14:53 snapshot, and I did not establish why. Treat 29 to 35 as the
/// range rather than 35 as a floor.
///
/// Library coverage is still thin, and that is the counterweight: the same
/// `find` over `/mnt/pve/library/media` for `*.mkv`, `*.mp4` and `*.avi`
/// returned 1722 files against those 15 tiled items.
///
/// Re-measured 2026-10-04 over the API: 160 of 163 DVR items and 1969 of the
/// 1972 items in trickplay-enabled libraries have sheets. The three without
/// were all recorded AFTER that day's 03:00 run of "Generate Trickplay
/// Images", which is the only time sheets are made (the libraries do not
/// extract during the scan that follows a recording). So a recording watched
/// the day it was made has no tiles, and on it this source is the only
/// picture there is, exactly as for live television.
///
/// So live television still has only this source, which is why it stays the
/// primary everywhere. But a recording or a film can now often be served by
/// `TrickplayScrubStills` on a route that has no native session to decode a
/// frame from -- see `PreferredScrubStills`.
abstract class ScrubStillSource {
  /// True when the player can serve stills at all: a native session is up and
  /// its segment cache exists. False on any other route, and before load.
  /// This reports CAPABILITY, not per-position availability -- a null from
  /// [stillAt] for a position the cache has evicted or not yet produced is
  /// normal and expected.
  bool get canProvideStills;

  /// Encoded image bytes (JPEG) for [position] on the player's own axis, or
  /// null when there is no picture there. Never throws.
  Future<Uint8List?> stillAt(Duration position);
}

/// How many misses in a row a held picture survives before it is taken down.
///
/// A held scan asks for a still every 200 ms (`TransportScanner.holdCadence`),
/// so five is one second of the source saying "nothing there". One or two
/// misses are the ordinary gaps the keep-the-last-picture rule exists for: a
/// trickplay sheet still downloading, a segment boundary the engine has not
/// reached. Five in a row is the scan having LEFT the stretch any source can
/// picture, and from there the held frame is a lie that gets worse by 256 s
/// every second at the top scan speed.
///
/// Measured on an Apple TV, report of 2026-10-04 20:54 (item
/// 159361a4, a 3.5 h recording made that afternoon, no trickplay sheets yet):
/// `[FrameDecode] Opened` lines, which are the engine decoding a still, come
/// in bursts while the scan is within about a minute of the parked playhead
/// (the engine's `forwardWindowSegments` of produced segments) and stop
/// entirely once a 64x or 256x scan has run past it -- not one decode between
/// 20:54:44 and 20:55:02 while the marker travelled 685 s to 906 s. Every one
/// of those ticks was a miss, the controller kept the picture from 20:54:44,
/// and the viewer saw "the previews don't keep up ... then they freeze".
const int kScrubStillMissesBeforeBlank = 5;

/// What the overlay draws while the picture is held.
@immutable
class ScrubStill {
  const ScrubStill({
    required this.position,
    this.bytes,
    this.imageAt,
    this.expectImage = false,
  });

  /// Where the scrub is. Always meaningful, image or no image: this is what
  /// the time readout and the timeline marker are drawn from.
  final Duration position;

  /// The still for (approximately) [imageAt], or null when none could be
  /// obtained. Rendered with `gaplessPlayback`, so the previous still stays
  /// on screen while the next one decodes instead of blinking.
  final Uint8List? bytes;

  /// The moment [bytes] is a picture OF. Equal to [position] the instant a
  /// still lands and left behind as the scrub moves on across misses; null
  /// when there is no picture. Published so a host can tell "a picture of
  /// where I am pointing" from "the last picture that resolved", which the
  /// bytes alone cannot.
  final Duration? imageAt;

  /// True when the source says it can serve stills, so a missing [bytes] is a
  /// gap worth waiting through rather than a permanent no. False means the
  /// host should show the time alone and never a placeholder frame.
  final bool expectImage;

  /// True when there is an actual picture to draw.
  bool get hasImage => bytes != null;

  /// How far the held picture is from where the scrub points, or null with no
  /// picture. Zero the instant a still lands.
  Duration? get imageAge {
    final at = imageAt;
    if (bytes == null || at == null) return null;
    return (position - at).abs();
  }

  @override
  bool operator ==(Object other) =>
      other is ScrubStill &&
      other.position == position &&
      identical(other.bytes, bytes) &&
      other.imageAt == imageAt &&
      other.expectImage == expectImage;

  @override
  int get hashCode =>
      Object.hash(position, identityHashCode(bytes), imageAt, expectImage);

  @override
  String toString() => 'ScrubStill(${position.inSeconds}s '
      '${bytes == null ? 'no image' : '${bytes!.length}B of ${imageAt?.inSeconds}s'} '
      'expect=$expectImage)';
}

/// Drives a [ScrubStillSource] from a moving scrub position.
///
/// Requests are COALESCED the same way the engine coalesces its own restarts:
/// one decode in flight and at most one pending, newest wins. A scrub that
/// moves faster than the decoder simply shows fewer pictures; it never builds
/// a queue of stale ones, and it never shows a still older than the last one
/// it asked for.
///
/// The last good image is KEPT across a miss. While scanning past a stretch
/// the cache no longer holds, the viewer sees the last picture that did
/// resolve rather than the frame blanking, which is the gentler failure and
/// the one TIVO-DESIGN-PRINCIPLES section 7 rule 4 asks for.
///
/// That keeping is BOUNDED since 2026-10-04: after [missesBeforeBlank] misses
/// in a row the picture is taken down and the overlay draws the time alone,
/// the same shape it draws when no source can picture this item at all. A
/// picture that is of a moment minutes away from the marker is not the
/// gentler failure; it is the frozen preview the owner reported. The next still
/// that does resolve puts a picture back.
class ScrubStillController extends ValueNotifier<ScrubStill> {
  ScrubStillController(
    this._source, {
    this.missesBeforeBlank = kScrubStillMissesBeforeBlank,
  }) : super(const ScrubStill(position: Duration.zero));

  final ScrubStillSource _source;

  /// How many consecutive misses the held picture survives. See
  /// [kScrubStillMissesBeforeBlank]; a test passes a smaller number.
  final int missesBeforeBlank;

  bool _busy = false;
  Duration? _pending;
  Duration? _inFlight;
  bool _disposed = false;
  int _missStreak = 0;
  bool _offProbed = false;

  /// True while a decode is outstanding. For tests.
  @visibleForTesting
  bool get isBusy => _busy;

  /// Misses since the last picture that resolved. For tests.
  @visibleForTesting
  int get missStreak => _missStreak;

  /// Move the scrub to [position]. Publishes the new position immediately, so
  /// the timeline and the time readout never lag the viewer's input, and asks
  /// the source for a picture behind it.
  void moveTo(Duration position) {
    if (_disposed) return;
    final expect = _source.canProvideStills;
    value = ScrubStill(
      position: position,
      bytes: value.bytes,
      imageAt: value.imageAt,
      expectImage: expect,
    );
    if (!expect) {
      // Once per stretch of "off", not five times a second for the whole
      // scan: the report holds 2000 lines and a scan already writes plenty.
      if (!_offProbed) _probe('off', position, null, null);
      _offProbed = true;
      return;
    }
    _offProbed = false;
    _pending = position;
    if (!_busy) unawaited(_drain());
  }

  /// One line per still decision, for the verification harness and for the
  /// report a viewer uploads from the television.
  ///
  /// The harness can drive a held scan and read the transport back, but it had
  /// no way to see whether a PICTURE was actually on screen, which is the whole
  /// point of the feature. It reported that honestly rather than guessing:
  /// "whether a picture was on screen during the hold CANNOT BE SEEN FROM
  /// HERE", and named this exact call site. That gap is how the scrub tile
  /// shipped clipped to a quarter of its height with a green test.
  ///
  /// It is also how the report of 2026-10-04 20:54 could show fifteen seeks
  /// landing correctly and NOTHING about the preview path: this probe went
  /// through `debugPrint`, which reaches the device console and not the
  /// report. It now goes through [mtvProbe], whose sink is the report.
  ///
  /// `off` means the source says it has nothing for this item, which is a
  /// legitimate state and not a failure: the overlay then draws its time-only
  /// shape. `miss` means it was asked and had no picture at that position.
  /// `blank` is the miss that took the held picture down. `got` means a
  /// picture was published. `ms` is the source's own answer time.
  ///
  /// Guarded rather than a plain call because this is hot: five a second
  /// throughout every scan. In release [mtvProbes] is a compile-time false and
  /// the whole statement folds away.
  void _probe(String what, Duration at, int? bytes, int? ms) {
    if (!mtvProbes) return;
    mtvProbe(
      'MTV-STILL $what source=${_source.runtimeType} '
      'pos=${at.inMilliseconds} bytes=${bytes ?? 0} ms=${ms ?? -1} '
      'streak=$_missStreak held=${value.imageAt?.inMilliseconds ?? -1} '
      'expect=${_source.canProvideStills}',
    );
  }

  Future<void> _drain() async {
    _busy = true;
    try {
      while (!_disposed) {
        final next = _pending;
        if (next == null) return;
        _pending = null;
        _inFlight = next;
        Uint8List? bytes;
        final clock = Stopwatch()..start();
        try {
          bytes = await _source.stillAt(next);
        } catch (_) {
          bytes = null;
        }
        final ms = clock.elapsedMilliseconds;
        if (_disposed) return;
        // A newer request arrived while this one decoded: its answer is the
        // one the viewer is waiting for, so do not paint this stale one.
        if (_pending != null) continue;
        if (_inFlight != next) continue;
        if (bytes == null) {
          _missStreak++;
          // A miss keeps the previous picture rather than blanking the frame,
          // up to the bound; past it the picture comes down and the time
          // stays. Not every miss is written down: the first few, the one
          // that blanked, then one in ten, so a long scan over nothing does
          // not fill the report with the same line.
          if (_missStreak >= missesBeforeBlank && value.hasImage) {
            _probe('blank', next, null, ms);
            value = ScrubStill(position: value.position, expectImage: true);
          } else if (_missStreak <= missesBeforeBlank ||
              _missStreak % 10 == 0) {
            _probe('miss', next, null, ms);
          }
          continue;
        }
        _missStreak = 0;
        _probe('got', next, bytes.length, ms);
        value = ScrubStill(
          position: value.position,
          bytes: bytes,
          imageAt: next,
          expectImage: true,
        );
      }
    } finally {
      _busy = false;
    }
  }

  /// End of a scrub: drop the held picture so the next one starts clean and
  /// no stale frame can flash on the next scan.
  void clear() {
    if (_disposed) return;
    _pending = null;
    _inFlight = null;
    _missStreak = 0;
    _offProbed = false;
    value = ScrubStill(
      position: value.position,
      expectImage: _source.canProvideStills,
    );
  }

  @override
  void dispose() {
    _disposed = true;
    _pending = null;
    super.dispose();
  }
}
