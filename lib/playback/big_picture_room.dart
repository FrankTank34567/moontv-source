/// MAKE ROOM AUTOMATICALLY (the owner 2026-11-15, after the A12 proof of that
/// morning): when a second picture is asked for and the box is short of
/// room, the big picture first steps down to a lighter stream, and the second
/// picture is refused only when that did not free enough.
///
/// WHY. On the Apple TV 4K (2nd gen, A12, 3 GB) the small picture of Two
/// pictures was let in at 530 MB available on the box, with CALM! TV big
/// (HEVC 2560x1440 played as it is), and closed 3.2 s later by a tvOS memory
/// warning at 371 MB (06:35:56 local time, `MTV-2PIC closed after 3.2s
/// reason=host:memory`). Every warning on record on that box came at 307 to
/// 371 MB, so a second picture now asks for its need plus a margin that keeps
/// the box above that line (`BoxMemoryBudget.secondDecodeWarningMarginBytes`,
/// 400 MB on the A12). Most evenings the A12 reads 450 to 650 MB on live
/// television, short of that; refusing there would take two pictures away
/// from it, so the room is made instead: a big picture heavier than 1080p
/// (or HDR) is asked of the server again at 1080p, the freed room is
/// measured, and only then is the second picture judged.
///
/// WHAT IT IS NOT.
///  * Never by model: it is asked only when the measured box is short. The
///    new Apple TV (A19) reads about 2,500 to 3,000 MB and never steps.
///  * Never over the viewer: a fixed choice in Picture quality (a size, or
///    Best available, for this playback or for the device) is never stepped
///    down; the second picture is refused instead
///    (`AdaptiveQualityService.roomStepRefusal`).
///  * Never a second mechanism: the step is the Picture quality machinery's
///    own restart (`AdaptiveQualityService` adds a room cap to its start cap
///    and restarts through `PlaybackManager.reapplyQuality`, the restart its
///    Automatic steps make), so the failure card's stall hold, the place in
///    the programme and the playing state behave exactly as for those.
///
/// SOUND. The step restarts the big picture's stream, so a big picture that
/// is the heard one is silent for the restart (about a second at home); no
/// route the app has can swap a live stream's size under a running decoder.
/// The second picture's own sound is not touched.
///
/// BACK UP. Once no second picture is up (no small picture, no grid, no kept
/// grid picture) for [stepUpAfter], the big picture is restarted once at its
/// own size, quietly. A step whose item has changed meanwhile (another
/// channel) is simply over: the room cap belongs to the item it was made for.
///
/// THE STEP BELONGS TO THE ENGINE IT STEPPED (A12 proof, 2026-11-17). When a
/// grid picture or the small one becomes the big picture on its own running
/// engine (the grid's promote and Select, "Remove" on the big picture, the
/// two-pictures swap), the big picture is no longer the one stepped: the
/// step is over if the stepped engine stopped, and goes with it if it runs
/// on in another picture, coming back (and the watch for the step up with
/// it, [BigPictureStepper.roomStepReturned]) when that engine is the big
/// picture again. "Make big" moves squares only: the stepped engine stays
/// the big picture's.
///
/// Lines: `MTV-MEM stepdown who=.. beforeBoxMB=.. afterBoxMB=.. freedMB=..`,
/// `MTV-MEM stepdown declined who=.. why=..`, `MTV-MEM stepup ..`.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../data/services/log_service.dart';
import '../util/memory_pressure.dart';
import 'playing_quality.dart';

/// The part of the big picture that can be made lighter: implemented by
/// `AdaptiveQualityService`.
abstract interface class BigPictureStepper {
  /// Why the big picture cannot step down now (`pinned`, `already-light`,
  /// `size-unknown`, `busy`, ...), or null when it can.
  String? roomStepRefusal();

  /// Whether the big picture is playing stepped down for room now: its
  /// engine as it is now, the one that was stepped (another picture's
  /// engine taken as the big picture never is).
  bool get roomSteppedDown;

  /// Fires when an engine that was stepped down and went on running in
  /// another picture (the swap, the big picture kept for "Back to N
  /// pictures") is the big picture again, still stepped.
  Stream<void> get roomStepReturned;

  /// Restarts the big picture lighter. True when the restart was made.
  Future<bool> stepDownForRoom();

  /// Restarts the big picture at its own size again. True when it was.
  Future<bool> stepUpFromRoom();
}

/// Whether a picture playing as [format] (the engine's word) or
/// [resolution] (the server's) is heavier than [target]: taller, wider, or
/// HDR. Null when neither says how big it is.
bool? bigPictureHeavierThan(
  QualityCap target, {
  PlayingFormat? format,
  StreamResolutionResult? resolution,
}) {
  var height = format?.height ?? 0;
  var width = format?.width ?? 0;
  bool? hdr;
  final range = format?.sourceRange ?? format?.dynamicRange;
  if (range != null) hdr = range != PictureRange.sdr;
  if (height <= 0 && width <= 0 && resolution != null) {
    for (final s in resolution.mediaStreams) {
      if ('${s['Type']}'.toLowerCase() != 'video') continue;
      height = _int(s['Height']);
      width = _int(s['Width']);
      final r = '${s['VideoRange'] ?? ''}'.toUpperCase();
      if (hdr == null && r.isNotEmpty) hdr = r != 'SDR';
      break;
    }
  }
  if (hdr == null && resolution?.videoRangeType != null) {
    final t = resolution!.videoRangeType!.toUpperCase();
    if (t.isNotEmpty) hdr = t != 'SDR';
  }
  if (height <= 0 && width <= 0) return hdr == true ? true : null;
  final maxWidth = target.maxWidth ?? (target.maxHeight * 16 / 9).round();
  return height > target.maxHeight || width > maxWidth || hdr == true;
}

int _int(Object? v) => v is num ? v.toInt() : int.tryParse('$v') ?? 0;

/// The step down, measured, and the step back up.
class BigPictureRoom {
  BigPictureRoom({
    required BigPictureStepper stepper,
    required Future<MemoryReading?> Function() measure,
    required bool Function() extraPicturesUp,
    void Function(String line)? log,
    DateTime Function()? now,
    this.stepSettle = defaultStepSettle,
    this.stepUpAfter = defaultStepUpAfter,
    this.stepUpCheck = defaultStepUpCheck,
  })  : _stepper = stepper,
        _measure = measure,
        _extraPicturesUp = extraPicturesUp,
        _log = log ?? _defaultLog,
        _now = now ?? DateTime.now {
    _returnedSub = stepper.roomStepReturned.listen((_) {
      if (_stepper.roomSteppedDown && _upTimer == null) _watchForStepUp();
    });
  }

  /// The one the app's pictures ask (playback_module); null off Apple TV
  /// and in tests that do not set one.
  static BigPictureRoom? instance;

  /// After the lighter stream has started, how long before the box is
  /// measured: the old decoder's memory is handed back asynchronously.
  static const Duration defaultStepSettle = Duration(seconds: 3);

  /// How long no second picture must be up before the big picture steps
  /// back up (the viewer closing the small picture and opening another
  /// straight away keeps the lighter stream).
  static const Duration defaultStepUpAfter = Duration(seconds: 15);

  /// How often the step back up looks, while stepped down.
  static const Duration defaultStepUpCheck = Duration(seconds: 5);

  final BigPictureStepper _stepper;
  final Future<MemoryReading?> Function() _measure;
  final bool Function() _extraPicturesUp;
  final void Function(String line) _log;
  final DateTime Function() _now;
  final Duration stepSettle;
  final Duration stepUpAfter;
  final Duration stepUpCheck;

  bool _busy = false;
  Timer? _upTimer;
  DateTime? _quietSince;
  StreamSubscription<void>? _returnedSub;

  /// Whether a step back up is being waited for, for tests.
  @visibleForTesting
  bool get debugWatchingForStepUp => _upTimer != null;

  /// Steps the big picture down for [who] (`small`, `grid`) when it can, and
  /// waits for the box to settle. True when it stepped; the caller measures
  /// and judges again. [before] is the reading that found the box short, for
  /// the line.
  Future<bool> stepDownForRoom({
    required String who,
    required int needBytes,
    required int boxMarginBytes,
    MemoryReading? before,
  }) async {
    final want = needBytes + boxMarginBytes;
    String fields(MemoryReading? r) =>
        'boxAvailMB=${_mb(r?.boxAvailableBytes)} availMB=${_mb(r?.availableBytes)}';
    final why = _busy ? 'busy' : _stepper.roomStepRefusal();
    if (why != null) {
      _log('MTV-MEM stepdown declined who=$who why=$why ${fields(before)} '
          'needMB=${_mb(needBytes)} marginMB=${_mb(boxMarginBytes)}');
      return false;
    }
    _busy = true;
    try {
      final start = before ?? await _measure();
      final took = await _stepper.stepDownForRoom();
      if (!took) {
        _log('MTV-MEM stepdown declined who=$who why=restart-not-made '
            '${fields(start)}');
        return false;
      }
      await Future<void>.delayed(stepSettle);
      final after = await _measure();
      final b0 = start?.boxAvailableBytes;
      final b1 = after?.boxAvailableBytes;
      final enough = b1 != null && b1 >= want;
      _log('MTV-MEM stepdown who=$who beforeBoxMB=${_mb(b0)} '
          'afterBoxMB=${_mb(b1)} '
          'freedMB=${b0 == null || b1 == null ? '-' : (b1 - b0) >> 20} '
          'beforeAvailMB=${_mb(start?.availableBytes)} '
          'afterAvailMB=${_mb(after?.availableBytes)} '
          'needMB=${_mb(needBytes)} marginMB=${_mb(boxMarginBytes)} '
          'enough=${enough ? 1 : 0}');
      _watchForStepUp();
      return true;
    } finally {
      _busy = false;
    }
  }

  void _watchForStepUp() {
    _quietSince = null;
    _upTimer?.cancel();
    _upTimer = Timer.periodic(stepUpCheck, (_) => unawaited(_check()));
  }

  Future<void> _check() async {
    if (_busy) return;
    if (!_stepper.roomSteppedDown) {
      // Another channel, or the cap was let go elsewhere: nothing to undo.
      _stopWatching();
      return;
    }
    if (_extraPicturesUp()) {
      _quietSince = null;
      return;
    }
    final now = _now();
    final since = _quietSince ??= now;
    if (now.difference(since) < stepUpAfter) return;
    _stopWatching();
    _busy = true;
    try {
      final before = await _measure();
      final took = await _stepper.stepUpFromRoom();
      if (!took) {
        _log('MTV-MEM stepup not made (the player was busy or gone)');
        return;
      }
      await Future<void>.delayed(stepSettle);
      final after = await _measure();
      final b0 = before?.boxAvailableBytes;
      final b1 = after?.boxAvailableBytes;
      _log('MTV-MEM stepup beforeBoxMB=${_mb(b0)} afterBoxMB=${_mb(b1)} '
          'costMB=${b0 == null || b1 == null ? '-' : (b0 - b1) >> 20} '
          'beforeAvailMB=${_mb(before?.availableBytes)} '
          'afterAvailMB=${_mb(after?.availableBytes)}');
    } finally {
      _busy = false;
    }
  }

  void _stopWatching() {
    _upTimer?.cancel();
    _upTimer = null;
    _quietSince = null;
  }

  void dispose() {
    _stopWatching();
    _returnedSub?.cancel();
    _returnedSub = null;
  }

  static String _mb(int? bytes) => bytes == null ? '-' : '${bytes >> 20}';

  static void _defaultLog(String line) {
    if (GetIt.instance.isRegistered<LogService>()) {
      GetIt.instance<LogService>().log(LogCategory.general, line);
    }
  }
}
