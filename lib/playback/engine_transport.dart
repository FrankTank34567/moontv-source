/// What a player backend tells a live host about the stream it has open,
/// beyond the common [PlayerBackend] contract: the engine's own soundtracks
/// and the rewind window. The Apple TV's backend has always told its live
/// host these (appletv_backend.dart); since 2026-11-01 the iPhone and iPad
/// backend (aether_backend.dart) tells its live player the same things over
/// the same wire, so both offer the same Audio list and the same Live,
/// Start over and Back 10 s.
library;

import 'package:flutter/foundation.dart';

import 'appletv_backend.dart' show LiveWindowInfo;
import 'live_audio_track.dart';
import 'transport_scan.dart';

/// The engine's soundtracks for the stream playing and the Sound choice.
abstract interface class EngineSoundtracks {
  /// Every soundtrack the engine found, in its order; empty until it has read
  /// the programme map.
  List<LiveAudioTrack> get engineAudioTracks;

  /// The player's number for the soundtrack playing, or null.
  int? get engineAudioTrackId;

  /// The Sound choice in force (`standard`, `front`, `centre`, `surround`).
  String get engineSound;

  /// Plays soundtrack [index] (the player's own number, [LiveAudioTrack.id]).
  Future<void> setAudioTrack(int index);

  /// The Sound choice (lib/playback/live_sound.dart).
  Future<void> setSpeakerGroupMode(String mode);
}

/// The live window and the transport over it.
abstract interface class EngineLiveTransport {
  /// The engine's view of a live session's window; null off live.
  ValueListenable<LiveWindowInfo?> get liveWindow;

  /// Stepped rewind and fast forward ([TransportScanner]).
  TransportScanner get scanner;

  /// Back to the live edge.
  Future<void> seekToLiveEdge();
}
