import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../playback/live_channel_requests.dart';
import '../ui/navigation/player_route_observer.dart';
import '../ui/widgets/adaptive/still_frame_backed.dart';
import 'idiom/glass_hardware.dart';
import 'mtv_probe.dart';

/// The `MTV-GLASS` frame-cost probe. Debug and profile builds only, like
/// `MTV-SCROLL-FRAMES` ([mtvProbes]); never installed in release.
///
/// Every time a liquid pane (a pane drawing a real backdrop pass) enters the
/// tree, the probe takes the engine's timings for the next [_sampleFrames]
/// frames and writes one line:
///
///     MTV-GLASS panes=3 lens=1 tier=full model=AppleTV14,1 bridges=1 n=30 late=1 worst=12.4ms
///     MTV-GLASS panes=3 lens=0 reason=throttled tier=full model=AppleTV14,1 bridges=0 n=30 late=9 worst=31.0ms
///
/// `panes` is how many liquid panes are live (on screen, not covered) when
/// the sample starts, `lens` whether the newest one is running the lens
/// shader (0 means the plain blur), `reason` why not when it is 0
/// ([lensOffReason]), `tier` and `model` the hardware tier and the model it
/// was chosen from ([GlassHardware]), `bridges` how
/// many `GlassGroup` merge layers are reading the backdrop (the one extra
/// pass grouping may add; capped at `GlassGroup.maxBackdropBridges`, so it
/// is 0 or 1), `n` how many
/// frames were timed, `late` how many overran the display's frame budget and
/// `worst` the longest. Read it next to `MTV-SCROLL-FRAMES` from the same
/// stretch: the scroll line says what focus movement costs on a glass
/// screen, this line says what putting the panes up cost. A pane that stays
/// still produces no frames and so no cost; only frames that are drawn are
/// counted.
///
/// A sample also starts when a group's merge layer takes its backdrop pass,
/// so the cost of panes flowing into one another is read the same way.
///
/// Rate-limited to one line per [_minGap] so a screen that mounts twenty
/// panes writes one line, with the rest counted in `skipped=`.
///
/// It also writes a status line at start-up and whenever the hardware tier
/// is decided or steps down, so a report says whether the lens can run on a
/// screen with nothing playing behind it even when no liquid pane mounts
/// (the light tier mounts none):
///
///     MTV-GLASS status lens=0 reason=light tier=light model=AppleTV11,1 shader=ready
///
/// and, once at start-up, the shader's load failure if there was one:
///
///     MTV-GLASS lens loadError=<message>
class GlassProbe {
  GlassProbe._();

  static const int _sampleFrames = 30;
  static const Duration _minGap = Duration(milliseconds: 500);
  static final Stopwatch _sinceStart = Stopwatch()..start();
  static Duration? _lastLine;
  static int _skipped = 0;
  static bool _installed = false;

  /// One open sample at a time; a mount during a sample is counted as
  /// skipped rather than starting a second one.
  static _Sample? _open;

  /// Hooks the design package's mount callbacks. Safe to call twice.
  static void install() {
    if (!mtvProbes || _installed) return;
    _installed = true;
    GlassSettings.onLiquidPaneMounted = _onMounted;
    GlassSettings.onGlassBridgeMounted = _onBridgeMounted;
    SchedulerBinding.instance.addTimingsCallback(_onTimings);
    final error = GlassLens.loadError;
    if (error != null) mtvProbe('MTV-GLASS lens loadError=${_oneWord(error)}');
    mtvProbe(statusLine());
    GlassHardware.revision.addListener(() => mtvProbe(statusLine()));
  }

  /// [value] as one space-free token of at most 120 characters, so a
  /// message cannot break the line into fields.
  static String _oneWord(Object value) {
    final text = value.toString().trim().replaceAll(RegExp(r'\s+'), '_');
    return text.length > 120 ? text.substring(0, 120) : text;
  }

  /// Why a pane built now would not lens, or null when it would. Only the
  /// app-wide conditions, in the order they are checked: the kill switch,
  /// the look, the hardware tier (or the governor's step down), a tier with
  /// no blur (Reduce Transparency, the Reduced preference), the shader's
  /// load failure, no backend for the shader, the adaptive throttle, and the
  /// shader not loaded yet.
  static String? globalLensOffReason() {
    if (!GlassSettings.liquidGlass) return 'killSwitch';
    if (!ThemeRegistry.active.isGlass) return 'notGlassLook';
    if (GlassHardware.tier == GlassHardwareTier.light) {
      return GlassHardware.steppedDown ? 'steppedDown' : 'light';
    }
    if (!GlassSettings.blursBackdrop) return 'noBlurTier';
    final error = GlassLens.loadError;
    if (error != null) return 'loadError:${_oneWord(error)}';
    if (!GlassLens.shaderFilterSupported) return 'unsupported';
    if (!GlassSettings.lensActive) return 'throttled';
    if (!GlassLens.ready) return 'notLoaded';
    return null;
  }

  /// Why the newest pane is not lensing, for a line whose `lens` is 0: the
  /// app-wide reason if there is one, otherwise what is behind the screen
  /// (a live or playing picture, which a backdrop pass cannot sample, or a
  /// panel over a paused picture that has no still texture under it yet).
  @visibleForTesting
  static String lensOffReason() =>
      globalLensOffReason() ?? contextLensOffReason();

  /// The part of [lensOffReason] that is about what is behind the screen.
  @visibleForTesting
  static String contextLensOffReason() {
    if (PanelOverPictureOpen.isOpen) {
      return StillFrameBacked.isBacked ? 'mountedEarly' : 'stillOnly';
    }
    if (LiveChannelRequests.hostMounted.value ||
        PlayerRouteObserver.instance.isPlayerActive.value) {
      return 'overVideo';
    }
    return 'mountedEarly';
  }

  /// Where the shader stands: ready, loadError, unsupported or notLoaded.
  static String _shaderState() {
    if (GlassLens.ready) return 'ready';
    if (GlassLens.loadError != null) return 'loadError';
    if (!GlassLens.shaderFilterSupported) return 'unsupported';
    return 'notLoaded';
  }

  /// The status line: whether a pane on a screen with nothing playing
  /// behind it would lens now, and why not.
  @visibleForTesting
  static String statusLine() {
    final reason = globalLensOffReason();
    return 'MTV-GLASS status lens=${reason == null ? 1 : 0}'
        '${reason == null ? '' : ' reason=$reason'}'
        ' tier=${GlassHardware.tier.name}'
        ' model=${GlassHardware.modelId ?? (GlassHardware.modelRead ? 'unknown' : 'unread')}'
        ' shader=${_shaderState()}';
  }

  static void _onBridgeMounted(int liveBridges) =>
      _onMounted(GlassLensLayer.livePanes, lens: GlassLens.available);

  static void _onMounted(int livePanes, {required bool lens}) {
    if (_open != null) {
      _skipped++;
      return;
    }
    final now = _sinceStart.elapsed;
    if (_lastLine != null && now - _lastLine! < _minGap) {
      _skipped++;
      return;
    }
    final n = WidgetsBinding.instance.platformDispatcher.frameData.frameNumber;
    // Tests and builds without frame numbers have nothing to sample.
    if (n < 0) return;
    _open = _Sample(
      firstFrame: n,
      panes: livePanes,
      lens: lens,
      reason: lens ? null : lensOffReason(),
      bridges: GlassGroup.liveBackdropBridges,
    );
  }

  static double _refreshHz() {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    if (views.isEmpty) return 60;
    final hz = views.first.display.refreshRate;
    return hz > 0 ? hz : 60;
  }

  static void _onTimings(List<FrameTiming> timings) {
    final sample = _open;
    if (sample == null) return;
    final budget = Duration(microseconds: (1000000 / _refreshHz()).round());
    for (final t in timings) {
      if (t.frameNumber < sample.firstFrame) continue;
      sample.n++;
      final span = t.totalSpan;
      if (span > budget) sample.late++;
      if (span > sample.worst) sample.worst = span;
      if (sample.n >= _sampleFrames) break;
    }
    if (sample.n < _sampleFrames) return;
    _open = null;
    _lastLine = _sinceStart.elapsed;
    final skipped = _skipped;
    _skipped = 0;
    mtvProbe(
      formatLine(
        panes: sample.panes,
        lens: sample.lens,
        reason: sample.reason,
        tier: GlassHardware.tier.name,
        model: GlassHardware.modelId ??
            (GlassHardware.modelRead ? 'unknown' : 'unread'),
        bridges: sample.bridges,
        n: sample.n,
        late: sample.late,
        worst: sample.worst,
        skipped: skipped,
      ),
    );
  }

  /// One MTV-GLASS line. Pure, so its shape can be pinned by a test.
  @visibleForTesting
  static String formatLine({
    required int panes,
    required bool lens,
    String? reason,
    required String tier,
    required String model,
    required int bridges,
    required int n,
    required int late,
    required Duration worst,
    int skipped = 0,
  }) =>
      'MTV-GLASS panes=$panes lens=${lens ? 1 : 0}'
      '${!lens && reason != null ? ' reason=$reason' : ''}'
      ' tier=$tier model=$model bridges=$bridges '
      'n=$n late=$late '
      'worst=${(worst.inMicroseconds / 1000).toStringAsFixed(1)}ms'
      '${skipped > 0 ? ' skipped=$skipped' : ''}';
}

class _Sample {
  _Sample({
    required this.firstFrame,
    required this.panes,
    required this.lens,
    required this.reason,
    required this.bridges,
  });

  final int firstFrame;
  final int panes;
  final bool lens;
  final String? reason;
  final int bridges;
  int n = 0;
  int late = 0;
  Duration worst = Duration.zero;
}
