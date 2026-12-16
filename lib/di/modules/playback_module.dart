import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/models/series_track_preference.dart';
import '../../data/repositories/offline_repository.dart';
import '../../data/services/audiobook_bookmarks_service.dart';
import '../../data/services/audiobook_notes_service.dart';
import '../../data/services/audiobook_resume_service.dart';
import '../../data/services/connectivity_service.dart';
import '../../data/services/log_service.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../data/services/offline_progress.dart';
import '../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../playback/live_audio_track.dart';
import '../../playback/live_recording_source.dart';
import '../../playback/server_track_memory.dart';
import '../../playback/live_stream_lease.dart';
import '../../playback/live_stream_open_journal.dart';
import '../../playback/owed_close_store.dart';
import '../../playback/local_aware_player_service.dart';
import '../../playback/local_first_media_stream_resolver.dart';

import '../../playback/hdr_stream_capability.dart';
import '../../playback/headless_session_bootstrap.dart';
import '../../playback/last_playback_session_store.dart';
import '../../playback/live_tv_last_channel_store.dart';
import '../../playback/media_browse_service.dart';
import '../../playback/html_video_backend.dart';
import '../../playback/known_defects.dart';
import '../../playback/external_player_policy.dart';
import '../../playback/apple_display_capability.dart';
import '../../playback/appletv_backend.dart';
import '../../playback/appletv_still_frame.dart';
import '../../playback/adaptive_quality_service.dart';
import '../../playback/away_live.dart';
import '../../playback/big_picture_room.dart';
import '../../playback/grid/grid_controller.dart';
import '../../playback/two_pictures/two_pictures_controller.dart';
import '../../util/memory_pressure.dart';
import '../../playback/auto_bitrate_service.dart';
import '../../playback/aether_backend.dart';
import '../../playback/media_kit_player_backend.dart';
import '../../playback/media3_player_backend.dart';
import '../../playback/tizen_player_backend.dart';
import '../../playback/offline_stream_resolver.dart';
import '../../playback/pending_stop_store.dart';
import '../../playback/ios_background_task.dart';
import '../../playback/pip_session_keeper.dart';
import '../../playback/playback_background_stop.dart';
import '../../playback/playback_profile_diagnostics.dart';
import '../../playback/sleep_timer_controller.dart';
import '../../platform/pip_service.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../syncplay/syncplay_manager.dart';
import '../../util/platform_detection.dart';
import '../../util/mtv_probe.dart';
import '../../util/episode_playability.dart';
import '../../util/season_queue_context.dart';
import '../../util/audio_track_logic.dart';
import '../../util/subtitle_language_filter.dart';
import '../../util/subtitle_track_logic.dart';

final _getIt = GetIt.instance;

const _nextSeasonEpisodeFields =
    'Type,UserData,SeriesName,ParentIndexNumber,IndexNumber,SeriesId,SeasonId,'
    'MediaSources,MediaStreams,RunTimeTicks,Chapters';

bool _needsDolbyVisionFallback(StreamResolutionResult resolution) {
  for (final stream in resolution.mediaStreams) {
    if (HdrStreamCapability.needsDolbyVisionFallback(stream)) {
      return true;
    }
  }
  return false;
}

bool _shouldUseHtmlVideoBackend(StreamResolutionResult resolution) {
  if (!PlatformDetection.isWeb) {
    return false;
  }

  final mediaType = resolution.mediaType.trim().toLowerCase();
  if (mediaType != 'video') {
    return false;
  }

  return true;
}

bool _hasUnsupportedDolbyVisionProfile(StreamResolutionResult resolution) {
  final prefs = _getIt<UserPreferences>();
  final allowDolbyVisionProfile7ElDirectPlay =
      KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
        behavior: prefs.get(
          UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
        ),
        // The media3 backend carries the DoVi compat chain, so P7 renders
        // through conversion or stripping wherever it plays.
        hasDoviCompat: PlatformDetection.isAndroid,
      );
  for (final stream in resolution.mediaStreams) {
    if (HdrStreamCapability.streamNeedsDolbyVisionProfileTranscode(
      stream,
      allowDolbyVisionProfile7ElDirectPlay:
          allowDolbyVisionProfile7ElDirectPlay,
    )) {
      return true;
    }
  }
  return false;
}

bool _isEpisodeQueueItem(AggregatedItem item) {
  final type = item.type?.trim().toLowerCase();
  return type == 'episode';
}

MediaServerClient? _resolveClientForServerId(String serverId) {
  final factory = _getIt<MediaServerClientFactory>();
  final direct = factory.getClientIfExists(serverId);
  if (direct != null) return direct;

  if (factory.clients.length == 1) {
    return factory.clients.values.first;
  }

  return null;
}

int? _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

List<AggregatedItem> _mapServerItemsToAggregated(
  List<dynamic> items,
  String serverId,
) {
  return items
      .whereType<Map<String, dynamic>>()
      .map((raw) {
        final id = raw['Id']?.toString();
        if (id == null || id.isEmpty) {
          return null;
        }
        return AggregatedItem(id: id, serverId: serverId, rawData: raw);
      })
      .whereType<AggregatedItem>()
      .toList(growable: false);
}

Future<List<AggregatedItem>> _fetchSeasonEpisodes({
  required MediaServerClient client,
  required String serverId,
  required String seriesId,
  required String seasonId,
}) async {
  final data = await client.itemsApi.getEpisodes(
    seriesId,
    seasonId: seasonId,
    fields: _nextSeasonEpisodeFields,
  );
  final rawItems = (data['Items'] as List?) ?? const [];
  final episodes = _mapServerItemsToAggregated(rawItems, serverId);
  return orderSeasonEpisodes(episodes);
}

Future<String?> _resolveNextSeasonId({
  required MediaServerClient client,
  required String seriesId,
  required int currentSeasonNumber,
}) async {
  final seasonsData = await client.itemsApi.getSeasons(seriesId);
  final seasonItems = (seasonsData['Items'] as List?) ?? const [];

  int? bestSeasonNumber;
  String? bestSeasonId;
  for (final raw in seasonItems.whereType<Map<String, dynamic>>()) {
    final candidateId = raw['Id']?.toString();
    if (candidateId == null || candidateId.isEmpty) continue;

    final candidateNumber = _asInt(
      raw['IndexNumber'] ?? raw['ParentIndexNumber'],
    );
    if (candidateNumber == null || candidateNumber <= currentSeasonNumber) {
      continue;
    }

    if (bestSeasonNumber == null || candidateNumber < bestSeasonNumber) {
      bestSeasonNumber = candidateNumber;
      bestSeasonId = candidateId;
    }
  }

  return bestSeasonId;
}

Future<List<dynamic>> _nextSeasonItemsProvider(
  dynamic completedItem,
  List<dynamic> queueItems,
  int _,
) async {
  if (completedItem is! AggregatedItem) return const <dynamic>[];
  if (!_isEpisodeQueueItem(completedItem)) return const <dynamic>[];

  final seriesId = completedItem.seriesId;
  if (seriesId == null || seriesId.isEmpty) return const <dynamic>[];

  if (queueItems.any((item) => item is! AggregatedItem)) {
    return const <dynamic>[];
  }
  final episodeQueue = queueItems.cast<AggregatedItem>();

  // An inlined special carries the Specials season on itself, so the season to
  // continue from is the one the rest of the queue is made of.
  final queueSeason = resolveQueueSeason(episodeQueue);
  final seasonId = queueSeason?.seasonId ?? completedItem.seasonId;
  final seasonNumber =
      queueSeason?.seasonNumber ?? completedItem.parentIndexNumber;
  if (seasonId == null || seasonId.isEmpty) return const <dynamic>[];
  if (seasonNumber == null) return const <dynamic>[];

  if (!isSeasonScopedEpisodeQueue(
    episodeQueue,
    seriesId: seriesId,
    seasonId: seasonId,
    seasonNumber: seasonNumber,
  )) {
    return const <dynamic>[];
  }

  final client = _resolveClientForServerId(completedItem.serverId);
  if (client == null) return const <dynamic>[];

  List<AggregatedItem> currentSeasonEpisodes;
  try {
    currentSeasonEpisodes = await _fetchSeasonEpisodes(
      client: client,
      serverId: completedItem.serverId,
      seriesId: seriesId,
      seasonId: seasonId,
    );
  } catch (_) {
    return const <dynamic>[];
  }

  if (!isSeasonFinale(completedItem, currentSeasonEpisodes)) {
    return const <dynamic>[];
  }

  String? nextSeasonId;
  try {
    nextSeasonId = await _resolveNextSeasonId(
      client: client,
      seriesId: seriesId,
      currentSeasonNumber: seasonNumber,
    );
  } catch (_) {
    return const <dynamic>[];
  }

  if (nextSeasonId == null || nextSeasonId.isEmpty) {
    return const <dynamic>[];
  }

  try {
    final nextSeasonEpisodes = await _fetchSeasonEpisodes(
      client: client,
      serverId: completedItem.serverId,
      seriesId: seriesId,
      seasonId: nextSeasonId,
    );
    final playableEpisodes = nextSeasonEpisodes
        .where(isEligibleNextEpisodeCandidate)
        .toList();
    if (playableEpisodes.isEmpty ||
        playableEpisodes.first.mediaSources.isEmpty) {
      return const <dynamic>[];
    }
    return playableEpisodes;
  } catch (_) {
    return const <dynamic>[];
  }
}

void registerPlaybackModule() {
  final pipService = PipService();
  _getIt.registerSingleton<PipService>(pipService);

  final prefs = _getIt<UserPreferences>();

  // The subtitle languages offered everywhere (subtitle_language_filter.dart),
  // followed as the setting changes, and the same rule for what the server
  // is asked to deliver.
  // The viewer's default and fallback subtitle languages are always offered.
  void applySubtitleLanguages() => SubtitleLanguages.configure(
        prefs.get(UserPreferences.subtitleLanguages),
        alsoOffer: [
          prefs.get(UserPreferences.defaultSubtitleLanguage),
          prefs.get(UserPreferences.fallbackSubtitleLanguage),
        ],
      );
  applySubtitleLanguages();
  prefs.addListener(applySubtitleLanguages);
  MediaStreamResolver.subtitleStreamFilter = SubtitleLanguages.offers;

  MediaKitPlayerBackend? backend;
  Media3PlayerBackend? media3Backend;
  TizenPlayerBackend? tizenBackend;
  AppleTvBackend? appleTvBackend;
  AetherBackend? iosBackend;

  if (PlatformDetection.isTizen) {
    tizenBackend = TizenPlayerBackend(prefs);
    _getIt.registerSingleton<TizenPlayerBackend>(tizenBackend);
  } else if (PlatformDetection.isAppleTV) {
    appleTvBackend = AppleTvBackend(prefs);
    _getIt.registerSingleton<AppleTvBackend>(appleTvBackend);
    // The paused picture as a Flutter texture, for the panels that open over
    // a paused programme (lib/playback/appletv_still_frame.dart).
    _getIt.registerSingleton<AppleTvStillFrame>(AppleTvStillFrame());
  } else if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
    // AetherEngine serves main playback on iOS and macOS: video, live TV,
    // music, audiobooks and offline. The media_kit backend isn't constructed,
    // though on macOS media_kit itself stays for trailers and theme music.
    iosBackend = AetherBackend(prefs);
    _getIt.registerSingleton<AetherBackend>(iosBackend);
  } else {
    backend = MediaKitPlayerBackend(prefs);
    _getIt.registerSingleton<MediaKitPlayerBackend>(backend);
    // The constructor subscribes to moonfin/media3_video_events, which only
    // Android implements, so building this anywhere else raises on its own.
    if (PlatformDetection.isAndroid) {
      media3Backend = Media3PlayerBackend(prefs);
      _getIt.registerSingleton<Media3PlayerBackend>(media3Backend);
    }
  }

  HtmlVideoBackend? htmlBackend;
  if (PlatformDetection.isWeb) {
    htmlBackend = HtmlVideoBackend(prefs);
    _getIt.registerSingleton<HtmlVideoBackend>(htmlBackend);
  }

  final useMedia3ByDefault =
      !PlatformDetection.isTizen &&
      PlatformDetection.isAndroid &&
      prefs.get(UserPreferences.playbackEnginePreference) ==
          PlaybackEnginePreference.media3;
  final PlayerBackend initialBackend = PlatformDetection.isTizen
      ? tizenBackend!
      : PlatformDetection.isAppleTV
      ? appleTvBackend!
      : (PlatformDetection.isIOS || PlatformDetection.isMacOS)
      ? iosBackend!
      : PlatformDetection.isWeb
      ? (htmlBackend ?? backend!)
      : (useMedia3ByDefault ? media3Backend! : backend!);
  _getIt.registerSingleton<PlayerBackend>(initialBackend);

  final manager = PlaybackManager();
  // A launch that hangs goes quiet in the network log, since the stall sits
  // between requests. The bringup phases bracket every stage of a start, so
  // the last phase in a report names the stage that never finished.
  var lastBringupPhase = PlaybackBringupPhase.idle;
  manager.bringupStateStream.listen((state) {
    if (state.phase == lastBringupPhase) return;
    lastBringupPhase = state.phase;
    if (state.phase == PlaybackBringupPhase.idle) return;
    // Ship Watch's own picture that would not play: the retune that follows
    // plays the channel through Live TV, once (review of cd903c5af, Low 4).
    if (state.phase == PlaybackBringupPhase.failed) {
      ShipWatchVariant.noteStreamFailed(manager.currentResolution?.streamUrl);
    }
    final log = _getIt<LogService>();
    final detail = [
      ?state.backend,
      if (state.itemId != null) 'item ${state.itemId}',
      ?state.playMethod,
      if (state.error != null) 'error ${state.error}',
      // The player's own wording behind the code; LogService.log redacts it.
      if (state.detail != null) 'detail ${state.detail}',
    ].join(', ');
    log.log(
      LogCategory.playback,
      'Bringup: ${state.phase.name}${detail.isEmpty ? '' : ' ($detail)'}',
      level: state.phase == PlaybackBringupPhase.failed
          ? LogLevel.warning
          : LogLevel.debug,
    );
  });
  final autoBitrate = AutoBitrateService(_getIt<MediaServerClientFactory>());
  manager.autoBitrateProvider = autoBitrate.measuredBpsForActiveServer;

  // Picture quality that fits the connection (the owner 2026-10-31): Automatic by
  // default, per device; Settings and the player's quality menu choose.
  final quality = AdaptiveQualityService(
    prefs: _getIt<UserPreferences>(),
    clients: _getIt<MediaServerClientFactory>(),
    bitrate: autoBitrate,
  );
  if (!_getIt.isRegistered<AdaptiveQualityService>()) {
    _getIt.registerSingleton<AdaptiveQualityService>(quality);
  }
  manager.qualityCapProvider = quality.capFor;
  quality.attach(manager);
  // What a held picture (CALM!, the sound rule) did to an automatic reopen.
  manager.reopenHoldLog = (line) {
    if (_getIt.isRegistered<LogService>()) {
      _getIt<LogService>().log(LogCategory.playback, line);
    }
  };

  // Make room automatically (the owner 2026-11-15, big_picture_room.dart): a
  // second picture short of box room has the big picture step down first.
  // The Apple TV only, where the box is measured and the pictures live.
  if (PlatformDetection.isAppleTV) {
    BigPictureRoom.instance ??= BigPictureRoom(
      stepper: quality,
      measure: MemoryPressure.instance.measure,
      extraPicturesUp: () =>
          (TwoPicturesController.maybeInstance?.isUp ?? false) ||
          (GridController.maybeInstance?.hasExtraPictures ?? false),
    );
  }

  // Away viewing with smooth quality changes (round 19, away_live.dart): on
  // an iPhone or iPad away from home, Automatic, a live channel, the site's
  // ladder first, today's path when it says not now. The resolver and the
  // play session service are wrapped for the main player only, in
  // setActiveStreamResolver; this is the part that outlives a server change.
  final awayLive = AwayLiveRouter(
    place: quality.place,
    choice: () => quality.choice,
    bitrateOverridden: () => manager.maxBitrateOverrideMbps != null,
  )
    ..restart = quality.restartForLiveLadder
    // Apple's window holds through the restart's ask of the server.
    ..beforeRestart = (within) {
      if (_getIt.isRegistered<PipService>()) {
        unawaited(_getIt<PipService>().expectReload(within: within));
      }
    };
  manager.onLiveLadderLost = awayLive.onLost;
  if (!_getIt.isRegistered<AwayLiveRouter>()) {
    _getIt.registerSingleton<AwayLiveRouter>(awayLive);
  }

  // What a live start of this channel asks of the player beyond the stream
  // itself: today only CALM! TV's deeper startup cushion
  // (GuideChannel.liveStartupCushionSeconds). The live hosts hand the manager
  // the channel's raw item, tags included, so the rule is read from there.
  manager.livePayloadExtras = (item) {
    final raw = item is AggregatedItem
        ? item.rawData
        : item is Map<String, dynamic>
        ? item
        : null;
    if (raw == null) return const <String, Object?>{};
    // A recording still being written, played as a live session over its
    // own growing file (timeshift Design R): the ring's length, budget and
    // opening byte ride to the native setSource on these keys.
    final recording = LiveRecordingSource.payloadExtrasFor(raw);
    if (recording.isNotEmpty) return recording;
    return <String, Object?>{
      ...GuideChannel.livePayloadExtrasFor(raw),
      // A soundtrack language the household picked on this channel before
      // (the live host's Audio list): the engine opens straight on it rather
      // than switching after the first words (lib/playback/live_audio_track.dart).
      ...liveAudioLanguageExtrasFor(raw, _getIt<UserPreferences>()),
    };
  };

  // The streams of one kind belonging to whatever is playing, or null when
  // that isn't an episode and so has no series to remember a choice for.
  ({String seriesId, List<Map<String, dynamic>> streams})? seriesStreams(
    String kind,
  ) {
    final item = manager.queueService.currentItem;
    if (item is! AggregatedItem) return null;
    final seriesId = item.seriesId;
    if (seriesId == null || seriesId.isEmpty) return null;
    final raw = item.rawData['MediaStreams'] as List? ?? const [];
    return (
      seriesId: seriesId,
      streams: raw
          .whereType<Map>()
          .map((e) => e.cast<String, dynamic>())
          .where((s) => (s['Type'] as String?)?.toLowerCase() == kind)
          .toList(),
    );
  }

  // Jellyfin's per-item track memory (UserData.AudioStreamIndex /
  // SubtitleStreamIndex, written from every client's progress reports) is
  // the choice for a partly watched item, so a track picked on a phone is the
  // one the TV resumes with. Handoff spec
  // .spec/HANDOFF-SHARED-STATE-2026-09-25.md, section 2.
  manager.serverTrackMemoryApplies = ServerTrackMemory.applies;

  // The device-local per-item memory below is kept as the offline cache and
  // for the item page when the server has no answer (section 2).
  manager.onSubtitleTrackChanged = (itemId, index) {
    _getIt<UserPreferences>().setItemSubtitleStreamIndex(itemId, index);
  };
  manager.onAudioTrackChanged = (itemId, index) {
    _getIt<UserPreferences>().setItemAudioStreamIndex(itemId, index);
  };

  // This choice carries to the next episode, so it takes the selected signal
  // rather than the changed ones above, which also fire without the viewer.
  manager.onSubtitleTrackSelected = (itemId, index) {
    final series = seriesStreams('subtitle');
    if (series == null) return;
    final pref = createSeriesTrackPreferenceFromStream(
      streams: series.streams,
      selectedIndex: index,
    );
    // A track the item doesn't list, an external one added mid playback say,
    // leaves nothing to recognise it by later, so the last choice stays.
    if (pref.isEmpty) return;
    _getIt<UserPreferences>().setSeriesSubtitlePreference(series.seriesId, pref);
  };
  manager.onAudioTrackSelected = (itemId, index) {
    final series = seriesStreams('audio');
    if (series == null) return;
    final pref = createSeriesTrackPreferenceFromStream(
      streams: series.streams,
      selectedIndex: index,
    );
    if (pref.isEmpty) return;
    _getIt<UserPreferences>().setSeriesAudioPreference(series.seriesId, pref);
  };

  manager.setBackend(initialBackend);
  manager.setBackendSelector((resolution, currentBackend) {
    if (PlatformDetection.isTizen) {
      if (currentBackend is TizenPlayerBackend) return currentBackend;
      return _getIt<TizenPlayerBackend>();
    }

    if (PlatformDetection.isAppleTV) {
      if (currentBackend is AppleTvBackend) return currentBackend;
      return _getIt<AppleTvBackend>();
    }

    if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
      if (currentBackend is AetherBackend) return currentBackend;
      return _getIt<AetherBackend>();
    }

    if (PlatformDetection.isWeb) {
      final webHtmlBackend = htmlBackend;
      if (webHtmlBackend != null && _shouldUseHtmlVideoBackend(resolution)) {
        if (currentBackend is HtmlVideoBackend) {
          return currentBackend;
        }
        return webHtmlBackend;
      }

      if (currentBackend is MediaKitPlayerBackend) return currentBackend;
      return _getIt<MediaKitPlayerBackend>();
    }

    if (PlatformDetection.isAndroid) {
      final preferMedia3 =
          prefs.get(UserPreferences.playbackEnginePreference) ==
          PlaybackEnginePreference.media3;
      if (preferMedia3) {
        if (currentBackend is Media3PlayerBackend) return currentBackend;
        return _getIt<Media3PlayerBackend>();
      }
      if (currentBackend is MediaKitPlayerBackend) return currentBackend;
      return _getIt<MediaKitPlayerBackend>();
    }

    if (currentBackend is MediaKitPlayerBackend) return currentBackend;
    return _getIt<MediaKitPlayerBackend>();
  });
  manager.setTranscodeSelector((resolution) {
    if (!(PlatformDetection.isAndroid && PlatformDetection.isTV)) {
      return false;
    }

    // A local resolution is never swapped for a server stream.
    if (resolution.isLocalMedia) {
      return false;
    }

    if (_hasUnsupportedDolbyVisionProfile(resolution)) {
      return true;
    }

    if (!_needsDolbyVisionFallback(resolution)) {
      return false;
    }

    if (PlatformDetection.supportsDolbyVision) {
      return false;
    }

    if (!PlatformDetection.supportsAnyHdr) {
      return true;
    }

    final selected = prefs.get(UserPreferences.dolbyVisionFallbackBehavior);
    if (selected == DolbyVisionFallbackBehavior.transcode) {
      return true;
    }
    if (selected == DolbyVisionFallbackBehavior.hdr10Fallback) {
      return !PlatformDetection.supportsHdr10;
    }

    return false;
  });
  manager.setStartPositionAdjuster((_, startPosition) {
    final prefs = _getIt<UserPreferences>();
    final raw = prefs.get(UserPreferences.resumeSubtractDuration);
    final secs = int.tryParse(raw) ?? 0;
    if (secs <= 0) return startPosition;
    final rewind = Duration(seconds: secs);
    if (startPosition <= rewind) return Duration.zero;
    return startPosition - rewind;
  });
  manager.setPlaybackDecisionLogger((context) {
    final audioCapabilityProfile = prefs.detectedAudioCapabilities;

    final audioSpdifCodecs = context.backend is MediaKitPlayerBackend
        ? MediaKitPlayerBackend.passthroughCodecsFromSet(
            prefs.resolvedPassthroughCodecs(),
            downmixToStereo: prefs.get(UserPreferences.downmixToStereo),
          )
        : const <String>[];

    PlaybackProfileDiagnostics.instance.logPlaybackDecision(
      context: context,
      audioCapabilityProfile: audioCapabilityProfile,
      deviceAudioCapabilities: PlatformDetection.hasAudioCapabilities
          ? PlatformDetection.audioCapabilitiesSnapshot
          : const <String, dynamic>{},
      audioSpdifCodecs: audioSpdifCodecs,
      // Preference state behind the channel math, so a report showing an
      // unexpected stereo cap is attributable without a settings screenshot.
      audioPreferenceContext: <String, dynamic>{
        'passthroughMode': prefs.get(UserPreferences.audioPassthroughMode).name,
        'passthroughCodecs': prefs
            .resolvedPassthroughCodecs()
            .map((codec) => codec.wireName)
            .toList(growable: false),
        'downmixToStereo': prefs.get(UserPreferences.downmixToStereo),
        'prefMaxAudioChannels': prefs.resolveMaxAudioChannels(),
        if (Media3PlayerBackend.ffmpegDecoderDiagnostics != null)
          'ffmpegDecoder': Media3PlayerBackend.ffmpegDecoderDiagnostics,
      },
    );
  });
  manager.setExternalPlaybackDecider((items) {
    if (!PlatformDetection.isAndroid) {
      return false;
    }

    if (!prefs.get(UserPreferences.useExternalPlayer)) {
      return false;
    }

    if (_getIt.isRegistered<SyncPlayManager>()) {
      final syncPlayManager = _getIt<SyncPlayManager>();
      if (syncPlayManager.state.enabled) {
        return false;
      }
    }

    return ExternalPlayerPolicy.isEligibleQueue(items);
  });
  manager.setNextSeasonItemsProvider(_nextSeasonItemsProvider);
  manager.setResolverConfigurator((item) async {
    await _ensureResolverForItem(item);
    // Whether the screen shows HDR and Dolby Vision is asked again just
    // before the device profile is built, so a film never goes out with an
    // answer taken before there was a screen (apple_display_capability.dart).
    await AppleDisplayCapability.beforePlayback(item);
  });
  final audioArbiter = PlaybackArbiter();
  _getIt.registerSingleton<PlaybackArbiter>(audioArbiter);
  if (pipService.platform == PipPlatform.appleTv) {
    // System Picture in Picture on Apple TV. While the corner window is up
    // the app must not pause itself for being in the background
    // (lib/app.dart), which is exactly what arbiter.pipActive says. iOS sets
    // it from its player screens; the Apple TV hosts have no such hook yet
    // (Stage 0), so it follows the window here.
    pipService.onPiPChanged.listen((active) => audioArbiter.pipActive = active);
    // Stage 2: the window closing while the app is in the background lets
    // go of the channel, as leaving the app would have (pip_session_keeper.dart).
    PipSessionKeeper(
      pip: pipService,
      arbiter: audioArbiter,
      finalStop: () => _getIt.isRegistered<PlaybackBackgroundStop>()
          ? _getIt<PlaybackBackgroundStop>().finalStop()
          : Future<bool>.value(false),
    ).attach();
  } else if (pipService.platform == PipPlatform.ios) {
    // iPhone and iPad: the flag follows the window here too (round 21). The
    // live player stops its channel when the app leaves the screen unless
    // this says the window is up, and native sends the change at will-start
    // so it is set before that stop is decided. The films player sets it as
    // well; the two agree.
    pipService.onPiPChanged.listen((active) => audioArbiter.pipActive = active);
    // (Review 2026-11-07, PLAY-5): the same keeper as the Apple TV. A window
    // closed while the app is behind another one used to send nothing, so
    // the server kept the session playing (and a channel's stream open)
    // until the app was next in front. The stop runs inside a background
    // task: iOS suspends the app within seconds of the window closing
    // (ios/Runner/Playback/IosPiPController.swift holds a task of its own
    // first, so the call reaches Dart at all).
    PipSessionKeeper(
      pip: pipService,
      arbiter: audioArbiter,
      finalStop: () => IosBackgroundTask.instance.run(
        'moontv.pip-stop',
        () => _getIt.isRegistered<PlaybackBackgroundStop>()
            ? _getIt<PlaybackBackgroundStop>().finalStop()
            : Future<bool>.value(false),
      ),
    ).attach();
  }
  manager.setAudioArbiter(audioArbiter);
  manager.audioTrackSelector = (audioStreams, explicitIndex) {
    if (explicitIndex != null) return explicitIndex;

    final currentItem = manager.queueService.currentItem;
    if (currentItem is AggregatedItem &&
        currentItem.seriesId != null &&
        currentItem.seriesId!.isNotEmpty) {
      final seriesAudioPref = prefs.getSeriesAudioPreference(
        currentItem.seriesId!,
      );
      if (seriesAudioPref.isNotEmpty) {
        final matchedIndex = matchSeriesTrackIndex(
          streams: audioStreams,
          pref: seriesAudioPref,
        );
        if (matchedIndex != null) return matchedIndex;
      }
    }

    final preferredAudioLanguage =
        manager.lastExplicitAudioLanguage ??
        (prefs.get(UserPreferences.defaultAudioLanguage) as String? ?? 'auto');

    return computeEffectiveAudioIndex(
      audioStreams: audioStreams,
      preferredAudioLanguage: preferredAudioLanguage,
      fallbackAudioLanguage:
          prefs.get(UserPreferences.fallbackAudioLanguage) as String? ?? '',
      preferDefaultAudioTrack:
          prefs.get(UserPreferences.preferDefaultAudioTrack) as bool? ?? false,
      preferAudioDescription: prefs.resolvePreferAudioDescription(),
      explicitAudioIndex: explicitIndex,
      lastExplicitAudioIndex: manager.lastExplicitAudioIndex,
      lastExplicitAudioTitle: manager.lastExplicitAudioTitle,
    );
  };

  manager
      .subtitleTrackSelector = (subtitleStreams, audioStreams, explicitIndex) {
    if (explicitIndex != null) return explicitIndex;

    final currentItem = manager.queueService.currentItem;
    String? seriesId;
    if (currentItem is AggregatedItem) {
      seriesId = currentItem.seriesId;
    }

    final seriesSubPref = seriesId != null && seriesId.isNotEmpty
        ? prefs.getSeriesSubtitlePreference(seriesId)
        : SeriesTrackPreference.empty;
    if (seriesSubPref.isNone) return -1;
    if (seriesSubPref.isNotEmpty) {
      // Matched among the offered subtitles only, so a series remembered in
      // a language no longer offered falls back to the usual choice.
      final matchedIndex = matchSeriesTrackIndex(
        streams: visibleSubtitleStreams(subtitleStreams),
        pref: seriesSubPref,
      );
      if (matchedIndex != null) return matchedIndex;
    }

    final effectiveAudioIndex = computeEffectiveAudioIndex(
      audioStreams: audioStreams,
      preferredAudioLanguage:
          manager.lastExplicitAudioLanguage ??
          (prefs.get(UserPreferences.defaultAudioLanguage) as String? ??
              'auto'),
      fallbackAudioLanguage:
          prefs.get(UserPreferences.fallbackAudioLanguage) as String? ?? '',
      preferDefaultAudioTrack:
          prefs.get(UserPreferences.preferDefaultAudioTrack) as bool? ?? false,
      preferAudioDescription: prefs.resolvePreferAudioDescription(),
      explicitAudioIndex: manager.audioSelectionExplicit
          ? manager.audioStreamIndex
          : null,
      lastExplicitAudioIndex: manager.lastExplicitAudioIndex,
      lastExplicitAudioTitle: manager.lastExplicitAudioTitle,
    );

    final activeAudioStream = audioStreams.firstWhere(
      (s) => s['Index'] == effectiveAudioIndex,
      orElse: () => const <String, dynamic>{},
    );
    final activeAudioLanguage = activeAudioStream.isNotEmpty
        ? activeAudioStream['Language'] as String?
        : null;

    var subtitleMode = manager.lastExplicitSubtitleEnabled == false
        ? SubtitleMode.none
        : prefs.get(UserPreferences.subtitleMode);

    var preferredLanguage = manager.lastExplicitSubtitleLanguage;
    // No track in this episode carries the remembered one, so fall back to its
    // language and make sure subtitles are on to show it. A remembered track
    // with no language tag has nothing to fall back to.
    if (preferredLanguage == null && seriesSubPref.language.isNotEmpty) {
      preferredLanguage = seriesSubPref.language;
      if (subtitleMode == SubtitleMode.none) {
        subtitleMode = SubtitleMode.always;
      }
    }

    preferredLanguage ??=
        (prefs.get(UserPreferences.defaultSubtitleLanguage) as String? ?? '');

    return computeEffectiveSubtitleIndex(
      subtitleStreams: subtitleStreams,
      selectedSubtitleIndex: null,
      activePlaybackSubtitleIndex: null,
      subtitleMode: subtitleMode,
      preferredLanguage: preferredLanguage,
      fallbackLanguage:
          prefs.get(UserPreferences.fallbackSubtitleLanguage) as String? ?? '',
      preferSdh:
          prefs.get(UserPreferences.preferSdhSubtitles) as bool? ?? false,
      pgsDirectPlay: prefs.get(UserPreferences.pgsDirectPlay) as bool? ?? false,
      assDirectPlay: prefs.get(UserPreferences.assDirectPlay) as bool? ?? false,
      preferredAudioLanguage:
          prefs.get(UserPreferences.defaultAudioLanguage) as String? ?? 'auto',
      activeAudioLanguage: activeAudioLanguage,
    );
  };

  _getIt.registerSingleton<PlaybackManager>(manager);
  // Mirrors the tuned live TV channel into preferences so '/live-tv' can go
  // straight back to it instead of showing a menu. Read-only with respect to
  // playback: it never starts, resolves, or closes a stream, so it cannot
  // claim a tuner.
  LiveTvLastChannelStore.attach(manager);

  _getIt.registerLazySingleton<OfflineStreamResolver>(
    () => OfflineStreamResolver(_getIt<OfflineRepository>()),
  );

  _getIt.registerLazySingleton<SyncPlayManager>(
    () => SyncPlayManager(_getIt<PlaybackManager>(), _getIt<UserPreferences>()),
  );

  _getIt.registerLazySingleton<AudiobookBookmarksService>(
    () => AudiobookBookmarksService(),
    dispose: (s) => s.dispose(),
  );
  _getIt.registerLazySingleton<AudiobookNotesService>(
    () => AudiobookNotesService(),
    dispose: (s) => s.dispose(),
  );
  _getIt.registerLazySingleton<AudiobookResumeService>(
    () => AudiobookResumeService(),
  );
  _getIt.registerLazySingleton<HeadlessSessionBootstrap>(
    () => HeadlessSessionBootstrap(),
  );
  _getIt.registerLazySingleton<LastPlaybackSessionStore>(
    () => LastPlaybackSessionStore(),
  );
  _getIt.registerLazySingleton<MediaBrowseService>(
    () => MediaBrowseService(
      _getIt<MediaServerClientFactory>(),
      _getIt<HeadlessSessionBootstrap>(),
      _getIt<AudiobookResumeService>(),
      _getIt<LastPlaybackSessionStore>(),
    ),
  );
  _getIt.registerLazySingleton<SleepTimerController>(
    () => SleepTimerController(_getIt<PlaybackManager>()),
    dispose: (s) => s.dispose(),
  );

  // The single owner of every live stream the client opens. See
  // `lib/playback/live_stream_lease.dart` for why this has to exist: the
  // server only decrements a live stream's consumer count on an explicit
  // close and has no reaper, so an unclosed stream holds a tuner forever.
  //
  // It closes through whatever plugin service is currently active rather than
  // through `PlayerService`, because the registered `PlayerService` routes its
  // own closes back into the lease and would otherwise loop.
  // Every live open written down before its request goes out, so a kill
  // with N pictures up leaves N closes for the next launch, not N streams
  // nobody closes (lib/playback/live_stream_open_journal.dart).
  _getIt.registerLazySingleton<LiveStreamOpenJournal>(
    () => LiveStreamOpenJournal(
      store: SharedPreferencesLiveStreamJournalStore(),
      serverKey: () {
        final client = _currentActiveResolverClient;
        return client == null ? '' : _serverKeyOf(client);
      },
      log: (m) => mtvProbe('MTV-LEASE $m'),
    ),
  );
  _getIt.registerLazySingleton<LiveStreamLease>(() {
    final prefs = _getIt<UserPreferences>();
    final lease = LiveStreamLease(
      closeLiveStream: (id) async {
        final service = _rawPlayerService;
        if (service == null) {
          // Before sign-in there is nothing to send the close with; let the
          // lease owe it rather than record it as done.
          throw StateError('no server session to close $id with');
        }
        await service.closeLiveStream(id);
      },
      maxTuners: prefs.get(UserPreferences.liveTvTunerCount),
      owedStore: SharedPreferencesOwedCloseStore(),
      journal: _getIt<LiveStreamOpenJournal>(),
      log: (m) => mtvProbe('MTV-LEASE $m'),
    );
    lease.attachToAppLifecycle();
    prefs.addListener(() {
      lease.maxTuners = prefs.get(UserPreferences.liveTvTunerCount);
    });
    return lease;
  }, dispose: (l) => l.dispose());
}

MediaServerClient? _currentActiveResolverClient;

/// `<baseUrl>|<userId>`: the key the pending stops and the journal of opens
/// both file their records under (PlaySessionService._serverKey).
String _serverKeyOf(MediaServerClient client) =>
    '${client.baseUrl}|${client.userId ?? ''}';

/// The launch-time closes (pending stops, then the journal's leftovers),
/// waited on before a live open, bounded so a slow server cannot hold one.
Future<void> _awaitLaunchCloses() async {
  final flush = _pendingStopFlush;
  if (flush == null) return;
  try {
    await flush.timeout(_pendingStopWait);
  } catch (_) {}
}

/// Where play sessions the server has not yet been told stopped are kept
/// between launches (a killed app sends nothing). See `PendingStop`.
final PendingStopStore _pendingStopStore = SharedPreferencesPendingStopStore();

/// The launch-time send of those stops for the active server. Resolving
/// anything to play waits for it (bounded by [_pendingStopWait]): a stop sent
/// after the new session opened its live stream would close that stream when
/// the two share an id, which an M3U channel always does.
Future<void>? _pendingStopFlush;
const Duration _pendingStopWait = Duration(seconds: 4);

/// The active plugin's undecorated play session service, which is the only
/// thing that actually sends `/LiveStreams/Close`. Held here so
/// [LiveStreamLease] can reach it without depending on the decorated
/// `PlayerService` that delegates back to the lease.
PlayerService? _rawPlayerService;

void resetActiveStreamResolver() {
  _currentActiveResolverClient = null;
  // Signing out or switching servers ends every live stream this client holds.
  // Without this the tuners stay held on the old server with nothing left in
  // the app that knows how to close them.
  //
  // [_rawPlayerService] is deliberately NOT cleared here: the closes this
  // fires are in flight and still need it. The next sign-in overwrites it.
  if (_getIt.isRegistered<LiveStreamLease>()) {
    unawaited(_getIt<LiveStreamLease>().releaseAll());
  }
}

void setActiveStreamResolver(MediaServerClient client) {
  if (identical(client, _currentActiveResolverClient) &&
      _getIt.isRegistered<MediaStreamResolver>() &&
      _getIt.isRegistered<PlayerService>()) {
    return;
  }

  if (_getIt.isRegistered<MediaStreamResolver>()) {
    _getIt.unregister<MediaStreamResolver>();
  }
  if (_getIt.isRegistered<PlayerService>()) {
    _getIt.unregister<PlayerService>();
  }

  // The live streams the launch's pending stops let go or still own; the
  // journal of opens closes the rest of what a killed launch left open.
  Future<Set<String>> ownedByStops = Future<Set<String>>.value(<String>{});
  final (
    MediaStreamResolver serverResolver,
    PlayerService serverService,
  ) = switch (client.serverType) {
    ServerType.jellyfin => () {
      final p = JellyfinPlugin(client);
      final service = p.createPlaySessionService(
        pendingStops: _pendingStopStore,
      );
      // Sessions a previous launch left unanswered on this server are told
      // now, and every resolve waits for that first (_ensureResolverForItem).
      ownedByStops = service.flushPendingStops().then((report) {
        if (report.sent + report.failed + report.expired > 0) {
          mtvProbe('MTV-PENDSTOP flush $report');
        }
        return report.ownedLiveStreamIds.toSet();
      }, onError: (Object e) {
        mtvProbe('MTV-PENDSTOP flush error ${e.runtimeType}');
        return <String>{};
      });
      return (p.createStreamResolver(), service);
    }(),
    ServerType.emby => () {
      final p = EmbyPlugin(client);
      return (p.createStreamResolver(), p.createPlaySessionService());
    }(),
  };

  // Local-first: completed downloads play from disk instead of streaming,
  // with progress mirrored to the downloads DB (and to the server when
  // reachable).
  _rawPlayerService = serverService;
  final lease = _getIt<LiveStreamLease>();

  // Then whatever else the last launch opened and never closed: a kill with
  // pictures up (section 9 of the multi-picture design). Chained onto the
  // stops, so a stream is closed once, and every live open waits for both.
  final serverKey = _serverKeyOf(client);
  _pendingStopFlush = ownedByStops
      .then(
        (owned) => lease.closeJournalLeftovers(serverKey, alreadyClosed: owned),
      )
      .then((report) {
        if (!report.isEmpty) mtvProbe('MTV-LEASE journal flush $report');
      }, onError: (Object e) {
        mtvProbe('MTV-LEASE journal flush error ${e.runtimeType}');
      });

  final resolver = LocalFirstMediaStreamResolver(
    inner: serverResolver,
    offline: _getIt<OfflineStreamResolver>(),
    lease: lease,
    journal: _getIt<LiveStreamOpenJournal>(),
    beforeLiveOpen: _awaitLaunchCloses,
  );
  final service = LocalAwarePlayerService(
    serverService,
    _getIt<OfflineRepository>(),
    canReachServer: () =>
        !_getIt.isRegistered<ConnectivityService>() ||
        _getIt<ConnectivityService>().canReachServer,
    lease: lease,
    recorder: OfflineProgressRecorder(
      _getIt<OfflineRepository>(),
      userId: () => client.userId,
    ),
  );

  _getIt.registerSingleton<MediaStreamResolver>(resolver);
  _getIt.registerSingleton<PlayerService>(service);

  final manager = _getIt<PlaybackManager>();
  // The lease's self-check (2026-11-10): a hold the resolver adopted for the
  // main player lives while the player plays its stream, plus a short grace.
  lease.watchPlaying(() => <String?>[manager.currentResolution?.liveStreamId]);
  // The main player alone asks for the away ladder first (round 19); the
  // registered resolver above stays today's path for the small picture and
  // the guide's preview. A hand-off to another screen (AirPlay, DLNA)
  // resolves through its own server's plugin resolver, for the receiver's
  // profile, and writes down, holds and closes its live stream itself
  // (lib/data/services/cast/receiver_live_stream.dart).
  final away = _getIt.isRegistered<AwayLiveRouter>()
      ? _getIt<AwayLiveRouter>()
      : null;
  if (away != null) {
    away.gateway = ServerAwayLiveGateway(client);
    manager.setResolver(
      AwayLiveMediaStreamResolver(inner: resolver, router: away),
    );
    manager.setPlayerService(AwayLivePlayerService(service, away));
  } else {
    manager.setResolver(resolver);
    manager.setPlayerService(service);
  }

  _currentActiveResolverClient = client;
}

Future<void> _ensureResolverForItem(dynamic item) async {
  if (item is! AggregatedItem) return;
  final factory = _getIt<MediaServerClientFactory>();
  final client = factory.getClientIfExists(item.serverId);
  if (client == null) return;
  setActiveStreamResolver(client);
  final flush = _pendingStopFlush;
  if (flush != null) {
    try {
      await flush.timeout(_pendingStopWait);
    } catch (_) {
      // A slow server must not hold playback; the flush carries on.
    }
  }
}
