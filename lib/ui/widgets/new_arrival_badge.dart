import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// The small "New" on a card for a title this house requested that has just
/// arrived and the viewer has not opened or played yet (the owner, 2026-10-17;
/// [ArrivalMarks] in lib/data/services/arrival_marks.dart decides).
///
/// Top left of the artwork, where the Seerr kind badge sits on a request
/// card, so it never covers the one status glyph (top right) or the progress
/// bar (bottom). Words, not only a colour: the badge says what it means, and
/// a screen reader says it too.
class NewArrivalBadge extends StatelessWidget {
  const NewArrivalBadge({super.key});

  // TODO(l10n)
  static const String label = 'New';

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColorScheme.accent,
            borderRadius: AppRadius.circular(6),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            child: Text(
              label,
              style: TextStyle(
                color: AppColorScheme.onAccent,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
