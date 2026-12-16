import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// A small red pill with a count, sitting on the top right corner of [child].
///
/// Draws nothing when [count] is zero, so callers can pass the count straight
/// through without checking first. Counts above 9 show as "9+" to keep the
/// pill small enough for a collapsed navbar icon.
///
/// The red is the theme's own ([AppColorScheme.recordingActive], the red the
/// app uses for every "something needs you" mark), with the theme's badge ink,
/// so Neon Pulse gets its pink and Glass gets the system red. It was a fixed
/// red with white 10 pt text, which is under the Apple TV floor of 16.
class UnreadBadge extends StatelessWidget {
  final int count;
  final Widget child;

  const UnreadBadge({super.key, required this.count, required this.child});

  /// The badge's type size: 10 elsewhere, 16 on Apple TV.
  static double get fontSize => AppTypography.fontSize2xs;

  /// The badge's least width and height, in proportion to its type: 16 at
  /// the 10 it was drawn at, so it holds one digit as it always has.
  static double get minSize => fontSize * 1.6;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;

    final label = count > 9 ? '9+' : '$count';
    final size = minSize;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          // The same overhang it has always had, in proportion to its size.
          top: -size * 0.3,
          right: -size * 0.5,
          child: Container(
            constraints: BoxConstraints(minWidth: size, minHeight: size),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            alignment: Alignment.center,
            // A pill rather than a circle, so "9+" sits inside it.
            decoration: BoxDecoration(
              color: AppColorScheme.recordingActive,
              borderRadius: AppRadius.circular(size / 2),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColorScheme.onBadge,
                fontSize: fontSize,
                height: 1.2,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
