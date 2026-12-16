/// What happens when the viewer picks an Apple TV in the system AirPlay sheet
/// on an iPhone or iPad (the owner 2026-11-06: "The iPhone App needs an AirPlay
/// button during playback so that the picture can be sent to Apple TVs").
///
/// THE TRAP. AirPlay video is not a copy of the phone's picture: AVPlayer
/// hands the item's URL to the Apple TV, which fetches it for itself. The
/// app's engine serves the phone's player local HLS on 127.0.0.1, which no
/// other device can reach, and an antenna channel decoded in software has no
/// player URL at all; a remote mount carries its credentials in request
/// headers the Apple TV never sees. So nothing the engine is playing can go
/// over AirPlay as it stands (the engine's own player has external playback
/// off), and the picture reaches the television one way only: the item is
/// resolved AGAIN on the server with the AirPlay receiver's profile (HLS,
/// H.264 or HEVC, AAC; an antenna MPEG-2 channel is transcoded), the token
/// goes in the URL, and a player of the app's own plays that URL on the
/// picked route, from the same place (films and recordings keep their
/// position; a live channel joins at live).
///
/// AWAY FROM HOME the server is reached through the app's own tunnel, which
/// lives inside this phone: the Apple TV cannot reach the server through it.
/// Round 19 (the owner 2026-11-07: "shouldn't it find a way to pass through the
/// iPhone to the Apple TV"): when the phone has a Wi-Fi address, the phone
/// itself serves the stream to the receiver and fetches it through the
/// tunnel (airplay_relay_rules.dart). With no Wi-Fi address (cellular only,
/// a VPN alone) nothing the receiver could reach exists: the viewer is told
/// so in plain words, and that Screen Mirroring from Control Center still
/// shows the phone's picture.
///
/// Pure: no widgets, no services, so the rule is testable as it stands.
enum AirPlayHandOff {
  /// Resolve on the server for the receiver and hand the URL over.
  handOff,

  /// Resolve on the server at a size the tunnel can carry and hand the
  /// receiver the phone's own relay address.
  relay,

  /// The Apple TV cannot reach the server from here and the phone has no
  /// address it could reach either: say so, keep playing on the phone (the
  /// sound still goes to the picked route).
  awayFromHome,

  /// A downloaded item plays from the phone's own storage, which the
  /// television cannot fetch: say so.
  notFromThisPhone,
}

/// Where the phone reaches the server, as the app's tunnel reports it.
enum ServerReach {
  /// The home Wi-Fi, dialled directly: the Apple TV is on the same network.
  home,

  /// Through the tunnel: only this phone can reach the server.
  tunnel,

  /// Not yet decided, or the tunnel is not in use (a plain LAN address).
  unknown,
}

/// [relayPossible]: the phone has a Wi-Fi address a receiver could reach
/// (AirPlayRelayHost.addressNow). Only asked about through the tunnel; at
/// home the server's own address is handed over as before.
AirPlayHandOff decideAirPlayHandOff({
  required bool offline,
  required ServerReach reach,
  bool relayPossible = false,
}) {
  if (offline) return AirPlayHandOff.notFromThisPhone;
  if (reach == ServerReach.tunnel) {
    return relayPossible ? AirPlayHandOff.relay : AirPlayHandOff.awayFromHome;
  }
  // Home, or no tunnel in the picture: the server address the app holds is
  // one the Apple TV can reach too.
  return AirPlayHandOff.handOff;
}

/// The words when a hand-off through the relay never started (the native
/// 20 s watchdog, `handOffFailed`): with [relayRequests] zero the receiver
/// never reached the phone at all (a network that keeps devices apart, or a
/// receiver joined peer to peer with no route to the phone's Wi-Fi
/// address); otherwise it reached the phone and the stream did not come.
enum AirPlayRelayFailure { receiverNeverReachedPhone, streamDidNotStart }

AirPlayRelayFailure relayFailureFor({required int relayRequests}) =>
    relayRequests == 0
        ? AirPlayRelayFailure.receiverNeverReachedPhone
        : AirPlayRelayFailure.streamDidNotStart;
