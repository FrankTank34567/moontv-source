import 'package:flutter/cupertino.dart' show CupertinoDialogAction;
import 'package:flutter/material.dart';

import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/platform_detection.dart';
import '../app_glass_button.dart';

/// Dialog action button: the iOS system alert's own action on iPhone and iPad
/// (inside the `CupertinoAlertDialog` that `AlertDialog.adaptive` builds
/// there), and everywhere else the app's one button, [AppGlassButton], as a
/// word-only capsule, so every dialog's action row has one look.
///
/// [child] is the action's word, a [Text]. [isDestructive] inks it in the
/// error colour; [isDefault] or a [backgroundColor] makes it the prominent
/// action. [focusRingColor] and [focusedBackgroundColor] are no longer drawn:
/// the television's focus language (lift, illumination, and the ring in the
/// viewer's own colour) comes with the button. Kept so call sites do not
/// change.
Widget adaptiveDialogAction({
  required VoidCallback? onPressed,
  required Widget child,
  bool isDefault = false,
  bool isDestructive = false,
  bool autofocus = false,
  Color? focusRingColor,
  Color? backgroundColor,
  Color? focusedBackgroundColor,
}) {
  if (AppUiIdiomResolver.isApple) {
    return CupertinoDialogAction(
      onPressed: onPressed,
      isDefaultAction: isDefault,
      isDestructiveAction: isDestructive,
      child: child,
    );
  }

  // A dialog on a television has to open with one action already focused.
  // Without it nothing wears the ring, Select does nothing, and the first
  // arrow press is spent choosing a starting node instead of moving, which is
  // what a viewer reads as "the arrows do nothing".
  //
  // The safe action takes it. Destructive actions never autofocus, so a
  // "Delete this recording?" box can never open with Delete under the finger;
  // the framework hands the focus to the first node in the scope that asked
  // for it and silently drops every later request, so with the safe action
  // written first (the convention in every dialog here, and the platform
  // convention besides) exactly one action ends up focused. A dialog whose
  // content autofocuses something of its own, a text field say, keeps it: that
  // request is registered first and wins the same way.
  final effectiveAutofocus =
      autofocus || (PlatformDetection.isTV && !isDestructive);

  return AppGlassButton(
    label: dialogActionLabel(child),
    onPressed: onPressed,
    autofocus: effectiveAutofocus,
    tone: isDestructive
        ? AppGlassTone.destructive
        : (isDefault || backgroundColor != null
              ? AppGlassTone.primary
              : AppGlassTone.standard),
  );
}

/// The word of a dialog action given as a [Text] (plain or rich).
String dialogActionLabel(Widget child) {
  if (child is Text) {
    return child.data ?? child.textSpan?.toPlainText() ?? '';
  }
  assert(false, 'a dialog action\'s child is its word, a Text');
  return '';
}
