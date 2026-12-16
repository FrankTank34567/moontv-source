import 'package:flutter/material.dart';

import '../../../util/platform_detection.dart';
import '../../widgets/screen_back_button.dart';

/// The settings screens' header.
///
/// On a television this used to hide the leading slot entirely, which left
/// every settings screen with no visible or focusable way back: the only exit
/// was knowing that the Menu key pops. The Recording Manager screens put a
/// [ScreenBackButton] in the one leading position, in the one size, and say
/// it is not negotiable per screen (TIVO-DESIGN-PRINCIPLES.md §1). Settings
/// now does the same. It is omitted only when there is nothing to go back to
/// (the settings panel embedded at the root, where a back arrow would lie).
AppBar buildSettingsAppBar(
  BuildContext context,
  Widget title, {
  List<Widget>? actions,
}) {
  final tv = PlatformDetection.isTV;
  final canPop = Navigator.of(context).canPop();
  return AppBar(
    title: title,
    actions: actions,
    automaticallyImplyLeading: !tv,
    leadingWidth: tv && canPop ? 68 : null,
    leading: tv
        ? (canPop
            ? const Padding(
                padding: EdgeInsets.only(left: 12),
                child: ScreenBackButton(),
              )
            : const SizedBox.shrink())
        : null,
    scrolledUnderElevation: 0,
  );
}
