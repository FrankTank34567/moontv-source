/// Subtitles while the sound is muted.
///
/// the owner, 2026-09-24: "Implement a switch in subtitles for the subtitles on
/// when muted feature." Apple TV's own player has "Show When Muted" (Apple TV
/// User Guide, "Change subtitle settings on Apple TV 4K", tvOS 27: subtitles
/// come on "when volume is muted or turned all the way down"), which a
/// third-party app cannot read, so the app offers its own switch: Settings,
/// Subtitles, "Subtitles when muted" ([UserPreferences.subtitlesWhenMuted]).
///
/// Off by default, unlike "Show subtitles after skipping back": the box's
/// only mute signal (`AVAudioSession.outputVolume` at 0, see
/// `lib/playback/system_mute.dart`) has not yet been seen to move when the
/// television is muted, so the switch is the household's to try once a test
/// shows it works. 2026-09-25, the owner: "Just wire the feature and leave a note
/// to test it."
///
/// The rule, in [update] (level-triggered: the host calls it whenever
/// anything it depends on may have changed, including every position tick):
/// - Muted, the switch on, subtitles off and some to show: they come on
///   ([MutedSubtitleAction.turnOn]); the host picks which the way a skip back
///   does (`skipBackSubtitleChoice`, the viewer's usual language).
/// - Unmuted, or the switch turned off, while they are on because of this:
///   they go off ([MutedSubtitleAction.turnOff]).
/// - Subtitles already on when the sound goes (the viewer's own, the item's
///   default, the system's always-on captions, or a skip back's): nothing,
///   now or on unmute. A viewer with subtitles on is never overridden.
/// - The viewer choosing subtitles while muted ([viewerChose]): theirs
///   stands. Turned on, they stay on after unmute; turned off, they are not
///   put back until the sound has come back and gone again.
/// - A new item or channel ([itemChanged]): the old stream took its
///   subtitles with it; while still muted the new one gets them in turn.
/// - A skip back's subtitles ending while muted ([takeOver]): they stay, as
///   this rule's, and go off on unmute.
class MutedSubtitles {
  bool _showing = false;
  bool _declined = false;

  /// True while subtitles are on because the sound is muted.
  bool get isShowing => _showing;

  /// Whether [update] could turn subtitles on right now, so a host only works
  /// out the tracks (and whether any are on) when the answer can matter.
  bool wouldTurnOn({required bool muted, required bool enabled}) =>
      muted && enabled && !_showing && !_declined;

  MutedSubtitleAction update({
    required bool muted,
    required bool enabled,
    required bool subtitlesOn,
    required bool hasSubtitles,
  }) {
    if (!muted) _declined = false;
    if (_showing) {
      if (muted && enabled) return MutedSubtitleAction.none;
      _showing = false;
      return MutedSubtitleAction.turnOff;
    }
    if (!wouldTurnOn(muted: muted, enabled: enabled) ||
        subtitlesOn ||
        !hasSubtitles) {
      return MutedSubtitleAction.none;
    }
    _showing = true;
    return MutedSubtitleAction.turnOn;
  }

  /// The viewer chose subtitles (on, off, another track). Whatever they
  /// chose stands: nothing is turned off on unmute, and nothing is turned on
  /// again until the sound has come back.
  void viewerChose() {
    _showing = false;
    _declined = true;
  }

  /// Another item or channel: the stream, and the subtitles on it, are gone.
  /// Answers whether they were showing, so the host can drop what it holds.
  bool itemChanged() {
    final was = _showing;
    _showing = false;
    return was;
  }

  /// A skip back's subtitles are about to go off. Answers true when they
  /// should stay on as this rule's instead (muted, the switch on, and the
  /// viewer has not said otherwise); the host then keeps them.
  bool takeOver({required bool muted, required bool enabled}) {
    if (!wouldTurnOn(muted: muted, enabled: enabled)) return false;
    _showing = true;
    return true;
  }
}

enum MutedSubtitleAction { none, turnOn, turnOff }
