import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../util/app_exit.dart';
import '../../util/platform_detection.dart';
import '../navigation/focus_watchdog.dart';
import '../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import 'adaptive/glass_dialog_frame.dart';
import 'navigation_layout.dart';
import 'overlay_sheet.dart';
import '../../util/focus/named_focus_node.dart';

bool _exitDialogVisible = false;

/// Apple TV gets a different sheet, and it is not a confirmation. Since
/// 2026-09-26 it is not on the Back path at all.
///
/// Back on the first screen now goes straight to the Apple TV Home Screen,
/// the tvOS way (the owner: "Exit straight no hold back sheet"; audit C2): the app
/// declines the press and tvOS suspends it (`RemoteButtonMap
/// .interceptsBackAtRoot`, `didPopRoute` in lib/app.dart,
/// `tvos/Runner/MoonTvFlutterViewController.swift`). The Apple TV sheet is
/// kept for ONE case only: the native side asked tvOS for the Home Screen and
/// the app was still in front a moment later (`moontv/root_back`,
/// `notTaken`). A root Back that does nothing strands a viewer with no way
/// out they can see, the worst outcome in this product
/// (.spec/REMOTE-BUTTON-MAP.md), so that failure is answered with the hint
/// below rather than with silence.
///
/// tvOS publishes no way for an app to quit itself. The Exit button here used
/// to call `AppExit.closeApp()`, which on Apple TV ran `exit(0)` in
/// `tvos/Runner/AppleTvSystemChannel.swift`. Apple, Technical Q&A QA1561:
/// "Do not call the exit function. Applications calling exit will appear to
/// the user to have crashed, rather than performing a graceful termination and
/// animating back to the Home screen."
/// https://developer.apple.com/library/archive/qa/qa1561/_index.html
/// So the fallback offers no Exit button.
///
/// What it says is Apple's own instruction: press and hold Back.
/// HIG, Remotes: "Note that people press and hold the Back button to go to the
/// Home Screen from any location."
/// https://developer.apple.com/design/human-interface-guidelines/remotes
/// Until 2026-09-25 the sheet said to press and hold the TV button, which
/// opens Control Center (Siri Remote support page,
/// https://support.apple.com/en-us/102337), a screen these viewers have never
/// seen (audit finding C1). A held Back belongs to tvOS in the same way
/// (.spec/REMOTE-BUTTON-MAP.md, "Press and hold Back / Menu"), so the
/// instruction cannot be intercepted by the app.
@visibleForTesting
bool get exitDialogOffersQuit => !PlatformDetection.isAppleTV;

Future<void> showExitConfirmationDialog(BuildContext context) async {
  if (_exitDialogVisible) return;
  _exitDialogVisible = true;
  final l10n = AppLocalizations.of(context);
  final offersQuit = exitDialogOffersQuit;
  final cancelFocus = NamedFocusNode(debugLabel: 'ExitDialogCancel');
  try {
    final result = await OverlaySheetController.show<bool>(
      context,
      initialFocusNode: cancelFocus,
      builder: (sheetContext) => _ExitConfirmationContent(
        title: offersQuit ? l10n.exitApp : l10n.exitAppAppleTvTitle,
        message:
            offersQuit ? l10n.exitAppConfirmation : l10n.exitAppAppleTvMessage,
        cancelLabel: offersQuit ? l10n.cancel : l10n.ok,
        exitLabel: offersQuit ? l10n.exit : null,
        cancelFocus: cancelFocus,
        onCancel: () => OverlaySheetController.closeAdaptive<bool>(
          sheetContext,
          result: false,
        ),
        onExit: () => OverlaySheetController.closeAdaptive<bool>(
          sheetContext,
          result: true,
        ),
      ),
    );
    if (result == true && offersQuit) {
      await AppExit.closeApp();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final focusAvatar = NavigationLayout.focusNavbarAvatarNotifier.value;
        if (focusAvatar != null) {
          focusAvatar();
        } else {
          NavigationLayout.focusNavbarNotifier.value?.call();
        }
        // Both notifiers are null whenever the navbar is not mounted, and a
        // cancel that lands nowhere leaves the app with no focus owner and the
        // remote dead. The watchdog is the backstop and does nothing if one of
        // the calls above worked.
        FocusWatchdog.instance?.scheduleCheck();
      });
    }
  } finally {
    _exitDialogVisible = false;
    cancelFocus.dispose();
  }
}

class _ExitConfirmationContent extends StatefulWidget {
  final String title;
  final String message;
  final String cancelLabel;

  /// Null on Apple TV, where the sheet explains how to leave rather than
  /// offering a button that terminates the process.
  final String? exitLabel;
  final FocusNode cancelFocus;
  final VoidCallback onCancel;
  final VoidCallback onExit;

  const _ExitConfirmationContent({
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.exitLabel,
    required this.cancelFocus,
    required this.onCancel,
    required this.onExit,
  });

  @override
  State<_ExitConfirmationContent> createState() =>
      _ExitConfirmationContentState();
}

class _ExitConfirmationContentState extends State<_ExitConfirmationContent> {
  final _exitFocus = NamedFocusNode(debugLabel: 'ExitDialogExit');

  @override
  void dispose() {
    _exitFocus.dispose();
    super.dispose();
  }

  // THE APP'S ONE QUESTION BOX, NOT A HAND-BUILT SLAB. This was a copied
  // `0xD90E1117` box with a hairline, a 28 title, and answers that showed
  // focus by turning solid white with black words: no lift, no light, and
  // deaf to Focus Outline and Reduce Motion. It is the first dialog a viewer
  // meets on Home, and it looked like no other. It is now [GlassDialogFrame]
  // (the glass shell every other dialog uses, opaque under Reduce
  // Transparency, the scrim under Increase Contrast) with the Live TV
  // questions' own answers ([LiveTvDialogButton]: lift and light, the ring
  // only when asked for), the title on the dialog scale (fontSizeXl) and the
  // width a question has everywhere else (UI consistency audit 2026-09-26,
  // P1 item 4).
  @override
  Widget build(BuildContext context) {
    return GlassDialogFrame(
      maxWidth: LiveTvConfirmDialog.maxWidth,
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            widget.exitLabel == null
                ? Icons.settings_remote_rounded
                : Icons.exit_to_app_rounded,
            size: 40,
            color: AppColorScheme.accent,
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: AppTypography.fontSizeXl,
              fontWeight: FontWeight.w600,
              height: 1.3,
              color: AppColorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Flexible(
            child: SingleChildScrollView(
              child: Text(
                widget.message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: AppTypography.fontSizeMd,
                  height: 1.4,
                  color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.spaceLg),
          // A Wrap, as in the Live TV questions: two answers at a large text
          // size take a second line instead of running off the box.
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.spaceMd,
            runSpacing: AppSpacing.spaceSm,
            children: [
              LiveTvDialogButton(
                action: LiveTvDialogAction(
                  label: widget.cancelLabel,
                  onPressed: widget.onCancel,
                ),
                focusNode: widget.cancelFocus,
                autofocus: true,
              ),
              if (widget.exitLabel case final exitLabel?)
                LiveTvDialogButton(
                  action: LiveTvDialogAction(
                    label: exitLabel,
                    onPressed: widget.onExit,
                  ),
                  focusNode: _exitFocus,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
