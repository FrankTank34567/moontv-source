import 'dart:async';

import 'package:get_it/get_it.dart';

import '../preference/user_preferences.dart';

/// The handful of channels this household actually watches, most recent first.
///
/// WHY THIS EXISTS
///
/// For most viewing the answer to "what do I want" is one of four or five
/// channels, and on an 851-channel lineup finding one of them by scrolling is
/// absurd. This is the third thing the left-edge jump panel offers, after the
/// numbers and the name, and for the common case it is the whole answer.
///
/// It is a list of channel ids and nothing else. No timestamps, no counts, no
/// scores: the order *is* the model, the way a Season Pass list's order was
/// (TiVo principles §2). Nothing here is inferred and nothing is shown that
/// the viewer did not do themselves, so the "everything guessed is marked"
/// rule has nothing to mark.
abstract final class LiveTvRecentChannels {
  /// Cap on the stored list. The guide's jump panel shows five of them
  /// (`GuideLayoutConstants.jumpPanelRecentLimit`); a few more are kept so
  /// that a channel leaving the lineup does not empty the row.
  ///
  /// Lives in the playback layer, not with the panel that draws it, for the
  /// same reason [LiveTvLastChannelStore] does: playback must not depend on
  /// the UI, and every tune passes through here.
  static const int storedLimit = 8;

  static UserPreferences? get _prefs =>
      GetIt.instance.isRegistered<UserPreferences>()
          ? GetIt.instance<UserPreferences>()
          : null;

  /// Most recently tuned first. Empty before anything has ever been watched,
  /// which is the one case where the panel hides the section entirely rather
  /// than showing an empty heading.
  static List<String> get ids =>
      _prefs?.get(UserPreferences.liveTvRecentChannels) ?? const <String>[];

  /// Moves [channelId] to the front. Called from the one funnel every tune
  /// goes through, so zapping with the remote and picking from the guide both
  /// count, and neither has to remember to call it.
  static void remember(String channelId) {
    final prefs = _prefs;
    if (prefs == null || channelId.isEmpty) return;
    final current = prefs.get(UserPreferences.liveTvRecentChannels);
    if (current.isNotEmpty && current.first == channelId) return;
    final next = <String>[channelId];
    for (final id in current) {
      if (id == channelId) continue;
      next.add(id);
      if (next.length >= storedLimit) break;
    }
    unawaited(prefs.set(UserPreferences.liveTvRecentChannels, next));
  }

  /// Forgets everything. Nothing in the app calls this yet; it exists so the
  /// list can never become something a viewer cannot clear.
  static void clear() {
    final prefs = _prefs;
    if (prefs == null) return;
    unawaited(prefs.set(UserPreferences.liveTvRecentChannels, const <String>[]));
  }
}
