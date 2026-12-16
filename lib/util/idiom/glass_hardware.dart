import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:moonfin_design/moonfin_design.dart'
    show GlassGroup, GlassLensLayer;

import '../memory_pressure.dart';
import '../mtv_probe.dart';

/// How much glass this box can afford. The Glass look is the viewer's choice
/// of style; this is the hardware's say in how it is drawn.
///
/// the owner, 2026-09-26, asked whether the app could "leave the app capable of the
/// higher quality actual liquid glass, but it only uses it on newer
/// hardware": yes.
enum GlassHardwareTier {
  /// The whole Liquid Glass pane: backdrop blur, edge lens, specular
  /// highlight, necks, and full glass over the paused still. A15 and newer.
  full,

  /// The same look with no backdrop, blur or lens pass: the tint and sheen
  /// veil, the specular highlight, the hairline and the shadow (the sheen
  /// tier). Almost free. A12 and older.
  light,
}

/// The Apple TV's model and the glass tier it gets, decided at launch and
/// stepped down for the session if the frames say so ([GlassTierGovernor]).
///
/// The model is read natively (`utsname.machine`, over the Apple TV system
/// channel) and never guessed:
///
///  * `AppleTV14,1` is the Apple TV 4K (3rd generation), A15: full;
///  * `AppleTV11,1` is the Apple TV 4K (2nd generation), A12, the box in the
///    house: light;
///  * `AppleTV6,2` (4K, 1st generation, A10X) and `AppleTV5,3` (HD, A8):
///    light;
///  * an identifier newer than `AppleTV11` that this list does not know yet
///    (`AppleTV15,1` and on): full, since every Apple TV after the A12 one
///    is at least an A15.
///
/// Until the model has been read (the first frames of a launch, and every
/// other platform, where nothing reads it) the tier is [GlassHardwareTier.full],
/// which is what every pane drew before tiers existed. A read that fails or
/// returns something that is not an Apple TV identifier is light: the one box
/// this app is known to run on is the A12.
class GlassHardware {
  GlassHardware._();

  static String? _modelId;
  static bool _read = false;
  static bool _steppedDown = false;

  /// Bumped whenever the tier may have changed, so the app can re-resolve its
  /// glass and rebuild.
  static final ValueNotifier<int> revision = ValueNotifier<int>(0);

  /// The model identifier as read (`AppleTV11,1`), or null before the read
  /// or when it failed.
  static String? get modelId => _modelId;

  /// Whether the model has been read (or the read has failed).
  static bool get modelRead => _read;

  /// Whether the governor stepped the tier down this session.
  static bool get steppedDown => _steppedDown;

  /// The tier [model] gets. Pure, so the table can be pinned by a test.
  static GlassHardwareTier tierForModel(String? model) {
    final match = RegExp(r'^AppleTV(\d+),(\d+)$').firstMatch(model ?? '');
    if (match == null) return GlassHardwareTier.light;
    final major = int.parse(match.group(1)!);
    // 11 is the A12 box; everything after it is an A15 or newer.
    return major > 11 ? GlassHardwareTier.full : GlassHardwareTier.light;
  }

  /// The tier panes are drawn at now.
  static GlassHardwareTier get tier {
    if (_steppedDown) return GlassHardwareTier.light;
    if (!_read) return GlassHardwareTier.full;
    return tierForModel(_modelId);
  }

  /// Records the model the native side reported (null when the read
  /// failed), once per launch.
  static void setModel(String? model) {
    final trimmed = model?.trim();
    _modelId = (trimmed == null || trimmed.isEmpty) ? null : trimmed;
    _read = true;
    mtvProbe(
      'MTV-GLASS hardware model=${_modelId ?? 'unknown'} tier=${tier.name}',
    );
    // The memory budget goes by the same model (BoxMemoryBudget).
    MemoryPressure.noteBox(modelId: _modelId);
    revision.value++;
  }

  /// One tier down for the rest of the session. Returns the tier it stepped
  /// from, or null when already at the floor ([GlassHardwareTier.light]).
  static GlassHardwareTier? stepDown() {
    final from = tier;
    if (from == GlassHardwareTier.light) return null;
    _steppedDown = true;
    revision.value++;
    return from;
  }

  @visibleForTesting
  static void resetForTest() {
    _modelId = null;
    _read = false;
    _steppedDown = false;
    GlassTierGovernor.resetForTest();
  }
}

/// The runtime safety under the hardware tier: while the full tier is on and
/// its backdrop passes are on screen, most frames running late for a
/// sustained stretch steps the tier down one ([GlassHardware.stepDown]) for
/// the rest of the session, and says so in the log. Light is the floor.
///
/// Only frames drawn while a pane or a neck is reading the backdrop count
/// ([GlassLensLayer.livePanes], [GlassGroup.liveBackdropBridges]): over the
/// live picture there are none, and a late frame there is the picture's cost,
/// which a lighter glass would not help.
///
/// Runs in release too; it is a safety, not a probe. Its cost is a counter
/// per frame timing batch.
class GlassTierGovernor {
  GlassTierGovernor._();

  /// Frames in one window.
  static const int windowFrames = 60;

  /// A window is late when more than this share of its frames overran.
  static const double lateShare = 0.5;

  /// Consecutive late windows before the step down.
  static const int sustainedWindows = 3;

  static bool _installed = false;
  static int _n = 0;
  static int _late = 0;
  static int _lateWindows = 0;

  /// Test hook for "is glass on screen" ([GlassLensLayer.livePanes] or a
  /// neck pass otherwise).
  @visibleForTesting
  static bool Function()? glassLiveOverride;

  static bool get _glassLive =>
      glassLiveOverride?.call() ??
      (GlassLensLayer.livePanes > 0 || GlassGroup.liveBackdropBridges > 0);

  /// Starts watching frame timings while the tier is full. Safe to call
  /// twice.
  static void install() {
    if (_installed) return;
    _installed = true;
    SchedulerBinding.instance.addTimingsCallback(_onTimings);
  }

  static Duration _budget() {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    final hz = views.isEmpty ? 60.0 : views.first.display.refreshRate;
    return Duration(microseconds: (1000000 / (hz > 0 ? hz : 60)).round());
  }

  static void _onTimings(List<FrameTiming> timings) =>
      observe([for (final t in timings) t.totalSpan], budget: _budget());

  /// Feeds frame spans in. Public for the test; the timings callback is the
  /// only caller in the app.
  @visibleForTesting
  static void observe(List<Duration> spans, {required Duration budget}) {
    if (GlassHardware.tier == GlassHardwareTier.light) return;
    if (!_glassLive) {
      // Glass is not on screen: the stretch is broken.
      _n = 0;
      _late = 0;
      _lateWindows = 0;
      return;
    }
    for (final span in spans) {
      _n++;
      if (span > budget) _late++;
      if (_n < windowFrames) continue;
      final lateWindow = _late > windowFrames * lateShare;
      final late = _late;
      _n = 0;
      _late = 0;
      _lateWindows = lateWindow ? _lateWindows + 1 : 0;
      if (_lateWindows < sustainedWindows) continue;
      _lateWindows = 0;
      final from = GlassHardware.stepDown();
      if (from == null) return;
      mtvProbe(
        'MTV-GLASS stepdown from=${from.name} to=${GlassHardware.tier.name} '
        'model=${GlassHardware.modelId ?? 'unknown'} '
        'late=$late/$windowFrames windows=$sustainedWindows',
      );
      return;
    }
  }

  @visibleForTesting
  static void resetForTest() {
    _n = 0;
    _late = 0;
    _lateWindows = 0;
    glassLiveOverride = null;
  }
}
