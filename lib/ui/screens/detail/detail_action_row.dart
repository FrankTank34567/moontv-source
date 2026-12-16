import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import '../../../util/system_motion.dart';

/// The one row of action buttons on a film's or a show's page.
///
/// the owner, 2026-11-13, on the new Apple TV 4K: "the more button on movies and
/// series shouldnt be there, all of the icons should just be one accessable
/// row". So nothing folds away behind a More button any more: every action
/// sits in this single row, one press from its neighbour. When the row is
/// wider than the space it has, it scrolls sideways and the focused button is
/// always brought into view, with a little of the next one showing so it is
/// plain there is more. It never wraps onto a second line and never hides a
/// button.
///
/// The clip is sideways only. A focused button lifts and glows a little past
/// its own box, and the row must not cut that off at the top or the bottom;
/// it is only the buttons scrolled out of view at the ends that are hidden.
class DetailActionRow extends StatefulWidget {
  const DetailActionRow({
    super.key,
    required this.children,
    required this.spacing,
    this.centerWhenFits = false,
    this.maxWidth,
  });

  final List<Widget> children;
  final double spacing;

  /// The classic page centres its row; the modern one starts it at the left.
  final bool centerWhenFits;

  /// A narrower budget than the space the row is given, where the host knows
  /// one (the two column page, beside the Next Up card).
  final double? maxWidth;

  /// The sideways scroll view, for tests.
  static const scrollKey = ValueKey<String>('detail_action_row_scroll');

  /// How much of the next button stays in view beyond the focused one.
  static const double peek = 48;

  @override
  State<DetailActionRow> createState() => _DetailActionRowState();
}

class _DetailActionRowState extends State<DetailActionRow> {
  final ScrollController _controller = ScrollController();
  Timer? _settle;

  @override
  void dispose() {
    _settle?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// Brings [target] into view, plus [DetailActionRow.peek] of what lies
  /// beyond it. Asked again once the focused button has finished opening out
  /// to show its label, since it is wider then than when focus arrived.
  void _reveal(BuildContext target) {
    void run() {
      if (!mounted || !target.mounted || !_controller.hasClients) return;
      final box = target.findRenderObject();
      if (box is! RenderBox || !box.attached) return;
      final position = _controller.position;
      if (position.maxScrollExtent <= position.minScrollExtent) return;
      final viewport = RenderAbstractViewport.maybeOf(box);
      if (viewport == null) return;
      // The offsets that put the button's start a peek in from the left
      // edge, and its end a peek in from the right edge. Anywhere between
      // the two it is already in view and the row stays still.
      final leading =
          viewport.getOffsetToReveal(box, 0).offset - DetailActionRow.peek;
      final trailing =
          viewport.getOffsetToReveal(box, 1).offset + DetailActionRow.peek;
      final double to;
      if (position.pixels > leading) {
        to = leading;
      } else if (position.pixels < trailing) {
        to = trailing;
      } else {
        return;
      }
      final clamped = to
          .clamp(position.minScrollExtent, position.maxScrollExtent)
          .toDouble();
      if ((clamped - position.pixels).abs() < 0.5) return;
      if (systemReduceMotion(context)) {
        position.jumpTo(clamped);
      } else {
        unawaited(
          position.animateTo(
            clamped,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
          ),
        );
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) => run());
    _settle?.cancel();
    _settle = Timer(const Duration(milliseconds: 220), run);
  }

  Widget _revealing(Widget child) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onFocusChange: (focused) {
      if (!focused) return;
      final primary = FocusManager.instance.primaryFocus?.context;
      if (primary != null) _reveal(primary);
    },
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    final spaced = <Widget>[
      for (var i = 0; i < widget.children.length; i++) ...[
        if (i > 0) SizedBox(width: widget.spacing),
        _revealing(widget.children[i]),
      ],
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        var width = constraints.maxWidth;
        final budget = widget.maxWidth;
        if (budget != null && budget > 0) width = math.min(width, budget);
        if (!width.isFinite) {
          // Nothing to measure against (a host that lets the row be as wide
          // as it likes): one plain row, as wide as its buttons.
          return Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: spaced,
          );
        }
        return SizedBox(
          width: width,
          child: ClipRect(
            clipper: const _SidewaysClip(),
            child: SingleChildScrollView(
              key: DetailActionRow.scrollKey,
              controller: _controller,
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: width),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: widget.centerWhenFits
                      ? MainAxisAlignment.center
                      : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: spaced,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Clips at the row's left and right edges (plus room for a focused
/// button's glow), never at its top or bottom.
class _SidewaysClip extends CustomClipper<Rect> {
  const _SidewaysClip();

  static const double _sideBleed = 10;
  static const double _verticalBleed = 64;

  @override
  Rect getClip(Size size) => Rect.fromLTRB(
    -_sideBleed,
    -_verticalBleed,
    size.width + _sideBleed,
    size.height + _verticalBleed,
  );

  @override
  bool shouldReclip(covariant _SidewaysClip oldClipper) => false;
}
