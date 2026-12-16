import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'focus/focusable_toolbar_button.dart';

/// The app's single back affordance.
///
/// TIVO-DESIGN-PRINCIPLES.md §1: there is ONE back control, it looks the same
/// everywhere, it sits in the same place everywhere, and it always means "up
/// one level". The 2017 redesign that moved it around is exactly what made the
/// box feel foreign overnight, so the position is not negotiable per screen.
///
/// Convention adopted from the long-standing upstream screens
/// (`library_browse_screen`, `game_system_screen`, `all_genres_screen`,
/// `buildSettingsAppBar`, `LiveTvSectionHeader`): `Icons.arrow_back` as the
/// FIRST/leftmost control of the screen's header row, drawn with the app's
/// shared [FocusableToolbarButton] so it carries the one focus state (§5).
///
/// It is reachable three ways, all of which already exist in
/// [FocusableToolbarButton]: mouse click and touch tap (GestureDetector inside
/// a MouseRegion with a click cursor), and D-pad/remote select (a real
/// [Focus] node with `isActivateKey` handling). It is a normal traversal stop,
/// never an autofocus target -- screens keep initial focus on their content.
///
/// This ADDS an affordance. Escape, the Apple TV Menu button and Android back
/// are handled globally in `lib/app.dart` (`LogicalKeyboardKey.isBackKey`) and
/// are untouched by this widget.
class ScreenBackButton extends StatelessWidget {
  /// What "back" does. Defaults to popping one level, which is what the glyph
  /// promises. Pass something else only when a screen's "up one level" is not
  /// a route pop.
  final VoidCallback? onBack;

  /// Optional node so a screen can steer traversal (e.g. an `onUpKey` target).
  final FocusNode? focusNode;

  /// Touch/click target edge. The default is sized for a couch and a remote,
  /// not a mouse-and-desk toolbar.
  final double size;

  final double iconSize;

  const ScreenBackButton({
    super.key,
    this.onBack,
    this.focusNode,
    this.size = 44,
    this.iconSize = 26,
  });

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context).back;
    return Semantics(
      button: true,
      label: label,
      child: FocusableToolbarButton(
        focusNode: focusNode,
        icon: Icons.arrow_back,
        tooltip: label,
        size: size,
        iconSize: iconSize,
        onTap: onBack ?? () => Navigator.of(context).maybePop(),
      ),
    );
  }
}
