import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

import '../../../playback/appletv_preview_player.dart';
import '../../../util/platform_detection.dart';
import 'cold_open_assets.dart';

/// The one thing the cold open needs from a video player: open a local file,
/// give me a picture, and tell me if you fell over.
///
/// It exists so the screen can be driven in a widget test. Every real player
/// in this app is a native one behind a method channel -- on Apple TV there
/// is no `video_player` plugin at all (tvos/Runner/GeneratedPluginRegistrant.m
/// registers four plugins and none of them is a video player; playback is
/// AVPlayer behind `moonfin/appletv_preview`) -- so a test that wanted to
/// watch the cold open decide between a clip, a still and the painted
/// fallback had no way to make the decision happen. With this, the fake is
/// four methods.
abstract class ColdOpenPlayback {
  /// Opens [fileUrl] and resolves when there is a first frame to show.
  ///
  /// Throws on anything that means there will be no picture. The caller
  /// treats a throw and a [failed] event identically: both mean the painted
  /// animation, never a black screen.
  Future<void> open(String fileUrl);

  /// Starts it running. Separate from [open] so the picture is up before the
  /// clip begins rather than a frame or two into it.
  Future<void> play();

  /// The picture, at whatever size the host lays it out. Null until [open]
  /// has resolved. The screen fits it: it knows which cut it opened and so
  /// which aspect the texture carries, and the player does not.
  Widget? view();

  /// Fires if the player loses the picture after it had one.
  Stream<void> get failed;

  Future<void> dispose();
}

/// Builds the player the cold open will use. Swapped in tests.
typedef ColdOpenPlaybackFactory = ColdOpenPlayback Function();

/// The Apple TV clip player: the same native AVPlayer-into-a-Flutter-texture
/// path the media bar and the trailer screen already use, opened on a
/// `file://` URL instead of a stream.
class AppleTvColdOpenPlayback implements ColdOpenPlayback {
  AppleTvPreviewPlayer? _player;
  StreamSubscription<void>? _errorSub;
  final StreamController<void> _failed = StreamController<void>.broadcast();

  @override
  Stream<void> get failed => _failed.stream;

  @override
  Future<void> open(String fileUrl) async {
    final player = AppleTvPreviewPlayer();
    _player = player;
    // The clip has no audio track at all, so volume is a formality. Zero is
    // still the honest value: the cold open's sound is a separate cue played
    // through AudioServices, and a launch must never fight the household's
    // own audio session for a silent video.
    await player.open(fileUrl, volume: 0);
    _errorSub = player.errorStream.listen((_) {
      if (!_failed.isClosed) _failed.add(null);
    });
  }

  @override
  Future<void> play() async => _player?.resume();

  @override
  Widget? view() {
    final id = _player?.textureId;
    if (id == null) return null;
    return Texture(textureId: id);
  }

  @override
  Future<void> dispose() async {
    await _errorSub?.cancel();
    _errorSub = null;
    await _failed.close();
    final player = _player;
    _player = null;
    await player?.dispose();
  }
}

/// Puts the bundled clips somewhere a native player can open them, and says
/// where.
///
/// AVPlayer takes a URL, not an asset key, so a clip has to exist as a file
/// before it can be played -- the same staging `LiveSoundCues` does for its
/// cues. It is started from `main` and never awaited by anything on the
/// launch path: the screen asks for the future it already has.
/// Writes [bytes] to [file] unless the file already holds exactly them.
///
/// The temporary folder survives an app update, and a clip keeps its file
/// name across versions (the Apple TV's is cold_open.mp4 in every version),
/// so a file left by an earlier version must be compared, not trusted: on
/// 2026-11-08 the Apple TV kept playing the old cold open after the new one
/// was installed. Written aside and renamed, so a launch killed mid-write
/// cannot leave a truncated clip behind for the next one to open.
@visibleForTesting
Future<void> stageClipBytes(File file, Uint8List bytes) async {
  if (await file.exists() && await file.length() == bytes.length) {
    final have = await file.readAsBytes();
    var same = true;
    for (var i = 0; i < bytes.length; i++) {
      if (have[i] != bytes[i]) {
        same = false;
        break;
      }
    }
    if (same) return;
  }
  final part = File('${file.path}.part');
  await part.writeAsBytes(bytes, flush: true);
  await part.rename(file.path);
}

abstract final class ColdOpenClipFile {
  static final Map<ColdOpenShape, Future<String?>> _inFlight = {};
  static final Map<ColdOpenShape, String?> _path = {};

  /// The staged 16:9 clip, or null if it could not be staged. Null is not an
  /// error the viewer ever sees: it is the painted animation.
  static String? get path => pathFor(ColdOpenShape.tv);

  /// The staged clip for [shape], or null.
  static String? pathFor(ColdOpenShape shape) => _path[shape];

  /// Which cuts this device could be asked for, and so which `preload`
  /// stages. The Apple TV is a 16:9 panel and nothing else. A phone or a
  /// tablet is its own pair of cuts, read off the panel's physical size,
  /// which is known before the first frame; it never stages the other
  /// family's cuts. No panel to measure means the 16:9 cut, and
  /// [preloadShape] stages anything else on demand.
  @visibleForTesting
  static List<ColdOpenShape> get shapesToStage {
    if (PlatformDetection.isAppleTV) return const [ColdOpenShape.tv];
    final view = WidgetsBinding.instance.platformDispatcher.implicitView;
    return ColdOpenShape.forDevice(view?.physicalSize);
  }

  /// Reads this device's clips out of the bundle and writes them to the
  /// temporary directory, the one for the way the device is held right now
  /// first. Idempotent, and cheap on the second launch of a session because
  /// the files are already there. Resolves to that first clip's path.
  ///
  /// Call it as early in `main` as the binding allows, and do not await it.
  /// It is about half a megabyte per cut off the bundle and a write, which
  /// resolves long before the rest of startup does, but it is still I/O and
  /// the first frame must not wait on I/O.
  static Future<String?> preload() {
    Future<String?>? first;
    for (final shape in shapesToStage) {
      final staged = preloadShape(shape);
      first ??= staged;
    }
    return first ?? preloadShape(ColdOpenShape.tv);
  }

  /// Stages one cut, or returns the staging already in flight for it. The
  /// screen calls this with the shape it has measured, so a cut `preload`
  /// did not think this device needed is still staged on demand rather than
  /// falling back to the painted animation.
  static Future<String?> preloadShape(ColdOpenShape shape) =>
      _inFlight[shape] ??= _stage(shape);

  static Future<String?> _stage(ColdOpenShape shape) async {
    final asset = ColdOpenAssets.videoFor(shape);
    try {
      final dir = await getTemporaryDirectory();
      final name = asset.split('/').last;
      final file = File('${dir.path}/$name');
      final data = await rootBundle.load(asset);
      await stageClipBytes(file, data.buffer.asUint8List());
      return _path[shape] = file.path;
    } catch (_) {
      return _path[shape] = null;
    }
  }

  /// Test seam: forget what was staged.
  @visibleForTesting
  static void debugReset() {
    _inFlight.clear();
    _path.clear();
  }

  /// Test seam: pretend the clip for [shape] is already staged at [path].
  @visibleForTesting
  static void debugSetPath(
    String? path, {
    ColdOpenShape shape = ColdOpenShape.tv,
  }) {
    _path[shape] = path;
    _inFlight[shape] = Future<String?>.value(path);
  }
}

/// Test seam: forces [coldOpenVideoSupported] either way. Null means ask the
/// platform. `flutter test` runs on a Mac, where the real answer is yes, so a
/// test that wants the Android TV or Windows answer has to say so.
@visibleForTesting
bool? debugColdOpenVideoSupported;

/// Whether this platform has a player the cold open can use.
///
/// Apple only, and for a plain reason: the clip is played through
/// `moonfin/appletv_preview`, which exists on the Apple hosts and nowhere
/// else. Everywhere else the painted animation is not a fallback, it is the
/// cold open, exactly as it was before this change.
bool get coldOpenVideoSupported =>
    debugColdOpenVideoSupported ?? PlatformDetection.useApplePreviewPlayer;
