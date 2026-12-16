/// The Sound choice on live television: which speakers of a multichannel
/// soundtrack play.
///
/// WHY. A broadcaster can put two languages into ONE 5.1 service, one in the
/// front pair and one in the centre (measured 2026-10-04; the class is any
/// station whose second-language feed is patched into the main service).
/// Every decoder plays every channel of a service, so the viewer hears both
/// at once and no soundtrack choice can part them. The server listens and
/// says which speakers carry the household's language
/// (`GET /UnifiedSearch/LiveSound/{channelId}`, the server scripts
/// the design notes section 14); the player routes
/// them (AetherEngine `SpeakerGroupMode`). the owner, 2026-10-05: Automatic by
/// default, a manual choice lasts the program.
///
/// What the viewer reads is in [LiveSoundWords]: plain words, no language
/// names (what the server heard is never shown as fact), no "5.1", nothing
/// about the server, the station or the player (rule 13). American spelling
/// (one word per thing, 2026-09-26): "Center", where the design wrote
/// "Centre".
///
/// When the server has no such route (404) or does not answer, the sound is
/// Standard and the row still offers the choice; a choice made then holds on
/// this TV until the program ends.
library;

import 'dart:async';

import 'package:server_core/server_core.dart';

import 'live_audio_track.dart';

/// The instruction the player is given (the engine's `SpeakerGroupMode`).
enum LiveSoundMode {
  standard,
  front,
  centre,
  surround;

  /// The server's and the player's spelling.
  String get wire => name;

  /// Anything unknown, empty or `automatic` is [standard]: an instruction
  /// the app does not know never silences a speaker.
  static LiveSoundMode fromWire(Object? raw) {
    switch (raw?.toString().trim().toLowerCase()) {
      case 'front':
        return LiveSoundMode.front;
      case 'centre':
      case 'center':
        return LiveSoundMode.centre;
      case 'surround':
        return LiveSoundMode.surround;
      default:
        return LiveSoundMode.standard;
    }
  }
}

/// A row of the Sound list, in its order.
enum LiveSoundChoice {
  automatic,
  standard,
  front,
  centre;

  /// The instruction a manual row asks for; null for [automatic].
  LiveSoundMode? get mode => switch (this) {
        LiveSoundChoice.automatic => null,
        LiveSoundChoice.standard => LiveSoundMode.standard,
        LiveSoundChoice.front => LiveSoundMode.front,
        LiveSoundChoice.centre => LiveSoundMode.centre,
      };

  /// The row showing a manual [mode], or null for one the list does not
  /// offer (`surround`, which only Automatic can choose).
  static LiveSoundChoice? forManual(LiveSoundMode mode) => switch (mode) {
        LiveSoundMode.standard => LiveSoundChoice.standard,
        LiveSoundMode.front => LiveSoundChoice.front,
        LiveSoundMode.centre => LiveSoundChoice.centre,
        LiveSoundMode.surround => null,
      };
}

/// The words on the television (MIXED-LANGUAGE-AUDIO-2026-10-05 section 6).
abstract final class LiveSoundWords {
  static const String sound = 'Sound';
  static const String automatic = 'Automatic';
  static const String standard = 'Standard';
  static const String frontOnly = 'Front speakers only';
  static const String centreOnly = 'Center speaker only';

  /// Under the list, for the viewer who hears two voices.
  static const String help =
      'If you hear two languages at once, try Front speakers only or Center '
      'speaker only.';

  static String row(LiveSoundChoice choice) => switch (choice) {
        LiveSoundChoice.automatic => automatic,
        LiveSoundChoice.standard => standard,
        LiveSoundChoice.front => frontOnly,
        LiveSoundChoice.centre => centreOnly,
      };

  /// "front speakers", for the Automatic line and the status.
  static String speakers(LiveSoundMode mode) => switch (mode) {
        LiveSoundMode.standard => 'standard',
        LiveSoundMode.front => 'front speakers',
        LiveSoundMode.centre => 'center speaker',
        LiveSoundMode.surround => 'rear speakers',
      };

  /// What Automatic is doing, under its row: "Automatic: front speakers".
  /// Null while it plays the soundtrack as it is (nothing to say).
  static String? automaticDoing(LiveSoundMode mode) =>
      mode == LiveSoundMode.standard ? null : '$automatic: ${speakers(mode)}';

  /// The one line shown over the picture when Automatic changes the sound:
  /// "Sound: front speakers (automatic)".
  static String status(LiveSoundMode mode) =>
      '$sound: ${speakers(mode)} (automatic)';

  /// The Sound row's detail line in the Audio list: what is playing now.
  static String current(LiveSoundChoice choice, LiveSoundMode mode) =>
      choice == LiveSoundChoice.automatic
          ? (automaticDoing(mode) ?? automatic)
          : row(choice);
}

/// Whether the Sound row is offered: on a live channel (not a recording
/// opened from Recordings, which gets clean tracks of its own from the
/// server), while the soundtrack playing has a centre speaker. On stereo
/// there is nothing to choose.
bool liveSoundRowOffered({
  required List<LiveAudioTrack> tracks,
  required int? playingTrackId,
  required bool isRecording,
}) {
  if (isRecording) return false;
  final playing = liveAudioTrackPlaying(tracks, playingTrackId);
  return playing?.hasCentre ?? false;
}

/// The track playing: the one the player named, or the only one there is.
LiveAudioTrack? liveAudioTrackPlaying(
  List<LiveAudioTrack> tracks,
  int? playingTrackId,
) {
  for (final t in tracks) {
    if (t.id == playingTrackId) return t;
  }
  return tracks.length == 1 ? tracks.single : null;
}

/// Whether the drawer row carries an Audio control: a soundtrack choice
/// (more than one) or the Sound row.
bool liveAudioControlOffered({
  required List<LiveAudioTrack> tracks,
  required int? playingTrackId,
  required bool isRecording,
}) =>
    tracks.length > 1 ||
    liveSoundRowOffered(
      tracks: tracks,
      playingTrackId: playingTrackId,
      isRecording: isRecording,
    );

/// What changed when a [LiveSoundSession] moved the sound.
class LiveSoundChange {
  const LiveSoundChange({
    required this.previous,
    required this.mode,
    required this.automatic,
  });

  final LiveSoundMode previous;
  final LiveSoundMode mode;

  /// The change came from Automatic (the server's instruction), not from a
  /// choice the viewer made: the moment for the one-line status.
  final bool automatic;
}

typedef LiveSoundTimerFactory = Timer Function(
  Duration delay,
  void Function() callback,
);

/// The viewer's manual choice, as this TV holds it.
class _Manual {
  _Manual(this.mode, this.until, {required this.setAt});
  final LiveSoundMode mode;
  DateTime until;
  final DateTime setAt;

  /// The server took it (a POST answered with source `manual`).
  bool confirmed = false;
}

/// One channel's Sound state while it is tuned: asks the server at tune time
/// and every `pollSeconds` while a soundtrack with a centre speaker plays,
/// holds the viewer's choice for the program, and tells the player whenever
/// the instruction changes ([apply]).
///
/// Order of authority: a manual choice the server holds for this channel
/// (made on any TV in the house); else this TV's own choice while it lasts
/// (the server may not have the route, or it may not have answered yet);
/// else the server's Automatic instruction; else Standard.
class LiveSoundSession {
  LiveSoundSession({
    required this.channelId,
    required LiveSoundApi? Function() api,
    required void Function(LiveSoundMode mode) apply,
    void Function(LiveSoundChange change)? onChanged,
    String? Function()? appLanguage,
    DateTime? Function()? programmeEndUtc,
    String? Function()? programmeId,
    DateTime Function()? clock,
    LiveSoundTimerFactory? timer,
    void Function(String line)? log,
  })  : _api = api,
        _apply = apply,
        _onChanged = onChanged,
        _appLanguage = appLanguage ?? (() => null),
        _programmeEndUtc = programmeEndUtc ?? (() => null),
        _programmeId = programmeId ?? (() => null),
        _clock = clock ?? DateTime.now,
        _timer = timer ?? Timer.new,
        _log = log ?? ((_) {});

  final String channelId;
  final LiveSoundApi? Function() _api;
  final void Function(LiveSoundMode mode) _apply;
  final void Function(LiveSoundChange change)? _onChanged;
  final String? Function() _appLanguage;
  final DateTime? Function() _programmeEndUtc;
  final String? Function() _programmeId;
  final DateTime Function() _clock;
  final LiveSoundTimerFactory _timer;
  final void Function(String line) _log;

  /// How often to ask when the server has not said (no route, no answer).
  static const Duration defaultPoll = Duration(seconds: 60);

  /// The server's own grace after a program's end (LiveSoundController).
  static const Duration graceAfterEnd = Duration(minutes: 15);

  /// A choice with no known program end lasts this long (the server's rule).
  static const Duration noGuideLifetime = Duration(hours: 2);

  LiveSoundReading? _reading;
  _Manual? _manual;
  Timer? _next;
  bool _active = false;
  bool _disposed = false;
  bool _asking = false;
  LiveSoundMode _applied = LiveSoundMode.standard;

  /// The last good answer, or null (no route, no answer yet).
  LiveSoundReading? get reading => _reading;

  /// Polling while a soundtrack with a centre speaker plays.
  bool get isActive => _active;

  /// The instruction in force.
  LiveSoundMode get mode {
    final reading = _reading;
    if (reading != null && reading.isManual) {
      return LiveSoundMode.fromWire(reading.mode);
    }
    final manual = _liveManual;
    if (manual != null) return manual.mode;
    return LiveSoundMode.fromWire(reading?.mode);
  }

  /// The row the Sound list marks.
  LiveSoundChoice? get choice {
    final reading = _reading;
    if (reading != null && reading.isManual) {
      return LiveSoundChoice.forManual(LiveSoundMode.fromWire(reading.mode));
    }
    final manual = _liveManual;
    if (manual != null) return LiveSoundChoice.forManual(manual.mode);
    return LiveSoundChoice.automatic;
  }

  /// The delay before the next question.
  Duration get pollInterval {
    final seconds = _reading?.pollSeconds;
    if (seconds == null) return defaultPoll;
    return Duration(seconds: seconds.clamp(15, 600));
  }

  _Manual? get _liveManual {
    final manual = _manual;
    if (manual == null) return null;
    if (!_clock().toUtc().isBefore(manual.until)) return null;
    return manual;
  }

  /// A soundtrack with a centre speaker started playing (or the channel was
  /// tuned on one): ask now, then every [pollInterval].
  void resume() {
    if (_disposed || _active) return;
    _active = true;
    unawaited(poll());
  }

  /// The soundtrack playing has no centre speaker: stop asking. The choice
  /// is kept for when one plays again on this channel.
  void pause() {
    if (!_active) return;
    _active = false;
    _next?.cancel();
    _next = null;
  }

  void dispose() {
    _disposed = true;
    pause();
  }

  /// Asks the server once and schedules the next question. A 404 or no
  /// answer leaves the last good answer standing only until it would have
  /// been asked again; after that the sound is Standard (or the viewer's own
  /// choice while it lasts).
  Future<void> poll() async {
    if (_disposed || _asking) return;
    _asking = true;
    final before = mode;
    try {
      final api = _api();
      if (api == null) {
        _reading = null;
      } else {
        try {
          _take(await api.liveSound(channelId, appLanguage: _appLanguage()));
        } catch (e) {
          _log('MTV-SOUND ask channel=$channelId failed: ${_short(e)}');
          _reading = null;
        }
      }
    } finally {
      _asking = false;
    }
    if (_disposed) return;
    _expire();
    _settle(before, automatic: true);
    _schedule();
  }

  void _take(LiveSoundReading reading) {
    _reading = reading;
    final manual = _manual;
    // A choice the server had taken and no longer holds was cleared on
    // another TV, or lapsed there: this TV lets it go too.
    if (manual != null && manual.confirmed && !reading.isManual) {
      _manual = null;
    }
  }

  void _expire() {
    if (_manual != null && _liveManual == null) {
      _log('MTV-SOUND manual lapsed channel=$channelId');
      _manual = null;
    }
  }

  void _schedule() {
    _next?.cancel();
    _next = null;
    if (!_active || _disposed) return;
    var delay = pollInterval;
    // Wake at the end of the viewer's choice if that comes first, so the
    // program's end puts Automatic back without waiting a whole poll.
    final manual = _manual;
    if (manual != null) {
      final left = manual.until.difference(_clock().toUtc());
      if (left > Duration.zero && left < delay) delay = left;
    }
    _next = _timer(delay, () => unawaited(poll()));
  }

  /// Tells the player when the instruction changed, and the host why.
  void _settle(LiveSoundMode before, {required bool automatic}) {
    final now = mode;
    if (now != _applied) {
      _applied = now;
      _log('MTV-SOUND apply channel=$channelId mode=${now.wire} '
          'source=${_reading?.source ?? (_manual != null ? 'local' : '-')}');
      _apply(now);
    }
    if (now != before) {
      _onChanged?.call(LiveSoundChange(
        previous: before,
        mode: now,
        automatic: automatic && choice == LiveSoundChoice.automatic,
      ));
    }
  }

  /// The player reopened the stream (it starts every load at Standard):
  /// tell it again what is in force.
  void reapply() {
    _applied = LiveSoundMode.standard;
    final now = mode;
    if (now != LiveSoundMode.standard) {
      _applied = now;
      _apply(now);
    }
  }

  /// The viewer picked a row. Automatic clears this TV's choice and the
  /// house's (DELETE); any other row holds for the program on now, on this
  /// TV at once and on every TV once the server takes it (POST).
  Future<void> choose(LiveSoundChoice row) async {
    if (_disposed) return;
    final before = mode;
    final api = _api();
    final wanted = row.mode;
    if (wanted == null) {
      _manual = null;
      // The house's choice goes too. With the server there, its answer is
      // Automatic's instruction and is applied once, with no step through
      // Standard on the way; with no server, Automatic is Standard.
      if (_reading?.isManual ?? false) _reading = null;
      if (api != null) {
        try {
          _take(await api.clearLiveSound(channelId, appLanguage: _appLanguage()));
        } catch (e) {
          _log('MTV-SOUND clear channel=$channelId failed: ${_short(e)}');
        }
        if (_disposed) return;
      }
      // A change Automatic makes here is Automatic's: it gets the status.
      _settle(before, automatic: true);
      _schedule();
      return;
    }
    final now = _clock().toUtc();
    final end = _programmeEndUtc()?.toUtc();
    final until = end != null && end.isAfter(now)
        ? end.add(graceAfterEnd)
        : now.add(noGuideLifetime);
    final manual = _Manual(wanted, until, setAt: now);
    _manual = manual;
    // This TV's choice wins over whatever the house had until the server
    // answers with the new one.
    if (_reading?.isManual ?? false) _reading = null;
    _settle(before, automatic: false);
    if (api != null) {
      final asked = mode;
      try {
        final answer = await api.setLiveSound(
          channelId,
          wanted.wire,
          programmeId: _programmeId(),
          appLanguage: _appLanguage(),
        );
        if (_disposed) return;
        if (identical(_manual, manual) && answer.isManual) {
          manual.confirmed = true;
          final serverUntil = answer.manualUntilUtc;
          if (serverUntil != null && serverUntil.isAfter(now)) {
            manual.until = serverUntil;
          }
        }
        _reading = answer;
      } catch (e) {
        _log('MTV-SOUND choose channel=$channelId mode=${wanted.wire} '
            'not saved: ${_short(e)}');
      }
      if (_disposed) return;
      _settle(asked, automatic: false);
    }
    _schedule();
  }

  static String _short(Object e) {
    final s = e.toString().replaceAll('\n', ' ');
    return s.length > 120 ? s.substring(0, 120) : s;
  }
}
