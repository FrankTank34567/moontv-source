import 'package:flutter/widgets.dart';

import 'app_typography.dart';

/// The one set of measures for a control the viewer touches over a picture:
/// the iPhone and iPad players' transport, toolbar, More menu and sheets.
///
/// the owner, 2026-11-01, on the first iPhone player with the Apple TV's controls:
/// "The phone controls are disjointed, make sure the design style is the
/// same for all controls across the app." That player drew three kinds of
/// button in one view: grey circles with no words, rounded rectangles with a
/// word under the picture, and more circles that took their glyphs from a
/// different set and their size from the orientation. Every player control
/// on a phone or tablet now takes its measures from here, through the one
/// widget built on them (`PlayerTouchButton`,
/// `lib/ui/widgets/player_chrome/player_touch_button.dart`).
///
/// Apple's numbers (HIG Buttons and Accessibility, read 2026-10-04 for
/// `.spec/the design notes` 2.1): "Default control size
/// 44x44 pt", about 12 pt between bezelled controls, a larger primary
/// control. The app's text floor on a phone is 13 pt (touch design 3).
abstract final class AppControls {
  /// The floor for anything a finger presses, each way.
  static const double minTarget = 44;

  /// Every round button's side: the player chip's long-standing 48.
  static const double button = 48;

  /// Play and Pause only, as in Apple's own players.
  static const double primaryButton = 60;

  /// One glyph size for every button; Play and Pause's.
  static const double icon = 24;
  static const double primaryIcon = 32;

  /// Space between bezelled buttons where the row has room, and the least a
  /// row closes up to before it wraps or hands a control to More.
  static const double gap = 12;
  static const double minGap = 4;

  /// One label font: the word under a toolbar button, in a capsule, on a
  /// More row's value.
  static const double labelFontSize = 13;
  static const FontWeight labelWeight = FontWeight.w600;
  static const double labelLineHeight = 1.15;
  static const double labelGap = 4;

  /// A bar's words stop growing here, as the system's tab bars and toolbars
  /// do (the large content viewer takes over in iOS); what no longer fits
  /// goes to the More menu, whose rows grow without limit.
  static const double labelMaxTextScale = 1.5;

  /// The widest a word under a button may run before it wraps.
  static const double labelMaxWidth = 88;

  /// A capsule's side padding and the space between its glyph and word.
  static const double capsulePadding = 16;
  static const double capsuleGlyphGap = 8;

  /// What a press adds over the glass, drawn in the frame the finger lands
  /// (touch design 2.3: "a pressed state on every target within one frame").
  static const double pressedOverlayAlpha = 0.22;

  /// A control that holds its place but cannot be used now.
  static const double disabledOpacity = 0.4;

  /// The word style every control label uses, in [color].
  static TextStyle labelStyle(Color color) => TextStyle(
    color: color,
    fontSize: labelFontSize,
    fontWeight: labelWeight,
    height: labelLineHeight,
  );

  /// The body size for a row in a player sheet (the More menu, Subtitles,
  /// Audio): the type scale's medium.
  static const double rowFontSize = AppTypography.fontSizeMd;
}
