import 'package:get_it/get_it.dart';

import '../preference/user_preferences.dart';
import '../syncplay/syncplay_manager.dart';

/// Settings > Advanced > Video Start Delay: how long a film or episode waits
/// before it starts, so a TV or receiver that is still switching its picture
/// mode or waking its sound does not swallow the opening seconds.
///
/// Read by both players' [play] (the Apple TV's AppleTvBackend and the iPhone
/// and iPad's AetherBackend) before the source is handed to the engine. Zero
/// (the default) waits nothing. Never for live TV, a recording joined live,
/// music or an audiobook (only a video that starts by itself), and never in
/// Watch Together, where the group starts together.
///
/// Until the 2026-11-21 settings audit (.spec/SETTINGS-AUDIT-2026-11-21.md)
/// nothing read the setting on any platform.
Duration videoStartDelayFor(
  UserPreferences prefs,
  Map<dynamic, dynamic> payload, {
  bool? inWatchTogether,
}) {
  if (payload['isLive'] == true) return Duration.zero;
  if ((payload['mediaType']?.toString() ?? 'video') != 'video') {
    return Duration.zero;
  }
  if (payload['autoPlay'] == false) return Duration.zero;
  if (inWatchTogether ?? _inWatchTogether()) return Duration.zero;
  final ms = prefs.get(UserPreferences.videoStartDelay);
  final clamped = ms < 0 ? 0 : (ms > videoStartDelayMaxMs ? videoStartDelayMaxMs : ms);
  return Duration(milliseconds: clamped);
}

/// The slider's top (Settings > Advanced), and the most a stored value can wait.
const int videoStartDelayMaxMs = 5000;

bool _inWatchTogether() {
  final getIt = GetIt.instance;
  if (!getIt.isRegistered<SyncPlayManager>()) return false;
  return getIt<SyncPlayManager>().state.enabled;
}
