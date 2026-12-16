import '../models/live_buffer_models.dart';

/// The hidden buffer recording behind CALM! over live TV (TODO #67;
/// the server scripts the design notes sections 2 and
/// 9, packages S1 and A1).
///
/// While a viewer stays on a channel with "Calm on live TV too" on, the
/// house records it out of sight (the buffer), so a break can be found and
/// replaced and the programme put back at the frame it resumed.
///
/// A SEPARATE interface for the reason `RecentlyDeletedApi` is one: test
/// fakes `implements UnifiedSearchApi` directly, and a new member there
/// stops every one of them compiling. Callers ask `is LiveBufferApi`.
///
/// NEVER AN ERROR THE VIEWER SEES. A server without the routes (no plugin,
/// an older plugin, a site with the switch off) answers 404 or 503, which
/// [LiveBufferAnswer.fromJson] reads as a refusal; a network failure throws
/// and the caller reads that as a refusal too. Either way the channel plays
/// as plain live TV, as it did before any of this existed.
abstract class LiveBufferApi {
  /// `POST /UnifiedSearch/LiveBuffer/Start {ChannelId}`: the viewer has
  /// stayed on [channelId]. 200 names the buffer (a recording item); 202 is
  /// "being made", with a request id for [liveBufferRequest]; 403/404/409/503
  /// are refusals (caps reached, site switch off, internet buffers off at
  /// this site, no tuner stream to join).
  Future<LiveBufferAnswer> startLiveBuffer(String channelId);

  /// `GET /UnifiedSearch/LiveBuffer/Requests/{id}` for a 202.
  Future<LiveBufferAnswer> liveBufferRequest(String requestId);

  /// `POST /UnifiedSearch/LiveBuffer/Stop {ChannelId, ItemId}`: the viewer
  /// left the channel. The server keeps the buffer for its grace (20 s) in
  /// case they come straight back, and ends it once no session plays it, so
  /// this is a courtesy: a lost stop costs nothing but that grace.
  Future<void> stopLiveBuffer({required String channelId, String? itemId});

  /// `GET /UnifiedSearch/LiveBuffer`: the buffers the house holds now, for
  /// every device, so a buffer another television asked for is hidden here
  /// too (it is a recording item until it is deleted).
  Future<List<LiveBufferEntry>> liveBuffers();
}

/// The same routes asked as ANOTHER device of this television: the small
/// picture's or a grid picture's own session (`<device>-small-picture`,
/// `-grid-<n>`; secondary_live_session.dart). The house keeps a buffer while
/// the device that asked for it plays its channel, and lets a device go the
/// moment its session plays another channel; the big picture's session
/// plays the big channel, so a buffer for a picture beside it is asked for,
/// kept alive and stopped under that picture's own device id (CALM! over
/// live TV with several pictures, the owner 2026-11-23). A separate interface for
/// the reason [LiveBufferApi] is one.
abstract class LiveBufferDeviceApi {
  Future<LiveBufferAnswer> startLiveBufferAs(
    String channelId, {
    required String sessionDeviceId,
  });

  Future<LiveBufferAnswer> liveBufferRequestAs(
    String requestId, {
    required String sessionDeviceId,
  });

  Future<void> stopLiveBufferAs({
    required String channelId,
    String? itemId,
    required String sessionDeviceId,
  });
}


/// `GET /UnifiedSearch/LiveBuffer/{itemId}/ByteAt?t=` (the server scripts
/// the design notes section 11b, 2026-11-25): where in
/// a held buffer's file the keyframe at or before [t] (seconds into the
/// buffer, the app's recording axis) begins. Null for anything but a usable
/// 200 (404, 409 "not indexed yet", 503, a network failure): the caller then
/// keeps its size-ratio estimate. A separate interface for the reason
/// [LiveBufferApi] is one.
abstract class LiveBufferIndexApi {
  Future<LiveBufferByteAt?> liveBufferByteAt(String itemId, Duration t);
}
