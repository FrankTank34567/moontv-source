import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// The wording of the "Did you mean" line (2026-09-26, audit H1).
///
/// Literals here (TODO(l10n)) as `GuideRegionStrings` are, and static so a
/// test can assert the wording without building a widget.
abstract final class DidYouMeanStrings {
  /// The name the server thinks was meant, as a question.
  static String question(String suggestion) => 'Did you mean “$suggestion”?';

  /// Why the rows below it are there: nothing matched what was typed.
  static String note(String typed) =>
      'Showing close matches for “$typed”.';
}

/// The line at the top of the On TV list when nothing matched the query as
/// typed and the rows are the server's close matches instead ("trivya"
/// shows Trivia!). It says so in plain words, so a viewer who sees
/// Trivia! under "trivya" knows the television understood them rather
/// than wondering why.
///
/// Decoration, never a focus stop, exactly as `SearchRegionHeading`: the rows
/// under it are what the viewer acts on, and a focusable line above them
/// would be one more press on the way to the show.
class SearchDidYouMean extends StatelessWidget {
  /// The name the server suggested.
  final String suggestion;

  /// What the viewer typed.
  final String typed;

  const SearchDidYouMean({
    super.key,
    required this.suggestion,
    required this.typed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.space2xs,
        bottom: AppSpacing.spaceMd,
      ),
      child: Semantics(
        container: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              DidYouMeanStrings.question(suggestion),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                // The size of a region heading: it is the first thing on the
                // list and answers "is this what I meant".
                fontSize: AppTypography.fontSizeXl,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
            const SizedBox(height: AppSpacing.space2xs),
            Text(
              DidYouMeanStrings.note(typed),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontSize: AppTypography.fontSizeMd,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
