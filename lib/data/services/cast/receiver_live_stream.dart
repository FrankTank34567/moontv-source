import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../../playback/live_stream_lease.dart';
import '../../../playback/live_stream_open_journal.dart';

/// The live stream behind one hand-off to another screen (AirPlay, a DLNA
/// renderer), written down and closed like every other live open the app
/// makes (review 2026-11-11, finding 3).
///
/// A hand-off resolves the channel through the plugin's own resolver, for
/// the receiver's device profile and the item's own server, and the server
/// auto-opens a live stream for that answer. Before this nothing wrote that
/// open down, nothing held it and nothing closed it: each live hand-off left
/// one consumer on the server (an antenna tuner held until the server's own
/// sweep, an internet channel copying for nobody). Now:
///  * the open is written in [LiveStreamOpenJournal] before its request
///    goes out, so a kill leaves a close for the next launch;
///  * the answer is held by [LiveStreamLease.holdForReceiver], so the
///    household's count of channels in use is honest;
///  * [end] (stop, the receiver gone, a new hand-off, a failed one) sends
///    its one close.
class ReceiverLiveStream {
  ReceiverLiveStream({
    LiveStreamLease? Function()? lease,
    LiveStreamOpenJournal? Function()? journal,
  })  : _lease = lease ?? _registered<LiveStreamLease>,
        _journal = journal ?? _registered<LiveStreamOpenJournal>;

  static T? _registered<T extends Object>() {
    final getIt = GetIt.instance;
    return getIt.isRegistered<T>() ? getIt<T>() : null;
  }

  final LiveStreamLease? Function() _lease;
  final LiveStreamOpenJournal? Function() _journal;

  LiveStreamLeaseHandle? _handle;

  /// The live stream id of the current hand-off, null when there is none.
  String? get liveStreamId => _handle?.liveStreamId;

  /// Runs [open] (the hand-off's resolve) for [item]. For a live channel the
  /// open is written down first and its answer held until [end]; anything
  /// else is passed straight through. The last hand-off's stream is ended
  /// first: a new hand-off replaces it.
  Future<StreamResolutionResult> resolve(
    dynamic item,
    Future<StreamResolutionResult> Function() open,
  ) async {
    await end();
    if (!MediaStreamResolver.isLiveTvChannel(item)) return open();
    final channelId = MediaStreamResolver.extractItemId(item);
    final channelName = _nameOf(item);
    final journal = _journal();
    int? ticket;
    if (journal != null) {
      try {
        ticket = await journal.begin(
          channelId: channelId,
          channelName: channelName,
        );
      } catch (_) {
        // Writing it down must never be the thing that stops a hand-off.
      }
    }
    final StreamResolutionResult resolution;
    try {
      resolution = await open();
    } catch (_) {
      if (ticket != null) await journal!.abandoned(ticket);
      rethrow;
    }
    if (ticket != null) await journal!.opened(ticket, resolution.liveStreamId);
    _handle = _lease()?.holdForReceiver(
      channelId: channelId,
      channelName: channelName,
      resolution: resolution,
    );
    return resolution;
  }

  /// The hand-off is over: its live stream, if it opened one, is closed.
  /// Idempotent.
  Future<void> end() async {
    final handle = _handle;
    _handle = null;
    if (handle == null) return;
    try {
      await handle.release();
    } catch (_) {}
  }

  static String _nameOf(dynamic item) {
    try {
      if (item is Map) return (item['Name'] ?? '').toString();
      return ((item as dynamic).name ?? '').toString();
    } catch (_) {
      return '';
    }
  }
}
