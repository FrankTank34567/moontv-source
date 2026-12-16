import 'package:flutter/material.dart';

import '../../../util/platform_detection.dart';

/// How wide a dialog or a sheet may be on the television.
///
/// the owner, 2026-09-24 (Q20, "Dialog width cap: some dialogs reach the full
/// screen width. Cap them?"): "Yes cap then". Glass batch W1-J.
///
/// A Material dialog has a minimum width and no maximum, so a confirm with
/// one long sentence grew to the width of the screen less Material's 40 pt
/// inset: 1244 of the Apple TV's 1324 (measured in
/// `tv_dialog_route_test.dart` for batch W0). Words that run the whole width
/// of a television are hard to follow from across a room.
///
/// **The cap is [base] times the text size**, never wider than the screen
/// less [sideRoom] a side. 760 is the width the programme choices sheet
/// already had (`program_action_list.dart`), the dialog-like surface a
/// viewer meets most often, so every dialog now matches it. It grows with
/// Larger Text so a line holds the same words at every size: at the 1.6
/// ceiling (`AppTextScale.ceiling`) a dialog is 1216 wide and its text wraps
/// where it wrapped at 1.0, so it is only 1.6 times as tall, never more,
/// and a dialog that fitted at 1.0 is not cut off at 1.6 by the cap.
///
/// The Apple TV canvas is 1324 by 745 (`_TvUiScale` in `lib/app.dart`: the
/// 1920 by 1080 screen at 1.45), so 760 is 57% of the screen, about 1100 of
/// its 1920 pixels.
abstract final class TvDialogWidth {
  /// The cap at the design text size.
  static const double base = 760;

  /// Room kept on each side: Material's own dialog inset.
  static const double sideRoom = 40;

  /// Material's own minimum dialog width.
  static const double minWidth = 280;

  /// The cap for a screen [screenWidth] wide at text scale [textScale].
  static double capFor({
    required double screenWidth,
    required double textScale,
  }) {
    final scaled = base * (textScale < 1 ? 1 : textScale);
    final room = screenWidth - 2 * sideRoom;
    if (room <= 0) return scaled;
    return scaled < room ? scaled : room;
  }

  /// The cap where [context] is.
  static double capOf(BuildContext context) => capFor(
        screenWidth: MediaQuery.sizeOf(context).width,
        textScale: MediaQuery.textScalerOf(context).scale(1),
      );
}

/// Gives every Material dialog below it [TvDialogWidth]'s cap, through the
/// dialog theme's constraints, on a television. Anywhere else it is its
/// child.
///
/// `lib/app.dart` puts one above the app's navigator and root overlay, below
/// the capped text scale and the Apple TV canvas, so `showDialog`,
/// `showFocusRestoringDialog` and every `AlertDialog`, `SimpleDialog` and
/// `Dialog` see it without being changed one by one. A dialog that passes
/// its own constraints keeps them. The overlay sheets are not Material
/// dialogs and read [TvDialogWidth.capOf] themselves (`overlay_sheet.dart`).
class TvDialogWidthScope extends StatelessWidget {
  const TvDialogWidthScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!PlatformDetection.isTV) return child;
    final cap = TvDialogWidth.capOf(context);
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        dialogTheme: theme.dialogTheme.copyWith(
          constraints: BoxConstraints(
            minWidth: cap < TvDialogWidth.minWidth
                ? cap
                : TvDialogWidth.minWidth,
            maxWidth: cap,
          ),
        ),
      ),
      child: child,
    );
  }
}
