import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../sound/app_sounds.dart';
import '../../../widgets/adaptive/glass_dialog_frame.dart';
import '../../../widgets/overlay_sheet.dart';
import '../../../widgets/focus/focus_lift.dart';
import '../../../widgets/focus/focus_theme.dart';
import '../../../../util/focus/key_event_utils.dart';

/// Asks one yes-or-no question in a [LiveTvConfirmDialog] and answers true
/// only when [confirmLabel] was pressed. [keepLabel], the answer that changes
/// nothing, comes first and holds focus; Back and a press off the box answer
/// null, which every caller reads as no.
Future<bool?> showLiveTvConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String keepLabel,
  required String confirmLabel,
  bool confirmDestructive = true,
}) {
  return showFocusRestoringDialog<bool>(
    context: context,
    builder: (dialogContext) => LiveTvConfirmDialog(
      title: title,
      message: message,
      actions: [
        // The answer that changes nothing is a way of going back, so it makes
        // the falling tone; the answer that acts makes the rising one.
        LiveTvDialogAction(
          label: keepLabel,
          onPressed: () {
            AppSounds.back();
            Navigator.of(dialogContext).pop(false);
          },
        ),
        LiveTvDialogAction(
          label: confirmLabel,
          destructive: confirmDestructive,
          onPressed: () {
            AppSounds.chose();
            Navigator.of(dialogContext).pop(true);
          },
        ),
      ],
    ),
  );
}

/// One answer in a [LiveTvConfirmDialog].
@immutable
class LiveTvDialogAction {
  const LiveTvDialogAction({
    required this.label,
    required this.onPressed,
    this.destructive = false,
  });

  /// The words on the button, which say what pressing it does.
  final String label;

  final VoidCallback onPressed;

  /// Drawn in the theme's error colour, and never the answer that holds focus
  /// when the box opens.
  final bool destructive;
}

/// The one question box of the Live TV section: Cancel this recording, Stop
/// recording this show, Record repeats too, Forget this, Start over.
///
/// They were `AlertDialog.adaptive` on a fixed `surface` fill with
/// `adaptiveDialogAction` buttons. On Apple TV that is a flat slab whatever
/// the theme, and a focused answer was a ring on every focus with a faint
/// tint and no lift; two of them forced the ring into the accent or error
/// colour over the viewer's own. This is the app's glass dialog shell
/// ([GlassDialogFrame]: frost on Apple TV under every theme, near-opaque
/// sheen under Reduce Transparency, the high contrast scrim under Increase
/// Contrast), opened through `showFocusRestoringDialog` so its barrier and
/// its entrance follow the scrim recipe and Reduce Motion.
///
/// A focused answer lifts and lights, with the ring only when
/// [FocusTheme.showOutline] asks for one, in the viewer's colour. Words are
/// at least 16 on Apple TV.
///
/// The safe answer holds focus when the box opens: the first answer that is
/// not [LiveTvDialogAction.destructive]. That is what the television already
/// did (`adaptiveDialogAction` autofocuses every safe answer there, and the
/// first to ask wins), written down instead of left to registration order.
class LiveTvConfirmDialog extends StatelessWidget {
  const LiveTvConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
  });

  final String title;
  final String message;

  /// In reading order, the safe answer first by convention.
  final List<LiveTvDialogAction> actions;

  /// Wide enough that a sentence reads as a sentence from the sofa, narrow
  /// enough to stay a question and not a page.
  static const double maxWidth = 640;

  /// How far a focused answer may lift past its own edge. The frame clips its
  /// content to its rounded shape; the answers sit this far inside it.
  static const double liftRoom = 6;

  @override
  Widget build(BuildContext context) {
    final safe = actions.indexWhere((a) => !a.destructive);
    return GlassDialogFrame(
      maxWidth: maxWidth,
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // A heading for VoiceOver (HIG audit 2026-10-05 H37).
          GlassDialogTitle(
            title,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: AppTypography.fontSizeXl,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Flexible(
            child: SingleChildScrollView(
              child: Text(
                message,
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                  fontSize: AppTypography.fontSizeMd,
                  height: 1.4,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.spaceLg),
          // A Wrap, not a Row: two long answers at a large text size take a
          // second line instead of running off the side of the box.
          Align(
            alignment: Alignment.centerRight,
            child: Wrap(
              alignment: WrapAlignment.end,
              spacing: AppSpacing.spaceMd,
              runSpacing: AppSpacing.spaceSm,
              children: [
                for (var i = 0; i < actions.length; i++)
                  LiveTvDialogButton(
                    action: actions[i],
                    autofocus: i == safe,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One answer: lift and light on focus, the ring only when it is wanted.
///
/// Public because it is the answer button of every question box, not only
/// this one: the exit sheet and the Delete question ask with it too, so a
/// viewer meets one kind of answer wherever they are asked something.
class LiveTvDialogButton extends StatefulWidget {
  const LiveTvDialogButton({
    super.key,
    required this.action,
    this.autofocus = false,
    this.focusNode,
  });

  final LiveTvDialogAction action;
  final bool autofocus;

  /// A node the caller holds, for a sheet that names the node it focuses
  /// first (`OverlaySheetController.show(initialFocusNode:)`). Null makes
  /// one of its own, as before.
  final FocusNode? focusNode;

  @override
  State<LiveTvDialogButton> createState() => _LiveTvDialogButtonState();
}

class _LiveTvDialogButtonState extends State<LiveTvDialogButton> {
  bool _focused = false;

  static const double _radius = AppRadius.control;

  @override
  Widget build(BuildContext context) {
    final action = widget.action;
    final ink = action.destructive
        ? AppColorScheme.statusError
        : AppColorScheme.onButtonNormal;
    return Padding(
      padding: const EdgeInsets.all(LiveTvConfirmDialog.liftRoom),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onFocusChange: (f) {
          if (_focused != f && mounted) setState(() => _focused = f);
        },
        onKeyEvent: (_, event) =>
            handleOneShotSelect(event, action.onPressed),
        child: Semantics(
          button: true,
          label: action.label,
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: action.onPressed,
            child: FocusLift(
              focused: _focused,
              radius: _radius,
              maxGrowth: LiveTvConfirmDialog.liftRoom,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.spaceLg,
                  vertical: AppSpacing.spaceSm + 2,
                ),
                decoration: BoxDecoration(
                  borderRadius: AppRadius.circular(_radius),
                  color: action.destructive
                      ? AppColorScheme.statusError.withValues(alpha: 0.12)
                      : AppColorScheme.buttonNormal,
                ),
                child: Text(
                  action.label,
                  style: TextStyle(
                    color: ink,
                    fontSize: AppTypography.fontSizeMd,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
