import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../widgets/focus/focus_theme.dart';
import '../../../widgets/focus/focusable_wrapper.dart';
import 'live_tv_section_scaffold.dart';
import 'recording_manager_theme.dart';

/// A list that could not be loaded: one fixed sentence and a Try Again.
///
/// LV-8. Recordings and Schedule used to say "Failed to load recordings" in
/// 54 percent grey with nothing to press, so Menu out and back in was the only
/// way on. This is the guide's own shape (`guideCouldNotLoad` above a button
/// that holds the ring), drawn in the section's theme colours rather than the
/// overlay's white, because these screens also sit on a light theme's flat
/// ground. The cause is never passed in: the view models keep it, and the
/// screen only knows that the list is not there.
class LiveTvLoadError extends StatelessWidget {
  /// The sentence the viewer reads. A fixed, translated string.
  final String message;

  /// The button's words, the app's own "Try Again".
  final String retryLabel;

  final FocusNode? retryFocusNode;
  final VoidCallback onRetry;

  const LiveTvLoadError({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
    this.retryFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: recordingSectionGutter),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Body type at full opacity: the one sentence on the screen must
            // not be its least legible line.
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeLg,
              ),
            ),
            const SizedBox(height: 24),
            _RetryButton(
              label: retryLabel,
              focusNode: retryFocusNode,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}

class _RetryButton extends StatefulWidget {
  final String label;
  final FocusNode? focusNode;
  final VoidCallback onPressed;

  const _RetryButton({
    required this.label,
    required this.onPressed,
    this.focusNode,
  });

  @override
  State<_RetryButton> createState() => _RetryButtonState();
}

class _RetryButtonState extends State<_RetryButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    // The same pill the Recordings tabs are drawn as, so the button reads as
    // one of this section's controls and takes the viewer's focus colour and
    // focus-expansion setting the same way. Focus is the wrapper's lift and
    // light; the fill no longer turns solid accent on focus, which carried
    // focus by colour alone.
    return FocusableWrapper(
      focusNode: widget.focusNode,
      onSelect: widget.onPressed,
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
      },
      disableScale: !LiveTvSectionStyle.expandOnFocusOf(context),
      borderRadius: 20,
      semanticLabel: widget.label,
      child: AnimatedContainer(
        duration: FocusTheme.durationFor(context),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: AppColorScheme.onSurface.withValues(alpha: 0.10),
          borderRadius: AppRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.refresh_rounded,
              color: AppColorScheme.onSurface,
              size: AppTypography.fontSizeLg,
            ),
            const SizedBox(width: 8),
            Text(
              widget.label,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeMd,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
