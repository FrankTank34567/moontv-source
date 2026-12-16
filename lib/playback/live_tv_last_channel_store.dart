import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';
import '../preference/user_preferences.dart';
import 'live_tv_recent_channels.dart';

/// Remembers which live TV channel this device tuned most recently.
///
/// Nothing here resolves, opens, or closes a stream. It only mirrors the item
/// [PlaybackManager] has *already* been handed into a preference, so the Live
/// TV nav entry can give that channel id back to the app's single tuning path
/// (`Destinations.liveTvChannel` -> `LiveTvChannelPlayerLoader` -> the live
/// player) instead of showing a menu.
///
/// Tuner cost: reading is free, and writing is free. The four physical tuners
/// on the HDHomeRun are only ever claimed by the live player itself, which
/// stops and closes the previous session before it starts another one, so
/// navigating here can never hold two at once.
class LiveTvLastChannelStore {
  LiveTvLastChannelStore._();

  /// Mirrors `Destinations.isLiveTvChannelType`. Duplicated deliberately: the
  /// playback layer must not depend on the UI layer for two string constants.
  static const _channelTypes = <String>{'TvChannel', 'LiveTvChannel'};

  static StreamSubscription<PlaybackBringupState>? _subscription;

  /// Starts mirroring [manager]'s current item into preferences. Called once
  /// from DI wiring; a second call replaces the first subscription.
  static void attach(PlaybackManager manager) {
    _subscription?.cancel();
    _subscription = manager.bringupStateStream.listen(
      (_) => _capture(manager.lastPlayedItem),
    );
  }

  /// Stops mirroring. Only needed by tests and teardown.
  static Future<void> detach() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  static void _capture(dynamic item) {
    if (item is! AggregatedItem) return;
    if (!_channelTypes.contains(item.type)) return;
    remember(item.id);
  }

  static UserPreferences? get _prefs =>
      GetIt.instance.isRegistered<UserPreferences>()
          ? GetIt.instance<UserPreferences>()
          : null;

  /// The channel id to resume, or null when this device has never tuned one.
  /// Null is the cold-start signal that sends the viewer to the guide.
  static String? get channelId {
    final value = _prefs?.get(UserPreferences.liveTvLastChannel) ?? '';
    return value.isEmpty ? null : value;
  }

  static void remember(String id) {
    final prefs = _prefs;
    if (prefs == null || id.isEmpty) return;
    // The guide's jump panel offers the handful of channels this household
    // actually watches. This is the one funnel every tune passes through, so
    // zapping with the remote and picking from the guide both count and
    // neither caller has to remember to say so.
    LiveTvRecentChannels.remember(id);
    if (prefs.get(UserPreferences.liveTvLastChannel) == id) return;
    unawaited(prefs.set(UserPreferences.liveTvLastChannel, id));
  }

  /// Forgets the stored channel. Called when the lineup no longer has it, so a
  /// removed channel cannot strand the Live TV entry point forever.
  static void clear() {
    final prefs = _prefs;
    if (prefs == null) return;
    if (prefs.get(UserPreferences.liveTvLastChannel).isEmpty) return;
    unawaited(prefs.set(UserPreferences.liveTvLastChannel, ''));
  }
}
