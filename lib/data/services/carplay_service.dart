import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:playback_core/playback_core.dart';

import '../../l10n/current_app_localizations.dart';
import '../../playback/media_browse_service.dart';
import '../../playback/tuner_requests.dart';
import '../models/aggregated_item.dart';
import '../repositories/live_tv_record_repository.dart';
import '../repositories/unified_search_repository.dart';
import 'age_scope_guide.dart';
import 'carplay/carplay_tabs.dart';
import 'carplay/carplay_tuner_question.dart';
import 'carplay/carplay_video_browse.dart';
import 'carplay/carplay_video_playback.dart';

/// Dart side of the com.moonfin/carplay channel: serves browse trees and
/// playback commands to the native CPTemplate UI and pushes state changes
/// (sign-in, audiobook mode) back to it. Node ids are the MediaBrowseService
/// scheme shared with Android Auto, plus the video tabs' own
/// (carplay/carplay_tabs.dart), which Android Auto never sees.
///
/// CarPlay runs on HomeView unchanged (HOMEVIEW-CARPLAY-RESEARCH-2026-11-12):
/// the Live, Recordings and Library tabs are offered where the screen can
/// show video, and the build's one CarPlay entitlement decides whether the
/// music and audiobooks are there too ([CarPlayCategory]).
class CarPlayService {
  static const _channel = MethodChannel('com.moonfin/carplay');
  static const _speedSteps = [1.0, 1.25, 1.5, 1.75, 2.0, 0.75];

  final MediaBrowseService _browse;
  final PlaybackManager _manager;
  final CarPlayVideoBrowse? _video;
  final CarPlayVideoPlayback? _playback;
  final CarPlayServer? _server;

  StreamSubscription<void>? _queueSub;
  bool? _lastPushedAudiobookMode;

  /// What the native side last said about this build and this screen.
  CarPlayCategory _category = CarPlayCategory.audio;
  bool _videoSupported = false;

  /// The tuner question on screen, its countdown, and what it asked.
  String? _askingId;
  Timer? _askTimer;
  TunerRequest? _asking;
  bool _askingNamed = true;

  CarPlayService({
    required MediaBrowseService browse,
    required PlaybackManager manager,
    CarPlayServer? server,
    CarPlayVideoBrowse? video,
    CarPlayVideoPlayback? playback,
  })  : _browse = browse,
        _manager = manager,
        _server = server,
        _video = video ?? (server == null ? null : CarPlayVideoBrowse(server)),
        _playback =
            playback ?? (server == null ? null : CarPlayVideoPlayback(server));

  void start() {
    _channel.setMethodCallHandler(_handleCall);
    _queueSub = _manager.queueService.queueChangedStream.listen((_) {
      _pushNowPlayingContextIfChanged();
    });
    TunerRequests.latest.addListener(_onTunerRequest);
    TunerRequests.withdrawn.addListener(_onTunerWithdrawn);
  }

  void dispose() {
    _queueSub?.cancel();
    _queueSub = null;
    TunerRequests.latest.removeListener(_onTunerRequest);
    TunerRequests.withdrawn.removeListener(_onTunerWithdrawn);
    _askTimer?.cancel();
    _channel.setMethodCallHandler(null);
  }

  /// Called from the session repository when sign-in state changes so the car
  /// UI rebuilds without replugging.
  void notifySignInChanged({required bool signedIn}) {
    _video?.clearCache();
    if (!signedIn) unawaited(_stopVideo('signed out'));
    unawaited(
      _channel
          .invokeMethod('signInStateChanged', {'signedIn': signedIn})
          .catchError((_) {}),
    );
  }

  Future<dynamic> _handleCall(MethodCall call) async {
    final args = (call.arguments as Map?) ?? const {};
    switch (call.method) {
      case 'getChildren':
        final nodeId = args['nodeId'] as String? ?? 'root';
        if (args.containsKey('category')) {
          _category = CarPlayCategory.parse(args['category'] as String?);
        }
        if (args.containsKey('videoSupported')) {
          _videoSupported = args['videoSupported'] == true;
        }
        // No page options: this returns the complete node listing; the Swift
        // bridge truncates at CPListTemplate.maximumItemCount. Never throw,
        // or the CarPlay template is left waiting.
        try {
          return {'items': await _children(nodeId)};
        } catch (_) {
          return {'items': const []};
        }
      case 'playItem':
        final mediaId = args['mediaId'] as String?;
        if (mediaId == null ||
            mediaId.startsWith('msg|') ||
            !carPlayAllowsNode(mediaId, _category)) {
          return {'ok': false};
        }
        await _stopVideo('sound chosen');
        final request = await _browse.resolvePlayRequest(mediaId);
        if (request == null) {
          throw PlatformException(code: 'NOT_FOUND');
        }
        await _manager.playItems(
          request.items,
          startIndex: request.startIndex,
          startPosition: request.startPosition,
        );
        _pushNowPlayingContextIfChanged(force: true);
        return {'ok': true};
      case 'prepareVideo':
        return _prepareVideo(
          args['mediaId'] as String? ?? '',
          restart: args['restart'] == true,
        );
      case 'videoEvent':
        final seconds = (args['positionSeconds'] as num?)?.toDouble() ?? 0;
        await _playback?.onEvent(
          args['mediaId'] as String? ?? '',
          args['state'] as String? ?? '',
          Duration(milliseconds: (seconds * 1000).round()),
        );
        return {'ok': true};
      case 'getWords':
        // The bridge's own lines, in the viewer's language (it falls back
        // to English when Dart is not up yet).
        final l10n = currentAppLocalizations();
        return {
          'loading': l10n.carPlayLoading,
          'nothingHere': l10n.carPlayNothingHere,
          'unreachable': l10n.carServerUnreachable,
          'signIn': l10n.carSignInPrompt,
          'upNext': l10n.nextUp,
          'search': l10n.search,
          'play': l10n.play,
          'restart': l10n.restart,
          'ok': l10n.ok,
          'wontPlay': l10n.carPlayWontPlayLong,
        };
      case 'searchVideo':
        final query = args['query'] as String? ?? '';
        final nodes = await _video?.search(query) ?? const [];
        return {'items': [for (final n in nodes) n.toJson()]};
      case 'tunerAnswer':
        await _answerTunerQuestion(
          args['id'] as String? ?? '',
          record: args['answer'] == 'record',
        );
        return {'ok': true};
      case 'getQueue':
        final items = _manager.queueService.items
            .whereType<AggregatedItem>()
            .toList(growable: false);
        final current = _manager.queueService.currentItem;
        final currentIndex = current is AggregatedItem
            ? items.indexWhere((i) => i.id == current.id)
            : -1;
        return {
          'items': [
            for (final item in items)
              {
                'id': item.id,
                'title': item.name,
                'subtitle': item.artists.isNotEmpty
                    ? item.artists.join(', ')
                    : item.albumArtist,
                'browsable': false,
                'playable': true,
              },
          ],
          'currentIndex': currentIndex,
        };
      case 'skipToQueueItem':
        final index = args['index'] as int?;
        if (index != null) {
          await _manager.playFromQueue(index);
        }
        return {'ok': true};
      case 'cyclePlaybackSpeed':
        final current = _manager.state.playbackSpeed;
        final index = _speedSteps.indexWhere(
          (s) => (s - current).abs() < 0.01,
        );
        final next = _speedSteps[(index + 1) % _speedSteps.length];
        await _manager.setPlaybackSpeed(next);
        return {'speed': next};
      case 'search':
        final query = args['query'] as String? ?? '';
        final items = await _browse.search(query);
        return {'items': items.map(_toBrowseJson).toList()};
      default:
        throw MissingPluginException();
    }
  }

  Future<List<Map<String, dynamic>>> _children(String nodeId) async {
    final video = _video;
    if (nodeId == AudioService.browsableRootId) {
      final tabs = video == null
          ? null
          : carPlayRootTabIds(
              category: _category,
              videoSupported: _videoSupported,
            );
      final audioRoot = await _browse.getChildren(nodeId);
      if (tabs == null) return audioRoot.map(_toBrowseJson).toList();
      // The audio tree's root also says whether anyone is signed in: its
      // one message row stands for the whole tab bar.
      if (audioRoot.length == 1 && audioRoot.first.id.startsWith('msg|')) {
        return audioRoot.map(_toBrowseJson).toList();
      }
      return [for (final n in video!.tabNodes(tabs)) n.toJson()];
    }
    if (!carPlayAllowsNode(nodeId, _category)) return const [];
    if (nodeId == CarPlayTabIds.listen) {
      final audioRoot = await _browse.getChildren(AudioService.browsableRootId);
      return audioRoot.map(_toBrowseJson).toList();
    }
    if (video != null && CarPlayTabIds.isVideoNode(nodeId)) {
      return [for (final n in await video.children(nodeId)) n.toJson()];
    }
    final items = await _browse.getChildren(nodeId);
    return items.map(_toBrowseJson).toList();
  }

  Future<Map<String, dynamic>> _prepareVideo(
    String mediaId, {
    required bool restart,
  }) async {
    final l10n = currentAppLocalizations();
    final playback = _playback;
    if (playback == null) {
      return CarPlayVideoPlayback.refusalJson(CarPlayRefusal.failed);
    }
    // One picture or sound at a time: the phone's own playback (music, a
    // film on the phone) stops for the one chosen here.
    if (_manager.queueService.currentItem != null) {
      try {
        await _manager.stop();
      } catch (_) {}
    }
    final start = await playback.prepare(mediaId, restart: restart);
    return start.toJson(l10n);
  }

  /// Ends the CarPlay picture, on the native side and here (its live stream
  /// closed, its place reported).
  Future<void> _stopVideo(String reason) async {
    final playback = _playback;
    if (playback == null || !playback.isPlaying) return;
    try {
      await _channel.invokeMethod('stopVideo');
    } catch (_) {}
    await playback.end(reason);
  }

  // ---------------------------------------------------------------------
  // A recording needs the channel the CarPlay picture is on
  // ---------------------------------------------------------------------

  void _onTunerRequest() {
    final req = TunerRequests.latest.value;
    if (req == null || req.id == _askingId || TunerRequests.isSettled(req.id)) {
      return;
    }
    final watching = _playback?.liveChannelNumber;
    if (!carPlayShouldAskTunerQuestion(req, watching)) {
      if (watching != null && req.channelNumber == watching) {
        // Watching the channel being recorded shares the recording.
        TunerRequests.settle(req.id);
      }
      return;
    }
    _askingId = req.id;
    _asking = req;
    // A profile with an age limit is not told the programme's name (the
    // phone's own rule asks the server first; here the plain form is used).
    _askingNamed = !AgeScopeGuide.instance.applies;
    final l10n = currentAppLocalizations();
    _askTimer?.cancel();
    _askTimer = Timer(Duration(seconds: req.secondsLeft), () {
      // No answer is the recording's answer, as on every other screen.
      unawaited(_channel.invokeMethod('dismissAlert').catchError((_) {}));
      unawaited(_answerTunerQuestion(req.id, record: true));
    });
    unawaited(_channel.invokeMethod('tunerQuestion', {
      'id': req.id,
      'titleVariants': carPlayTunerQuestionVariants(l10n, req, named: _askingNamed),
      'recordLabel': l10n.carPlayTunerRecord,
      'keepLabel': l10n.carPlayTunerKeep,
    }).catchError((_) {}));
  }

  void _onTunerWithdrawn() {
    final gone = TunerRequests.withdrawn.value;
    if (gone == null || gone != _askingId) return;
    _askTimer?.cancel();
    _askingId = null;
    _asking = null;
    unawaited(_channel.invokeMethod('dismissAlert').catchError((_) {}));
  }

  Future<void> _answerTunerQuestion(String id, {required bool record}) async {
    final req = _asking;
    if (req == null || id != _askingId) return;
    _askTimer?.cancel();
    _askingId = null;
    _asking = null;
    TunerRequests.settle(id);
    final named = _askingNamed;
    if (!record) {
      final client = await _server?.client();
      if (client == null) return;
      await LiveTvRecordRepository(client, UnifiedSearchRepository(client))
          .skipBooking(timerId: req.timerId, name: named ? req.programme : '');
      return;
    }
    // The channel goes to the recording: the picture stops, its stream is
    // closed, and the screen says what happened.
    if (_playback?.liveChannelNumber != req.watchingNumber) return;
    await _stopVideo('given to a recording');
    final l10n = currentAppLocalizations();
    unawaited(_channel.invokeMethod('showAlert', {
      'titleVariants': carPlayTunerYieldedVariants(l10n, req, named: named),
      'okLabel': l10n.ok,
    }).catchError((_) {}));
  }

  @visibleForTesting
  CarPlayCategory get debugCategory => _category;

  Map<String, dynamic> _toBrowseJson(MediaItem item) {
    final playable = item.playable ?? true;
    return {
      'id': item.id,
      'title': item.title,
      'subtitle': item.artist,
      'artUri': item.artUri?.toString(),
      'browsable': !playable,
      'playable': playable,
      'kind': item.id.startsWith('msg|')
          ? 'message'
          : (playable ? 'audio' : 'folder'),
    };
  }

  void _pushNowPlayingContextIfChanged({bool force = false}) {
    final current = _manager.queueService.currentItem;
    if (current is! AggregatedItem || !current.isAudioLike) return;
    final isAudiobook = current.isAudiobook;
    if (!force && isAudiobook == _lastPushedAudiobookMode) return;
    _lastPushedAudiobookMode = isAudiobook;
    unawaited(
      _channel.invokeMethod('nowPlayingContextChanged', {
        'mode': isAudiobook ? 'audiobook' : 'music',
      }).catchError((_) {}),
    );
  }
}
