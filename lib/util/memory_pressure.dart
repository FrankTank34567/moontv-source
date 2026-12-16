/// What the app does when the system says memory is short, and the periodic
/// line that says how much memory it is holding.
///
/// WHY THIS EXISTS. the owner, 2026-09-24: "There should be mechanisms to prevent
/// runaway memory usage." The app stays on all evening on an Apple TV 4K
/// (2nd gen), and a memory kill in the middle of a programme is the failure
/// being prevented. The audit that followed
/// (`.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md`, row M1) found no response
/// to a memory warning anywhere in the app apart from Flutter's own default,
/// which clears the finished-image cache and nothing else
/// (`PaintingBinding.handleMemoryPressure`, flutter/lib/src/painting/
/// binding.dart:158-161). Images still held by mounted widgets, the guide's
/// corner preview and the engine's buffers were never given back.
///
/// WHAT IT DOES on a warning (fix F1):
/// - writes one line to the diagnostic log, with the free memory the native
///   side measured when there is one;
/// - empties the image cache, the images widgets still hold included
///   ([ImageCache.clearLiveImages]);
/// - lowers the cache's byte limit to [constrainedImageCacheBytes] for
///   [constrainedPeriod], then puts the old limit back;
/// - tells whoever listens to [sheds]. That is how other parts of the app
///   give memory back without this file knowing about them: the live TV host
///   closes the guide's corner preview on it, and the later fix groups (the
///   guide's programme map, the trickplay sheets, small caches) subscribe the
///   same way.
///
/// Two sources can report the same warning. Flutter forwards the system's
/// warning to [WidgetsBindingObserver.didHaveMemoryPressure], and the Swift
/// host bridges `UIApplication.didReceiveMemoryWarningNotification` over
/// [channelName]. Reports inside [coalesceWindow] of the last shed are
/// logged and otherwise treated as the same warning.
///
/// FLUTTER'S REPORT IS NOT ALWAYS A WARNING (2026-11-13). The iOS/tvOS
/// engine sends the same `memoryPressure` message every time the app goes
/// to the background, with no memory warning at all (Flutter 3.44.1,
/// shell/platform/darwin/ios/framework/Source/FlutterEngine.mm:
/// `flutterDidEnterBackground:` calls `notifyLowMemory`, which sends
/// `{"type": "memoryPressure"}` on the system channel). On the new Apple TV
/// 4K (A19, AppleTV18,1) the app went to the background for one to two
/// seconds three times in three minutes (MTV-SHELF appState=2, then
/// "re-tune after background"); each bounce was logged as
/// `MEM pressure source=flutter availMB=- ... shed=N`, with no
/// `MTV-MEM warning` from the native host, closed the corner preview, held
/// the image cache at 32 MB for ten minutes, and refused the second picture
/// as `justWarned` 28 and 38 s later with 1,126 MB available to the app and
/// 3,021 MB to the box. the owner: "i tried to add a second picture and got 'this
/// apple tv was short of room a moment ago'".
///
/// So on Apple TV, where the native host reports every real warning with
/// its numbers, Flutter's report alone is judged ([judgeFlutterReport]): it
/// is measured (so its line carries the numbers), and it counts as a warning
/// only when the measurement itself is short ([unconfirmedWarningAvailableBytes],
/// [BoxMemoryBudget.boxWarningLineBytes]) or nothing could be measured with
/// the app on screen. A native warning heard within [coalesceWindow] is the
/// same warning and decides alone. Off Apple TV, where nothing is measured,
/// Flutter's report is still a warning as before.
///
/// THE HEARTBEAT. Every [heartbeatInterval] one line records the image
/// cache's size and counts, any counts registered with [watchCount] (the
/// guide's programme count), and on Apple TV the process's available memory,
/// its footprint and the free disk. It is written only while diagnostic
/// logging is on, and nothing is measured when it is off. The engine's own
/// 30 s memory probe runs only while a video is loaded; this one covers the
/// home screen and the guide as well, and available memory plus footprint is
/// roughly the limit the system kills at, which nobody has measured.
///
/// REDUCED RESOURCES (tvOS 27, plan batch D2). Apple,
/// UIApplication.systemPrefersReducedResourceUsage: "When this value is YES,
/// the system has entered a state where it would prefer apps to scale back
/// resource-intensive work"
/// (developer.apple.com/documentation/uikit/uiapplication/systemprefersreducedresourceusage).
/// The Swift host reads it at launch and on its change notification and
/// bridges it over [channelName] (commit 26291f4e0): [reducedResourcesMethod]
/// answers a Bool, or null below tvOS 27, and [reducedResourcesChangedMethod]
/// arrives with `{"reducedResources": Bool}`. While it is on, this app is
/// constrained exactly as after a warning ([isConstrained] true, the image
/// cache held at [constrainedImageCacheBytes], one shed when it turns on), but
/// for as long as the flag stays on rather than for [constrainedPeriod]. The
/// two are kept apart: a warning's ten minutes run out on their own clock and
/// never end a flag that is still on, and the flag turning off never ends a
/// warning's ten minutes early. When tvOS sets the flag on an Apple TV is not
/// documented, so every value is logged (`MEM reducedResources=`).
///
/// HEAT (audit A2, 2026-09-25). Apple, ProcessInfo.thermalState: "At higher
/// thermal states your app should reduce usage of system resources"
/// (developer.apple.com/documentation/foundation/processinfo/thermalstate-swift.property).
/// The Swift host reads the state at launch and on its change notification
/// and bridges it over [channelName]: [thermalStateMethod] answers "nominal",
/// "fair", "serious" or "critical", and [thermalStateChangedMethod] arrives
/// with `{"thermalState": String}`. While it is serious or critical this app
/// counts as constrained ([isConstrained] true, [thermalHot]), so the home
/// screen's trailer holds and the guide's corner preview does not open, and
/// one shed goes out when it turns hot, which closes a corner preview already
/// playing. Each is a second decoder, the optional work Apple's rule is about.
/// Unlike a warning or the reduced-resource preference, heat does NOT empty
/// or hold down the image cache: the cache is memory, not heat, and emptying
/// it would only make the box decode every picture on screen again. Every
/// value is logged (`MEM thermal=`).
///
/// ROOM FOR A SECOND PICTURE (2026-09-27). The small picture of "Two
/// pictures" and the guide's corner preview each start a second decode. They
/// used to be refused whenever [isConstrained] was true, and on an
/// Apple TV that was most of the time the viewer asked: the device
/// reports of 2026-09-24 to 09-27 show memory warnings arriving while the
/// viewer browses Home, the recordings, a library or a details page (often
/// as a panel over the paused picture), at footprints of 1.55 to 1.78 GB with
/// 320 to 550 MB left; the image cache is emptied, the footprint is back near
/// 1.1 GB within seconds, and the viewer is back on live TV with about 1 GB
/// available, yet [isConstrained] stays true for the ten minutes. the owner,
/// 2026-09-27 22:25 local time: "there isnt room for a second picture right now. try
/// again in a few minutes. every time" (20:19:30 warning at availMB=732 on
/// Home; refusals at 20:20:36 and 20:21:09 with availMB=1001 measured in
/// between). [roomForSecondDecode] asks the question that matters instead:
/// is there room NOW for what the second decode needs
/// ([secondDecodeNeedBytes]) with [secondDecodeMarginBytes] still free? It
/// measures `os_proc_available_memory()` on the host, trims what the app can
/// give back and measures again when it is close, and still refuses while the
/// box is hot, while tvOS asks apps to use less, for [warningHold] after a
/// warning, when the measure is still falling, and until [warningSettle]
/// unless there is [warningSettleExtraBytes] more than usual. Off Apple TV,
/// where nothing is measured, it falls back to [isConstrained].
///
/// THE BOX, NOT JUST THE PROCESS (2026-10-24). Moon TV was killed on the
/// Apple TV at 12:35:45 local time (JetsamEvent, reason vm-pageshortage, largest
/// process Runner) with `os_proc_available_memory()` answering 1,150 to
/// 1,300 MB all day: the box had 19 MB free. A 4K HDR clip on the CALM!
/// channel doubles the system render server backboardd (about 450 to about
/// 900 MB) and the AVPlayer daemons hold about 750 MB, so the A12's 3 GB has
/// no room, and the next transient in this app (the guide opening, +300 to
/// 380 MB; a film starting, peak 1,224 MB) is what the kernel sees last. No
/// leak: every steady state measured flat (TODO-LOG 2026-10-24 13:06 and
/// 14:47 local time). the owner: "Calm should not sacrifice HDR", so nothing here touches
/// the picture; the app reads the box's own memory instead
/// (`MoonTvMemoryMonitor.boxMemory()`, host_statistics64; [BoxMemory]) and:
/// - logs it in the heartbeat, the `MEM room` line and the warning line;
/// - refuses a second decode when the BOX is short as well as when the
///   process is ([DecodeRoomVerdict.boxShort], [secondDecodeBoxMarginBytes]),
///   and the small picture's watch closes it below [secondDecodeBoxFloorBytes];
/// - before a guide open or a film start, [prepareForTransient] trims the
///   image cache's unused pictures, and when the box (or the process) has
///   less than the transient's need plus a margin, also sheds: the corner
///   preview, every engine, and one [sheds] broadcast so the usual listeners
///   give back. The figures for the box ([guideOpenNeedBytes],
///   [filmStartNeedBytes], [transientBoxMarginBytes]) are labelled measured or
///   inferred where they are defined.
///
/// RELEASE BUILDS. These lines go straight to the app's log (LogService), not
/// through `mtvProbe`, so a release build writes them too, but only when the
/// viewer has diagnostic logging on, which is LogService's own gate. A memory
/// warning is written at warning level, the heartbeat at debug level.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'box_memory_budget.dart';

/// Where a memory warning was heard.
enum MemoryPressureSource {
  /// [WidgetsBindingObserver.didHaveMemoryPressure].
  flutter,

  /// The Swift host's `UIApplication.didReceiveMemoryWarningNotification`,
  /// bridged over [MemoryPressure.channelName].
  native,

  /// Raised by the app itself (tests, a debug action).
  app,

  /// tvOS 27's reduced-resource preference turned on (see
  /// [MemoryPressure.reducedResources]).
  reducedResources,

  /// The box's thermal state reached serious or critical (see
  /// [MemoryPressure.thermalHot]).
  thermal,

  /// Sent by [MemoryPressure.prepareForTransient] before a guide open or a
  /// film start, only when the box or the process measured short of the
  /// transient's need. Not a warning: it starts no constrained period and
  /// does not hold the image cache down.
  transient,
}

/// The whole Apple TV's memory, as the Swift host read it from
/// `host_statistics64(HOST_VM_INFO64)` (`MoonTvMemoryMonitor.boxMemory()`).
/// Absent on an older host, off Apple TV and when the kernel call failed:
/// then nothing about the box is known and the process figures decide alone.
///
/// [availableBytes] is the host's derived figure, INFERRED from XNU's
/// `VM_CHECK_MEMORYSTATUS` (free less speculative, plus file-backed pageable
/// pages, plus purgeable only with the compressor empty); the parts are kept
/// so the device log shows which one moved. See the Swift comment for the
/// derivation and the one kill it was checked against.
@immutable
class BoxMemory {
  const BoxMemory({
    required this.availableBytes,
    this.freeBytes,
    this.speculativeBytes,
    this.fileBytes,
    this.purgeableBytes,
    this.wiredBytes,
    this.compressedBytes,
    this.activeBytes,
    this.inactiveBytes,
    this.totalBytes,
  });

  /// The figure jetsam is believed to judge on.
  final int availableBytes;

  /// Free pages, speculative ones not counted.
  final int? freeBytes;
  final int? speculativeBytes;

  /// File-backed pageable pages: given back first under pressure.
  final int? fileBytes;
  final int? purgeableBytes;

  /// Wired (never paged) pages: 2,223 MB at the kill of 2026-10-24.
  final int? wiredBytes;

  /// Pages held by the compressor.
  final int? compressedBytes;
  final int? activeBytes;
  final int? inactiveBytes;

  /// `ProcessInfo.physicalMemory`.
  final int? totalBytes;

  /// The wire key that says a host measured the box at all.
  static const String availableKey = 'boxAvailableBytes';

  /// Reads the `box*Bytes` keys out of a host answer (a `snapshot`, an
  /// `available` or a `memoryWarning` map). Null when [availableKey] is
  /// absent: an older host, or the kernel call failed.
  static BoxMemory? fromMap(Map<Object?, Object?>? map) {
    if (map == null) return null;
    final available = (map[availableKey] as num?)?.toInt();
    if (available == null) return null;
    int? read(String key) => (map[key] as num?)?.toInt();
    return BoxMemory(
      availableBytes: available,
      freeBytes: read('boxFreeBytes'),
      speculativeBytes: read('boxSpeculativeBytes'),
      fileBytes: read('boxFileBytes'),
      purgeableBytes: read('boxPurgeableBytes'),
      wiredBytes: read('boxWiredBytes'),
      compressedBytes: read('boxCompressedBytes'),
      activeBytes: read('boxActiveBytes'),
      inactiveBytes: read('boxInactiveBytes'),
      totalBytes: read('boxTotalBytes'),
    );
  }

  /// `boxAvailMB=.. boxFreeMB=.. boxFileMB=.. boxWiredMB=.. boxCompressedMB=..`
  /// for a log line; [none] for a box nobody measured.
  static String logFields(BoxMemory? box) {
    if (box == null) return 'boxAvailMB=-';
    return 'boxAvailMB=${MemoryPressure._mb(box.availableBytes)} '
        'boxFreeMB=${MemoryPressure._mb(box.freeBytes)} '
        'boxFileMB=${MemoryPressure._mb(box.fileBytes)} '
        'boxWiredMB=${MemoryPressure._mb(box.wiredBytes)} '
        'boxCompressedMB=${MemoryPressure._mb(box.compressedBytes)}';
  }

  @override
  String toString() => 'BoxMemory(${availableBytes >> 20} MB available)';
}

/// One measurement from the host: the process's figures and, when the host
/// sends them, the box's ([box]).
@immutable
class MemoryReading {
  const MemoryReading({this.availableBytes, this.footprintBytes, this.box});

  /// `os_proc_available_memory()`; null when the host did not answer it.
  final int? availableBytes;

  /// The process's phys_footprint.
  final int? footprintBytes;

  /// The whole box, or null when not measured.
  final BoxMemory? box;

  int? get boxAvailableBytes => box?.availableBytes;

  static MemoryReading? fromMap(Map<Object?, Object?>? map) {
    if (map == null) return null;
    final box = BoxMemory.fromMap(map);
    // The box's own RAM sizes the margins (BoxMemoryBudget): the first
    // reading that carries it settles the budget for the session.
    final total = box?.totalBytes;
    if (total != null && total > 0) MemoryPressure.noteBox(totalBytes: total);
    return MemoryReading(
      availableBytes: (map['availableBytes'] as num?)?.toInt(),
      footprintBytes: (map['footprintBytes'] as num?)?.toInt(),
      box: box,
    );
  }
}

/// One shed: the moment listeners should give memory back.
@immutable
class MemoryShed {
  const MemoryShed({
    required this.sequence,
    required this.source,
    required this.at,
    this.availableBytes,
    this.footprintBytes,
    this.box,
  });

  /// 1 for the first shed of the process, counting up.
  final int sequence;
  final MemoryPressureSource source;
  final DateTime at;

  /// `os_proc_available_memory()` when the native side measured it.
  final int? availableBytes;

  /// The process's phys_footprint when the native side measured it.
  final int? footprintBytes;

  /// The box when the native side measured it.
  final BoxMemory? box;
}

/// A line for the app's log. [warning] is true for a memory warning, false
/// for the heartbeat and other routine lines.
typedef MemoryLogWriter = void Function(String line, {required bool warning});

/// What [MemoryPressure.roomForSecondDecode] found.
enum DecodeRoomVerdict {
  /// Measured: the second decode fits with the margin left over.
  room,

  /// Nothing could be measured (off Apple TV, or the host did not answer)
  /// and memory is not short by the older rule ([MemoryPressure.isConstrained]).
  roomUnmeasured,

  /// The box is at serious or critical heat. Changes when it cools.
  hot,

  /// tvOS 27 asks apps to use less. Changes when tvOS says so.
  reducedResources,

  /// A memory warning arrived less than [MemoryPressure.warningHold] ago
  /// (what is given back after one takes a few seconds to show), or less
  /// than [MemoryPressure.warningSettle] ago without
  /// [MemoryPressure.warningSettleExtraBytes] to spare.
  justWarned,

  /// Measured: not enough room even after trimming.
  short,

  /// Nothing could be measured and [MemoryPressure.isConstrained] is true
  /// (the ten minutes after a warning).
  constrainedUnmeasured,

  /// Measured: the BOX (the whole Apple TV, not this process) has less than
  /// the decode's need plus [MemoryPressure.secondDecodeBoxMarginBytes], even
  /// after trimming; or a transient that found the box short is still
  /// settling ([MemoryPressure.transientSettle]). Changes when whatever holds
  /// the box's memory (a 4K HDR picture in the system's render server) lets
  /// go, which nothing in this app can promise.
  boxShort,
}

/// What [MemoryPressure.judgeFlutterReport] made of a Flutter memory report
/// on Apple TV.
enum FlutterReportVerdict {
  /// A native warning arrived within [MemoryPressure.coalesceWindow]: the
  /// same warning, handled by the native one. Not counted again.
  nativeEcho,

  /// Measured short: counted as a warning.
  short,

  /// The app was not on screen: Flutter sends the report on every entry to
  /// the background. Not counted.
  background,

  /// Nothing measured with the app on screen: counted as a warning.
  unmeasured,

  /// Measured with room and on screen, and the native host said nothing.
  /// Not counted.
  roomy,
}

/// The answer of [MemoryPressure.roomForSecondDecode], with the numbers it
/// was judged on for the log and for the caller's own lines.
@immutable
class DecodeRoom {
  const DecodeRoom({
    required this.verdict,
    required this.needBytes,
    required this.marginBytes,
    this.availableBytes,
    this.availableAfterShedBytes,
    this.shed = false,
    this.boxAvailableBytes,
    this.boxAvailableAfterShedBytes,
    this.boxMarginBytes = MemoryPressure.secondDecodeBoxMarginBytes,
    this.stepped = false,
    this.availableAfterStepBytes,
    this.boxAvailableAfterStepBytes,
  });

  final DecodeRoomVerdict verdict;
  final int needBytes;
  final int marginBytes;

  /// `os_proc_available_memory()` before anything was trimmed; null when it
  /// could not be read.
  final int? availableBytes;

  /// The same after trimming; null when nothing was trimmed.
  final int? availableAfterShedBytes;

  /// Whether the app gave memory back to make room.
  final bool shed;

  /// The box's available memory before anything was trimmed; null when the
  /// host did not measure the box.
  final int? boxAvailableBytes;

  /// The same after trimming; null when nothing was trimmed.
  final int? boxAvailableAfterShedBytes;

  /// What the box must still have after the decode.
  final int boxMarginBytes;

  /// Whether the big picture was stepped down to make room
  /// ([MemoryPressure.roomForSecondDecode]'s `makeRoom`, the owner 2026-11-15).
  final bool stepped;

  /// The process's and the box's available memory measured after that step;
  /// null when there was none.
  final int? availableAfterStepBytes;
  final int? boxAvailableAfterStepBytes;

  bool get allowed =>
      verdict == DecodeRoomVerdict.room ||
      verdict == DecodeRoomVerdict.roomUnmeasured;

  /// The available memory the decision rests on (after a trim when there
  /// was one).
  int? get judgedAvailableBytes =>
      availableAfterStepBytes ?? availableAfterShedBytes ?? availableBytes;

  /// The box's available memory the decision rests on.
  int? get judgedBoxAvailableBytes =>
      boxAvailableAfterStepBytes ??
      boxAvailableAfterShedBytes ??
      boxAvailableBytes;

  @override
  String toString() => 'DecodeRoom(${verdict.name})';
}

/// What [MemoryPressure.judgeTransient] found before a guide open or a film
/// start.
enum TransientVerdict {
  /// Measured: the transient fits with the margins to spare.
  room,

  /// Nothing measured (off Apple TV, the host did not answer in time).
  roomUnmeasured,

  /// The box has less than the need plus the box margin.
  boxShort,

  /// The process has less than the need plus the process margin.
  processShort,
}

/// What [MemoryPressure.prepareForTransient] did, for the caller's own line
/// and for tests.
@immutable
class TransientPrep {
  const TransientPrep({
    required this.who,
    required this.needBytes,
    required this.verdict,
    required this.shed,
    required this.elapsed,
    this.before,
    this.after,
    this.timedOut = false,
  });

  final String who;
  final int needBytes;
  final TransientVerdict verdict;

  /// Whether the app shed beyond the image cache's unused pictures (which it
  /// always trims).
  final bool shed;
  final Duration elapsed;

  /// The reading the verdict rests on; null when nothing was measured.
  final MemoryReading? before;

  /// The reading after the shed settled; null when there was no shed or the
  /// host did not answer in time.
  final MemoryReading? after;

  /// The host did not answer within the time box.
  final bool timedOut;

  @override
  String toString() => 'TransientPrep($who ${verdict.name})';
}

class MemoryPressure {
  MemoryPressure({DateTime Function()? clock}) : _now = clock ?? DateTime.now;

  /// The app's one instance, installed from `main`.
  static MemoryPressure instance = MemoryPressure();

  /// Shared with the Swift host (`MoonTvMemoryMonitor` in
  /// tvos/Runner/AppDelegate.swift).
  static const String channelName = 'moontv/memory';

  /// Swift to Dart: a memory warning arrived. Arguments are a map with
  /// `availableBytes`, `footprintBytes` and `count`.
  static const String warningMethod = 'memoryWarning';

  /// Dart to Swift: the numbers for the heartbeat. Answers a map with
  /// `availableBytes`, `footprintBytes` and `freeDiskBytes`.
  static const String snapshotMethod = 'snapshot';

  /// Dart to Swift: tvOS 27's reduced-resource preference now. Answers a
  /// Bool, or null below tvOS 27 (`MoonTvMemoryMonitor.reducedResources()`).
  static const String reducedResourcesMethod = 'reducedResources';

  /// Swift to Dart: that preference changed. Arguments are
  /// `{"reducedResources": Bool}`.
  static const String reducedResourcesChangedMethod = 'reducedResourcesChanged';

  /// Dart to Swift: the thermal state now. Answers "nominal", "fair",
  /// "serious" or "critical" (`MoonTvMemoryMonitor.thermalWord`).
  static const String thermalStateMethod = 'thermalState';

  /// Swift to Dart: the thermal state changed. Arguments are
  /// `{"thermalState": String}`.
  static const String thermalStateChangedMethod = 'thermalStateChanged';

  /// The image cache's byte limit while memory is short. The reduced device
  /// tier's figure (`lib/util/device_performance.dart`), which is what the
  /// app already chose for a box that has little memory.
  static const int constrainedImageCacheBytes = 32 << 20;

  /// How long the lower limit lasts after the last warning.
  static const Duration constrainedPeriod = Duration(minutes: 10);

  /// Reports this close to the last shed are the same warning heard twice.
  static const Duration coalesceWindow = Duration(seconds: 2);

  static const Duration heartbeatInterval = Duration(minutes: 5);

  /// Dart to Swift: available memory and footprint now, without the disk
  /// read [snapshotMethod] also makes. Answers a map with `availableBytes`
  /// and `footprintBytes`. Asked by [roomForSecondDecode] and by the small
  /// picture's watch, which asks once a second.
  static const String availableMethod = 'available';

  /// Dart to Swift: every engine gives back what it can without stopping
  /// (`AetherEngine.shedMemoryInAllEngines()`, the same call a warning
  /// makes). Answers a map with `engines`, `scrubExtractors`,
  /// `lookBehindStills`.
  static const String shedEnginesMethod = 'shedEngines';

  /// What one more live picture is budgeted to cost. MEASURED once: the
  /// guide's corner preview of an internet channel (Apple's player path)
  /// raised the footprint from 936 to 1098 MB, +162 MB (device report
  /// 2026-09-25 21:47:48 to 21:48:18). An antenna channel decoded on the
  /// processor has not been measured (its decoded pictures are larger than a
  /// hardware decode's), so the budget is set above the one measurement; the
  /// small picture logs what it really cost (`MTV-2PIC mem`) so this figure
  /// can be replaced by a measured one.
  static const int secondDecodeNeedBytes = 300 << 20;

  /// What must still be free after the second decode has started. Memory
  /// warnings on this box arrived with 320 to 550 MB left (reports of
  /// 2026-09-25 to 09-27); keeping 500 MB free keeps the two pictures out of
  /// that range on their own, and the small picture's watch
  /// ([secondDecodeFloorBytes]) closes it if something else pushes memory
  /// down later. With the need, a second decode starts when 800 MB is
  /// available; one live picture on this box measured 1000 to 1300 MB.
  static const int secondDecodeMarginBytes = 500 << 20;

  /// While a small picture is up: below this much available memory it is
  /// closed before the system has to warn, so the big picture never pays
  /// for it. Warnings on this box arrived at 320 to 550 MB available.
  static const int secondDecodeFloorBytes = 400 << 20;

  /// How long after a memory warning no second decode starts. The footprint
  /// was back down at the next reading after a warning in the reports (1703
  /// MB at 18:37:52 to 930 MB at 18:37:54 on 2026-09-25; 1736 MB at 17:46:45
  /// to 944 MB at 17:47:17), and warnings come in bursts (four in 40 s at
  /// 18:37), so a minute covers a burst without making the viewer wait ten.
  static const Duration warningSettle = Duration(minutes: 1);

  /// The first part of [warningSettle], when no second decode starts
  /// whatever is measured: what the warning's shed gives back takes a few
  /// seconds to show (the footprint was back down at the next reading, two
  /// seconds after, in the reports of 2026-09-25).
  static const Duration warningHold = Duration(seconds: 10);

  /// After [warningHold] and until [warningSettle], a second decode starts
  /// only with this much more than the usual need and margins, on the
  /// process AND on the box, measured now (2026-11-13). The box's readings
  /// swing 50 to 200 MB within a minute (grid design 4.6), so 256 MB covers
  /// the swing; a box that has room only by the usual margins waits out the
  /// minute as before. On the A12 the box usually reads 450 to 650 MB on live
  /// TV, under the 756 MB this asks for, so the A12 keeps its minute; the
  /// A19 read 3,000 MB and goes ahead.
  static const int warningSettleExtraBytes = 256 << 20;

  /// A Flutter memory report the native host did not confirm counts as a
  /// warning when the process has less than this available. The A12's real
  /// warnings arrived at 320 to 550 MB available (reports of 2026-09-25 to
  /// 09-27); one live picture on either box reads 1,000 to 1,370 MB.
  static const int unconfirmedWarningAvailableBytes = 600 << 20;

  /// How long to wait after trimming before measuring again: a closed
  /// engine and an emptied cache are handed back asynchronously.
  static const Duration shedSettle = Duration(milliseconds: 400);

  // ---- The box (2026-10-24). INFERRED figures until measured on the TV. ----

  /// What the BOX must still have after a second decode has started.
  ///
  /// INFERRED (XNU, see `MoonTvMemoryMonitor.boxMemory()`): the kernel kills
  /// at about 5 % of RAM available (about 150 MB on this 3 GB box; the one
  /// kill on record had 158 MB by this measure) and warns at three times
  /// that (about 450 MB). With [secondDecodeNeedBytes] (300 MB) the second
  /// decode starts only when the box has 500 MB, which leaves it above its
  /// own warning line once the decode is paid for, and 350 MB above the kill
  /// line. The HDR render server grew by about 450 MB in 35 s on the clip
  /// change of 2026-10-24; that is what the watch floor below is for.
  static const int secondDecodeBoxMarginBytes = 200 << 20;

  /// While a small picture is up: below this much BOX memory it is closed,
  /// as [secondDecodeFloorBytes] closes it on the process figure.
  ///
  /// INFERRED: 100 MB above the kill line (about 150 MB), which at the
  /// measured growth of the HDR clip change (about 13 MB/s) is about seven
  /// seconds, enough for the once-a-second watch to see it and the close to
  /// hand its memory back. The kernel's warning line (about 450 MB) is above
  /// this, so a warning normally closes the picture first; the floor is for
  /// the case on record, where no warning is in evidence before the kill.
  static const int secondDecodeBoxFloorBytes = 256 << 20;

  /// What opening the guide costs, for [prepareForTransient].
  ///
  /// MEASURED, one run (TODO-LOG 2026-10-24 14:47 local time): the guide over
  /// CALM! peaked at 1,174 MB from about 795 steady (+379), and at the kill
  /// 1,132 to 1,224 from 928 to 940 (+200 to +300). What it is made of is
  /// inferred, not measured (see the guide's notes): the Flutter content
  /// over the video platform view needs its own full-screen overlay surface
  /// at the 4K canvas (3840 x 2160 x 4 bytes = 33 MB per buffer, two or
  /// three buffers), a second such overlay once the corner preview's
  /// platform view is in the tree, the preview's own decode (+162 MB
  /// measured 2026-09-25), and the lineup's JSON (about 450 channels and
  /// the first 50-channel programme batch) as garbage until the next
  /// collection.
  static const int guideOpenNeedBytes = 384 << 20;

  /// What starting a film costs, for [prepareForTransient].
  ///
  /// MEASURED, one run (same entry): Hymns by Candlelight (4K SDR,
  /// loopback) peaked at 1,224 MB at the start from 952 to 963 steady
  /// (+272). An HDR film has not been measured; the figure is rounded up.
  static const int filmStartNeedBytes = 320 << 20;

  /// What the BOX must still have after a transient has been paid for.
  ///
  /// INFERRED: the kill line (about 150 MB) plus about 100 MB for what the
  /// system daemons grow by in the same seconds (videocodecd +73 MB and
  /// mediaplaybackd +86 MB over the 35 s of the HDR clip change). Below
  /// need plus this, [prepareForTransient] sheds before the transient.
  static const int transientBoxMarginBytes = 256 << 20;

  /// After a transient found the box short, no second decode starts for this
  /// long: the open's own spike is still settling (back to steady within
  /// seconds in the heartbeats), and what the shed gave back is still being
  /// handed over. Longer than the guide's one-second dwell plus the preview's
  /// 1.2 s debounce, so the first row the highlight rests on after a short
  /// open does not start a decode into the spike.
  static const Duration transientSettle = Duration(seconds: 5);

  /// How long [prepareForTransient] waits for the host's measurement. A slow
  /// answer must never hold a guide or a film: the callers do not await the
  /// preparation at all, and this bounds how late its shed can land.
  static const Duration transientTimeBox = Duration(milliseconds: 300);

  static const MethodChannel _channel = MethodChannel(channelName);

  final DateTime Function() _now;
  final StreamController<MemoryShed> _sheds =
      StreamController<MemoryShed>.broadcast(sync: true);

  MemoryLogWriter? _log;
  bool Function() _logEnabled = () => false;
  bool _nativeBridge = false;
  _MemoryPressureObserver? _observer;
  Timer? _heartbeat;

  int _shedCount = 0;
  DateTime? _lastShedAt;

  /// The last memory warning heard (repeats included); not heat or the
  /// reduced-resource preference.
  DateTime? _lastWarningAt;

  /// The last warning the native host bridged: a Flutter report this close
  /// is the same warning ([judgeFlutterReport]).
  DateTime? _lastNativeWarningAt;

  /// When [prepareForTransient] last found the box short; a second decode
  /// waits [transientSettle] after it.
  DateTime? _lastBoxShortAt;
  int? _savedMaxBytes;

  /// Runs for [constrainedPeriod] after the last warning; non-null while a
  /// warning's constrained time lasts.
  Timer? _restoreTimer;

  bool _reducedResources = false;

  /// Set once the host has told us of a change, so a launch read answered
  /// after it cannot put an older value back.
  bool _reducedResourcesChangeHeard = false;

  bool _thermalHot = false;

  /// As [_reducedResourcesChangeHeard], for the thermal state.
  bool _thermalChangeHeard = false;

  final ValueNotifier<bool> _constrained = ValueNotifier<bool>(false);

  /// Every shed, delivered synchronously so a listener acts before the next
  /// frame allocates anything. A listener that throws is reported to its
  /// zone like any stream listener, and the others still hear the shed.
  Stream<MemoryShed> get sheds => _sheds.stream;

  /// True while memory counts as short: the [constrainedPeriod] after a
  /// warning, and for as long as tvOS 27's reduced-resource preference is on
  /// ([reducedResources]). The image cache is held at
  /// [constrainedImageCacheBytes] all that time. A cache built during it
  /// should start small too, and optional video (the home screen's trailers)
  /// waits for it to end.
  ///
  /// Also true while the box is hot ([thermalHot]), when the same optional
  /// video waits; the image cache is left alone then (see the HEAT note at
  /// the top of this file).
  ///
  /// NOT the gate for a second live picture (the small picture, the guide's
  /// corner preview): that is [roomForSecondDecode], which measures, because
  /// this stays true for ten minutes after a warning whatever is free then.
  bool get isConstrained =>
      _restoreTimer != null || _reducedResources || _thermalHot;

  /// [isConstrained], for whoever has to act when it changes rather than read
  /// it when they next build something.
  ValueListenable<bool> get constrained => _constrained;

  /// tvOS 27's `systemPrefersReducedResourceUsage`, as the host last reported
  /// it. False when it has not been read, below tvOS 27 and off Apple TV.
  bool get reducedResources => _reducedResources;

  /// True while the host reports the thermal state as serious or critical.
  /// False when it has not been read and off Apple TV.
  bool get thermalHot => _thermalHot;

  int get shedCount => _shedCount;

  /// Hooks the warning sources up and starts the heartbeat. Idempotent.
  ///
  /// [log] writes one line to the app's log; [logEnabled] says whether that
  /// log is recording, so the heartbeat measures nothing when it is off.
  /// [nativeBridge] is true on Apple TV, where the Swift host answers on
  /// [channelName].
  void install({
    required MemoryLogWriter log,
    required bool Function() logEnabled,
    bool nativeBridge = false,
  }) {
    _log = log;
    _logEnabled = logEnabled;
    _nativeBridge = nativeBridge;
    if (_observer == null) {
      final observer = _MemoryPressureObserver(this);
      _observer = observer;
      WidgetsBinding.instance.addObserver(observer);
    }
    if (nativeBridge) {
      _channel.setMethodCallHandler(_onNativeCall);
      unawaited(_readReducedResources());
      unawaited(_readThermalState());
    }
    _heartbeat ??= Timer.periodic(heartbeatInterval, (_) {
      unawaited(writeHeartbeat());
    });
  }

  /// Undoes [install] and puts the image cache limit back. For tests.
  @visibleForTesting
  void debugUninstall() {
    final observer = _observer;
    if (observer != null) WidgetsBinding.instance.removeObserver(observer);
    _observer = null;
    if (_nativeBridge) _channel.setMethodCallHandler(null);
    _nativeBridge = false;
    _heartbeat?.cancel();
    _heartbeat = null;
    _reducedResources = false;
    _reducedResourcesChangeHeard = false;
    _thermalHot = false;
    _thermalChangeHeard = false;
    _lastWarningAt = null;
    _lastNativeWarningAt = null;
    _lastBoxShortAt = null;
    _restoreImageCache();
    _publishConstrained();
    _log = null;
    _logEnabled = () => false;
  }

  Future<Object?> _onNativeCall(MethodCall call) async {
    if (call.method == reducedResourcesChangedMethod) {
      final args = call.arguments is Map ? call.arguments as Map : const {};
      final value = args['reducedResources'];
      _reducedResourcesChangeHeard = true;
      applyReducedResources(value is bool ? value : null, at: 'change');
      return null;
    }
    if (call.method == thermalStateChangedMethod) {
      final args = call.arguments is Map ? call.arguments as Map : const {};
      final value = args['thermalState'];
      _thermalChangeHeard = true;
      applyThermalState(value is String ? value : null, at: 'change');
      return null;
    }
    if (call.method != warningMethod) return null;
    final args = call.arguments is Map ? call.arguments as Map : const {};
    _lastNativeWarningAt = _now();
    handlePressure(
      MemoryPressureSource.native,
      availableBytes: (args['availableBytes'] as num?)?.toInt(),
      footprintBytes: (args['footprintBytes'] as num?)?.toInt(),
      box: BoxMemory.fromMap(args),
    );
    return null;
  }

  /// A memory warning from [source]. Logs it, and unless it repeats one
  /// handled within [coalesceWindow], empties the image cache, holds its
  /// limit down and tells [sheds]. [box] is the whole Apple TV's memory when
  /// the host measured it with the warning.
  ///
  /// [cause] (a Flutter report judged on Apple TV, [judgeFlutterReport]) is
  /// written after the source.
  void handlePressure(
    MemoryPressureSource source, {
    int? availableBytes,
    int? footprintBytes,
    BoxMemory? box,
    String? cause,
  }) {
    final now = _now();
    final last = _lastShedAt;
    final repeat = last != null && now.difference(last) < coalesceWindow;
    _lastWarningAt = now;
    _write(
      'MEM pressure source=${source.name} '
      '${cause == null ? '' : 'cause=$cause '}'
      'availMB=${_mb(availableBytes)} footprintMB=${_mb(footprintBytes)} '
      '${BoxMemory.logFields(box)} '
      '${repeat ? 'repeat=1' : 'shed=${_shedCount + 1}'}',
      warning: true,
    );
    if (repeat) return;
    _holdImageCache();
    _restoreTimer?.cancel();
    _restoreTimer = Timer(constrainedPeriod, _warningPeriodOver);
    _publishConstrained();
    _shed(
      source,
      now,
      availableBytes: availableBytes,
      footprintBytes: footprintBytes,
      box: box,
    );
  }

  /// Flutter's `memoryPressure` report ([WidgetsBindingObserver
  /// .didHaveMemoryPressure]). Off Apple TV it is a warning, as it always
  /// was. On Apple TV it is measured first and judged
  /// ([judgeFlutterReport]); see FLUTTER'S REPORT at the top of this file.
  @visibleForTesting
  void onFlutterReport() {
    if (!_nativeBridge) {
      handlePressure(MemoryPressureSource.flutter);
      return;
    }
    final heardAt = _now();
    final appAtReport = _appState();
    unawaited(_judgeFlutterReportNow(heardAt, appAtReport));
  }

  /// The app's lifecycle state as Flutter last heard it: `resumed`,
  /// `inactive`, `hidden`, `paused`, `detached`, or `-` before the first.
  static String _appState() {
    try {
      return WidgetsBinding.instance.lifecycleState?.name ?? '-';
    } catch (_) {
      return '-';
    }
  }

  /// Resumed, or not yet reported (a launch). Inactive is not: it comes
  /// first on the way to the background (and with a system panel over the
  /// app), and on Apple TV the native host reports any real warning anyway.
  static bool _onScreen(String state) => state == 'resumed' || state == '-';

  Future<void> _judgeFlutterReportNow(
    DateTime heardAt,
    String appAtReport,
  ) async {
    final reading = await _measureWithin(transientTimeBox);
    final appNow = _appState();
    final native = _lastNativeWarningAt;
    final verdict = judgeFlutterReport(
      sinceNativeWarning:
          native == null ? null : heardAt.difference(native).abs(),
      appOnScreen: _onScreen(appAtReport) && _onScreen(appNow),
      availableBytes: reading?.availableBytes,
      boxAvailableBytes: reading?.boxAvailableBytes,
      boxWarningLineBytes: BoxMemoryBudget.current.boxWarningLineBytes,
    );
    final app = appAtReport == appNow ? appAtReport : '$appAtReport>$appNow';
    switch (verdict) {
      case FlutterReportVerdict.short:
      case FlutterReportVerdict.unmeasured:
        handlePressure(
          MemoryPressureSource.flutter,
          availableBytes: reading?.availableBytes,
          footprintBytes: reading?.footprintBytes,
          box: reading?.box,
          cause: '${verdict.name} app=$app',
        );
      case FlutterReportVerdict.nativeEcho:
      case FlutterReportVerdict.background:
      case FlutterReportVerdict.roomy:
        // Not a warning: no constrained period, no shed, no hold on a second
        // picture. Flutter's own handler has already trimmed the image
        // cache's unused pictures (PaintingBinding.handleMemoryPressure).
        _write(
          'MEM pressure source=flutter cause=${verdict.name} app=$app '
          'availMB=${_mb(reading?.availableBytes)} '
          'footprintMB=${_mb(reading?.footprintBytes)} '
          '${BoxMemory.logFields(reading?.box)} counted=0',
          warning: false,
        );
    }
  }

  /// The rule for a Flutter memory report on Apple TV, pure so a test can
  /// pin it. In order:
  /// - a native warning within [coalesceWindow] (either side): the same
  ///   warning, which the native one already handles ([nativeEcho]);
  /// - measured short: the process under [unconfirmedWarningAvailableBytes]
  ///   or the box under [boxWarningLineBytes] is a warning whatever the
  ///   cause ([short]);
  /// - the app was not on screen (Flutter sends the report on every entry
  ///   to the background): not a warning ([background]);
  /// - nothing measured with the app on screen: a warning, as before
  ///   ([unmeasured]);
  /// - otherwise measured with room: not a warning ([roomy]).
  static FlutterReportVerdict judgeFlutterReport({
    required Duration? sinceNativeWarning,
    required bool appOnScreen,
    required int? availableBytes,
    required int? boxAvailableBytes,
    required int boxWarningLineBytes,
    int availableWarningBytes = unconfirmedWarningAvailableBytes,
  }) {
    if (sinceNativeWarning != null && sinceNativeWarning < coalesceWindow) {
      return FlutterReportVerdict.nativeEcho;
    }
    if ((availableBytes != null && availableBytes < availableWarningBytes) ||
        (boxAvailableBytes != null &&
            boxAvailableBytes < boxWarningLineBytes)) {
      return FlutterReportVerdict.short;
    }
    if (!appOnScreen) return FlutterReportVerdict.background;
    if (availableBytes == null && boxAvailableBytes == null) {
      return FlutterReportVerdict.unmeasured;
    }
    return FlutterReportVerdict.roomy;
  }

  /// tvOS 27's reduced-resource preference, read at launch ([at] `launch`) or
  /// pushed on a change ([at] `change`). Null (below tvOS 27, or the host did
  /// not answer) counts as off. Turning on is answered as a warning is: the
  /// image cache empties and is held at [constrainedImageCacheBytes], and one
  /// shed goes out (unless a warning shed inside [coalesceWindow]), but it
  /// stays constrained until the flag turns off, with no timer. Turning off
  /// puts the cache limit back unless a warning's ten minutes are still
  /// running. Every value is logged, since when tvOS sets it on an Apple TV is
  /// not documented.
  void applyReducedResources(bool? value, {required String at}) {
    final on = value == true;
    final changed = on != _reducedResources;
    _write(
      'MEM reducedResources=${value == null ? 'n/a' : (on ? 1 : 0)} at=$at '
      'constrained=${(on || _restoreTimer != null) ? 1 : 0}',
      warning: false,
    );
    if (!changed) return;
    _reducedResources = on;
    if (on) {
      _holdImageCache();
      _publishConstrained();
      final now = _now();
      final last = _lastShedAt;
      if (last == null || now.difference(last) >= coalesceWindow) {
        _shed(MemoryPressureSource.reducedResources, now);
      }
      return;
    }
    if (_restoreTimer == null) _restoreImageCache();
    _publishConstrained();
  }

  /// The box's thermal state, read at launch ([at] `launch`) or pushed on a
  /// change ([at] `change`): "nominal", "fair", "serious" or "critical". Null
  /// or anything else counts as not hot. Serious and critical make this app
  /// constrained until the state drops back ([thermalHot]); turning hot sends
  /// one shed (unless another shed went out inside [coalesceWindow]), which
  /// closes the guide's corner preview. The image cache is not touched.
  void applyThermalState(String? state, {required String at}) {
    final hot = state == 'serious' || state == 'critical';
    final changed = hot != _thermalHot;
    _write(
      'MEM thermal=${state ?? 'n/a'} at=$at hot=${hot ? 1 : 0}',
      warning: hot && changed,
    );
    if (!changed) return;
    _thermalHot = hot;
    _publishConstrained();
    if (!hot) return;
    final now = _now();
    final last = _lastShedAt;
    if (last == null || now.difference(last) >= coalesceWindow) {
      _shed(MemoryPressureSource.thermal, now);
    }
  }

  Future<void> _readThermalState() async {
    String? value;
    try {
      value = await _channel.invokeMethod<String>(thermalStateMethod);
    } catch (_) {
      // Not answered (an older host, or no host at all): treated as not hot.
      value = null;
    }
    if (!_nativeBridge || _thermalChangeHeard) return;
    applyThermalState(value, at: 'launch');
  }

  Future<void> _readReducedResources() async {
    bool? value;
    try {
      value = await _channel.invokeMethod<bool>(reducedResourcesMethod);
    } catch (_) {
      // Not answered (an older host, or no host at all): treated as off.
      value = null;
    }
    if (!_nativeBridge || _reducedResourcesChangeHeard) return;
    applyReducedResources(value, at: 'launch');
  }

  void _shed(
    MemoryPressureSource source,
    DateTime now, {
    int? availableBytes,
    int? footprintBytes,
    BoxMemory? box,
  }) {
    _lastShedAt = now;
    _shedCount++;
    final shed = MemoryShed(
      sequence: _shedCount,
      source: source,
      at: now,
      availableBytes: availableBytes,
      footprintBytes: footprintBytes,
      box: box,
    );
    _sheds.add(shed);
  }

  /// Empties the image cache, held images included, and holds its byte limit
  /// at [constrainedImageCacheBytes] (never raising a lower one). The limit
  /// it had before is kept once, so a second hold cannot save the lowered one.
  /// The box's model or RAM became known ([BoxMemoryBudget.setBox]). When
  /// the budget changes, the image cache is held to the box's cap (the
  /// limit a warning saved is capped too, so its restore cannot undo it) and
  /// one `MEM budget` line says what this box gets.
  static void noteBox({String? modelId, int? totalBytes}) {
    if (!BoxMemoryBudget.setBox(
      modelId: modelId,
      reportedTotalBytes: totalBytes,
    )) {
      return;
    }
    final budget = BoxMemoryBudget.current;
    final self = instance;
    try {
      final cache = PaintingBinding.instance.imageCache;
      final capped = budget.imageCacheBytes(cache.maximumSizeBytes);
      if (capped != cache.maximumSizeBytes) cache.maximumSizeBytes = capped;
      final saved = self._savedMaxBytes;
      if (saved != null) self._savedMaxBytes = budget.imageCacheBytes(saved);
    } catch (_) {
      // No binding yet (a test, or before runApp): the cache is sized later.
    }
    self._write('MEM budget ${budget.describe()}', warning: false);
  }

  void _holdImageCache() {
    final cache = PaintingBinding.instance.imageCache;
    _savedMaxBytes ??= cache.maximumSizeBytes;
    cache.maximumSizeBytes = math.min(
      _savedMaxBytes!,
      constrainedImageCacheBytes,
    );
    cache.clear();
    cache.clearLiveImages();
  }

  void _warningPeriodOver() {
    _restoreTimer = null;
    if (_reducedResources) {
      _write(
        'MEM warning period over, limit held while reducedResources=1',
        warning: false,
      );
    } else {
      _restoreImageCache();
      _write(
        'MEM image cache limit restored '
        'maxMB=${_mb(PaintingBinding.instance.imageCache.maximumSizeBytes)}',
        warning: false,
      );
    }
    _publishConstrained();
  }

  void _publishConstrained() {
    _constrained.value = isConstrained;
  }

  void _restoreImageCache() {
    _restoreTimer?.cancel();
    _restoreTimer = null;
    final saved = _savedMaxBytes;
    _savedMaxBytes = null;
    if (saved == null) return;
    PaintingBinding.instance.imageCache.maximumSizeBytes = saved;
  }

  // -------------------------------------------------------------------
  // Room for a second decode
  // -------------------------------------------------------------------

  /// `os_proc_available_memory()` now, from the host; null off Apple TV or
  /// when the host does not answer. A host older than [availableMethod] is
  /// asked for the [snapshotMethod] instead.
  Future<int?> availableBytesNow() async =>
      (await measure())?.availableBytes;

  /// The process's figures and the box's now, from the host; null off Apple
  /// TV or when the host does not answer. A host older than [availableMethod]
  /// is asked for the [snapshotMethod] instead; a host older than the box
  /// keys answers with [MemoryReading.box] null.
  Future<MemoryReading?> measure() async {
    if (!_nativeBridge) return null;
    try {
      final map = await _channel.invokeMapMethod<String, Object?>(
        availableMethod,
      );
      return MemoryReading.fromMap(map);
    } on MissingPluginException {
      // Fall through to the older call.
    } on PlatformException {
      // Fall through to the older call.
    }
    try {
      final snap = await _channel.invokeMapMethod<String, Object?>(
        snapshotMethod,
      );
      return MemoryReading.fromMap(snap);
    } catch (_) {
      return null;
    }
  }

  /// [measure] within [timeBox]; null when the host did not answer in time
  /// (the late answer is dropped).
  Future<MemoryReading?> _measureWithin(Duration timeBox) async {
    try {
      return await measure().timeout(timeBox);
    } on TimeoutException {
      return null;
    } catch (_) {
      return null;
    }
  }

  /// The rule behind [roomForSecondDecode], pure so a test can pin it.
  ///
  /// In order: heat, then tvOS asking apps to use less, then a warning: less
  /// than [warningHold] ago refuses whatever was measured, and until
  /// [warningSettle] it refuses unless the process AND the box (when
  /// measured) have [warningExtraBytes] more than the usual need and margins
  /// (2026-11-13: one warning used to hold every second picture for a whole
  /// minute however much was free). Then the BOX
  /// (2026-10-24): a transient that found it short less than [boxSettle] ago
  /// ([sinceBoxShort]), or [boxAvailableBytes] measured below [needBytes]
  /// plus [boxMarginBytes], refuses as [DecodeRoomVerdict.boxShort]; a box
  /// nobody measured (null) decides nothing. With no process measurement the
  /// older rule decides ([legacyConstrained], i.e. [isConstrained]).
  /// Otherwise there is room when [availableBytes] covers [needBytes] with
  /// [marginBytes] to spare.
  static DecodeRoomVerdict judgeRoom({
    required int? availableBytes,
    required int needBytes,
    required int marginBytes,
    required bool thermalHot,
    required bool reducedResources,
    required Duration? sinceLastWarning,
    required bool legacyConstrained,
    Duration settle = warningSettle,
    Duration hold = warningHold,
    int warningExtraBytes = warningSettleExtraBytes,
    int? boxAvailableBytes,
    int boxMarginBytes = secondDecodeBoxMarginBytes,
    Duration? sinceBoxShort,
    Duration boxSettle = transientSettle,
    bool boxAllowsSecondPicture = true,
  }) {
    if (thermalHot) return DecodeRoomVerdict.hot;
    // A box with no room for two decodes at all (BoxMemoryBudget: the 2 GB
    // Apple TV HD) is short whatever it measures.
    if (!boxAllowsSecondPicture) return DecodeRoomVerdict.boxShort;
    if (reducedResources) return DecodeRoomVerdict.reducedResources;
    if (sinceLastWarning != null && sinceLastWarning < settle) {
      if (sinceLastWarning < hold) return DecodeRoomVerdict.justWarned;
      if (availableBytes == null ||
          availableBytes < needBytes + marginBytes + warningExtraBytes) {
        return DecodeRoomVerdict.justWarned;
      }
      if (boxAvailableBytes != null &&
          boxAvailableBytes < needBytes + boxMarginBytes + warningExtraBytes) {
        return DecodeRoomVerdict.justWarned;
      }
    }
    if (sinceBoxShort != null && sinceBoxShort < boxSettle) {
      return DecodeRoomVerdict.boxShort;
    }
    if (boxAvailableBytes != null &&
        boxAvailableBytes < needBytes + boxMarginBytes) {
      return DecodeRoomVerdict.boxShort;
    }
    if (availableBytes == null) {
      return legacyConstrained
          ? DecodeRoomVerdict.constrainedUnmeasured
          : DecodeRoomVerdict.roomUnmeasured;
    }
    return availableBytes >= needBytes + marginBytes
        ? DecodeRoomVerdict.room
        : DecodeRoomVerdict.short;
  }

  /// Whether a second decode ([who]: `small` for the small picture,
  /// `preview` for the guide's corner preview) may start now.
  ///
  /// Measures the available memory, the process's and the box's. When
  /// either alone is short, the app gives back what it can first: the image
  /// cache's unused pictures (never the ones on screen), then whatever [shed]
  /// does (the small picture closes the guide's preview and asks every
  /// engine to shed), waits [shedSettle] and measures again. Writes one
  /// `MEM room` line with every figure.
  ///
  /// [makeRoom] (the owner 2026-11-15, "Make room automatically";
  /// `BigPictureRoom.stepDownForRoom`): when, after the trim, the BOX alone
  /// is still short of the need plus [boxMarginBytes], it is asked to make
  /// room (the big picture steps down to a lighter stream and settles) with
  /// the reading that found it short; when it did, the room is measured and
  /// judged once more, and only that decides.
  Future<DecodeRoom> roomForSecondDecode({
    required String who,
    int needBytes = secondDecodeNeedBytes,
    int marginBytes = secondDecodeMarginBytes,
    int? boxMarginBytes,
    Future<void> Function()? shed,
    Future<bool> Function(MemoryReading? short)? makeRoom,
  }) async {
    final budget = BoxMemoryBudget.current;
    final boxMargin = boxMarginBytes ?? budget.secondDecodeBoxMarginBytes;
    DecodeRoomVerdict judge(MemoryReading? reading) => judgeRoom(
          availableBytes: reading?.availableBytes,
          needBytes: needBytes,
          marginBytes: marginBytes,
          thermalHot: _thermalHot,
          reducedResources: _reducedResources,
          sinceLastWarning: _lastWarningAt == null
              ? null
              : _now().difference(_lastWarningAt!),
          legacyConstrained: isConstrained,
          boxAvailableBytes: reading?.boxAvailableBytes,
          boxMarginBytes: boxMargin,
          boxAllowsSecondPicture: budget.secondPictureAllowed,
          sinceBoxShort: _lastBoxShortAt == null
              ? null
              : _now().difference(_lastBoxShortAt!),
        );

    final before = await measure();
    var verdict = judge(before);
    MemoryReading? after;
    var didShed = false;
    // Inside the settle after a transient found the box short, the refusal
    // stands whatever is measured, and that transient has already shed:
    // nothing to gain by shedding again.
    final holding = _lastBoxShortAt != null &&
        _now().difference(_lastBoxShortAt!) < transientSettle;
    if (!holding &&
        budget.secondPictureAllowed &&
        (verdict == DecodeRoomVerdict.short ||
            verdict == DecodeRoomVerdict.boxShort)) {
      didShed = true;
      // Only pictures nothing on screen is showing: emptying the live ones
      // would make the screen behind the pictures decode them all again.
      try {
        PaintingBinding.instance.imageCache.clear();
      } catch (_) {}
      if (shed != null) {
        try {
          await shed();
        } catch (_) {}
      }
      await Future<void>.delayed(shedSettle);
      after = await measure();
      verdict = judge(after);
    }
    MemoryReading? afterStep;
    var stepped = false;
    final latest = after ?? before;
    final latestBox = latest?.boxAvailableBytes;
    if (makeRoom != null &&
        !holding &&
        verdict == DecodeRoomVerdict.boxShort &&
        latestBox != null &&
        latestBox < needBytes + boxMargin) {
      try {
        stepped = await makeRoom(latest);
      } catch (_) {
        stepped = false;
      }
      if (stepped) {
        afterStep = await measure();
        verdict = judge(afterStep);
      }
    }
    final room = DecodeRoom(
      verdict: verdict,
      needBytes: needBytes,
      marginBytes: marginBytes,
      availableBytes: before?.availableBytes,
      availableAfterShedBytes: after?.availableBytes,
      shed: didShed,
      boxAvailableBytes: before?.boxAvailableBytes,
      boxAvailableAfterShedBytes: after?.boxAvailableBytes,
      boxMarginBytes: boxMargin,
      stepped: stepped,
      availableAfterStepBytes: afterStep?.availableBytes,
      boxAvailableAfterStepBytes: afterStep?.boxAvailableBytes,
    );
    final since = _lastWarningAt == null
        ? '-'
        : '${_now().difference(_lastWarningAt!).inSeconds}s';
    _write(
      'MEM room who=$who verdict=${verdict.name} '
      'availMB=${_mb(before?.availableBytes)} '
      '${didShed ? 'afterShedMB=${_mb(after?.availableBytes)} ' : ''}'
      'needMB=${_mb(needBytes)} marginMB=${_mb(marginBytes)} '
      'sinceWarning=$since constrained=${isConstrained ? 1 : 0} '
      'hot=${_thermalHot ? 1 : 0} reduced=${_reducedResources ? 1 : 0} '
      '${BoxMemory.logFields(before?.box)} '
      '${didShed ? 'afterShedBoxMB=${_mb(after?.boxAvailableBytes)} ' : ''}'
      'boxMarginMB=${_mb(boxMargin)}'
      '${stepped ? ' stepped=1 afterStepMB=${_mb(afterStep?.availableBytes)} '
          'afterStepBoxMB=${_mb(afterStep?.boxAvailableBytes)}' : ''}'
      '${budget.secondPictureAllowed ? '' : ' secondPicture=no'}',
      warning: false,
    );
    return room;
  }

  // -------------------------------------------------------------------
  // Before a transient: the guide opening, a film starting
  // -------------------------------------------------------------------

  /// The rule behind [prepareForTransient], pure so a test can pin it. The
  /// box first: measured below [needBytes] plus [boxMarginBytes] is
  /// [TransientVerdict.boxShort]; then the process below [needBytes] plus
  /// [processMarginBytes] is [TransientVerdict.processShort]. Nothing
  /// measured is [TransientVerdict.roomUnmeasured].
  static TransientVerdict judgeTransient({
    required int? availableBytes,
    required int? boxAvailableBytes,
    required int needBytes,
    int processMarginBytes = secondDecodeMarginBytes,
    int boxMarginBytes = transientBoxMarginBytes,
  }) {
    if (boxAvailableBytes != null &&
        boxAvailableBytes < needBytes + boxMarginBytes) {
      return TransientVerdict.boxShort;
    }
    if (availableBytes != null && availableBytes < needBytes + processMarginBytes) {
      return TransientVerdict.processShort;
    }
    if (availableBytes == null && boxAvailableBytes == null) {
      return TransientVerdict.roomUnmeasured;
    }
    return TransientVerdict.room;
  }

  /// Makes room before a transient that is about to allocate [needBytes]
  /// ([who]: `guide` for the guide opening, `film` for a film starting).
  ///
  /// ALWAYS trims the image cache's unused pictures ([ImageCache.clear], not
  /// [ImageCache.clearLiveImages], so nothing on screen decodes again). Then
  /// measures, within [timeBox], and when the box has less than [needBytes]
  /// plus [boxMarginBytes] (or the process less than [needBytes] plus
  /// [processMarginBytes]) it also sheds: [release] (the caller's own second
  /// decode, the guide's corner preview), every engine ([shedEngines]), and
  /// one [sheds] broadcast ([MemoryPressureSource.transient]) so the usual
  /// listeners give back: the live host closes its corner preview, the
  /// guide's view model trims its listings to the rows on screen, the
  /// trickplay sheets and the recommendation caches empty. The small picture
  /// of "Two pictures" closes on that broadcast too, which is accepted ONLY
  /// because the broadcast goes out when the box or the process is short:
  /// the second decode is then the next thing the kernel would take anyway,
  /// and it goes with its own line on screen. Nothing here stops the
  /// programme being watched: the engines shed without stopping, and no
  /// listener touches the big picture.
  ///
  /// A box found short also holds every second decode for [transientSettle]
  /// ([judgeRoom]), so the corner preview does not start into the spike.
  ///
  /// Callers do not await this (the guide and the film open at once); the
  /// cache trim is synchronous and so lands before their first build, the
  /// shed within one host round trip, bounded by [timeBox]. Writes one
  /// `MEM prepare` line with every figure.
  Future<TransientPrep> prepareForTransient({
    required String who,
    required int needBytes,
    int? boxMarginBytes,
    int processMarginBytes = secondDecodeMarginBytes,
    Future<void> Function()? release,
    Duration timeBox = transientTimeBox,
  }) async {
    final boxMargin =
        boxMarginBytes ?? BoxMemoryBudget.current.transientBoxMarginBytes;
    final stopwatch = Stopwatch()..start();
    try {
      PaintingBinding.instance.imageCache.clear();
    } catch (_) {}
    final before = await _measureWithin(timeBox);
    final timedOut = _nativeBridge && before == null;
    final verdict = judgeTransient(
      availableBytes: before?.availableBytes,
      boxAvailableBytes: before?.boxAvailableBytes,
      needBytes: needBytes,
      processMarginBytes: processMarginBytes,
      boxMarginBytes: boxMargin,
    );
    final short = verdict == TransientVerdict.boxShort ||
        verdict == TransientVerdict.processShort;
    MemoryReading? after;
    if (short) {
      final now = _now();
      if (verdict == TransientVerdict.boxShort) _lastBoxShortAt = now;
      if (release != null) {
        try {
          await release();
        } catch (_) {}
      }
      // Not awaited: the engines answer on their own time, and the caller's
      // transient is already under way.
      unawaited(shedEngines(reason: 'transient:$who'));
      _shed(
        MemoryPressureSource.transient,
        now,
        availableBytes: before?.availableBytes,
        footprintBytes: before?.footprintBytes,
        box: before?.box,
      );
      await Future<void>.delayed(shedSettle);
      after = await _measureWithin(timeBox);
    }
    stopwatch.stop();
    final prep = TransientPrep(
      who: who,
      needBytes: needBytes,
      verdict: verdict,
      shed: short,
      elapsed: stopwatch.elapsed,
      before: before,
      after: after,
      timedOut: timedOut,
    );
    _write(
      'MEM prepare who=$who verdict=${verdict.name} '
      'availMB=${_mb(before?.availableBytes)} '
      'footprintMB=${_mb(before?.footprintBytes)} '
      '${BoxMemory.logFields(before?.box)} '
      'needMB=${_mb(needBytes)} boxMarginMB=${_mb(boxMargin)} '
      'marginMB=${_mb(processMarginBytes)} shed=${short ? 1 : 0} '
      '${short ? 'afterAvailMB=${_mb(after?.availableBytes)} '
          'afterBoxMB=${_mb(after?.boxAvailableBytes)} ' : ''}'
      '${timedOut ? 'timedOut=1 ' : ''}'
      'ms=${stopwatch.elapsedMilliseconds}',
      warning: short,
    );
    return prep;
  }

  /// Asks every engine in the process to give back what it can without
  /// stopping ([shedEnginesMethod]). No-op off Apple TV.
  Future<void> shedEngines({required String reason}) async {
    if (!_nativeBridge) return;
    try {
      await _channel.invokeMethod<Object?>(
        shedEnginesMethod,
        <String, Object?>{'reason': reason},
      );
    } catch (_) {
      // An older host: nothing to shed through this path.
    }
  }

  /// Writes the heartbeat line now, if the app's log is recording.
  @visibleForTesting
  Future<void> writeHeartbeat() async {
    if (_log == null || !_logEnabled()) return;
    final cache = PaintingBinding.instance.imageCache;
    final parts = <String>[
      'imgMB=${_mb(cache.currentSizeBytes)}',
      'imgCount=${cache.currentSize}',
      'imgLive=${cache.liveImageCount}',
      'imgPending=${cache.pendingImageCount}',
      'imgMaxMB=${_mb(cache.maximumSizeBytes)}',
      'constrained=${isConstrained ? 1 : 0}',
      'sheds=$_shedCount',
      'reduced=${_reducedResources ? 1 : 0}',
      'hot=${_thermalHot ? 1 : 0}',
      for (final entry in _readCounts().entries) '${entry.key}=${entry.value}',
    ];
    if (_nativeBridge) {
      try {
        final snap = await _channel.invokeMapMethod<String, Object?>(
          snapshotMethod,
        );
        if (snap != null) {
          parts
            ..add('availMB=${_mb((snap['availableBytes'] as num?)?.toInt())}')
            ..add('footprintMB=${_mb((snap['footprintBytes'] as num?)?.toInt())}')
            ..add('freeDiskMB=${_mb((snap['freeDiskBytes'] as num?)?.toInt())}');
          // What the footprint is made of (2026-09-27): the kernel's own
          // `task_vm_info` ledgers tagged graphics and media (which
          // allocations the system tags which way is Apple's; GPU and video
          // memory is the expectation, not verified), and the process's
          // peak footprint. Only a host that reads them sends them.
          for (final entry in const {
            'graphicsBytes': 'gfxMB',
            'mediaBytes': 'mediaMB',
            'peakFootprintBytes': 'peakMB',
          }.entries) {
            final value = (snap[entry.key] as num?)?.toInt();
            if (value != null) parts.add('${entry.value}=${_mb(value)}');
          }
          // The box (2026-10-24): only a host that measures it sends it,
          // and then every part, so the log shows which one grew.
          final box = BoxMemory.fromMap(snap);
          if (box != null) {
            parts
              ..add(BoxMemory.logFields(box))
              ..add('boxTotalMB=${_mb(box.totalBytes)}');
          }
        }
      } catch (_) {
        parts.add('native=unavailable');
      }
    }
    _write('MEM heartbeat ${parts.join(' ')}', warning: false);
  }

  void _write(String line, {required bool warning}) {
    final log = _log;
    if (log == null) return;
    try {
      log(line, warning: warning);
    } catch (_) {
      // A log line must never become a failure of its own.
    }
  }

  static String _mb(int? bytes) =>
      bytes == null || bytes < 0 ? '-' : '${bytes >> 20}';

  // -------------------------------------------------------------------
  // Counts for the heartbeat
  // -------------------------------------------------------------------

  static final List<_WatchedCount> _counts = <_WatchedCount>[];

  /// Past this many entries a new one first drops those whose owner is gone.
  static const int _countsPruneAt = 16;

  @visibleForTesting
  static int get debugCountsLength => _counts.length;

  /// Adds a count to the heartbeat under [name], read from [owner] by [read].
  ///
  /// The owner is held weakly, so registering never keeps it alive: once it
  /// is collected its count stops being read. Pass a static function or a
  /// top-level one as [read]; a closure made inside the owner can capture it
  /// and keep it alive after all. Several owners under one name are summed
  /// (two guides open at once report one total).
  static void watchCount<T extends Object>(
    String name,
    T owner,
    int Function(T owner) read,
  ) {
    // The heartbeat prunes owners that are gone, but it only runs while its
    // log is on. Without this the list gained an entry per screen for the
    // life of the app.
    if (_counts.length >= _countsPruneAt) {
      _counts.removeWhere((watched) {
        try {
          return watched.read() == null;
        } catch (_) {
          return false;
        }
      });
    }
    final ref = WeakReference<T>(owner);
    _counts.add(
      _WatchedCount(name, () {
        final target = ref.target;
        return target == null ? null : read(target);
      }),
    );
  }

  static Map<String, int> _readCounts() {
    final totals = <String, int>{};
    _counts.removeWhere((watched) {
      int? value;
      try {
        value = watched.read();
      } catch (_) {
        return false;
      }
      if (value == null) return true;
      totals[watched.name] = (totals[watched.name] ?? 0) + value;
      return false;
    });
    return totals;
  }

  @visibleForTesting
  static void debugClearCounts() => _counts.clear();
}

class _WatchedCount {
  _WatchedCount(this.name, this.read);
  final String name;
  final int? Function() read;
}

class _MemoryPressureObserver with WidgetsBindingObserver {
  _MemoryPressureObserver(this._owner);
  final MemoryPressure _owner;

  @override
  void didHaveMemoryPressure() {
    _owner.onFlutterReport();
  }
}
