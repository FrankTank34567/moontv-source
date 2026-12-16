import 'dart:async';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import '../models/aggregated_item.dart';
import 'theme_audio_player.dart';

/// THE THEME PLAYS AT MOST TWICE (the owner 2026-11-30: "let's have the theme
/// music only play twice before stopping on anything"). Every screen that
/// plays a theme goes through [playForItem], so the rule lives here: with
/// "Loop theme music" on, the song plays through twice and fades out at the
/// end of the second time ([maxPlays]); off, once, with the same fade. Then
/// it stays silent while the viewer stays with that theme ([_cappedThemeId]):
/// a show's Series, Season and Episode pages share one theme, so a theme
/// that has had its plays on the Series page stays quiet on the Season page
/// too (review of 9411f2f00, Low). A different theme starts the count again,
/// and so does coming back after the detail pages were left. The length is the song's own
/// RunTimeTicks from the server; a song that gives none is played once.
class ThemeMusicService implements AudioOwnable {
  final MediaServerClient _client;
  final UserPreferences _prefs;
  final PlaybackManager _playbackManager;
  final PlaybackArbiter _audioArbiter;

  ThemeAudioPlayer? _player;
  String? _currentThemeSourceId;
  Timer? _fadeTimer;
  Completer<void>? _fadeCompleter;
  double _targetVolume = 0.0;
  final Set<Object> _activeDetailScreens = {};
  bool _fadingOut = false;
  bool _externalAudioActive = false;
  bool _playSuppressed = false;
  int _playGeneration = 0;
  StreamSubscription<bool>? _mainPlaybackSub;
  AppLifecycleListener? _lifecycleListener;
  final ThemeAudioPlayer Function() _newPlayer;

  /// Ends the theme with the fade after its last play ([maxPlays]).
  Timer? _capTimer;

  /// The theme's source (the show for a season or an episode, else the item
  /// itself) that has had its plays: silent while any page of it asks.
  String? _cappedThemeId;

  /// True while the end-of-plays fade runs.
  bool _capFading = false;

  /// How many times through a theme plays with "Loop theme music" on.
  static const int maxPlays = 2;

  static const _fadeDurationMs = 2000;
  static const _fadeStepMs = 50;
  static const _validTypes = {'Series', 'Movie', 'Season', 'Episode', 'BoxSet'};

  ThemeMusicService(
    this._client,
    this._prefs,
    this._playbackManager,
    this._audioArbiter, {
    @visibleForTesting ThemeAudioPlayer Function()? newPlayer,
  }) : _newPlayer = newPlayer ?? ThemeAudioPlayer.create {
    _audioArbiter.register(this);
    _mainPlaybackSub = _playbackManager.state.playingStream.listen((isPlaying) {
      if (isPlaying) {
        fadeOutAndStop();
      }
    });
    // Stop immediately when backgrounded. fadeOutAndStop defers the real stop to
    // a fade timer that is frozen while the app is suspended, so the player
    // would otherwise keep sounding. 'inactive' is excluded so a desktop window
    // losing focus does not kill the theme.
    _lifecycleListener = AppLifecycleListener(
      onStateChange: (state) {
        if (state == AppLifecycleState.paused ||
            state == AppLifecycleState.hidden ||
            state == AppLifecycleState.detached) {
          stop();
        }
      },
    );
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.themeMusic;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) {
    // The crossfade is for one ambient sound giving way to another, like a
    // trailer reveal. Main playback awaits this revoke before it can start,
    // and holding it for the two second fade delayed every first play.
    if (reason == RevokeReason.ambientHandoff) {
      return fadeOutAndStop();
    }
    stop();
    return Future.value();
  }

  void registerDetailScreen(Object token) {
    _activeDetailScreens.add(token);
  }

  void unregisterDetailScreen(Object token) {
    _activeDetailScreens.remove(token);
    if (_activeDetailScreens.isEmpty) {
      // The pages are left: coming back to the same show plays it again.
      _cappedThemeId = null;
      if (_player != null) {
        fadeOutAndStop();
      } else {
        stop();
      }
    }
  }

  void setExternalAudioActive(bool active) {
    if (_externalAudioActive == active) return;
    _externalAudioActive = active;
    if (active) {
      fadeOutAndStop();
    }
  }

  Future<void> playForItem(AggregatedItem item) async {
    if (!_prefs.get(UserPreferences.themeMusicEnabled)) return;
    final activeItem = _playbackManager.queueService.currentItem;
    if (activeItem != null) return;
    if (_playbackManager.state.isPlaying) return;
    if (_externalAudioActive) return;
    if (_playSuppressed) return;
    if (!_validTypes.contains(item.type)) {
      fadeOutAndStop();
      return;
    }
    final themeItemId =
        (item.type == 'Episode' || item.type == 'Season') &&
            item.seriesId != null
        ? item.seriesId!
        : item.id;

    // Its plays are done: silent while the viewer stays with this theme, on
    // whichever of the show's pages. The cap is the theme's, not the page's:
    // charged to the item that started the song, it let the theme carried
    // from a Series page onto its Season page play twice more there.
    if (_cappedThemeId == themeItemId) return;
    _cappedThemeId = null;

    if (_currentThemeSourceId == themeItemId && _player != null && _capFading) {
      // Another item with the same theme while its plays are ending: it
      // starts again, counted afresh.
      stop();
    } else if (_currentThemeSourceId == themeItemId && _player != null) {
      if (_fadingOut) {
        _fadeTimer?.cancel();
        _fadeTimer = null;
        _fadingOut = false;
        if (_fadeCompleter != null && !_fadeCompleter!.isCompleted) {
          _fadeCompleter!.complete();
        }
        _fadeIn(_playGeneration);
      }
      return;
    }

    stop();
    final generation = ++_playGeneration;
    _currentThemeSourceId = themeItemId;

    ThemeAudioPlayer? localPlayer;
    try {
      final data = await _client.itemsApi.getThemeMedia(themeItemId);
      if (generation != _playGeneration || _activeDetailScreens.isEmpty) return;

      final songsResult = data['ThemeSongsResult'] as Map<String, dynamic>?;
      final songs =
          (songsResult?['Items'] as List?)?.cast<Map<String, dynamic>>() ?? [];
      if (songs.isEmpty) return;

      final song = songs[Random().nextInt(songs.length)];
      final songId = song['Id']?.toString() ?? '';
      final url = _buildAudioUrl(songId);
      final ticks = song['RunTimeTicks'];
      final length = ticks is num && ticks > 0
          ? Duration(microseconds: ticks ~/ 10)
          : null;

      _targetVolume = _prefs.get(UserPreferences.themeMusicVolume) / 100.0;

      // Ask the arbiter for permission to play. This will revoke existing previews if any.
      await _audioArbiter.acquire(AudioProducer.themeMusic);
      if (generation != _playGeneration ||
          _activeDetailScreens.isEmpty ||
          _externalAudioActive) {
        return;
      }

      localPlayer = _newPlayer();
      _player = localPlayer;

      await localPlayer.setVolume(0);
      if (generation != _playGeneration || _activeDetailScreens.isEmpty) {
        await _safeDispose(localPlayer);
        return;
      }

      // A song of unknown length cannot be counted: it plays once.
      final loop = _prefs.get(UserPreferences.themeMusicLoop) && length != null;
      await localPlayer.open(url, loop: loop);
      if (generation != _playGeneration || _activeDetailScreens.isEmpty) {
        await _safeDispose(localPlayer);
        return;
      }

      _fadeIn(generation);
      if (length != null) {
        final fade = const Duration(milliseconds: _fadeDurationMs);
        final total = length * (loop ? maxPlays : 1);
        final at = total > fade ? total - fade : Duration.zero;
        _capTimer?.cancel();
        _capTimer = Timer(at, () {
          if (generation != _playGeneration || _player != localPlayer) return;
          _cappedThemeId = themeItemId;
          _capFading = true;
          unawaited(fadeOutAndStop());
        });
      }
    } catch (_) {
      if (localPlayer != null &&
          (generation != _playGeneration || _player != localPlayer || _activeDetailScreens.isEmpty)) {
        await _safeDispose(localPlayer);
      }
    }
  }

  Future<void> _safeDispose(ThemeAudioPlayer player) async {
    try {
      await player.setVolume(0);
    } catch (_) {}
    try {
      await player.pause();
    } catch (_) {}
    try {
      await player.dispose();
    } catch (_) {}
  }

  String _buildAudioUrl(String songId) => themeAudioUrl(
    baseUrl: _client.baseUrl,
    songId: songId,
    tokenParam: _client.serverType.tokenQueryParam,
    token: _client.accessToken ?? '',
  );

  /// The theme's stream address. The player here takes an address and no
  /// headers, so the token has to ride in it; it is encoded, so a token with
  /// `&`, `#` or a space cannot cut the address short or add a parameter of
  /// its own (Fable review 2026-11-29, S-L10).
  @visibleForTesting
  static String themeAudioUrl({
    required String baseUrl,
    required String songId,
    required String tokenParam,
    required String token,
  }) =>
      '$baseUrl/Audio/${Uri.encodeComponent(songId)}/stream'
      '?static=true&audioCodec=mp3&audioBitrate=128000'
      '&$tokenParam=${Uri.encodeQueryComponent(token)}';

  void _fadeIn(int generation) {
    _fadeTimer?.cancel();
    final steps = _fadeDurationMs ~/ _fadeStepMs;
    var step = 0;
    _fadeTimer = Timer.periodic(Duration(milliseconds: _fadeStepMs), (timer) {
      if (generation != _playGeneration || _player == null) {
        timer.cancel();
        return;
      }
      step++;
      final volume = (step / steps) * _targetVolume * 100;
      _player?.setVolume(volume.clamp(0, 100));
      if (step >= steps) timer.cancel();
    });
  }

  Future<void> fadeOutAndStop() {
    final player = _player;
    if (player == null || _fadingOut) return _fadeCompleter?.future ?? Future.value();

    _fadeTimer?.cancel();
    _fadingOut = true;
    _fadeCompleter = Completer<void>();
    final generation = _playGeneration;
    final currentVolume = player.currentVolume;
    final steps = _fadeDurationMs ~/ _fadeStepMs;
    var step = 0;

    _fadeTimer = Timer.periodic(Duration(milliseconds: _fadeStepMs), (timer) {
      if (generation != _playGeneration || _player != player) {
        timer.cancel();
        if (_fadeCompleter != null && !_fadeCompleter!.isCompleted) {
          _fadeCompleter!.complete();
        }
        return;
      }
      step++;
      final volume = currentVolume * (1.0 - step / steps);
      player.setVolume(volume.clamp(0, 100));
      if (step >= steps) {
        timer.cancel();
        stop();
      }
    });

    return _fadeCompleter!.future;
  }

  void stop() {
    _fadeTimer?.cancel();
    _fadeTimer = null;
    _capTimer?.cancel();
    _capTimer = null;
    _capFading = false;
    _fadingOut = false;
    _playGeneration++;
    final player = _player;
    _player = null;
    _currentThemeSourceId = null;
    if (player != null) {
      try {
        player.setVolume(0);
      } catch (_) {}
      try {
        player.pause();
      } catch (_) {}
      unawaited(_safeDispose(player));
    }
    if (_fadeCompleter != null && !_fadeCompleter!.isCompleted) {
      _fadeCompleter!.complete();
    }
  }

  void forceStop({
    Duration suppressionDuration = const Duration(milliseconds: 800),
  }) {
    stop();
    _playSuppressed = true;
    Future<void>.delayed(suppressionDuration).then((_) {
      _playSuppressed = false;
    });
  }

  void dispose() {
    _mainPlaybackSub?.cancel();
    _lifecycleListener?.dispose();
    // Only when this is still the registered one: the arbiter checks.
    _audioArbiter.unregister(this);
    stop();
  }
}
