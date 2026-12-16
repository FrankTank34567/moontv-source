import 'package:flutter/foundation.dart';

import '../util/mtv_probe.dart';

/// WHO HOLDS THE ENGINE'S SOUND DOWN, AND FOR HOW LONG.
///
/// The Apple TV has one engine (`AppleTvBackend` is a singleton) and every
/// programme plays through it, so a volume one programme leaves in it is the
/// next one's: a source opens at the volume the engine holds (the `volume`
/// on `setSource`, which the native side gives the AVPlayer route and the
/// software route alike). The hosts used to write a mute into it (Home over
/// the picture, the age limit's card, two pictures giving the sound to the
/// small picture) and had to remember to write the full volume back on every
/// way out. Each way out that forgot was a programme with no sound.
///
/// the owner, 2026-11-10 21:08 local time: Home opened over N.5 at volume 0, then the
/// stack under Home was replaced (a give-up left by an earlier channel made
/// it plain Home), so the channel's host was disposed without ever closing
/// its panel. That build wrote the sound back on dispose only for the launch
/// host, and the recording chosen next opened at 0 and played with no sound.
///
/// So a mute is a HOLD, and it belongs to the programme it was made for:
///
///  * the host playing the programme makes it ([request] under [full]),
///    with a test of whether that programme is still its own (`owns`: the
///    host is mounted and has not been taken over);
///  * it ends when the host says so ([release], or [request] at [full]),
///    and whatever the host forgets, it ends the moment the programme is no
///    longer the host's: the next source the engine opens asks [openLevel],
///    and a hold whose owner has gone ends there, so a new programme never
///    inherits a menu's mute;
///  * a release is the owner's alone: a host leaving late can never un-mute
///    the hold the programme after it has made since (the age limit's card
///    on the channel chosen from Home, while the old channel's stop was
///    still waiting on the server).
class EngineVolume {
  EngineVolume._();

  /// The app's one engine, the app's one record of who holds its sound.
  static final EngineVolume instance = EngineVolume._();

  /// The engine's full volume (`AppleTvBackend.setVolume` is 0 to 100).
  static const double full = 100;

  _Hold? _hold;

  /// The level held now, or null when nothing holds the sound down. A hold
  /// whose programme has ended is not counted (and ends here).
  double? get heldLevel {
    _dropIfOrphaned('read');
    return _hold?.level;
  }

  /// Whether [owner] holds the sound now.
  bool isHeldBy(Object owner) {
    _dropIfOrphaned('read');
    return identical(_hold?.owner, owner);
  }

  /// [owner] wants its programme at [level] (0 to [full]). Under [full] it
  /// is a hold, standing for as long as [owns] says the programme is still
  /// [owner]'s; [full] ends [owner]'s hold.
  ///
  /// Returns the level to write into the engine, or null when there is
  /// nothing to write: [owner] asked for full sound while another
  /// programme's hold stands, or for a mute when [owns] already says its
  /// programme is over.
  double? request(
    Object owner,
    double level, {
    required bool Function() owns,
  }) {
    final clamped = level.clamp(0.0, full).toDouble();
    if (clamped < full) {
      // A mute for a programme that is already over is never held: a late
      // answer in a host that was taken over (its age check, say) would
      // otherwise silence the programme that took over, until its next open
      // (review 2026-11-11).
      if (!_stillOwned(owns)) {
        mtvProbe('MTV-VOL mute refused level=${clamped.round()}: '
            'its program is over');
        return null;
      }
      _hold = _Hold(owner, clamped, owns);
      return clamped;
    }
    _dropIfOrphaned('request');
    final hold = _hold;
    if (hold != null && !identical(hold.owner, owner)) return null;
    _hold = null;
    return full;
  }

  /// [owner]'s programme is over, or its sound is its own again: its hold
  /// ends. Returns [full] when [owner] held the sound (the caller writes
  /// it), null when it held nothing or another programme holds it now.
  double? release(Object owner, {required String why}) {
    final hold = _hold;
    if (hold == null || !identical(hold.owner, owner)) return null;
    _hold = null;
    mtvProbe('MTV-VOL hold ended why=$why level=${hold.level.round()}');
    return full;
  }

  /// For a source the engine is about to open: the level it opens at, or
  /// null to keep the engine's own (the viewer's, as last set). A hold whose
  /// programme has ended ends here and the source opens at [full]; a hold
  /// whose programme goes on (its own reopen, a channel change under the age
  /// limit's card) is the level it opens at.
  double? openLevel() {
    if (_dropIfOrphaned('open')) return full;
    return _hold?.level;
  }

  static bool _stillOwned(bool Function() owns) {
    try {
      return owns();
    } catch (_) {
      return false;
    }
  }

  bool _dropIfOrphaned(String at) {
    final hold = _hold;
    if (hold == null) return false;
    if (_stillOwned(hold.owns)) return false;
    _hold = null;
    mtvProbe('MTV-VOL hold dropped at=$at level=${hold.level.round()}: '
        'its program is over');
    return true;
  }

  @visibleForTesting
  void debugReset() => _hold = null;
}

class _Hold {
  _Hold(this.owner, this.level, this.owns);

  final Object owner;
  final double level;
  final bool Function() owns;
}
