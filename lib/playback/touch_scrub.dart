import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show FocusNode;

import '../util/focus/siri_remote_glide.dart';
import '../util/platform_detection.dart';

/// Dragging the playhead with a finger on the Siri Remote's touch surface,
/// the way every other Apple TV player does it.
///
/// the owner, 2026-09-19: *"Apple TV touch pad scrolls it in the same manner as
/// every other Apple TV program, with trick play."*
///
/// ## What this is, and what it deliberately is not
///
/// It is a POSITION drag. The finger's travel across the pad maps to travel
/// along the programme, a target position is published on every move, and
/// lifting the finger commits that position. Nothing is seeked until the
/// finger comes up, so the picture is held and the preview still moves under
/// it -- the same held-picture behaviour `TransportTarget.holdsPictureForScan`
/// already gives a held arrow, and for the same reason: a backward seek into
/// the live buffer is a producer restart, and a burst of them is the judder
/// that was the owner's N.1 complaint.
///
/// It is NOT the held-arrow scan, and the difference is worth naming because
/// it will otherwise be reported as a bug. **A held arrow latches**: the owner,
/// 2026-09-14, *"letting go of the fast forward button still stops it when
/// the tray isnt up, so theres no way to get to any level of fast forwarding
/// or rewinding and leave it there."* Letting go of an arrow leaves the scan
/// running at the speed it reached. **Lifting a finger commits and stops.**
///
/// Both are right for their own input and neither can be made to behave like
/// the other. A held arrow is a SPEED control -- there is no position in the
/// gesture, only a direction and how long you have held it, so it has to
/// latch or there is nothing to hold on to. A drag is a POSITION control --
/// the position is the whole gesture, and a drag that did not commit when the
/// finger left the pad would have no way to end at all.
///
/// ## The two numbers, and where they come from
///
/// **The engage threshold is not a number this file invents.** The gesture is
/// claimed by [SiriRemoteGlide] at [SiriRemoteGlide] 's own first-step travel,
/// 0.28 of the pad's 2.0 width, which is the distance that layer already
/// requires before it will move the focus ring, measured on the owner's
/// hardware. Reusing it means a drag long enough to have moved the ring is
/// long enough to scrub, and that a resting thumb reaches neither. See
/// [TouchGestureClaimant].
///
/// **The sweep** is lifted verbatim from this repo's own native scrubber,
/// `AppleTvPlayerViewController.handleScrubPan` (tvOS/Runner/Playback,
/// :1568-1570): one full-width sweep covers `max(90 s, duration / 12)`, so a
/// half-hour programme stays fine-grained and a three-hour film can still be
/// crossed in a few drags. Taking the shipped number rather than a new one
/// means the two players agree about what a drag is worth.
///
/// ## What is deliberately missing
///
/// The native scrubber also applies a velocity boost, `1 + min(3, |v| / 1500)`
/// with v in points per second. It is **not ported**, and that is a decision
/// rather than an omission. The pad reports normalized position with no
/// timestamp, so a velocity here would have to be derived from frame arrival
/// times and then tuned against a constant expressed in a different unit --
/// an uncalibrated accelerator, on the surface the households of 
/// viewers use most. A linear drag is predictable, and predictable is the
/// requirement. If the owner finds long films slow to cross, the honest fix is to
/// shorten the sweep, which is one measured constant, not a second one
/// multiplying the first.
class TouchScrubber implements TouchGestureClaimant {
  TouchScrubber({
    required this.focusNode,
    required this.positionAt,
    required this.rangeAt,
    required this.onPreview,
    required this.onCommit,
    required this.onCancel,
    bool? isAppleTv,
  }) : isAppleTv =
            isAppleTv ?? debugForceAppleTv ?? PlatformDetection.isAppleTV;

  /// Test seam. [PlatformDetection.isAppleTV] is a compile-time constant, so
  /// a widget test built for the host platform can never engage a drag and
  /// the Menu-cancel path below would be untestable above the unit level.
  /// Set this in a `setUp` and clear it in a `tearDown`; it is null in every
  /// shipped build and const-folds to nothing.
  @visibleForTesting
  static bool? debugForceAppleTv;

  /// The timeline's ring. The claim is only ever honoured while this node
  /// holds the focus, which is what makes a stranded claim impossible: the
  /// glide drops a claimant whose node has lost the ring, so a route pushed
  /// over the player, a skip card taking the focus, or the bar auto-hiding
  /// all end the claim without anyone having to remember to.
  final FocusNode focusNode;

  /// Where the playhead is right now, asked at the START of a drag so the
  /// whole gesture is measured from one fixed origin. Asking per move would
  /// make the drag chase a playhead that is still advancing.
  final Duration Function() positionAt;

  /// The seekable range, asked at the same moment and for the same reason.
  /// Returns null when there is nothing to scrub -- no buffer, no duration --
  /// and the drag is then refused outright rather than engaged and ignored.
  final TouchScrubRange? Function() rangeAt;

  /// Called on every move with the target the viewer is pointing at. The host
  /// draws this: the preview still, the time readout, the playhead.
  final void Function(Duration target) onPreview;

  /// The finger lifted. Seek here.
  final void Function(Duration target) onCommit;

  /// The gesture went away without committing. The position is unchanged and
  /// the viewer has not left anything.
  final void Function() onCancel;

  /// False off Apple TV, where there is no touch surface and nothing should
  /// register. Injectable so the unit tests are not a device test.
  final bool isAppleTv;

  bool _registered = false;
  Duration? _origin;
  TouchScrubRange? _range;
  double _travel = 0;
  Duration _target = Duration.zero;

  /// True while a drag is engaged, so a host can tell the difference between
  /// a preview it is drawing for a scan and one it is drawing for a finger.
  bool get isEngaged => _origin != null;

  /// The target the finger is currently pointing at, or null when no drag is
  /// engaged.
  Duration? get target => _origin == null ? null : _target;

  /// Offer the pad to this scrubber. Safe to call repeatedly; safe to call on
  /// a platform with no touch surface, where it does nothing at all.
  void attach() {
    if (!isAppleTv || _registered) return;
    _registered = true;
    SiriRemoteGlide.instance.setClaimant(this);
  }

  /// Give the pad back. Any drag in flight is abandoned, NOT committed: the
  /// ring left the bar, so the viewer is no longer looking at a scrub.
  void detach() {
    if (!_registered) return;
    _registered = false;
    SiriRemoteGlide.instance.setClaimant(null);
    _abandon();
  }

  /// Menu during a drag. Apple's own rule, and this repo's native scrubber
  /// agrees (`handleMenuTap` -> `finishPanScrub(commit: false)`): Menu, and
  /// only Menu, throws a scrub away. The position is unchanged, so the press
  /// has still gone up exactly one level -- out of the scrub -- and §4.5's
  /// promise holds.
  ///
  /// Returns true when there was a drag to cancel, so a host can swallow the
  /// press rather than also collapsing a rung with it.
  bool cancelForMenu() {
    if (!isEngaged) return false;
    _abandon();
    return true;
  }

  void dispose() => detach();

  void _abandon() {
    if (_origin == null) return;
    _origin = null;
    _range = null;
    _travel = 0;
    onCancel();
  }

  // --- TouchGestureClaimant -------------------------------------------

  @override
  bool get isTouchClaimActive => _registered && focusNode.hasFocus;

  @override
  bool onTouchClaim(double travel) {
    final range = rangeAt();
    // NOTHING TO SCRUB MEANS NO CLAIM. A live channel with no buffer behind
    // it, or an item whose duration the engine has not reported yet, keeps
    // the gesture with the glide, where it goes on walking the ring. A
    // claimed gesture that then did nothing would be the dead control the owner's
    // rules rank worst of all -- and it would take the focus step with it.
    if (range == null || range.span <= Duration.zero) return false;
    _range = range;
    _origin = positionAt();
    _travel = travel;
    _publish();
    return true;
  }

  @override
  void onTouchMove(double dx) {
    if (_origin == null) return;
    _travel += dx;
    _publish();
  }

  @override
  void onTouchEnded() {
    if (_origin == null) return;
    final committed = _target;
    _origin = null;
    _range = null;
    _travel = 0;
    onCommit(committed);
  }

  @override
  void onTouchCancelled() => _abandon();

  void _publish() {
    final range = _range;
    final origin = _origin;
    if (range == null || origin == null) return;
    final perUnit = range.secondsPerPadUnit;
    final moved = Duration(
      microseconds: (_travel * perUnit * Duration.microsecondsPerSecond).round(),
    );
    var next = origin + moved;
    if (next < range.start) next = range.start;
    if (next > range.end) next = range.end;
    _target = next;
    onPreview(next);
  }
}

/// Where a drag is allowed to go, and how far a finger's travel carries.
@immutable
class TouchScrubRange {
  const TouchScrubRange({required this.start, required this.end});

  /// The earliest frame the viewer can reach: the start of a file, or the
  /// oldest frame still in the live buffer.
  final Duration start;

  /// The latest: the end of a file, or the live edge.
  final Duration end;

  Duration get span => end - start;

  /// The pad is 2.0 normalized units across, and one full-width sweep covers
  /// `max(90 s, span / 12)` -- the constant taken verbatim from this repo's
  /// native `handleScrubPan`, so the two players agree.
  ///
  /// The floor matters more than the divisor. Without it a two-minute clip
  /// would give ten seconds to the whole pad, and the smallest movement a
  /// hand can make would be a jump; with it, short things stay draggable at a
  /// sane rate and only long things use the proportional term.
  double get secondsPerPadUnit {
    final sweepSeconds = math.max(90.0, span.inMilliseconds / 12000.0);
    return sweepSeconds / 2.0;
  }

  @override
  bool operator ==(Object other) =>
      other is TouchScrubRange && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'TouchScrubRange($start..$end)';
}

/// Everything a host has to supply for its timeline to be draggable. Bundled
/// so a host adds ONE field to the overlay rather than five, and so a host
/// that cannot scrub says so by passing nothing at all.
@immutable
class TouchScrubHooks {
  const TouchScrubHooks({
    required this.positionAt,
    required this.rangeAt,
    required this.onPreview,
    required this.onCommit,
    required this.onCancel,
  });

  final Duration Function() positionAt;
  final TouchScrubRange? Function() rangeAt;
  final void Function(Duration target) onPreview;
  final void Function(Duration target) onCommit;
  final void Function() onCancel;
}
