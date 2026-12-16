import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../adaptive/adaptive_glass.dart';
import '../adaptive/glass_dialog_frame.dart';
import '../focus/focus_lift.dart';
import '../overlay_sheet.dart';

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV).
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// "Are you still watching?", asked over the paused picture.
///
/// Glass batch W1-M: the box is the zero-blur sheen pane
/// (`adaptiveGlass(overVideo: true)`), because the picture is behind it and
/// a real blur over the video waits for the on-TV frost check (decision R3);
/// near-opaque under Reduce Transparency, the high contrast scrim under
/// Increase Contrast. Both answers show focus the app's one way
/// ([FocusLift]): they lift and light, and the ring appears only when the
/// viewer asked for one, in the viewer's Focus Border Color. They were
/// Material buttons with no lift. Words are never under the Apple TV floor.
class StillWatchingDialog extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onStop;

  const StillWatchingDialog({
    super.key,
    required this.onContinue,
    required this.onStop,
  });

  static Future<bool?> show(BuildContext context) {
    return showFocusRestoringDialog<bool>(
      context: context,
      barrierDismissible: false,
      // Popped through the dialog's own context. The caller's would target
      // whichever navigator the caller sits in, taking that route down instead
      // and leaving the answer unresolved.
      builder: (dialogContext) => StillWatchingDialog(
        onContinue: () => Navigator.pop(dialogContext, true),
        onStop: () => Navigator.pop(dialogContext, false),
      ),
    );
  }

  /// How far a focused answer may lift past its own edge: inside the box's
  /// side margin, and never over the other answer.
  static const double liftRoom = 5;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final opaque = GlassSettings.reduceTransparency;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      // A question box's width, as every other one (HIG audit 2026-10-05
      // H33, UI consistency item 16): it was 360 beside their 640.
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: GlassDialogFrame.questionMaxWidth,
        ),
        child: adaptiveGlass(
          context: context,
          overVideo: true,
          cornerRadius: AppColorScheme.isPixel ? 0 : 24,
          blur: 30,
          fallbackColor: opaque
              ? AppColorScheme.surface
              : AppColorScheme.surface.withValues(alpha: 0.62),
          tint: opaque ? null : AppColorScheme.surface.withValues(alpha: 0.22),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColorScheme.accent.withValues(alpha: 0.16),
                    border: Border.all(
                      color: AppColorScheme.accent.withValues(alpha: 0.4),
                      width: 0.5,
                    ),
                  ),
                  child: Icon(
                    Icons.visibility_outlined,
                    color: AppColorScheme.accent,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 16),
                // The dialog title size, as every other question box, and a
                // heading for VoiceOver (H37).
                GlassDialogTitle(
                  l10n.stillWatching,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.stillWatchingContent,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.62),
                    fontSize: _typeAtFloor(14),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                StillWatchingAnswer(
                  radius: 14,
                  child: ElevatedButton(
                    autofocus: true,
                    onPressed: onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColorScheme.accent,
                      foregroundColor: AppColorScheme.onAccent,
                      overlayColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.circular(14),
                      ),
                      textStyle: TextStyle(
                        fontSize: _typeAtFloor(15),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: Text(l10n.stillWatchingContinue),
                  ),
                ),
                const SizedBox(height: 10),
                StillWatchingAnswer(
                  radius: 10,
                  child: TextButton(
                    onPressed: onStop,
                    style: TextButton.styleFrom(
                      foregroundColor:
                          AppColorScheme.onSurface.withValues(alpha: 0.6),
                      overlayColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.circular(10),
                      ),
                      textStyle: TextStyle(
                        fontSize: _typeAtFloor(15),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: Text(l10n.stillWatchingStop),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One answer in [StillWatchingDialog]: the Material button inside keeps its
/// own focus node and its press, and this watches that focus (it is never a
/// stop of its own) to lift and light the button, with the ring only when
/// the viewer asked for one, in the viewer's colour.
@visibleForTesting
class StillWatchingAnswer extends StatefulWidget {
  const StillWatchingAnswer({
    super.key,
    required this.child,
    required this.radius,
  });

  final Widget child;
  final double radius;

  @override
  State<StillWatchingAnswer> createState() => _StillWatchingAnswerState();
}

class _StillWatchingAnswerState extends State<StillWatchingAnswer> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
      },
      child: FocusLift(
        focused: _focused,
        radius: widget.radius,
        maxGrowth: StillWatchingDialog.liftRoom,
        child: widget.child,
      ),
    );
  }
}
