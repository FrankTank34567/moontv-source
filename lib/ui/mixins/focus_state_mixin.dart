import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/focus/focus_theme.dart';

mixin FocusStateMixin<T extends StatefulWidget> on State<T> {
  bool _focused = false;
  bool _hovered = false;

  bool get focused => _focused;
  bool get hovered => _hovered;

  /// "Focused or hovered", i.e. this is the thing the viewer is on. It does
  /// NOT mean an outline should be drawn; on tvOS the default indicator is the
  /// lift. Use [showFocusRing] to decide about an outline and [focusLift] for
  /// the scale. On a phone or tablet the focus half counts only while a
  /// keyboard is in use ([FocusTheme.visible]).
  bool get showFocusBorder => _hovered || FocusTheme.visible(context, _focused);

  /// Whether a focus outline belongs on this widget right now, decided once
  /// for the whole app by [FocusTheme.showOutline].
  bool get showFocusRing => showFocusBorder && FocusTheme.showOutline;

  /// The scale to draw this widget at, so every widget using the mixin lifts
  /// by the same amount.
  double get focusLift => showFocusBorder ? FocusTheme.scale : 1.0;

  /// The shadow that makes the lift read as a raised surface.
  List<BoxShadow>? get focusLiftShadow =>
      showFocusBorder ? FocusTheme.liftShadow() : null;
  
  Color get focusColor {
    final activeTheme = ThemeRegistry.active;
    if (activeTheme.id == ThemeRegistry.neonPulseId) {
      return activeTheme.borders.focusBorder.color;
    }
    return Color(
      GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue,
    );
  }

  bool get cardFocusExpansion =>
      GetIt.instance<UserPreferences>().get(UserPreferences.cardFocusExpansion);

  void setFocused(bool value) => setState(() => _focused = value);
  void setHovered(bool value) => setState(() => _hovered = value);
}
