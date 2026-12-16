// DIAGNOSTIC BUILD ONLY. NEVER IN A RELEASE.
//
// The Dart half of the exit memory trace (tvos/Runner/AppDelegate.swift,
// `MoonTvMemTrace`, compiled only into the test remote's build). Leaving a 4K
// Dolby Vision film on the A12 (2026-11-21) the footprint went from about
// 950 MB to 1,692 MB (gfxMB=909) within 1.3 s of Back. The native sampler says
// how fast and which VM tags grew; these marks put the frames Flutter drew in
// the same timeline: for each of the first frames after a player screen
// closes, how many offscreen layers the scene asks for (each backdrop filter,
// image filter, translucent opacity or colour filter is a texture the size of
// what it covers), the platform views and textures still in it, and what the
// image cache holds.
//
// Compiled away unless the build passes MOONFIN_DEBUG_REMOTE (the test
// remote's define, never on a real or store build), and a no-op in release.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import 'mtv_probe.dart';

abstract final class DebugExitMemoryTrace {
  static const bool _diag = bool.fromEnvironment('MOONFIN_DEBUG_REMOTE');
  static const MethodChannel _channel = MethodChannel('moontv/memory');
  static int _session = 0;

  /// Marks [what] on the native trace and follows the next [frames] frames.
  static void begin(String what, {int frames = 150}) {
    if (kReleaseMode || !_diag) return;
    final session = ++_session;
    _mark(what, seconds: 8);
    var n = 0;
    var last = '';
    void onFrame(Duration _) {
      if (session != _session) return;
      n++;
      // Only a frame whose scene differs from the last one logged, and every
      // fifteenth, so a long transition does not flood the log ring.
      final scene = describeScene();
      if (scene != last || n % 15 == 0) {
        last = scene;
        _mark('frame $n $scene ${_images()}');
      }
      if (n < frames) {
        SchedulerBinding.instance.addPostFrameCallback(onFrame);
        SchedulerBinding.instance.scheduleFrame();
      }
    }

    SchedulerBinding.instance.addPostFrameCallback(onFrame);
    var reported = 0;
    void timings(List<FrameTiming> list) {
      if (session != _session || reported >= frames) {
        SchedulerBinding.instance.removeTimingsCallback(timings);
        return;
      }
      for (final t in list) {
        if (reported++ >= frames) break;
        mtvProbe(
          'MTV-MEMTRACE timing build=${t.buildDuration.inMilliseconds}ms '
          'raster=${t.rasterDuration.inMilliseconds}ms '
          'layerCacheMB=${t.layerCacheMegabytes.toStringAsFixed(0)} '
          'pictureCacheMB=${t.pictureCacheMegabytes.toStringAsFixed(0)}',
        );
      }
    }

    SchedulerBinding.instance.addTimingsCallback(timings);
  }

  static void _mark(String what, {double seconds = 6}) {
    unawaited(
      _channel
          .invokeMethod<void>('memTrace', {'what': what, 'seconds': seconds})
          .catchError((Object _) {}),
    );
  }

  static String _images() {
    final cache = PaintingBinding.instance.imageCache;
    return 'imgMB=${cache.currentSizeBytes >> 20} imgCount=${cache.currentSize} '
        'imgLive=${cache.liveImageCount} imgPending=${cache.pendingImageCount}';
  }

  /// The composited scene's offscreen layers, counted from the root layer of
  /// the first view: `layers=N backdrop=N imageFilter=N opacity=N
  /// colorFilter=N shaderMask=N clipSaveLayer=N platformView=N texture=N`.
  static String describeScene() {
    final views = RendererBinding.instance.renderViews;
    if (views.isEmpty) return 'layers=-';
    // ignore: invalid_use_of_protected_member
    final root = views.first.layer;
    if (root == null) return 'layers=-';
    return describeLayerTree(root);
  }

  @visibleForTesting
  static String describeLayerTree(Layer root) {
    var layers = 0;
    var backdrop = 0;
    var imageFilter = 0;
    var opacity = 0;
    var colorFilter = 0;
    var shaderMask = 0;
    var clipSaveLayer = 0;
    var platformView = 0;
    var texture = 0;
    void visit(Layer layer) {
      layers++;
      switch (layer) {
        case BackdropFilterLayer():
          backdrop++;
        case ImageFilterLayer():
          imageFilter++;
        case OpacityLayer(:final alpha) when alpha != null && alpha < 255:
          opacity++;
        case ColorFilterLayer():
          colorFilter++;
        case ShaderMaskLayer():
          shaderMask++;
        case ClipRRectLayer(:final clipBehavior)
            when clipBehavior == Clip.antiAliasWithSaveLayer:
          clipSaveLayer++;
        case ClipPathLayer(:final clipBehavior)
            when clipBehavior == Clip.antiAliasWithSaveLayer:
          clipSaveLayer++;
        case PlatformViewLayer():
          platformView++;
        case TextureLayer():
          texture++;
        default:
          break;
      }
      if (layer is ContainerLayer) {
        var child = layer.firstChild;
        while (child != null) {
          visit(child);
          child = child.nextSibling;
        }
      }
    }

    visit(root);
    return 'layers=$layers backdrop=$backdrop imageFilter=$imageFilter '
        'opacity=$opacity colorFilter=$colorFilter shaderMask=$shaderMask '
        'clipSaveLayer=$clipSaveLayer platformView=$platformView texture=$texture';
  }
}
