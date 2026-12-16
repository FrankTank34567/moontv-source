import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../adaptive/adaptive_layout.dart';

/// The three time slots that sit above or below a playback progress bar.
///
/// Each slot takes an equal third so the center label stays centered whatever
/// its neighbours hold.
///
/// On iPhone and iPad ([AdaptiveLayout.governing]) a third of the width is
/// not always enough: at the larger text sizes "Ends at 12:07 PM" and
/// "1:57:50" used to be cut to "End…" and "1:57…" (HIG audit 2026-10-05, H4;
/// HIG Typography, "Keep text truncation to a minimum as font size
/// increases", "Consider using a stacked layout"). There the row measures its
/// labels first. When each fits its third it is the thirds row, exactly as
/// before; when they fit side by side at their own widths they share one line
/// with the space between them; and when they do not, each takes a line of
/// its own and wraps rather than ending in an ellipsis. Nothing changes
/// anywhere else: the television, Android and desktop keep the thirds.
class PlaybackTimeRow extends StatelessWidget {
  const PlaybackTimeRow({
    super.key,
    required this.left,
    required this.center,
    required this.right,
    this.bold = false,
  });

  final String left;
  final String center;
  final String right;
  final bool bold;

  /// The space kept between two labels that share a line at the accessibility
  /// sizes.
  static const double accessibleGap = AppSpacing.spaceLg;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: Colors.white70,
      fontSize: AppTypography.fontSizeXs,
      fontWeight: bold ? FontWeight.w600 : null,
    );
    if (AdaptiveLayout.governing(context) != null) {
      final slots = [
        (left, TextAlign.left),
        (center, TextAlign.center),
        (right, TextAlign.right),
      ].where((slot) => slot.$1.isNotEmpty).toList();
      if (slots.isNotEmpty) return _accessible(context, style, slots);
    }
    Widget cell(String text, TextAlign align) => Expanded(
      child: Text(
        text,
        style: style,
        textAlign: align,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
    return Row(
      children: [
        cell(left, TextAlign.left),
        cell(center, TextAlign.center),
        cell(right, TextAlign.right),
      ],
    );
  }

  Widget _accessible(
    BuildContext context,
    TextStyle style,
    List<(String, TextAlign)> slots,
  ) {
    final resolved = DefaultTextStyle.of(context).style.merge(style);
    final scaler = MediaQuery.textScalerOf(context);
    final all = [
      (left, TextAlign.left),
      (center, TextAlign.center),
      (right, TextAlign.right),
    ];
    final direction = Directionality.of(context);
    double widthOf(String text) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: resolved),
        textScaler: scaler,
        textDirection: direction,
        maxLines: 1,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final third = constraints.maxWidth / 3;
        if (slots.every((slot) => widthOf(slot.$1) <= third - 0.5)) {
          return Row(
            children: [
              for (final slot in all)
                Expanded(
                  child: Text(
                    slot.$1,
                    style: style,
                    textAlign: slot.$2,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          );
        }
        final needed =
            slots.fold<double>(0, (sum, slot) => sum + widthOf(slot.$1)) +
            accessibleGap * (slots.length - 1);
        // One point of slack for rounding between the measure and the layout.
        final fitsOnOneLine = needed <= constraints.maxWidth - 1;
        if (fitsOnOneLine && slots.length > 1) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final slot in slots)
                Text(slot.$1, style: style, maxLines: 1, softWrap: false),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final slot in slots)
              Text(slot.$1, style: style, textAlign: slot.$2, softWrap: true),
          ],
        );
      },
    );
  }
}
