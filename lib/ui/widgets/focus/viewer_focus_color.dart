import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../preference/user_preferences.dart';

/// The focus colour the viewer chose in Settings.
///
/// The live overlay and the record sheet used to read
/// `ThemeRegistry.active.borders.focusBorder.color`, the theme's colour, while
/// every `FocusableWrapper` next to them read `UserPreferences.focusColor`. So
/// the one thing this audience must recognise instantly, the focus ring,
/// changed colour between the Recording Manager and the player. This is the
/// preference, with the theme as the fallback when preferences are not
/// registered (widget tests, very early startup).
Color viewerFocusColor() {
  try {
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      return Color(
        GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue,
      );
    }
  } catch (_) {}
  return ThemeRegistry.active.borders.focusBorder.color;
}

/// Whether the viewer wants focused things to grow: Settings > General Style
/// > Focus Expansion Animation ([UserPreferences.cardFocusExpansion]).
///
/// Off, a control built on `FocusLift` still lights and still draws the ring
/// when one is asked for; it just stays its own size, the same answer the
/// Recording Manager's rows and the show page's recording line already give
/// (`maxGrowth: cardFocusExpansion ? room : 0`). Read the same way as
/// [viewerFocusColor] so a widget test, or very early startup, with no
/// preferences registered gets the default (on) instead of a crash.
bool viewerFocusExpansion() {
  try {
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      return GetIt.instance<UserPreferences>()
          .get(UserPreferences.cardFocusExpansion);
    }
  } catch (_) {}
  return true;
}
