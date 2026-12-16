import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:playback_core/playback_core.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/mtv_probe.dart';
import '../../util/platform_detection.dart';

/// Owns the app's idle screensaver and the system idle timer (the wake lock).
///
/// THE WAKE LOCK RULE (the owner, 2026-09-25, "Apple's way"). Apple: "You should
/// set this property only if necessary and should be sure to reset it to
/// false when the need no longer exists. Most apps should let the system turn
/// off the screen when the idle timer elapses."
/// https://developer.apple.com/documentation/uikit/uiapplication/isidletimerdisabled
///
/// So the idle timer is disabled only while something plays (a film, a
/// recording, live TV, CALM!, a trailer, a game), and while the app's own
/// screensaver is either counting down to its configured start time or has
/// been on screen for less than [screensaverWakeCeiling]. After that the idle
/// timer is handed back to tvOS, which then runs its own screen saver and
/// sleeps on the household's normal schedule. A remote press or a new
/// playback takes the lock again. Before 2026-09-25 the screensaver
/// preference alone held the lock on every screen, so the box never slept
/// while the app was in front (audit finding A1).
class ScreensaverController {
  ScreensaverController(this._prefs, PlaybackManager playbackManager) {
    if (PlatformDetection.isTV) {
      _enabledCache = _prefs.get(UserPreferences.screensaverEnabled);
      _timeoutCache = _prefs.get(UserPreferences.screensaverTimeout);
      _playingSub = playbackManager.state.playingStream.listen(
        _onPlayingChanged,
      );
      _bufferingSub = playbackManager.state.bufferingStream.listen(
        _onBufferingChanged,
      );
      _positionSub = playbackManager.state.positionStream.listen(
        _onPosition,
      );
      _prefs.addListener(_onPrefsChanged);
      _restartIdleTimer();
    }
    visible.addListener(_onVisibleChanged);
    // Forced, so the first decision is both sent and logged even when it is
    // "leave the idle timer on".
    _refreshWakeLock(force: true);
  }

  final UserPreferences _prefs;

  final ValueNotifier<bool> visible = ValueNotifier(false);

  StreamSubscription<bool>? _playingSub;
  StreamSubscription<bool>? _bufferingSub;
  StreamSubscription<Duration>? _positionSub;
  Timer? _idleTimer;
  final Set<LogicalKeyboardKey> _consumedKeys = {};
  bool _enabledCache = false;
  ScreensaverTimeout _timeoutCache = ScreensaverTimeout.m5;
  bool _activityPaused = false;
  bool _playbackActive = false;
  bool _streamPlaying = false;

  /// A STREAM IS UP, not only "the engine says playing" (the owner, 2026-10-17:
  /// "The screen saver is turning on over content being watched", CALM!).
  ///
  /// The screensaver used to arm whenever the player's `playing` flag was
  /// false. On the Apple TV that flag is true only while the engine's state
  /// is exactly `playing`; a live stream that the engine reports as
  /// rebuffering or stalled while its picture still advances (CALM!'s 4K
  /// HEVC, and any live channel that skips) reads as not playing, so after
  /// the configured minutes of that the screensaver came up over a moving
  /// picture. The failure controller learned the same lesson (it trusts a
  /// moving position, `_sawGenuinePicture`). Buffering counts too: a stream
  /// that is filling is being watched, and a stream that never fills is the
  /// failure card's business ([failureTakeover]).
  bool _streamBuffering = false;

  /// The position moved within [positionActivityWindow]: a picture that
  /// advances is content being watched, whatever the state flags say.
  bool _positionMoving = false;
  Duration? _lastStreamPosition;
  Timer? _positionQuietTimer;

  /// How long after the last position change the stream still counts as
  /// moving. The native player reports four times a second.
  static const Duration positionActivityWindow = Duration(seconds: 10);
  bool _trailerActive = false;
  bool _wakeLockEnabled = false;

  /// How long the app's own screensaver may keep the Apple TV awake once it
  /// is on screen. The screensaver keeps drawing after this; it just stops
  /// holding the idle timer, so tvOS's own screen saver and "Sleep After"
  /// take over from there. tvOS does not let an app read "Sleep After", so
  /// this is a fixed ceiling rather than the system's value. One hour: the owner,
  /// 2026-09-25, asked how long after the screensaver starts the Apple TV may
  /// sleep, chose "1 hour" over the 30 minutes first proposed.
  static const Duration screensaverWakeCeiling = Duration(hours: 1);

  Timer? _wakeCeilingTimer;

  /// How long a playback failure card may stand before the screensaver
  /// takes the screen from it.
  ///
  /// the owner, 2026-09-27, OLED burn-in question 6: the failure card (signal
  /// lost, no internet, channel down, data limit) is a full-screen still
  /// picture with words, and the ordinary screensaver never came for it
  /// while the player still counted as playing, so a card that retried all
  /// night stood all night. Now, after this long with the card up and no
  /// key press, the screensaver comes up over it. The player goes on
  /// retrying underneath; any press dismisses the screensaver and shows the
  /// card again, and another five quiet minutes bring the screensaver back.
  /// If the stream comes back the card goes, and so does a screensaver that
  /// was only up because of it.
  ///
  /// Only when the screensaver is turned on in Settings: the household's
  /// choice to have none is respected here as everywhere else.
  static const Duration failureTakeover = Duration(minutes: 5);

  bool _failureShowing = false;
  Timer? _failureTimer;

  /// The screensaver is up because of a failure card, not because the app
  /// was idle; the playback state that would normally take it down (the
  /// player still counting as playing) must not.
  bool _failureHold = false;

  /// Whether the failure takeover clock is running (test hook).
  @visibleForTesting
  bool get failureTakeoverArmed => _failureTimer?.isActive == true;

  /// Told by the failure card (PlaybackFailureOverlay) when it appears and
  /// when it goes. See [failureTakeover].
  void setFailureCardShowing(bool showing) {
    if (_failureShowing == showing) return;
    _failureShowing = showing;
    if (showing) {
      // The idle clock stops: a card over a live stream being reopened is
      // timed by the takeover alone.
      _idleTimer?.cancel();
      _idleTimer = null;
      _restartFailureTimer();
      return;
    }
    _failureTimer?.cancel();
    _failureTimer = null;
    if (_failureHold) {
      _failureHold = false;
      // The stream is back (or the viewer left): a screensaver that was only
      // up for the card goes with it, unless the app is idle in its own
      // right, in which case it simply stays.
      if (visible.value && !_armed) visible.value = false;
    }
    // The idle clock starts again from now if nothing is playing.
    if (_armed && !visible.value) _restartIdleTimer();
  }

  bool get _failureArmed =>
      PlatformDetection.isTV &&
      _enabledCache &&
      _failureShowing &&
      !_activityPaused;

  void _restartFailureTimer() {
    _failureTimer?.cancel();
    _failureTimer = null;
    if (!_failureArmed || visible.value) return;
    _failureTimer = Timer(failureTakeover, () {
      _failureTimer = null;
      if (!_failureArmed || visible.value) return;
      mtvProbe('MTV-IDLE screensaver reason=failure-card '
          'after=${failureTakeover.inMinutes}m');
      _failureHold = true;
      visible.value = true;
    });
  }

  /// True once the visible screensaver has used up [screensaverWakeCeiling].
  /// Cleared by a remote press, a dismissal or the start of playback.
  bool _idleWakeSpent = false;
  String _wakeReason = 'start';

  /// The diagnostic test remote's hold (`/awake?on=1`, 2026-11-21, the owner: keep
  /// the televisions awake and under control for the night's proofs): the
  /// idle timer stays off while the app is in front, whatever is on screen.
  /// Only the test remote sets it, and the test remote exists only in
  /// diagnostic builds (debug_remote_server.dart's compile-time conditions),
  /// so a real build never holds a television awake this way. Not persisted:
  /// a relaunch or the real build going back over the diag one releases it.
  bool _debugHoldAwake = false;

  bool get debugHoldAwake => _debugHoldAwake;

  set debugHoldAwake(bool value) {
    if (_debugHoldAwake == value) return;
    _debugHoldAwake = value;
    _refreshWakeLock();
  }

  /// Whether the app currently asks for the system idle timer to be off.
  @visibleForTesting
  bool get idleTimerDisabled => _wakeLockEnabled;

  /// The reason given with the last idle timer change, as logged.
  @visibleForTesting
  String get idleTimerReason => _wakeReason;

  bool get activityPaused => _activityPaused;

  set activityPaused(bool value) {
    if (_activityPaused == value) return;
    _activityPaused = value;
    _refreshWakeLock();
    _onStateChanged();
  }

  void setPlaybackActive(bool value) {
    if (_playbackActive == value) return;
    _playbackActive = value;
    if (value) _idleWakeSpent = false;
    // Forced: a native game session writes the idle timer itself when it
    // tears down, so the value is sent again on every change rather than
    // trusting the cached one.
    _refreshWakeLock(force: true);
    // Behind Home the film's playing and pausing must not restart the idle
    // clock (see [setStreamBehindMenus]).
    if (_streamBehindMenus) return;
    _onStateChanged();
  }

  void setMediaBarTrailerActive(bool value) {
    if (_trailerActive == value) return;
    _trailerActive = value;
    if (value) _idleWakeSpent = false;
    _refreshWakeLock();
    _onStateChanged();
  }

  /// A STREAM BEHIND MENUS IS NOT BEING WATCHED (the owner, 2026-10-17: the last
  /// channel plays behind Home after a cold start, silently).
  ///
  /// The channel behind Home moves, so by the 10-17 rule above it would read
  /// as content being watched and the screensaver would never come over an
  /// idle Home. It is not watched: it is dimmed, silent and behind the rows.
  /// So while the live host says it is behind menus, the stream counts for
  /// nothing, here and for the idle timer: the household's own presses on
  /// Home are the only activity, the screensaver comes after the usual quiet
  /// minutes ([UserPreferences.screensaverTimeout]), and with the screensaver
  /// switched off tvOS sleeps the box on its own schedule. The host gives the
  /// channel up when the screensaver comes (its tuner and data are not spent
  /// on an empty room), so a press afterwards finds Home on its own ground.
  /// Going to the picture (Back, Play) ends it: then it is watched.
  bool _streamBehindMenus = false;

  /// Whether the stream counts for nothing now (test hook).
  @visibleForTesting
  bool get streamBehindMenus => _streamBehindMenus;

  /// Told by a player host while what it plays is behind Home (the live
  /// host's channel, the film host's film).
  ///
  /// Cleared when the viewer goes to the picture (then it is watched), when
  /// something else is chosen to play, and once the channel has been let go.
  /// Clearing it starts the movement window afresh (a picture the viewer now
  /// watches moves again within a quarter of a second), and it never takes
  /// down a screensaver that is up: one that came over an idle Home stays
  /// until a press, though the channel behind it is still winding down.
  void setStreamBehindMenus(bool value) {
    if (_streamBehindMenus == value) return;
    _streamBehindMenus = value;
    mtvProbe('MTV-IDLE stream behind-menus=$value');
    if (!value) {
      _positionQuietTimer?.cancel();
      _positionQuietTimer = null;
      _positionMoving = false;
      _lastStreamPosition = null;
    }
    _refreshWakeLock();
    if (!value && visible.value) return;
    _onStateChanged();
  }

  bool get _streamActive =>
      !_streamBehindMenus &&
      (_streamPlaying || _streamBuffering || _positionMoving);

  /// The idle screensaver's clock runs only with nothing playing, filling or
  /// moving, and no failure card up: while a live stream is being reopened
  /// behind the card, [failureTakeover] is the only clock (the owner, 2026-09-27).
  bool get _armed =>
      PlatformDetection.isTV &&
      _enabledCache &&
      !_activityPaused &&
      // A film's host says "playback active" while it plays; behind Home
      // that is not being watched either.
      (!_playbackActive || _streamBehindMenus) &&
      !_streamActive &&
      !_failureShowing &&
      !_trailerActive;

  void notifyInteraction() {
    if (!PlatformDetection.isTV || visible.value) return;
    if (_failureShowing) _restartFailureTimer();
    if (_idleWakeSpent) {
      _idleWakeSpent = false;
      _refreshWakeLock();
    }
    if (_armed) {
      _restartIdleTimer();
    } else {
      _idleTimer?.cancel();
    }
  }

  void dismiss() {
    final spent = _idleWakeSpent;
    _idleWakeSpent = false;
    _failureHold = false;
    if (visible.value) {
      visible.value = false;
    } else if (spent) {
      _refreshWakeLock();
    }
    _restartIdleTimer();
    if (_failureShowing) _restartFailureTimer();
  }

  bool dismissIfVisible() {
    if (!visible.value) return false;
    dismiss();
    return true;
  }

  bool handleKeyEvent(KeyEvent event) {
    if (!visible.value) {
      if (event is KeyDownEvent) {
        notifyInteraction();
      }
      return false;
    }
    if (event is KeyDownEvent || event is KeyRepeatEvent) {
      _consumedKeys.add(event.logicalKey);
      dismiss();
      return true;
    }
    return _consumedKeys.remove(event.logicalKey);
  }

  void _onPlayingChanged(bool playing) {
    if (_streamPlaying == playing) return;
    _streamPlaying = playing;
    if (playing) _idleWakeSpent = false;
    _streamActivityChanged();
  }

  void _onBufferingChanged(bool buffering) {
    if (_streamBuffering == buffering) return;
    _streamBuffering = buffering;
    _streamActivityChanged();
  }

  void _onPosition(Duration position) {
    final last = _lastStreamPosition;
    _lastStreamPosition = position;
    if (last == null || last == position) return;
    _positionQuietTimer?.cancel();
    _positionQuietTimer = Timer(positionActivityWindow, () {
      _positionQuietTimer = null;
      if (!_positionMoving) return;
      _positionMoving = false;
      _streamActivityChanged();
    });
    if (_positionMoving) return;
    _positionMoving = true;
    _streamActivityChanged();
  }

  bool _lastLoggedStreamActive = false;

  void _streamActivityChanged() {
    final active = _streamActive;
    if (active != _lastLoggedStreamActive) {
      _lastLoggedStreamActive = active;
      mtvProbe('MTV-IDLE stream active=$active playing=$_streamPlaying '
          'buffering=$_streamBuffering moving=$_positionMoving');
    }
    // Behind menus the stream counts for nothing: its flags coming and going
    // must not restart the idle clock either, or a stream that rebuffers
    // would hold the screensaver off for ever.
    if (_streamBehindMenus) return;
    _refreshWakeLock();
    _onStateChanged();
  }

  void _onPrefsChanged() {
    final enabled = _prefs.get(UserPreferences.screensaverEnabled);
    final timeout = _prefs.get(UserPreferences.screensaverTimeout);
    if (enabled == _enabledCache && timeout == _timeoutCache) return;
    _enabledCache = enabled;
    _timeoutCache = timeout;
    _refreshWakeLock();
    _onStateChanged();
  }

  void _onStateChanged() {
    if (!PlatformDetection.isTV) return;
    // The failure clock has its own conditions (see [failureTakeover]):
    // background or the screensaver switched off stop it, and coming back
    // starts it again.
    if (_failureShowing && !visible.value) {
      if (!_failureArmed) {
        _failureTimer?.cancel();
        _failureTimer = null;
      } else if (_failureTimer == null) {
        _restartFailureTimer();
      }
    }
    if (!_armed) {
      _idleTimer?.cancel();
      if (visible.value && !_failureHold) {
        visible.value = false;
      }
      return;
    }
    if (!visible.value) {
      _restartIdleTimer();
    }
  }

  void _restartIdleTimer() {
    _idleTimer?.cancel();
    if (!_armed) return;
    _idleTimer = Timer(Duration(minutes: _timeoutCache.minutes), () {
      if (_armed && !visible.value) {
        visible.value = true;
      }
    });
  }

  void _onVisibleChanged() {
    _wakeCeilingTimer?.cancel();
    _wakeCeilingTimer = null;
    if (visible.value) {
      _wakeCeilingTimer = Timer(screensaverWakeCeiling, () {
        _wakeCeilingTimer = null;
        if (!visible.value) return;
        _idleWakeSpent = true;
        _refreshWakeLock();
      });
    } else {
      _idleWakeSpent = false;
    }
    refreshWakeLock();
  }

  static const _systemChannel = MethodChannel('moonfin/appletv_system');

  Future<void> _setWakeLockEnabled(bool enabled) async {
    try {
      if (PlatformDetection.isAppleTV) {
        await _systemChannel.invokeMethod('setIdleTimerDisabled', enabled);
      } else if (enabled) {
        await WakelockPlus.enable();
      } else {
        await WakelockPlus.disable();
      }
    } catch (_) {}
  }

  /// Decides the idle timer and says why, in the words the log uses.
  (bool, String) _wakeDecision() {
    if (_activityPaused) return (false, 'background');
    if (_debugHoldAwake) return (true, 'test-remote-hold');
    if (_playbackActive && !_streamBehindMenus) return (true, 'playback');
    if (_streamPlaying && !_streamBehindMenus) return (true, 'stream-playing');
    if (_streamActive) return (true, 'stream-active');
    if (_trailerActive) return (true, 'trailer');
    if (_idleWakeSpent) return (false, 'screensaver-ceiling');
    if (visible.value) return (true, 'screensaver-visible');
    if (PlatformDetection.isTV && _enabledCache) {
      return (true, 'screensaver-countdown');
    }
    return (false, 'nothing-playing');
  }

  void _refreshWakeLock({bool force = false}) {
    final (shouldEnable, reason) = _wakeDecision();
    if (_wakeLockEnabled == shouldEnable && !force) {
      return;
    }
    mtvProbe('MTV-IDLE disabled=$shouldEnable reason=$reason');
    _wakeLockEnabled = shouldEnable;
    _wakeReason = reason;
    unawaited(_setWakeLockEnabled(shouldEnable));
  }

  void refreshWakeLock() {
    _refreshWakeLock(force: true);
  }

  void dispose() {
    visible.removeListener(_onVisibleChanged);
    _playingSub?.cancel();
    _bufferingSub?.cancel();
    _positionSub?.cancel();
    _positionQuietTimer?.cancel();
    _idleTimer?.cancel();
    _wakeCeilingTimer?.cancel();
    _failureTimer?.cancel();
    _prefs.removeListener(_onPrefsChanged);
    if (_wakeLockEnabled) {
      mtvProbe('MTV-IDLE disabled=false reason=dispose');
    }
    _wakeLockEnabled = false;
    _wakeReason = 'dispose';
    unawaited(_setWakeLockEnabled(false));
  }
}
