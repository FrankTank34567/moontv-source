import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../playback/transport_scan.dart';
import '../../../../util/mtv_probe.dart';
import '../../../../util/playback_time_label.dart';
import '../../../../util/system_motion.dart';
import 'live_overlay_constants.dart';
import 'over_video_ground.dart';

/// What the tracking timer is currently saying. Immutable so a rebuild can
/// compare it, and plain strings so the widget formats nothing itself.
@immutable
class SeekReadoutState {
  const SeekReadoutState({
    this.visible = false,
    this.position = '',
    this.tag,
    this.trailing,
    this.scanning = false,
  });

  /// Whether the readout is on screen at all.
  final bool visible;

  /// Where the press or the scan has landed, already worded: an elapsed
  /// figure for a recording, a time of day for a broadcast. Formatted by the
  /// caller because the two are not the same question. "Where am I" in a film
  /// is how far in; in a channel it is what time it is.
  final String position;

  /// How far this burst of presses has moved (`+30s`, `-1:10`), or the scan
  /// speed with its direction (`◀◀ 32x`). Null when there is nothing to say
  /// beyond the position itself.
  final String? tag;

  /// The small figure the position is measured against: the total length of
  /// a recording, or how far behind live a channel is.
  final String? trailing;

  /// True while a rewind or fast forward is driving it, where the position
  /// is republished several times a second and the linger never runs out.
  final bool scanning;

  @override
  String toString() =>
      'SeekReadoutState(visible=$visible at=$position '
      'tag=$tag trailing=$trailing scanning=$scanning)';
}

typedef SeekReadoutTimerFactory = Timer Function(Duration, void Function());

Timer _realTimer(Duration duration, void Function() callback) =>
    Timer(duration, callback);

/// The whole of what Left and Right are allowed to draw over clean video.
///
/// The owner's report, 2026-09-13: "skipping forward and backward with the
/// drawer gone with left and right brings up the drawer, and then left and
/// right moves around the drawer controls. if something is necessary here its
/// only the tracking timer." The press seeked AND showed the control row, and
/// the row then owned every arrow after it, so a second skip meant waiting
/// five seconds for the row to leave. This is the replacement: a position,
/// how far the press moved it, and nothing that can take a key.
///
/// Pure Dart apart from [ChangeNotifier], with the linger timer injectable,
/// so the timing rules are unit-testable without a device.
class SeekReadoutController extends ChangeNotifier {
  SeekReadoutController({
    SeekReadoutTimerFactory timerFactory = _realTimer,
    Duration linger = LiveOverlayConstants.seekReadoutLinger,
  })  : _timerFactory = timerFactory,
        _linger = linger;

  final SeekReadoutTimerFactory _timerFactory;
  final Duration _linger;

  SeekReadoutState _state = const SeekReadoutState();
  SeekReadoutState get state => _state;

  bool get isVisible => _state.visible;
  bool get isScanning => _state.visible && _state.scanning;

  Timer? _timer;
  bool _disposed = false;

  /// How far the current burst of presses has moved the playhead. Presses
  /// accumulate while the readout is up, so three taps of Forward read
  /// `+1:30` rather than three separate `+30s` that say nothing about where
  /// the viewer has got to overall.
  Duration _burst = Duration.zero;

  /// One press of Left or Right over clean video. [position] is where the
  /// seek is going, already clamped by the caller, because that is the figure
  /// the viewer is being shown and it must match what the player is asked
  /// for.
  void showSkip({
    required String position,
    required Duration delta,
    String? trailing,
  }) {
    _burst = (_state.visible && !_state.scanning) ? _burst + delta : delta;
    _publish(
      SeekReadoutState(
        visible: true,
        position: position,
        tag: _burst == Duration.zero ? null : formatSignedSeek(_burst),
        trailing: trailing,
      ),
    );
  }

  /// A rewind or fast forward is running over clean video. Called on every
  /// publication of the scanner's position, so the figure tracks the scan.
  void showScan({
    required String position,
    required ScanDirection direction,
    required double speed,
    String? trailing,
  }) {
    _burst = Duration.zero;
    _publish(
      SeekReadoutState(
        visible: true,
        position: position,
        tag: formatScanSpeed(direction, speed),
        trailing: trailing,
        scanning: true,
      ),
    );
  }

  /// Follow a move that is already under way, keeping whatever tag is on
  /// screen: the eased run a Back 10 s makes on its way to its target moves
  /// the figure with the picture, so the two never disagree. Does nothing
  /// when the readout is not up, because a glide the viewer started from the
  /// control row is already drawn on the timeline.
  void track({required String position, String? trailing}) {
    if (!_state.visible) return;
    _publish(
      SeekReadoutState(
        visible: true,
        position: position,
        tag: _state.tag,
        trailing: trailing ?? _state.trailing,
        scanning: _state.scanning,
      ),
    );
  }

  /// The scan stopped. The figure it stopped on stays for the linger with no
  /// speed beside it any more, which is the answer to "where did I land".
  void landed({required String position, String? trailing}) {
    if (!_state.visible) return;
    _burst = Duration.zero;
    _publish(
      SeekReadoutState(visible: true, position: position, trailing: trailing),
    );
  }

  /// Take it down now: the control row has come up and carries the same
  /// position in a fuller form, or playback has ended.
  void hide() {
    _cancel();
    _burst = Duration.zero;
    if (!_state.visible) return;
    _state = const SeekReadoutState();
    if (!_disposed) notifyListeners();
  }

  void _publish(SeekReadoutState next) {
    if (_disposed) return;
    _state = next;
    _cancel();
    _timer = _timerFactory(_linger, () {
      _timer = null;
      if (_disposed) return;
      _burst = Duration.zero;
      _state = const SeekReadoutState();
      notifyListeners();
    });
    notifyListeners();
  }

  void _cancel() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _cancel();
    super.dispose();
  }
}

/// `+30s`, `-10s`, `+1:30`: seconds while it fits in one figure, minutes and
/// seconds once it does not.
String formatSignedSeek(Duration delta) {
  final sign = delta.isNegative ? '-' : '+';
  final abs = delta.abs();
  if (abs.inSeconds < 60) return '$sign${abs.inSeconds}s';
  return '$sign${formatPlaybackDuration(abs)}';
}

/// `◀◀ 32x` / `▶▶ 8x`. Arrows rather than words: they are read at a glance
/// from across a room, and they are the same marks on the two controls in the
/// status bar that do the same thing.
String formatScanSpeed(ScanDirection direction, double speed) {
  // The LEVEL, never the raw speed. the owner, 2026-09-14, on seeing this readout
  // during a grab: *"now the scrubbing has wierd numbers"*, and the screenshot
  // showed `>> 10.079368399158986x`.
  //
  // Since the grab replaced the ladder, ScanState.speed is continuous: it moves
  // five times a second and is almost never a whole number. This was the THIRD
  // place formatting it, after the two hosts' own _transportStatus. Those were
  // changed to use the rung and this one was missed, which is why the number
  // reached a television.
  //
  // ScanState.rung floors the continuous speed to the highest level it has
  // passed, so it holds still long enough to read at ten feet and matches the
  // cue that just sounded.
  final rate = TransportScanner.rungFor(speed).toInt().toString();
  // The rendered string, for the verification harness. It can already prove the
  // FIELD these formatters read is a rung, but it reported honestly that "the
  // RENDERED label was not checked: nothing logs it", and asked for exactly
  // this. Worth closing: the bug the owner saw on a television, ">> 10.079368399158986x",
  // was a formatter that read the right field and printed the wrong thing, so a
  // check on the field alone would not have caught it.
  if (mtvProbes) {
    debugPrint('MTV-READOUT scan text="${_withArrows(direction, rate)}" '
        'speed=${speed.toStringAsFixed(2)} rung=$rate');
  }
  return _withArrows(direction, rate);
}

/// Split out so the probe above and the return value cannot drift apart: a
/// probe that reports a string the viewer never sees would be worse than none.
String _withArrows(ScanDirection direction, String rate) => switch (direction) {
      ScanDirection.rewind => '◀◀ ${rate}x',
      ScanDirection.forward => '▶▶ ${rate}x',
      ScanDirection.none => '${rate}x',
    };

/// The tracking timer itself.
///
/// Deliberately not focusable and not hit-testable: the defect it replaces
/// was a control row capturing the arrow after the one that summoned it, so
/// this has nothing a focus traversal can find and nothing a press can land
/// on. Drop it into the host's [Stack]; it positions itself.
class SeekReadout extends StatefulWidget {
  const SeekReadout({super.key, required this.controller, this.clearance});

  final SeekReadoutController controller;

  /// How far the bottom drawer stands off the bottom of the screen
  /// ([LiveOverlayStageController.drawerHeight]). The readout only ever draws
  /// over clean video, but since 2026-09-26 clean video can carry the peeked
  /// drawer while paused (a Left over a paused picture skips and draws this),
  /// and the pill's usual place is inside the peek. It rises to sit
  /// [LiveOverlayConstants.pausePeekClearanceGap] above the drawer, and comes
  /// back down with it. Null keeps the fixed place.
  final ValueListenable<double>? clearance;

  /// Where the pill's bottom edge sits for a drawer [drawer] px tall.
  static double bottomFor(double drawer) => drawer <= 0
      ? LiveOverlayConstants.seekReadoutBottom
      : math.max(
          LiveOverlayConstants.seekReadoutBottom,
          drawer + LiveOverlayConstants.pausePeekClearanceGap,
        );

  static const positionKey = ValueKey<String>('seek-readout-position');
  static const tagKey = ValueKey<String>('seek-readout-tag');
  static const trailingKey = ValueKey<String>('seek-readout-trailing');
  static const chipKey = ValueKey<String>('seek-readout-chip');

  @override
  State<SeekReadout> createState() => _SeekReadoutState();
}

class _SeekReadoutState extends State<SeekReadout> {
  /// The last thing the controller asked for while it was visible. Kept so
  /// the pill has something to draw on its way out: fading to nothing while
  /// the figures blank at the same instant reads as a glitch.
  SeekReadoutState? _shown;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
    widget.clearance?.addListener(_onClearance);
    if (widget.controller.isVisible) _shown = widget.controller.state;
  }

  void _onClearance() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(SeekReadout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onChanged);
      widget.controller.addListener(_onChanged);
    }
    if (oldWidget.clearance != widget.clearance) {
      oldWidget.clearance?.removeListener(_onClearance);
      widget.clearance?.addListener(_onClearance);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    widget.clearance?.removeListener(_onClearance);
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {
      if (widget.controller.isVisible) _shown = widget.controller.state;
    });
  }

  @override
  Widget build(BuildContext context) {
    final shown = _shown;
    if (shown == null) return const SizedBox.shrink();
    final visible = widget.controller.isVisible;
    final tag = shown.tag;
    final trailing = shown.trailing;
    return AnimatedPositioned(
      // The drawer's own collapse length, so the pill comes down with the
      // peek instead of jumping after it; no travel at all under Reduce
      // Motion (read as the rest of the playback UI reads it).
      duration: systemReduceMotion(context)
          ? Duration.zero
          : LiveOverlayConstants.collapseToStage0,
      curve: LiveOverlayConstants.stageCurve,
      left: 0,
      right: 0,
      bottom: SeekReadout.bottomFor(widget.clearance?.value ?? 0),
      child: IgnorePointer(
        child: Center(
          child: AnimatedOpacity(
            opacity: visible ? 1 : 0,
            duration: LiveOverlayConstants.seekReadoutFade,
            // Type this size on a narrow canvas is a real possibility (the
            // phone and desktop builds draw the same overlay), and a readout
            // that overflows is a striped bar across the picture. It shrinks
            // to fit instead, and only on a canvas too small for it whole.
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: overVideoChip(
                  key: SeekReadout.chipKey,
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        if (tag != null) ...[
                          Text(
                            tag,
                            key: SeekReadout.tagKey,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.86),
                              fontSize:
                                  LiveOverlayConstants.seekReadoutTagFontSize,
                              fontWeight: FontWeight.w600,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                        Text(
                          shown.position,
                          key: SeekReadout.positionKey,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize:
                                LiveOverlayConstants.seekReadoutTimeFontSize,
                            fontWeight: FontWeight.w600,
                            height: 1.0,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        if (trailing != null && trailing.isNotEmpty) ...[
                          const SizedBox(width: 12),
                          Text(
                            trailing,
                            key: SeekReadout.trailingKey,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.72),
                              fontSize: LiveOverlayConstants
                                  .seekReadoutTrailingFontSize,
                              fontWeight: FontWeight.w500,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
