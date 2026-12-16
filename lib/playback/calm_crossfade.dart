import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../util/box_memory_budget.dart';
import '../util/memory_pressure.dart';
import '../util/mtv_probe.dart';
import 'appletv_preview_player.dart';
import 'calm_fade.dart';

/// THE TRUE CROSSFADE (the owner 2026-11-22, "Add crossfade on new TV"): on a box
/// that can afford a second decode, the programme and Calm are blended over
/// about a second, into Calm and back, instead of fading through black.
///
/// HOW. The one engine plays what it always plays (the programme, then the
/// clip, then the programme). Beside it, for the few seconds of each
/// transition only, a second picture plays the CALM CLIP on a texture
/// ([AppleTvPreviewPlayer], AVPlayer: the clip is a static mp4, which it
/// opens), drawn over the engine's picture:
///
///  * into Calm: the texture opens the clip at its place and, at its first
///    frame, rises over the programme while the sounds cross; the engine
///    then opens the clip under it, and at the engine's first frame the
///    texture dissolves into it (the same vista at nearly the same moment)
///    and is let go;
///  * back: the texture opens the clip where the engine is in it and covers
///    it at its first frame; the engine reopens the programme under it, and
///    at the programme's first frame the texture dissolves away while the
///    sounds cross back.
///
/// WHO GETS IT. Decided by what the box has, never by its name: at least
/// [minBoxBytes] of RAM (the A12's 3,010 MB never qualifies: the owner, "never a
/// second engine on the A12"; the A19 reports 8,055 MB), and room measured
/// now for a second decode ([MemoryPressure.roomForSecondDecode], with
/// nothing trimmed or stepped down for it: a crossfade is not worth that),
/// and no other second picture up. Anything short, slow or failing falls
/// back to the fade through dark ([CalmFade]), which every box has.
class CalmCrossfade {
  CalmCrossfade({
    required Future<void> Function(double volume) setMainVolume,
    required double Function() mainVolume,
    Future<bool> Function()? mayCrossfade,
    CalmCrossfadePicture Function()? newPicture,
    this.blend = const Duration(seconds: 1),
    this.handover = const Duration(milliseconds: 300),
    this.openPatience = const Duration(seconds: 2),
    this.mainPatience = const Duration(seconds: 6),
    this.atPlacePatience = const Duration(seconds: 35),
    this.tick = const Duration(milliseconds: 16),
  }) : _setMainVolume = setMainVolume,
       _mainVolume = mainVolume,
       _mayCrossfade = mayCrossfade ?? calmCrossfadeRoom,
       _newPicture = newPicture ?? AppleTvCrossfadePicture.new;

  final Future<void> Function(double volume) _setMainVolume;
  final double Function() _mainVolume;
  final Future<bool> Function() _mayCrossfade;
  final CalmCrossfadePicture Function() _newPicture;

  /// How long the two pictures blend; how long the texture takes to give
  /// way to the engine showing the same clip; how long the texture may take
  /// to show its first frame (else the fade through dark); how long the
  /// engine may take to show its first frame under the texture.
  final Duration blend;
  final Duration handover;
  final Duration openPatience;
  final Duration mainPatience;

  /// How long the clip may stay over a programme that has opened but not yet
  /// reached its place ([outOf]'s `mainAtPlace`): the live host's reopen
  /// lands about 6 s after its first frame, and then waits up to 25 s for
  /// the file's axis to be anchored (the A19 2026-11-25: a 16 s ceiling
  /// blended 5 s before the anchor, and the programme then jumped 51 s).
  final Duration atPlacePatience;
  final Duration tick;

  /// Widget suites that time Calm to the second set this (test/
  /// flutter_test_config.dart): no box there is measured.
  static bool offForTests = false;

  /// The RAM a box needs for the crossfade to be considered at all.
  static const int minBoxBytes = 4000 << 20;

  /// The texture to draw over the engine's picture (null: nothing), and its
  /// opacity.
  final ValueNotifier<int?> texture = ValueNotifier<int?>(null);
  final ValueNotifier<double> opacity = ValueNotifier<double>(0);

  CalmCrossfadePicture? _picture;
  int _generation = 0;
  bool _disposed = false;
  double _restoreTo = 100;
  bool _lowered = false;

  bool get active => _picture != null;

  /// Programme to Calm. Returns false, with nothing changed, when the box
  /// cannot or the texture would not show in time: the caller fades through
  /// dark instead. True: the clip is on the engine (or [playMain] threw,
  /// which is rethrown) and the texture is gone or going.
  ///
  /// [level]: the clip's sound on the texture, 0 to 100 (the viewer's level
  /// with the clip's loudness gain). [playMain] opens the clip on the engine
  /// at the place it is given.
  Future<bool> into({
    required String url,
    required Duration offset,
    required double level,
    required Future<void> Function(Duration at) playMain,
    required Stream<Duration> mainPositions,
  }) async {
    final gen = ++_generation;
    final shown = await _open(gen, url, offset, 'into');
    if (shown == null) return false;
    final picture = shown.picture;
    final from = _mainVolume();
    if (!_lowered) _restoreTo = from;
    _lowered = true;
    await _ramp(gen, blend, (t) async {
      opacity.value = t;
      await picture.setVolume(level * t);
      await _setMainVolume(from * (1 - t));
    });
    if (gen != _generation) return true;
    mtvProbe('MTV-CALM crossfade into: blended at ${shown.at.inSeconds}s');
    final at = picture.position ?? shown.at;
    try {
      await playMain(at);
    } catch (_) {
      await _letGo(gen, 'the engine refused the clip');
      rethrow;
    }
    // Watched from here, and only a place in the clip counts: a position
    // the programme sent before the engine let it go is not the clip.
    final why = await _firstOf(
      mainPositions.where((p) => (p - at).abs() < const Duration(seconds: 15)),
    );
    if (gen != _generation) return true;
    await _ramp(gen, handover, (t) => _both(
          picture,
          picture: level * calmFadeDown(t),
          main: _restoreTo * calmFadeUp(t),
          opacityTo: 1 - t,
        ));
    _lowered = false;
    await _letGo(gen, 'handed to the engine ($why)');
    return true;
  }

  /// Calm to the programme. Returns false, with nothing changed, when the
  /// box cannot or the texture would not show in time (the caller fades
  /// through dark). True: [reopenMain] was issued (its error rethrown) and
  /// the programme blended in at its first frame.
  Future<bool> outOf({
    required String url,
    required Duration clipAt,
    required double level,
    required Future<void> Function() reopenMain,
    required Stream<Duration> mainPositions,
    Stream<Object?>? mainAtPlace,
  }) async {
    final gen = ++_generation;
    final shown = await _open(gen, url, clipAt, 'out of');
    if (shown == null) return false;
    final picture = shown.picture;
    final from = _mainVolume();
    if (!_lowered) _restoreTo = from;
    _lowered = true;
    // The same vista, a moment on: the texture takes over the picture and
    // the sound (quickly: its first frames may not be in the texture yet),
    // and the engine is free to reopen the programme.
    await _ramp(gen, handover, (t) => _both(
          picture,
          picture: level * calmFadeUp(t),
          main: from * calmFadeDown(t),
          opacityTo: t,
        ));
    if (gen != _generation) return true;
    try {
      await reopenMain();
    } catch (_) {
      await clear();
      rethrow;
    }
    // Answered as soon as the reopen is issued (the interlude's return has
    // a six second budget); the blend runs on at the programme's first
    // frame, watched from the reopen on (the clip's own positions are not
    // the programme's).
    //
    // THE CLIP PLAYS ON UNTIL THE PROGRAMME IS AT ITS PLACE (the owner 2026-11-24,
    // the A19: "CALM gently fades to the CALM TV static image, then abruptly
    // cuts to broadcast TV"). Where the host says when the reopened
    // programme is moving at the place it was put back to ([mainAtPlace]: a
    // live reopen draws the file's ring first, the commercials just covered,
    // and lands about 6 s later under a held still), the moving clip stays
    // on top, sound and all, and blends into the moving programme then.
    unawaited(_blendBack(gen, picture, level, mainAtPlace ?? mainPositions,
        patience: mainAtPlace == null ? mainPatience : atPlacePatience,
        label: mainAtPlace == null ? 'first frame' : 'at its place'));
    return true;
  }

  Future<void> _blendBack(
    int gen,
    CalmCrossfadePicture picture,
    double level,
    Stream<Object?> ready, {
    required Duration patience,
    required String label,
  }) async {
    final why = await _firstOf(ready, patience: patience, label: label);
    if (gen != _generation) return;
    mtvProbe('MTV-CALM crossfade out of Calm: programme up ($why)');
    await _ramp(gen, blend, (t) => _both(
          picture,
          picture: level * calmFadeDown(t),
          main: _restoreTo * calmFadeUp(t),
          opacityTo: 1 - t,
        ));
    if (gen != _generation) return;
    _lowered = false;
    await _letGo(gen, 'blended into the program');
  }

  /// Gone at once: the texture let go and the engine's sound put back (a
  /// tune that takes the engine away, Calm abandoned).
  Future<void> clear() async {
    ++_generation;
    await _letGo(_generation, 'cleared');
    final lowered = _lowered;
    _lowered = false;
    if (lowered) await _setMainVolume(_restoreTo);
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    ++_generation;
    final picture = _picture;
    _picture = null;
    if (picture != null) unawaited(picture.dispose());
    if (_lowered) {
      _lowered = false;
      unawaited(_setMainVolume(_restoreTo).catchError((Object _) {}));
    }
    texture.dispose();
    opacity.dispose();
  }

  Future<_Shown?> _open(int gen, String url, Duration at, String way) async {
    // A crossfade still running is over: its picture goes first.
    final old = _picture;
    if (old != null) await _letGo(gen, 'superseded', force: true, of: old);
    bool may;
    try {
      may = !_disposed && await _mayCrossfade();
    } catch (_) {
      may = false;
    }
    if (!may || gen != _generation) return null;
    final picture = _newPicture();
    _picture = picture;
    try {
      final shownAt = await picture
          .show(url, at)
          .timeout(openPatience, onTimeout: () => null);
      if (shownAt == null || gen != _generation || _disposed) {
        mtvProbe(
          'MTV-CALM crossfade $way: no picture in time, '
          'through dark instead',
        );
        await _letGo(gen, 'no picture', force: true, of: picture);
        return null;
      }
      if (!_disposed) texture.value = picture.textureId;
      return _Shown(picture, shownAt);
    } catch (e) {
      mtvProbe(
        'MTV-CALM crossfade $way: the picture failed '
        '(${e.runtimeType}), through dark instead',
      );
      await _letGo(gen, 'failed', force: true, of: picture);
      return null;
    }
  }

  Future<void> _letGo(
    int gen,
    String why, {
    bool force = false,
    CalmCrossfadePicture? of,
  }) async {
    final picture = of ?? _picture;
    if (picture == null) return;
    if (!force && gen != _generation) return;
    if (identical(_picture, picture)) _picture = null;
    if (!_disposed) {
      texture.value = null;
      opacity.value = 0;
    }
    mtvProbe('MTV-CALM crossfade picture let go ($why)');
    try {
      await picture.dispose();
    } catch (_) {}
  }

  /// The first position [positions] gives, or [mainPatience]'s ceiling.
  Future<String> _firstOf(
    Stream<Object?> positions, {
    Duration? patience,
    String label = 'first frame',
  }) {
    final done = Completer<String>();
    late final StreamSubscription<Object?> sub;
    final cap = Timer(patience ?? mainPatience, () {
      if (!done.isCompleted) done.complete('ceiling');
    });
    sub = positions.listen((_) {
      if (!done.isCompleted) done.complete(label);
    });
    return done.future.whenComplete(() {
      cap.cancel();
      unawaited(sub.cancel());
    });
  }

  /// One step of a crossfade: the picture's opacity, and both players'
  /// levels sent in the same tick (the owner 2026-11-25: the audio was choppy when
  /// the two were set one round trip after the other, 20 times a second).
  Future<void> _both(
    CalmCrossfadePicture p, {
    required double picture,
    required double main,
    required double opacityTo,
  }) async {
    if (!_disposed) opacity.value = opacityTo;
    await Future.wait<void>([
      p.setVolume(picture).catchError((Object _) {}),
      _setMainVolume(main).catchError((Object _) {}),
    ]);
  }

  /// [calmRamp] at [tick] (60 Hz), by the clock; stops when superseded.
  Future<void> _ramp(
    int gen,
    Duration over,
    Future<void> Function(double t) step,
  ) =>
      calmRamp(
        over: over,
        tick: tick,
        live: () => gen == _generation && !_disposed,
        step: step,
      );
}

class _Shown {
  const _Shown(this.picture, this.at);
  final CalmCrossfadePicture picture;
  final Duration at;
}

/// Whether this box may crossfade now: RAM of [CalmCrossfade.minBoxBytes]
/// or more, and room measured for a second decode with nothing trimmed.
Future<bool> calmCrossfadeRoom() async {
  if (CalmCrossfade.offForTests) return false;
  return _calmSecondDecodeRoom('crossfade', 'through dark');
}

/// Whether a CALM! clip may play in the big picture BESIDE other pictures
/// (the owner 2026-11-23, live_calm_pictures.dart rule 1): the same test as the
/// crossfade's, by RAM and by the reading now, never by model. The clip is
/// one more thing for a box already drawing two to four pictures to hold
/// (its own decode, the reopen into the buffer's ring after it), so a box
/// short of the crossfade's room is short of this one: the A12's 3 GB never
/// qualifies, and the big picture then takes the sound rule instead.
///
/// Tests replace it with [liveCalmBesidePicturesRoomForTests].
Future<bool> liveCalmBesidePicturesRoom() async {
  final fake = liveCalmBesidePicturesRoomForTests;
  if (fake != null) return fake();
  if (CalmCrossfade.offForTests) return false;
  // OFF until the engine draws a clip beside another picture (2026-11-23,
  // the A19: the clip played in the big picture beside a small one, positions
  // and all, and its surface never drew a frame: minutes of black with the
  // card). Everywhere a second picture is up the sound rule stands in.
  if (!kLiveCalmClipBesidePicturesEnabled &&
      !liveCalmClipBesidePicturesDiagOn) {
    mtvProbe('MTV-CALM beside pictures: no clip while a second picture is '
        'up (the engine draws none there yet), the sound rule');
    return false;
  }
  return _calmSecondDecodeRoom('beside pictures', 'the sound rule');
}

/// See [liveCalmBesidePicturesRoom]. Settled OFF (the owner, 2026-11-23, "Keep the
/// sound fade"): no CALM! clip beside another picture, ever; wherever a second
/// picture is up, the big picture fades its commercials' sound with the card.
/// (The A19 probe: a 2160p clip started beside a playing picture never draws;
/// 1080p and 1440p do. the owner chose the sound fade over a lower-resolution
/// rotation.) Only the diagnostic switch below may turn it on, for testing.
const bool kLiveCalmClipBesidePicturesEnabled = false;

/// Diagnostic builds only (the test remote's `/calmbeside?on=1`): the clip
/// beside other pictures back on, to reproduce and measure the engine fault.
/// Never persisted; a release build has no way to set it.
bool liveCalmClipBesidePicturesDiagOn = false;

/// Set when a clip drew nothing beside other pictures this session (the app
/// process): no clip is tried beside pictures again until the next launch.
bool liveCalmClipFailedBesidePictures = false;

/// Diagnostic builds only (`/calmbeside?clip=<id>`): every CALM! clip over
/// live TV is this one, for the engine probe (a 1080p clip beside a second
/// picture). Never persisted.
String? liveCalmDiagForceClipId;

/// See [liveCalmBesidePicturesRoom].
@visibleForTesting
Future<bool> Function()? liveCalmBesidePicturesRoomForTests;

Future<bool> _calmSecondDecodeRoom(String what, String otherwise) async {
  var budget = BoxMemoryBudget.current;
  // The box's RAM is learnt from the first memory reading; until then the
  // budget is the A12's (3,010 MB). The A19's first Calm (run 14, 5 min
  // after launch) was judged on that and never crossfaded: read it now.
  if (budget.totalBytes < CalmCrossfade.minBoxBytes) {
    try {
      await MemoryPressure.instance.measure();
    } catch (_) {}
    budget = BoxMemoryBudget.current;
  }
  if (!budget.secondPictureAllowed ||
      budget.totalBytes < CalmCrossfade.minBoxBytes) {
    mtvProbe('MTV-CALM $what room no: the box has '
        '${budget.totalBytes >> 20} MB (needs '
        '${CalmCrossfade.minBoxBytes >> 20}), $otherwise');
    return false;
  }
  final room = await MemoryPressure.instance.roomForSecondDecode(
    who: what == 'crossfade' ? 'crossfade' : 'calm-beside-pictures',
  );
  final ok = room.verdict == DecodeRoomVerdict.room;
  mtvProbe(
    'MTV-CALM $what room ${ok ? 'yes' : 'no'} '
    'verdict=${room.verdict.name} '
    'boxTotalMB=${budget.totalBytes >> 20} '
    'availMB=${room.judgedAvailableBytes == null ? '-' : room.judgedAvailableBytes! >> 20} '
    'boxAvailMB=${room.judgedBoxAvailableBytes == null ? '-' : room.judgedBoxAvailableBytes! >> 20}',
  );
  return ok;
}

/// The second picture of a crossfade: the Calm clip on a texture.
abstract class CalmCrossfadePicture {
  /// Opens [url] silent at [at] and plays it; completes with the position
  /// of its first frame on screen (null: it never played).
  Future<Duration?> show(String url, Duration at);

  int? get textureId;

  /// Where it is now (its last report), or null.
  Duration? get position;

  Future<void> setVolume(double volume);

  Future<void> dispose();
}

/// [CalmCrossfadePicture] on Apple TV's texture player.
class AppleTvCrossfadePicture implements CalmCrossfadePicture {
  AppleTvCrossfadePicture();

  final AppleTvPreviewPlayer _player = AppleTvPreviewPlayer();
  StreamSubscription<AppleTvPreviewState>? _states;
  Duration? _position;
  DateTime? _positionAt;

  @override
  int? get textureId => _player.textureId;

  @override
  Duration? get position {
    final p = _position;
    final at = _positionAt;
    if (p == null || at == null) return p;
    return p + DateTime.now().difference(at);
  }

  @override
  Future<Duration?> show(String url, Duration at) async {
    final playing = Completer<Duration?>();
    _states = _player.stateStream.listen((s) {
      final p = s.position;
      if (p != null) {
        _position = p;
        _positionAt = DateTime.now();
      }
      // Playing at the place asked (a report from before the seek landed
      // is not it).
      if (s.isPlaying &&
          p != null &&
          p >= at - const Duration(seconds: 2) &&
          !playing.isCompleted) {
        playing.complete(p);
      }
    });
    await _player.openAt(url, at, volume: 0);
    await _player.resume();
    return playing.future;
  }

  @override
  Future<void> setVolume(double volume) => _player.setVolume(volume);

  @override
  Future<void> dispose() async {
    await _states?.cancel();
    _states = null;
    try {
      await _player.stop();
    } catch (_) {}
    await _player.dispose();
  }
}

/// The clip's sound on the crossfade's texture: the engine's level with the
/// clip's loudness gain (a gain above unity cannot be given there).
double calmCrossfadeLevel(double volume, double? gainDb) =>
    volume * math.min(1.0, math.pow(10, (gainDb ?? 0) / 20).toDouble());

/// The crossfade's clip over the engine's picture, at its opacity; nothing
/// while there is none.
class CalmCrossfadeLayer extends StatelessWidget {
  const CalmCrossfadeLayer({super.key, required this.crossfade});

  final CalmCrossfade crossfade;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int?>(
    valueListenable: crossfade.texture,
    builder: (context, id, _) => id == null
        ? const SizedBox.shrink()
        : ValueListenableBuilder<double>(
            valueListenable: crossfade.opacity,
            builder: (context, o, child) =>
                Opacity(opacity: o.clamp(0.0, 1.0), child: child),
            child: Texture(textureId: id),
          ),
  );
}

/// The engine's volume, or 100 when it cannot say (a test double).
double calmEngineVolume(double Function() read) {
  try {
    return read();
  } catch (_) {
    return 100;
  }
}

/// The engine's position, or zero when it cannot say.
Duration calmEnginePosition(Duration Function() read) {
  try {
    return read();
  } catch (_) {
    return Duration.zero;
  }
}
