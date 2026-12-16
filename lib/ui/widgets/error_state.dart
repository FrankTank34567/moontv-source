import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../screens/livetv/overlay/channel_not_playing.dart' show NoticeButton;

/// The one "that didn't load" a screen shows in place of its content: the
/// sentence, and a Try Again button under it that has focus.
///
/// [LoadingState]'s twin. UI consistency audit 2026-09-26 item 13 asked for
/// both; only the spinner was built, so the Recording Manager's failure was a
/// bare line of text with nothing to press, and a viewer with a remote in
/// hand had nowhere to go but Back (HIG audit 2026-10-05 H24; HIG Writing,
/// "Provide clear next steps", "be clear about what someone can do to fix
/// it").
///
/// The button is the notices' own ([NoticeButton]): a glyph and a label that
/// lift and light on focus, with the ring only when the viewer asked for one,
/// the same control a viewer meets when a channel does not come through.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.message,
    required this.onTryAgain,
    this.focusNode,
  });

  /// What went wrong, in the screen's own words.
  final String message;

  /// Reads the content again. The button calls it on Select or a tap.
  final VoidCallback onTryAgain;

  /// The button's node, so the screen can land focus on it
  /// (`RequestInitialFocus.targetNode`). Null leaves focus to the screen.
  final FocusNode? focusNode;

  /// The key on the Try Again button, for a test to find it by.
  static const tryAgainKey = ValueKey<String>('error_state_try_again');

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontSize: AppTypography.fontSizeLg,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 24),
            NoticeButton(
              key: tryAgainKey,
              focusNode: focusNode,
              label: AppLocalizations.of(context).tryAgain,
              onPressed: onTryAgain,
            ),
          ],
        ),
      ),
    );
  }
}
