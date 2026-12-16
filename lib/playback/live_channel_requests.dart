import 'package:flutter/foundation.dart';

/// What a guide is asking the live player underneath it to do.
enum LiveChannelRequestKind {
  /// The viewer chose a channel: tune it and close the guide.
  select,

  /// Focus has rested on a channel row for about a second: tune it as a
  /// preview while the guide stays up. The player ignores a dwell on the
  /// channel already playing.
  dwell,
}

@immutable
class LiveChannelRequest {
  const LiveChannelRequest(this.kind, this.channelId, this.sequence);
  final LiveChannelRequestKind kind;
  final String channelId;

  /// Monotonic, so two identical requests in a row still both notify.
  final int sequence;

  @override
  String toString() => 'LiveChannelRequest(${kind.name} $channelId #$sequence)';
}

/// One-way channel from a guide to the live player host that is alive under
/// it. Exists so the unified guide, when it is a translucent route over the
/// player, can hand a selection or a hover-dwell to the host that already owns
/// the picture instead of pushing a fresh player route (which re-tunes even
/// the channel already playing). The host listens while mounted and applies
/// every request through its one-tune-in-flight path, releasing the outgoing
/// stream before acquiring the next, so a dwell never costs a second tuner.
///
/// Nothing here knows about widgets, files or routes: a guide calls [select]
/// or [dwell]; whichever live host is mounted acts on it. With no host mounted
/// a request is simply not consumed, and the guide keeps its existing
/// pop-with-id behaviour for that case.
class LiveChannelRequests {
  LiveChannelRequests._();

  static final ValueNotifier<LiveChannelRequest?> latest =
      ValueNotifier<LiveChannelRequest?>(null);

  /// True while a live player host is mounted and listening, so a guide can
  /// decide between handing over and popping with the id.
  static final ValueNotifier<bool> hostMounted = ValueNotifier<bool>(false);

  static int _sequence = 0;

  static void select(String channelId) =>
      latest.value = LiveChannelRequest(
        LiveChannelRequestKind.select,
        channelId,
        ++_sequence,
      );

  static void dwell(String channelId) =>
      latest.value = LiveChannelRequest(
        LiveChannelRequestKind.dwell,
        channelId,
        ++_sequence,
      );
}
