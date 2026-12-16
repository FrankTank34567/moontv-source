/// House sync's player for the TV's live host
/// (`appletv_livetv_overlay_host_screen.dart`; the server scripts
/// the design notes sections 3 and 5).
///
/// Built from the host's own getters and moves, so the host's hooks stay a
/// few lines each (marked `HOUSE SYNC` there). The axis of a live channel is
/// the house's CALM! buffer (t seconds into its file): exact once the host
/// plays the file itself, the host's estimate (what is written less how far
/// behind the channel's edge) while it plays the channel's own stream. With
/// no buffer the axis is "behind live" ([HouseAxis.edge]).
library;

import 'dart:async';

import 'house_sync_calm.dart';
import 'house_sync_models.dart';
import 'house_sync_player.dart';

class LiveHostHousePlayer implements HouseSyncPlayer {
  LiveHostHousePlayer({
    required this.localMs,
    required this.contentOf,
    required this.bufferPlace,
    required this.bufferPlaceExact,
    required this.recordingPlace,
    required this.channelBehind,
    required this.onBufferFile,
    required this.bufferHeld,
    required this.playingOf,
    required this.busyOf,
    required this.inCalmOf,
    required this.slowBox,
    required this.setPlayingTo,
    required this.seekBy,
    required this.reopenIntoBuffer,
    required this.askBufferNow,
    required this.holdFor,
    required this.setVolumeMuted,
    required this.enterCalm,
    required this.exitCalm,
    required this.following,
    this.edgeSlack,
  });

  /// How long the channel's source leaves its live edge standing between
  /// deliveries ([HousePlace.slackMs] on [HouseAxis.edge]); null or zero
  /// for a channel that delivers evenly.
  final Duration Function()? edgeSlack;

  final int Function() localMs;
  final HouseContent? Function() contentOf;

  /// The viewer's place on the buffer's axis (the mixin's own reading).
  /// NEGATIVE while the viewer is further behind on the channel's own stream
  /// than the buffer reaches: before the file's start, a place the group's
  /// axis does not hold ([HouseSyncController] puts the screen on it).
  final Duration? Function() bufferPlace;
  final bool Function() bufferPlaceExact;

  /// A recording opened in this host: its own axis.
  final Duration? Function() recordingPlace;

  /// How far behind the channel's own live edge, on its own stream.
  final Duration? Function() channelBehind;

  /// The host plays the buffer's file itself (not the channel's stream).
  final bool Function() onBufferFile;

  /// A buffer is held for this channel (its item is known).
  final bool Function() bufferHeld;

  final bool Function() playingOf;
  final bool Function() busyOf;
  final bool Function() inCalmOf;

  @override
  final bool slowBox;

  /// Play or pause the host the viewer's way, without Unpause Rewind.
  final Future<void> Function(bool playing) setPlayingTo;

  /// A relative move on the engine's own axis (the backend's seek; outside
  /// its ring that is the host's reopen).
  final Future<void> Function(Duration delta) seekBy;

  /// From the channel's own stream into the buffer's file at a place.
  final Future<void> Function(Duration to) reopenIntoBuffer;

  /// Ask for the channel's buffer now (no 20 s dwell).
  final void Function() askBufferNow;

  /// Hold the engine still for a moment, then play.
  final Future<void> Function(Duration d) holdFor;
  final Future<void> Function(bool muted) setVolumeMuted;
  final bool Function({required Duration start, Duration? end, required Duration from}) enterCalm;
  final void Function(Duration? returnTo, {required bool live}) exitCalm;
  final void Function(bool following) following;

  int _busyUntil = 0;
  int? _askedAt;

  @override
  HouseContent? get content => contentOf();

  @override
  HousePlace? placeOn(HouseAxis axis) {
    final now = localMs();
    switch (axis) {
      case HouseAxis.buffer:
        final p = bufferPlace();
        return p == null
            ? null
            : HousePlace(posMs: p.inMilliseconds, atLocalMs: now, exact: bufferPlaceExact());
      case HouseAxis.edge:
        final b = channelBehind();
        if (b == null) return null;
        final slack = edgeSlack?.call() ?? Duration.zero;
        return HousePlace(
          posMs: b.inMilliseconds,
          atLocalMs: now,
          exact: false,
          slackMs: slack > Duration.zero ? slack.inMilliseconds : 0,
        );
      case HouseAxis.item:
        final p = recordingPlace();
        return p == null ? null : HousePlace(posMs: p.inMilliseconds, atLocalMs: now);
    }
  }

  @override
  bool get playing => playingOf();

  @override
  bool get busy => localMs() < _busyUntil || busyOf();

  @override
  bool get inCalm => inCalmOf();

  @override
  int? get durationMs => null;

  @override
  bool get smoothRate => false;

  @override
  bool get canCalmOverLive => true;

  @override
  Future<void> setPlaying(bool p) => setPlayingTo(p);

  @override
  Future<void> moveTo(HouseAxis axis, int posMs, {String? bufferId}) async {
    final target = Duration(milliseconds: posMs);
    switch (axis) {
      case HouseAxis.buffer:
        if (onBufferFile()) {
          final here = bufferPlace();
          if (here == null) return;
          _busyUntil = localMs() + 1500;
          await seekBy(target - here);
          return;
        }
        if (bufferHeld()) {
          // From the channel's own stream into the house's file, the reopen
          // every CALM! return makes.
          _busyUntil = localMs() + 4000;
          await reopenIntoBuffer(target);
          return;
        }
        // No buffer yet: ask for it at once, at most every 10 s; until it
        // comes this screen follows only play and pause.
        final now = localMs();
        if (_askedAt == null || now - _askedAt! > 10000) {
          _askedAt = now;
          askBufferNow();
        }
      case HouseAxis.edge:
        final behind = channelBehind();
        if (behind == null) return;
        _busyUntil = localMs() + 1500;
        // Further behind than asked: forward by the difference.
        await seekBy(behind - target);
      case HouseAxis.item:
        final here = recordingPlace();
        if (here == null) return;
        _busyUntil = localMs() + 1500;
        await seekBy(target - here);
    }
  }

  @override
  Future<void> hold(int ms) => holdFor(Duration(milliseconds: ms));

  @override
  Future<void> nudgeRate(double rate, int forMs) async {}

  @override
  Future<void> setMuted(bool muted) => setVolumeMuted(muted);

  @override
  Future<void> calmEnter(HouseCalmStep step) async {
    final here = bufferPlace();
    final from = here == null
        ? Duration(milliseconds: step.fromMs)
        : (here.isNegative ? Duration.zero : here);
    enterCalm(
      start: Duration(milliseconds: step.startMs),
      end: step.endMs == null ? null : Duration(milliseconds: step.endMs!),
      from: from,
    );
  }

  @override
  Future<void> calmExit(int? returnMs, {required bool live}) async {
    _busyUntil = localMs() + 3000;
    exitCalm(returnMs == null ? null : Duration(milliseconds: returnMs), live: live);
  }

  @override
  void setFollowing(bool f) => following(f);
}
