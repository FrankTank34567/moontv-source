import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../preference/preference_constants.dart';
import '../services/hidden_channels.dart';
import 'live_tv_guide_view_model.dart';

/// What Settings > Live TV > Channels edits: the whole lineup, hidden
/// channels included, with the household's show/hide choice and this
/// account's favorite star on each.
///
/// Separate from [LiveTvGuideViewModel] on purpose. The guide never holds a
/// hidden channel at all (it drops them as the lineup arrives), and this is
/// the one screen that has to list them so they can be brought back.
class ChannelLineupEditor extends ChangeNotifier {
  ChannelLineupEditor(
    this._client, {
    required this.canEditHidden,
    this.sortBy = ChannelSortBy.number,
  }) {
    HiddenChannels.ids.addListener(_onHiddenChanged);
  }

  final MediaServerClient _client;

  /// Whether this account may show and hide channels for the household. Only
  /// an administrator may ([HiddenChannels] says why); everyone else sees the
  /// switches read only. Favorites are every account's own.
  final bool canEditHidden;

  /// The guide's order, so a channel sits where the viewer expects it.
  final ChannelSortBy sortBy;

  List<GuideChannel> _channels = const [];
  final Map<String, bool> _favorites = {};
  bool _loading = false;
  bool _failed = false;
  bool _disposed = false;

  /// Every channel, hidden ones included, in guide order.
  List<GuideChannel> get channels => _channels;

  /// The channels the household can see, in guide order.
  List<GuideChannel> get shownChannels =>
      _channels.where((c) => !isHidden(c.id)).toList(growable: false);

  bool get isLoading => _loading;
  bool get failed => _failed;

  int get shownCount => _channels.where((c) => !isHidden(c.id)).length;

  bool isHidden(String channelId) => HiddenChannels.contains(channelId);

  bool isFavorite(String channelId) => _favorites[channelId] ?? false;

  Future<void> load() async {
    _loading = true;
    _failed = false;
    _notify();
    try {
      final response = await _client.liveTvApi.getChannels(
        sortBy: 'SortName',
        sortOrder: 'Ascending',
        fields: 'ImageTags,UserData,Tags',
        enableTotalRecordCount: false,
        userId: _client.userId,
      );
      final raws = ((response['Items'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList(growable: false);
      // The whole lineup, so it is also the freshest word on what is hidden.
      HiddenChannels.noteLineup(raws, client: _client);
      _channels = raws.map(GuideChannel.fromRawItem).toList()
        ..sort(LiveTvGuideViewModel.comparatorFor(sortBy));
      _favorites
        ..clear()
        ..addEntries(_channels.map((c) => MapEntry(c.id, c.isFavorite)));
    } catch (e) {
      debugPrint('MTV-CHANNELS lineup read failed: $e');
      _failed = true;
    } finally {
      _loading = false;
      _notify();
    }
  }

  /// Shows or hides [channelId] for the whole household. False when it could
  /// not be done (not allowed here, or the server said no), in which case
  /// nothing changed.
  Future<bool> setHidden(String channelId, bool hidden) async {
    if (!canEditHidden) return false;
    if (isHidden(channelId) == hidden) return true;
    try {
      await HiddenChannels.setHidden(_client, channelId, hidden);
      return true;
    } catch (e) {
      debugPrint(
        'MTV-CHANNELS could not ${hidden ? 'hide' : 'show'} '
        '$channelId: $e',
      );
      return false;
    }
  }

  /// This account's star on [channelId], the same call the guide makes.
  Future<bool> setFavorite(String channelId, bool favorite) async {
    final before = isFavorite(channelId);
    if (before == favorite) return true;
    _favorites[channelId] = favorite;
    _notify();
    try {
      if (favorite) {
        await _client.userLibraryApi.markFavorite(channelId);
      } else {
        await _client.userLibraryApi.unmarkFavorite(channelId);
      }
      return true;
    } catch (e) {
      debugPrint('MTV-CHANNELS could not change the star on $channelId: $e');
      _favorites[channelId] = before;
      _notify();
      return false;
    }
  }

  void _onHiddenChanged() => _notify();

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    HiddenChannels.ids.removeListener(_onHiddenChanged);
    super.dispose();
  }
}
