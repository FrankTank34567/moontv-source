/// House sync's player over the app's [PlaybackManager]: the iPhone and iPad
/// players, and the base of the TV's film and recording host
/// (the server scripts the design notes section 3).
///
/// Live TV on a phone: when the group plays the house's CALM! buffer, the
/// phone plays that buffer item as a recording at the group's place (its
/// session keeps the buffer alive, and the plugin counts it as a viewer of
/// the channel); with no buffer it plays the channel and follows only pause
/// and play ("edge", loosely). A phone has no CALM! over live: a live break
/// mutes it (the owner 2026-11-26).
library;

import 'dart:async';

import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';
import 'house_sync_calm.dart';
import 'house_sync_models.dart';
import 'house_sync_player.dart';

/// Whether [raw] is a CALM! buffer item (its `MoonTvBufferStart` stamp, or
/// the `MoonTvBuffer` mark).
bool houseIsBufferItem(Map<String, dynamic> raw) {
  final ids = raw['ProviderIds'];
  if (ids is! Map) return false;
  return ids['MoonTvBufferStart'] != null ||
      ids['MoonTvBuffer'] == '1' ||
      ids['moontvbufferstart'] != null;
}

/// What [item] is, as house sync names it; null for nothing to sync.
HouseContent? houseContentOfItem(Object? item) {
  if (item is! AggregatedItem) return null;
  final raw = item.rawData;
  final type = raw['Type'] as String? ?? '';
  final title = item.name;
  if (type == 'TvChannel' || type == 'LiveTvChannel') {
    return HouseContent(
      live: true,
      channelId: item.id,
      axis: HouseAxis.edge,
      title: title,
    );
  }
  if (houseIsBufferItem(raw)) {
    final ch = raw['ChannelId']?.toString();
    if (ch == null || ch.isEmpty) return null;
    return HouseContent(
      live: true,
      channelId: ch,
      bufferId: item.id,
      axis: HouseAxis.buffer,
      title: raw['ChannelName'] as String? ?? title,
    );
  }
  if (type == 'Audio' || type == 'MusicAlbum' || type == 'AudioBook') return null;
  return HouseContent(live: false, itemId: item.id, title: title);
}

class PlaybackManagerHousePlayer implements HouseSyncPlayer {
  PlaybackManagerHousePlayer(
    this.manager, {
    required this.localMs,
    this.openBuffer,
    this.slowBox = false,
    this.inCalmOf,
    this.busyOf,
    this.calmExitOf,
  }) {
    _posSub = manager.state.positionStream.listen((p) {
      _pos = p;
      _posAt = localMs();
    });
  }

  final PlaybackManager manager;
  final int Function() localMs;

  /// Opens the group's buffer item at a place (a phone joining a live sync
  /// that has one).
  final Future<void> Function(String bufferId, int posMs)? openBuffer;

  @override
  final bool slowBox;

  /// The TV's film and recording host: its own CALM! clip is up.
  final bool Function()? inCalmOf;

  /// The host is scanning, landing or showing its failure card.
  final bool Function()? busyOf;

  /// The host leaves its CALM! break to [returnMs] (a recording's break left
  /// early on another screen).
  final Future<void> Function(int returnMs)? calmExitOf;

  StreamSubscription<Duration>? _posSub;
  Duration _pos = Duration.zero;
  int? _posAt;
  bool _muted = false;
  bool _holding = false;
  int _busyUntil = 0;
  Timer? _rateTimer;

  void dispose() {
    _posSub?.cancel();
    _rateTimer?.cancel();
  }

  @override
  HouseContent? get content => houseContentOfItem(manager.queueService.currentItem);

  @override
  HousePlace? placeOn(HouseAxis axis) {
    final c = content;
    if (c == null) return null;
    switch (axis) {
      case HouseAxis.edge:
        // A channel's own stream on a phone: taken as at live.
        return c.axis == HouseAxis.edge
            ? HousePlace(posMs: 0, atLocalMs: localMs(), exact: false)
            : null;
      case HouseAxis.buffer:
        if (c.axis != HouseAxis.buffer) return null;
        return _here();
      case HouseAxis.item:
        if (c.live) return null;
        return _here();
    }
  }

  HousePlace? _here() {
    final at = _posAt;
    final pos = manager.state.position;
    if (at == null) return HousePlace(posMs: pos.inMilliseconds, atLocalMs: localMs());
    return HousePlace(posMs: _pos.inMilliseconds, atLocalMs: at);
  }

  @override
  bool get playing => manager.state.isPlaying || _holding;

  @override
  bool get busy =>
      manager.state.isBuffering ||
      localMs() < _busyUntil ||
      (busyOf?.call() ?? false);

  @override
  bool get inCalm => inCalmOf?.call() ?? false;

  @override
  int? get durationMs {
    final d = manager.state.duration;
    return d > Duration.zero ? d.inMilliseconds : null;
  }

  @override
  bool get smoothRate => manager.backend?.supportsSmoothRateChange ?? false;

  @override
  bool get canCalmOverLive => false;

  @override
  Future<void> setPlaying(bool play) async {
    if (play) {
      await manager.resume();
    } else {
      await manager.pause();
    }
  }

  @override
  Future<void> moveTo(HouseAxis axis, int posMs, {String? bufferId}) async {
    final c = content;
    _busyUntil = localMs() + 1500;
    if (axis == HouseAxis.buffer &&
        (c?.axis != HouseAxis.buffer ||
            HouseContent.norm(c?.bufferId) != HouseContent.norm(bufferId))) {
      if (bufferId != null) await openGroupBuffer(bufferId, posMs);
      return;
    }
    if (axis == HouseAxis.edge) return;
    await manager.seekTo(Duration(milliseconds: posMs));
  }

  /// A phone joining a live sync on another axis: the buffer item, if any.
  Future<void> openGroupBuffer(String bufferId, int posMs) async {
    final open = openBuffer;
    if (open == null) return;
    _busyUntil = localMs() + 4000;
    await open(bufferId, posMs);
  }

  @override
  Future<void> hold(int ms) async {
    _holding = true;
    try {
      await manager.pause();
      await Future<void>.delayed(Duration(milliseconds: ms));
      await manager.resume();
    } finally {
      _holding = false;
    }
  }

  @override
  Future<void> nudgeRate(double rate, int forMs) async {
    _rateTimer?.cancel();
    await manager.setPlaybackSpeed(rate);
    _rateTimer = Timer(Duration(milliseconds: forMs), () {
      unawaited(manager.setPlaybackSpeed(1.0));
    });
  }

  @override
  Future<void> setMuted(bool muted) async {
    if (muted == _muted) return;
    _muted = muted;
    await manager.backend?.setVolume(muted ? 0 : 100);
  }

  @override
  Future<void> calmEnter(HouseCalmStep step) async {}

  @override
  Future<void> calmExit(int? returnMs, {required bool live}) async {
    final exit = calmExitOf;
    if (exit != null && returnMs != null && inCalm) {
      _busyUntil = localMs() + 2000;
      await exit(returnMs);
      return;
    }
    if (returnMs != null && !live) {
      await moveTo(content?.axis ?? HouseAxis.item, returnMs,
          bufferId: content?.bufferId);
    }
  }

  @override
  void setFollowing(bool following) {}
}
