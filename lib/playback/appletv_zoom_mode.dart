/// The Apple TV picture's zoom, from Settings > Video > Player Zoom Mode.
///
/// Settings audit 2026-11-21 (A1 #1): both Apple TV hosts created their
/// picture with `zoomMode: 'fit'` written in, so the setting did nothing on
/// the television although the native view (AppleTvVideoChannel.swift,
/// `zoomMode(fromWire:)`) takes all three. Both hosts now ask here.
library;

import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';

/// The wire name the native view reads: 'fit', 'autoCrop' or 'stretch'
/// (the [ZoomMode] names). Fit when there are no preferences (a test).
String appleTvZoomModeWire(UserPreferences? prefs) =>
    (prefs?.get(UserPreferences.playerZoomMode) ?? ZoomMode.fit).name;

/// The creation parameters of the engine's picture view on the Apple TV:
/// [zoom] when the drawer's Zoom chose one for this playback (Player
/// Buttons, the owner 2026-11-21), else Settings'.
Map<String, dynamic> appleTvSurfaceCreationParams(
  UserPreferences? prefs, {
  ZoomMode? zoom,
}) =>
    <String, dynamic>{'zoomMode': zoom?.name ?? appleTvZoomModeWire(prefs)};
