/// Stage 0 line classifier: the four engine lines the Stage 0 measurements need,
/// re-emitted under `MTV-` prefixes so they can actually be captured.
///
/// WHY THIS EXISTS, and why it is not redundant with fixing the log predicate.
///
/// Measured 2026-09-14 across all eight runs in `build/verify/*/log.txt`:
///
///   [Deinterlace]            0 lines
///   [SWDiag]                 0 lines
///   [SWHost]                 0 lines
///   [NativeAVPlayerHost]     0 lines
///   canPlayReverse           0 lines
///   effective video route    6 lines
///   memprobe                 1 line
///
/// The engine has been printing the transport capability line and the
/// deinterlace lines the whole time. They have never reached a log file because
/// the `--predicate` argument of `tools/verify/mtv_verify.py`'s `log stream`
/// invocation is
/// `eventMessage CONTAINS "MTV-" OR eventMessage CONTAINS "AetherEngine"`, and
/// only lines whose TEXT contains `[AetherEngine]` survive that, which is the
/// `.engine` category's own prefix and nothing else. So `check_capability_log`
/// in that same file cannot pass for a reason that has nothing to do with
/// playback. Fixing that predicate is one line and belongs to whoever owns that
/// file; it is not what this class is for.
///
/// BOTH ARE CITED BY SYMBOL ON PURPOSE. They were `:126-129` and `:307` here
/// until 2026-09-14 and the real lines were `:147-148` and `:862`; that file is
/// untracked and another agent is editing it, so its line numbers rot faster
/// than this comment is read.
///
/// What this class is for is the real Apple TV, where `simctl spawn log stream`
/// does not exist at all. Every device-only Stage 0 item ends up there, and the
/// only route off an Apple TV is
///
///   EngineLog.handler -> AppleTvVideoChannel.setEngineLogForwarding
///     -> AppleTvBackend._logEngineLine -> Stage0Probe -> LogService
///     -> LogService.uploadToServer()
///
/// WHY IT FILTERS INSTEAD OF FORWARDING EVERYTHING, stated correctly.
///
/// This comment used to claim the filtering is what stands between the report
/// and eviction. It is not, and the difference matters to whoever opens a
/// report that came back short. `AppleTvBackend._logEngineLine` already hands
/// EVERY forwarded engine line to `LogService` on the line after it calls this
/// class, so the unfiltered forward exists whether this class filters or not.
/// `LogService._maxEntries` is 2000 (lib/data/services/log_service.dart:73)
/// and `[SWDiag]` alone is 1 Hz (SoftwarePlaybackHost.swift:2393, :2441), so
/// that existing forward already turns the whole buffer over in about 33
/// minutes. What the four matchers buy is that the probe does not DOUBLE that
/// pressure. They do not relieve it. Each is still bounded: caps once per
/// session, the route on change only, deinterlace on graph build only, memory
/// only when a high-water actually moves.
///
/// THE CONSEQUENCE THAT IS STILL OPEN. `MTV-S0CAPS` is one line at session
/// start, so on a session longer than about half an hour it is evicted before
/// the viewer taps Send report. The real fix is either to stop mirroring every
/// forwarded engine line into `LogService` or to give the `MTV-S0*` lines their
/// own retention; neither is a one-liner and neither belongs to this class, so
/// it is written down as an open item in tools/verify/stage0.md's handoffs.
library;

import 'package:flutter/foundation.dart';

import '../util/mtv_probe.dart';
import 'appletv_backend.dart';
import 'stage0_host_stub.dart' if (dart.library.io) 'stage0_host_io.dart';

/// What the deinterlacer actually did this session.
///
/// FOUR states, not three, and the difference between the two software ones is
/// the whole point of the enum.
///
/// The staged plan asked for three and said to classify on the substring
/// `'engaged ['`. That is wrong, and wrong in the direction the plan itself
/// warns about. `DeinterlaceFilter.swift:38` declares
/// `enum Engine: String { case hardware, software }` and `:337` formats the
/// line as `engaged [\(wanted.rawValue)]`, so a perfectly ordinary SOFTWARE
/// graph prints `[Deinterlace] engaged [software]` and matching on
/// `'engaged ['` would file it under `hardware`. That would manufacture the
/// single most quotable wrong result available here: "hardware deinterlace
/// works on the Apple TV", asserted from a run where it did not.
///
/// [softwareFallback] and [softwareGraph] are also genuinely different events.
/// `ensureGraph` (DeinterlaceFilter.swift:130-165) tries `.hardware` first and
/// only prints `hardware graph unavailable` when that attempt fails, so:
///   - [softwareFallback] means hardware was tried, failed, and E0.6's
///     "29.97p instead of 59.94p for the rest of this session" cost was paid.
///   - [softwareGraph] means the software engine is simply what ran. That
///     happens when `config.mode` is not `.auto`, or when `hwDisabled` latched
///     earlier in the session, and it carries no such cost statement.
/// Collapsing them loses which of those two a run was.
enum Stage0Deinterlace {
  /// No ENGAGEMENT statement seen yet this session.
  ///
  /// Deliberately not "the line was never seen", which is what this used to
  /// say and is a different predicate. `[Deinterlace]` lines that state
  /// neither `engaged [...]` nor `hardware graph unavailable` leave the
  /// verdict here: the warm-up lines, the churn line, and the
  /// `no bwdif/yadif in the linked FFmpeg build` case at
  /// DeinterlaceFilter.swift:187-195, where `absent` is the CORRECT reading
  /// because no deinterlacer engaged. Nothing is lost by the narrower
  /// meaning, because [Stage0Probe] appends the whole raw engine line to every
  /// emitted `MTV-S0DEINT`, so the reader always has the line this verdict was
  /// formed from. What must never happen is reporting this as any kind of
  /// software result: "no engagement statement" and "we saw it say software"
  /// are different claims.
  absent,

  /// `[Deinterlace] engaged [hardware]`: the yadif_videotoolbox graph built.
  hardware,

  /// `[Deinterlace] engaged [software]` with no preceding fallback line.
  softwareGraph,

  /// `[Deinterlace] hardware graph unavailable; falling back to software.`
  softwareFallback,
}

/// Accumulates the deinterlace verdict for one session.
///
/// Pure: no I/O, no platform, so `test/playback/stage0_probe_test.dart` drives
/// it with the literal engine strings and a line-format drift in the engine
/// fails a test instead of silently emptying a Stage 0 report.
class Stage0DeinterlaceState {
  Stage0Deinterlace _verdict = Stage0Deinterlace.absent;
  int _rebuilds = 0;
  String? _warmup;

  Stage0Deinterlace get verdict => _verdict;

  /// The hardware warm-up's own outcome, `ready` or `unavailable`, null until
  /// that line has been seen.
  ///
  /// WHY IT IS A FIELD AND NOT LEFT IN THE RAW LINE. `DeinterlaceHardwareWarmup`
  /// runs `DeinterlaceFilter.prewarmHardwarePipeline()` and prints
  /// `[Deinterlace] hardware warm-up ready|unavailable after <n>s`
  /// (DeinterlaceHardwareWarmup.swift:22-33). That is the most direct evidence
  /// in this tree about whether a hardware deinterlacer exists on this hardware
  /// at all, which is exactly Stage 0 item 9's device-only half, and before
  /// this it was only reachable by reading free text by eye.
  ///
  /// NOT CLEARED BY [reset]: `DeinterlaceHardwareWarmup.shared` is a static
  /// `let` wrapping one detached `Task`, so the warm-up runs once per PROCESS
  /// and its line is printed once. Clearing it per session would report
  /// `warmup=unseen` for every session after the first, which is a worse answer
  /// than the true one.
  String? get warmup => _warmup;

  /// The hardware graph rebuild count this session, 0 when never stated.
  ///
  /// NOT a count of matching lines, which is what the staged plan asked for and
  /// would have capped at 1: `warnedAboutChurn` latches
  /// (DeinterlaceFilter.swift:137-138) so the churn line prints at most once per
  /// session. The number worth having is the one INSIDE the line, and both the
  /// churn line and the fallback line carry it.
  int get hardwareGraphRebuilds => _rebuilds;

  static final RegExp _churn = RegExp(r'hardware graph rebuilt (\d+) times');
  static final RegExp _gaveUp = RegExp(r'Rebuilt (\d+) time');

  void note(String line) {
    if (line.contains('hardware graph unavailable')) {
      _verdict = Stage0Deinterlace.softwareFallback;
    } else if (line.contains('engaged [hardware]')) {
      _verdict = Stage0Deinterlace.hardware;
    } else if (line.contains('engaged [software]')) {
      // Does not overwrite a fallback verdict: the fallback line always comes
      // first, and it is the more informative of the two.
      if (_verdict != Stage0Deinterlace.softwareFallback) {
        _verdict = Stage0Deinterlace.softwareGraph;
      }
    }
    if (line.contains('hardware warm-up ready')) {
      _warmup = 'ready';
    } else if (line.contains('hardware warm-up unavailable')) {
      _warmup = 'unavailable';
    }
    final churn = _churn.firstMatch(line) ?? _gaveUp.firstMatch(line);
    if (churn != null) {
      final n = int.tryParse(churn.group(1)!) ?? 0;
      if (n > _rebuilds) _rebuilds = n;
    }
  }

  /// Drops the verdict back to [Stage0Deinterlace.absent] for a new session.
  /// See [Stage0Probe.resetSession] for why this has to exist at all.
  /// [warmup] deliberately survives; it is a process fact, not a session fact.
  void reset() {
    _verdict = Stage0Deinterlace.absent;
    _rebuilds = 0;
  }
}

/// The four numbers the memory probe carries that Stage 0 item 5 asks about,
/// as parsed out of one `[AetherEngine] memprobe ...` line.
@immutable
class Stage0MemSample {
  const Stage0MemSample({
    required this.rssMb,
    required this.physFootprintMb,
    required this.ioSurfaceMb,
    required this.softwareDropped,
    required this.softwareTotal,
    required this.softwareMetricsPresent,
  });

  final int rssMb;
  final int physFootprintMb;

  /// `vmIOS`. On a device this is where decoded video frames live. It read 0 for
  /// an entire software session in build/verify/20260914-115709/log.txt, which
  /// is the single clearest reason the simulator's RSS is not an Apple TV's.
  final int ioSurfaceMb;

  final int softwareDropped;
  final int softwareTotal;

  /// Whether the line carried `swDropped=` at all, which the native routes do
  /// not. Without this the 0 that [parseMemprobe] substitutes would be emitted
  /// as a measured "no frames dropped", and a figure nobody measured is the
  /// worst thing this probe could produce.
  final bool softwareMetricsPresent;
}

/// Session high-water marks over [Stage0MemSample]s.
///
/// Pure, and deliberately emits nothing itself: the caller decides. [note]
/// returns true only when a high-water actually moved, because the probe is a
/// 30 s tick and re-stating an unchanged number 120 times an hour is what the
/// 2000-entry log buffer cannot afford.
class Stage0MemHighWater {
  int _rssMb = 0;
  int _physFootprintMb = 0;
  int _ioSurfaceMb = 0;
  int _dropped = 0;
  int _total = 0;
  bool _sawSoftwareMetrics = false;

  int get rssMb => _rssMb;
  int get physFootprintMb => _physFootprintMb;
  int get ioSurfaceMb => _ioSurfaceMb;
  int get droppedFrames => _dropped;
  int get totalFrames => _total;

  /// False when no sample this session carried `swDropped=`, which is the
  /// native-route case. [droppedFrames] and [totalFrames] are then both 0 and
  /// mean "not reported", not "none".
  bool get sawSoftwareMetrics => _sawSoftwareMetrics;

  bool note(Stage0MemSample s) {
    if (s.softwareMetricsPresent) _sawSoftwareMetrics = true;
    var moved = false;
    if (s.rssMb > _rssMb) {
      _rssMb = s.rssMb;
      moved = true;
    }
    if (s.physFootprintMb > _physFootprintMb) {
      _physFootprintMb = s.physFootprintMb;
      moved = true;
    }
    if (s.ioSurfaceMb > _ioSurfaceMb) {
      _ioSurfaceMb = s.ioSurfaceMb;
      moved = true;
    }
    if (s.softwareDropped > _dropped) {
      _dropped = s.softwareDropped;
      moved = true;
    }
    // Total rides along with dropped rather than moving the high-water itself:
    // the pair is only meaningful read together.
    if (s.softwareTotal > _total) _total = s.softwareTotal;
    return moved;
  }

  /// Zeroes all five marks for a new session. See [Stage0Probe.resetSession].
  void reset() {
    _rssMb = 0;
    _physFootprintMb = 0;
    _ioSurfaceMb = 0;
    _dropped = 0;
    _total = 0;
    _sawSoftwareMetrics = false;
  }
}

/// The seven `AVPlayerItem` transport flags from E0.4, as printed on the
/// healthy `.readyToPlay` path (NativeAVPlayerHost.swift:442-465).
@immutable
class Stage0TransportCaps {
  const Stage0TransportCaps({
    required this.canPlayReverse,
    required this.canPlaySlowReverse,
    required this.canPlayFastReverse,
    required this.canStepBackward,
  });

  final bool canPlayReverse;
  final bool canPlaySlowReverse;
  final bool canPlayFastReverse;
  final bool canStepBackward;
}

/// Classifies forwarded engine lines and re-emits the Stage 0 ones.
///
/// One entry point, [note], called from `AppleTvBackend._logEngineLine` before
/// the line is handed to the ordinary log. Everything it needs from the backend
/// is two readings: the app's own hardcoded transport ceiling and whether the
/// scanner happens to be stepping. It is deliberately not given the method
/// channel.
class Stage0Probe {
  Stage0Probe(this._backend);

  final AppleTvBackend _backend;

  final Stage0DeinterlaceState deinterlace = Stage0DeinterlaceState();
  final Stage0MemHighWater memory = Stage0MemHighWater();

  bool _capsEmitted = false;
  String _route = 'unknown';

  /// Puts every accumulator back to its start-of-session value.
  ///
  /// WHY THIS HAS TO EXIST. Everything this class publishes is documented as
  /// "this session", but `AppleTvBackend` is a `registerSingleton`
  /// (di/modules/playback_module.dart:292-293) and this probe is `late final`
  /// on it, so without an explicit reset every accumulator was really
  /// process-lifetime. Two concrete wrong answers came out of that:
  ///   - a `softwareFallback` verdict from channel A was still being asserted
  ///     for channel B, because [Stage0DeinterlaceState.note] deliberately
  ///     refuses to let `engaged [software]` overwrite a fallback verdict, and
  ///     `hardware graph unavailable` can only be printed when
  ///     `config.mode == .auto` (DeinterlaceFilter.swift:134). A later
  ///     non-auto session would have shown `engaged [software]` alone and
  ///     still reported the earlier session's fallback.
  ///   - `_capsEmitted` latched, so of the one transport-caps line each tune
  ///     offers (NativeAVPlayerHost.swift:442-464, on each item reaching
  ///     `.readyToPlay`) only the first of the whole app run survived, which
  ///     cannot answer item 7's per-route question at all.
  ///
  /// Called from `AppleTvBackend.play`, beside `scanner.reset()`.
  void resetSession() {
    deinterlace.reset();
    memory.reset();
    _capsEmitted = false;
    _route = 'unknown';
  }

  /// Cached because `Platform.environment` builds a map on every read and this
  /// is on the memory probe's path.
  static final bool _isSimulator = stage0IsSimulator();

  /// One token, always present, so no Stage 0 figure can be quoted without the
  /// host it came from. See stage0_host_io.dart for what was and was not
  /// measured about this detection.
  static String get _host => _isSimulator ? 'host=SIMULATOR' : 'host=device?';

  /// Cheap first, in the order the staged plan asked for and for the reason
  /// `_probeRate` in this same package is written the same way: this runs on
  /// every forwarded engine line, and `[SWDiag]` alone is 1 Hz.
  void note(String line) {
    // NO `if (!mtvProbes) return;` HERE, AND IT MUST NOT COME BACK.
    //
    // `mtvProbes` is `!kReleaseMode` (mtv_probe.dart:46) and build-tvos.sh
    // defaults to `--release` for a real Apple TV (`MODE="${1:-release}"` at
    // :42, `build tvos --release` at :124, `--simulator` only under
    // SIMULATOR=1). So that one line compiled this whole class out of the only
    // build that ever runs on the hardware every device-only Stage 0 item
    // needs, and none of MTV-S0CAPS / MTV-S0DEINT / MTV-S0MEM / MTV-S0ROUTE
    // could ever have been produced there.
    //
    // It also bought nothing. [_emit] routes its debugPrint copy through
    // `mtvProbe`, which self-guards on `mtvProbes` (mtv_probe.dart:50), so the
    // release build still writes no debugPrint. The only thing the gate
    // removed was the LogService copy, which is the device route.
    //
    // WHAT IT COSTS IN RELEASE: four substring tests per forwarded engine line,
    // and lines are only forwarded once the viewer has turned diagnostic
    // logging on, so the cost exists only in the configuration that asked for
    // it. The cheap `startsWith` gate below stays.
    if (!line.startsWith('[')) return;

    if (!_capsEmitted && line.contains('transport caps:')) {
      _emitCaps(line);
      return;
    }
    if (line.contains('[Deinterlace]')) {
      _emitDeinterlace(line);
      return;
    }
    if (line.contains('memprobe ')) {
      _emitMemory(line);
      return;
    }
    if (line.contains('effective video route = ')) {
      _emitRoute(line);
    }
  }

  // --- (a) item 7: transport capability, with the app's own ceiling beside it.

  static final RegExp _capsRe = RegExp(
    r'canPlayReverse=(\w+)\s+'
    r'canPlaySlowReverse=(\w+)\s+'
    r'canPlayFastReverse=(\w+)',
  );
  static final RegExp _stepBackRe = RegExp(r'canStepBackward=(\w+)');

  /// Returns null when the line is not an E0.4 capability line, so a drift in
  /// the engine's format shows up as a missing probe rather than as false
  /// flags.
  static Stage0TransportCaps? parseCaps(String line) {
    final m = _capsRe.firstMatch(line);
    final step = _stepBackRe.firstMatch(line);
    if (m == null || step == null) return null;
    return Stage0TransportCaps(
      canPlayReverse: m.group(1) == 'true',
      canPlaySlowReverse: m.group(2) == 'true',
      canPlayFastReverse: m.group(3) == 'true',
      canStepBackward: step.group(1) == 'true',
    );
  }

  void _emitCaps(String line) {
    final caps = parseCaps(line);
    if (caps == null) return;
    _capsEmitted = true;
    // THE ROUTE IS NOT DECORATION. These are AVPlayerItem flags, so they exist
    // only on .remoteBypass and .loopback. On .software there is no
    // AVPlayerItem and the correct reading of canPlayReverse=false is "not
    // applicable", not "reverse is impossible", which is the opposite of what
    // Backfield relies on. A verdict without a route beside it will be misread,
    // so this line always carries one even when it is still `unknown`.
    //
    // appMaxRate is the cross-check and the only thing here a predicate fix
    // could not have given us: AppleTvBackend.maxRealRate is hardcoded 2.0 and
    // nothing in this tree has ever compared it to what a route claims it can
    // actually do.
    _emit(
      'MTV-S0CAPS canPlayReverse=${caps.canPlayReverse} '
      'canPlaySlowReverse=${caps.canPlaySlowReverse} '
      'canPlayFastReverse=${caps.canPlayFastReverse} '
      'canStepBackward=${caps.canStepBackward} '
      'appMaxRate=${AppleTvBackend.maxRealRate} '
      'stepping=${_backend.scanner.state.value.byStepping} '
      'route=$_route $_host',
    );
  }

  // --- (b) item 9: deinterlace engagement.

  void _emitDeinterlace(String line) {
    deinterlace.note(line);
    // The whole line, because item 9's open questions are in its detail: which
    // chain, which pixel format, which geometry. The raw line is already in the
    // LogService buffer from _logEngineLine; this copy exists to carry the
    // MTV- prefix the harness predicate and a grep both key on.
    _emit('MTV-S0DEINT verdict=${deinterlace.verdict.name} '
        'rebuilds=${deinterlace.hardwareGraphRebuilds} '
        'warmup=${deinterlace.warmup ?? "unseen"} '
        'route=$_route $_host $line');
  }

  // --- (c) item 5: memory shape. The NUMBER is device-only; see stage0.md.

  static final RegExp _rssRe = RegExp(r'\brss=(\d+)MB');
  static final RegExp _physRe = RegExp(r'\bphysFP=(\d+)MB');
  static final RegExp _iosRe = RegExp(r'\bvmIOS=(\d+)MB');
  static final RegExp _dropRe = RegExp(r'\bswDropped=(\d+)/(\d+)');

  /// Returns null unless `rss=`, `physFP=` and `vmIOS=` are all present.
  /// `swDropped=` is OPTIONAL and reads 0/0 when it is missing.
  ///
  /// WHY swDropped IS OPTIONAL. It is written only when
  /// `softwareHost?.loadRenderMetrics()` returned metrics
  /// (AetherEngine+Diagnostics.swift:315-316, the argument built at :156), and
  /// that host exists only on the software route; the field's own doc at
  /// :303-306 says "Empty on a native session". Requiring it meant
  /// `MTV-S0MEM` was silently never emitted on `.loopback` or `.remoteBypass`,
  /// which is the opposite of what Stage 0 item 5 asks: item 5 is a
  /// whole-process jetsam question and does not care which route is running.
  ///
  /// WHY THE ALL-OR-NOTHING REASONING DOES NOT APPLY TO THIS PAIR. This doc
  /// used to justify the rule with "a partial sample would be reported as a
  /// high-water of zero". [Stage0MemHighWater.note] only ever RAISES, so a 0
  /// cannot lower a mark a software session already set; the worst a native
  /// line can do is leave the pair where it was. The reasoning does still hold
  /// for a line that is not a memprobe line at all, and that is what the three
  /// required fields now decide.
  ///
  /// NOT VERIFIED HERE: that a `.loopback` or `.remoteBypass` memprobe line
  /// really omits the field on hardware. It is read off the Swift source, not
  /// off a capture; every captured memprobe line in build/verify is a software
  /// session and carries `swDropped=`.
  static Stage0MemSample? parseMemprobe(String line) {
    final rss = _rssRe.firstMatch(line);
    final phys = _physRe.firstMatch(line);
    final ios = _iosRe.firstMatch(line);
    final drop = _dropRe.firstMatch(line);
    if (rss == null || phys == null || ios == null) return null;
    return Stage0MemSample(
      rssMb: int.parse(rss.group(1)!),
      physFootprintMb: int.parse(phys.group(1)!),
      ioSurfaceMb: int.parse(ios.group(1)!),
      softwareDropped: drop == null ? 0 : int.parse(drop.group(1)!),
      softwareTotal: drop == null ? 0 : int.parse(drop.group(2)!),
      softwareMetricsPresent: drop != null,
    );
  }

  void _emitMemory(String line) {
    final sample = parseMemprobe(line);
    if (sample == null) return;
    if (!memory.note(sample)) return;
    // `unreported`, not `0/0`. The native routes carry no `swDropped=` field,
    // and printing the substituted zero would state a frame-drop measurement
    // that was never taken. The plan acts on these verdicts, so "we did not
    // measure it" has to be visibly different from "we measured none".
    final dropped = memory.sawSoftwareMetrics
        ? '${memory.droppedFrames}/${memory.totalFrames}'
        : 'unreported';
    _emit(
      'MTV-S0MEM rssHigh=${memory.rssMb}MB '
      'physFPHigh=${memory.physFootprintMb}MB '
      'vmIOSHigh=${memory.ioSurfaceMb}MB '
      'swDropped=$dropped '
      'route=$_route $_host',
    );
  }

  // --- (d) item 8: the route. Already captured on the simulator; this copy is
  // for the device, where the predicate fix buys nothing because there is no
  // log stream to apply it to.

  static final RegExp _routeRe = RegExp(r'effective video route = (\S+)');

  static String? parseRoute(String line) =>
      _routeRe.firstMatch(line)?.group(1);

  void _emitRoute(String line) {
    final route = parseRoute(line);
    if (route == null) return;
    _route = route;
    _emit('MTV-S0ROUTE route=$route $_host');
  }

  /// Both capture paths at once, because they are not interchangeable.
  ///
  /// [mtvProbe] is `debugPrint`, and that is what the simulator harness
  /// captures: MTV-SEG, MTV-RATE, MTV-VOD, MTV-NAV and MTV-SEEKAXIS all appear
  /// in build/verify/*/log.txt through it. It does not reach LogService, so on
  /// a real Apple TV it goes nowhere a household member could send back.
  /// [AppleTvBackend.stage0Log] is the buffer that `uploadToServer()` sends,
  /// which is the only device route, and it is not captured by `log stream`.
  void _emit(String line) {
    mtvProbe(line);
    _backend.stage0Log(line);
  }
}
