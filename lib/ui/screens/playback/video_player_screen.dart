import 'dart:async';
import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:screen_brightness_platform_interface/screen_brightness_platform_interface.dart';
import 'package:volume_controller/volume_controller.dart';
import 'package:window_manager/window_manager.dart';

import '../../../house_sync/house_sync.dart';
import '../../../house_sync/house_sync_words.dart';
import '../../../playback/caption_clearance.dart';
import '../../../playback/queue_item_change.dart';
import '../../../playback/subtitle_style.dart';
import '../../../util/fullscreen_helper.dart';
import '../../../util/scroll_sensitivity_binding.dart';
import '../../widgets/player_volume_control.dart';
import '../../widgets/playback/playback_time_row.dart';
import '../../widgets/playback/seek_icons.dart';
import '../../widgets/playback/trickplay.dart';
import '../../widgets/playback/trickplay_tile_image.dart';

import '../../../playback/failure/playback_failure_controller.dart';
import '../../../playback/failure/playback_failure_feed.dart';
import '../../../playback/html_video_backend.dart';
import '../../../playback/aether_backend.dart';
import '../../../playback/engine_transport.dart';
import '../../../util/screen_reader_announce.dart';
import '../../../playback/transport_scan.dart';
import '../../../playback/playing_quality.dart';
import '../../../playback/media_kit_player_backend.dart';
import '../../widgets/aether_video_view.dart';
import '../../../playback/playback_lifecycle_handler.dart';
import '../../../playback/playback_profile_diagnostics.dart';
import '../../../playback/hdr_stream_capability.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/models/chapter_display.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/models/media_segment.dart';
import '../../../data/models/trickplay_info.dart';
import '../../../data/models/trickplay_prefetch_planner.dart';
import '../../../data/models/trickplay_preview_layout.dart';
import '../../../data/services/cast/airplay_provider.dart';
import '../../../data/services/cast/airplay_relay_host.dart';
import '../../../data/services/cast/cast_service.dart';
import '../../../data/services/cast/native_cast_channel.dart';
import '../../../data/services/cast/receiver_stream_url.dart'
    show ReceiverCannotReachServer;
import '../../../data/services/cast/cast_target.dart';
import '../../../data/services/cast/native_airplay_channel.dart';
import '../../../data/services/cast/native_dlna_channel.dart';
import '../../../data/services/end_of_show_facts.dart';
import '../../../data/services/end_of_show_watched.dart';
import '../../../data/services/item_deletion.dart';
import '../../../data/services/media_segment_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/theme_music_service.dart';
import '../../../platform/pip_service.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/audio_labels.dart';
import '../../../util/subtitle_language_filter.dart';
import '../../../util/subtitle_track_logic.dart';
import '../../../util/auto_hdr_switcher.dart';
import '../../../util/episode_playability.dart';
import '../../../playback/hdr_composition.dart';
import '../../../playback/hdr_output_controller.dart';
import '../../../playback/hdr_overlay_channel.dart';
import 'failure/playback_failure_overlay.dart';
import 'hdr_overlay_capture.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/play_method_label.dart';
import '../../../util/platform_detection.dart';
import '../../../util/playback_time_label.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/player_chrome/player_chrome_constants.dart';
import '../../widgets/player_chrome/player_control_button.dart';
import '../../widgets/player_chrome/player_info_block.dart';
import '../../widgets/subtitle_preview.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../widgets/remote_play_to_session_dialog.dart';
import '../../widgets/track_selector_dialog.dart';
import '../../widgets/playback/player_loading_overlay.dart';
import '../../widgets/playback/skip_segment_overlay.dart';
import '../../widgets/playback/next_up_overlay.dart';
import '../../widgets/playback/still_watching_dialog.dart';
import '../../widgets/playback/stream_info_dialog.dart';
import '../house_sync/house_sync_sheet.dart';
import '../../widgets/syncplay/syncplay_player_button.dart';
import '../../../syncplay/syncplay_manager.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/adaptive_quality_service.dart';
import '../../../data/services/log_service.dart' show LogLevel;
import '../../../playback/airplay_hand_off_decision.dart';
import '../../../playback/airplay_server_reach.dart';
import '../../widgets/video_quality_labels.dart';
import '../../../playback/end_of_show.dart';
import '../../widgets/end_of_show_question.dart';
import '../../widgets/floating_notification.dart';
import '../../widgets/progress_snack_bar.dart';
import '../../../util/remote_subtitle_labels.dart';
import '../../../util/subtitle_appearance_schedule.dart';
import '../../../playback/media3_player_backend.dart';
import '../../../playback/tizen_player_backend.dart';
import 'playback_takeover.dart';
import 'osd_buttons.dart';
import 'appletv_player_host_screen.dart' show AppleTvPlayerHostScreen;
import 'go_to_show_page.dart';
import 'phone_controls/phone_playback_controls.dart';
import 'phone_controls/phone_track_sheet.dart';
import 'phone_player_captions.dart';
import 'track_menus.dart';
import '../../widgets/playback/airplay_route_button.dart';
import 'touch_player.dart';
import '../../widgets/adaptive/adaptive_layout.dart';
import '../../../playback/info/playback_info.dart';
import '../../../util/idiom/apple_tv_accessibility.dart';
import '../../../util/system_motion.dart';
import '../livetv/overlay/live_overlay_constants.dart';
import '../livetv/overlay/live_playback_overlay.dart' show LiveOverlayControl;
import '../livetv/overlay/playback_control_order.dart';
import 'playback_info_panel.dart';
import 'bringup_failure_notice.dart';
import 'package:video_player/video_player.dart';
import '../../widgets/focus/focus_lift.dart';
import '../../widgets/player_chrome/player_glass_pane.dart';
import '../../../data/services/cast/cast_provider.dart' show castDiag;
import '../../../util/viewer_failure_log.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../playback/remote_playback_commands.dart';
import '../../widgets/emergency_alerts/emergency_alert_strip.dart' show EmergencyAlertStripLift;

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV).
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// How long a transient readout (volume, brightness) takes to come and go:
/// the chrome's fade, or a cut under Reduce Motion. Read at use: tvOS does
/// not put Reduce Motion in MediaQuery.
Duration _transientFade(BuildContext context) => systemReduceMotion(context)
    ? Duration.zero
    : PlayerChromeConstants.transientFade;

/// A secondary slider (the volume menu, a cast device's volume) in the
/// theme's range colours, the same ones the seek bar uses, instead of the
/// accent on a fixed white track.
SliderThemeData _rangeSliderTheme(BuildContext context) =>
    SliderTheme.of(context).copyWith(
      activeTrackColor: AppColorScheme.rangeProgress,
      inactiveTrackColor: AppColorScheme.rangeTrack,
      thumbColor: AppColorScheme.rangeThumb,
      overlayColor: AppColorScheme.rangeThumb.withValues(alpha: 0.2),
    );

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen>
    with WidgetsBindingObserver, WindowListener {
  static final _camelCaseSpaceRe = RegExp(r'(?<=[a-z])(?=[A-Z])');
  static const _streamLoadingLabel = 'Loading Stream...';
  static const _tvTemporarySpeed = 2.0;
  static const _tvTemporarySpeedHoldDelay = Duration(milliseconds: 420);
  static const _seekPromptSuppressionDuration = Duration(milliseconds: 1200);
  static const _seekDragPromptSuppressionDuration = Duration(seconds: 4);
  static const _scrubSeekConvergeTolerance = Duration(milliseconds: 800);
  static const _scrubSeekConvergeTimeout = Duration(seconds: 2);

  final _manager = GetIt.instance<PlaybackManager>();

  /// The TV server going away under the picture (the owner, 2026-10-24). In the
  /// phone's mode the card goes up only when the server does not answer;
  /// everything else is this screen's own handling, as before. The reopen
  /// brings the same item back at the last position that moved.
  late final PlaybackFailureController _failure = PlaybackFailureController(
    reopen: _reopenAfterServerLost,
    dataBudget: () async => null,
    serverLossOnly: true,
  );
  late final PlaybackFailureFeed _failureFeed =
      PlaybackFailureFeed(_failure, _manager);

  // media_kit isn't registered on platforms that run a different backend, so
  // ask the container rather than listing them.
  final MediaKitPlayerBackend? _backend =
      GetIt.instance.isRegistered<MediaKitPlayerBackend>()
      ? GetIt.instance<MediaKitPlayerBackend>()
      : null;
  final _prefs = GetIt.instance<UserPreferences>();
  final _autoHdrSwitcher = AutoHdrSwitcher();
  final _clientFactory = GetIt.instance<MediaServerClientFactory>();
  final _castService = GetIt.instance<CastService>();
  final _nativeDlna = GetIt.instance<NativeDlnaChannel>();
  final _nativeAirPlay = GetIt.instance<NativeAirPlayChannel>();
  final _pipService = GetIt.instance<PipService>();
  final _lifecycleHandler = GetIt.instance<PlaybackLifecycleHandler>();
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  final _screensaverController = GetIt.instance<ScreensaverController>();
  final SyncPlayManager? _syncPlayManager =
      GetIt.instance.isRegistered<SyncPlayManager>()
      ? GetIt.instance<SyncPlayManager>()
      : null;
  late MediaSegmentService _segmentService;

  PlayerBackend? get _activeBackend => _manager.backend;

  MediaKitPlayerBackend? get _activeMediaKitBackend {
    final backend = _activeBackend;
    return backend is MediaKitPlayerBackend ? backend : null;
  }

  /// The backend whose mpv statistics overlay this screen can toggle, or null
  /// where that libmpv build has none. Resolved like [_hdrBackend].
  MediaKitPlayerBackend? get _mpvStatsBackend {
    final backend = _activeMediaKitBackend ?? _backend;
    return backend is MediaKitPlayerBackend && backend.supportsMpvStats
        ? backend
        : null;
  }

  Media3PlayerBackend? get _activeMedia3Backend {
    final backend = _activeBackend;
    return backend is Media3PlayerBackend ? backend : null;
  }

  final HdrOverlayChannel _hdrOverlayChannel = HdrOverlayChannel();

  ValueNotifier<HdrOutputStatus>? _hdrStatus;
  ValueNotifier<bool>? _hdrRendererCycling;

  void _onHdrStatusChanged() {
    if (mounted) setState(() {});
  }

  /// Whether the video area must be left transparent for the native window
  /// to show through. False while the renderer is being recreated for a
  /// monitor crossing: the runner is see-through then and mpv has no frame
  /// to put behind it, so the screen paints black rather than the desktop.
  bool get _videoShowsThrough =>
      _nativeHdrEngaged && !(_hdrRendererCycling?.value ?? false);

  /// The HDR-output line for the playback info sheet, or null on platforms
  /// where there is nothing to say. Reports the outcome and, when it did not
  /// engage, why.
  String? _hdrOutputRow(AppLocalizations l10n, {bool hdrTonemapped = false}) {
    final backend = _hdrBackend;
    if (backend == null) return null;
    final status = backend.hdrOutput.status.value;
    // Engaged, but this display is not receiving HDR - the window sits on a
    // monitor without it.
    if (status.isActive && hdrTonemapped) {
      return l10n.hdrOutputActiveTonemapped;
    }
    return switch (status) {
      HdrOutputStatus.active => l10n.hdrOutputActive(
        HdrOutputController.activeOutputFormat,
      ),
      HdrOutputStatus.displayNotInHdrMode => l10n.hdrOutputDisplayNotHdr,
      HdrOutputStatus.contentIsSdr => l10n.hdrOutputContentSdr,
      HdrOutputStatus.disabledByPreference => l10n.hdrOutputDisabled,
      HdrOutputStatus.failed => l10n.hdrOutputFailed,
    };
  }

  /// The backend whose HDR output this screen presents, or null on platforms
  /// without the native window.
  MediaKitPlayerBackend? get _hdrBackend =>
      PlatformDetection.supportsNativeHdrWindow
      ? (_activeMediaKitBackend ?? _backend)
      : null;

  /// Whether mpv currently renders into its own native window.
  bool get _nativeHdrEngaged => _hdrBackend?.hdrOutput.isEngaged ?? false;

  /// Whether a route sits above the player - a track picker, the info sheet,
  /// any dialog. In overlay mode this stops the capture *and* stands the
  /// video window down, since routes live outside the captured subtree and
  /// the video would cover them; in DWM mode it does neither.
  bool get _routeCovered => !(ModalRoute.of(context)?.isCurrent ?? true);

  HtmlVideoBackend? get _activeHtmlVideoBackend {
    final backend = _activeBackend;
    return backend is HtmlVideoBackend ? backend : null;
  }

  bool _controlsVisible = true;
  Timer? _hideTimer;
  // Spec §4.1 Stage 2: the detail panel above the transport rows. Stage 1 is
  // `_controlsVisible`; Stage 0 is neither. Down expands, Up/Back collapse
  // (spec §4.5), and the bar never auto-hides while it is up (spec §4.6).
  bool _infoExpanded = false;
  final _infoOverviewScroll = ScrollController();
  PlaybackInfo? _infoCache;
  String? _infoCacheKey;
  bool _displayPlaying = false;
  Timer? _displayPlayingDebounce;
  Timer? _endsAtTicker;
  bool _isSeeking = false;
  double _seekValue = 0;
  Duration? _pendingScrubSeekTarget;
  Duration? _lastScrubCommitTarget;
  int _scrubSeekCommitId = 0;
  bool _wasPlayingBeforeScrubPause = false;
  // True for a paused scrub session's whole lifetime; unlike
  // _wasPlayingBeforeScrubPause, doesn't imply resuming afterward.
  bool _isPausedScrubActive = false;
  final Set<int> _prefetchedTrickplayIndexes = {};
  bool _touchTrickplayPrefetchStarted = false;
  Duration? _hoverPosition;
  double? _topOverlayHeight;
  double? _bottomOverlayHeight;
  final GlobalKey _topOverlayKey = GlobalKey();
  final GlobalKey _bottomOverlayKey = GlobalKey();

  /// The control bar's height the subtitles were last placed clear of; null
  /// while the bar is hidden (round 11; [subtitleOffsetForPhoneBar]).
  double? _subtitleBarPushed;
  bool _subtitleBarSyncScheduled = false;
  late ZoomMode _zoomMode;
  double _audioDelay = 0.0;
  double _subtitleDelay = 0.0;
  bool _subtitleActive = false;
  int? _subtitleIndexBeforeQuickOff;
  bool _subtitleReapplyRetryScheduled = false;
  bool _isStopping = false;

  /// The end-of-show facts for [_endOfShowFactsFor] ([_resolveEndOfShowFacts]).
  EndOfShowFacts _endOfShowFacts = EndOfShowFacts.none;
  String? _endOfShowFactsFor;

  /// The end-of-show question is on screen ([_leaveOrAsk]).
  bool _endOfShowOpen = false;
  bool _readyToPop = false;
  bool _didRestoreSystemUiOnExit = false;
  DateTime? _suppressTvLifecycleExitUntil;
  bool _isOsdLocked = false;
  String? _remotePlaybackState;
  int _remotePositionTicks = 0;
  double? _remoteVolume;
  DateTime? _lastCastErrorAt;
  String? _lastCastErrorMessage;
  DateTime? _lastPlaybackErrorAt;
  String? _lastPlaybackErrorMessage;
  bool _isInPiP = false;
  final GlobalKey _videoSurfaceKey = GlobalKey();
  bool _forcedLandscape = false;
  double _playerVolume = 100.0;
  static const double _scrollWheelNotch = 40.0;
  double _scrollWheelAccumulated = 0.0;
  double _volumeBeforeMute = 1.0;
  int _media3VolumeBoostLevel = 0;

  /// iPhone and iPad: whether the system says this picture can go in the
  /// corner (`PipService.isPipPossible`), which draws the toolbar's button.
  bool _pipPossible = false;
  StreamSubscription<bool>? _pipPossibleSub;
  bool _didHandleBackgroundSuspend = false;
  bool _videoNeedsReattachAfterScreenOff = false;
  Timer? _tvBackgroundExitTimer;
  Timer? _tvTemporarySpeedHoldTimer;
  DateTime? _suppressBackNavigationUntil;
  bool _isPlayerMutationInFlight = false;
  Duration? _positionBeforeScreenLock;
  StreamSubscription<bool>? _screenLockSub;
  StreamSubscription<bool>? _screensaverPlayingSub;
  StreamSubscription<void>? _completedSub;
  bool _isRestoringPosition = false;
  DateTime? _suppressSeekPromptsUntil;
  bool _wasPlayingBeforeScreenLock = false;
  LogicalKeyboardKey? _tvTemporarySpeedHoldKey;
  bool _tvTemporarySpeedHoldActive = false;
  double? _tvTemporarySpeedRestoreSpeed;

  MediaSegment? _skipSegment;
  Duration? _skipTo;

  /// True when the auto-hide setting is on for the current segment.
  bool _skipSegmentAutoHideEnabled = false;

  /// True while the auto-hide cooldown is still running.
  bool _skipSegmentAutoHidePending = false;
  Timer? _skipSegmentAutoHideTimer;
  bool _showNextUp = false;
  AggregatedItem? _nextUpItem;
  bool _nextUpDismissed = false;
  bool _isNextUpAdvancing = false;
  int _consecutiveEpisodes = 0;

  /// The item "Still watching?" and Next Up last counted.
  late final QueueItemChange _queueItem = QueueItemChange(_queueItemId());

  String? _queueItemId() {
    try {
      final item = _queue.currentItem;
      return item == null ? null : MediaStreamResolver.extractItemId(item);
    } catch (_) {
      return null;
    }
  }
  StreamSubscription? _positionSub;
  StreamSubscription? _queueSub;
  StreamSubscription<PlayerBackend>? _backendSub;
  StreamSubscription<PlaybackBringupState>? _bringupSub;

  // Captions the player found inside the video (a broadcast recording lists
  // none of its own), held as the live player holds them: the id only means
  // something to the backend that reported it. See [PhonePlayerCaptions].
  int? _captionTrackId;
  bool _captionTrackApplied = false;
  StreamSubscription<void>? _tracksChangedSub;
  final _phoneCaptions = PhonePlayerCaptions();
  StreamSubscription? _pipChangedSub;
  StreamSubscription? _pipActionSub;
  StreamSubscription? _playingSub;
  StreamSubscription? _bufferingSub;
  StreamSubscription<Map<String, dynamic>>? _dlnaEventsSub;
  StreamSubscription<Map<String, dynamic>>? _airPlayEventsSub;
  StreamSubscription<Map<String, dynamic>>? _media3ActivityActionSub;
  final Map<String, List<Map<String, dynamic>>> _media3CastPeopleCache = {};

  TrickplayInfo? _trickplayInfo;
  String? _trickplayMediaSourceId;
  int _trickplayLoadGeneration = 0;
  static const int _trickplayFrameWidth = 320;

  final _overlayFocus = NamedFocusNode(debugLabel: 'VideoPlayerOverlay');
  final _tvSeekbarFocus = NamedFocusNode(debugLabel: 'video_player_tv_seekbar');
  final _tvSkipSegmentFocus = NamedFocusNode(
    debugLabel: 'video_player_tv_skip_segment',
  );
  final _tvNextUpPlayFocus = NamedFocusNode(
    debugLabel: 'video_player_tv_next_up_play',
  );
  final _tvNextUpDismissFocus = NamedFocusNode(
    debugLabel: 'video_player_tv_next_up_dismiss',
  );
  final _tvTransportFirstFocus = NamedFocusNode(
    debugLabel: 'video_player_tv_transport_first',
  );
  final _tvBottomPrimaryFocus = NamedFocusNode(
    debugLabel: 'video_player_tv_bottom_primary',
  );
  final _tvSecondaryFocus = NamedFocusNode(debugLabel: 'video_player_tv_secondary');
  final _tvTransportLastFocus = NamedFocusNode(
    debugLabel: 'video_player_tv_transport_last',
  );
  final _tvSecondaryLastFocus = NamedFocusNode(
    debugLabel: 'video_player_tv_secondary_last',
  );
  bool _seekbarFocused = false;
  bool _isDesktopFullscreen = false;
  bool _isAlwaysOnTop = false;
  bool? _wasAlwaysOnTopOnEntry;
  bool? _wasDesktopFullscreenOnEntry;

  LogicalKeyboardKey? _seekDirection;
  int _seekRepeatCount = 0;

  double _brightnessValue = 0.5;
  double _systemVolume = 1.0;
  bool _showVolumeOverlay = false;
  bool _showBrightnessOverlay = false;
  Timer? _volumeOverlayTimer;
  Timer? _persistVolumeTimer;
  Timer? _brightnessOverlayTimer;
  Timer? _zoomModeToastTimer;
  OverlayEntry? _zoomModeToastOverlay;
  StreamSubscription<double>? _brightnessListenerSub;
  StreamSubscription<double>? _volumeListenerSub;
  double? _pendingMobileSystemVolume;
  bool _isApplyingMobileSystemVolume = false;
  double _verticalDragStartY = 0.0;
  double _verticalDragStartValue = 0.0;
  bool _verticalDragIsVolume = false;
  bool _verticalDragIgnored = false;
  Offset? _doubleTapDownPosition;
  DateTime? _lastSeekTime;
  bool _showSkipForward = false;
  bool _showSkipBackward = false;
  Timer? _skipForwardTimer;
  Timer? _skipBackwardTimer;
  int _skipForwardAccum = 0;
  int _skipBackwardAccum = 0;
  PlaybackBringupState _bringupState = const PlaybackBringupState.idle();
  PlayerState get _state => _manager.state;
  QueueService get _queue => _manager.queueService;

  MediaServerClient _clientForItem(AggregatedItem item) {
    return _clientFactory.getClientIfExists(item.serverId) ??
        GetIt.instance<MediaServerClient>();
  }

  MediaServerClient _clientForQueueItem(dynamic item) {
    if (item is AggregatedItem) {
      return _clientForItem(item);
    }
    if (item is Map) {
      final serverId =
          (item['ServerId']?.toString()) ?? (item['serverId']?.toString());
      if (serverId != null && serverId.isNotEmpty) {
        return _clientFactory.getClientIfExists(serverId) ??
            GetIt.instance<MediaServerClient>();
      }
    }
    return GetIt.instance<MediaServerClient>();
  }

  Map<String, dynamic>? _rawDataForQueueItem(dynamic item) {
    if (item is AggregatedItem) return item.rawData;
    if (item is Map) return item.cast<String, dynamic>();
    return null;
  }

  String? _itemIdForQueueItem(dynamic item) {
    if (item is AggregatedItem) return item.id;
    if (item is Map) {
      final id = item['Id'] ?? item['id'];
      return id?.toString();
    }
    return null;
  }

  String? _serverIdForQueueItem(dynamic item) {
    if (item is AggregatedItem) {
      return item.serverId;
    }
    if (item is Map) {
      final raw = item['ServerId'] ?? item['serverId'];
      return raw?.toString();
    }
    return null;
  }

  bool _isPrerollQueueItem(dynamic item) {
    final raw = _rawDataForQueueItem(item);
    return raw?['__moonfinIsPreroll'] == true;
  }

  bool get _isCurrentPreroll => _isPrerollQueueItem(_queue.currentItem);

  bool _queueItemIsFavorite(dynamic item) {
    if (item is AggregatedItem) {
      return item.isFavorite;
    }

    final raw = _rawDataForQueueItem(item);
    final userData = raw?['UserData'];
    if (userData is Map) {
      return userData['IsFavorite'] as bool? ?? false;
    }

    return false;
  }

  Future<void> _toggleCurrentItemFavorite() async {
    final item = _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) {
      return;
    }

    final isFavorite = _queueItemIsFavorite(item);
    try {
      final mutations = ItemMutationRepository(_clientForQueueItem(item));
      await mutations.setFavorite(itemId, isFavorite: !isFavorite);
      if (!mounted) {
        return;
      }

      setState(() {
        final raw = _rawDataForQueueItem(item);
        if (raw == null) {
          return;
        }
        final existingUserData = raw['UserData'];
        final userData = existingUserData is Map<String, dynamic>
            ? existingUserData
            : (existingUserData is Map
                  ? existingUserData.cast<String, dynamic>()
                  : <String, dynamic>{});
        userData['IsFavorite'] = !isFavorite;
        raw['UserData'] = userData;
      });
    } catch (error) {
      // Standing rule 13: the failure goes to the diagnostic log and the
      // viewer gets one plain sentence, never the exception's own words.
      logViewerFailure('Video player: changing the favourite failed', error);
      if (!mounted) {
        return;
      }
      _showThrottledPlaybackError(
        AppLocalizations.of(context).contextMenuStopSuggestingFailed,
      );
    }
  }

  void _syncPrerollOsdState() {
    if (!_isCurrentPreroll) return;
    _hideTimer?.cancel();
    if (!_controlsVisible && !_isOsdLocked) return;
    setState(() {
      _controlsVisible = false;
      _isOsdLocked = false;
    });
  }

  bool _canDownloadRemoteSubtitles(AggregatedItem item) {
    final user = GetIt.instance<UserRepository>().currentUser;
    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';

    return (user?.canManageSubtitles ?? false) &&
        item.mediaSources.isNotEmpty &&
        item.type != 'Photo' &&
        item.type != 'Book' &&
        !isAudio;
  }

  Future<Map<String, dynamic>?> _awaitDownloadedSubtitle(
    AggregatedItem currentItem,
    Set<int> existingIndexes,
  ) {
    return awaitNewSubtitleStream(
      client: _clientForItem(currentItem),
      item: currentItem,
      existingIndexes: existingIndexes,
      keepGoing: () => mounted,
    );
  }

  Future<void> _downloadRemoteSubtitles(
    AggregatedItem item,
    List<Map<String, dynamic>> subtitleStreams,
    List<Map<String, dynamic>> audioStreams,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final client = _clientForItem(item);
    final language = remoteSubtitleLanguage(subtitleStreams, audioStreams);

    List<Map<String, dynamic>> results;
    try {
      results = await withProgressSnackBar(
        messenger,
        AppLocalizations.of(context).searchingSubtitles,
        () =>
            client.itemsApi.searchRemoteSubtitles(item.id, language: language),
      );
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(
              error,
              AppLocalizations.of(context),
              action: AppLocalizations.of(context).search,
            ),
          ),
        ),
      );
      return;
    }

    if (!mounted) return;
    if (results.isEmpty) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).noRemoteSubtitlesFound(language),
          ),
        ),
      );
      return;
    }

    final l10n = AppLocalizations.of(context);
    final result = await TrackSelectorDialog.show(
      context,
      title: l10n.downloadSubtitles,
      options: results.map((subtitle) {
        final label =
            subtitle['Name'] as String? ??
            subtitle['Author'] as String? ??
            l10n.subtitles;
        final subtitleText = remoteSubtitleDetails(subtitle, l10n);
        return TrackOption(
          label: label,
          subtitle: subtitleText.isNotEmpty ? subtitleText : null,
          subtitleMaxLines: 2,
          badges: remoteSubtitleFlags(subtitle, l10n),
        );
      }).toList(),
    );

    if (!mounted || result == null || result >= results.length) return;

    final subtitleId = results[result]['Id']?.toString();
    if (subtitleId == null || subtitleId.isEmpty) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).selectedSubtitleInvalid),
        ),
      );
      return;
    }

    final existingIndexes = subtitleStreams
        .map((stream) => stream['Index'] as int?)
        .whereType<int>()
        .toSet();

    try {
      final newStream = await withProgressSnackBar(
        messenger,
        AppLocalizations.of(context).downloadingSubtitle,
        () async {
          await client.itemsApi.downloadRemoteSubtitle(item.id, subtitleId);
          return _awaitDownloadedSubtitle(item, existingIndexes);
        },
      );
      if (!mounted) return;

      if (newStream != null) {
        final streamIndex = newStream['Index'] as int?;
        if (streamIndex != null) {
          unawaited(
            _runSinglePlayerMutation(
              'downloaded_subtitle_$streamIndex',
              () => _manager.changeSubtitleTrack(
                streamIndex,
                refreshStreams: true,
              ),
            ).then((_) {
              if (mounted) _syncSubtitleActive();
            }),
          );
        }
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).subtitleDownloadedSelected(
                newStream['DisplayTitle'] as String? ??
                    newStream['Title'] as String? ??
                    newStream['Language'] as String? ??
                    AppLocalizations.of(context).unknown,
              ),
            ),
          ),
        );
        return;
      }

      messenger.showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).subtitleDownloadedPending),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(
              error,
              AppLocalizations.of(context),
              action: AppLocalizations.of(context).download,
            ),
          ),
        ),
      );
    }
  }

  MediaSegmentService _createSegmentService([AggregatedItem? item]) {
    final client = item != null
        ? _clientForItem(item)
        : GetIt.instance<MediaServerClient>();
    return MediaSegmentService(
      client,
      FeatureDetector(serverType: client.serverType, serverVersion: ''),
      _prefs,
    );
  }

  void _ensureDesktopOverlayFocus() {
    if (!(PlatformDetection.isDesktop || PlatformDetection.isWeb)) return;
    if (_overlayFocus.hasFocus) return;
    _overlayFocus.requestFocus();
  }

  List<Map<String, dynamic>> _streamMaps(dynamic raw) {
    if (raw is! List) {
      return const <Map<String, dynamic>>[];
    }
    return raw.whereType<Map>().map((e) => e.cast<String, dynamic>()).toList();
  }

  List<Map<String, dynamic>> _currentPlaybackMediaStreams() {
    final resolutionStreams = _manager.currentResolution?.mediaStreams;
    if (resolutionStreams != null && resolutionStreams.isNotEmpty) {
      return resolutionStreams;
    }

    final item = _queue.currentItem;
    if (item is AggregatedItem) {
      return item.mediaStreams;
    }

    if (item is String) {
      final offlineMeta = _manager.currentOfflineMetadata;
      return _streamMaps(offlineMeta?['MediaStreams']);
    }

    if (item is Map) {
      return _streamMaps(item['MediaStreams']);
    }

    return const <Map<String, dynamic>>[];
  }

  bool _isHdrPlaybackContent() {
    if (_isCurrentPreroll) {
      return false;
    }

    final streams = _currentPlaybackMediaStreams();
    for (final stream in streams) {
      if (!HdrStreamCapability.isVideoStream(stream)) continue;
      if (HdrStreamCapability.isDolbyVisionVideoStream(stream) ||
          HdrStreamCapability.isHdr10PlusVideoStream(stream)) {
        return true;
      }

      final rangeType =
          (stream['VideoRangeType']?.toString() ??
                  stream['VideoRange']?.toString() ??
                  '')
              .toUpperCase();
      if (rangeType.isEmpty || rangeType == 'SDR') {
        continue;
      }
      if (rangeType.contains('HDR') ||
          rangeType.contains('DOVI') ||
          rangeType.contains('HLG')) {
        return true;
      }
    }

    return false;
  }

  Future<void> _syncAutoHdrSwitching() async {
    if (!PlatformDetection.isWindows) return;
    final behavior = _prefs.get(UserPreferences.autoHdrSwitchingBehavior);
    final switched = await _autoHdrSwitcher.sync(
      behavior: behavior,
      isHdrContent: _isHdrPlaybackContent(),
      isDesktopFullscreen: _isDesktopFullscreen,
    );
    // Only on a real mode change: the window did not move, so nothing else
    // tells the native path.
    if (switched) {
      _hdrBackend?.refreshNativeHdrForDisplayState();
    }
  }

  @override
  void initState() {
    super.initState();
    RemotePlaybackCommands.register(_onRemoteCommand);
    // The Sync screens button follows the live sync (house_sync.dart).
    _houseSync = HouseSync.instance..status.addListener(_onHouseSyncStatus);
    if (PlatformDetection.isTV || PlatformDetection.isMobile) {
      // The decoder wants every megabyte a constrained box has, and a stale
      // IME binding swallows d-pad presses mid-playback. Desktop keeps its
      // artwork cache, it has the memory to spare and hops in and out of
      // playback far more often.
      releaseImageMemoryForPlayback();
      detachTextInputForPlayback();
    }
    final hdrBackend = _hdrBackend;
    if (hdrBackend != null) {
      // Engagement finishes at the tail of play(), after the last build, and
      // swaps which video surface this screen shows - listen so the swap does
      // not wait for an unrelated rebuild.
      _hdrStatus = hdrBackend.hdrOutput.status
        ..addListener(_onHdrStatusChanged);
      _hdrRendererCycling = hdrBackend.nativeRendererCycling
        ..addListener(_onHdrStatusChanged);
      // Only this screen can present the native window; Live TV and the mini
      // player share the backend but can only render the texture. play() may
      // have run before this screen mounted and been refused for lack of a
      // presenter; decide again now that one exists.
      unawaited(hdrBackend.ensureNativeHdrForPresenter(this));
    }
    _screensaverController.setPlaybackActive(true);
    _screensaverPlayingSub = _state.playingStream.listen(
      _screensaverController.setPlaybackActive,
    );
    if (PlatformDetection.useNativeVideoSurface) {
      _subtitleActive = (_manager.subtitleStreamIndex ?? -1) >= 0;
    }
    _themeMusicService.setExternalAudioActive(true);
    _segmentService = _createSegmentService();
    _zoomMode = _prefs.get(UserPreferences.playerZoomMode);
    // Media3 only takes the zoom mode from this call, and the backend change it
    // listens for never fires when it was already the one playing.
    unawaited(_syncMedia3ZoomMode());
    _bringupState = _manager.bringupState;
    _bringupSub = _manager.bringupStateStream.listen((state) {
      if (!mounted) return;
      setState(() {
        _bringupState = state;
      });
      _showBringupFailureIfAny(state);
      unawaited(_syncAutoHdrSwitching());
      unawaited(_syncMedia3ZoomMode());
    });
    _syncPlayManager?.addListener(_onSyncPlayChanged);
    _prefs.addListener(_syncMediaQueuingPreference);
    _syncMediaQueuingPreference();
    _applySubtitleStyle();
    _scheduleHide();
    _startEndsAtTicker();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    if (PlatformDetection.isMobile) {
      // iPhone: the picture follows the phone (the owner's decision 8.2); iPad:
      // no request at all. Android phones still open in landscape.
      // See PlayerOrientationPolicy.
      if (PlayerOrientationPolicy.forcesLandscapeOnOpen) {
        _forcedLandscape = true;
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
      }
    } else if (!PlatformDetection.isTV) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
        DeviceOrientation.portraitUp,
      ]);
    }
    WidgetsBinding.instance.addObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.addListener(this);
    }
    _loadSegmentsForCurrentItem();
    _resolveEndOfShowFacts();
    unawaited(_syncAutoHdrSwitching());
    _positionSub = _state.positionStream.listen(_onPositionUpdate);
    _failure.addListener(_onFailureChanged);
    _failureFeed.attach();
    _completedSub = _manager.sessionEndedStream.listen((_) {
      if (!mounted || _isStopping) return;
      // The release before a reconnect's reopen is not the end of the show.
      if (_failure.isFailing) return;
      unawaited(_leaveOrAsk(EndOfShowTrigger.ended));
    });
    _listenForPlayerTrackChanges();
    AppleTvAccessibility.instance.addListener(_onSystemCaptionsChanged);
    _backendSub = _manager.backendChangedStream.listen((backend) {
      _listenForPlayerTrackChanges();
      if (backend is Media3PlayerBackend) {
        unawaited(_syncMedia3ZoomMode());
        _syncMedia3VolumeBoostLevel();
      } else {
        _syncMedia3VolumeBoostLevel(resetWhenUnavailable: true);
      }
      // Re-apply the desktop player volume whenever the backend (re)appears.
      if (PlatformDetection.isDesktop) {
        unawaited(backend.setVolume(_playerVolume));
      }
      if (!mounted) return;
      setState(() {});
    });
    _syncMedia3VolumeBoostLevel(resetWhenUnavailable: true);
    if (PlatformDetection.isTV) {
      _tvSeekbarFocus.addListener(_onSeekbarFocusChange);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showControls(focusSeekbar: true);
      if (PlatformDetection.useNativeVideoSurface) {
        _syncSubtitleActive();
      }
      _showBringupFailureIfAny(_bringupState);
      unawaited(_pushMedia3UiMetadata());
      unawaited(_syncAutoHdrSwitching());
    });
    if (PlatformDetection.isAndroid || PlatformDetection.isIOS) {
      _dlnaEventsSub = _nativeDlna.dlnaEventStream().listen(
        (e) => _onRemoteEvent(
          e,
          expectedKind: 'dlna',
          castKind: CastTargetKind.dlna,
        ),
        onError: (_) {},
      );
      if (PlatformDetection.isIOS) {
        _airPlayEventsSub = _nativeAirPlay.airPlayEventStream().listen(
          _onAirPlayEvent,
          onError: (_) {},
        );
        // A route that becomes an Apple TV while this screen is up is the
        // viewer sending the picture, whether the sheet is still open or
        // the pick came from Control Center.
        if (AirPlayRouteButton.offeredHere) {
          unawaited(
            GetIt.instance<NativeCastChannel>().setAirPlayHandOffWanted(true),
          );
        }
      }
    }
    // Seeded with the item playing now, before the queue next speaks.
    _queueItem.movedTo(null);
    _queueSub = _queue.queueChangedStream.listen((_) {
      _loadSegmentsForCurrentItem();
      _resolveEndOfShowFacts();
      _manager.suppressAutoNext = false;
      // Only a move to another item is another episode; a reopen and items
      // added ahead speak here too.
      final movedOn = _queueItem.movedTo(_queueItemId());
      if (movedOn) _consecutiveEpisodes++;
      unawaited(_pushMedia3UiMetadata());
      _syncMedia3VolumeBoostLevel();
      unawaited(_syncAutoHdrSwitching());
      final isPreroll = _isCurrentPreroll;
      _resetSkipSegmentAutoHide();
      setState(() {
        if (movedOn) {
          _nextUpDismissed = false;
          _showNextUp = false;
        }
        _skipSegment = null;
        // Stream indexes belong to the file they came from, so the next item
        // must not have a track from the last one put back on it.
        _subtitleIndexBeforeQuickOff = null;
        // The same for captions found inside the last item's picture.
        _captionTrackId = null;
        _captionTrackApplied = false;
        _phoneCaptions.newStream();
        if (isPreroll) {
          _controlsVisible = false;
          _isOsdLocked = false;
        }
      });
      if (isPreroll) {
        _hideTimer?.cancel();
      }
    });

    _media3ActivityActionSub = Media3PlayerBackend.activityActionStream.listen(
      _onMedia3ActivityAction,
      onError: (_) {},
    );

    final isMobilePlayback =
        (PlatformDetection.isAndroid && !PlatformDetection.isTV) ||
        PlatformDetection.isIOS;

    _displayPlaying = _state.isPlaying;
    _playingSub = _state.playingStream.listen((playing) {
      _updateDisplayPlaying(playing);
      if (isMobilePlayback) {
        _pipService.updatePiPActions(isPlaying: playing);
        _syncAirPlayPlaybackState();
      }
    });

    if (isMobilePlayback) {
      _pipChangedSub = _pipService.onPiPChanged.listen(_onPiPChanged);
      _pipActionSub = _pipService.onPiPAction.listen(_onPiPAction);
      if (PlatformDetection.isAndroid) {
        _pipService.enableAutoPiP(true);
        _bufferingSub = _state.bufferingStream.listen((_) {
          _syncAirPlayPlaybackState();
        });
      }
      if (PlatformDetection.isIOS) {
        // The system starts Picture in Picture by itself when the app leaves
        // the screen with the picture playing (Apple's automatic start from
        // inline, set by ios/Runner/Playback/IosPiPController.swift); the
        // toolbar's button is the other way in, drawn while native says it
        // is possible.
        _pipPossible = _pipService.isPipPossible;
        _pipPossibleSub = _pipService.onPipPossible.listen((possible) {
          if (!mounted || possible == _pipPossible) return;
          setState(() => _pipPossible = possible);
        });
      }
    }

    if (PlatformDetection.isAndroid) {
      _screenLockSub = _pipService.onScreenLock.listen(_onScreenLock);
    }

    if (PlatformDetection.useDesktopUi) {
      unawaited(_syncDesktopFullscreenState());
      unawaited(_syncAlwaysOnTopState());
    }

    if (PlatformDetection.isMobile) {
      _initBrightness();
    }
    if (_useSystemVolume) {
      _initSystemVolume();
    } else if (PlatformDetection.isDesktop) {
      _initDesktopVolume();
    }
  }

  HouseSync? _houseSync;

  void _onHouseSyncStatus() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _houseSync?.status.removeListener(_onHouseSyncStatus);
    RemotePlaybackCommands.unregister(_onRemoteCommand);
    _trickplayLoadGeneration++;
    _hdrStatus?.removeListener(_onHdrStatusChanged);
    _hdrRendererCycling?.removeListener(_onHdrStatusChanged);
    final hdrBackend = _hdrBackend;
    if (hdrBackend != null) {
      // Hands the whole native path back: mpv returns to the texture output,
      // the window is destroyed, and the next playback decides afresh. mpv is
      // a process-lifetime singleton shared with Live TV and the mini player,
      // which can only render the texture.
      unawaited(hdrBackend.releaseNativeHdrPresenter(this));
      unawaited(_hdrOverlayChannel.hide());
    }
    if (_isInPiP && GetIt.instance.isRegistered<PlaybackArbiter>()) {
      GetIt.instance<PlaybackArbiter>().pipActive = false;
    }
    _screensaverPlayingSub?.cancel();
    _screensaverController.setPlaybackActive(false);
    _prefs.removeListener(_syncMediaQueuingPreference);
    _syncPlayManager?.removeListener(_onSyncPlayChanged);
    _manager.autoAdvanceEnabled = true;
    WidgetsBinding.instance.removeObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.removeListener(this);
    }
    _cancelTvTemporarySpeedHold();
    _hideTimer?.cancel();
    _infoOverviewScroll.dispose();
    _skipSegmentAutoHideTimer?.cancel();
    _displayPlayingDebounce?.cancel();
    _endsAtTicker?.cancel();
    _volumeOverlayTimer?.cancel();
    _brightnessOverlayTimer?.cancel();
    _zoomModeToastTimer?.cancel();
    _removeZoomModeToastOverlay();
    _skipForwardTimer?.cancel();
    _skipBackwardTimer?.cancel();
    _persistVolumeTimer?.cancel();
    if (PlatformDetection.isDesktop) {
      unawaited(_prefs.set(UserPreferences.playerVolume, _playerVolume));
    }
    if (_useSystemVolume) {
      _volumeListenerSub?.cancel();
      VolumeController.instance.removeListener();
    }
    if (PlatformDetection.isMobile) {
      _brightnessListenerSub?.cancel();
      Future.microtask(() async {
        try {
          if (PlatformDetection.isIOS) {
            await ScreenBrightnessPlatform.instance.setAutoReset(true);
          } else {
            await ScreenBrightnessPlatform.instance
                .resetApplicationScreenBrightness();
          }
        } catch (_) {}
      });
    }
    _positionSub?.cancel();
    _queueSub?.cancel();
    _backendSub?.cancel();
    _tracksChangedSub?.cancel();
    AppleTvAccessibility.instance.removeListener(_onSystemCaptionsChanged);
    _bringupSub?.cancel();
    _pipChangedSub?.cancel();
    _pipActionSub?.cancel();
    _pipPossibleSub?.cancel();
    _playingSub?.cancel();
    _bufferingSub?.cancel();
    _dlnaEventsSub?.cancel();
    _airPlayEventsSub?.cancel();
    if (PlatformDetection.isIOS && AirPlayRouteButton.offeredHere) {
      unawaited(
        GetIt.instance<NativeCastChannel>().setAirPlayHandOffWanted(false),
      );
    }
    _media3ActivityActionSub?.cancel();
    _screenLockSub?.cancel();
    _completedSub?.cancel();
    _failureFeed.detach();
    _failure.removeListener(_onFailureChanged);
    _failure.dispose();
    _tvBackgroundExitTimer?.cancel();
    _overlayFocus.dispose();
    _tvSeekbarFocus.dispose();
    _tvSkipSegmentFocus.dispose();
    _tvNextUpPlayFocus.dispose();
    _tvNextUpDismissFocus.dispose();
    _tvTransportFirstFocus.dispose();
    _tvBottomPrimaryFocus.dispose();
    _tvSecondaryFocus.dispose();
    _tvTransportLastFocus.dispose();
    _tvSecondaryLastFocus.dispose();
    unawaited(_autoHdrSwitcher.restore());
    _themeMusicService.setExternalAudioActive(false);
    if (!PlatformDetection.isTV) _pipService.enableAutoPiP(false);
    if (_wasAlwaysOnTopOnEntry == false && _isAlwaysOnTop) {
      unawaited(_setAlwaysOnTop(false));
    }
    // The launch coordinator briefly owns this route while Android decides
    // whether to hand the queue to an external player. Keep that prepared
    // queue intact when the internal host is being replaced.
    if (!_isStopping && !_manager.playbackDeferredToExternalPlayer) {
      _manager.stop(userInitiated: false);
    }
    unawaited(_restoreSystemUiForExit());
    super.dispose();
  }

  void _onAirPlayEvent(Map<String, dynamic> event) {
    final kind = event['kind'] as String?;
    if (kind != 'airPlay') return;
    if (event['state'] == 'routePicked') {
      unawaited(_handOffToPickedAirPlayRoute());
      return;
    }
    if (event['state'] == 'handOffFailed') {
      // The Apple TV never started (twenty seconds, native watchdog): the
      // film comes back here at its place, and the viewer is told. Through
      // the phone's relay (round 19) the words say whether the Apple TV ever
      // reached the phone at all (a network that keeps devices apart).
      final relay = _castService.providerOf<AirPlayProvider>()?.relaySession;
      castDiag(
        'MTV-AIRPLAY handOffFailed: playing here instead'
        '${relay == null ? '' : ' (relay requests=${relay.requests} bytes=${relay.bytesServed})'}',
        level: LogLevel.warning,
      );
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        final words = relay != null &&
                relayFailureFor(relayRequests: relay.requests) ==
                    AirPlayRelayFailure.receiverNeverReachedPhone
            ? l10n.airPlayReceiverCannotReachPhone
            : l10n.airPlayDidNotStart;
        _showThrottledCastError(words);
        unawaited(_manager.resume());
      }
      return;
    }

    _onRemoteEvent(
      event,
      expectedKind: 'airPlay',
      castKind: CastTargetKind.airPlay,
    );
  }

  void _onRemoteEvent(
    Map<String, dynamic> event, {
    required String expectedKind,
    required CastTargetKind castKind,
  }) {
    final kind = event['kind'] as String?;
    if (kind != expectedKind) return;

    final state = event['state'] as String?;
    switch (state) {
      case 'connected':
        _castService.setActiveKind(castKind);
        _castService.remoteStateNotifier.value = null;
        if (castKind == CastTargetKind.dlna) {
          _refreshRemoteVolume();
        }
        if (castKind == CastTargetKind.airPlay) {
          _syncAirPlayPlaybackState();
        }
        unawaited(_pushMedia3UiMetadata());
      case 'disconnected':
        if (_castService.activeKind == castKind) {
          _castService.setActiveKind(null);
          _castService.remoteStateNotifier.value = null;
          _castService.remotePositionNotifier.value = 0;
          _castService.remoteVolumeNotifier.value = null;
          _remotePlaybackState = null;
          _remotePositionTicks = 0;
          _remoteVolume = null;
        }
        unawaited(_pushMedia3UiMetadata());
      case 'playing' || 'paused' || 'buffering' || 'idle':
        final positionTicks = (event['positionTicks'] as int?) ?? 0;
        _castService.remoteStateNotifier.value = state;
        _castService.remotePositionNotifier.value = positionTicks;
        if (mounted) {
          setState(() {
            _remotePlaybackState = state;
            _remotePositionTicks = positionTicks;
          });
        }
        unawaited(_pushMedia3UiMetadata());
      case 'error':
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          final protocolLabel = castKind == CastTargetKind.airPlay
              ? 'AirPlay'
              : 'DLNA';
          // The receiver's own words go to the diagnostic log, never to the
          // screen (standing rule 13).
          castDiag(
            'receiver error ($protocolLabel)',
            error: event['message'] as String?,
          );
          _showThrottledCastError(l10n.castingDidNotWork);
        }
    }
  }

  void _showThrottledCastError(String message) {
    final now = DateTime.now();
    final lastAt = _lastCastErrorAt;
    final repeated = _lastCastErrorMessage == message;
    if (repeated &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(seconds: 3)) {
      return;
    }
    _lastCastErrorAt = now;
    _lastCastErrorMessage = message;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _showThrottledPlaybackError(String message) {
    final normalized = message.trim();
    if (normalized.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final lastAt = _lastPlaybackErrorAt;
    final repeated = _lastPlaybackErrorMessage == normalized;
    if (repeated &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(seconds: 3)) {
      return;
    }

    _lastPlaybackErrorAt = now;
    _lastPlaybackErrorMessage = normalized;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(normalized)));
  }

  void _showBringupFailureIfAny(PlaybackBringupState state) {
    if (state.phase != PlaybackBringupPhase.failed) {
      return;
    }
    // `error` is a code, never a sentence (PB-2): one plain line instead.
    BringupFailureNotice.log(state, surface: 'video-player');
    _showThrottledPlaybackError(BringupFailureNotice.sentence(context));
  }

  Future<void> _refreshRemoteVolume() async {
    final kind = _castService.activeKind;
    if (kind == null || !mounted) return;

    try {
      final volume = await _castService.getVolume(kind);
      if (!mounted) return;
      _castService.remoteVolumeNotifier.value = volume;
      setState(() {
        _remoteVolume = volume;
      });
      unawaited(_pushMedia3UiMetadata());
    } catch (_) {
      if (!mounted) return;
      _castService.remoteVolumeNotifier.value = null;
      setState(() {
        _remoteVolume = null;
      });
      unawaited(_pushMedia3UiMetadata());
    }
  }

  Future<void> _setRemoteVolume(double volume) async {
    final kind = _castService.activeKind;
    if (kind == null || !mounted) return;
    _castService.remoteVolumeNotifier.value = volume;
    setState(() {
      _remoteVolume = volume;
    });
    unawaited(_pushMedia3UiMetadata());
    try {
      await _castService.setVolume(kind, volume: volume);
    } catch (e) {
      castDiag('volume change failed (${kind.name})', error: e);
      if (!mounted) return;
      _showThrottledCastError(
        AppLocalizations.of(context).castDeviceDidNotRespond,
      );
    }
  }

  void _suppressTvLifecycleExit({
    Duration duration = const Duration(seconds: 8),
  }) {
    if (!PlatformDetection.isTV) return;
    _suppressTvLifecycleExitUntil = DateTime.now().add(duration);
    _cancelTvBackgroundExit();
  }

  bool _isTvLifecycleExitSuppressed() {
    if (!PlatformDetection.isTV) return false;
    final until = _suppressTvLifecycleExitUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  void _scheduleTvBackgroundExit() {
    _tvBackgroundExitTimer?.cancel();
    _tvBackgroundExitTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted || _isStopping) return;
      if (_isTvLifecycleExitSuppressed()) return;
      if (_isInPiP || _pipService.isScreenLocked) return;
      final lifecycle = WidgetsBinding.instance.lifecycleState;
      if (lifecycle == AppLifecycleState.resumed ||
          lifecycle == AppLifecycleState.inactive) {
        return;
      }
      unawaited(_exitPlayback());
    });
  }

  void _cancelTvBackgroundExit() {
    _tvBackgroundExitTimer?.cancel();
    _tvBackgroundExitTimer = null;
  }

  void _suppressBackNavigation({
    Duration duration = const Duration(seconds: 1),
  }) {
    _suppressBackNavigationUntil = DateTime.now().add(duration);
  }

  bool _isBackNavigationSuppressed() {
    final until = _suppressBackNavigationUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  Future<bool> _runSinglePlayerMutation(
    String label,
    FutureOr<void> Function() action, {
    Duration suppressBackFor = const Duration(seconds: 1),
  }) async {
    if (_isPlayerMutationInFlight) {
      return false;
    }
    _isPlayerMutationInFlight = true;
    _suppressBackNavigation(duration: suppressBackFor);
    _suppressTvLifecycleExit();
    try {
      await Future<void>.sync(action);
    } finally {
      _isPlayerMutationInFlight = false;
    }
    return true;
  }

  @override
  void onWindowFocus() {
    _ensureDesktopOverlayFocus();
  }

  // Fullscreen can be entered without the player ever being asked: F11 and
  // Alt+Enter are handled by the global shortcut in app.dart, which calls
  // FullscreenHelper directly, and the title bar, Win+Up and the window menu
  // bypass the app entirely. Listening to the window itself catches all of
  // them, so _isDesktopFullscreen and the auto-HDR switch stay in step
  // whichever route was taken.
  @override
  void onWindowEnterFullScreen() {
    unawaited(_syncDesktopFullscreenState());
  }

  @override
  void onWindowLeaveFullScreen() {
    unawaited(_syncDesktopFullscreenState());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    if (lifecycleState != AppLifecycleState.resumed) {
      _cancelTvTemporarySpeedHold();
    }
    switch (lifecycleState) {
      case AppLifecycleState.inactive:
        // iOS reports inactive for system UI like the AirPlay picker or
        // Control Center, and desktops report it whenever the window loses
        // focus, so nothing should react this early.
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        if (PlatformDetection.isAndroid && !PlatformDetection.isTV) {
          return;
        }
        if (PlatformDetection.isTV) {
          if (_isTvLifecycleExitSuppressed()) return;
          if (_didHandleBackgroundSuspend) return;
          _didHandleBackgroundSuspend = true;
          if (_state.isPlaying && _activeMedia3Backend == null) {
            _scheduleTvBackgroundExit();
          }
          return;
        }
        if (PlatformDetection.isIOS) {
          // Nothing to do: Apple refuses a Picture in Picture start from the
          // background (the request this used to make here never worked),
          // and the system's own automatic start from inline has already
          // put the picture in the corner when it is possible and allowed
          // in Settings. The engine keeps a playing picture alive either
          // way (AetherEngine.shouldKeepVideoAlive).
          return;
        }
        // Desktop reaches here, and it keeps the video track running while
        // the window is hidden. Turning it off makes mpv reopen the source on
        // restore, which rewinds server transcodes to the start of their own
        // stream, and window moves and fullscreen toggles on some compositors
        // report hidden long enough to trip that.
        break;
      case AppLifecycleState.resumed:
        _didHandleBackgroundSuspend = false;
        _cancelTvBackgroundExit();
        if (PlatformDetection.isIOS && _isInPiP) {
          // Back in the app with the window still up (its icon, not the
          // window's Full Screen): the picture comes back to this screen,
          // which is still on top, rather than playing on in the corner over
          // a black player.
          _pipService.enableAutoPiP(false);
        }
        if (_videoNeedsReattachAfterScreenOff) {
          _videoNeedsReattachAfterScreenOff = false;
          unawaited(_reattachVideoOutput());
        }
        _ensureDesktopOverlayFocus();
        if (PlatformDetection.isMobile) _syncBrightnessFromSystem();
      case AppLifecycleState.detached:
        break;
    }
  }

  /// Turns the video track off and straight back on, which is what makes mpv
  /// rebuild its output against the current surface.
  Future<void> _reattachVideoOutput() async {
    final backend = _activeMediaKitBackend;
    if (backend == null) return;
    await backend.setVideoEnabled(false);
    if (!mounted || _isStopping) return;
    await backend.setVideoEnabled(true);
  }

  void _onScreenLock(bool locked) {
    _lifecycleHandler.setScreenLocked(locked);
    if (locked) {
      // Android phones keep video on in the background so picture in picture
      // has something to show, which leaves mpv bound to the surface the system
      // tears down when the screen goes off.
      if (PlatformDetection.isAndroid && !PlatformDetection.isTV) {
        _videoNeedsReattachAfterScreenOff = true;
      }
      _positionBeforeScreenLock = _activeBackend?.position ?? _state.position;
      _wasPlayingBeforeScreenLock = _state.isPlaying;
      _isRestoringPosition = true;
      if (_wasPlayingBeforeScreenLock) {
        _manager.pause();
      }
      return;
    }

    if (!_isRestoringPosition) return;
    unawaited(_restorePositionAfterScreenLock());
  }

  Future<void> _restorePositionAfterScreenLock() async {
    // AetherEngine handles background teardown and restore internally, so a
    // Dart-side restore seek on top would double-seek.
    if (_activeBackend is AetherBackend) {
      _positionBeforeScreenLock = null;
      _wasPlayingBeforeScreenLock = false;
      return;
    }
    final pos = _positionBeforeScreenLock;
    final shouldResume = _wasPlayingBeforeScreenLock;
    _positionBeforeScreenLock = null;
    _wasPlayingBeforeScreenLock = false;

    try {
      if (pos != null && pos > Duration.zero) {
        await Future.delayed(const Duration(milliseconds: 450));
        if (!mounted || _isStopping) return;

        final currentPos = _activeBackend?.position ?? _state.position;
        final regressed = currentPos + const Duration(seconds: 1) < pos;
        if (regressed) {
          await _activeBackend?.seekTo(pos);
        }
      }

      if (shouldResume && !_state.isPlaying) {
        await _manager.resume();
      }
    } catch (_) {
    } finally {
      if (_isRestoringPosition && mounted) {
        setState(() => _isRestoringPosition = false);
      } else {
        _isRestoringPosition = false;
      }
    }
  }

  void _toggleOrientationLock() {
    setState(() => _forcedLandscape = !_forcedLandscape);
    if (_forcedLandscape) {
      unawaited(PlayerOrientationPolicy.request([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]));
    } else {
      unawaited(PlayerOrientationPolicy.request([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
        DeviceOrientation.portraitUp,
      ]));
    }
  }

  void _onPiPChanged(bool isInPiP) {
    if (GetIt.instance.isRegistered<PlaybackArbiter>()) {
      GetIt.instance<PlaybackArbiter>().pipActive = isInPiP;
    }
    if (!mounted) return;
    setState(() => _isInPiP = isInPiP);
    if (!isInPiP) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      if (PlatformDetection.isMobile && _forcedLandscape) {
        unawaited(PlayerOrientationPolicy.request([
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]));
      }
      _showControls();
    }
  }

  void _onPiPAction(String action) {
    switch (action) {
      case 'playPause':
        if (_state.isPlaying) {
          _manager.pause();
        } else {
          _manager.resume();
        }
        return;
      case 'play':
        _manager.resume();
        return;
      case 'pause':
        _manager.pause();
        return;
      case 'skipForward':
        _seekRelative(
          _prefs.get(UserPreferences.skipForwardLength),
          showControls: false,
        );
        return;
      case 'skipBackward':
        _seekRelative(
          -_prefs.get(UserPreferences.skipForwardLength),
          showControls: false,
        );
        return;
      case 'dismissed':
        final lifecycle = WidgetsBinding.instance.lifecycleState;
        final isForeground =
            lifecycle == AppLifecycleState.resumed ||
            lifecycle == AppLifecycleState.inactive;
        if (PlatformDetection.isAndroid && isForeground) {
          return;
        }
        _exitPlayback();
        return;
      default:
        return;
    }
  }

  Future<void> _loadSegmentsForCurrentItem() async {
    final item = _queue.currentItem;
    final trickplayLoad = _loadTrickplayInfo(item);
    if (item is AggregatedItem) {
      _segmentService = _createSegmentService(item);
      await _segmentService.loadSegments(item.id);
    }
    await trickplayLoad;
    await _pushMedia3UiMetadata();
  }

  /// [hdrTonemapped] is what the display is receiving right now, resolved at
  /// sheet-open time; callers that never show the HDR row can leave it.
  List<Map<String, dynamic>> _buildMedia3StreamInfoSections({
    bool hdrTonemapped = false,
  }) {
    final l10n = AppLocalizations.of(context);
    final resolution = _manager.currentResolution;
    final playMethod = resolution?.playMethod;
    final bringupPlayMethod = _manager.bringupState.playMethod;
    final methodLabel = _manager.isOfflinePlayback
        ? l10n.directPlay
        : playbackMethodLabel(
            l10n: l10n,
            playMethod: playMethod,
            transcodingReasons:
                resolution?.transcodingReasons ?? const <String>[],
            fallbackPlayMethod: bringupPlayMethod,
          );

    final item = _queue.currentItem;
    Map<String, dynamic>? mediaSource;
    Map<String, dynamic>? videoStream;
    Map<String, dynamic>? audioStream;
    Map<String, dynamic>? subtitleStream;

    Map<String, dynamic>? pickStream(
      List<Map<String, dynamic>> streams,
      String type,
      int? preferredIndex,
    ) {
      if (preferredIndex != null && preferredIndex >= 0) {
        final preferred = streams
            .where((s) => s['Type'] == type)
            .firstWhere(
              (s) => s['Index'] == preferredIndex,
              orElse: () => const <String, dynamic>{},
            );
        if (preferred.isNotEmpty) {
          return preferred;
        }
      }

      return streams
              .where((s) => s['Type'] == type && s['IsDefault'] == true)
              .firstOrNull ??
          streams.where((s) => s['Type'] == type).firstOrNull;
    }

    void populateStreams(List<Map<String, dynamic>> streams) {
      videoStream = streams.where((s) => s['Type'] == 'Video').firstOrNull;
      audioStream = pickStream(streams, 'Audio', _manager.audioStreamIndex);
      subtitleStream = _manager.subtitleStreamIndex == -1
          ? null
          : pickStream(streams, 'Subtitle', _manager.subtitleStreamIndex);
    }

    if (item is AggregatedItem) {
      final streams = resolution?.mediaStreams ?? item.mediaStreams;
      populateStreams(streams);

      final sourceId = resolution?.mediaSourceId;
      final sources = item.mediaSources;
      if (sourceId != null && sources.isNotEmpty) {
        mediaSource = sources.firstWhere(
          (s) => s['Id'] == sourceId,
          orElse: () => sources.first,
        );
      } else if (sources.isNotEmpty) {
        mediaSource = sources.first;
      }
    } else if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      if (meta != null) {
        final streams =
            (meta['MediaStreams'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        populateStreams(streams);
        final sources = meta['MediaSources'] as List?;
        if (sources != null && sources.isNotEmpty) {
          mediaSource = sources.first as Map<String, dynamic>?;
        }
      }
    }

    final container =
        (mediaSource?['Container'] as String?)?.toUpperCase() ?? l10n.unknown;
    String resolveFileName() {
      String? basenameFromPath(String? rawPath) {
        final path = rawPath?.trim();
        if (path == null || path.isEmpty) {
          return null;
        }
        final segments = path.split(RegExp(r'[\\/]'));
        final last = segments.isNotEmpty ? segments.last.trim() : '';
        return last.isEmpty ? null : last;
      }

      final sourcePathName = basenameFromPath(mediaSource?['Path'] as String?);
      if (sourcePathName != null) {
        return sourcePathName;
      }

      if (item is String) {
        final offlinePathName = basenameFromPath(item);
        if (offlinePathName != null) {
          return offlinePathName;
        }
      }

      final sourceName = (mediaSource?['Name'] as String?)?.trim();
      if (sourceName != null && sourceName.isNotEmpty) {
        return sourceName;
      }

      return l10n.unknown;
    }

    final fileName = resolveFileName();
    final bitrate = mediaSource?['Bitrate'] as int?;
    final overrideMbps = _manager.maxBitrateOverrideMbps;
    final delivered = resolution?.deliveredFormat;

    String effectiveBitrateText() {
      // The override is the user's cap rather than what the server settled on,
      // so it only stands in when the stream URL is silent.
      final total = delivered?.totalBitrate;
      if (total != null) {
        return _formatBitrate(total);
      }
      if (overrideMbps != null) {
        return l10n.bitrateValueMbps(overrideMbps);
      }
      return _formatBitrate(bitrate);
    }

    Map<String, dynamic> row(
      String label,
      String value, {
      bool highlight = false,
    }) {
      return {'label': label, 'value': value, 'highlight': highlight};
    }

    final sections = <Map<String, dynamic>>[];

    void addSection(String title, List<Map<String, dynamic>> rows) {
      if (rows.isEmpty) return;
      sections.add({'title': title, 'rows': rows});
    }

    final playbackRows = <Map<String, dynamic>>[
      row('File Name', fileName),
      row(l10n.playMethod, methodLabel, highlight: true),
      if (resolution != null &&
          playMethod == StreamPlayMethod.transcode &&
          resolution.transcodingReasons.isNotEmpty)
        row(
          l10n.transcodeReasons,
          resolution.transcodingReasons
              .map((r) => r.replaceAllMapped(_camelCaseSpaceRe, (_) => ' '))
              .join(', '),
        ),
      row(l10n.player, switch (_activeBackend) {
        Media3PlayerBackend _ => 'Media3 (ExoPlayer)',
        HtmlVideoBackend _ => 'HTML5 (browser)',
        AetherBackend _ => 'AetherEngine',
        MediaKitPlayerBackend _ => 'media_kit (libmpv)',
        _ => l10n.unknown,
      }),
      row(l10n.container, container),
      row(
        l10n.bitrate,
        effectiveBitrateText(),
        highlight: overrideMbps != null,
      ),
      if (overrideMbps != null)
        row(
          l10n.bitrateOverride,
          l10n.bitrateValueMbps(overrideMbps),
          highlight: true,
        ),
      // What Picture quality asked for this start (Automatic's level).
      row(
        l10n.videoQualityTitle,
        [
          videoQualityLabel(
            l10n,
            GetIt.instance.isRegistered<AdaptiveQualityService>()
                ? GetIt.instance<AdaptiveQualityService>().choice
                : VideoQuality.automatic,
          ),
          if (_manager.activeQualityCap case final cap?) '$cap',
        ].join(' · '),
      ),
    ];
    addSection(l10n.playback, playbackRows);

    // Its own section rather than overwriting the source rows below, which
    // are what the transcode reasons above are about.
    if (delivered != null) {
      addSection(l10n.transcoding, [
        if (delivered.container case final container?)
          row(l10n.container, container.toUpperCase()),
        if (delivered.videoCodec case final codec?)
          row(l10n.video, codec.toUpperCase()),
        if (delivered.videoBitrate case final rate?)
          row(l10n.videoBitrate, _formatBitrate(rate)),
        if (delivered.audioCodec case final codec?)
          row(l10n.audio, codec.toUpperCase()),
        if (delivered.audioBitrate case final rate?)
          row(l10n.audioBitrate, _formatBitrate(rate)),
      ]);
    }

    if (videoStream case final video?) {
      final fps = video['RealFrameRate'] as num?;
      final width = video['Width'];
      final height = video['Height'];
      final videoRows = <Map<String, dynamic>>[
        row(
          l10n.resolution,
          '${width ?? '?'}×${height ?? '?'}${fps != null ? ' @ ${fps.round()}fps' : ''}',
        ),
        row(l10n.hdr, _getHdrType(video)),
        if (_hdrOutputRow(l10n, hdrTonemapped: hdrTonemapped)
            case final hdrOutput?)
          row(l10n.hdrOutput, hdrOutput),
        row(l10n.codec, _formatVideoCodec(video)),
        if (video['BitRate'] != null)
          row(l10n.videoBitrate, _formatBitrate(video['BitRate'] as int?)),
      ];
      addSection(l10n.video, videoRows);
    }

    if (audioStream case final audio?) {
      final audioRows = <Map<String, dynamic>>[
        row(
          l10n.track,
          audio['DisplayTitle'] as String? ??
              audio['Language'] as String? ??
              l10n.unknown,
        ),
        row(l10n.codec, _formatAudioCodec(audio)),
        row(l10n.channels, _formatChannels(audio['Channels'] as int?)),
        if (audio['BitRate'] != null)
          row(l10n.audioBitrate, _formatBitrate(audio['BitRate'] as int?)),
        if (audio['SampleRate'] != null)
          row(
            l10n.sampleRate,
            '${((audio['SampleRate'] as num) / 1000).toStringAsFixed(1)} kHz',
          ),
      ];
      addSection(l10n.audio, audioRows);
    }

    if (subtitleStream case final subtitle?) {
      final subtitleRows = <Map<String, dynamic>>[
        row(
          l10n.track,
          subtitle['DisplayTitle'] as String? ??
              subtitle['Language'] as String? ??
              l10n.unknown,
        ),
        row(
          l10n.format,
          ((subtitle['Codec'] as String?) ?? l10n.unknown).toUpperCase(),
        ),
        row(
          l10n.type,
          subtitle['IsExternal'] == true ? l10n.external : l10n.embedded,
        ),
      ];
      addSection(l10n.subtitles, subtitleRows);
    }

    final diagnostics = PlaybackProfileDiagnostics.instance.lastDecision;
    if (diagnostics != null) {
      final diagnosticsMediaSourceId = diagnostics['mediaSourceId']?.toString();
      final currentMediaSourceId =
          resolution?.mediaSourceId ?? mediaSource?['Id']?.toString();
      final matchesCurrentMediaSource =
          diagnosticsMediaSourceId == null ||
          currentMediaSourceId == null ||
          diagnosticsMediaSourceId == currentMediaSourceId;

      if (matchesCurrentMediaSource) {
        String listValue(String key) {
          final raw = diagnostics[key];
          if (raw is List) {
            final values = raw
                .map((entry) => entry.toString().trim())
                .where((entry) => entry.isNotEmpty)
                .toList(growable: false);
            return values.isEmpty ? l10n.unknown : values.join(', ');
          }
          final text = raw?.toString().trim() ?? '';
          return text.isEmpty ? l10n.unknown : text;
        }

        String scalarValue(String key) {
          final text = diagnostics[key]?.toString().trim() ?? '';
          return text.isEmpty ? l10n.unknown : text;
        }

        final maxStreamingBitrate =
            switch (diagnostics['maxStreamingBitrate']) {
              int value => value,
              num value => value.toInt(),
              _ => null,
            };

        final diagnosticsRows = <Map<String, dynamic>>[
          row(l10n.player, scalarValue('backend')),
          row(l10n.playMethod, scalarValue('playMethod')),
          row(l10n.transcodeReasons, listValue('transcodingReasons')),
          row(l10n.container, scalarValue('container')),
          row(l10n.videoCodec, scalarValue('videoCodec')),
          row(l10n.profile, scalarValue('videoProfile')),
          row(
            l10n.settingsAudioDiagnosticsVideoLevel,
            scalarValue('videoLevel'),
          ),
          row(
            l10n.settingsAudioDiagnosticsVideoRange,
            scalarValue('videoRange'),
          ),
          row(l10n.audioCodec, scalarValue('audioCodec')),
          row(l10n.profile, scalarValue('audioProfile')),
          row(l10n.channels, scalarValue('audioChannels')),
          row(
            l10n.settingsAudioDiagnosticsSubtitleCodec,
            scalarValue('subtitleCodec'),
          ),
          row(
            l10n.settingsAudioDiagnosticsAllowedAudioCodecs,
            listValue('allowedAudioCodecs'),
          ),
          row(
            l10n.settingsAudioDiagnosticsHlsMpegTsAudioCodecs,
            listValue('hlsMpegTsAudioCodecs'),
          ),
          row(
            l10n.settingsAudioDiagnosticsHlsFmp4AudioCodecs,
            listValue('hlsFmp4AudioCodecs'),
          ),
          row(
            l10n.settingsAudioDiagnosticsAudioSpdifPassthrough,
            listValue('audioSpdifCodecs'),
          ),
          row(
            l10n.settingsAudioDiagnosticsActiveAudioRoute,
            scalarValue('activeRouteType'),
          ),
          row(
            l10n.settingsAudioDiagnosticsRouteHdAudioSupport,
            diagnostics['routeSupportsHdAudio'] == true
                ? l10n.settingsEnabledOnThisDevice
                : l10n.no,
          ),
          if (maxStreamingBitrate != null)
            row(l10n.maxStreamingBitrate, _formatBitrate(maxStreamingBitrate)),
        ];

        addSection(l10n.settingsAudioDiagnostics, diagnosticsRows);
      }
    }

    return sections;
  }

  String _castKindLabel(CastTargetKind kind, AppLocalizations l10n) {
    return switch (kind) {
      CastTargetKind.airPlay => 'AirPlay',
      CastTargetKind.dlna => 'DLNA',
      _ => l10n.cast,
    };
  }

  String _castStateLabel(String state, AppLocalizations l10n) {
    final base = state.isEmpty
        ? l10n.unknown
        : '${state[0].toUpperCase()}${state.substring(1)}';
    if (_remotePositionTicks <= 0) {
      return base;
    }
    return '$base · ${formatPlaybackDuration(Duration(microseconds: _remotePositionTicks ~/ 10))}';
  }

  Future<List<Map<String, dynamic>>> _resolveCastPeopleForMetadata(
    dynamic item,
  ) async {
    if (item is! AggregatedItem || !_hasCastCrew(item)) {
      return const <Map<String, dynamic>>[];
    }

    final cacheKey = '${item.serverId}:${item.id}';
    final cached = _media3CastPeopleCache[cacheKey];
    if (cached != null) {
      return cached;
    }

    final imageApi = _clientForItem(item).imageApi;
    final people = await _resolveCastPeople(item);
    final resolved = people
        .map((person) {
          final name = (person['Name'] as String?)?.trim() ?? '';
          if (name.isEmpty) {
            return null;
          }
          final personId = person['Id']?.toString().trim() ?? '';
          final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
          final role = (person['Role'] as String?)?.trim();
          final type = (person['Type'] as String?)?.trim();
          final subtitle = (role != null && role.isNotEmpty)
              ? role
              : ((type != null && type.isNotEmpty) ? type : '');

          String imageUrl = '';
          if (personId.isNotEmpty && imageTag != null && imageTag.isNotEmpty) {
            imageUrl = imageApi.getPrimaryImageUrl(
              personId,
              maxHeight: 200,
              tag: imageTag,
            );
          }

          return <String, dynamic>{
            'name': name,
            'subtitle': subtitle,
            'personId': personId,
            'imageUrl': imageUrl,
            'serverId': item.serverId,
          };
        })
        .whereType<Map<String, dynamic>>()
        .toList(growable: false);

    _media3CastPeopleCache[cacheKey] = resolved;
    return resolved;
  }

  Future<void> _openMedia3CastPerson(Map<String, dynamic> event) async {
    final personId = event['personId']?.toString().trim();
    if (personId == null || personId.isEmpty) return;

    final fromEventServerId = event['serverId']?.toString().trim();
    final fallbackServerId = _serverIdForQueueItem(_queue.currentItem);
    final serverId = (fromEventServerId != null && fromEventServerId.isNotEmpty)
        ? fromEventServerId
        : fallbackServerId;

    await _activeMedia3Backend?.stopNativeActivity();
    if (!mounted) return;

    context.push(Destinations.item(personId, serverId: serverId));
  }

  Future<void> _pushMedia3UiMetadata() async {
    final backend = _activeMedia3Backend;
    if (backend == null) return;

    final l10n = AppLocalizations.of(context);
    final item = _queue.currentItem;
    final chapters = <Map<String, dynamic>>[];
    final streamInfoSections = _buildMedia3StreamInfoSections();
    final hasCastCrew = _hasCastCrew(item);
    final castPeople = await _resolveCastPeopleForMetadata(item);
    final castKind = _castService.activeKind;
    final canCastControl = castKind != null;
    final castKindLabel = castKind == null
        ? ''
        : _castKindLabel(castKind, l10n);
    final castStateLabel = _remotePlaybackState == null
        ? ''
        : _castStateLabel(_remotePlaybackState!, l10n);
    final artworkUrl = _artworkUrlForQueueItem(item) ?? '';

    List<Map<String, dynamic>>? rawChapters;
    if (item is AggregatedItem) {
      rawChapters = item.chapters;
    } else if (item is String) {
      rawChapters = (_manager.currentOfflineMetadata?['Chapters'] as List?)
          ?.cast<Map<String, dynamic>>();
    }

    // The player's chapter list is the detail page's rule: named, with
    // thumbnails, two or more, else none (the owner 2026-10-17; displayChaptersOf).
    for (final chapter in displayChaptersOf(rawChapters)) {
      chapters.add({'title': chapter.name, 'startMs': chapter.startMs});
    }

    String topTitle = '';
    String topSubtitle = '';
    if (item is AggregatedItem) {
      final episodeInfo = item.indexNumber != null
          ? 'S${item.parentIndexNumber ?? '?'}:E${item.indexNumber}'
          : null;
      topSubtitle = item.seriesName ?? '';
      topTitle = [
        ?episodeInfo,
        item.name,
      ].where((s) => s.isNotEmpty).join(' - ');
    } else if (item is Map) {
      final title = (item['Name'] as String?) ?? '';
      final series = (item['SeriesName'] as String?) ?? '';
      final idx = item['IndexNumber'];
      final episodeInfo = idx != null
          ? 'S${item['ParentIndexNumber'] ?? '?'}:E$idx'
          : null;
      topSubtitle = series;
      topTitle = [?episodeInfo, title].where((s) => s.isNotEmpty).join(' - ');
    } else if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      final title = (meta?['Name'] as String?) ?? item.split('/').last;
      final series = (meta?['SeriesName'] as String?) ?? '';
      final idx = meta?['IndexNumber'] as int?;
      final parentIdx = meta?['ParentIndexNumber'] as int?;
      final episodeInfo = idx != null ? 'S${parentIdx ?? '?'}:E$idx' : null;
      topSubtitle = series;
      topTitle = [?episodeInfo, title].where((s) => s.isNotEmpty).join(' - ');
    }

    await backend.setUiMetadata(
      hasPrevious: true,
      hasNext: _queue.hasNext,
      chapters: chapters,
      skipBackMs: _prefs.get(UserPreferences.skipBackLength),
      skipForwardMs: _prefs.get(UserPreferences.skipForwardLength),
      topTitle: topTitle,
      topSubtitle: topSubtitle,
      artworkUrl: artworkUrl,
      showClock: false,
      zoomModeLabel: _zoomModeLabel(_zoomMode),
      streamInfoSections: streamInfoSections,
      hasCastCrew: hasCastCrew,
      castPeople: castPeople,
      canCastControl: canCastControl,
      castKindLabel: castKindLabel,
      castStateLabel: castStateLabel,
      castPositionMs: _remotePositionTicks ~/ 10000,
      castVolume: _remoteVolume,
      selectedBitrateMbps: _manager.maxBitrateOverrideMbps,
    );
  }

  void _onMedia3ActivityAction(Map<String, dynamic> event) {
    if (!mounted || _activeMedia3Backend == null) {
      return;
    }

    final action = event['action'] as String?;
    switch (action) {
      case 'next':
        unawaited(
          _runSinglePlayerMutation(
            'native_activity_next',
            () async => _manager.next(),
            suppressBackFor: const Duration(milliseconds: 500),
          ),
        );
        return;
      case 'previous':
        unawaited(
          _runSinglePlayerMutation(
            'native_activity_previous',
            () async => _manager.previous(),
            suppressBackFor: const Duration(milliseconds: 500),
          ),
        );
        return;
      case 'setBitrate':
        final raw = event['bitrateMbps'];
        final selectedBitrate = raw is num ? raw.toInt() : null;
        _manager.changeBitrate(selectedBitrate);
        unawaited(_pushMedia3UiMetadata());
        return;
      case 'toggleZoom':
        final modes = ZoomMode.values;
        final next = modes[(_zoomMode.index + 1) % modes.length];
        setState(() => _zoomMode = next);
        _prefs.set(UserPreferences.playerZoomMode, next);
        _showZoomModeToast(next);
        unawaited(_syncMedia3ZoomMode());
        unawaited(_pushMedia3UiMetadata());
        return;
      case 'castPlay':
        unawaited(_runCastAction((k) => _castService.play(k)));
        return;
      case 'castPause':
        unawaited(_runCastAction((k) => _castService.pause(k)));
        return;
      case 'castSyncPosition':
        final positionTicks = _state.position.inMicroseconds * 10;
        unawaited(
          _runCastAction(
            (k) => _castService.seek(k, positionTicks: positionTicks),
          ),
        );
        return;
      case 'castStop':
        unawaited(_runCastAction((k) => _castService.stop(k)));
        return;
      case 'castSetVolume':
        final raw = event['volume'];
        if (raw is num) {
          unawaited(_setRemoteVolume(raw.toDouble().clamp(0.0, 1.0)));
        }
        return;
      case 'showCastCrew':
        unawaited(_showCast());
        return;
      case 'openCastPerson':
        unawaited(_openMedia3CastPerson(event));
        return;
      default:
        return;
    }
  }

  Future<void> _loadTrickplayInfo(dynamic item) async {
    final generation = ++_trickplayLoadGeneration;
    final rawData = _rawDataForQueueItem(item);
    final itemId = _itemIdForQueueItem(item);
    final mediaSourceId = _manager.currentResolution?.mediaSourceId;
    _prefetchedTrickplayIndexes.clear();
    _touchTrickplayPrefetchStarted = false;
    if (mounted) {
      setState(() {
        _trickplayInfo = null;
        _trickplayMediaSourceId = mediaSourceId;
      });
    }

    var info = rawData == null
        ? null
        : TrickplayInfo.fromItemData(rawData, mediaSourceId: mediaSourceId);
    if (info == null && itemId != null && itemId.isNotEmpty) {
      final client = _clientForQueueItem(item);
      final trickplayApi = client.trickplayApi;
      if (trickplayApi != null) {
        try {
          final thumbnailSet = await trickplayApi.getThumbnailSet(
            itemId,
            width: _trickplayFrameWidth,
            mediaSourceId: mediaSourceId,
          );
          if (thumbnailSet != null && thumbnailSet.isValid) {
            info = TrickplayInfo.fromThumbnailSet(
              thumbnailSet,
              width: _trickplayFrameWidth,
            );
          }
        } catch (_) {
          // Missing, unavailable, or malformed BIF data is an optional
          // playback enhancement and must never interrupt playback.
        }
      }
    }

    if (!mounted || generation != _trickplayLoadGeneration) return;
    if (_itemIdForQueueItem(_queue.currentItem) != itemId ||
        _manager.currentResolution?.mediaSourceId != mediaSourceId) {
      return;
    }
    setState(() {
      _trickplayInfo = info?.isValid == true ? info : null;
      _trickplayMediaSourceId = mediaSourceId;
    });
  }

  void _refreshTrickplayIfNeeded() {
    final item = _queue.currentItem;
    if (_rawDataForQueueItem(item) == null) return;
    final resolvedSourceId = _manager.currentResolution?.mediaSourceId;
    if (resolvedSourceId != null &&
        resolvedSourceId != _trickplayMediaSourceId) {
      unawaited(_loadTrickplayInfo(item));
    }
  }

  void _handleTrickplayAmbientPrefetch(Duration position) {
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return;
    }
    final info = _trickplayInfo;
    if (info == null || !info.isValid) return;
    if (info.usesIndividualFrames) return;
    final duration = _state.duration;
    if (duration <= Duration.zero) return;

    _precacheTrickplayIndexes(
      TrickplayPrefetchPlanner.planImageIndexes(
        info: info,
        position: position,
        totalDuration: duration,
        directionForward: true,
        sheetsAhead: 1,
      ),
    );
  }

  // Every sheet, nearest first. Held back until the first scrub or hover so
  // a video that is only ever watched costs nothing here, and skipped on TV
  // where the D-pad direction says which sheets are worth having.
  void _prefetchAllTrickplaySheets(Duration position) {
    if (PlatformDetection.isTV || _touchTrickplayPrefetchStarted) return;
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return;
    }
    final info = _trickplayInfo;
    final duration = _state.duration;
    if (info == null || !info.isValid || duration <= Duration.zero) return;
    _touchTrickplayPrefetchStarted = true;
    _precacheTrickplayIndexes(
      TrickplayPrefetchPlanner.planAllImageIndexes(
        info: info,
        position: position,
        totalDuration: duration,
        maxSheets: info.usesIndividualFrames ? 7 : 128,
      ),
    );
  }

  void _prefetchTrickplayDirectional(
    Duration position, {
    required bool forward,
  }) {
    if (!PlatformDetection.isTV) return;
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return;
    }
    final info = _trickplayInfo;
    final duration = _state.duration;
    if (info == null || !info.isValid || duration <= Duration.zero) return;
    _precacheTrickplayIndexes(
      TrickplayPrefetchPlanner.planImageIndexes(
        info: info,
        position: position,
        totalDuration: duration,
        directionForward: forward,
        sheetsAhead: 2,
      ),
    );
  }

  void _precacheTrickplayIndexes(List<int> indexes) {
    if (indexes.isEmpty) return;
    final info = _trickplayInfo;
    if (info == null) return;
    final item = _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) return;
    final client = _clientForQueueItem(item);
    final token = client.accessToken;
    final headers = <String, String>{
      if (token != null && token.isNotEmpty)
        'Authorization': 'MediaBrowser Token="$token"',
    };
    for (final index in indexes) {
      if (!_prefetchedTrickplayIndexes.add(index)) continue;
      if (!mounted) return;
      final url = _trickplayImageUrl(
        info: info,
        imageIndex: index,
        itemId: itemId,
        client: client,
      );
      if (url == null) continue;
      unawaited(
        precacheImage(
          CachedNetworkImageProvider(
            url,
            headers: headers.isEmpty ? null : headers,
          ),
          context,
        ).catchError((_) {}),
      );
    }
  }

  void _onPositionUpdate(Duration position) {
    if (!mounted || _isSeeking || _isRestoringPosition) return;
    if (PlatformDetection.useNativeVideoSurface) {
      _syncSubtitleActive();
    }
    _refreshTrickplayIfNeeded();
    _handleTrickplayAmbientPrefetch(position);
    _syncAirPlayPlaybackState(position: position);
    if (PlatformDetection.isIOS) {
      _pipService.updateIosTimeline(
        positionMs: position.inMilliseconds,
        durationMs: _state.duration.inMilliseconds,
        isPlaying: _state.isPlaying,
      );
    }
    _checkSegments(position);
    _checkNextUp(position);
  }

  void _syncAirPlayPlaybackState({Duration? position}) {
    if (_castService.activeKind != CastTargetKind.airPlay) return;
    final pos = position ?? _state.position;
    final ticks = pos.inMicroseconds * 10;
    _nativeAirPlay
        .updateAirPlayPlaybackState(
          isPlaying: _state.isPlaying,
          isBuffering: _state.isBuffering,
          positionTicks: ticks,
        )
        .catchError((_) {});
    _castService.remotePositionNotifier.value = ticks;
    _castService.remoteStateNotifier.value = _state.isBuffering
        ? 'buffering'
        : (_state.isPlaying ? 'playing' : 'paused');
  }

  bool _areSeekPromptsSuppressed() {
    final until = _suppressSeekPromptsUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  void _syncMediaQueuingPreference() {
    _manager.autoAdvanceEnabled = _prefs.get(
      UserPreferences.autoplayNextEpisode,
    );
  }

  void _onSyncPlayChanged() {
    if (mounted) setState(() {});
  }

  void _suppressSeekPrompts({
    Duration duration = _seekPromptSuppressionDuration,
    bool dismissVisiblePrompts = true,
  }) {
    final until = DateTime.now().add(duration);
    final currentUntil = _suppressSeekPromptsUntil;
    if (currentUntil == null || until.isAfter(currentUntil)) {
      _suppressSeekPromptsUntil = until;
    }

    if (!dismissVisiblePrompts || !mounted) return;

    final hadSkipPrompt = _skipSegment != null;
    final hadNextUpPrompt = _showNextUp;
    if (!hadSkipPrompt && !hadNextUpPrompt) return;

    if (hadSkipPrompt) {
      _resetSkipSegmentAutoHide();
    }
    setState(() {
      if (hadSkipPrompt) {
        _skipSegment = null;
        _skipTo = null;
      }
      if (hadNextUpPrompt) {
        _showNextUp = false;
        _nextUpItem = null;
      }
    });

    if (hadNextUpPrompt) {
      _manager.suppressAutoNext = false;
    }
  }

  void _checkSegments(Duration position) {
    final result = _segmentService.checkPosition(position);
    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );
    if (result.shouldSkip && result.skipTo != null) {
      final isOutro = result.segment?.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _showNextUp) {
        return;
      }
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUpOverlay()) {
        unawaited(_seekDirect(result.skipTo!));
        _presentNextUpOverlay();
        return;
      }
      if (isOutro && !_hasDistinctQueueNextItem()) {
        unawaited(_leaveOrAsk(EndOfShowTrigger.ended));
        return;
      }
      _seekDirect(result.skipTo!);
      _clearSkipSegment();
      return;
    }
    if (_areSeekPromptsSuppressed()) {
      if (_skipSegment != null) {
        _clearSkipSegment();
      }
      return;
    }
    if (result.shouldAsk && result.isNew && result.segment != null) {
      final isOutro = result.segment!.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUpOverlay()) {
        _presentNextUpOverlay();
        return;
      }
      setState(() {
        _skipSegment = result.segment;
        _skipTo = result.skipTo;
        _controlsVisible = false;
      });
      _hideTimer?.cancel();
      _scheduleSkipSegmentAutoHide();
      _focusTvSkipSegment();
    } else if (result.isNone && _skipSegment != null) {
      _clearSkipSegment();
    }
  }

  void _checkNextUp(Duration position) {
    if (!_shouldShowNextUpOverlay()) {
      return;
    }

    final nextUpBehavior = _prefs.get(UserPreferences.nextUpBehavior);

    final duration = _state.duration;
    if (duration <= Duration.zero) return;

    final remaining = duration - position;
    final threshold = nextUpBehavior == NextUpBehavior.extended
        ? const Duration(seconds: 1)
        : const Duration(milliseconds: 500);

    final activeSegment = _segmentService.activeSegment;
    final inOutro = activeSegment?.type == MediaSegmentType.outro;
    if (inOutro && remaining > threshold) {
      return;
    }

    if (remaining <= threshold) {
      _presentNextUpOverlay();
    }
  }

  bool _shouldShowNextUpOverlay() {
    final nextUpBehavior = _prefs.get(UserPreferences.nextUpBehavior);
    if (_areSeekPromptsSuppressed() ||
        nextUpBehavior == NextUpBehavior.disabled ||
        _nextUpDismissed ||
        _showNextUp) {
      return false;
    }

    if (_isPrerollQueueItem(_queue.currentItem)) {
      return false;
    }

    return _nextUpCandidate() != null;
  }

  bool _isEligibleNextQueueItem(dynamic item) {
    if (item is AggregatedItem) {
      return isEligibleNextEpisodeCandidate(item);
    }
    if (item is Map) {
      return isEligibleNextEpisodeCandidateRaw(item.cast<String, dynamic>());
    }
    return true;
  }

  bool _hasDistinctQueueNextItem() {
    if (!_queue.hasNext) {
      return false;
    }

    // Treat repeat-all wraparound as "no real next episode" for Next Up.
    final currentIndex = _queue.currentIndex;
    if (currentIndex < 0 || currentIndex >= _queue.length - 1) {
      return false;
    }

    final nextItem = _queue.peekNext;
    if (nextItem == null) {
      return false;
    }

    if (!_isEligibleNextQueueItem(nextItem)) {
      return false;
    }

    final currentId = _itemIdForQueueItem(_queue.currentItem);
    final nextId = _itemIdForQueueItem(nextItem);
    if (currentId != null && nextId != null && currentId == nextId) {
      return false;
    }

    return true;
  }

  AggregatedItem? _nextUpCandidate() {
    if (!_hasDistinctQueueNextItem()) {
      return null;
    }

    final nextItem = _queue.peekNext;
    return nextItem is AggregatedItem ? nextItem : null;
  }

  void _presentNextUpOverlay() {
    if (!_shouldShowNextUpOverlay()) return;

    final nextItem = _nextUpCandidate();
    if (nextItem == null) return;

    _manager.suppressAutoNext = true;
    _resetSkipSegmentAutoHide();
    setState(() {
      _showNextUp = true;
      _nextUpItem = nextItem;
      _controlsVisible = false;
      _skipSegment = null;
      _skipTo = null;
    });
    _hideTimer?.cancel();
    _focusTvNextUpPlay();
  }

  Future<void> _handleNextUpPlay() async {
    if (_isNextUpAdvancing) return;
    if (!_hasDistinctQueueNextItem()) {
      _handleNextUpCancel();
      return;
    }
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _isNextUpAdvancing = true;
    setState(() => _showNextUp = false);
    try {
      if (!await _checkStillWatching()) return;
      // 2026-12-06: the end of a season of a library or delivered show is
      // asked on the way; anything else goes straight on, as before.
      await _leaveOrAsk(EndOfShowTrigger.ended, advance: true);
    } finally {
      _isNextUpAdvancing = false;
    }
  }

  void _handleNextUpDismiss() {
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _manager.suppressAutoNext = false;
    setState(() {
      _showNextUp = false;
      _nextUpDismissed = true;
    });
  }

  void _handleNextUpCancel() {
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    setState(() {
      _showNextUp = false;
      _nextUpDismissed = true;
    });
    unawaited(_leaveOrAsk(EndOfShowTrigger.ended));
  }

  void _focusTvNextUpPlay({int attempt = 0}) {
    if (!PlatformDetection.isTV || !_showNextUp) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_showNextUp) return;
      _tvNextUpPlayFocus.requestFocus();

      if (!_tvNextUpPlayFocus.hasFocus && attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _focusTvNextUpPlay(attempt: attempt + 1);
        });
      }
    });
  }

  /// Returns false when the viewer chose to stop, so the caller can drop the
  /// queue advance it was about to make.
  Future<bool> _checkStillWatching() async {
    final behavior = _prefs.get(UserPreferences.stillWatchingBehavior);
    if (behavior == StillWatchingBehavior.disabled) return true;
    if (_consecutiveEpisodes < behavior.episodes) return true;

    _manager.pause();
    final shouldContinue = await StillWatchingDialog.show(context);
    if (shouldContinue != true) {
      unawaited(_exitPlayback());
      return false;
    }

    _consecutiveEpisodes = 0;
    // The finished episode is deliberately not resumed. Replaying it lands a
    // late end of track callback on the manager, and once the advance below
    // clears suppressAutoNext that callback ends the session and closes the
    // screen, which looks like continue exiting playback. The advance starts
    // the next episode on its own.
    return true;
  }

  void _skipCurrentSegment() {
    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );
    final isOutro =
        _skipSegment?.type == MediaSegmentType.outro ||
        _segmentService.activeSegment?.type == MediaSegmentType.outro;
    if (isOutro) {
      final item = _queue.currentItem;
      final itemId = _itemIdForQueueItem(item);
      if (itemId != null && itemId.isNotEmpty) {
        try {
          final mutations = ItemMutationRepository(_clientForQueueItem(item));
          unawaited(
            mutations.setPlayed(itemId, isPlayed: true).catchError((_) {}),
          );
          final raw = _rawDataForQueueItem(item);
          if (raw != null) {
            final existingUserData = raw['UserData'];
            final userData = existingUserData is Map<String, dynamic>
                ? existingUserData
                : (existingUserData is Map
                      ? existingUserData.cast<String, dynamic>()
                      : <String, dynamic>{});
            userData['Played'] = true;
            raw['UserData'] = userData;
          }
        } catch (_) {}
      }
    }
    if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUpOverlay()) {
      final skipTo = _skipTo;
      if (skipTo != null) {
        unawaited(_seekDirect(skipTo));
      }
      _presentNextUpOverlay();
      return;
    }
    if (isOutro && !_hasDistinctQueueNextItem()) {
      unawaited(_leaveOrAsk(EndOfShowTrigger.ended));
      return;
    }

    if (_skipTo != null) {
      _seekDirect(_skipTo!);
    }
    _resetSkipSegmentAutoHide();
    setState(() {
      _skipSegment = null;
      _skipTo = null;
    });
    _showControls(focusSeekbar: true);
  }

  void _dismissSkipSegment() {
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _clearSkipSegment();
  }

  void _clearSkipSegment() {
    _resetSkipSegmentAutoHide();
    setState(() {
      _skipSegment = null;
      _skipTo = null;
    });
  }

  void _resetSkipSegmentAutoHide() {
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    _skipSegmentAutoHideEnabled = false;
    _skipSegmentAutoHidePending = false;
  }

  /// Whether the skip button is currently drawn. While the auto-hide cooldown
  /// runs it stays up on its own; afterwards it rides along with the OSD.
  /// With auto-hide off it stays up until the segment ends.
  bool get _isSkipSegmentButtonVisible =>
      _skipSegment != null &&
      (!_skipSegmentAutoHideEnabled ||
          _skipSegmentAutoHidePending ||
          _controlsVisible);

  /// Hides the skip button after the user-configured cooldown. Once it has
  /// elapsed the button no longer clears the segment outright: it only hides
  /// while the OSD is up, and reappears whenever the OSD reappears.
  void _scheduleSkipSegmentAutoHide() {
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    _skipSegmentAutoHideEnabled = false;
    _skipSegmentAutoHidePending = false;
    final seconds = _prefs.get(UserPreferences.mediaSegmentAutoHide).seconds;
    if (seconds <= 0) return;
    _skipSegmentAutoHideEnabled = true;
    _skipSegmentAutoHidePending = true;
    _skipSegmentAutoHideTimer = Timer(Duration(seconds: seconds), () {
      _skipSegmentAutoHideTimer = null;
      if (!mounted || _skipSegment == null) return;
      _skipSegmentAutoHidePending = false;
      // If the OSD is hidden the button hides with it; if the OSD is up it
      // stays, and from now on it follows the OSD visibility.
      setState(() {});
    });
  }

  /// Asks the server, once per item, what the end-of-show question needs
  /// ([loadEndOfShowFacts]). Until the answer arrives the facts are
  /// [EndOfShowFacts.none], which asks nothing.
  void _resolveEndOfShowFacts() {
    final item = _queue.currentItem;
    final id = playingItemIdOf(item);
    if (id == null || id.isEmpty || id == _endOfShowFactsFor) return;
    _endOfShowFactsFor = id;
    _endOfShowFacts = EndOfShowFacts.none;
    final MediaServerClient client;
    try {
      client = _clientForQueueItem(item);
    } catch (_) {
      return;
    }
    unawaited(
      loadEndOfShowFacts(client: client, itemId: id).then((facts) {
        if (!mounted || _endOfShowFactsFor != id) return;
        _endOfShowFacts = facts;
        // A recording: the list of watched episodes of its show, ready by
        // the end (2026-12-06).
        if ((facts.isRecording || facts.isSeasonEnd) &&
            facts.recentlyDeleted) {
          EndOfShowWatchedLoader.start(client, id);
        }
      }),
    );
  }

  /// Leaves the player, asking first when this is the end of a recording the
  /// viewer may delete ([EndOfShow.offerFor]); otherwise exactly
  /// [_exitPlayback]. The phone's half of the TV host's `_leaveOrAsk`.
  ///
  /// At the natural end the player has already stopped, so the question
  /// stands over whatever picture the player left (on the TV the last frame
  /// is held for it; the phone has no hold).
  ///
  /// [advance] (2026-12-06): on the way to the next episode (the Up Next
  /// card's countdown or Play). Only the end of a season of a library or
  /// delivered show is asked then; whatever the answer, or none within the
  /// card's countdown, the next episode then plays.
  Future<void> _leaveOrAsk(
    EndOfShowTrigger trigger, {
    bool advance = false,
  }) async {
    Future<void> done() => advance ? _manager.next() : _exitPlayback();
    if (_endOfShowOpen) return;
    if (_isStopping || !mounted) return advance ? null : _exitPlayback();
    final item = _queue.currentItem;
    final id = playingItemIdOf(item);
    final facts = id != null && id.isNotEmpty && id == _endOfShowFactsFor
        ? _endOfShowFacts
        : EndOfShowFacts.none;
    final duration = _state.duration;
    final position =
        trigger == EndOfShowTrigger.ended && duration > Duration.zero
            ? duration
            : _state.position;
    final offer = EndOfShow.offerFor(
      facts,
      trigger: trigger,
      position: position,
      duration: duration,
      seasonAskedRecently: SeasonEndMemory.instance.askedRecently(
        facts.seasonKey,
      ),
    );
    if (offer == null || id == null || (advance && !offer.seasonEnd)) {
      return done();
    }
    final MediaServerClient client;
    try {
      client = _clientForQueueItem(item);
    } catch (_) {
      return done();
    }
    _endOfShowOpen = true;
    final wasPlaying = _state.isPlaying;
    if (wasPlaying) await _manager.pause();
    if (!mounted) {
      _endOfShowOpen = false;
      return;
    }
    // The list of watched episodes (2026-12-06), only where a delete can be
    // undone (the list is asked only then).
    final list = offer.recentlyDeleted
        ? await EndOfShowWatchedLoader.answer(client, id)
        : null;
    if (!mounted) {
      _endOfShowOpen = false;
      return;
    }
    if (offer.seasonEnd) {
      if (!usesEndOfShowList(offer, list)) {
        _endOfShowOpen = false;
        return done();
      }
      SeasonEndMemory.instance.noteAsked(facts.seasonKey);
    }
    final autoplay = _prefs.get(UserPreferences.autoplayNextEpisode);
    final nextUpMs = _prefs.get(UserPreferences.nextUpTimeout);
    final autoAnswerAfter =
        advance &&
            autoplay &&
            nextUpMs > 0 &&
            !WidgetsBinding
                .instance
                .platformDispatcher
                .accessibilityFeatures
                .accessibleNavigation
        ? Duration(milliseconds: nextUpMs)
        : null;
    final run = await runEndOfShowAsking(
      context,
      offer: offer,
      itemId: id,
      delete: client.itemsApi.deleteItem,
      surface: 'phone-player',
      playing: ManagerPlayingItemSession(_manager),
      list: list,
      deleteWatched: UnifiedSearchRepository(client).endOfShowDeleteWatched,
      autoAnswerAfter: autoAnswerAfter,
    );
    final result = run.result;
    _endOfShowOpen = false;
    if (!mounted) return;
    switch (result) {
      case EndOfShowResult.keepWatching:
        if (wasPlaying) await _manager.resume();
        return;
      case EndOfShowResult.left:
        return done();
      case EndOfShowResult.deleted:
      case EndOfShowResult.deletedAll:
      case EndOfShowResult.alreadyGone:
      case EndOfShowResult.deleteFailed:
        final message = run.message;
        if (message != null) {
          FloatingNotification.show(context, '', message, null);
        }
        return done();
    }
  }

  Future<void> _exitPlayback({bool toHome = false}) async {
    // A screen already gone has nothing to leave (its dispose stopped the
    // player): reached after an awaited question, setState here threw.
    if (_isStopping || !mounted) return;
    setState(() {
      _isStopping = true;
    });
    _cancelTvTemporarySpeedHold();
    if (!PlatformDetection.isTV) _pipService.enableAutoPiP(false);
    if (_wasAlwaysOnTopOnEntry == false && _isAlwaysOnTop) {
      await _setAlwaysOnTop(false);
    }
    if (PlatformDetection.useDesktopUi &&
        _wasDesktopFullscreenOnEntry == false) {
      final isFullscreen = await FullscreenHelper.isFullscreen();
      if (isFullscreen) {
        await _setDesktopFullscreen(false);
      }
    }
    await _restoreSystemUiForExit();
    if (mounted) {
      _dismissTopOverlayRouteIfAny();
      setState(() {
        _readyToPop = true;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          // Home from the toolbar: the whole stack goes, as the Apple TV's
          // Home does it, and the app is on Home.
          final router = toHome ? GoRouter.maybeOf(context) : null;
          if (router != null) {
            router.go(Destinations.home);
          } else if (context.canPop()) {
            context.pop();
          } else {
            Navigator.of(context).pop();
          }
        }
      });
    }
    unawaited(_manager.stop(userInitiated: false));
  }

  Future<void> _restoreSystemUiForExit() async {
    if (_didRestoreSystemUiOnExit) return;
    _didRestoreSystemUiOnExit = true;
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    // On an iPhone a landscape lock is handed back as portrait first, so the
    // app does not stay sideways after the player (Phase 0, shot 07).
    await PlayerOrientationPolicy.restoreOnExit(
      wasLockedLandscape: _forcedLandscape,
    );
  }

  void _updateDisplayPlaying(bool playing) {
    _displayPlayingDebounce?.cancel();
    _displayPlayingDebounce = null;
    if (playing) {
      if (!_displayPlaying && mounted) {
        setState(() => _displayPlaying = true);
      }
      return;
    }
    final delay = _state.isBuffering
        ? const Duration(milliseconds: 600)
        : const Duration(milliseconds: 200);
    _displayPlayingDebounce = Timer(delay, () {
      if (mounted && !_state.isPlaying) {
        setState(() => _displayPlaying = false);
      }
    });
  }

  void _startEndsAtTicker() {
    _endsAtTicker?.cancel();
    _endsAtTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted ||
          !_controlsVisible ||
          _isOsdLocked ||
          _isCurrentPreroll ||
          _state.duration <= Duration.zero) {
        return;
      }
      setState(() {});
    });
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = null;
    // H9: no timer at all while VoiceOver or Switch Control runs; the
    // controls go when the viewer taps the picture.
    final hideDelay = TouchPlayerChrome.autoHideDelay(
      accessibleNavigation: TouchPlayerChrome.accessibleNavigationNow(context),
      touch: PlatformDetection.useMobileUi,
    );
    if (hideDelay == null) return;
    _hideTimer = Timer(hideDelay, () {
      // VoiceOver turned on while the timer ran: the same rule.
      if (mounted && TouchPlayerChrome.accessibleNavigationNow(context)) {
        return;
      }
      // Spec §4.6: Stage 2 never auto-hides.
      if (mounted && _state.isPlaying && !_infoExpanded) {
        setState(() {
          _controlsVisible = false;
          if (PlatformDetection.isMobile &&
              _prefs.get(UserPreferences.osdLockEnabled)) {
            _isOsdLocked = true;
          }
        });
      }
    });
  }

  void _onSeekbarFocusChange() {
    if (mounted) setState(() => _seekbarFocused = _tvSeekbarFocus.hasFocus);
  }

  void _focusTvPrimaryButton() {
    if (!PlatformDetection.isTV) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controlsVisible) return;
      _tvBottomPrimaryFocus.requestFocus();
    });
  }

  // After a transport action from a remote key, reveal the OSD and focus the
  // seekbar when it was hidden, or the primary button when it was already up.
  void _revealControlsAfterTransport() {
    if (!_controlsVisible) {
      _showControls(focusSeekbar: true);
    } else {
      _showControls();
      _focusTvPrimaryButton();
    }
  }

  void _focusTvSeekbar({int attempt = 0}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controlsVisible || _isOsdLocked) return;
      _tvSeekbarFocus.requestFocus();

      if (!_tvSeekbarFocus.hasFocus && attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _focusTvSeekbar(attempt: attempt + 1);
        });
      }
    });
  }

  void _focusTvSkipSegment({int attempt = 0}) {
    if (!PlatformDetection.isTV || _skipSegment == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _skipSegment == null) return;
      _tvSkipSegmentFocus.requestFocus();

      if (!_tvSkipSegmentFocus.hasFocus && attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _focusTvSkipSegment(attempt: attempt + 1);
        });
      }
    });
  }

  void _focusPreferredTvOverlayTarget() {
    if (!PlatformDetection.isTV) return;
    if (_showNextUp) {
      _focusTvNextUpPlay();
      return;
    }
    if (_isSkipSegmentButtonVisible) {
      _focusTvSkipSegment();
      return;
    }
    _focusTvSeekbar();
  }

  /// Down from the skip-segment card: the transport comes back and takes the
  /// ring, on the seekbar.
  ///
  /// The Apple TV overlay host's opposite number is `_returnFromOffer`, and
  /// this is the same promise made with this screen's own parts. Deliberately
  /// NOT `_showControls(focusSeekbar: true)`: that routes through
  /// [_focusPreferredTvOverlayTarget], which prefers the skip card whenever
  /// one is visible, so Down would have put the ring straight back on the
  /// card it was pressed to get off.
  ///
  /// Works with the controls hidden as well as showing, which is the half
  /// that was missing everywhere: [_showControls] raises them first and
  /// restarts their own hide clock from this press.
  void _returnFromSkipSegment() {
    _showControls();
    _focusTvSeekbar();
  }

  void _showControls({bool focusSeekbar = false}) {
    if (_isCurrentPreroll) {
      _syncPrerollOsdState();
      return;
    }
    setState(() => _controlsVisible = true);
    _scheduleHide();
    if (focusSeekbar) {
      _focusPreferredTvOverlayTarget();
    }
  }

  void _toggleControls() {
    if (_isCurrentPreroll) {
      _syncPrerollOsdState();
      return;
    }
    if (_isOsdLocked) {
      _showControls();
      return;
    }
    if (_infoExpanded) {
      _collapseInfo(cause: 'tap');
      return;
    }
    if (_controlsVisible) {
      _hideTimer?.cancel();
      setState(() => _controlsVisible = false);
    } else {
      _showControls();
    }
  }

  // --- Spec §4 detail panel (Stage 2) ---------------------------------

  PlaybackInfo? _playbackInfoForCurrentItem() {
    final item = _queue.currentItem;
    final raw = _rawDataForQueueItem(item) ??
        (item is String ? _manager.currentOfflineMetadata : null);
    if (raw == null) return null;
    final next = _queue.peekNext;
    final key = '${raw['Id']}|${_itemIdForQueueItem(next)}';
    if (_infoCache != null && _infoCacheKey == key) return _infoCache;
    final nextRaw = _rawDataForQueueItem(next);
    PlaybackInfoUpNext? upNext;
    if (nextRaw != null && raw['Type'] == 'Episode') {
      upNext = PlaybackInfoUpNext.fromRaw(
        nextRaw,
        imageUrl: _infoArtUrl(next, nextRaw) ?? '',
      );
    }
    _infoCacheKey = key;
    return _infoCache = PlaybackInfo.fromRaw(
      raw,
      artUrl: _infoArtUrl(item, raw) ?? '',
      upNext: upNext,
    );
  }

  String? _infoArtUrl(dynamic item, Map<String, dynamic> raw) {
    final id = _itemIdForQueueItem(item);
    if (id == null || id.isEmpty) return null;
    final tags = raw['ImageTags'];
    final primary = tags is Map ? tags['Primary'] as String? : null;
    if (primary == null || primary.isEmpty) return null;
    try {
      return _clientForQueueItem(item).imageApi.getPrimaryImageUrl(
        id,
        maxHeight: 360,
        tag: primary,
      );
    } catch (_) {
      return null;
    }
  }

  PlaybackInfoStrings _playbackInfoStrings() {
    final l10n = AppLocalizations.of(context);
    return PlaybackInfoStrings(
      upNext: l10n.upNext,
      cast: l10n.cast,
      details: l10n.details,
      endsAtTemplate: l10n.endsIn('{time}'),
    );
  }

  String _formatClock(DateTime time) {
    return MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(time),
      alwaysUse24HourFormat: _prefs.get(UserPreferences.use24HourClock),
    );
  }

  /// Stage 1 -> 2 (spec §4.1). The bar is shown first if it was not, so the
  /// stage order is never skipped, and the auto-hide clock stops.
  void _expandInfo({String cause = 'down'}) {
    if (_infoExpanded || _isCurrentPreroll || _showNextUp) return;
    if (_playbackInfoForCurrentItem() == null) return;
    _hideTimer?.cancel();
    setState(() {
      _controlsVisible = true;
      _infoExpanded = true;
    });
    logPlaybackInfoStage(
      'flutter',
      PlaybackInfoStage.statusBar,
      PlaybackInfoStage.expanded,
      cause: cause,
    );
  }

  /// Stage 2 -> 1 (spec §4.5): lands on the status bar, never on clean video.
  void _collapseInfo({String cause = 'up'}) {
    if (!_infoExpanded) return;
    setState(() => _infoExpanded = false);
    logPlaybackInfoStage(
      'flutter',
      PlaybackInfoStage.expanded,
      PlaybackInfoStage.statusBar,
      cause: cause,
    );
    _showControls();
  }

  /// Spec §4.3 block A: one line per press. Returns whether anything moved,
  /// so Up at the top collapses instead.
  bool _scrollInfo(int lines) {
    if (!_infoOverviewScroll.hasClients) return false;
    final position = _infoOverviewScroll.position;
    final step = PlaybackInfoPanel.overviewLineHeight(context) * lines;
    final target = (position.pixels + step).clamp(0.0, position.maxScrollExtent);
    if ((target - position.pixels).abs() < 0.5) return false;
    final reduceMotion = systemReduceMotion(context);
    if (reduceMotion) {
      _infoOverviewScroll.jumpTo(target);
    } else {
      _infoOverviewScroll.animateTo(
        target,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
      );
    }
    return true;
  }

  /// The panel's presses while it is up (spec §4.3, §4.5). Handled for the
  /// TV and desktop key paths alike; media keys fall through untouched.
  KeyEventResult? _handleInfoPanelKey(KeyEvent event) {
    if (!_infoExpanded) return null;
    if (!_controlsVisible) {
      // Something else hid the bar under the panel (a route, a lock). The
      // panel went with it, so the stage is back at 0 and the press below is
      // an ordinary one, not a scroll of a panel nobody can see.
      _infoExpanded = false;
      logPlaybackInfoStage(
        'flutter',
        PlaybackInfoStage.expanded,
        PlaybackInfoStage.clean,
        cause: 'bar-hidden',
      );
      return null;
    }
    final key = event.logicalKey;
    if (key.isBackKey) {
      if (event is KeyDownEvent) _collapseInfo(cause: 'menu');
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      if (!_scrollInfo(-1)) _collapseInfo(cause: 'up');
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _scrollInfo(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.select ||
        key == LogicalKeyboardKey.enter) {
      // Nothing in the panel is focusable; the transport stays put.
      return KeyEventResult.handled;
    }
    return null;
  }

  /// The panel itself, grown from the bottom edge above the transport rows
  /// (spec §4.6: translate nothing, grow the container; 240 ms out, 180 ms
  /// back, the spec's curve; Reduce Motion crossfades).
  Widget _buildInfoStage() {
    if (!_infoExpanded && _infoCache == null) return const SizedBox.shrink();
    final info = _playbackInfoForCurrentItem();
    if (info == null) return const SizedBox.shrink();
    final reduceMotion = systemReduceMotion(context);
    final target = _infoExpanded ? 1.0 : 0.0;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: target),
      duration: reduceMotion
          ? LiveOverlayConstants.reduceMotionCrossfade
          : (_infoExpanded
                ? LiveOverlayConstants.expandToStage2
                : LiveOverlayConstants.collapseToStage1),
      curve: reduceMotion ? Curves.linear : LiveOverlayConstants.stageCurve,
      builder: (context, t, child) {
        if (t <= 0) return const SizedBox.shrink();
        return ClipRect(
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: reduceMotion ? 1.0 : t.clamp(0.0, 1.0),
            child: Opacity(opacity: t.clamp(0.0, 1.0), child: child),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(
          left: PlayerChromeConstants.sideGutter,
          right: PlayerChromeConstants.sideGutter,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        // Rebuilt when the engine's account of what is playing moves, so the
        // quality line is never a stale description of the last item.
        child: ValueListenableBuilder<PlayingFormat?>(
          valueListenable: _playingFormatSource,
          builder: (context, engineFormat, _) => PlaybackInfoPanel(
            info: info,
            strings: _playbackInfoStrings(),
            overviewScroll: _infoOverviewScroll,
            positionStream: _state.positionStream,
            initialPosition: _state.position,
            duration: _state.duration,
            rate: _state.playbackSpeed,
            formatClock: _formatClock,
            qualityLine: _qualityLine(engineFormat),
          ),
        ),
      ),
    );
  }

  static final ValueNotifier<PlayingFormat?> _noPlayingFormat =
      ValueNotifier<PlayingFormat?>(null);

  /// The engine's account of what is playing, where the backend gives one
  /// (the Aether engine on iPhone and iPad); a fixed null elsewhere, and the
  /// line then reads the server's account and the file.
  ValueListenable<PlayingFormat?> get _playingFormatSource {
    if (_manager.backend case final PlayingFormatReporter reporter) {
      // A stand-in backend that never set one up reads as none.
      try {
        return reporter.playingFormat;
      } catch (_) {
        return _noPlayingFormat;
      }
    }
    return _noPlayingFormat;
  }

  /// The info panel's picture and sound words for what is playing now, in
  /// live TV's words (the owner, 2026-10-17; playback/playing_quality.dart).
  String? _qualityLine(PlayingFormat? engineFormat) {
    final resolution = _manager.currentResolution;
    var streams = resolution?.mediaStreams ?? const <Map<String, dynamic>>[];
    if (streams.isEmpty) {
      final item = _queue.currentItem;
      if (item is AggregatedItem) streams = item.mediaStreams;
    }
    final subtitleIndex = _manager.subtitleStreamIndex;
    final subtitleStream = subtitleIndex == null || subtitleIndex < 0
        ? null
        : streams
              .where(
                (s) => s['Type'] == 'Subtitle' && s['Index'] == subtitleIndex,
              )
              .firstOrNull;
    return playingQualityLine(
      streams: streams,
      resolution: resolution,
      audioStreamIndex: _manager.audioStreamIndex,
      subtitlesOn: subtitleStream != null,
      subtitleStream: subtitleStream,
      engine: engineFormat,
    );
  }

  bool _dismissTopOverlayRouteIfAny() {
    final currentRoute = ModalRoute.of(context);
    if (currentRoute == null) return false;

    final navigator = Navigator.of(context);
    var dismissed = false;
    navigator.popUntil((route) {
      if (route == currentRoute) return true;
      dismissed = true;
      return false;
    });
    return dismissed;
  }

  // A skip, a chapter jump or a segment skip lands somewhere the scrub
  // session knows nothing about. Left alone, the session would commit its
  // stale target the next time play is pressed, so it is dropped here and
  // the seek goes straight through.
  Future<void> _seekDirect(Duration target) {
    if (_pendingScrubSeekTarget != null || _isPausedScrubActive || _isSeeking) {
      _scrubSeekCommitId++;
      _pendingScrubSeekTarget = null;
      _isPausedScrubActive = false;
      final resume = _wasPlayingBeforeScrubPause;
      _wasPlayingBeforeScrubPause = false;
      if (resume) unawaited(_manager.resume());
      if (mounted) setState(() => _isSeeking = false);
    }
    return _manager.seekTo(target);
  }

  void _seekRelative(int ms, {bool showControls = true}) {
    _suppressSeekPrompts();
    final target = _state.position + Duration(milliseconds: ms);
    final clamped = Duration(
      milliseconds: target.inMilliseconds.clamp(
        0,
        _state.duration.inMilliseconds,
      ),
    );
    _seekDirect(clamped);
    _lastSeekTime = DateTime.now();
    if (showControls) {
      _showControls();
    }
  }

  void _seekRelativeAccumulate(int ms) {
    _suppressSeekPrompts();
    // While a released commit is still converging, the pending target is
    // already null but _state.position still reads pre-seek - basing a quick
    // follow-up press on it would jump back to the old position.
    final basePosition =
        _pendingScrubSeekTarget ??
        (_isSeeking ? _lastScrubCommitTarget : null) ??
        _state.position;
    final target = basePosition + Duration(milliseconds: ms);
    _prefetchTrickplayDirectional(basePosition, forward: ms > 0);
    _accumulateScrub(target);
  }

  bool get _hasTrickplayPreview =>
      _prefs.get(UserPreferences.trickPlayMode) != TrickplayMode.disabled &&
      (_trickplayInfo?.isValid ?? false);

  // Pauses playback once per scrub session so the trickplay preview has a
  // stable frozen reference; without a preview, scrubbing leaves playback
  // untouched. The Slider path resumes after its committed seek converges;
  // the D-pad path stays paused until the user presses play. Callers gate
  // this on
  // _pendingScrubSeekTarget being null (see _accumulateScrub), not on
  // _isSeeking - _isSeeking can still be true from an OLDER commit that
  // hasn't finished converging yet when a brand new gesture starts (release,
  // then press again quickly), and that stale state must not block this new
  // gesture's own setup.
  void _beginScrub() {
    // Dragging fires PointerMoveEvents, not hover events, so stale
    // _hoverPosition must be cleared or it flashes the wrong preview on drag end.
    _hoverPosition = null;
    // Invalidates any older in-flight _commitScrubSeek the moment a new
    // gesture starts (not just when a new gesture commits) - otherwise that
    // old commit's eventual convergence can clear _isSeeking (or fire
    // resume()) out from under this new, still-active gesture, snapping the
    // frozen timeline back to live position mid-hold.
    _scrubSeekCommitId++;
    if (_hasTrickplayPreview) {
      _prefetchAllTrickplaySheets(_state.position);
      _isPausedScrubActive = true;
      // If an earlier still-resolving commit already paused playback for
      // this chain of overlapping gestures, _wasPlayingBeforeScrubPause is
      // already correctly true - re-reading _state.isPlaying now would see
      // "paused" and wrongly conclude nothing needs resuming later.
      if (!_wasPlayingBeforeScrubPause) {
        _wasPlayingBeforeScrubPause = _state.isPlaying;
        if (_wasPlayingBeforeScrubPause) {
          _manager.pause();
        }
      }
    }
  }

  // Purely visual - moves the frozen scrub target without touching the
  // backend; the session's one real seek fires in _commitPendingScrub.
  void _accumulateScrub(Duration target, {bool showControls = true}) {
    final clamped = Duration(
      milliseconds: target.inMilliseconds.clamp(
        0,
        _state.duration.inMilliseconds,
      ),
    );
    if (_pendingScrubSeekTarget == null) {
      _beginScrub();
    }
    setState(() {
      _pendingScrubSeekTarget = clamped;
      _isSeeking = true;
      _seekValue = clamped.inMilliseconds.toDouble();
    });
    if (showControls) {
      _showControls();
    }
  }

  /// Commits whatever scrub target is pending as the one real seek for this
  /// session. Called on Slider drag-end and on play during a paused D-pad
  /// scrub session - the actual "go" signals, not a timer guess.
  void _commitPendingScrub() {
    _isPausedScrubActive = false;
    final pendingTarget = _pendingScrubSeekTarget;
    if (pendingTarget == null) return;
    _pendingScrubSeekTarget = null;
    _lastScrubCommitTarget = pendingTarget;
    unawaited(_commitScrubSeek(pendingTarget));
  }

  // _isSeeking gates the seekbar between the frozen scrub target and the
  // live position stream (see _buildSeekbar). That stream only updates on
  // the backend's own periodic push, not on seekTo completion, so clearing
  // _isSeeking as soon as the seek is dispatched shows a stale pre-seek
  // position for one frame, then jumps again once the real update arrives.
  //
  // A second commit can still start before an earlier one's wait finishes
  // (e.g. a new gesture beginning right after the previous one committed).
  // Two failure modes if that overlap isn't handled explicitly:
  //  1. positionStream events aren't selective - during overlap the next
  //     one can be a stale event left over from an OLDER, already-abandoned
  //     commit, unrelated to this commit's own target. Waiting for a
  //     reading actually close to *this* target avoids that.
  //  2. An abandoned older commit reaching its resume()/isSeeking-clear
  //     after a newer commit has already taken over must not act at all -
  //     otherwise it can resume playback (or drop the freeze) on the newer
  //     commit's behalf, mid-seek. Checking commitId before every side
  //     effect (not just the final setState) prevents that.
  Future<void> _commitScrubSeek(Duration target) async {
    final commitId = ++_scrubSeekCommitId;
    try {
      await _manager.seekTo(target);
      _lastSeekTime = DateTime.now();
      // .timeout keeps this a real wall-clock deadline: while Strip mode
      // holds the player paused the position stream can go completely
      // silent, and a deadline only checked when an event arrives would
      // never fire.
      await _state.positionStream
          .firstWhere(
            (p) =>
                commitId != _scrubSeekCommitId ||
                (p - target).abs() <= _scrubSeekConvergeTolerance,
          )
          .timeout(_scrubSeekConvergeTimeout);
    } catch (_) {
      // Seek failed, or the real position never converged in time; fall
      // through so the UI doesn't stay frozen on the scrub target forever.
    }
    if (commitId != _scrubSeekCommitId) return;
    if (_wasPlayingBeforeScrubPause) {
      _wasPlayingBeforeScrubPause = false;
      unawaited(_manager.resume());
    }
    if (mounted) {
      setState(() => _isSeeking = false);
    }
  }

  Future<void> _resumeWithConfiguredRewind() async {
    // Every resume control funnels through here. During a paused scrub
    // session, play means "commit the scrubbed target and go" (#1025's
    // press-play-to-continue), not resume-at-the-old-position.
    if (_isPausedScrubActive) {
      _wasPlayingBeforeScrubPause = true;
      _commitPendingScrub();
      return;
    }
    final rewindMs = _prefs.get(UserPreferences.unpauseRewindDuration);
    if (rewindMs > 0) {
      final rewind = Duration(milliseconds: rewindMs);
      final current = _state.position;
      final target = current > rewind ? current - rewind : Duration.zero;
      try {
        await _manager.seekTo(target);
      } catch (_) {}
    }
    await _manager.resume();
  }

  /// Jellyfin's remote Stop, Pause and Unpause (round 12,
  /// [RemotePlaybackCommands]): Stop leaves as Back does ([_exitPlayback]),
  /// Pause and Unpause are the viewer's own.
  Future<bool> _onRemoteCommand(RemotePlaybackCommand command) async {
    if (!mounted) return false;
    switch (command) {
      case RemotePlaybackCommand.stop:
        await _exitPlayback();
      case RemotePlaybackCommand.pause:
        if (_state.isPlaying) _togglePlayPause();
      case RemotePlaybackCommand.unpause:
        if (!_state.isPlaying) _togglePlayPause();
      case RemotePlaybackCommand.playPause:
        _togglePlayPause();
    }
    return true;
  }

  void _togglePlayPause() {
    if (_state.isPlaying) {
      _manager.pause();
      return;
    }
    _resumeWithConfiguredRewind();
  }

  bool _isTvTemporarySpeedKey(LogicalKeyboardKey key) {
    return key == LogicalKeyboardKey.mediaPause;
  }

  bool _canUseTvTemporarySpeedHold() {
    if (!PlatformDetection.isTV) return false;
    if (_castService.activeKind != null) return false;
    if (_isCurrentPreroll) return false;
    if (_isOsdLocked) return false;
    if (!_state.isPlaying) return false;
    if (_syncPlayManager?.state.enabled == true) return false;
    return true;
  }

  KeyEventResult _handleTvTemporarySpeedKeyDownOrRepeat(KeyEvent event) {
    final key = event.logicalKey;
    if (!_isTvTemporarySpeedKey(key)) {
      return KeyEventResult.ignored;
    }

    if (event is KeyRepeatEvent) {
      return KeyEventResult.handled;
    }

    if (!_canUseTvTemporarySpeedHold()) {
      return KeyEventResult.ignored;
    }

    _tvTemporarySpeedHoldTimer?.cancel();
    _tvTemporarySpeedHoldKey = key;
    _tvTemporarySpeedHoldActive = false;
    _tvTemporarySpeedRestoreSpeed = null;
    _tvTemporarySpeedHoldTimer = Timer(_tvTemporarySpeedHoldDelay, () {
      unawaited(_activateTvTemporarySpeedHold(key));
    });
    return KeyEventResult.handled;
  }

  KeyEventResult _handleTvTemporarySpeedKeyUp(KeyUpEvent event) {
    final key = event.logicalKey;
    if (!_isTvTemporarySpeedKey(key) || _tvTemporarySpeedHoldKey != key) {
      return KeyEventResult.ignored;
    }

    final didTriggerHold = _tvTemporarySpeedHoldActive;
    _tvTemporarySpeedHoldTimer?.cancel();
    _tvTemporarySpeedHoldTimer = null;
    _tvTemporarySpeedHoldKey = null;

    if (didTriggerHold) {
      _cancelTvTemporarySpeedHold();
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.mediaPause) {
      _manager.pause();
    } else {
      _togglePlayPause();
    }
    _showControls();
    _focusTvPrimaryButton();
    return KeyEventResult.handled;
  }

  Future<void> _activateTvTemporarySpeedHold(LogicalKeyboardKey key) async {
    if (!mounted || _tvTemporarySpeedHoldKey != key) return;
    if (!_canUseTvTemporarySpeedHold()) return;

    _tvTemporarySpeedHoldActive = true;
    _tvTemporarySpeedRestoreSpeed ??= _state.playbackSpeed;

    if ((_state.playbackSpeed - _tvTemporarySpeed).abs() < 0.001) {
      return;
    }

    try {
      await _manager.setPlaybackSpeed(_tvTemporarySpeed);
    } catch (_) {}
  }

  Future<void> _restoreTvTemporarySpeed(double speed) async {
    try {
      await _manager.setPlaybackSpeed(speed);
    } catch (_) {}
  }

  void _cancelTvTemporarySpeedHold() {
    _tvTemporarySpeedHoldTimer?.cancel();
    _tvTemporarySpeedHoldTimer = null;
    _tvTemporarySpeedHoldKey = null;

    final shouldRestore = _tvTemporarySpeedHoldActive;
    final restoreSpeed = _tvTemporarySpeedRestoreSpeed;

    _tvTemporarySpeedHoldActive = false;
    _tvTemporarySpeedRestoreSpeed = null;

    if (shouldRestore && restoreSpeed != null) {
      unawaited(_restoreTvTemporarySpeed(restoreSpeed));
    }
  }

  int _accelerateSeekStep(int baseMs, KeyEvent event) {
    final key = event.logicalKey;
    if (event is KeyDownEvent) {
      _seekDirection = key;
      _seekRepeatCount = 0;
      return baseMs;
    }
    if (event is KeyRepeatEvent) {
      if (_seekDirection != key) {
        _seekDirection = key;
        _seekRepeatCount = 0;
        return baseMs;
      }
      _seekRepeatCount++;
      if (_seekRepeatCount > 18) return baseMs * 12;
      if (_seekRepeatCount > 10) return baseMs * 6;
      if (_seekRepeatCount > 4) return baseMs * 2;
      return baseMs;
    }
    return baseMs;
  }

  void _resetSeekAcceleration() {
    _seekDirection = null;
    _seekRepeatCount = 0;
  }

  String _formatDelay(double seconds) {
    if (seconds == 0) return AppLocalizations.of(context).none;
    return '${seconds >= 0 ? '+' : ''}${(seconds * 1000).round()} ms';
  }

  SubtitleViewConfiguration _buildSubtitleConfig() {
    final style = SubtitleStyle.forResolution(
      _prefs,
      _manager.currentResolution,
    );
    final textColor = Color(style.textColor);
    final bgColor = Color(style.backgroundColor);
    final strokeColor = Color(style.strokeColor);
    final prefSize = style.fontSize;
    final fontWeight = style.fontWeight;
    final offset = style.verticalOffset;

    final baseSize = PlatformDetection.useMobileUi ? 40.0 : 32.0;
    final fontSize = (prefSize / 24.0) * baseSize;

    final basePadding = PlatformDetection.useMobileUi ? 16.0 : 24.0;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final bottomPadding = math.max(
      basePadding + (offset * screenHeight * 0.5),
      // Clear of the control bar while it shows (round 11).
      _subtitleBarPushed == null
          ? 0.0
          : _subtitleBarPushed! + phoneSubtitleBarGap,
    );

    final strokeShadows = subtitleStrokeShadows(strokeColor, fontSize);

    final activeIndex = _manager.subtitleStreamIndex;
    bool isAssOrPgs = false;
    if (activeIndex != null && activeIndex >= 0) {
      final mediaStreams = _manager.currentResolution?.mediaStreams;
      if (mediaStreams != null) {
        final activeStream = mediaStreams.firstWhere(
          (s) => s['Index'] == activeIndex,
          orElse: () => const <String, dynamic>{},
        );
        final codec = activeStream['Codec'] as String?;
        isAssOrPgs = shouldRenderSubtitleNatively(codec);
      }
    }

    return SubtitleViewConfiguration(
      visible: PlatformDetection.isDesktop ? false : !isAssOrPgs,
      style: TextStyle(
        inherit: false,
        height: 1.4,
        fontSize: fontSize,
        color: textColor,
        fontWeight: fontWeight >= 700 ? FontWeight.bold : FontWeight.normal,
        backgroundColor: bgColor,
        fontFamilyFallback: const ['Roboto', 'Noto Sans', 'Arial'],
        shadows: strokeShadows,
      ),
      textAlign: TextAlign.center,
      padding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, bottomPadding),
    );
  }

  void _applySubtitleStyle() {
    final backend = _activeBackend;
    if (backend == null) return;

    final style = SubtitleStyle.forResolution(
      _prefs,
      _manager.currentResolution,
    );
    final textColor = style.textColor;
    final backgroundColor = style.backgroundColor;
    final strokeColor = style.strokeColor;
    final fontSize = style.fontSize;
    final fontWeight = style.fontWeight;
    // Above the control bar while it shows (round 11): the engine draws the
    // film's own subtitles under the chrome, and at the accessibility text
    // sizes the bar reaches past them.
    final barHeight = _subtitleBarPushed;
    final verticalOffset = barHeight == null
        ? style.verticalOffset
        : subtitleOffsetForPhoneBar(
            style.verticalOffset,
            barHeight: barHeight,
            // The engine places them in the picture's own view.
            screenHeight: _portraitPicture()?.height ??
                MediaQuery.maybeSizeOf(context)?.height ??
                0,
          );

    // Embedded-style overrides are Media3-specific (Android only) and live on
    // the Media3PlayerBackend's wider signature, not the base PlayerBackend.
    if (backend is Media3PlayerBackend) {
      unawaited(
        backend.configureSubtitleStyle(
          textColor: textColor,
          backgroundColor: backgroundColor,
          strokeColor: strokeColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
          verticalOffset: verticalOffset,
          applyEmbeddedStyles: _prefs.get(
            UserPreferences.subtitlesUseEmbeddedStyles,
          ),
          applyEmbeddedFontSizes: _prefs.get(
            UserPreferences.subtitlesUseEmbeddedFontSizes,
          ),
        ),
      );
    } else {
      unawaited(
        backend.configureSubtitleStyle(
          textColor: textColor,
          backgroundColor: backgroundColor,
          strokeColor: strokeColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
          verticalOffset: verticalOffset,
          // The system caption style's edge and face, as the Apple TV hosts
          // send them; null (the app's own style) everywhere else.
          edgeStyle: style.edgeStyle,
          fontFamily: style.fontFamily,
        ),
      );
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (_isCurrentPreroll) {
      if (event is KeyUpEvent) {
        final isBackKey = event.logicalKey.isBackKey;
        if (isBackKey) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }

      if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
        return KeyEventResult.ignored;
      }

      if (event is KeyDownEvent) {
        final isBackKey = event.logicalKey.isBackKey;

        if (isBackKey) {
          if (!_isBackNavigationSuppressed()) {
            unawaited(_leaveOrAsk(EndOfShowTrigger.back));
          }
          return KeyEventResult.handled;
        }

        switch (event.logicalKey) {
          case LogicalKeyboardKey.mediaPlay:
            unawaited(_resumeWithConfiguredRewind());
            return KeyEventResult.handled;
          case LogicalKeyboardKey.mediaPause:
            _manager.pause();
            return KeyEventResult.handled;
          case LogicalKeyboardKey.mediaPlayPause:
          case LogicalKeyboardKey.space:
          case LogicalKeyboardKey.enter:
          case LogicalKeyboardKey.select:
            _togglePlayPause();
            return KeyEventResult.handled;

          case LogicalKeyboardKey.mediaFastForward:
            unawaited(_manager.next());
            return KeyEventResult.handled;

          case LogicalKeyboardKey.mediaRewind:
            unawaited(_seekDirect(Duration.zero));
            _lastSeekTime = DateTime.now();
            unawaited(_manager.resume());
            return KeyEventResult.handled;

          default:
            return KeyEventResult.handled;
        }
      }

      if (event is KeyRepeatEvent) {
        final isBackKey = event.logicalKey.isBackKey;
        if (isBackKey) {
          return KeyEventResult.handled;
        }

        switch (event.logicalKey) {
          case LogicalKeyboardKey.mediaPlay:
          case LogicalKeyboardKey.mediaPause:
          case LogicalKeyboardKey.mediaPlayPause:
          case LogicalKeyboardKey.space:
          case LogicalKeyboardKey.enter:
          case LogicalKeyboardKey.select:
          case LogicalKeyboardKey.mediaFastForward:
          case LogicalKeyboardKey.mediaRewind:
            return KeyEventResult.handled;
          default:
            return KeyEventResult.handled;
        }
      }

      return KeyEventResult.ignored;
    }

    if (event is KeyUpEvent) {
      final temporarySpeedResult = _handleTvTemporarySpeedKeyUp(event);
      if (temporarySpeedResult != KeyEventResult.ignored) {
        return temporarySpeedResult;
      }
      final isBackKey = event.logicalKey.isBackKey;
      if (isBackKey) {
        // KeyUp for Back should be consumed to avoid a second route pop.
        return KeyEventResult.handled;
      }
      if (PlatformDetection.isTV && _controlsVisible && !_isOsdLocked) {
        _scheduleHide();
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
          event.logicalKey == LogicalKeyboardKey.arrowRight) {
        _resetSeekAcceleration();
        // With a trickplay preview up, the session survives key-release -
        // the preview stays on the paused frame and play is what commits
        // (#1025). With nothing to browse, release commits directly.
        if (!_hasTrickplayPreview) {
          _commitPendingScrub();
        }
      }
      return KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    if (PlatformDetection.isTV) {
      final temporarySpeedResult = _handleTvTemporarySpeedKeyDownOrRepeat(
        event,
      );
      if (temporarySpeedResult != KeyEventResult.ignored) {
        return temporarySpeedResult;
      }
    }

    // Spec §4.3 / §4.5: while the detail panel is up it owns Up, Down, Back
    // and Select on every platform; media keys still fall through.
    final panelResult = _handleInfoPanelKey(event);
    if (panelResult != null) return panelResult;

    final primaryFocus = FocusManager.instance.primaryFocus;

    if (PlatformDetection.isTV) {
      if (_showNextUp) {
        switch (event.logicalKey) {
          case LogicalKeyboardKey.arrowLeft:
            if (primaryFocus == _tvNextUpDismissFocus) {
              _tvNextUpPlayFocus.requestFocus();
            }
            return KeyEventResult.handled;
          case LogicalKeyboardKey.arrowRight:
            if (primaryFocus == _tvNextUpPlayFocus) {
              _tvNextUpDismissFocus.requestFocus();
            }
            return KeyEventResult.handled;
          case LogicalKeyboardKey.arrowUp:
          case LogicalKeyboardKey.arrowDown:
            return KeyEventResult.handled;
          default:
            break;
        }
      }

      if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
        if (primaryFocus == _tvSecondaryLastFocus) {
          if (_tvTransportFirstFocus.context != null) {
            _tvTransportFirstFocus.requestFocus();
          }
          return KeyEventResult.handled;
        }
        final isBoundaryFocus =
            primaryFocus == _tvTransportLastFocus ||
            primaryFocus == _tvSeekbarFocus;
        if (isBoundaryFocus && _isSkipSegmentButtonVisible) {
          _focusTvSkipSegment();
          return KeyEventResult.handled;
        }
        if (isBoundaryFocus || primaryFocus == _tvSkipSegmentFocus) {
          _showControls();
          return KeyEventResult.handled;
        }
      }

      if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        if (primaryFocus == _tvSkipSegmentFocus) {
          _focusTvSeekbar();
          return KeyEventResult.handled;
        }
        if (primaryFocus == _tvTransportFirstFocus ||
            primaryFocus == _tvSecondaryFocus) {
          _showControls();
          return KeyEventResult.handled;
        }
      }

      switch (event.logicalKey) {
        case LogicalKeyboardKey.goBack:
        case LogicalKeyboardKey.escape:
        case LogicalKeyboardKey.browserBack:
        case LogicalKeyboardKey.backspace:
          if (event is KeyRepeatEvent) {
            return KeyEventResult.handled;
          }
          if (_isBackNavigationSuppressed()) {
            return KeyEventResult.handled;
          }
          if (_showNextUp) {
            _handleNextUpDismiss();
            return KeyEventResult.handled;
          }
          if (_isSkipSegmentButtonVisible) {
            _dismissSkipSegment();
            return KeyEventResult.handled;
          }
          if (_dismissTopOverlayRouteIfAny()) {
            return KeyEventResult.handled;
          }
          if (_infoExpanded) {
            // Spec §4.5: Menu goes up exactly one level, 2 -> 1.
            _suppressBackNavigation(
              duration: const Duration(milliseconds: 500),
            );
            _collapseInfo(cause: 'menu');
            return KeyEventResult.handled;
          }
          if (_controlsVisible) {
            _suppressBackNavigation(
              duration: const Duration(milliseconds: 500),
            );
            _hideTimer?.cancel();
            setState(() => _controlsVisible = false);
            return KeyEventResult.handled;
          }
          unawaited(_leaveOrAsk(EndOfShowTrigger.back));
          return KeyEventResult.handled;
        case LogicalKeyboardKey.arrowLeft:
          if (_showNextUp) {
            return KeyEventResult.ignored;
          }
          if (!_controlsVisible) {
            final step = _accelerateSeekStep(
              _prefs.get(UserPreferences.skipBackLength),
              event,
            );
            _seekRelative(-step, showControls: false);
            _showControls(focusSeekbar: true);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        case LogicalKeyboardKey.arrowRight:
          if (_showNextUp) {
            return KeyEventResult.ignored;
          }
          if (!_controlsVisible) {
            final step = _accelerateSeekStep(
              _prefs.get(UserPreferences.skipForwardLength),
              event,
            );
            _seekRelative(step, showControls: false);
            _showControls(focusSeekbar: true);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        case LogicalKeyboardKey.arrowDown:
          if (_showNextUp || _isSkipSegmentButtonVisible) {
            return KeyEventResult.ignored;
          }
          if (!_controlsVisible) {
            // Spec §4.1: any press from clean video shows the status bar.
            _showControls(focusSeekbar: true);
            return KeyEventResult.handled;
          }
          if (event is KeyRepeatEvent) return KeyEventResult.handled;
          if (_tvSeekbarFocus.hasFocus) {
            // From the timeline, Down first reaches the control row, so the
            // next Down expands from "anywhere on the control row" (§4.1).
            _showControls();
            _tvBottomPrimaryFocus.requestFocus();
            return KeyEventResult.handled;
          }
          _expandInfo(cause: 'down');
          return KeyEventResult.handled;
        case LogicalKeyboardKey.arrowUp:
          if (_isSkipSegmentButtonVisible &&
              primaryFocus == _tvSkipSegmentFocus) {
            // The card hands Up to its host instead of eating it, because a
            // card that eats a key with nothing behind it is the trap this
            // whole change is removing. This screen is the host, and its
            // honest answer is "there is nothing above you": it has no top
            // drawer to bring down, unlike the Apple TV overlay host.
            //
            // Answered here rather than left to fall through, because a
            // declined press reaches Flutter's directional traversal, which
            // would hunt for whatever focusable widget happens to lie above
            // the card and put the ring on it. Down and Back are the ways
            // off this card on this screen, and both work.
            return KeyEventResult.handled;
          }
          if (_showNextUp || _isSkipSegmentButtonVisible) {
            return KeyEventResult.ignored;
          }
          if (!_controlsVisible) {
            // Spec §4.5: Up at Stage 0 is harmless, it shows the bar.
            _showControls(focusSeekbar: true);
            return KeyEventResult.handled;
          }
          if (_tvSeekbarFocus.hasFocus && event is KeyDownEvent) {
            // Spec §4.4: Up from the top of the bar hides it (Stage 1 -> 0).
            _hideTimer?.cancel();
            setState(() => _controlsVisible = false);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        case LogicalKeyboardKey.select:
        case LogicalKeyboardKey.enter:
          if (_showNextUp) {
            return KeyEventResult.ignored;
          }
          if (!_controlsVisible) {
            _togglePlayPause();
            _showControls(focusSeekbar: true);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        case LogicalKeyboardKey.mediaPlay:
          unawaited(_resumeWithConfiguredRewind());
          _revealControlsAfterTransport();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaPause:
          _manager.pause();
          _revealControlsAfterTransport();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaPlayPause:
        case LogicalKeyboardKey.space:
          _togglePlayPause();
          _revealControlsAfterTransport();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaStop:
          _exitPlayback();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaTrackNext:
          unawaited(_manager.next());
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaTrackPrevious:
          unawaited(_manager.previous());
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaFastForward:
          _seekRelative(_prefs.get(UserPreferences.skipForwardLength));
          _showControls(focusSeekbar: PlatformDetection.isTV);
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaRewind:
          _seekRelative(-_prefs.get(UserPreferences.skipBackLength));
          _showControls(focusSeekbar: PlatformDetection.isTV);
          return KeyEventResult.handled;
        default:
          return KeyEventResult.ignored;
      }
    }

    switch (event.logicalKey) {
      case LogicalKeyboardKey.space:
      case LogicalKeyboardKey.mediaPlayPause:
        _togglePlayPause();
        _showControls();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.mediaPlay:
        unawaited(_resumeWithConfiguredRewind());
        _showControls();
        _focusTvPrimaryButton();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.mediaPause:
        _manager.pause();
        _showControls();
        _focusTvPrimaryButton();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.mediaStop:
        _exitPlayback();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.mediaTrackNext:
        unawaited(_manager.next());
        return KeyEventResult.handled;
      case LogicalKeyboardKey.mediaTrackPrevious:
        unawaited(_manager.previous());
        return KeyEventResult.handled;
      case LogicalKeyboardKey.mediaFastForward:
        _seekRelative(_prefs.get(UserPreferences.skipForwardLength));
        _showControls(focusSeekbar: PlatformDetection.isTV);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.mediaRewind:
        _seekRelative(-_prefs.get(UserPreferences.skipBackLength));
        _showControls(focusSeekbar: PlatformDetection.isTV);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowLeft:
        _seekRelative(
          -_accelerateSeekStep(
            _prefs.get(UserPreferences.skipBackLength),
            event,
          ),
        );
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowRight:
        _seekRelative(
          _accelerateSeekStep(
            _prefs.get(UserPreferences.skipForwardLength),
            event,
          ),
        );
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowUp:
        // Spec §4.5: Up collapses one level; at Stage 0 it shows the bar.
        // Volume keeps the wheel, M and the volume button.
        if (event is KeyRepeatEvent) return KeyEventResult.handled;
        if (_controlsVisible) {
          _hideTimer?.cancel();
          setState(() => _controlsVisible = false);
        } else {
          _showControls();
        }
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowDown:
        // Spec §4.1: Down shows the bar, then expands the detail panel.
        if (event is KeyRepeatEvent) return KeyEventResult.handled;
        if (!_controlsVisible) {
          _showControls();
        } else {
          _expandInfo(cause: 'down');
        }
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyK:
        _togglePlayPause();
        _showControls();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyJ:
        _seekRelative(
          -_accelerateSeekStep(
            _prefs.get(UserPreferences.skipBackLength),
            event,
          ),
        );
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyL:
        _seekRelative(
          _accelerateSeekStep(
            _prefs.get(UserPreferences.skipForwardLength),
            event,
          ),
        );
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyH:
        if (event is! KeyRepeatEvent) {
          _exitPlayback();
        }
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyF:
        if (PlatformDetection.useDesktopUi) {
          unawaited(_toggleDesktopFullscreen());
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      case LogicalKeyboardKey.keyM:
        _toggleMute();
        _showControls();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyC:
        unawaited(_toggleSubtitlesQuick());
        return KeyEventResult.handled;
      case LogicalKeyboardKey.comma:
        _stepPlaybackSpeed(-1);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.period:
        _stepPlaybackSpeed(1);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyI:
        if (HardwareKeyboard.instance.isShiftPressed) {
          // Shift+I: mpv's own statistics overlay, same key as in mpv.
          final backend = _mpvStatsBackend;
          if (backend == null) return KeyEventResult.ignored;
          if (event is! KeyRepeatEvent) unawaited(backend.toggleMpvStats());
          return KeyEventResult.handled;
        }
        // Play method, codec and bitrate are the machinery's vocabulary
        // (rule 13): only the diagnostics switch asks for them. Otherwise I
        // opens the same detail panel Down does.
        if (_prefs.get(UserPreferences.diagnosticLoggingEnabled)) {
          _showStreamInfo();
          _showControls();
        } else if (_infoExpanded) {
          _collapseInfo(cause: 'key-i');
        } else {
          _showControls();
          _expandInfo(cause: 'key-i');
        }
        return KeyEventResult.handled;
      case LogicalKeyboardKey.escape:
        if (PlatformDetection.useDesktopUi && _isDesktopFullscreen) {
          unawaited(_setDesktopFullscreen(false));
          return KeyEventResult.handled;
        }
        _exitPlayback();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.select:
      case LogicalKeyboardKey.enter:
        if (_controlsVisible) {
          _togglePlayPause();
        } else {
          _showControls();
        }
        return KeyEventResult.handled;
      default:
        return KeyEventResult.ignored;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hideOsdForPreroll = _isCurrentPreroll;
    _syncSubtitleBarClearance(
      barShown: _controlsVisible && !_isOsdLocked && !hideOsdForPreroll,
    );
    // Volume and brightness ride on the vertical swipe, which is easy to brush
    // by accident when a phone changes hands, so it turns off on its own
    // rather than by locking the whole OSD.
    // iPhone and iPad have their own vocabulary instead (TouchPlayerGestures):
    // a swipe down closes, a pinch fills or fits.
    final touchGestures = TouchPlayerGestures.applies && !_isOsdLocked;
    final swipeGestures =
        PlatformDetection.useMobileUi &&
        !TouchPlayerGestures.applies &&
        !_isOsdLocked &&
        _prefs.get(UserPreferences.playerSwipeGestures);
    if (_isInPiP) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(fit: StackFit.expand, children: [_buildVideoSurface()]),
      );
    }

    return PopScope(
      canPop: _readyToPop,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_isBackNavigationSuppressed()) {
          return;
        }
        if (_showNextUp) {
          _handleNextUpDismiss();
          return;
        }
        if (_isSkipSegmentButtonVisible) {
          _dismissSkipSegment();
          return;
        }
        if (_dismissTopOverlayRouteIfAny()) {
          return;
        }
        if (_infoExpanded) {
          // Spec §4.5: 2 -> 1 before 1 -> 0 before exit.
          _suppressBackNavigation(duration: const Duration(milliseconds: 500));
          _collapseInfo(cause: 'back');
          return;
        }
        if (_controlsVisible) {
          _suppressBackNavigation(duration: const Duration(milliseconds: 500));
          _hideTimer?.cancel();
          setState(() => _controlsVisible = false);
          return;
        }
        unawaited(_leaveOrAsk(EndOfShowTrigger.back));
      },
      child: Scaffold(
        // Overlay mode: black - the capture sits inside the body, so the
        // background is not part of it. DWM mode: transparent while the video
        // shows through - the video window sits behind a see-through runner
        // window, so any opaque pixel here would cover it.
        backgroundColor: HdrComposition.videoBehindFlutter && _videoShowsThrough
            ? Colors.transparent
            : Colors.black,
        body: Focus(
          focusNode: _overlayFocus,
          autofocus: true,
          onKeyEvent: _handleKeyEvent,
          child: GestureDetector(
            onTap: PlatformDetection.isTV ? null : _toggleControls,
            onDoubleTapDown: PlatformDetection.isTV
                ? null
                : PlatformDetection.useMobileUi && !_isOsdLocked
                ? _onDoubleTapDown
                : null,
            onDoubleTap: PlatformDetection.useDesktopUi
                ? null
                : _handleDoubleTapGesture,
            onVerticalDragStart: swipeGestures ? _onVerticalDragStart : null,
            onVerticalDragUpdate: swipeGestures ? _onVerticalDragUpdate : null,
            onVerticalDragEnd: swipeGestures ? _onVerticalDragEnd : null,
            onVerticalDragCancel: swipeGestures ? _onVerticalDragCancel : null,
            onScaleStart: touchGestures ? _onTouchScaleStart : null,
            onScaleUpdate: touchGestures ? _onTouchScaleUpdate : null,
            onScaleEnd: touchGestures ? _onTouchScaleEnd : null,
            behavior: HitTestBehavior.opaque,
            child: Listener(
              onPointerSignal: PlatformDetection.useDesktopUi
                  ? _handleScrollSignal
                  : null,
              child: MouseRegion(
                cursor: PlatformDetection.useDesktopUi && !_controlsVisible
                    ? SystemMouseCursors.none
                    : SystemMouseCursors.basic,
                onHover: (_) {
                  if (PlatformDetection.useDesktopUi) {
                    if (_controlsVisible) {
                      _scheduleHide();
                    } else {
                      _showControls();
                    }
                  }
                },
                // Everything this screen draws is mirrored into the layered
                // window, not just the chrome - the OSDs, next-up,
                // skip-segment and the locked overlay are siblings below.
                // Routes above this screen (pickers, the info sheet) are
                // outside this subtree and cannot be mirrored; both the
                // capture and the video window stand down while one is open.
                //
                // Wrapped unconditionally so the subtree keeps one element
                // identity; toggling a wrapper re-parents it and the player
                // loses its focus node.
                child: HdrOverlayCapture(
                  enabled:
                      // In DWM mode the compositor already draws Flutter over
                      // the video.
                      !HdrComposition.videoBehindFlutter &&
                      _nativeHdrEngaged &&
                      !_routeCovered,
                  channel: _hdrOverlayChannel,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Transparent while mpv owns the video window: this
                      // capture is drawn over the picture, so black here would
                      // paint it out.
                      Positioned.fill(
                        child: ColoredBox(
                          color: _videoShowsThrough
                              ? Colors.transparent
                              : Colors.black,
                        ),
                      ),
                      _buildVideoSurface(),
                      if (PlatformDetection.isWeb)
                        const Positioned.fill(
                          child: ColoredBox(color: Colors.transparent),
                        ), // Workaround for a Flutter web issue where the video surface can block pointer events.
                      _buildTrickplayVideoCover(),
                      _buildBringupOverlay(context),
                      if (_isRestoringPosition)
                        const Positioned.fill(
                          child: ColoredBox(color: Colors.black),
                        ),
                      _buildPausedDescriptionOverlay(),
                      // Under the chrome, so its close button still answers.
                      PlaybackFailureOverlay(
                        controller: _failure,
                        forTouch: true,
                        onBack: () =>
                            unawaited(_leaveOrAsk(EndOfShowTrigger.back)),
                      ),
                      if (_controlsVisible &&
                          !_isOsdLocked &&
                          !hideOsdForPreroll) ...[
                        // The chrome stays in the tree while mpv owns its own
                        // window: both native windows are WS_EX_TRANSPARENT, so
                        // these widgets are still what gets hit-tested - only
                        // their pixels are re-sent by HdrOverlayCapture.
                        _buildTopOverlay(context),
                        // On iPhone and iPad the transport is the toolbar's
                        // row under the bar, as on the Apple TV's drawer.
                        if (!PlatformDetection.useLeanbackUi && !_phoneControls)
                          Positioned.fill(
                            child: Center(
                              child: _buildCenterTransportControls(),
                            ),
                          ),
                        _buildBottomOverlay(context),
                      ],
                      _buildBufferingIndicator(),
                      _buildVolumeOverlay(),
                      if (PlatformDetection.useMobileUi)
                        _buildBrightnessOverlay(),
                      if (PlatformDetection.useMobileUi)
                        _buildDoubleTapSkipOverlay(),
                      if (_isOsdLocked && !hideOsdForPreroll)
                        _buildLockedOverlay(),
                      if (_isSkipSegmentButtonVisible)
                        SkipSegmentOverlay(
                          segment: _skipSegment!,
                          onSkip: _skipCurrentSegment,
                          focusNode: PlatformDetection.isTV
                              ? _tvSkipSegmentFocus
                              : null,
                          onDismiss: _clearSkipSegment,
                          // Down off the card, on this screen too. It was
                          // simply never passed, so on every non-Apple-TV
                          // television build (Tizen, Android TV) the card
                          // took Down and dropped it: the viewer was stuck
                          // on the offer with no way back to the transport.
                          // Same key, same meaning, different machinery --
                          // this screen has no stage controller, it has a
                          // controls-visible flag and a seekbar node.
                          onDown: PlatformDetection.isTV
                              ? _returnFromSkipSegment
                              : null,
                          // NO onUp: there is no top drawer on this screen
                          // (`grep TopMenuDrawer` finds none in this file).
                          // The card therefore DECLINES Up rather than
                          // swallowing it, and `_handleTvKeyEvent` takes it
                          // and stops it there, deliberately and with its
                          // reason written down.
                          positionStream: _state.positionStream,
                          initialPosition: _state.position,
                        ),
                      if (_showNextUp && _nextUpItem != null)
                        NextUpOverlay(
                          nextItem: _nextUpItem!,
                          isMinimal:
                              _prefs.get(UserPreferences.nextUpBehavior) ==
                              NextUpBehavior.minimal,
                          imageUrl:
                              _nextUpItem!.primaryImageTag != null &&
                                  _prefs.get(UserPreferences.nextUpBehavior) !=
                                      NextUpBehavior.minimal
                              ? _clientForItem(
                                  _nextUpItem!,
                                ).imageApi.getPrimaryImageUrl(
                                  _nextUpItem!.id,
                                  maxWidth: 400,
                                  tag: _nextUpItem!.primaryImageTag,
                                )
                              : null,
                          timeoutMs: _prefs.get(UserPreferences.nextUpTimeout),
                          onPlayNext: _handleNextUpPlay,
                          onDismiss: _handleNextUpCancel,
                          onTimeout:
                              _prefs.get(UserPreferences.autoplayNextEpisode)
                              ? _handleNextUpPlay
                              : _handleNextUpCancel,
                          focusNode: PlatformDetection.isTV
                              ? _tvNextUpPlayFocus
                              : null,
                          dismissFocusNode: PlatformDetection.isTV
                              ? _tvNextUpDismissFocus
                              : null,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxFit _zoomToFit(ZoomMode mode) => switch (mode) {
    ZoomMode.fit => BoxFit.contain,
    ZoomMode.autoCrop => BoxFit.cover,
    ZoomMode.stretch => BoxFit.fill,
  };

  List<EmbeddedCaptionTrack> get _captionTracks =>
      _activeBackend?.embeddedCaptionTracks ?? const [];

  void _listenForPlayerTrackChanges() {
    _tracksChangedSub?.cancel();
    _tracksChangedSub = _activeBackend?.tracksChangedStream.listen(
      (_) => _onPlayerTracksChanged(),
    );
  }

  /// The player reported what it found inside the picture: put a caption
  /// choice back after a reopen, or turn the first track on for "Closed
  /// Captions + SDH" ([PhonePlayerCaptions]), and show the Subtitles button.
  void _onPlayerTracksChanged() {
    if (!mounted) return;
    final tracks = _captionTracks;
    if (tracks.isEmpty) {
      _captionTrackApplied = false;
    } else if (!_captionTrackApplied &&
        _captionTrackId != null &&
        tracks.any((track) => track.id == _captionTrackId)) {
      _captionTrackApplied = true;
      unawaited(_activeBackend?.setEmbeddedCaptionTrack(_captionTrackId!));
    } else {
      _honourCaptionsAlwaysOn(tracks);
    }
    setState(() {});
  }

  void _honourCaptionsAlwaysOn(List<EmbeddedCaptionTrack> tracks) {
    final id = _phoneCaptions.trackToTurnOn(
      tracks: tracks,
      hasSubtitleStreams: subtitleStreamsBlockCaptionsAlwaysOn(
        _subtitleStreamsNow(),
      ),
      captionAlreadyChosen: _captionTrackId != null,
      followSystem: _prefs.get(UserPreferences.subtitlesFollowSystemStyle),
      itemId: _itemIdForQueueItem(_queue.currentItem),
    );
    if (id == null) return;
    _captionTrackId = id;
    _captionTrackApplied = true;
    unawaited(_activeBackend?.setEmbeddedCaptionTrack(id));
  }

  List<Map<String, dynamic>> _subtitleStreamsNow() {
    final streams =
        _manager.currentResolution?.mediaStreams ??
        (_manager.currentOfflineMetadata?['MediaStreams'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        const <Map<String, dynamic>>[];
    // Only those offered (subtitle_language_filter.dart).
    return visibleSubtitleStreams(
      streams.where((s) => s['Type'] == 'Subtitle').toList(),
      keepIndex: _manager.subtitleStreamIndex,
    );
  }

  /// The system's Subtitles and Captioning settings changed while this item
  /// plays: send the new look to the engine and redraw the subtitles this
  /// screen draws itself, and let "Closed Captions + SDH", if it was just
  /// turned on, act on the captions already found.
  void _onSystemCaptionsChanged() {
    if (!mounted || !_phoneCaptions.styleChanged()) return;
    _applySubtitleStyle();
    _honourCaptionsAlwaysOn(_captionTracks);
    setState(() {});
  }

  void _syncSubtitleActive() {
    if (!PlatformDetection.useNativeVideoSurface || !mounted) return;
    final active = (_manager.subtitleStreamIndex ?? -1) >= 0;
    if (active != _subtitleActive) {
      setState(() {
        _subtitleActive = active;
      });
    }
  }

  void _onVoReady() {
    if (!mounted || !_subtitleActive) return;
    final idx = _manager.subtitleStreamIndex;
    if (idx == null || idx < 0) return;
    unawaited(_manager.changeSubtitleTrack(idx, userInitiated: false));
    if (_subtitleReapplyRetryScheduled || _state.duration > Duration.zero) {
      return;
    }
    _subtitleReapplyRetryScheduled = true;
    unawaited(
      Future<void>.delayed(const Duration(milliseconds: 250)).then((_) async {
        _subtitleReapplyRetryScheduled = false;
        if (!mounted || !_subtitleActive || _state.duration > Duration.zero) {
          return;
        }
        final retryIdx = _manager.subtitleStreamIndex;
        if (retryIdx == null || retryIdx < 0) return;
        await _manager.changeSubtitleTrack(retryIdx, userInitiated: false);
      }),
    );
  }

  Widget _buildTrickplayVideoCover() {
    if (!_isSeeking) return const SizedBox.shrink();
    if (_prefs.get(UserPreferences.trickPlayMode) != TrickplayMode.full) {
      return const SizedBox.shrink();
    }
    final seekPosition = Duration(milliseconds: _seekValue.round());
    final tile = _getTrickplayTile(seekPosition);
    if (tile == null) return const SizedBox.shrink();
    return Positioned.fill(
      child: Trickplay(
        fillFrame: true,
        content: (_) => FittedBox(
          fit: _zoomToFit(_zoomMode),
          child: SizedBox(
            width: tile.thumbWidth,
            height: tile.thumbHeight,
            child: _trickplayTileImage(tile),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoSurface() {
    if (PlatformDetection.isTizen) {
      return _buildTizenVideoSurface();
    }

    if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
      // An iPhone held upright: the picture is a band at the top and the
      // controls sit below it (round 11, [PortraitPlayerPicture]). The same
      // Positioned either way, so the platform view is resized, never
      // rebuilt, when the phone turns.
      final portrait = _portraitPicture();
      final view =
          AetherVideoView(key: _videoSurfaceKey, zoomMode: _zoomMode.name);
      return portrait == null
          ? Positioned.fill(child: view)
          : Positioned.fromRect(rect: portrait, child: view);
    }

    final prefersMedia3 =
        _prefs.get(UserPreferences.playbackEnginePreference) ==
        PlaybackEnginePreference.media3;
    final prewarmMedia3 = _activeBackend == null && prefersMedia3;
    if (_activeMedia3Backend != null || prewarmMedia3) {
      return Positioned.fill(
        child: Media3VideoView(key: _videoSurfaceKey, fill: Colors.black),
      );
    }

    final htmlBackend = _activeHtmlVideoBackend;
    if (htmlBackend != null) {
      return Positioned.fill(
        child: htmlBackend.buildView(fit: _zoomToFit(_zoomMode)),
      );
    }

    final mediaKitBackend = _activeMediaKitBackend ?? _backend;
    if (mediaKitBackend == null) {
      return const Positioned.fill(child: ColoredBox(color: Colors.black));
    }

    // Native HDR output: mpv draws into its own window, so nothing is painted
    // here - but the rect is measured from the same layout so the window can
    // follow it.
    if (mediaKitBackend.hdrOutput.isEngaged) {
      return Positioned.fill(
        child: HdrVideoGeometry(
          key: _videoSurfaceKey,
          // In overlay mode the video stands down under a route (pickers,
          // sheets) so Flutter can draw it; in DWM mode Flutter draws over
          // the video anyway.
          showVideo: HdrComposition.videoBehindFlutter || !_routeCovered,
          onGeometry: (rect) =>
              unawaited(mediaKitBackend.hdrOutput.window.claim(this, rect)),
          onDetached: () =>
              unawaited(mediaKitBackend.hdrOutput.window.release(this)),
        ),
      );
    }
    final hwDecodingEnabled = _prefs.get(UserPreferences.hardwareDecoding);
    const selectedVo = 'gpu';
    if (PlatformDetection.useNativeVideoSurface) {
      return Positioned.fill(
        child: NativeVideoView(
          player: mediaKitBackend.player,
          zoomMode: _nativeZoomMode(_zoomMode),
          fill: Colors.black,
          videoOutput: selectedVo,
          hardwareDecodingEnabled: hwDecodingEnabled,
          onVoReady: _onVoReady,
        ),
      );
    }

    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final controller = mediaKitBackend.videoController;
          if (controller == null) {
            return const ColoredBox(color: Colors.black);
          }
          return Video(
            key: _videoSurfaceKey,
            controller: controller,
            controls: NoVideoControls,
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            fit: _zoomToFit(_zoomMode),
            fill: Colors.black,
            pauseUponEnteringBackgroundMode:
                !PlatformDetection.isIOS && !PlatformDetection.isAndroid,
            subtitleViewConfiguration: _buildSubtitleConfig(),
          );
        },
      ),
    );
  }

  Widget _buildTizenVideoSurface() {
    final backend = _activeBackend;
    if (backend is! TizenPlayerBackend) {
      return const Positioned.fill(child: ColoredBox(color: Colors.black));
    }
    final controller = backend.controller;
    if (controller == null || !controller.value.isInitialized) {
      return const Positioned.fill(child: ColoredBox(color: Colors.black));
    }
    return Positioned.fill(
      child: ColoredBox(
        color: Colors.black,
        child: FittedBox(
          fit: _zoomToFit(_zoomMode),
          child: SizedBox(
            width: controller.value.size.width,
            height: controller.value.size.height,
            child: VideoPlayer(controller),
          ),
        ),
      ),
    );
  }

  NativeVideoZoomMode _nativeZoomMode(ZoomMode mode) => switch (mode) {
    ZoomMode.fit => NativeVideoZoomMode.fit,
    ZoomMode.autoCrop => NativeVideoZoomMode.crop,
    ZoomMode.stretch => NativeVideoZoomMode.stretch,
  };

  String _media3ZoomModeWire(ZoomMode mode) => switch (mode) {
    ZoomMode.fit => 'fit',
    ZoomMode.autoCrop => 'crop',
    ZoomMode.stretch => 'stretch',
  };

  Future<void> _syncMedia3ZoomMode() async {
    final backend = _activeMedia3Backend;
    if (backend == null) return;
    await backend.setZoomMode(_media3ZoomModeWire(_zoomMode));
  }

  bool _isBringupInProgress(PlaybackBringupPhase phase) {
    return phase.isInProgress;
  }

  String _bringupLabel() {
    switch (_bringupState.phase) {
      case PlaybackBringupPhase.preparing:
        return _streamLoadingLabel;
      case PlaybackBringupPhase.stoppingPrevious:
        return 'Stopping previous playback...';
      case PlaybackBringupPhase.resolving:
      case PlaybackBringupPhase.opening:
      case PlaybackBringupPhase.waitingForReady:
        return _streamLoadingLabel;
      case PlaybackBringupPhase.seekingResume:
        return 'Restoring position...';
      default:
        return _streamLoadingLabel;
    }
  }

  Widget _buildBringupOverlay(BuildContext context) {
    if (!_isBringupInProgress(_bringupState.phase)) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          // The theme's scrim at the veil's old 45%, through the scrim
          // recipe: solid under Reduce Transparency, deeper under Increase
          // Contrast.
          decoration: BoxDecoration(color: playerVeil(0.45)),
          child: Center(child: PlayerLoadingOverlay(label: _bringupLabel())),
        ),
      ),
    );
  }

  void _onFailureChanged() {
    if (!mounted) return;
    setState(() {});
  }

  /// The reconnect's reopen: the session is released, bounded, then the same
  /// item is asked for again where the picture last moved.
  Future<void> _reopenAfterServerLost() async {
    if (!mounted || _isStopping) throw const PlaybackReopenFailed();
    final item = _queue.currentItem;
    final mediaSourceId = _manager.currentResolution?.mediaSourceId;
    if (item == null) throw const PlaybackReopenFailed();
    final at = _failure.lastAdvancedPosition ?? _state.position;
    try {
      await _manager
          .stopAndReleaseServerResources()
          .timeout(const Duration(seconds: 3));
    } catch (_) {
      // Released or not, the reopen is still worth trying.
    }
    if (!mounted || _isStopping) throw const PlaybackReopenFailed();
    await _manager.playItems(
      [item],
      startPosition: at,
      mediaSourceId: mediaSourceId,
    );
  }

  Widget _buildBufferingIndicator() {
    return StreamBuilder<bool>(
      stream: _state.bufferingStream,
      initialData: _state.isBuffering,
      builder: (context, snap) {
        if (snap.data != true ||
            _isBringupInProgress(_bringupState.phase) ||
            // The reconnecting card has its own spinner.
            _failure.isFailing) {
          return const SizedBox.shrink();
        }
        final hasTrickplay = _trickplayInfo != null && _trickplayInfo!.isValid;
        final recentlySought =
            _lastSeekTime != null &&
            DateTime.now().difference(_lastSeekTime!) <
                const Duration(seconds: 3);
        if (hasTrickplay && (_isSeeking || recentlySought)) {
          return const SizedBox.shrink();
        }
        return const Center(
          child: PlayerLoadingOverlay(
            label: _streamLoadingLabel,
            logoSize: 160,
            labelSpacing: 40,
          ),
        );
      },
    );
  }

  Widget _buildPausedDescriptionOverlay() {
    if (!_prefs.get(UserPreferences.showDescriptionOnPause)) {
      return const SizedBox.shrink();
    }
    final description = _currentItemDescription();
    if (description == null) return const SizedBox.shrink();
    final title = _currentItemTitle();
    return StreamBuilder<bool>(
      stream: _state.playingStream,
      initialData: _state.isPlaying,
      builder: (context, snap) {
        final isPlaying = _displayPlaying;
        return Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              // A cut under Reduce Motion (read at use: tvOS does not put it
              // in MediaQuery).
              duration: systemReduceMotion(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              opacity: isPlaying ? 0.0 : 1.0,
              child: Container(
                color: playerVeil(0.58),
                child: SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 960),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.spaceXl,
                          vertical: AppSpacing.spaceLg,
                        ),
                        child: PlayerGlassPane(
                          key: PlayerGlassPane.pauseCardKey,
                          cornerRadius: 18,
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.spaceXl),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (title.isNotEmpty)
                                    Text(
                                      title,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: AppColorScheme.onSurface,
                                        fontSize: AppTypography.fontSizeXl,
                                        fontWeight: FontWeight.w700,
                                        height: 1.2,
                                      ),
                                    ),
                                  if (title.isNotEmpty)
                                    const SizedBox(height: AppSpacing.spaceMd),
                                  Text(
                                    description,
                                    style: TextStyle(
                                      color: AppColorScheme.onSurface,
                                      fontSize: AppTypography.fontSizeLg,
                                      height: 1.45,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _currentItemTitle() {
    final item = _queue.currentItem;
    if (item is AggregatedItem) {
      return _firstNonEmptyText([item.seriesName, item.name]) ?? '';
    }
    if (item is Map) {
      return _firstNonEmptyText([
            item['SeriesName'] as String?,
            item['Name'] as String?,
          ]) ??
          '';
    }
    if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      return _firstNonEmptyText([
            meta?['SeriesName'] as String?,
            meta?['Name'] as String?,
          ]) ??
          item.split('/').last;
    }
    return '';
  }

  String? _currentItemDescription() {
    final item = _queue.currentItem;
    if (item is AggregatedItem) {
      return _firstNonEmptyText([item.overview, item.tagline]);
    }
    if (item is Map) {
      return _firstNonEmptyText([
        item['Overview'] as String?,
        (item['Taglines'] as List?)?.firstOrNull as String?,
      ]);
    }
    if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      return _firstNonEmptyText([
        meta?['Overview'] as String?,
        (meta?['Taglines'] as List?)?.firstOrNull as String?,
      ]);
    }
    return null;
  }

  String? _firstNonEmptyText(List<String?> candidates) {
    for (final s in candidates) {
      if (s != null && s.isNotEmpty) return s;
    }
    return null;
  }

  /// Moves the subtitles above the control bar when it shows and back when
  /// it hides, on the iPhone and iPad (round 11, the AX5 overlap of
  /// 2026-10-05). Checked after each frame against the bar as laid out
  /// ([_bottomOverlayHeight]), so a bar that grows with the text size, a
  /// rotation or a resized window moves them again; nothing is sent while
  /// nothing changed.
  void _syncSubtitleBarClearance({required bool barShown}) {
    if (PlatformDetection.isTV || !PlatformDetection.isMobile) return;
    if (_subtitleBarSyncScheduled) return;
    _subtitleBarSyncScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _subtitleBarSyncScheduled = false;
      if (!mounted) return;
      // Only the part of the bar over the picture: none when the upright
      // phone's picture is the band at the top.
      final bar = _bottomOverlayHeight;
      final want = barShown && bar != null
          ? PortraitPlayerPicture.barOverPicture(
              picture: _portraitPicture(),
              windowHeight: MediaQuery.sizeOf(context).height,
              barHeight: bar,
              bottomInset: _portraitShift(),
            )
          : null;
      final had = _subtitleBarPushed;
      if (want == had) return;
      if (want != null && had != null && (want - had).abs() < 0.5) return;
      _subtitleBarPushed = want;
      _applySubtitleStyle();
      // The subtitles this screen draws itself read it in build.
      setState(() {});
    });
  }

  /// The upright phone's picture band, or null when the picture fills the
  /// window ([PortraitPlayerPicture]). Under the top bar as last measured,
  /// so the picture stays put while the bars come and go.
  Rect? _portraitPicture() => PortraitPlayerPicture.rect(
    window: MediaQuery.sizeOf(context),
    padding: MediaQuery.paddingOf(context),
    compactWidth: AdaptiveLayout.isCompactWidth(context),
    topBar: _topOverlayHeight ?? 0,
    bottomBar: _bottomOverlayHeight ?? 0,
  );

  /// How far the bars stand in from the window's edges so the title, the
  /// upright picture and the controls are one column in its middle (round
  /// 12, [PortraitPlayerPicture.columnShift]); 0 whenever the picture fills
  /// the window.
  double _portraitShift() => _portraitPicture() == null
      ? 0
      : PortraitPlayerPicture.columnShift(
          window: MediaQuery.sizeOf(context),
          topBar: _topOverlayHeight ?? 0,
          bottomBar: _bottomOverlayHeight ?? 0,
        );

  void _scheduleOverlayMeasurement() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final topBox =
          _topOverlayKey.currentContext?.findRenderObject() as RenderBox?;
      final bottomBox =
          _bottomOverlayKey.currentContext?.findRenderObject() as RenderBox?;
      final newTop = topBox?.hasSize == true ? topBox!.size.height : null;
      final newBottom = bottomBox?.hasSize == true
          ? bottomBox!.size.height
          : null;
      if ((newTop != null && newTop != _topOverlayHeight) ||
          (newBottom != null && newBottom != _bottomOverlayHeight)) {
        setState(() {
          if (newTop != null) _topOverlayHeight = newTop;
          if (newBottom != null) _bottomOverlayHeight = newBottom;
        });
      }
    });
  }

  Widget _buildTopOverlay(BuildContext context) {
    _scheduleOverlayMeasurement();
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.of(context).padding;
    return Positioned(
      // Round 12: the top of the upright phone's one column.
      top: _portraitShift(),
      left: 0,
      right: 0,
      child: Container(
        key: _topOverlayKey,
        padding: EdgeInsets.only(
          top: padding.top + PlayerChromeConstants.outerGutter,
          // H10: clear of the sensor housing and the corner when sideways.
          left: PlayerChromeConstants.leftGutter(padding),
          right: PlayerChromeConstants.rightGutter(padding),
          bottom: PlayerChromeConstants.innerGutter,
        ),
        decoration: BoxDecoration(
          gradient: PlayerChromeConstants.topScrimNow(),
        ),
        child: Row(
          children: [
            if (!PlatformDetection.useLeanbackUi && !PlatformDetection.isTV)
              PlayerChromeIconButton(
                key: const ValueKey('player-back'),
                onPressed: () =>
                    unawaited(_leaveOrAsk(EndOfShowTrigger.back)),
                // H7: the name VoiceOver reads where no tooltip is shown.
                label: l10n.back,
                tooltip: PlatformDetection.useDesktopUi
                    ? _tooltipMessage(l10n.back, shortcut: 'Esc')
                    : null,
                icon: const AdaptiveIcon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            const SizedBox(width: AppSpacing.spaceSm),
            Expanded(child: _buildTitleInfo()),
            if (PlatformDetection.useMobileUi &&
                _prefs.get(UserPreferences.osdLockEnabled))
              PlayerChromeIconButton(
                key: const ValueKey('player-lock'),
                label: l10n.playerLockControls,
                onPressed: () {
                  _hideTimer?.cancel();
                  setState(() {
                    _controlsVisible = false;
                    _isOsdLocked = true;
                  });
                },
                icon: const AdaptiveIcon(
                  Icons.lock_outline,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            // iPhone and iPad (round 12): Apple's own AirPlay button stays one
            // tap away, at the bar's end beside Back's row as in Apple's
            // players (H25: the system's button, never the glyph on ours);
            // the app's own device list moved into More.
            if (_phoneControls &&
                AirPlayRouteButton.offeredHere &&
                !_manager.isOfflinePlayback &&
                !osdButtonLayout.hidden(_prefs).contains(OsdButton.cast.id)) ...[
              const SizedBox(width: AppSpacing.spaceSm),
              const AirPlayRouteButton(
                key: ValueKey('player-airplay-route'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTitleInfo() {
    final item = _queue.currentItem;
    if (item == null) return const SizedBox.shrink();

    final String title;
    final String? seriesName;
    final String? episodeInfo;
    if (item is AggregatedItem) {
      title = item.name;
      seriesName = item.seriesName;
      episodeInfo = item.indexNumber != null
          ? 'S${item.parentIndexNumber ?? '?'}:E${item.indexNumber}'
          : null;
    } else if (item is Map) {
      title = (item['Name'] ?? '') as String;
      seriesName = item['SeriesName'] as String?;
      episodeInfo = item['IndexNumber'] != null
          ? 'S${item['ParentIndexNumber'] ?? '?'}:E${item['IndexNumber']}'
          : null;
    } else if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      title = (meta?['Name'] as String?) ?? item.split('/').last;
      seriesName = meta?['SeriesName'] as String?;
      final idx = meta?['IndexNumber'] as int?;
      final parentIdx = meta?['ParentIndexNumber'] as int?;
      episodeInfo = idx != null ? 'S${parentIdx ?? '?'}:E$idx' : null;
    } else {
      title = item.toString();
      seriesName = null;
      episodeInfo = null;
    }

    final titleText = [
      ?episodeInfo,
      title,
    ].where((s) => s.isNotEmpty).join(' - ');
    final logoUrl = _logoUrlForQueueItem(item);

    // The same block the live player draws: where it lives on the small
    // line, what it is on the large one.
    if (logoUrl == null) {
      return PlayerInfoBlock(contextLine: seriesName, title: titleText);
    }
    return PlayerInfoBlock(
      title: titleText,
      // A series logo names the series, so it stands in for the small line,
      // not the large one; the episode keeps the large line beneath it.
      titleOverride: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(
            logoUrl,
            headers: serverImageHeaders,
            height: 64,
            fit: BoxFit.contain,
            alignment: Alignment.centerLeft,
            errorBuilder: (_, _, _) => Text(
              seriesName ?? titleText,
              style: PlayerInfoBlock.titleStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (episodeInfo != null)
            Text(
              titleText,
              style: PlayerInfoBlock.titleStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }

  String _timeSlotLabel(
    PlaybackTimeSlot slot, {
    required Duration position,
    required Duration duration,
    required bool use24Hour,
  }) {
    return formatPlaybackTimeSlot(
      context,
      slot: slot,
      position: position,
      duration: duration,
      use24Hour: use24Hour,
      playbackSpeed: _state.playbackSpeed,
    );
  }

  Widget _buildTimeSlotRow({
    required String left,
    required String center,
    required String right,
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceLg),
      child: PlaybackTimeRow(
        left: left,
        center: center,
        right: right,
        bold: bold,
      ),
    );
  }

  String? _logoUrlForQueueItem(dynamic item) {
    final raw = _rawDataForQueueItem(item);
    if (raw == null) return null;

    String? logoItemId;
    String? logoTag;
    final type = (raw['Type'] as String?)?.trim();

    if (type == 'Episode') {
      logoItemId =
          (raw['ParentLogoItemId']?.toString()) ??
          (raw['SeriesId']?.toString());
      logoTag = raw['ParentLogoImageTag'] as String?;
    } else {
      final imageTags = raw['ImageTags'];
      if (imageTags is Map) {
        logoTag = imageTags['Logo'] as String?;
      }
      logoTag ??= raw['LogoImageTag'] as String?;
      logoItemId = _itemIdForQueueItem(item) ?? (raw['Id']?.toString());
    }

    final normalizedItemId = logoItemId?.trim();
    final normalizedTag = logoTag?.trim();
    if (normalizedItemId == null ||
        normalizedItemId.isEmpty ||
        normalizedTag == null ||
        normalizedTag.isEmpty) {
      return null;
    }

    return _clientForQueueItem(item).imageApi.getLogoImageUrl(
      normalizedItemId,
      maxWidth: 420,
      tag: normalizedTag,
    );
  }

  String? _artworkUrlForQueueItem(dynamic item) {
    final raw = _rawDataForQueueItem(item);
    final itemId = _itemIdForQueueItem(item);
    if (raw == null || itemId == null || itemId.isEmpty) {
      return null;
    }

    final imageApi = _clientForQueueItem(item).imageApi;
    final imageTags = raw['ImageTags'] as Map?;
    final primaryTag = (imageTags?['Primary'] as String?)?.trim();
    final thumbTag = (imageTags?['Thumb'] as String?)?.trim();
    final backdropTags = raw['BackdropImageTags'] as List?;
    final backdropTag = backdropTags?.isNotEmpty == true
        ? backdropTags!.first.toString().trim()
        : null;

    if (primaryTag != null && primaryTag.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(
        itemId,
        maxHeight: 420,
        tag: primaryTag,
      );
    }

    if (thumbTag != null && thumbTag.isNotEmpty) {
      return imageApi.getThumbImageUrl(itemId, maxWidth: 960, tag: thumbTag);
    }

    if (backdropTag != null && backdropTag.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        itemId,
        maxWidth: 1280,
        tag: backdropTag,
      );
    }

    final parentThumbItemId = raw['ParentThumbItemId']?.toString().trim();
    final parentThumbTag = (raw['ParentThumbImageTag'] as String?)?.trim();
    if (parentThumbItemId != null &&
        parentThumbItemId.isNotEmpty &&
        parentThumbTag != null &&
        parentThumbTag.isNotEmpty) {
      return imageApi.getThumbImageUrl(
        parentThumbItemId,
        maxWidth: 960,
        tag: parentThumbTag,
      );
    }

    return imageApi.getPrimaryImageUrl(itemId, maxHeight: 420);
  }

  Widget _buildBottomOverlay(BuildContext context) {
    if (PlatformDetection.isTV) {
      return _buildTvBottomOverlay(context);
    }
    return _buildStandardBottomOverlay(context);
  }

  Widget _buildStandardBottomOverlay(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    // H10: the bar, its times and the control row stay inside the side safe
    // area when the phone is held sideways.
    final left = PlayerChromeConstants.leftGutter(padding);
    final right = PlayerChromeConstants.rightGutter(padding);
    return Positioned(
      // Round 12: its resting rows start where the upright picture ends.
      bottom: _portraitShift(),
      left: 0,
      right: 0,
      // An emergency alert's strip stands on these bars, never over them.
      child: EmergencyAlertStripLift(child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.only(left: left, right: right),
            child: _buildTrickplaySeekPreview(),
          ),
          Container(
            key: _bottomOverlayKey,
            padding: EdgeInsets.only(
              bottom: padding.bottom + PlayerChromeConstants.outerGutter,
              left: left,
              right: right,
              top: PlayerChromeConstants.innerGutter,
            ),
            decoration: BoxDecoration(
              gradient: PlayerChromeConstants.bottomScrimNow(),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSeekbar(),
                const SizedBox(height: AppSpacing.spaceXs),
                // iPhone and iPad: the Apple TV drawer's two lines
                // (phone_controls/phone_playback_controls.dart), this
                // player's own buttons in their More (round 12). Elsewhere
                // the row of buttons as before.
                if (_phoneControls)
                  _buildPhoneControls()
                else
                  _buildSecondaryControlsRow(),
              ],
            ),
          ),
          // Same tray placement as the TV layout: the detail opens beneath
          // the rows and pushes them up as one unit.
          _buildInfoStage(),
        ],
      )),
    );
  }

  Widget _buildTvBottomOverlay(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: PlayerChromeConstants.sideGutter,
              right: PlayerChromeConstants.sideGutter,
            ),
            child: _buildTrickplaySeekPreview(),
          ),
          Container(
            key: _bottomOverlayKey,
            padding: EdgeInsets.only(
              bottom: padding.bottom + PlayerChromeConstants.outerGutter,
              left: PlayerChromeConstants.sideGutter,
              right: PlayerChromeConstants.sideGutter,
              top: PlayerChromeConstants.innerGutter,
            ),
            decoration: BoxDecoration(
              gradient: PlayerChromeConstants.bottomScrimNow(),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSeekbar(),
                const SizedBox(height: AppSpacing.spaceXs),
                _buildTvBottomControlsRow(),
              ],
            ),
          ),
          // The owner's tray ruling (2026-09-12): the Stage 1 unit slides up
          // as one piece and the detail appears below it. Growing this below
          // the rows moves them up together; nothing above the bar changes.
          _buildInfoStage(),
        ],
      ),
    );
  }

  /// On iPhone and iPad the scrub bar is 44 pt tall to the finger, however
  /// thin it is drawn ([TouchScrubHitArea]). Elsewhere, as it was.
  Widget _touchScrubHitArea(Widget slider) =>
      TouchScrubHitArea(child: slider);

  Widget _buildSeekbar() {
    // The slot layout only changes from the settings screen, so resolve it
    // here instead of on every position tick inside the stream builders.
    final aboveLeftSlot = _prefs.get(UserPreferences.playbackTimeAboveLeft);
    final aboveCenterSlot = _prefs.get(UserPreferences.playbackTimeAboveCenter);
    final aboveRightSlot = _prefs.get(UserPreferences.playbackTimeAboveRight);
    final belowLeftSlot = _prefs.get(UserPreferences.playbackTimeBelowLeft);
    final belowCenterSlot = _prefs.get(UserPreferences.playbackTimeBelowCenter);
    final belowRightSlot = _prefs.get(UserPreferences.playbackTimeBelowRight);
    final use24Hour = _prefs.get(UserPreferences.use24HourClock);
    return StreamBuilder<Duration>(
      stream: _state.positionStream,
      initialData: _state.position,
      builder: (context, posSnap) {
        return StreamBuilder<Duration>(
          stream: _state.durationStream,
          initialData: _state.duration,
          builder: (context, durSnap) {
            return StreamBuilder<Duration>(
              stream: _state.bufferStream,
              initialData: _state.buffer,
              builder: (context, bufferSnap) {
                final position = posSnap.data ?? Duration.zero;
                final duration = durSnap.data ?? Duration.zero;
                final buffer = bufferSnap.data ?? Duration.zero;
                final durationMs = math
                    .max(duration.inMilliseconds, 1)
                    .toDouble();
                final double positionMs = _isSeeking
                    ? _seekValue
                    : position.inMilliseconds
                          .clamp(0, duration.inMilliseconds)
                          .toDouble();
                final double bufferMs = buffer.inMilliseconds
                    .clamp(0, duration.inMilliseconds)
                    .toDouble();
                final seekPosition = Duration(milliseconds: positionMs.round());
                final livePosition = _isSeeking ? seekPosition : position;
                final aboveLeft = _timeSlotLabel(
                  aboveLeftSlot,
                  position: livePosition,
                  duration: duration,
                  use24Hour: use24Hour,
                );
                final aboveCenter = _timeSlotLabel(
                  aboveCenterSlot,
                  position: livePosition,
                  duration: duration,
                  use24Hour: use24Hour,
                );
                final aboveRight = _timeSlotLabel(
                  aboveRightSlot,
                  position: livePosition,
                  duration: duration,
                  use24Hour: use24Hour,
                );
                final hasAboveRow =
                    aboveLeft.isNotEmpty ||
                    aboveCenter.isNotEmpty ||
                    aboveRight.isNotEmpty;

                return LayoutBuilder(
                  builder: (context, seekbarConstraints) {
                    final trackWidth = seekbarConstraints.maxWidth;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (hasAboveRow)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: PlayerChromeConstants.progressLabelGap,
                            ),
                            child: _buildTimeSlotRow(
                              left: aboveLeft,
                              center: aboveCenter,
                              right: aboveRight,
                              bold: true,
                            ),
                          ),
                        MouseRegion(
                          opaque: false,
                          onHover: PlatformDetection.useDesktopUi
                              ? (event) => _handleSeekbarHover(
                                  event,
                                  trackWidth: trackWidth,
                                  duration: duration,
                                )
                              : null,
                          onExit: PlatformDetection.useDesktopUi
                              ? (_) => _clearSeekbarHover()
                              : null,
                          child: Focus(
                            focusNode: _tvSeekbarFocus,
                            onKeyEvent: (node, event) {
                              if (!PlatformDetection.isTV ||
                                  (event is! KeyDownEvent &&
                                      event is! KeyRepeatEvent)) {
                                return KeyEventResult.ignored;
                              }
                              switch (event.logicalKey) {
                                case LogicalKeyboardKey.arrowLeft:
                                  _seekRelativeAccumulate(
                                    -_prefs.get(UserPreferences.skipBackLength),
                                  );
                                  return KeyEventResult.handled;
                                case LogicalKeyboardKey.arrowRight:
                                  _seekRelativeAccumulate(
                                    _prefs.get(
                                      UserPreferences.skipForwardLength,
                                    ),
                                  );
                                  return KeyEventResult.handled;
                                case LogicalKeyboardKey.arrowUp:
                                  return KeyEventResult.handled;
                                case LogicalKeyboardKey.arrowDown:
                                  if (_tvBottomPrimaryFocus.context != null) {
                                    _tvBottomPrimaryFocus.requestFocus();
                                  }
                                  return KeyEventResult.handled;
                                case LogicalKeyboardKey.select:
                                case LogicalKeyboardKey.enter:
                                  _togglePlayPause();
                                  _showControls(focusSeekbar: true);
                                  return KeyEventResult.handled;
                                default:
                                  return KeyEventResult.ignored;
                              }
                            },
                            child: ExcludeFocus(
                              excluding: PlatformDetection.isTV,
                              child: SliderTheme(
                                data: SliderThemeData(
                                  trackHeight: PlayerChromeConstants
                                      .progressTrackHeight,
                                  thumbShape: const RoundSliderThumbShape(
                                    enabledThumbRadius:
                                        TrickplayPreviewLayout.seekThumbRadius,
                                  ),
                                  overlayShape: const RoundSliderOverlayShape(
                                    overlayRadius: 14,
                                  ),
                                  activeTrackColor:
                                      AppColorScheme.rangeProgress,
                                  secondaryActiveTrackColor: AppColorScheme
                                      .rangeTrack
                                      .withValues(alpha: 0.8),
                                  inactiveTrackColor: AppColorScheme.rangeTrack,
                                  thumbColor:
                                      (PlatformDetection.isTV &&
                                          _seekbarFocused)
                                      ? Colors.white
                                      : AppColorScheme.rangeThumb,
                                  overlayColor: AppColorScheme.rangeThumb
                                      .withValues(alpha: 0.2),
                                ),
                                child: _touchScrubHitArea(Slider(
                                  value: positionMs.clamp(0.0, durationMs),
                                  secondaryTrackValue: bufferMs.clamp(
                                    0.0,
                                    durationMs,
                                  ),
                                  max: durationMs,
                                  onChangeStart: (v) {
                                    _suppressSeekPrompts(
                                      duration:
                                          _seekDragPromptSuppressionDuration,
                                    );
                                    _pendingScrubSeekTarget = null;
                                    _beginScrub();
                                    setState(() {
                                      _isSeeking = true;
                                      _seekValue = v;
                                    });
                                    _hideTimer?.cancel();
                                  },
                                  onChanged: (v) {
                                    _suppressSeekPrompts(
                                      duration:
                                          _seekDragPromptSuppressionDuration,
                                      dismissVisiblePrompts: false,
                                    );
                                    setState(() => _seekValue = v);
                                  },
                                  onChangeEnd: (v) {
                                    _suppressSeekPrompts();
                                    _accumulateScrub(
                                      Duration(milliseconds: v.round()),
                                      showControls: false,
                                    );
                                    _commitPendingScrub();
                                    _scheduleHide();
                                  },
                                )),
                              ),
                            ),
                          ),
                        ),
                        _buildTimeSlotRow(
                          left: _timeSlotLabel(
                            belowLeftSlot,
                            position: livePosition,
                            duration: duration,
                            use24Hour: use24Hour,
                          ),
                          center: _timeSlotLabel(
                            belowCenterSlot,
                            position: livePosition,
                            duration: duration,
                            use24Hour: use24Hour,
                          ),
                          right: _timeSlotLabel(
                            belowRightSlot,
                            position: livePosition,
                            duration: duration,
                            use24Hour: use24Hour,
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Duration _durationForTrackX(
    double localX,
    double trackWidth,
    Duration duration,
  ) {
    const thumbRadius = TrickplayPreviewLayout.seekThumbRadius;
    final usable = math.max(trackWidth - 2 * thumbRadius, 1.0);
    final fraction = ((localX - thumbRadius) / usable).clamp(0.0, 1.0);
    return Duration(milliseconds: (fraction * duration.inMilliseconds).round());
  }

  void _handleSeekbarHover(
    PointerHoverEvent event, {
    required double trackWidth,
    required Duration duration,
  }) {
    if (_isSeeking || duration <= Duration.zero) return;
    final position = _durationForTrackX(
      event.localPosition.dx,
      trackWidth,
      duration,
    );
    if (_hoverPosition == null) _prefetchAllTrickplaySheets(position);
    if (position != _hoverPosition) setState(() => _hoverPosition = position);
  }

  void _clearSeekbarHover() {
    if (_hoverPosition != null) setState(() => _hoverPosition = null);
  }

  Widget _buildTrickplaySeekPreview() {
    return StreamBuilder<Duration>(
      stream: _state.durationStream,
      initialData: _state.duration,
      builder: (context, durSnap) {
        final duration = durSnap.data ?? Duration.zero;
        final durationMs = math.max(duration.inMilliseconds, 1).toDouble();
        final trickplayMode = _prefs.get(UserPreferences.trickPlayMode);
        final coverActive = _isSeeking && trickplayMode == TrickplayMode.full;
        final hoverActive =
            !_isSeeking &&
            PlatformDetection.useDesktopUi &&
            _hoverPosition != null &&
            trickplayMode != TrickplayMode.disabled &&
            trickplayMode != TrickplayMode.full;
        final previewPosition = _isSeeking
            ? Duration(milliseconds: _seekValue.round())
            : (hoverActive ? _hoverPosition : null);
        final previewTile = previewPosition != null && !coverActive
            ? _getTrickplayTile(previewPosition)
            : null;
        if (previewTile == null) return const SizedBox.shrink();

        return LayoutBuilder(
          builder: (context, constraints) {
            return _buildTrickplayPreviewArea(
              referenceTile: previewTile,
              isStrip: trickplayMode == TrickplayMode.strip,
              seekPosition: previewPosition!,
              totalDuration: duration,
              positionMs: previewPosition.inMilliseconds.toDouble(),
              durationMs: durationMs,
              trackWidth: constraints.maxWidth,
              showTimeLabel: !_isSeeking,
            );
          },
        );
      },
    );
  }

  Widget _buildTrickplayPreviewArea({
    required TrickplayTile referenceTile,
    required bool isStrip,
    required Duration seekPosition,
    required Duration totalDuration,
    required double positionMs,
    required double durationMs,
    required double trackWidth,
    required bool showTimeLabel,
  }) {
    final timeLabel = showTimeLabel
        ? formatPlaybackDuration(seekPosition)
        : null;
    final scalePercent = _prefs.get(
      UserPreferences.trickPlayPreviewScalePercent,
    );
    final followScrub = _prefs.get(
      UserPreferences.trickPlayFollowScrubPosition,
    );

    final resolvedBottomMargin =
        _bottomOverlayHeight ??
        TrickplayPreviewLayout.verticalTravelBottomMargin;
    final resolvedTopMargin =
        _topOverlayHeight ?? TrickplayPreviewLayout.verticalTravelTopMargin;

    const spacing = AppSpacing.spaceXs;
    final plan = TrickplayPreviewLayout.plan(
      trackWidth: trackWidth,
      scalePercent: scalePercent,
      aspect: referenceTile.thumbHeight / referenceTile.thumbWidth,
      maxHeightBudget:
          MediaQuery.sizeOf(context).height -
          resolvedBottomMargin -
          resolvedTopMargin,
      positionMs: positionMs,
      durationMs: durationMs,
      followScrub: followScrub,
      verticalPositionPercent: _prefs.get(
        UserPreferences.trickPlayVerticalPositionPercent,
      ),
      isStrip: isStrip,
      spacing: spacing,
      overflowMargin: AppSpacing.spaceLg,
      seekPosition: seekPosition,
      totalDuration: totalDuration,
      stepMs: math.max(_prefs.get(UserPreferences.skipForwardLength), 1),
    );
    final previewHeight = plan.tileHeight;
    final verticalTravel = plan.verticalTravel;
    final leftOffset = plan.leftOffset;
    final previewWidget = Trickplay(
      leftCount: plan.leftCount,
      rightCount: plan.rightCount,
      timeLabel: timeLabel,
      tileWidth: plan.tileWidth,
      tileHeight: plan.tileHeight,
      slotSpacing: spacing,
      content: (slotIndex) {
        if (slotIndex == 0) return _trickplayTileImage(referenceTile);
        final target = plan.slotsByIndex[slotIndex]?.targetPosition;
        if (target == null) return null;
        final tile = _getTrickplayTile(target);
        return tile == null ? null : _trickplayTileImage(tile);
      },
    );

    final allowOverflow = isStrip;

    final positioned = Transform.translate(
      offset: Offset(leftOffset, 0),
      child: previewWidget,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: Transform.translate(
        offset: Offset(0, -verticalTravel),
        child: SizedBox(
          width: trackWidth > 0 ? trackWidth : null,
          height: previewHeight,
          child: allowOverflow
              ? OverflowBox(
                  minWidth: 0,
                  maxWidth: double.infinity,
                  alignment: Alignment.topLeft,
                  child: positioned,
                )
              : Align(alignment: Alignment.topLeft, child: positioned),
        ),
      ),
    );
  }

  Widget _trickplayTileImage(TrickplayTile tile) {
    return TrickplayTileImage(
      sheet: CachedNetworkImageProvider(
        tile.url,
        headers: tile.headers.isEmpty ? null : tile.headers,
      ),
      sourceRect: tile.sourceRect,
      thumbWidth: tile.thumbWidth,
      thumbHeight: tile.thumbHeight,
      tileWidth: tile.tileWidth,
      tileHeight: tile.tileHeight,
    );
  }

  TrickplayTile? _getTrickplayTile(Duration position) {
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return null;
    }

    final info = _trickplayInfo;
    if (info == null || !info.isValid) return null;

    final item = _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) return null;

    final duration = _state.duration;
    final resolvePosition = duration > Duration.zero && position >= duration
        ? Duration(milliseconds: duration.inMilliseconds - 1)
        : position;
    final resolution = info.resolveTile(resolvePosition);
    final trickplayClient = _clientForQueueItem(item);
    final url = _trickplayImageUrl(
      info: info,
      imageIndex: resolution.imageIndex,
      itemId: itemId,
      client: trickplayClient,
      resolution: resolution,
    );
    if (url == null) return null;
    final token = trickplayClient.accessToken;
    final headers = <String, String>{
      ...serverImageHeaders,
      if (token != null && token.isNotEmpty)
        'Authorization': 'MediaBrowser Token="$token"',
    };

    return TrickplayTile(url: url, headers: headers, resolution: resolution);
  }

  String? _trickplayImageUrl({
    required TrickplayInfo info,
    required int imageIndex,
    required String itemId,
    required MediaServerClient client,
    TrickplayTileResolution? resolution,
  }) {
    if (!info.usesIndividualFrames) {
      return client.imageApi.getTrickplayTileImageUrl(
        itemId,
        width: info.width,
        index: imageIndex,
        mediaSourceId: _trickplayMediaSourceId,
      );
    }

    if (imageIndex < 0 || imageIndex >= info.frames.length) return null;
    final frame = info.frames[imageIndex];
    return client.trickplayApi?.getFrameImageUrl(
      itemId,
      width: info.width,
      positionTicks: resolution?.positionTicks ?? frame.positionTicks,
      imageTag: resolution?.imageTag ?? frame.imageTag,
      mediaSourceId: _trickplayMediaSourceId,
    );
  }

  Widget _buildTvTransportRow() {
    final l10n = AppLocalizations.of(context);
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final buttonExtent = isLandscape
        ? PlayerChromeConstants.controlExtentWide
        : PlayerChromeConstants.controlExtentCompact;
    final buttonIconSize = isLandscape
        ? PlayerChromeConstants.controlIconWide
        : PlayerChromeConstants.controlIconCompact;
    final hasNext = _queue.hasNext;

    return FocusTraversalGroup(
      policy: ReadingOrderTraversalPolicy(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _controlButton(
              Icons.skip_previous_rounded,
              onPressed: _manager.previous,
              size: buttonIconSize,
              extent: buttonExtent,
              focusNode: _tvTransportFirstFocus,
              tooltip: l10n.playerTooltipPrevious,
            ),
            const SizedBox(width: 4),
            _controlButton(
              seekBackIcon(_prefs.get(UserPreferences.skipBackLength)),
              onPressed: () =>
                  _seekRelative(-_prefs.get(UserPreferences.skipBackLength)),
              size: buttonIconSize,
              extent: buttonExtent,
              tooltip: _tooltipMessage(
                l10n.playerTooltipSeekBack,
                shortcut: 'Left',
              ),
            ),
            const SizedBox(width: 8),
            StreamBuilder<bool>(
              stream: _state.playingStream,
              initialData: _state.isPlaying,
              builder: (context, snap) {
                final isPlaying = _displayPlaying;
                return _controlButton(
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  onPressed: () => isPlaying
                      ? _manager.pause()
                      : _resumeWithConfiguredRewind(),
                  size: buttonIconSize,
                  extent: buttonExtent,
                  focusNode: _tvBottomPrimaryFocus,
                  tooltip: _tooltipMessage(
                    isPlaying ? l10n.pause : l10n.play,
                    shortcut: 'Space',
                  ),
                );
              },
            ),
            const SizedBox(width: 8),
            _controlButton(
              seekForwardIcon(_prefs.get(UserPreferences.skipForwardLength)),
              onPressed: () =>
                  _seekRelative(_prefs.get(UserPreferences.skipForwardLength)),
              size: buttonIconSize,
              extent: buttonExtent,
              focusNode: hasNext ? null : _tvTransportLastFocus,
              tooltip: _tooltipMessage(
                l10n.playerTooltipSeekForward,
                shortcut: 'Right',
              ),
            ),
            const SizedBox(width: 4),
            if (_queue.hasNext)
              _controlButton(
                Icons.skip_next_rounded,
                onPressed: _manager.next,
                size: buttonIconSize,
                extent: buttonExtent,
                focusNode: _tvTransportLastFocus,
                tooltip: l10n.next,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTvBottomControlsRow() {
    return Focus(
      skipTraversal: true,
      canRequestFocus: false,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _tvSeekbarFocus.requestFocus();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildTvTransportRow(),
          const SizedBox(width: AppSpacing.spaceXs),
          Expanded(child: _buildSecondaryControlsRow()),
        ],
      ),
    );
  }

  /// The ends of the secondary row carry the TV focus nodes, so they follow
  /// whatever order the buttons are in. Without a stop on the last one, right
  /// walks focus out of the row and into the overlay above it.
  List<Widget> _wireTvSecondaryEnds(List<Widget> buttons) {
    if (!PlatformDetection.isTV) return buttons;
    final first = buttons.indexWhere(
      (button) => button is PlayerControlButton,
    );
    if (first < 0) return buttons;
    final last = buttons.lastIndexWhere(
      (button) => button is PlayerControlButton,
    );

    final wired = [...buttons];
    if (first != last) {
      wired[first] = _withTvFocusNode(
        wired[first] as PlayerControlButton,
        _tvSecondaryFocus,
      );
    }
    wired[last] = _withTvFocusNode(
      wired[last] as PlayerControlButton,
      _tvSecondaryLastFocus,
      onRightBoundary: () {},
    );
    return wired;
  }

  PlayerControlButton _withTvFocusNode(
    PlayerControlButton button,
    FocusNode focusNode, {
    VoidCallback? onRightBoundary,
  }) => PlayerControlButton(
    focusNode: focusNode,
    extent: button.extent,
    tooltip: button.tooltip,
    onPressed: button.onPressed,
    traverseWithArrows: button.traverseWithArrows,
    onRightBoundary: onRightBoundary,
    child: button.child,
  );

  // ---------------------------------------------------------------------
  // iPhone and iPad: the Apple TV's playback controls
  // (phone_controls/phone_playback_controls.dart; the owner, 2026-11-01: "find a
  // way to mirror the Apple TV playback controls, there's no way to control
  // audio or subtitles on the iPhone")
  // ---------------------------------------------------------------------

  /// The touch toolbar and its sheets: iPhone and iPad only. Android and the
  /// desktops keep their row and their lists.
  bool get _phoneControls =>
      TouchPlayerGestures.applies && !PlatformDetection.isTV;

  EngineLiveTransport? get _phoneTransport {
    final backend = _activeBackend;
    return backend is EngineLiveTransport ? backend as EngineLiveTransport : null;
  }

  /// "Go to series" / "Go to film" on the toolbar, the Apple TV drawer's
  /// buttons (the owner, 2026-11-13): the page, once the server has said this
  /// profile may see it, for the item [_showPageItemId] (go_to_show_page.dart).
  ShowPageTarget? _showPage;
  String? _showPageItemId;

  /// Asks the server once per item which page the button opens, and
  /// whether this profile may see it. Called from the toolbar's build, so it
  /// only records what it asked; the answer arrives with a rebuild. A
  /// pre-roll, a file played from the device (no item id), a channel's
  /// programme and any miss leave no button.
  void _resolveShowPage() {
    final item = _queue.currentItem;
    final id = _isPrerollQueueItem(item) ? null : _itemIdForQueueItem(item);
    if (id == _showPageItemId) return;
    _showPageItemId = id;
    _showPage = null;
    if (id == null || id.isEmpty) return;
    final candidate = ShowPage.candidate(
      _rawDataForQueueItem(item),
      serverId: _serverIdForQueueItem(item),
    );
    if (candidate == null) return;
    final client = _clientForQueueItem(item);
    unawaited(
      ShowPage.confirm(
        candidate,
        fetch: (pageId) => client.itemsApi.getItem(pageId, fields: ''),
        blockedRatings: ShowPage.blockedRatingsOf(_prefs),
      ).then((target) {
        if (!mounted || _showPageItemId != id || target == null) return;
        setState(() => _showPage = target);
      }),
    );
  }

  /// The page over the paused programme: the programme pauses, the page is
  /// pushed over the player, and Back from it plays the programme again from
  /// where it paused, as on the Apple TV, unless something else has started
  /// or the programme has been stopped meanwhile.
  Future<void> _phoneGoToShowPage(ShowPageTarget target) async {
    final heldId = _itemIdForQueueItem(_queue.currentItem);
    final wasPlaying = _state.isPlaying;
    if (wasPlaying) await _manager.pause();
    if (!mounted) return;
    await context.push<Object?>(target.route);
    if (!mounted || _isStopping || !wasPlaying || _state.isPlaying) return;
    if (_itemIdForQueueItem(_queue.currentItem) != heldId) return;
    await _resumeWithConfiguredRewind();
  }

  List<Map<String, dynamic>> _phoneAllStreams() =>
      _manager.currentResolution?.mediaStreams ??
      (_manager.currentOfflineMetadata?['MediaStreams'] as List?)
          ?.cast<Map<String, dynamic>>() ??
      const <Map<String, dynamic>>[];

  /// The Subtitles sheet: the Apple TV's list ([SubtitleMenu]), the films
  /// player's "Download subtitles" when the viewer may, the delay, and the
  /// looks Settings offers.
  Future<void> _showPhoneSubtitleSheet() async {
    final l10n = AppLocalizations.of(context);
    final item = _queue.currentItem;
    final allStreams = _phoneAllStreams();
    final audioStreams =
        allStreams.where((s) => s['Type'] == 'Audio').toList();
    final rawSubtitles =
        allStreams.where((s) => s['Type'] == 'Subtitle').toList();
    final captions = _captionTracks;
    final canDownload = item is AggregatedItem && _canDownloadRemoteSubtitles(item);
    final currentIndex = await _manager.getSubtitleStreamIndexAsync();
    if (!mounted) return;
    final menu = SubtitleMenu.build(
      l10n,
      subtitleStreams: rawSubtitles,
      captions: captions,
      currentStreamIndex: currentIndex,
      captionTrackId: _captionTrackId,
      captionApplied: _captionTrackApplied,
    );
    final delay = _delayLimits(audio: false);
    _hideTimer?.cancel();
    final choice = await showPhoneTrackSheet(
      context,
      title: l10n.subtitleTrack,
      options: menu.options,
      selectedIndex: menu.selectedRow,
      actions: [
        if (canDownload)
          PhoneSheetAction(
            label: l10n.downloadSubtitlesLabel,
            icon: Icons.download_rounded,
          ),
      ],
      below: [
        if (delay != null)
          PhoneDelayControl(
            label: l10n.subtitleDelay,
            initialDelay: _subtitleDelay,
            minDelay: delay.$1,
            maxDelay: delay.$2,
            onChanged: (d) => _applyDelay(audio: false, delay: d),
            format: _formatDelay,
          ),
        PhoneSubtitleStyleSection(onChanged: () {
          _applySubtitleStyle();
          if (mounted) setState(() {});
        }),
      ],
    );
    _suppressBackNavigation();
    _scheduleHide();
    if (choice == null || !mounted) return;
    if (canDownload && choice == menu.options.length) {
      await _downloadRemoteSubtitles(item, rawSubtitles, audioStreams);
      return;
    }
    await _applyPhoneSubtitleRow(menu, choice);
  }

  /// Row [choice] of [menu] on screen, as the Apple TV film host applies a
  /// row: the other kind goes off, "Closed Captions + SDH" never puts
  /// captions back over it for this item, VoiceOver hears the change, and a
  /// stream choice is remembered (the item's and the series' track memory,
  /// per profile, through the player as before).
  Future<void> _applyPhoneSubtitleRow(SubtitleMenu menu, int choice) async {
    _phoneCaptions.viewerChose(_itemIdForQueueItem(_queue.currentItem));
    final caption = menu.captionAt(choice);
    final streamIndex = menu.streamIndexAt(choice);
    final hadCaption = _captionTrackId != null;
    _captionTrackId = null;
    _captionTrackApplied = false;
    announceUnderScreenReader(
      context,
      subtitlesTurnedAnnouncement(on: caption != null || streamIndex != null),
    );
    if (caption != null) {
      _captionTrackId = caption.id;
      _captionTrackApplied = true;
      unawaited(_activeBackend?.setEmbeddedCaptionTrack(caption.id));
      setState(() {});
      return;
    }
    if (hadCaption && streamIndex != null) {
      // Leaving a caption for a file track: the caption goes off first.
      await _activeBackend?.disableSubtitleTrack();
    }
    if (streamIndex == null) {
      await _runSinglePlayerMutation('subtitles_off', _manager.disableSubtitles);
      _syncSubtitleActive();
      return;
    }
    await _runSinglePlayerMutation(
      'subtitle_$streamIndex',
      () => _manager.changeSubtitleTrack(streamIndex),
    );
    _syncSubtitleActive();
  }

  /// The Audio sheet: the Apple TV film host's list ([ServerAudioMenu]).
  Future<void> _showPhoneAudioSheet() async {
    final l10n = AppLocalizations.of(context);
    final menu = ServerAudioMenu.build(
      l10n,
      allStreams: _phoneAllStreams(),
      currentIndex: _manager.audioStreamIndex,
    );
    final delay = _delayLimits(audio: true);
    _hideTimer?.cancel();
    final choice = await showPhoneTrackSheet(
      context,
      title: l10n.audioTrack,
      options: menu.options,
      selectedIndex: menu.selectedIndex,
      below: [
        if (delay != null)
          PhoneDelayControl(
            label: l10n.audioDelay,
            initialDelay: _audioDelay,
            minDelay: delay.$1,
            maxDelay: delay.$2,
            onChanged: (d) => _applyDelay(audio: true, delay: d),
            format: _formatDelay,
          ),
      ],
    );
    _suppressBackNavigation();
    _scheduleHide();
    final index = choice == null ? null : menu.streamIndexAt(choice);
    if (index == null || !mounted) return;
    final label = menu.options[choice!].label;
    await _runSinglePlayerMutation(
      'audio_$index',
      () => _manager.changeAudioTrack(index),
    );
    if (mounted) announceUnderScreenReader(context, label);
  }

  /// Back to the beginning, as the Apple TV film host does it: one seek to
  /// the first frame and the saved place wiped (the owner's ruling of 2026-09-18,
  /// "all three should wipe").
  void _phoneStartOver() {
    _suppressSeekPrompts();
    _seekDirect(Duration.zero);
    final item = _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) return;
    try {
      final mutations = ItemMutationRepository(_clientForQueueItem(item));
      unawaited(mutations.startOver(itemId).catchError((_) {}));
    } catch (_) {}
  }

  /// Play and Pause; during a scan, back to normal speed (the Apple TV's
  /// rule).
  Future<void> _phonePlayPause() async {
    final scanner = _phoneTransport?.scanner;
    final scan = scanner?.state.value;
    if (scan != null && (scan.isScanning || scan.isTravel)) {
      await scanner!.stopHere();
      return;
    }
    if (_displayPlaying) {
      await _manager.pause();
    } else {
      await _resumeWithConfiguredRewind();
    }
  }

  /// The controls this item offers now, by the Apple TV film host's rules.
  PhoneControlSet _phoneControlSet({
    required Duration position,
    required Duration duration,
  }) {
    final l10n = AppLocalizations.of(context);
    final item = _queue.currentItem;
    final allStreams = _phoneAllStreams();
    // Only those offered (subtitle_language_filter.dart), as the sheet lists.
    final subtitleStreams = visibleSubtitleStreams(
      allStreams.where((s) => s['Type'] == 'Subtitle').toList(),
      keepIndex: _manager.subtitleStreamIndex,
    );
    final offersSubtitles = hasSelectableSubtitles(
          subtitleStreams: subtitleStreams,
          embeddedCaptions: _captionTracks,
        ) ||
        (item is AggregatedItem && _canDownloadRemoteSubtitles(item));
    final subtitlesOn = SubtitleMenu.subtitleRowOn(
          streams: sortedSubtitleStreams(subtitleStreams),
          captions: _captionTracks,
          currentStreamIndex: _manager.subtitleStreamIndex,
          captionTrackId: _captionTrackId,
          captionApplied: _captionTrackApplied,
        ) >
        0;
    final offersAudio = AppleTvPlayerHostScreen.offersAudioChoice(allStreams) ||
        _delayLimits(audio: true) != null;
    final scanner = _phoneTransport?.scanner;
    final canScan = scanner != null && duration > Duration.zero;
    _resolveShowPage();
    final showPage = _showPage;
    final canBack = position > const Duration(seconds: 1);
    final canForward = duration > Duration.zero &&
        duration - position > const Duration(seconds: 1);
    PhoneControl tap(VoidCallback f, {bool enabled = true, String? value}) =>
        PhoneControl(
          onTap: () => _handleControlButtonPress(f),
          enabled: enabled,
          value: value,
        );
    return {
      if (canScan)
        LiveOverlayControl.rewind: tap(
          () => unawaited(scanner.press(ScanDirection.rewind)),
          enabled: canBack,
        ),
      LiveOverlayControl.back10: tap(
        () => _seekRelative(-LiveOverlayConstants.back10Amount.inMilliseconds),
        enabled: canBack,
      ),
      LiveOverlayControl.playPause: tap(() => unawaited(_phonePlayPause())),
      LiveOverlayControl.forward10: tap(
        () => _seekRelative(
          LiveOverlayConstants.forward10Amount.inMilliseconds,
        ),
        enabled: canForward,
      ),
      if (canScan)
        LiveOverlayControl.fastForward: tap(
          () => unawaited(scanner.press(ScanDirection.forward)),
          enabled: canForward,
        ),
      if (AppleTvPlayerHostScreen.offersStartOver(position: position))
        LiveOverlayControl.startOver: tap(_phoneStartOver),
      if (offersSubtitles)
        LiveOverlayControl.subtitles: tap(
          () => _showTrackSelector(audio: false),
          value: subtitlesOn ? l10n.buttonValueOn : l10n.buttonValueOff,
        ),
      if (offersAudio)
        LiveOverlayControl.audio: tap(() => _showTrackSelector(audio: true)),
      if (_queue.hasNext)
        LiveOverlayControl.upNext: tap(() => unawaited(_manager.next())),
      // The show's or the film's own page (the owner, 2026-11-13), only once the
      // server has said this profile may see it.
      if (showPage != null)
        showPage.control: tap(() => unawaited(_phoneGoToShowPage(showPage))),
      LiveOverlayControl.home: tap(
        () => unawaited(_exitPlayback(toHome: true)),
      ),
    };
  }

  /// The transport row and the toolbar (the Apple TV drawer's two lines in
  /// the person's order), with Details (the "what am I watching" panel and
  /// what is next) at the toolbar's end and this player's own buttons in
  /// More ([_phoneMoreActions]).
  Widget _buildPhoneControls() {
    final l10n = AppLocalizations.of(context);
    final order = PlaybackControlOrder.decode(
      _prefs.get(UserPreferences.playbackControlOrder),
    );
    return StreamBuilder<Duration>(
      stream: _state.positionStream,
      initialData: _state.position,
      builder: (context, posSnap) => StreamBuilder<bool>(
        stream: _state.playingStream,
        initialData: _state.isPlaying,
        builder: (context, _) => ValueListenableBuilder<CastTargetKind?>(
          valueListenable: _castService.activeKindNotifier,
          builder: (context, _, _) => PhonePlayerControls(
            key: const ValueKey('phone-player-controls'),
            controls: _phoneControlSet(
              position: posSnap.data ?? _state.position,
              duration: _state.duration,
            ),
            order: order,
            isPlaying: _displayPlaying,
            trailing: [
              PhoneChromeAction(
                id: 'details',
                label: l10n.details,
                icon: Icons.info_outline_rounded,
                value: _infoExpanded ? l10n.buttonValueOn : null,
                onTap: () => _handleControlButtonPress(
                  () => _infoExpanded
                      ? _collapseInfo(cause: 'button')
                      : _expandInfo(cause: 'button'),
                ),
              ),
              // Picture in Picture, only while the system says this picture
              // can go in the corner (round 21).
              if (PlatformDetection.isIOS)
                ...?_phonePictureInPictureActions(l10n),
            ],
            more: _phoneMoreActions(),
            onMoreOpenChanged: (open) {
              if (open) {
                _hideTimer?.cancel();
              } else {
                _suppressBackNavigation();
                _scheduleHide();
              }
            },
          ),
        ),
      ),
    );
  }

  /// The toolbar's Picture in Picture button while the system says the
  /// picture can go in the corner, else nothing (round 21).
  List<PhoneChromeAction>? _phonePictureInPictureActions(
    AppLocalizations l10n,
  ) {
    final action = phonePictureInPictureAction(
      l10n,
      possible: _pipPossible,
      inPictureInPicture: _isInPiP,
      onTap: () => unawaited(_pipService.togglePictureInPicture()),
    );
    return action == null ? null : [action];
  }

  /// This player's own buttons on iPhone and iPad, as labelled rows in the
  /// toolbar's More (round 12, the owner: "make sure the design style is the same
  /// for all controls"): everything the row of round buttons under the
  /// toolbar offered, with the same actions, in the person's own button
  /// order and with the same switches (Settings > Playback > On-screen
  /// buttons). AirPlay is not here: the system's button stays on the top
  /// bar ([_buildTopOverlay]). Subtitles, Audio and Details are on the
  /// toolbar, and volume, full screen and float on top are desktop only.
  List<PhoneChromeAction> _phoneMoreActions() {
    final l10n = AppLocalizations.of(context);
    final item = _queue.currentItem;
    final canFavorite =
        !_isPrerollQueueItem(item) &&
        ((_itemIdForQueueItem(item)?.isNotEmpty) ?? false);
    final isFavorite = canFavorite && _queueItemIsFavorite(item);
    final hasChapters =
        item is AggregatedItem && item.displayChapters.isNotEmpty;
    final hidden = osdButtonLayout.hidden(_prefs);
    bool shows(OsdButton button) => !hidden.contains(button.id);
    final quality = GetIt.instance.isRegistered<AdaptiveQualityService>()
        ? GetIt.instance<AdaptiveQualityService>().choice
        : VideoQuality.automatic;
    final activeCast = _castService.activeKind;
    PhoneChromeAction action(
      OsdButton button,
      IconData icon,
      String label,
      VoidCallback onTap, {
      String? value,
      Color? tint,
    }) => PhoneChromeAction(
      id: button.id,
      icon: icon,
      label: label,
      value: value,
      tint: tint,
      onTap: () => _handleControlButtonPress(onTap),
    );
    final byButton = <OsdButton, PhoneChromeAction>{
      if (shows(OsdButton.syncPlay) && _syncPlayManager?.state.enabled == true)
        OsdButton.syncPlay: action(
          OsdButton.syncPlay,
          Icons.groups_rounded,
          l10n.syncPlayGroupTooltip,
          () => SyncPlayPlayerButton.showSheet(context),
        ),
      if (canFavorite && shows(OsdButton.favorite))
        OsdButton.favorite: action(
          OsdButton.favorite,
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          isFavorite
              ? l10n.contextMenuRemoveFromFavorites
              : l10n.contextMenuAddToFavorites,
          () => unawaited(_toggleCurrentItemFavorite()),
          tint: isFavorite ? Theme.of(context).colorScheme.error : null,
        ),
      if (shows(OsdButton.speed))
        OsdButton.speed: action(
          OsdButton.speed,
          Icons.speed_rounded,
          l10n.playerTooltipPlaybackSpeed,
          _showSpeedSelector,
          value: TouchPlayerChrome.speedLabel(_state.playbackSpeed),
        ),
      if (hasChapters && shows(OsdButton.chapters))
        OsdButton.chapters: action(
          OsdButton.chapters,
          Icons.bookmark_outline_rounded,
          l10n.chapters,
          _showChapters,
        ),
      if (_hasCastCrew(item) && shows(OsdButton.castAndCrew))
        OsdButton.castAndCrew: action(
          OsdButton.castAndCrew,
          Icons.people_outline_rounded,
          l10n.castAndCrew,
          () => unawaited(_showCast()),
        ),
      // H25: the app's list for its other targets (another Moon TV, DLNA)
      // under a glyph that is not AirPlay's.
      if (shows(OsdButton.cast))
        OsdButton.cast: action(
          OsdButton.cast,
          Icons.tv,
          l10n.cast,
          () => unawaited(_castToDevice()),
        ),
      if (activeCast != null && shows(OsdButton.cast))
        OsdButton.castControls: action(
          OsdButton.castControls,
          // H25: not the AirPlay glyph on a control of ours.
          activeCast == CastTargetKind.airPlay
              ? Icons.settings_remote_rounded
              : Icons.router,
          l10n.playerTooltipCastControls,
          _showCastControls,
        ),
      if (shows(OsdButton.quality))
        OsdButton.quality: action(
          OsdButton.quality,
          Icons.video_settings_outlined,
          l10n.videoQualityTitle,
          _showBitrateSelector,
          value: videoQualityLabel(l10n, quality),
        ),
      if (shows(OsdButton.zoom))
        OsdButton.zoom: action(
          OsdButton.zoom,
          _zoomIcon(_zoomMode),
          l10n.playerZoomMode,
          _cycleZoomMode,
          value: _zoomModeLabel(_zoomMode),
        ),
      if (PlayerOrientationPolicy.offersLandscapeLock &&
          shows(OsdButton.orientation))
        OsdButton.orientation: action(
          OsdButton.orientation,
          _forcedLandscape
              ? Icons.screen_lock_landscape_outlined
              : Icons.screen_rotation_outlined,
          _forcedLandscape
              ? l10n.playerTooltipUnlockOrientation
              : l10n.playerTooltipLockLandscape,
          _toggleOrientationLock,
        ),
    };
    return [
      for (final button in osdButtonLayout.ordered(
        OsdButton.values,
        (button) => button.id,
        _prefs,
      ))
        ?byButton[button],
      // HOUSE SYNC (the owner 2026-11-26; lib/house_sync): "Sync screens", last.
      if (HouseSync.instance.available &&
          _prefs.get(UserPreferences.showHouseSyncButton))
        PhoneChromeAction(
          id: 'house-sync',
          icon: Icons.connected_tv_rounded,
          // The live sync (the owner 2026-11-28: "maybe the button should
          // change"): "Syncing with 1 screen" in the accent while in one.
          label: HouseSyncWords.buttonFor(HouseSync.instance.status.value),
          tint: HouseSync.instance.status.value.inSync
              ? AppColorScheme.accent
              : null,
          onTap: () => _handleControlButtonPress(
            () => unawaited(HouseSyncSheet.show(context)),
          ),
        ),
    ];
  }

  Widget _buildSecondaryControlsRow() {
    return ValueListenableBuilder<CastTargetKind?>(
      valueListenable: _castService.activeKindNotifier,
      builder: (context, _, _) {
        final l10n = AppLocalizations.of(context);
        final item = _queue.currentItem;
        final canFavorite =
            !_isPrerollQueueItem(item) &&
            ((_itemIdForQueueItem(item)?.isNotEmpty) ?? false);
        final isFavorite = canFavorite && _queueItemIsFavorite(item);
        final hasChapters =
            item is AggregatedItem && item.displayChapters.isNotEmpty;
        final hasCast = _hasCastCrew(item);
        final playbackStreams = _currentPlaybackMediaStreams();
        final hasSubtitleStreams = visibleSubtitleStreams(
          playbackStreams.where((s) => s['Type'] == 'Subtitle').toList(),
          keepIndex: _manager.subtitleStreamIndex,
        ).isNotEmpty;
        final canDownloadRemoteSubtitles =
            item is AggregatedItem && _canDownloadRemoteSubtitles(item);
        final showSubtitleButton =
            hasSubtitleStreams ||
            canDownloadRemoteSubtitles ||
            _captionTracks.isNotEmpty;
        final subtitleButtonIcon =
            !hasSubtitleStreams &&
                _captionTracks.isEmpty &&
                canDownloadRemoteSubtitles
            ? Icons.download_rounded
            : Icons.subtitles_outlined;
        final showAudioButton = true;
        final hidden = osdButtonLayout.hidden(_prefs);
        bool shows(OsdButton button) => !hidden.contains(button.id);

        final isLandscape =
            MediaQuery.of(context).orientation == Orientation.landscape;
        final secondaryIconSize = isLandscape
            ? PlayerChromeConstants.controlIconWide
            : PlayerChromeConstants.controlIconCompact;
        final secondaryExtent = isLandscape
            ? PlayerChromeConstants.controlExtentWide
            : PlayerChromeConstants.controlExtentCompact;
        final secondaryTextSize = isLandscape
            ? AppTypography.fontSizeMd
            : AppTypography.fontSizeSm;

        final Widget? speedButton;
        if (!shows(OsdButton.speed)) {
          speedButton = null;
        } else if (PlatformDetection.isTV) {
          speedButton = PlayerControlButton(
            extent: secondaryExtent,
            traverseWithArrows: true,
            tooltip: l10n.playerTooltipPlaybackSpeed,
            onPressed: () {
              _showControls();
              _showSpeedSelector();
            },
            child: Text(
              '${_state.playbackSpeed}x',
              style: TextStyle(
                color: Colors.white,
                fontSize: secondaryTextSize,
              ),
            ),
          );
        } else {
          speedButton = _buildSpeedButton(
            extent: secondaryExtent,
            textSize: secondaryTextSize,
            tooltip: l10n.playerTooltipPlaybackSpeed,
          );
        }

        final byButton = <OsdButton, Widget>{
          if (shows(OsdButton.syncPlay) &&
              _syncPlayManager?.state.enabled == true)
            OsdButton.syncPlay: SyncPlayPlayerButton(
              size: secondaryIconSize,
              extent: secondaryExtent,
            ),
          if (canFavorite && shows(OsdButton.favorite))
            OsdButton.favorite: _controlButton(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              onPressed: _toggleCurrentItemFavorite,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: isFavorite
                  ? l10n.contextMenuRemoveFromFavorites
                  : l10n.contextMenuAddToFavorites,
              iconColor: isFavorite
                  ? Theme.of(context).colorScheme.error
                  : null,
            ),
          OsdButton.speed: ?speedButton,
          if (hasChapters && shows(OsdButton.chapters))
            OsdButton.chapters: _controlButton(
              Icons.bookmark_outline_rounded,
              onPressed: _showChapters,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.chapters,
            ),
          // On iPhone and iPad Subtitles, Audio and Details are on the
          // toolbar above ([_buildPhoneControls]).
          if (showSubtitleButton &&
              shows(OsdButton.subtitles) &&
              !_phoneControls)
            OsdButton.subtitles: _controlButton(
              subtitleButtonIcon,
              onPressed: () => _showTrackSelector(audio: false),
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.subtitles,
            ),
          if (showAudioButton && shows(OsdButton.audio) && !_phoneControls)
            OsdButton.audio: _controlButton(
              Icons.audiotrack_outlined,
              onPressed: () => _showTrackSelector(audio: true),
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.audio,
            ),
          if (hasCast && shows(OsdButton.castAndCrew))
            OsdButton.castAndCrew: _controlButton(
              Icons.people_outline_rounded,
              onPressed: () {
                unawaited(_showCast());
              },
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.castAndCrew,
            ),
          // iPhone and iPad never come here (round 12): Apple's AirPlay
          // button is on their top bar and the device list in More
          // ([_phoneMoreActions]).
          if (!PlatformDetection.isTV && shows(OsdButton.cast))
            OsdButton.cast: _controlButton(
              Icons.cast,
              onPressed: _castToDevice,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.cast,
            ),
          // The controls for an active cast answer to the same switch, hiding
          // the cast button and keeping its controls would read as a bug.
          if (!PlatformDetection.isTV &&
              _castService.activeKind != null &&
              shows(OsdButton.cast))
            OsdButton.castControls: _controlButton(
              switch (_castService.activeKind!) {
                CastTargetKind.airPlay => Icons.airplay,
                _ => Icons.router,
              },
              onPressed: _showCastControls,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.playerTooltipCastControls,
            ),
          if (PlatformDetection.useDesktopUi &&
              _castService.activeKind == null &&
              shows(OsdButton.volume))
            OsdButton.volume: _buildVolumeButton(
              extent: secondaryExtent,
              iconSize: secondaryIconSize,
              tooltip: l10n.playerTooltipVolume,
            ),
          if (shows(OsdButton.quality))
            OsdButton.quality: _buildBitrateButton(
              extent: secondaryExtent,
              iconSize: secondaryIconSize,
              tooltip: l10n.playerTooltipPlaybackQuality,
            ),
          if (shows(OsdButton.zoom))
            OsdButton.zoom: _buildZoomButton(
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.playerZoomMode,
            ),
          if (PlayerOrientationPolicy.offersLandscapeLock &&
              shows(OsdButton.orientation))
            OsdButton.orientation: _controlButton(
              _forcedLandscape
                  ? Icons.screen_lock_landscape_outlined
                  : Icons.screen_rotation_outlined,
              onPressed: _toggleOrientationLock,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _forcedLandscape
                  ? l10n.playerTooltipUnlockOrientation
                  : l10n.playerTooltipLockLandscape,
            ),
          if (shows(OsdButton.info) && !_phoneControls)
            OsdButton.info: _controlButton(
              Icons.info_outline_rounded,
              // The viewer's "what am I watching" panel (spec §4.3). The
              // stream/codec sheet moved behind the diagnostics switch
              // (rule 13); see the I key.
              onPressed: () => _infoExpanded
                  ? _collapseInfo(cause: 'button')
                  : _expandInfo(cause: 'button'),
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _tooltipMessage(l10n.details, shortcut: 'Down'),
            ),
          if (PlatformDetection.useDesktopUi && shows(OsdButton.fullscreen))
            OsdButton.fullscreen: _controlButton(
              _isDesktopFullscreen
                  ? Icons.fullscreen_exit_rounded
                  : Icons.fullscreen_rounded,
              onPressed: _toggleDesktopFullscreen,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _isDesktopFullscreen
                  ? _tooltipMessage(
                      l10n.playerTooltipExitFullscreen,
                      shortcut: 'Esc',
                    )
                  : _tooltipMessage(
                      l10n.playerTooltipEnterFullscreen,
                      shortcut: 'F11',
                    ),
            ),
          if (PlatformDetection.useDesktopUi &&
              !PlatformDetection.isWeb &&
              !_isDesktopFullscreen &&
              shows(OsdButton.floatOnTop))
            OsdButton.floatOnTop: _controlButton(
              _isAlwaysOnTop ? Icons.push_pin : Icons.push_pin_outlined,
              onPressed: _toggleAlwaysOnTop,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _isAlwaysOnTop
                  ? _tooltipMessage(l10n.playerTooltipExitFloatOnTop)
                  : _tooltipMessage(l10n.playerTooltipFloatOnTop),
            ),
        };

        final secondaryButtons = _wireTvSecondaryEnds([
          for (final button in osdButtonLayout.ordered(
            OsdButton.values,
            (button) => button.id,
            _prefs,
          ))
            ?byButton[button],
        ]);

        final orderedSecondaryButtons = PlatformDetection.isTV
            ? List<Widget>.generate(
                secondaryButtons.length,
                (index) => FocusTraversalOrder(
                  order: NumericFocusOrder(index.toDouble()),
                  child: secondaryButtons[index],
                ),
              )
            : secondaryButtons;

        final estimatedWidth =
            orderedSecondaryButtons.length * (secondaryExtent + 8);

        final layoutBuilder = LayoutBuilder(
          builder: (context, constraints) {
            final canFitLandscapeRow =
                isLandscape && estimatedWidth <= constraints.maxWidth;

            if (canFitLandscapeRow) {
              return SizedBox(
                height: secondaryExtent,
                child: Row(
                  mainAxisAlignment: PlatformDetection.isTV
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.spaceEvenly,
                  children: orderedSecondaryButtons,
                ),
              );
            }

            return SizedBox(
              height: secondaryExtent,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    for (final button in orderedSecondaryButtons)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: button,
                      ),
                  ],
                ),
              ),
            );
          },
        );

        if (PlatformDetection.isTV) {
          return Focus(
            skipTraversal: true,
            canRequestFocus: false,
            onKeyEvent: (node, event) {
              if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                return KeyEventResult.ignored;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                _tvSeekbarFocus.requestFocus();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: FocusTraversalGroup(
              policy: OrderedTraversalPolicy(),
              child: layoutBuilder,
            ),
          );
        }

        return layoutBuilder;
      },
    );
  }

  Future<void> _syncDesktopFullscreenState() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final full = await FullscreenHelper.isFullscreen();
      _wasDesktopFullscreenOnEntry ??= full;
      if (!mounted) return;
      setState(() => _isDesktopFullscreen = full);
      unawaited(_syncAutoHdrSwitching());
    } catch (_) {}
  }

  Future<void> _setDesktopFullscreen(bool full) async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      await FullscreenHelper.setFullscreen(full);
      if (!mounted) return;
      setState(() => _isDesktopFullscreen = full);
      unawaited(_syncAutoHdrSwitching());
    } catch (_) {}
  }

  Future<void> _toggleDesktopFullscreen() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final full = await FullscreenHelper.isFullscreen();
      _wasDesktopFullscreenOnEntry ??= full;
      await _setDesktopFullscreen(!full);
    } catch (_) {}
  }

  Future<void> _syncAlwaysOnTopState() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final onTop = await windowManager.isAlwaysOnTop();
      _wasAlwaysOnTopOnEntry ??= onTop;
      if (!mounted) return;
      setState(() => _isAlwaysOnTop = onTop);
    } catch (_) {}
  }

  Future<void> _setAlwaysOnTop(bool value) async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      await windowManager.setAlwaysOnTop(value);
      if (!mounted) return;
      setState(() => _isAlwaysOnTop = value);
    } catch (_) {}
  }

  Future<void> _toggleAlwaysOnTop() async {
    if (!PlatformDetection.useDesktopUi) return;
    if (_wasAlwaysOnTopOnEntry == null) {
      await _syncAlwaysOnTopState();
      _wasAlwaysOnTopOnEntry ??= _isAlwaysOnTop;
    }
    await _setAlwaysOnTop(!_isAlwaysOnTop);
  }

  void _syncMedia3VolumeBoostLevel({bool resetWhenUnavailable = false}) {
    final backend = _activeMedia3Backend;
    if (backend == null) {
      if (resetWhenUnavailable && _media3VolumeBoostLevel != 0) {
        if (mounted) {
          setState(() => _media3VolumeBoostLevel = 0);
        } else {
          _media3VolumeBoostLevel = 0;
        }
      }
      return;
    }

    final next = backend.volumeBoostLevel.clamp(0, 10).toInt();
    if (next != _media3VolumeBoostLevel) {
      if (mounted) {
        setState(() => _media3VolumeBoostLevel = next);
      } else {
        _media3VolumeBoostLevel = next;
      }
    }
  }

  Future<void> _setMedia3VolumeBoostLevel(int level) async {
    final backend = _activeMedia3Backend;
    if (backend == null) {
      return;
    }

    final clampedLevel = level.clamp(0, 10).toInt();
    if (_media3VolumeBoostLevel != clampedLevel) {
      if (mounted) {
        setState(() => _media3VolumeBoostLevel = clampedLevel);
      } else {
        _media3VolumeBoostLevel = clampedLevel;
      }
    }

    await backend.setVolumeBoostLevel(clampedLevel);
  }

  // Desktop drives the player's own (mpv) volume, independent of the OS volume
  // like mpv/vlc; only mobile attenuates the system volume.
  bool get _useSystemVolume => PlatformDetection.isMobile;

  Future<void> _changeVolumeBy(double delta) async {
    final castKind = _castService.activeKind;
    if (castKind != null) {
      final current = _remoteVolume ?? 1.0;
      final next = (current + delta).clamp(0.0, 1.0);
      await _setRemoteVolume(next);
      return;
    }

    if (_useSystemVolume) {
      final media3Backend = _activeMedia3Backend;
      if (media3Backend != null) {
        _syncMedia3VolumeBoostLevel();
        final effectiveVolume =
            _systemVolume + (_media3VolumeBoostLevel / 10.0);
        final nextEffective = (effectiveVolume + delta)
            .clamp(0.0, 2.0)
            .toDouble();
        final nextSystemVolume = nextEffective.clamp(0.0, 1.0).toDouble();
        final nextBoostLevel = nextEffective <= 1.0
            ? 0
            : ((nextEffective - 1.0) * 10.0).round().clamp(0, 10).toInt();
        await _setMedia3VolumeBoostLevel(nextBoostLevel);
        unawaited(
          _setMobileSystemVolume(nextSystemVolume, syncFromSystem: true),
        );
      } else {
        final next = (_systemVolume + delta).clamp(0.0, 1.0);
        unawaited(_setMobileSystemVolume(next, syncFromSystem: true));
      }
      _showVolumeIndicator();
      return;
    }

    final backend = _manager.backend;
    if (backend == null) return;

    final next = (_playerVolume + (delta * 100.0)).clamp(0.0, 100.0);
    _playerVolume = next;
    await backend.setVolume(next);
    _persistPlayerVolume();
    _showVolumeIndicator();
  }

  void _handleScrollSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final dy = event.scrollDelta.dy;
    if (dy == 0) return;
    final action = _prefs.get(UserPreferences.desktopScrollWheelAction);
    if (action == DesktopScrollWheelAction.off) return;
    // A mouse wheel notch arrives as one event of forty to sixty logical
    // pixels depending on the platform, but a trackpad spreads the same
    // motion over a stream of tiny ones, and stepping on every event slams
    // the volume to an end stop on a single swipe. Deltas pool until they
    // add up to a notch, and each notch is one step.
    if (dy.sign != _scrollWheelAccumulated.sign) {
      _scrollWheelAccumulated = 0.0;
    }
    _scrollWheelAccumulated += dy;
    // Scroll sensitivity scales mouse deltas but leaves a trackpad alone, so
    // the notch follows the same rule. Without it a turned down setting would
    // take several turns to move one step, and a turned up one would make a
    // trackpad swipe a long way for the same.
    final notch = event.kind == PointerDeviceKind.mouse
        ? _scrollWheelNotch * ScrollSensitivityBinding.current
        : _scrollWheelNotch;
    if (_scrollWheelAccumulated.abs() < notch) return;
    // scrollDelta.dy is negative when scrolling up / away from the user.
    final scrollingUp = _scrollWheelAccumulated < 0;
    _scrollWheelAccumulated = 0.0;
    switch (action) {
      case DesktopScrollWheelAction.off:
        return;
      case DesktopScrollWheelAction.volume:
        unawaited(_changeVolumeBy(scrollingUp ? 0.05 : -0.05));
        _showControls();
      case DesktopScrollWheelAction.seek:
        final step = scrollingUp
            ? _prefs.get(UserPreferences.skipForwardLength)
            : _prefs.get(UserPreferences.skipBackLength);
        _seekRelative(scrollingUp ? step : -step);
    }
  }

  void _initBrightness() {
    final brightness = ScreenBrightnessPlatform.instance;

    Future.microtask(() async {
      try {
        if (PlatformDetection.isIOS) {
          await brightness.setAutoReset(true);
          final current = await brightness.system;
          if (mounted) {
            setState(() => _brightnessValue = current);
          }
          // Closed during the waits above: dispose has already run, and a
          // listener started now would never be cancelled.
          if (!mounted) return;
          _brightnessListenerSub = brightness.onSystemScreenBrightnessChanged
              .listen((value) {
                if (mounted && (value - _brightnessValue).abs() > 0.01) {
                  setState(() => _brightnessValue = value);
                }
              });
        } else {
          await brightness.setAutoReset(false);
          final current = await brightness.application;
          if (mounted) {
            setState(() => _brightnessValue = current);
          }
          // Closed during the waits above: dispose has already run, and a
          // listener started now would never be cancelled.
          if (!mounted) return;
          _brightnessListenerSub = brightness
              .onApplicationScreenBrightnessChanged
              .listen((value) {
                if (mounted && (value - _brightnessValue).abs() > 0.01) {
                  setState(() => _brightnessValue = value);
                }
              });
        }
      } catch (_) {}
    });
  }

  void _syncBrightnessFromSystem() {
    Future.microtask(() async {
      try {
        final current = PlatformDetection.isIOS
            ? await ScreenBrightnessPlatform.instance.system
            : await ScreenBrightnessPlatform.instance.application;
        if (mounted && (current - _brightnessValue).abs() > 0.01) {
          setState(() => _brightnessValue = current);
        }
      } catch (_) {}
    });
  }

  void _initSystemVolume() {
    final vc = VolumeController.instance;
    vc.showSystemUI = false;

    _playerVolume = 100.0;
    unawaited(_manager.backend?.setVolume(100.0));

    _volumeListenerSub = vc.addListener((value) {
      if (mounted && (value - _systemVolume).abs() > 0.01) {
        setState(() => _systemVolume = value);
      }

      if (value < 0.99 &&
          _media3VolumeBoostLevel > 0 &&
          _activeMedia3Backend != null) {
        unawaited(_setMedia3VolumeBoostLevel(0));
      }
    }, fetchInitialVolume: true);
  }

  void _initDesktopVolume() {
    _playerVolume = _prefs
        .get(UserPreferences.playerVolume)
        .clamp(0.0, 100.0)
        .toDouble();
    unawaited(_manager.backend?.setVolume(_playerVolume));
  }

  void _persistPlayerVolume() {
    if (!PlatformDetection.isDesktop) return;
    _persistVolumeTimer?.cancel();
    _persistVolumeTimer = Timer(const Duration(milliseconds: 400), () {
      unawaited(_prefs.set(UserPreferences.playerVolume, _playerVolume));
    });
  }

  Future<void> _setMobileSystemVolume(
    double value, {
    bool syncFromSystem = false,
  }) async {
    final clamped = value.clamp(0.0, 1.0);

    if (mounted && (clamped - _systemVolume).abs() > 0.01) {
      setState(() => _systemVolume = clamped);
    }

    _pendingMobileSystemVolume = clamped;
    if (_isApplyingMobileSystemVolume) {
      return;
    }

    _isApplyingMobileSystemVolume = true;

    try {
      while (_pendingMobileSystemVolume != null) {
        final next = _pendingMobileSystemVolume!;
        _pendingMobileSystemVolume = null;
        await VolumeController.instance.setVolume(next);
      }

      if (syncFromSystem) {
        final actual = await VolumeController.instance.getVolume();
        if (mounted && (actual - _systemVolume).abs() > 0.01) {
          setState(() => _systemVolume = actual);
        }
      }
    } catch (_) {
    } finally {
      _isApplyingMobileSystemVolume = false;
    }
  }

  void _showVolumeIndicator() {
    setState(() => _showVolumeOverlay = true);
    _volumeOverlayTimer?.cancel();
    _volumeOverlayTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _showVolumeOverlay = false);
    });
  }

  void _showBrightnessIndicator() {
    setState(() => _showBrightnessOverlay = true);
    _brightnessOverlayTimer?.cancel();
    _brightnessOverlayTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _showBrightnessOverlay = false);
    });
  }

  Future<void> _setBrightness(double value) async {
    try {
      final clamped = value.clamp(0.0, 1.0);
      if (PlatformDetection.isIOS) {
        await ScreenBrightnessPlatform.instance.setSystemScreenBrightness(
          clamped,
        );
      } else {
        await ScreenBrightnessPlatform.instance.setApplicationScreenBrightness(
          clamped,
        );
      }
    } catch (_) {}
  }

  void _onDoubleTapDown(TapDownDetails details) {
    _doubleTapDownPosition = details.localPosition;
  }

  void _handleControlButtonPress(VoidCallback onPressed) {
    onPressed();
    _showControls();
  }

  void _handleDoubleTapGesture() {
    if (_isCurrentPreroll) {
      return;
    }
    if (PlatformDetection.useDesktopUi) {
      return;
    }
    if (PlatformDetection.useMobileUi && !_isOsdLocked) {
      _onDoubleTap();
    }
  }

  void _onDoubleTap() {
    final pos = _doubleTapDownPosition;
    if (pos == null) return;
    _doubleTapDownPosition = null;
    final screenWidth = MediaQuery.sizeOf(context).width;
    if (TouchPlayerGestures.applies) {
      // iPhone and iPad: the left and right thirds skip, the middle third
      // does nothing (section 2.2).
      switch (TouchPlayerGestures.doubleTapZone(pos.dx, screenWidth)) {
        case DoubleTapZone.back:
          _doubleTapSkip(forward: false);
        case DoubleTapZone.forward:
          _doubleTapSkip(forward: true);
        case DoubleTapZone.middle:
          break;
      }
      return;
    }
    _doubleTapSkip(forward: pos.dx >= screenWidth / 2);
  }

  // iPhone and iPad touch gestures on the picture: one finger dragged down
  // closes the player, two fingers pinch to fill or fit (TouchPlayerGestures).
  Offset _touchScaleStart = Offset.zero;
  Offset _touchScaleTravel = Offset.zero;
  int _touchScalePointers = 0;
  double _touchScale = 1.0;

  void _onTouchScaleStart(ScaleStartDetails details) {
    _touchScaleStart = details.focalPoint;
    _touchScaleTravel = Offset.zero;
    _touchScalePointers = details.pointerCount;
    _touchScale = 1.0;
  }

  void _onTouchScaleUpdate(ScaleUpdateDetails details) {
    if (details.pointerCount > _touchScalePointers) {
      _touchScalePointers = details.pointerCount;
    }
    _touchScaleTravel = details.focalPoint - _touchScaleStart;
    _touchScale = details.scale;
  }

  void _onTouchScaleEnd(ScaleEndDetails details) {
    if (_isCurrentPreroll) return;
    if (_touchScalePointers >= 2) {
      final next = TouchPlayerGestures.zoomForPinch(_touchScale, _zoomMode);
      if (next == null) return;
      setState(() => _zoomMode = next);
      _prefs.set(UserPreferences.playerZoomMode, next);
      _showZoomModeToast(next);
      unawaited(_syncMedia3ZoomMode());
      unawaited(_pushMedia3UiMetadata());
      return;
    }
    if (TouchPlayerGestures.closesPlayer(
      travel: _touchScaleTravel,
      velocityDy: details.velocity.pixelsPerSecond.dy,
    )) {
      unawaited(_leaveOrAsk(EndOfShowTrigger.back));
    }
  }

  void _doubleTapSkip({required bool forward}) {
    final ms = _prefs.get(
      forward
          ? UserPreferences.skipForwardLength
          : UserPreferences.skipBackLength,
    );
    _seekRelative(forward ? ms : -ms, showControls: false);
    if (forward) {
      _skipForwardAccum += ms;
      setState(() => _showSkipForward = true);
      _skipForwardTimer?.cancel();
      _skipForwardTimer = Timer(const Duration(milliseconds: 600), () {
        if (mounted) {
          setState(() {
            _showSkipForward = false;
            _skipForwardAccum = 0;
          });
        }
      });
    } else {
      _skipBackwardAccum += ms;
      setState(() => _showSkipBackward = true);
      _skipBackwardTimer?.cancel();
      _skipBackwardTimer = Timer(const Duration(milliseconds: 600), () {
        if (mounted) {
          setState(() {
            _showSkipBackward = false;
            _skipBackwardAccum = 0;
          });
        }
      });
    }
  }

  void _onVerticalDragStart(DragStartDetails details) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    _verticalDragStartY = details.localPosition.dy;
    // Ignore drags that begin in the top edge strip so a swipe there pulls
    // down the system notification shade instead of changing brightness or
    // volume. Falls back to a fixed strip when the status bar is hidden.
    final topInset = MediaQuery.paddingOf(context).top;
    final topDeadZone = topInset > 48.0 ? topInset : 48.0;
    _verticalDragIgnored = _verticalDragStartY < topDeadZone;
    if (_verticalDragIgnored) return;
    _verticalDragIsVolume = details.localPosition.dx > screenWidth / 2;
    if (_verticalDragIsVolume) {
      final baseVolume = PlatformDetection.isMobile
          ? _systemVolume
          : _playerVolume / 100.0;
      final includeBoost =
          PlatformDetection.isMobile && _activeMedia3Backend != null;
      _verticalDragStartValue = includeBoost
          ? baseVolume + (_media3VolumeBoostLevel / 10.0)
          : baseVolume;
      return;
    }
    _verticalDragStartValue = _brightnessValue;
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    if (_verticalDragIgnored) return;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final deltaY = _verticalDragStartY - details.localPosition.dy;
    final deltaValue = deltaY / (screenHeight * 0.7);

    if (_verticalDragIsVolume) {
      if (PlatformDetection.isMobile) {
        final media3Backend = _activeMedia3Backend;
        if (media3Backend != null) {
          final rawEffective = (_verticalDragStartValue + deltaValue)
              .clamp(0.0, 2.0)
              .toDouble();
          final newSystemVolume = rawEffective.clamp(0.0, 1.0).toDouble();
          final newBoostLevel = rawEffective <= 1.0
              ? 0
              : ((rawEffective - 1.0) * 10.0).round().clamp(0, 10).toInt();
          unawaited(_setMedia3VolumeBoostLevel(newBoostLevel));
          unawaited(_setMobileSystemVolume(newSystemVolume));
        } else {
          final newVolume = (_verticalDragStartValue + deltaValue)
              .clamp(0.0, 1.0)
              .toDouble();
          unawaited(_setMobileSystemVolume(newVolume));
        }
      } else {
        final newVolume = (_verticalDragStartValue + deltaValue)
            .clamp(0.0, 1.0)
            .toDouble();
        _playerVolume = newVolume * 100.0;
        _manager.backend?.setVolume(_playerVolume);
        _persistPlayerVolume();
      }
      _showVolumeIndicator();
    } else {
      final newBrightness = (_verticalDragStartValue + deltaValue).clamp(
        0.0,
        1.0,
      );
      _brightnessValue = newBrightness;
      _setBrightness(newBrightness);
      _showBrightnessIndicator();
    }
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_verticalDragIgnored) return;
    if (_verticalDragIsVolume && PlatformDetection.isMobile) {
      unawaited(_setMobileSystemVolume(_systemVolume, syncFromSystem: true));
    }
  }

  void _onVerticalDragCancel() {
    if (_verticalDragIgnored) return;
    if (_verticalDragIsVolume && PlatformDetection.isMobile) {
      unawaited(_setMobileSystemVolume(_systemVolume, syncFromSystem: true));
    }
  }

  Widget _buildVolumeOverlay() {
    final displayVolume = _useSystemVolume
        ? _systemVolume
        : _playerVolume / 100.0;
    final usingMedia3Boost =
        PlatformDetection.isMobile && _activeMedia3Backend != null;
    final overlayProgress = usingMedia3Boost
        ? ((displayVolume * 100.0) + (_media3VolumeBoostLevel * 10.0)).clamp(
                0.0,
                200.0,
              ) /
              200.0
        : displayVolume.clamp(0.0, 1.0);
    final overlayLabel = usingMedia3Boost && _media3VolumeBoostLevel > 0
        ? 'Volume +$_media3VolumeBoostLevel'
        : '${(displayVolume * 100).round()}%';
    return Positioned.fill(
      child: AnimatedOpacity(
        opacity: _showVolumeOverlay ? 1.0 : 0.0,
        duration: _transientFade(context),
        child: IgnorePointer(
          child: Align(
            alignment: const Alignment(0.85, 0.0),
            child: _buildGestureIndicator(
              icon: displayVolume <= 0
                  ? Icons.volume_off_rounded
                  : displayVolume < 0.5
                  ? Icons.volume_down_rounded
                  : Icons.volume_up_rounded,
              value: overlayProgress,
              label: overlayLabel,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrightnessOverlay() {
    return Positioned.fill(
      child: AnimatedOpacity(
        opacity: _showBrightnessOverlay ? 1.0 : 0.0,
        duration: _transientFade(context),
        child: IgnorePointer(
          child: Align(
            alignment: const Alignment(-0.85, 0.0),
            child: _buildGestureIndicator(
              icon: _brightnessValue <= 0.25
                  ? Icons.brightness_low_rounded
                  : _brightnessValue >= 0.75
                  ? Icons.brightness_high_rounded
                  : Icons.brightness_medium_rounded,
              value: _brightnessValue,
              label: '${(_brightnessValue * 100).round()}%',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGestureIndicator({
    required IconData icon,
    required double value,
    required String label,
  }) {
    const barHeight = 120.0;
    final fillHeight = barHeight * value.clamp(0.0, 1.0);
    return PlayerGlassPane(
      cornerRadius: 14,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AdaptiveIcon(icon, color: AppColorScheme.onSurface, size: 24),
            const SizedBox(height: 10),
            SizedBox(
              height: barHeight,
              width: 4,
              child: ClipRRect(
                borderRadius: AppRadius.circular(2),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ColoredBox(color: AppColorScheme.rangeTrack),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: fillHeight,
                      child: ColoredBox(color: AppColorScheme.rangeProgress),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 88,
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColorScheme.onSurface,
                  fontSize: _typeAtFloor(13),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoubleTapSkipOverlay() {
    if (!_showSkipForward && !_showSkipBackward) return const SizedBox.shrink();
    final isForward = _showSkipForward;
    final accum = isForward ? _skipForwardAccum : _skipBackwardAccum;
    final seconds = accum ~/ 1000;
    if (seconds <= 0) return const SizedBox.shrink();
    return Positioned.fill(
      child: IgnorePointer(
        child: Align(
          alignment: isForward
              ? const Alignment(0.6, 0.0)
              : const Alignment(-0.6, 0.0),
          child: PlayerGlassPane(
            cornerRadius: 40,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AdaptiveIcon(
                    isForward
                        ? Icons.fast_forward_rounded
                        : Icons.fast_rewind_rounded,
                    color: AppColorScheme.onSurface,
                    size: 32,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppLocalizations.of(context).secondsCount(seconds),
                    style: TextStyle(
                      color: AppColorScheme.onSurface,
                      fontSize: _typeAtFloor(13),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLockedOverlay() {
    return Positioned.fill(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _showControls,
        child: SafeArea(
          child: Center(
            child: IgnorePointer(
              ignoring: !_controlsVisible,
              child: GestureDetector(
                onLongPress: () {
                  setState(() {
                    _isOsdLocked = false;
                    _controlsVisible = true;
                  });
                  _scheduleHide();
                },
                child: PlayerGlassPane(
                  cornerRadius: 20,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceLg,
                      vertical: AppSpacing.spaceMd,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AdaptiveIcon(
                          Icons.lock,
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            AppLocalizations.of(context).longPressToUnlock,
                            style: TextStyle(
                              color: AppColorScheme.onSurface.withValues(
                                alpha: 0.7,
                              ),
                              fontSize: _typeAtFloor(13),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterTransportControls() {
    // Hide the center controls while scrubbing with a trickplay preview so the
    // preview is not covered by the play and pause buttons.
    final hasTrickplay = _trickplayInfo != null && _trickplayInfo!.isValid;
    if (_isSeeking && hasTrickplay) {
      return const SizedBox.shrink();
    }
    return StreamBuilder<bool>(
      stream: _state.playingStream,
      initialData: _state.isPlaying,
      builder: (context, snap) {
        final l10n = AppLocalizations.of(context);
        final isPlaying = _displayPlaying;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _controlButton(
                      Icons.skip_previous_rounded,
                      onPressed: _manager.previous,
                      size: 40,
                      extent: 72,
                      tooltip: l10n.playerTooltipPrevious,
                    ),
                    _controlButton(
                      seekBackIcon(_prefs.get(UserPreferences.skipBackLength)),
                      onPressed: () => _seekRelative(
                        -_prefs.get(UserPreferences.skipBackLength),
                      ),
                      size: 46,
                      extent: 78,
                      tooltip: _tooltipMessage(
                        l10n.playerTooltipSeekBack,
                        shortcut: 'Left',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _controlButton(
              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              onPressed: () =>
                  isPlaying ? _manager.pause() : _resumeWithConfiguredRewind(),
              size: 64,
              extent: 92,
              tooltip: _tooltipMessage(
                isPlaying ? l10n.pause : l10n.play,
                shortcut: 'Space',
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _controlButton(
                      seekForwardIcon(
                        _prefs.get(UserPreferences.skipForwardLength),
                      ),
                      onPressed: () => _seekRelative(
                        _prefs.get(UserPreferences.skipForwardLength),
                      ),
                      size: 46,
                      extent: 78,
                      tooltip: _tooltipMessage(
                        l10n.playerTooltipSeekForward,
                        shortcut: 'Right',
                      ),
                    ),
                    if (_queue.hasNext)
                      _controlButton(
                        Icons.skip_next_rounded,
                        onPressed: _manager.next,
                        size: 40,
                        extent: 72,
                        tooltip: l10n.next,
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _controlButton(
    IconData icon, {
    required VoidCallback onPressed,
    double size = 24,
    double extent = 48,
    String? tooltip,
    FocusNode? focusNode,
    Color? iconColor,
    VoidCallback? onRightBoundary,
  }) {
    // The same widget the live player's control row is built from, so the
    // two players cannot look like two apps. Left/Right walk the enclosing
    // focus scope here -- this screen relies on traversal, not on an
    // explicit order list the way the live player does.
    return PlayerControlButton(
      focusNode: focusNode,
      extent: extent,
      tooltip: tooltip,
      traverseWithArrows: PlatformDetection.isTV,
      onPressed: () => _handleControlButtonPress(onPressed),
      onRightBoundary: onRightBoundary,
      child: AdaptiveIcon(
        icon,
        color: iconColor ?? AppColorScheme.onSurface,
        size: size,
      ),
    );
  }

  double get _osdVolume =>
      _useSystemVolume ? _systemVolume : _playerVolume / 100.0;

  void _setOsdVolume(double fraction) {
    final clamped = fraction.clamp(0.0, 1.0).toDouble();
    if (_useSystemVolume) {
      unawaited(_setMobileSystemVolume(clamped, syncFromSystem: true));
    } else {
      setState(() => _playerVolume = clamped * 100.0);
      _manager.backend?.setVolume(_playerVolume);
      _persistPlayerVolume();
    }
    _showControls();
  }

  void _toggleMute() {
    if (_osdVolume > 0) {
      _volumeBeforeMute = _osdVolume;
      _setOsdVolume(0);
    } else {
      _setOsdVolume(_volumeBeforeMute > 0 ? _volumeBeforeMute : 1.0);
    }
  }

  Widget _buildVolumeButton({
    double extent = 48,
    double iconSize = 24,
    String? tooltip,
  }) {
    return MenuAnchor(
      style: MenuStyle(
        // The theme's surface, solid under Reduce Transparency, instead of a
        // fixed 85% black. A menu is its own route layer, so it takes the
        // theme's ground rather than a pane over the picture.
        backgroundColor: WidgetStatePropertyAll(
          AppColorScheme.surface.withValues(
            alpha: GlassSettings.reduceTransparency ? 1 : 0.85,
          ),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: AppRadius.circular(12)),
        ),
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      ),
      menuChildren: [_buildVolumeSliderMenu()],
      builder: (context, controller, child) {
        return PlayerControlButton(
          extent: extent,
          tooltip: tooltip,
          onPressed: () {
            _showControls();
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          child: AdaptiveIcon(
            volumeIconFor(_osdVolume),
            color: AppColorScheme.onSurface,
            size: iconSize,
          ),
        );
      },
    );
  }

  Widget _buildVolumeSliderMenu() {
    return StatefulBuilder(
      builder: (context, setMenuState) {
        void apply(double v) {
          setMenuState(() {});
          _setOsdVolume(v);
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: SizedBox(
            width: 220,
            child: Row(
              children: [
                IconButton(
                  tooltip: _osdVolume <= 0
                      ? AppLocalizations.of(context).unmute
                      : AppLocalizations.of(context).mute,
                  onPressed: () {
                    setMenuState(() {});
                    _toggleMute();
                  },
                  icon: AdaptiveIcon(
                    volumeIconFor(_osdVolume),
                    color: AppColorScheme.onSurface,
                    size: 20,
                  ),
                ),
                Expanded(
                  child: SliderTheme(
                    data: _rangeSliderTheme(context),
                    child: Slider(
                      value: _osdVolume.clamp(0.0, 1.0),
                      min: 0,
                      max: 1,
                      onChanged: apply,
                    ),
                  ),
                ),
                SizedBox(
                  width: 38,
                  child: Text(
                    '${(_osdVolume * 100).round()}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColorScheme.onSurface,
                      fontSize: _typeAtFloor(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSpeedButton({
    double extent = 48,
    double textSize = AppTypography.fontSizeSm,
    String? tooltip,
  }) {
    return PlayerControlButton(
      extent: extent,
      tooltip: tooltip,
      onPressed: () {
        _showControls();
        _showSpeedSelector();
      },
      // H4: whole at every text size ("1." at AX5 before).
      child: PlayerSpeedLabel(
        label: TouchPlayerChrome.speedLabel(_state.playbackSpeed),
        fontSize: textSize,
      ),
    );
  }

  static const _speedSteps = <double>[0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0];

  /// Nudges the playback speed one step along the same ladder the speed
  /// picker offers, from whichever step sits nearest the current speed.
  void _stepPlaybackSpeed(int direction) {
    final current = _state.playbackSpeed;
    var nearest = 0;
    for (var i = 1; i < _speedSteps.length; i++) {
      if ((current - _speedSteps[i]).abs() <
          (current - _speedSteps[nearest]).abs()) {
        nearest = i;
      }
    }
    final target = (nearest + direction).clamp(0, _speedSteps.length - 1);
    final speed = _speedSteps[target];
    if ((current - speed).abs() < 0.001) return;
    unawaited(() async {
      final changed = await _runSinglePlayerMutation(
        'speed_$speed',
        () async => _manager.setPlaybackSpeed(speed),
      );
      if (changed && mounted) {
        setState(() {});
      }
    }());
    _showControls();
  }

  /// One key that puts the subtitles out and back. Turning them off remembers
  /// the track, turning them on brings that track back, and with nothing to
  /// bring back the selector opens so there is always a visible response.
  Future<void> _toggleSubtitlesQuick() async {
    final activeIndex = _manager.subtitleStreamIndex ?? -1;
    if (activeIndex >= 0) {
      _subtitleIndexBeforeQuickOff = activeIndex;
      await _runSinglePlayerMutation(
        'subtitles_off',
        _manager.disableSubtitles,
      );
    } else {
      final remembered = _subtitleIndexBeforeQuickOff;
      if (remembered == null || remembered < 0) {
        _showTrackSelector(audio: false);
        return;
      }
      await _runSinglePlayerMutation(
        'subtitles_on_$remembered',
        () => _manager.changeSubtitleTrack(remembered),
      );
    }
    _syncSubtitleActive();
    _showControls();
  }

  /// A list of choices (speed, picture quality): on iPhone and iPad the
  /// player's own sheet, as Subtitles and Audio open (round 12: one look for
  /// every list the player raises); elsewhere the dialog as before.
  Future<int?> _chooseFrom({
    required String title,
    required List<TrackOption> options,
    int? selectedIndex,
  }) async {
    if (!_phoneControls) {
      return TrackSelectorDialog.show(
        context,
        title: title,
        options: options,
        selectedIndex: selectedIndex,
      );
    }
    _hideTimer?.cancel();
    final result = await showPhoneTrackSheet(
      context,
      title: title,
      options: options,
      selectedIndex: selectedIndex,
    );
    if (mounted) _scheduleHide();
    return result;
  }

  void _showSpeedSelector() {
    final l10n = AppLocalizations.of(context);
    final options = _speedSteps
        .map((s) => TrackOption(label: '${s}x'))
        .toList();
    final currentIdx = _speedSteps.indexWhere(
      (s) => (_state.playbackSpeed - s).abs() < 0.001,
    );
    unawaited(() async {
      final result = await _chooseFrom(
        title: l10n.playerTooltipPlaybackSpeed,
        options: options,
        selectedIndex: currentIdx >= 0 ? currentIdx : null,
      );
      _suppressBackNavigation();
      if (result == null || !mounted) return;
      final speed = _speedSteps[result];
      final changed = await _runSinglePlayerMutation(
        'speed_$speed',
        () async => _manager.setPlaybackSpeed(speed),
        suppressBackFor: const Duration(seconds: 3),
      );
      if (changed && mounted) {
        setState(() {});
      }
    }());
    _showControls();
  }

  /// Picture quality (the owner 2026-10-31): the same plain choices as Settings,
  /// remembered for this device; Automatic fits the connection.
  void _showBitrateSelector() {
    final l10n = AppLocalizations.of(context);
    final options = VideoQuality.values;
    final quality = GetIt.instance.isRegistered<AdaptiveQualityService>()
        ? GetIt.instance<AdaptiveQualityService>()
        : null;
    final current = quality?.choice ?? VideoQuality.automatic;

    final trackOptions = options
        .map((q) => TrackOption(label: videoQualityLabel(l10n, q)))
        .toList();
    final currentIdx = options.indexOf(current);

    unawaited(() async {
      final result = await _chooseFrom(
        title: l10n.videoQualityTitle,
        options: trackOptions,
        selectedIndex: currentIdx >= 0 ? currentIdx : null,
      );
      _suppressBackNavigation();
      if (result == null || !mounted) return;
      if (quality != null) {
        final applied = await quality.choose(options[result]);
        if (!applied && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context).videoQualityRecordingOwnQuality,
              ),
            ),
          );
        }
      }
      unawaited(_pushMedia3UiMetadata());
    }());
    _showControls();
  }

  Widget _buildBitrateButton({
    double extent = 48,
    double iconSize = 24,
    String? tooltip,
    FocusNode? focusNode,
    VoidCallback? onRightBoundary,
  }) {
    final current = GetIt.instance.isRegistered<AdaptiveQualityService>()
        ? GetIt.instance<AdaptiveQualityService>().choice
        : VideoQuality.automatic;
    return _controlButton(
      Icons.video_settings_outlined,
      onPressed: _showBitrateSelector,
      size: iconSize,
      extent: extent,
      tooltip: tooltip,
      focusNode: focusNode,
      onRightBoundary: onRightBoundary,
      iconColor:
          current != VideoQuality.automatic ? AppColorScheme.accent : null,
    );
  }

  void _showTrackSelector({required bool audio}) {
    if (_phoneControls) {
      unawaited(
        audio ? _showPhoneAudioSheet() : _showPhoneSubtitleSheet(),
      );
      _showControls();
      return;
    }
    final l10n = AppLocalizations.of(context);
    final resolution = _manager.currentResolution;
    final streamType = audio ? 'Audio' : 'Subtitle';
    final item = _queue.currentItem;
    final offlineMeta = _manager.currentOfflineMetadata;
    final allStreams =
        resolution?.mediaStreams ??
        (offlineMeta?['MediaStreams'] as List?)?.cast<Map<String, dynamic>>() ??
        const <Map<String, dynamic>>[];
    final streams = allStreams.where((s) => s['Type'] == streamType).toList();
    // Subtitles: only those offered, the one on now always
    // (subtitle_language_filter.dart).
    final displaySubtitleStreams = audio
        ? const <Map<String, dynamic>>[]
        : sortedSubtitleStreams(
            visibleSubtitleStreams(
              streams,
              keepIndex: _manager.subtitleStreamIndex,
            ),
          );
    final optionStreams = audio ? streams : displaySubtitleStreams;
    final audioStreams = allStreams.where((s) => s['Type'] == 'Audio').toList();
    final canDownloadRemote =
        !audio && item is AggregatedItem && _canDownloadRemoteSubtitles(item);
    // Captions found inside the picture, listed after the file's own tracks
    // as the live player lists them.
    final captions = audio ? const <EmbeddedCaptionTrack>[] : _captionTracks;
    final selectedCaption = captions.indexWhere(
      (track) => track.id == _captionTrackId,
    );

    unawaited(() async {
      final int? currentStreamIndex;
      if (audio) {
        currentStreamIndex =
            _manager.audioStreamIndex ??
            streams.where((s) => s['IsDefault'] == true).firstOrNull?['Index']
                as int?;
      } else {
        final subIdx = await _manager.getSubtitleStreamIndexAsync();
        currentStreamIndex =
            subIdx ??
            streams.where((s) => s['IsDefault'] == true).firstOrNull?['Index']
                as int?;
      }
      final isSubsOff =
          !audio && currentStreamIndex == -1 && selectedCaption < 0;

      final options = <TrackOption>[
        if (!audio) TrackOption(label: l10n.off),
        ...optionStreams.asMap().entries.map((entry) {
          final index = entry.key;
          final trackNumber = index + 1;
          final s = entry.value;
          final displayTitle = s['DisplayTitle'] as String?;
          final title = s['Title'] as String?;
          final language = s['Language'] as String?;
          final codec = s['Codec'] as String?;
          final label = !audio && SubtitleLanguages.isUnknown(s)
              ? unknownLanguageSubtitleLabel(s, l10n)
              : displayTitle ??
                  title ??
                  language ??
                  l10n.streamTypeFallback(streamType, index + 1);
          final subtitle = audio
              ? [
                  if (language != null && displayTitle != null) language,
                  if (codec != null) codec.toUpperCase(),
                  if (s['Channels'] != null) '${s['Channels']}ch',
                ].join(' · ')
              : (() {
                  final subtitleType =
                      ((codec == null || codec.isEmpty) ? 'Unknown' : codec)
                          .toUpperCase();
                  final deliveryMethod = (s['DeliveryMethod'] as String?)
                      ?.trim()
                      .toLowerCase();
                  final location = s['IsExternal'] == true
                      ? 'External'
                      : (deliveryMethod == 'embed' ? 'Embedded' : 'Internal');
                  return '$subtitleType · $location';
                })();
          return TrackOption(
            label: '$trackNumber - $label',
            subtitle: subtitle.isNotEmpty ? subtitle : null,
            scrollLabel: true,
            scrollSubtitle: true,
          );
        }),
        for (final track in captions)
          TrackOption(
            label: track.label,
            subtitle: track.language ?? l10n.embedded,
          ),
        if (canDownloadRemote)
          TrackOption(
            label: l10n.downloadSubtitlesLabel,
            subtitle: l10n.searchOpenSubtitlesPlugin,
          ),
      ];

      final int? selectedIndex;
      if (audio) {
        final idx = currentStreamIndex != null
            ? streams.indexWhere((s) => s['Index'] == currentStreamIndex)
            : -1;
        selectedIndex = idx >= 0 ? idx : null;
      } else if (selectedCaption >= 0) {
        selectedIndex = 1 + optionStreams.length + selectedCaption;
      } else {
        if (isSubsOff || (currentStreamIndex == null && streams.isNotEmpty)) {
          selectedIndex = 0;
        } else if (currentStreamIndex != null) {
          final idx = optionStreams.indexWhere(
            (s) => s['Index'] == currentStreamIndex,
          );
          selectedIndex = idx >= 0 ? idx + 1 : null;
        } else {
          selectedIndex = null;
        }
      }

      if (!mounted) return;

      final delayLimits = _delayLimits(audio: audio);
      final result = await TrackSelectorDialog.show(
        context,
        title: audio ? l10n.audioTrack : l10n.subtitleTrack,
        options: options,
        selectedIndex: selectedIndex,
        useRootNavigator: false,
        footer: delayLimits == null
            ? null
            : _DelayFooter(
                initialDelay: audio ? _audioDelay : _subtitleDelay,
                label: audio ? l10n.audioDelay : l10n.subtitleDelay,
                minDelay: delayLimits.$1,
                maxDelay: delayLimits.$2,
                onDelayChanged: (d) => _applyDelay(audio: audio, delay: d),
                formatDelay: _formatDelay,
              ),
      );
      _suppressBackNavigation();
      if (result == null || !mounted) return;
      if (!audio) {
        // Any row is the viewer's choice for this item, which "Closed
        // Captions + SDH" never overrides.
        _phoneCaptions.viewerChose(_itemIdForQueueItem(_queue.currentItem));
        final captionRow = result - 1 - optionStreams.length;
        final hadCaption = _captionTrackId != null;
        _captionTrackId = null;
        _captionTrackApplied = false;
        if (captionRow >= 0 && captionRow < captions.length) {
          final track = captions[captionRow];
          _captionTrackId = track.id;
          _captionTrackApplied = true;
          unawaited(_activeBackend?.setEmbeddedCaptionTrack(track.id));
          setState(() {});
          return;
        }
        if (hadCaption && result != 0) {
          // Leaving a caption for a file track: the caption goes off first.
          await _activeBackend?.disableSubtitleTrack();
        }
        if (result == 0) {
          await _runSinglePlayerMutation(
            'subtitles_off',
            _manager.disableSubtitles,
          );
          _syncSubtitleActive();
          return;
        }
        final streamIdx = result - 1;
        if (canDownloadRemote &&
            streamIdx == streams.length + captions.length) {
          await _downloadRemoteSubtitles(item, streams, audioStreams);
          return;
        }
        if (streamIdx < optionStreams.length) {
          final streamIndex =
              optionStreams[streamIdx]['Index'] as int? ?? streamIdx;
          await _runSinglePlayerMutation(
            'subtitle_$streamIndex',
            () => _manager.changeSubtitleTrack(streamIndex),
          );
          _syncSubtitleActive();
        }
      } else {
        if (result < streams.length) {
          final streamIndex = streams[result]['Index'] as int? ?? result;
          await _runSinglePlayerMutation(
            'audio_$streamIndex',
            () => _manager.changeAudioTrack(streamIndex),
          );
        }
      }
    }());
    _showControls();
  }

  Widget _buildZoomButton({
    double size = 24,
    double extent = 48,
    String? tooltip,
    FocusNode? focusNode,
    VoidCallback? onRightBoundary,
  }) {
    return _controlButton(
      _zoomIcon(_zoomMode),
      size: size,
      extent: extent,
      onPressed: _cycleZoomMode,
      tooltip: tooltip,
      focusNode: focusNode,
      onRightBoundary: onRightBoundary,
    );
  }

  static IconData _zoomIcon(ZoomMode mode) => switch (mode) {
    ZoomMode.fit => Icons.fit_screen_rounded,
    ZoomMode.autoCrop => Icons.crop_rounded,
    ZoomMode.stretch => Icons.open_in_full_rounded,
  };

  /// The zoom button's step: fit, fill, stretch, round again, with the
  /// toast that says which.
  void _cycleZoomMode() {
    final modes = ZoomMode.values;
    final next = modes[(_zoomMode.index + 1) % modes.length];
    setState(() => _zoomMode = next);
    _prefs.set(UserPreferences.playerZoomMode, next);
    _showZoomModeToast(next);
    unawaited(_syncMedia3ZoomMode());
    unawaited(_pushMedia3UiMetadata());
  }

  void _showZoomModeToast(ZoomMode mode) {
    final overlay = Overlay.of(context, rootOverlay: true);
    final l10n = AppLocalizations.of(context);
    _zoomModeToastTimer?.cancel();
    _removeZoomModeToastOverlay();

    _zoomModeToastOverlay = OverlayEntry(
      builder: (overlayContext) => Positioned(
        top: MediaQuery.paddingOf(overlayContext).top + 12,
        left: 0,
        right: 0,
        child: IgnorePointer(
          child: Align(
            alignment: Alignment.topCenter,
            child: Material(
              color: Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: PlayerGlassPane(
                  key: PlayerGlassPane.zoomToastKey,
                  cornerRadius: 10,
                  shadow: true,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Text(
                      '${l10n.playerZoomMode}: ${_zoomModeLabel(mode)}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColorScheme.onSurface,
                        fontSize: AppTypography.fontSizeSm,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    overlay.insert(_zoomModeToastOverlay!);
    _zoomModeToastTimer = Timer(
      const Duration(seconds: 3),
      _removeZoomModeToastOverlay,
    );
  }

  void _removeZoomModeToastOverlay() {
    _zoomModeToastOverlay?.remove();
    _zoomModeToastOverlay = null;
  }

  String _zoomModeLabel(ZoomMode mode) {
    final spaced = mode.name.replaceAllMapped(_camelCaseSpaceRe, (_) => ' ');
    return spaced.isEmpty
        ? mode.name
        : '${spaced[0].toUpperCase()}${spaced.substring(1)}';
  }

  /// H7: the shortcut in brackets on a desktop only. VoiceOver on an iPhone
  /// used to read "Pause (Space)". The TV never had it.
  String _tooltipMessage(String label, {String? shortcut}) =>
      TouchPlayerChrome.withShortcut(
        label,
        shortcut: shortcut,
        desktop: PlatformDetection.useDesktopUi && !PlatformDetection.isTV,
      );

  void _showChapters() {
    final l10n = AppLocalizations.of(context);
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;
    // Only a real list (named, with thumbnails): see [displayChaptersOf].
    final chapters = item.displayChapters;
    if (chapters.isEmpty) return;
    final options = List.generate(chapters.length, (i) {
      final ch = chapters[i];
      return TrackOption(
        label: ch.name,
        subtitle: formatPlaybackDuration(ch.start),
      );
    });
    unawaited(() async {
      final result = await TrackSelectorDialog.show(
        context,
        title: l10n.chapters,
        options: options,
      );
      _suppressBackNavigation();
      if (result == null || !mounted) return;
      final ch = chapters[result];
      _suppressSeekPrompts();
      _seekDirect(ch.start);
    }());
    _showControls();
  }

  bool _hasCastCrew(dynamic item) {
    if (item is! AggregatedItem) return false;
    if (item.people.isNotEmpty) return true;
    return item.type == 'Episode' &&
        item.seriesId != null &&
        item.seriesId!.isNotEmpty;
  }

  Future<List<Map<String, dynamic>>> _resolveCastPeople(
    AggregatedItem item,
  ) async {
    if (item.people.isNotEmpty) {
      return item.people;
    }

    if (item.type != 'Episode' ||
        item.seriesId == null ||
        item.seriesId!.isEmpty) {
      return const <Map<String, dynamic>>[];
    }

    try {
      final client = _clientForItem(item);
      final seriesData = await client.itemsApi.getItem(item.seriesId!);
      final people = (seriesData['People'] as List?)
          ?.cast<Map<String, dynamic>>()
          .toList(growable: false);
      return people ?? const <Map<String, dynamic>>[];
    } catch (_) {
      return const <Map<String, dynamic>>[];
    }
  }

  Future<void> _showCast() async {
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;
    final people = await _resolveCastPeople(item);
    if (!mounted) return;
    if (people.isEmpty) return;

    final imageApi = _clientForItem(item).imageApi;

    void openPersonDetails(BuildContext routeContext, String personId) {
      if (_state.isPlaying) {
        _manager.pause();
      }
      Navigator.of(routeContext).pop();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        context.push(Destinations.item(personId, serverId: item.serverId));
      });
    }

    Widget personCard(
      BuildContext routeContext,
      Map<String, dynamic> person, {
      bool autofocus = false,
    }) {
      final name = (person['Name'] as String?) ?? '';
      final role = person['Role'] as String?;
      final type = person['Type'] as String?;
      final subtitle = (role != null && role.isNotEmpty) ? role : (type ?? '');
      final personId = person['Id']?.toString();
      final tag = person['PrimaryImageTag'] as String?;

      String? imageUrl;
      if (personId != null && tag != null && tag.isNotEmpty) {
        imageUrl = imageApi.getPrimaryImageUrl(
          personId,
          maxHeight: 200,
          tag: tag,
        );
      }

      return _CastPersonTile(
        name: name,
        subtitle: subtitle,
        imageUrl: imageUrl,
        autofocus: autofocus,
        onPressed: personId == null
            ? null
            : () => openPersonDetails(routeContext, personId),
      );
    }

    unawaited(() async {
      await showStyledPlayerDialog<void>(
        context,
        title: AppLocalizations.of(context).castAndCrew,
        maxWidth: 640,
        builder: (dialogCtx) => SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spaceLg,
              AppSpacing.spaceSm,
              AppSpacing.spaceLg,
              AppSpacing.spaceSm,
            ),
            itemCount: people.length,
            separatorBuilder: (_, _) => const SizedBox(width: 16),
            itemBuilder: (ctx, i) =>
                personCard(dialogCtx, people[i], autofocus: i == 0),
          ),
        ),
      );
      _suppressBackNavigation();
    }());
    _showControls();
  }

  Future<void> _castToDevice() async {
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;

    if (_manager.isOfflinePlayback) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.castingUnavailableOffline)));
      return;
    }

    final positionTicks = _state.position.inMicroseconds * 10;
    final startIndex = _queue.currentIndex < 0 ? 0 : _queue.currentIndex;
    final queueItems = _queue.items
        .skip(startIndex)
        .whereType<AggregatedItem>()
        .toList(growable: false);

    await showRemotePlayToSessionDialog(
      context,
      item: item,
      queueItems: queueItems.length > 1 ? queueItems : null,
      startPositionTicks: positionTicks,
      audioStreamIndex: _manager.audioStreamIndex,
      subtitleStreamIndex: _manager.subtitleStreamIndex,
      // H25: AirPlay has the system's own button beside this one.
      excludeKinds: AirPlayRouteButton.offeredHere
          ? const {CastTargetKind.airPlay}
          : const {},
    );
    await pauseLocalPlaybackForCastHandoff();
  }

  bool _airPlayHandOffRunning = false;

  /// H25: the viewer picked an Apple TV in the sheet the system AirPlay
  /// button opens ([AirPlayRouteButton]). The engine cannot carry video over
  /// AirPlay, so the item goes to the system player, which plays it on the
  /// route already chosen (the native side does not ask for a device again).
  /// The same hand-off the app's device list made.
  Future<void> _handOffToPickedAirPlayRoute() async {
    if (_airPlayHandOffRunning || !mounted) return;
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;
    final l10n = AppLocalizations.of(context);
    // What the Apple TV can fetch from here (airplay_hand_off_decision.dart):
    // the item resolved again on the server at home; through the phone's
    // own tunnel, the phone's relay on its Wi-Fi address (round 19), or
    // nothing when it has none; nothing from the phone's own storage. Said
    // in plain words rather than a route that goes black.
    final reach = serverReachNow();
    final relayPossible = reach == ServerReach.tunnel &&
        await AirPlayRelayHost.addressNow() != null;
    if (!mounted || _airPlayHandOffRunning) return;
    final decision = decideAirPlayHandOff(
      offline: _manager.isOfflinePlayback,
      reach: reach,
      relayPossible: relayPossible,
    );
    switch (decision) {
      case AirPlayHandOff.awayFromHome:
        _showThrottledCastError(l10n.airPlayAwayFromHome);
        return;
      case AirPlayHandOff.notFromThisPhone:
        _showThrottledCastError(l10n.airPlayNotFromThisPhone);
        return;
      case AirPlayHandOff.handOff || AirPlayHandOff.relay:
        break;
    }
    _airPlayHandOffRunning = true;
    castDiag(
      'MTV-AIRPLAY decision=${decision.name} reach=${reach.name} '
      'offline=${_manager.isOfflinePlayback} playing=${_state.isPlaying} '
      'position=${_state.position.inSeconds}s',
      level: LogLevel.info,
    );
    // The engine's own player pauses first, explicitly, playing or paused:
    // the sheet's interruption may have paused it with its resume armed, and
    // only the engine's own pause disarms that (the owner 2026-11-06 20:11 local time:
    // the engine resumed by itself with its sound on the AirPlay route).
    try {
      await _manager.pause();
    } catch (_) {}
    final startIndex = _queue.currentIndex < 0 ? 0 : _queue.currentIndex;
    final queueItems = _queue.items
        .skip(startIndex)
        .whereType<AggregatedItem>()
        .toList(growable: false);
    try {
      await _castService.playToTarget(
        CastTarget(
          id: AirPlayRouteButton.targetId,
          kind: CastTargetKind.airPlay,
          title: l10n.castAirPlay,
        ),
        item: item,
        queueItems: queueItems.length > 1 ? queueItems : null,
        startPositionTicks: _state.position.inMicroseconds * 10,
        audioStreamIndex: _manager.audioStreamIndex,
        subtitleStreamIndex: _manager.subtitleStreamIndex,
      );
      await pauseLocalPlaybackForCastHandoff();
      if (decision == AirPlayHandOff.relay && mounted) {
        // Said plainly: the picture comes through the phone, at the size
        // the connection home was measured to carry.
        final relay = _castService.providerOf<AirPlayProvider>()?.relaySession;
        _showThrottledCastError(
          relay?.isSmall ?? false
              ? l10n.airPlayThroughPhoneSmall
              : l10n.airPlayThroughPhone,
        );
      }
    } on ReceiverCannotReachServer {
      // No address the Apple TV can reach (the phone off its home network,
      // or the server naming none): the plain words, and the film stays
      // here (the explicit pause above is undone).
      if (mounted) {
        _showThrottledCastError(l10n.airPlayAwayFromHome);
        unawaited(_manager.resume());
      }
    } catch (e) {
      // The failure's own words are for the log (CO-2, rule 13).
      castDiag('hand-off to the picked AirPlay route failed', error: e);
      if (mounted) {
        _showThrottledCastError(l10n.castingDidNotWork);
        unawaited(_manager.resume());
      }
    } finally {
      _airPlayHandOffRunning = false;
    }
  }

  void _showCastControls() {
    final kind = _castService.activeKind;
    if (kind == null) return;

    _refreshRemoteVolume();

    final l10n = AppLocalizations.of(context);
    final label = switch (kind) {
      CastTargetKind.airPlay => 'AirPlay',
      CastTargetKind.dlna => 'DLNA',
      _ => l10n.cast,
    };

    final playbackSubtitle = _remotePlaybackState != null
        ? '${_remotePlaybackState![0].toUpperCase()}${_remotePlaybackState!.substring(1)}'
              ' · ${formatPlaybackDuration(Duration(microseconds: _remotePositionTicks ~/ 10))}'
        : null;

    unawaited(() async {
      await showStyledPlayerDialog<void>(
        context,
        title: l10n.castControlsTitle(label),
        subtitle: playbackSubtitle,
        showCancel: true,
        builder: (dialogCtx) {
          double? localVolume = _remoteVolume;
          return StatefulBuilder(
            builder: (_, setDialogState) {
              Widget actionRow(IconData icon, String text, VoidCallback onTap) {
                return InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        AdaptiveIcon(
                          icon,
                          color: Colors.white.withValues(alpha: 0.8),
                          size: 20,
                        ),
                        const SizedBox(width: 14),
                        Text(
                          text,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (kind == CastTargetKind.dlna) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                        child: Row(
                          children: [
                            const AdaptiveIcon(
                              Icons.volume_up_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.deviceVolume,
                              style: const TextStyle(color: Colors.white),
                            ),
                            if (localVolume != null) ...[
                              const Spacer(),
                              Text(
                                '${(localVolume! * 100).round()}%',
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (localVolume == null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 4, 24, 0),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              l10n.unavailable,
                              style: const TextStyle(color: Colors.white54),
                            ),
                          ),
                        )
                      else
                        SliderTheme(
                          data: _rangeSliderTheme(dialogCtx),
                          child: Slider(
                            value: localVolume!.clamp(0.0, 1.0),
                            min: 0,
                            max: 1,
                            onChanged: (v) {
                              localVolume = v;
                              setDialogState(() {});
                              _setRemoteVolume(v);
                            },
                          ),
                        ),
                      Container(
                        height: 1,
                        color: Colors.white.withValues(alpha: 0.08),
                        margin: const EdgeInsets.symmetric(vertical: 4),
                      ),
                    ],
                    actionRow(Icons.play_arrow_rounded, l10n.play, () {
                      Navigator.pop(dialogCtx);
                      unawaited(_runCastAction((k) => _castService.play(k)));
                    }),
                    actionRow(Icons.pause_rounded, l10n.pause, () {
                      Navigator.pop(dialogCtx);
                      unawaited(_runCastAction((k) => _castService.pause(k)));
                    }),
                    actionRow(Icons.sync_rounded, l10n.syncPosition, () {
                      Navigator.pop(dialogCtx);
                      final positionTicks = _state.position.inMicroseconds * 10;
                      unawaited(
                        _runCastAction(
                          (k) => _castService.seek(
                            k,
                            positionTicks: positionTicks,
                          ),
                        ),
                      );
                    }),
                    actionRow(Icons.stop_rounded, l10n.stopCast(label), () {
                      Navigator.pop(dialogCtx);
                      unawaited(_runCastAction((k) => _castService.stop(k)));
                    }),
                  ],
                ),
              );
            },
          );
        },
      );
      _suppressBackNavigation();
    }());
  }

  Future<void> _runCastAction(
    Future<void> Function(CastTargetKind kind) action,
  ) async {
    final kind = _castService.activeKind;
    if (kind == null || !mounted) return;

    try {
      await action(kind);
    } catch (e) {
      castDiag('control failed (${kind.name})', error: e);
      if (!mounted) return;
      _showThrottledCastError(
        AppLocalizations.of(context).castDeviceDidNotRespond,
      );
    }
  }

  /// The range the active backend honors, or null when it cant offset this
  /// track at all. Either bound being null means it takes anything.
  ///
  /// Media3 clamps audio to two seconds either way, and it can only hold a cue
  /// back once ExoPlayer surfaces it, never show one early, so its subtitle
  /// offset starts at zero. Aether has its own subtitle overlay to shift but no
  /// say over AVFoundation audio timing.
  (double?, double?)? _delayLimits({required bool audio}) {
    final backend = _activeBackend;
    if (backend is MediaKitPlayerBackend) return (null, null);
    if (backend is Media3PlayerBackend) {
      return audio ? (-2.0, 2.0) : (0.0, 5.0);
    }
    if (backend is AetherBackend) return audio ? null : (null, null);
    return null;
  }

  void _applyDelay({required bool audio, required double delay}) {
    if (audio) {
      _audioDelay = delay;
      _manager.backend?.setAudioDelay(delay);
    } else {
      _subtitleDelay = delay;
      _manager.backend?.setSubtitleDelay(delay);
    }
  }

  String _formatBitrate(int? bitrate) {
    if (bitrate == null) {
      return AppLocalizations.of(context).unknown;
    }
    if (bitrate >= 1000000) {
      return '${(bitrate / 1000000).toStringAsFixed(1)} Mbps';
    }
    if (bitrate >= 1000) {
      return '${(bitrate / 1000).toStringAsFixed(0)} Kbps';
    }
    return '$bitrate bps';
  }

  String _formatVideoCodec(Map<String, dynamic> stream) {
    var codec = switch (((stream['Codec'] as String?) ?? '').toUpperCase()) {
      'HEVC' => 'HEVC (H.265)',
      'H264' || 'AVC' => 'AVC (H.264)',
      final c => c,
    };

    final profile = stream['Profile'] as String?;
    if (profile != null) codec += ' $profile';
    final level = stream['Level'] as num?;
    if (level != null) codec += '@L$level';
    return codec;
  }

  String _formatAudioCodec(Map<String, dynamic> stream) {
    final label = audioLabelFromProfileCodec(
      stream['Profile'] as String?,
      stream['Codec'] as String?,
    );
    if (label != null) {
      return switch (label) {
        'EAC3' => 'E-AC3 (Dolby Digital Plus)',
        'AC3' => 'AC3 (Dolby Digital)',
        'TRUEHD' => 'TrueHD',
        _ => label,
      };
    }
    return ((stream['Codec'] as String?) ?? '').toUpperCase();
  }

  String _formatChannels(int? channels) {
    if (channels == null) return AppLocalizations.of(context).unknown;
    final l10n = AppLocalizations.of(context);
    return switch (channels) {
      8 => '7.1',
      6 => '5.1',
      2 => l10n.stereo,
      1 => l10n.mono,
      _ => l10n.channelsCount(channels),
    };
  }

  String _getHdrType(Map<String, dynamic> stream) {
    final rangeType = stream['VideoRangeType'] as String? ?? '';
    if (rangeType.contains('DOVI') || rangeType.contains('DoVi')) {
      return 'Dolby Vision';
    }
    if (rangeType.contains('HDR10Plus') || rangeType.contains('HDR10+')) {
      return 'HDR10+';
    }
    if (rangeType.contains('HDR10') || rangeType.contains('HDR')) {
      return 'HDR10';
    }
    if (rangeType.contains('HLG')) {
      return 'HLG';
    }
    final range = stream['VideoRange'] as String?;
    if (range == 'HDR') {
      return 'HDR';
    }
    return 'SDR';
  }

  void _showStreamInfo() {
    unawaited(_showStreamInfoAsync());
  }

  Future<void> _showStreamInfoAsync() async {
    // Live display state: the session stays "active" on an SDR monitor, so
    // the row must not claim HDR while the screen shows SDR.
    final live = await _hdrBackend?.isCurrentOutputHdr();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final streamInfoSections = _buildMedia3StreamInfoSections(
      hdrTonemapped: live == false,
    );
    // mpv's own statistics overlay, the Shift+I one, offered as a button so
    // it can be found without knowing the key.
    final mediaKit = _mpvStatsBackend;
    unawaited(
      showStreamInfoDialog(
        context: context,
        title: l10n.playbackInformation,
        streamInfoSections: streamInfoSections,
        action: mediaKit == null
            ? null
            : (
                label: mediaKit.mpvStatsVisible
                    ? l10n.hideMpvStats
                    : l10n.showMpvStats,
                onPressed: () {
                  // Close first: in the overlay-capture arrangement a route
                  // above the player stands the video down.
                  Navigator.of(context, rootNavigator: true).pop();
                  unawaited(mediaKit.toggleMpvStats());
                },
              ),
      ),
    );
    _showControls();
  }
}

class _CastPersonTile extends StatefulWidget {
  final String name;
  final String subtitle;
  final String? imageUrl;
  final bool autofocus;
  final VoidCallback? onPressed;

  const _CastPersonTile({
    required this.name,
    required this.subtitle,
    required this.imageUrl,
    required this.autofocus,
    this.onPressed,
  });

  @override
  State<_CastPersonTile> createState() => _CastPersonTileState();
}

class _CastPersonTileState extends State<_CastPersonTile> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: widget.onPressed != null,
      autofocus: widget.autofocus,
      onFocusChange: (f) => setState(() => _focused = f),
      onKeyEvent: (_, event) {
        if (widget.onPressed != null && isActivateKey(event)) {
          widget.onPressed!();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: GestureDetector(
        onTap: widget.onPressed,
        // The portrait lifts and lights, with the ring only when the viewer
        // asked for one, in the viewer's colour, instead of a fixed 1.06
        // scale over a fixed 120 ms and a white ring. The lift arrives in
        // one frame under Reduce Motion.
        child: SizedBox(
          width: 110,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FocusLift(
                focused: _focused,
                radius: 50,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor: AppColorScheme.onSurface.withValues(
                      alpha: 0.1,
                    ),
                    backgroundImage: widget.imageUrl != null
                        ? NetworkImage(
                            widget.imageUrl!,
                            headers: serverImageHeaders,
                          )
                        : null,
                    child: widget.imageUrl == null
                        ? AdaptiveIcon(
                            Icons.person,
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.54,
                            ),
                            size: 32,
                          )
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.name,
                style: TextStyle(
                  color: AppColorScheme.onSurface,
                  fontSize: _typeAtFloor(13),
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (widget.subtitle.isNotEmpty)
                Text(
                  widget.subtitle,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.54),
                    fontSize: _typeAtFloor(11),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DelayFooter extends StatefulWidget {
  final double initialDelay;
  final String label;
  final double? minDelay;
  final double? maxDelay;
  final void Function(double delay) onDelayChanged;
  final String Function(double seconds) formatDelay;

  const _DelayFooter({
    required this.initialDelay,
    required this.label,
    this.minDelay,
    this.maxDelay,
    required this.onDelayChanged,
    required this.formatDelay,
  });

  @override
  State<_DelayFooter> createState() => _DelayFooterState();
}

class _DelayFooterState extends State<_DelayFooter> {
  late double _delay;

  @override
  void initState() {
    super.initState();
    _delay = widget.initialDelay;
  }

  void _adjust(double delta) {
    var next = ((_delay + delta) * 10).roundToDouble() / 10;
    final min = widget.minDelay;
    final max = widget.maxDelay;
    if (min != null && next < min) next = min;
    if (max != null && next > max) next = max;
    if (next == _delay) return;
    setState(() => _delay = next);
    widget.onDelayChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 1, color: Colors.white.withValues(alpha: 0.08)),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: AppTypography.fontSizeSm,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                widget.formatDelay(_delay),
                style: TextStyle(
                  color: AppColorScheme.accent,
                  fontSize: AppTypography.fontSizeSm,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () => _adjust(-0.1),
                icon: const AdaptiveIcon(
                  Icons.remove_circle_outline,
                  color: Colors.white,
                  size: 28,
                ),
                tooltip: l10n.delayMinusMs(100),
              ),
              Text(
                l10n.delayMinusMs(100),
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: AppTypography.fontSizeXs,
                ),
              ),
              const Spacer(),
              OutlinedButton(
                onPressed: () {
                  setState(() => _delay = 0.0);
                  widget.onDelayChanged(0.0);
                },
                style: OutlinedButton.styleFrom(
                  side: ThemeRegistry.active.borders.chipBorder,
                ),
                child: Text(
                  l10n.reset,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const Spacer(),
              Text(
                l10n.delayPlusMs(100),
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: AppTypography.fontSizeXs,
                ),
              ),
              IconButton(
                onPressed: () => _adjust(0.1),
                icon: const AdaptiveIcon(
                  Icons.add_circle_outline,
                  color: Colors.white,
                  size: 28,
                ),
                tooltip: l10n.delayPlusMs(100),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
