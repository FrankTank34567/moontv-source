import 'package:flutter/widgets.dart';

import '../system_motion.dart';

/// Brings a newly focused widget into view, far enough from the top edge that
/// whatever follows it is visible too. Shared so that moving a remote down a
/// page reads as one motion rather than several differently timed ones.
///
/// Under Reduce Motion the scroll still happens, it just stops being animated:
/// this fires on every focus move, so a quarter second of easing per press is
/// exactly the "automatic motion" Apple asks apps to drop. Cutting the scroll
/// itself would strand focus off screen, so the target is jumped to instead.
void scrollFocusIntoView(BuildContext context) {
  Scrollable.ensureVisible(
    context,
    duration: systemReduceMotion(context)
        ? Duration.zero
        : const Duration(milliseconds: 250),
    alignment: 0.15,
    curve: Curves.easeOutCubic,
  );
}
