import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../navigation/destinations.dart';
import '../../widgets/oled/oled_shift.dart';
import 'recording_options_route.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:screen_brightness_platform_interface/screen_brightness_platform_interface.dart';
import 'package:volume_controller/volume_controller.dart';
import 'package:window_manager/window_manager.dart';

import '../../../data/utils/profile_rights.dart';
import '../../../playback/still_channel.dart';
import '../../../playback/subtitle_style.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/live_tv_record_repository.dart';
import '../../../data/services/cast/airplay_provider.dart';
import '../../../data/services/cast/airplay_relay_host.dart';
import '../../../data/services/cast/cast_service.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/utils/sports_fixture.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/adaptive_quality_service.dart';
import '../../../playback/airplay_hand_off_decision.dart';
import '../../../playback/airplay_server_reach.dart';
import '../../../data/services/cast/cast_provider.dart' show castDiag;
import '../../../data/services/cast/cast_target.dart';
import '../../../data/services/log_service.dart' show LogLevel;
import '../../../data/services/cast/native_airplay_channel.dart';
import '../../../data/services/cast/native_cast_channel.dart';
import '../../../data/services/cast/receiver_stream_url.dart'
    show ReceiverCannotReachServer;
import '../../widgets/playback/airplay_route_button.dart';
import '../../widgets/remote_play_to_session_dialog.dart'
    show pauseLocalPlaybackForCastHandoff;
import '../../widgets/video_quality_labels.dart';
import '../../../playback/caption_clearance.dart';
import '../../../playback/ios_background_task.dart';
import '../../../playback/failure/playback_failure_controller.dart';
import '../../../playback/failure/playback_failure_feed.dart';
import '../../../playback/failure/playback_failure_source.dart';
import '../../../playback/html_video_backend.dart';
import '../../../playback/appletv_preview_player.dart';
import '../../../playback/appletv_backend.dart' show LiveWindowInfo;
import '../../../playback/engine_transport.dart';
import '../../../playback/live_audio_track.dart';
import '../../../playback/live_sound.dart';
import '../../../playback/live_stream_lease.dart';
import '../../../playback/transport_scan.dart';
import '../../../playback/secondary_live_session.dart';
import '../../../data/services/age_scope_guide.dart';
import '../../../data/services/app_tunnel_service.dart';
import '../../../data/services/live_stream_capacity_report.dart';
import 'live_roaming_recovery.dart';
import 'channel_display_name.dart';
import 'overlay/withheld_program_card.dart';
import '../../../playback/media_kit_player_backend.dart';
import '../../../platform/pip_service.dart';
import '../../../playback/tizen_player_backend.dart';
import 'package:video_player/video_player.dart';
import '../../../playback/media3_player_backend.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/clock_format.dart';
import '../../../util/stream_quality_labels.dart';
import '../../../util/subtitle_language_filter.dart';
import '../../../util/subtitle_track_logic.dart';
import '../../../util/play_method_label.dart';
import '../../../util/fullscreen_helper.dart';
import '../../../util/platform_detection.dart';
import '../../../util/playback_time_label.dart';
import '../../widgets/adaptive/adaptive_layout.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/live_tv/recording_status_mark.dart';
import '../../widgets/playback/playback_time_row.dart';
import '../../widgets/player_chrome/player_chrome_constants.dart';
import '../../widgets/player_chrome/player_control_button.dart';
import '../../widgets/player_chrome/player_info_block.dart';
import '../playback/failure/playback_failure_overlay.dart';
import '../playback/osd_buttons.dart';
import '../playback/appletv_livetv_overlay_host_screen.dart'
    show AppleTvLiveTvOverlayHostScreen;
import '../playback/phone_controls/phone_playback_controls.dart';
import '../playback/phone_controls/phone_track_sheet.dart';
import '../playback/phone_player_captions.dart';
import '../playback/track_menus.dart';
import '../playback/touch_player.dart';
import '../../widgets/aether_video_view.dart';
import '../../widgets/playback/stream_info_dialog.dart';
import '../../widgets/subtitle_preview.dart';
import '../../widgets/track_selector_dialog.dart';
import 'live_tv_guide_screen.dart';
import 'overlay/live_overlay_constants.dart';
import 'overlay/live_playback_overlay.dart' show LiveOverlayControl;
import 'overlay/live_sound_picker.dart';
import 'overlay/playback_control_order.dart';
import '../../../util/idiom/apple_tv_accessibility.dart';
import '../../../util/system_motion.dart';
import '../../../util/screen_reader_announce.dart';
import 'overlay/live_program_info.dart';
import 'overlay/series_skip_fill.dart';
import '../../../data/utils/series_skip_reason.dart';
import 'overlay/record_sheet_options.dart';
import 'widgets/live_program_detail_panel.dart';
import 'widgets/live_record_sheet_panel.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../playback/remote_playback_commands.dart';
import '../../../playback/away_live.dart'
    show AwayLiveRefused, AwayLiveRouter;
import '../../../playback/tuner_requests.dart';
import '../../../util/mtv_probe.dart';
import 'overlay/tuner_request_question.dart';
import '../../widgets/emergency_alerts/emergency_alert_strip.dart' show EmergencyAlertStripLift;

const _kGuideResizeDuration = Duration(milliseconds: 250);

class LiveTvPlayerScreen extends StatefulWidget {
  final List<GuideChannel> channels;
  final int startIndex;

  const LiveTvPlayerScreen({
    super.key,
    required this.channels,
    required this.startIndex,
  });

  @override
  State<LiveTvPlayerScreen> createState() => _LiveTvPlayerScreenState();
}

/// The wait before a failed start's one quiet second try
/// (_LiveTvPlayerScreenState._playCurrentChannel); a field so tests can
/// shorten it.
abstract final class LiveTvPlayerScreenTestHooks {
  static Duration retryDelay = const Duration(seconds: 3);

  /// iPhone and iPad: how long the leaving-the-screen stop waits for the
  /// system's automatic Picture in Picture when native said it is possible.
  /// Will-start arrives within the first second in practice; this is the
  /// margin (round 21).
  static const Duration pipStartGrace = Duration(milliseconds: 1500);
}

class _LiveTvPlayerScreenState extends State<LiveTvPlayerScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin, WindowListener {
  final _manager = GetIt.instance<PlaybackManager>();

  /// The TV server going away under the channel (the owner, 2026-10-24). In the
  /// phone's mode the card goes up only when the server does not answer; the
  /// reopen re-tunes the same channel, with nothing for the viewer to do.
  late final PlaybackFailureController _failure = PlaybackFailureController(
    reopen: () async {
      // The channel was given to a recording (TiVo's question): nothing
      // here takes the tuner back by itself.
      if (_yieldedTo != null) return;
      final opened = await _playCurrentChannel(quiet: true);
      if (!opened) throw const PlaybackReopenFailed();
    },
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
  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _screensaverController = GetIt.instance<ScreensaverController>();

  MediaKitPlayerBackend? get _activeMediaKitBackend {
    final backend = _manager.backend;
    return backend is MediaKitPlayerBackend ? backend : null;
  }

  Media3PlayerBackend? get _activeMedia3Backend {
    final backend = _manager.backend;
    return backend is Media3PlayerBackend ? backend : null;
  }

  HtmlVideoBackend? get _activeHtmlVideoBackend {
    final backend = _manager.backend;
    return backend is HtmlVideoBackend ? backend : null;
  }

  late int _currentIndex;
  bool _infoVisible = true;

  /// The control bar, measured so the subtitles can keep above it.
  final GlobalKey _bottomOverlayKey = GlobalKey();

  /// The top bar, measured so the upright phone's picture sits just under
  /// it ([PortraitPlayerPicture]); 0 until measured.
  final GlobalKey _topOverlayKey = GlobalKey();
  double _topOverlayHeight = 0;

  /// The bottom bar's resting rows (the episode line, the timeline and the
  /// controls, without the paused panel or a recorder message), measured so
  /// the upright phone's title, picture and controls stand as one column
  /// ([PortraitPlayerPicture.columnShift], round 12); 0 until measured, and
  /// kept while the bar is hidden.
  final GlobalKey _bottomRowsKey = GlobalKey();
  double _bottomRowsHeight = 0;

  /// The bar's height the subtitles were last placed clear of; null while
  /// the bar is hidden (round 11; [subtitleOffsetForPhoneBar]).
  double? _subtitleBarPushed;
  bool _subtitleBarSyncScheduled = false;
  Timer? _hideTimer;
  bool _isStopping = false;

  /// True when [_exitPlayback]'s stop threw, so dispose asks once more.
  bool _stopFailed = false;
  bool _didRestoreSystemUiOnExit = false;

  /// Desktop window state, mirrored from [FullscreenHelper] so the button can
  /// show which way it goes. Only ever true where
  /// [PlatformDetection.useDesktopUi] is: on a TV the app owns the whole
  /// screen already and there is no window to toggle.
  bool _isDesktopFullscreen = false;

  /// What the window was doing when the viewer started watching, so leaving
  /// the player puts it back. Null until first read.
  bool? _wasDesktopFullscreenOnEntry;

  bool _isSwitching = false;

  /// TiVo's question on an iPhone or iPad too (the owner 2026-11-08, "Ask the
  /// viewer on the phone/iPad too"): a recording about to start needs the
  /// tuner this screen is watching on. The same question, answers and
  /// countdown as the Apple TV ([askToGiveUpTuner]); Record (the default,
  /// and what no answer does) leaves the channel, Keep watching cancels
  /// that one booking. [_tunerAskId] is the question on screen; [_yieldedTo]
  /// is set once the channel was given up, and the card says so
  /// ([TunerYieldedNotice]) until the viewer tunes something else. While it
  /// is set nothing here re-opens this channel by itself.
  String? _tunerAskId;
  TunerRequest? _yieldedTo;

  /// Away, the server ended this channel's quality ladder and then refused
  /// to start it again ([_onAwayLiveRefused]): the compact yielded card says
  /// its sentence until the viewer tunes (the owner 2026-11-09, review decision
  /// 4). While it is set nothing here re-opens this channel by itself.
  AwayLiveRefused? _refusedRestart;
  final FocusNode _refusedWatchFocus =
      NamedFocusNode(debugLabel: 'LiveTvRefusedWatch');
  final FocusNode _refusedGuideFocus =
      NamedFocusNode(debugLabel: 'LiveTvRefusedGuide');

  /// Whether asking for the channel again may help: not while a recording
  /// wants its tuner, and not for a profile that may not watch it (403).
  static bool refusalMayRetry(AwayLiveRefused refusal) =>
      refusal.reason != 'recording' && refusal.reason != 'refused';
  bool _yieldNamed = true;
  int? _yieldWatchIndex;
  bool _isGuidePickerOpen = false;

  /// The mode the open guide is actually running in: read from the synced
  /// `liveTvGuideVideoMode` preference once per open, after §6.2's
  /// corner-not-renderable fallback, so the host and the guide overlay can
  /// never disagree about where the picture is.
  LiveTvGuideVideoMode _activeGuideVideoMode = LiveTvGuideVideoMode.behind;

  // --- guide corner preview (LiveTvGuideVideoMode.behindWithPreview, §6.3) ---
  // The one mode that opens a second stream, and the safeguards that make it
  // affordable: debounced, exactly one at a time, and the server-side live
  // stream owned by [LiveStreamLease] so a tuner is never held. The lease is
  // also what refuses to open a preview when every tuner is already busy,
  // which is a fact to state rather than a failure to report.
  AppleTvPreviewPlayer? _guidePreview;
  String? _guidePreviewChannelId;

  /// The preview's claim on a tuner, owned by [LiveStreamLease]. Releasing it
  /// is idempotent, so every teardown path can just release.
  LiveStreamLeaseHandle? _guidePreviewLease;

  /// The preview's play session on the server, so the remote site's tuner
  /// watchdog sees its tuner as watched (secondary_live_session.dart).
  SecondaryLiveSession? _guidePreviewSession;
  final SecondaryLiveSessionReporter _guidePreviewSessions =
      ServerSecondaryLiveSessionReporter.guidePreview();
  Timer? _guidePreviewDebounce;
  int _guidePreviewGeneration = 0;
  bool _guidePreviewUnavailable = false;

  /// Set in dispose(). `mounted` alone is not enough here: _closeGuidePreview
  /// is fired unawaited FROM dispose(), so its awaits resume after the element
  /// is defunct and a setState then trips
  /// `_lifecycleState != _ElementLifecycle.defunct`.
  bool _screenDisposed = false;
  DateTime? _suppressBackUntil;
  bool _forcedLandscape = true;

  GuideProgram? _currentProgram;
  Timer? _programRefreshTimer;

  /// The server answered for this channel and has no listings for it: the
  /// info says "No guide" under the channel name (the owner 2026-12-06: "Keep
  /// them, show 'No guide'"). False until an answer says so, so a guide
  /// still on its way, or one that failed, says nothing.
  bool _noGuide = false;

  /// One shot, for the instant the programme on now next changes
  /// ([_showProgrammeOnNow]).
  Timer? _programBoundaryTimer;
  StreamSubscription<PlayerBackend>? _backendSub;

  // --- programme detail panel (spec §4.3 blocks A-D) ---

  /// Every programme the last guide fetch returned for the tuned channel, in
  /// start order. The fetch already asks for now-30m .. now+3h on this
  /// channel, so block C ("Up next on ...") costs no extra request.
  List<GuideProgram> _channelPrograms = const [];

  /// Block C's two programmes, recomputed only when the guide refreshes or
  /// when the panel opens -- never per frame (spec §4.6).
  List<GuideProgram> _upNext = const [];

  /// Mirror of [PlayerState.isPlaying], so the panel's visibility is a plain
  /// field instead of a StreamBuilder that would rebuild the whole overlay.
  bool _isPaused = false;

  /// True while the viewer has asked for the programme detail with the info
  /// control (or the i key, or the remote's info key). The same panel the
  /// pause path draws, opened deliberately rather than as a side effect, so
  /// it also carries the "what is on now" header.
  bool _programDetailsVisible = false;
  StreamSubscription<bool>? _playingSub;

  /// The in-app tunnel moved between the home Wi-Fi and the tunnel while
  /// this channel plays (live_roaming_recovery.dart): the engine gets its
  /// grace to bring the picture back; otherwise the channel is tuned again
  /// through the new path, the old stream closed first.
  StreamSubscription<AppTunnelPath>? _tunnelPathSub;

  /// Ship Watch on a phone (v1.4, the owner 2026-11-27: "reformat channel N.1 when
  /// it's being watched on a phone"): the server draws an upright and a
  /// sideways picture, so a turn of the phone tunes the channel again (stop,
  /// then the same channel, as after a roam) and the resolver asks for the
  /// picture that fits. Any other channel is left alone.
  StreamSubscription<String>? _shipWatchLayoutSub;

  /// The ship channel by the server's tag (on the channel, or remembered for
  /// its id from the last lineup read), never by its name.
  /// Space Watch (1.4, 2026-12-10) and any other channel the house draws is
  /// told and treated the same way ([ShipWatchVariant.drawnRoute]).
  static String? _drawnRoute(GuideChannel channel) =>
      ShipWatchVariant.drawnRoute(id: channel.id, tags: channel.tags);

  void _onShipWatchLayout(String _) {
    if (!mounted || _isStopping || _stoppedForBackground) return;
    final route = _drawnRoute(_currentChannel);
    if (route == null) return;
    // Only when the picture would change (review of cd903c5af, Low 3): a
    // server that draws one layout for both turns, or none (Live TV), is
    // not retuned on every rotation. Not known without asking: retuned.
    final next = ShipWatchVariant.layoutToServe(_client.baseUrl, route: route);
    if (next != null && next == ShipWatchVariant.served) {
      mtvProbe('MTV-SHIPS turn: the picture is already $next; no retune');
      return;
    }
    unawaited(_retuneAfterRoam());
  }
  final LiveRoamingRecovery _roaming = LiveRoamingRecovery();
  Timer? _roamingTimer;

  void _onTunnelPathChanged(AppTunnelPath path) {
    if (!mounted || _isStopping || _stoppedForBackground) return;
    final generation = _roaming.pathChanged(
      position: _state.position,
      now: DateTime.now(),
    );
    _roamingTimer?.cancel();
    _roamingTimer = Timer(_roaming.grace, () {
      if (!mounted || _isStopping || _isSwitching || _stoppedForBackground) {
        return;
      }
      final retune = _roaming.shouldRetune(
        generation: generation,
        position: _state.position,
        now: DateTime.now(),
        paused: _isPaused,
      );
      if (retune) unawaited(_retuneAfterRoam());
    });
  }

  /// Stop first (Stopped naming the stream, so the server closes it and the
  /// tuner goes back), then the same channel again through the path in use.
  Future<void> _retuneAfterRoam() async {
    if (_isSwitching) return;
    _isSwitching = true;
    try {
      try {
        await _manager.stop(userInitiated: false);
      } catch (e) {
        debugPrint('LiveTvPlayerScreen: stop before retune failed: $e');
      }
      // The phone was locked, or the picture given up to another screen,
      // while the stop was out: tuning now would hold a stream (and a tuner)
      // with nobody watching, and the return would tune a second time.
      if (!mounted ||
          _isStopping ||
          _stoppedForBackground ||
          _yieldedTo != null) {
        return;
      }
      await _playCurrentChannel();
    } finally {
      _isSwitching = false;
    }
  }

  /// Drives the panel's grow/collapse. Expanding uses §4.6's stage-2 timing,
  /// collapsing the faster stage-1 timing ("collapsing is always faster").
  ///
  /// Made in initState, not lazily: a lazy controller that nothing had read
  /// yet was first built by dispose() itself, and building one needs this
  /// State's ticker mode, which a widget being disposed can no longer look
  /// up (a framework assertion on every exit that never drew the panel).
  late final AnimationController _detailPanelController;

  // --- record control and record sheet (spec §5) ---
  late final UnifiedSearchRepository _unifiedSearch;
  late final LiveTvRecordRepository _records;

  /// The same program the OSD is showing, in the shape the record sheet's
  /// option builder and the status glyph both read. Held separately from
  /// [_currentProgram] so a successful action can flip the glyph immediately
  /// without waiting for the next guide fetch.
  LiveProgramInfo? _programInfo;
  List<RecordSheetOption>? _recordSheetOptions;
  bool _recordSheetBusy = false;
  final Set<RecordSheetRow> _recordLockedRows = {};
  Timer? _recordLockTimer;
  Timer? _recordRefetchTimer;
  String? _recordResultMessage;
  Timer? _recordResultTimer;

  StreamSubscription<bool>? _screensaverPlayingSub;

  // Brightness and volume swipe gesture state (mobile/tablet). Left half of the
  // screen controls brightness, right half controls volume.
  double _brightnessValue = 0.5;
  double _systemVolume = 1.0;
  bool _showVolumeOverlay = false;
  bool _showBrightnessOverlay = false;
  Timer? _volumeOverlayTimer;
  Timer? _brightnessOverlayTimer;
  StreamSubscription<double>? _brightnessListenerSub;
  StreamSubscription<double>? _volumeListenerSub;
  double? _pendingMobileSystemVolume;
  bool _isApplyingMobileSystemVolume = false;
  double _verticalDragStartY = 0.0;
  double _verticalDragStartValue = 0.0;
  bool _verticalDragIsVolume = false;
  bool _verticalDragIgnored = false;
  int _media3VolumeBoostLevel = 0;

  // Picture in Picture: Android's, and Apple's on iPhone and iPad (round
  // 21; the engine's sample-buffer bridge covers the antenna's software
  // route, ios/Runner/Playback/IosPiPController.swift).
  final _pipService = GetIt.instance<PipService>();
  StreamSubscription<bool>? _pipChangedSub;
  StreamSubscription<String>? _pipActionSub;
  StreamSubscription<bool>? _pipScreenLockSub;
  StreamSubscription<bool>? _pipPlayingSub;
  StreamSubscription<bool>? _pipPossibleSub;
  bool _wasPlayingBeforeScreenLock = false;

  /// iPhone and iPad: the system says this picture can go in the corner,
  /// which draws the toolbar's button.
  bool _pipPossible = false;

  /// iPhone and iPad: the corner window is up.
  bool _inPip = false;

  /// A Full Screen from the window arrives as a restore just before the
  /// window closes; a close within [_pipRestoreWindow] of one is the viewer
  /// coming back, never a close to act on (the keeper's rule,
  /// lib/playback/pip_session_keeper.dart).
  DateTime? _lastPipRestoreAt;
  static const Duration _pipRestoreWindow = Duration(seconds: 5);

  /// iPhone and iPad: the stop for the background, held while the system may
  /// still be putting the picture in the corner
  /// ([LiveTvPlayerScreenTestHooks.pipStartGrace]).
  Timer? _pipBackgroundStopTimer;

  /// Away (round 19): the channel's quality ladder ended under the viewer
  /// and the server then refused to start it again.
  StreamSubscription<AwayLiveRefused>? _awayRefusalSub;

  // Captions the player found inside the video, which the server never lists
  // as subtitle streams. Held here rather than in the manager because they have
  // no stream index to hang off, and the id only means anything to the backend
  // that reported it.
  int? _captionTrackId;
  bool _captionTrackApplied = false;
  StreamSubscription<void>? _tracksChangedSub;
  // "Closed Captions + SDH" and the system caption style, mid-stream too.
  final _phoneCaptions = PhonePlayerCaptions();

  // iPhone and iPad: the channel's Audio list and its Sound row, as the
  // Apple TV's live host keeps them (appletv_livetv_overlay_host_screen.dart,
  // "The Audio list" and "The Sound row").
  bool _audioChoiceApplied = false;
  LiveSoundSession? _liveSound;

  /// Stands in for the live window from a player that reports none.
  final ValueNotifier<LiveWindowInfo?> _noLiveWindow =
      ValueNotifier<LiveWindowInfo?>(null);

  final _overlayFocus = NamedFocusNode(debugLabel: 'live_tv_player_screen.overlayFocus');
  final _tvPlayPauseFocus = NamedFocusNode(debugLabel: 'LiveTvPlayPause');
  final _tvChannelsFocus = NamedFocusNode(debugLabel: 'LiveTvChannels');
  final _tvAudioFocus = NamedFocusNode(debugLabel: 'LiveTvAudio');
  final _tvSubtitleFocus = NamedFocusNode(debugLabel: 'LiveTvSubtitle');
  final _tvBitrateFocus = NamedFocusNode(debugLabel: 'LiveTvBitrate');
  final _tvDetailsFocus = NamedFocusNode(debugLabel: 'LiveTvDetails');
  /// Only ever in the row, and in [_osdFocusOrder], when
  /// [_showsStreamDetailsControl] is true.
  final _tvStreamInfoFocus = NamedFocusNode(debugLabel: 'LiveTvStreamInfo');
  final _tvRecordFocus = NamedFocusNode(debugLabel: 'LiveTvRecord');
  // Index of the currently focused OSD control within _osdFocusOrder. Tracked
  // explicitly so arrow navigation never depends on FocusManager.primaryFocus
  // matching one of these exact nodes.
  int _focusedControlIndex = 0;
  PlayerState get _state => _manager.state;

  @override
  void initState() {
    super.initState();
    RemotePlaybackCommands.register(_onRemoteCommand);
    if (AirPlayRouteButton.offeredHere &&
        GetIt.instance.isRegistered<NativeAirPlayChannel>()) {
      _airPlayEventsSub = GetIt.instance<NativeAirPlayChannel>()
          .airPlayEventStream()
          .listen(_onAirPlayEvent, onError: (_) {});
      // A route that becomes an Apple TV while this screen is up is the
      // viewer sending the picture, sheet open or not.
      if (GetIt.instance.isRegistered<NativeCastChannel>()) {
        unawaited(
          GetIt.instance<NativeCastChannel>().setAirPlayHandOffWanted(true),
        );
      }
    }
    _detailPanelController = AnimationController(
      vsync: this,
      duration: LiveOverlayConstants.expandToStage2,
      reverseDuration: LiveOverlayConstants.collapseToStage1,
    );
    _screensaverController.setPlaybackActive(true);
    _screensaverPlayingSub = _state.playingStream.listen(
      _screensaverController.setPlaybackActive,
    );
    _currentIndex = widget.startIndex;
    _unifiedSearch = UnifiedSearchRepository(_client);
    // Read the guide's teams now, not on the press: a sporting event's record
    // rows are about the two teams playing, and nobody should wait for the
    // network between pressing Record and the sheet appearing.
    unawaited(_unifiedSearch.guideTeams());
    _records = LiveTvRecordRepository(_client, _unifiedSearch);
    // iPhone: follows the phone (the owner's decision 8.2); iPad: never asked.
    // Every other platform still opens locked to landscape.
    if (PlatformDetection.isIOS) {
      _forcedLandscape = PlayerOrientationPolicy.forcesLandscapeOnOpen;
    }
    _applyPlayerDisplayMode();
    _applySubtitleStyle();
    _backendSub = _manager.backendChangedStream.listen((backend) {
      if (!mounted) return;
      _listenForPlayerTrackChanges();
      setState(() {});
    });
    _listenForPlayerTrackChanges();
    AppleTvAccessibility.instance.addListener(_onSystemCaptionsChanged);
    _tvPlayPauseFocus.addListener(_onControlFocusChanged);
    _tvChannelsFocus.addListener(_onControlFocusChanged);
    _tvAudioFocus.addListener(_onControlFocusChanged);
    _tvSubtitleFocus.addListener(_onControlFocusChanged);
    _tvBitrateFocus.addListener(_onControlFocusChanged);
    _tvDetailsFocus.addListener(_onControlFocusChanged);
    _tvStreamInfoFocus.addListener(_onControlFocusChanged);
    _tvRecordFocus.addListener(_onControlFocusChanged);
    _isPaused = !_state.isPlaying;
    _playingSub = _state.playingStream.listen(_onPlayingChanged);
    _failure.addListener(_onFailureChanged);
    _failureFeed.attach();
    if (GetIt.instance.isRegistered<AwayLiveRouter>()) {
      _awayRefusalSub =
          GetIt.instance<AwayLiveRouter>().refusals.listen(_onAwayLiveRefused);
    }
    if (AppTunnelService.enabled) {
      _tunnelPathSub = AppTunnelService.instance.pathChanges.listen(
        _onTunnelPathChanged,
      );
    }
    _shipWatchLayoutSub = ShipWatchVariant.layoutChanges.listen(
      _onShipWatchLayout,
    );
    _playCurrentChannel();
    _scheduleHide();
    _startProgramRefresh();
    TunerRequests.latest.addListener(_onTunerRequest);
    // A question that arrived while this screen was opening.
    WidgetsBinding.instance.addPostFrameCallback((_) => _onTunerRequest());

    WidgetsBinding.instance.addObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.addListener(this);
    }
    if (PlatformDetection.useDesktopUi) {
      unawaited(_syncDesktopFullscreenState());
    }
    if (PlatformDetection.isMobile) {
      _initBrightness();
      _initSystemVolume();
    }
    if (PlatformDetection.isAndroid && !PlatformDetection.isTV) {
      _pipService.enableAutoPiP(true, owner: this);
      _pipChangedSub = _pipService.onPiPChanged.listen(_onPiPChanged);
      _pipActionSub = _pipService.onPiPAction.listen(_onPiPAction);
      _pipScreenLockSub = _pipService.onScreenLock.listen(_onScreenLock);
      _pipPlayingSub = _state.playingStream.listen((playing) {
        _pipService.updatePiPActions(isPlaying: playing);
      });
    }
    if (_stopsLiveInBackground) {
      // iPhone and iPad (round 21). The system starts Picture in Picture by
      // itself when the app leaves the screen with the channel playing
      // (Apple's automatic start from inline); the toolbar's button is the
      // other way in. With the window up the channel is kept, not stopped
      // for the background; the window closing while the app is behind
      // another one is the leaving, and stops it then.
      _pipService.enableAutoPiP(true, owner: this);
      _pipChangedSub = _pipService.onPiPChanged.listen(_onPiPChanged);
      _pipActionSub = _pipService.onPiPAction.listen(_onPiPAction);
      _pipPossible = _pipService.isPipPossible;
      _inPip = _pipService.isInPiP;
      _pipPossibleSub = _pipService.onPipPossible.listen((possible) {
        if (!mounted || possible == _pipPossible) return;
        setState(() => _pipPossible = possible);
      });
    }
  }

  @override
  void dispose() {
    RemotePlaybackCommands.unregister(_onRemoteCommand);
    _stopTunerQuestions();
    _airPlayEventsSub?.cancel();
    if (_airPlayEventsSub != null &&
        GetIt.instance.isRegistered<NativeCastChannel>()) {
      unawaited(
        GetIt.instance<NativeCastChannel>().setAirPlayHandOffWanted(false),
      );
    }
    _screenDisposed = true;
    _awayRefusalSub?.cancel();
    _failureFeed.detach();
    _failure.removeListener(_onFailureChanged);
    _failure.dispose();
    _refusedWatchFocus.dispose();
    _refusedGuideFocus.dispose();
    _screensaverPlayingSub?.cancel();
    _playingSub?.cancel();
    _tunnelPathSub?.cancel();
    _shipWatchLayoutSub?.cancel();
    _roamingTimer?.cancel();
    _liveSound?.dispose();
    _liveSound = null;
    _noLiveWindow.dispose();
    _detailPanelController.dispose();
    _screensaverController.setPlaybackActive(false);
    _hideTimer?.cancel();
    _programRefreshTimer?.cancel();
    _programBoundaryTimer?.cancel();
    _ageTimer?.cancel();
    _recordLockTimer?.cancel();
    _guidePreviewDebounce?.cancel();
    unawaited(_closeGuidePreview());
    _recordRefetchTimer?.cancel();
    _recordResultTimer?.cancel();
    _backendSub?.cancel();
    _tracksChangedSub?.cancel();
    AppleTvAccessibility.instance.removeListener(_onSystemCaptionsChanged);
    WidgetsBinding.instance.removeObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.removeListener(this);
    }
    _volumeOverlayTimer?.cancel();
    _brightnessOverlayTimer?.cancel();
    _pipChangedSub?.cancel();
    _pipActionSub?.cancel();
    _pipScreenLockSub?.cancel();
    _pipPlayingSub?.cancel();
    _pipPossibleSub?.cancel();
    _pipBackgroundStopTimer?.cancel();
    if ((PlatformDetection.isAndroid && !PlatformDetection.isTV) ||
        _stopsLiveInBackground) {
      // On iPhone and iPad this also closes a window still up: leaving the
      // player ends the picture, as on the Apple TV.
      _pipService.enableAutoPiP(false, owner: this);
    }
    if (PlatformDetection.isMobile) {
      _volumeListenerSub?.cancel();
      VolumeController.instance.removeListener();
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
    _tvPlayPauseFocus.removeListener(_onControlFocusChanged);
    _tvChannelsFocus.removeListener(_onControlFocusChanged);
    _tvAudioFocus.removeListener(_onControlFocusChanged);
    _tvSubtitleFocus.removeListener(_onControlFocusChanged);
    _tvBitrateFocus.removeListener(_onControlFocusChanged);
    _tvDetailsFocus.removeListener(_onControlFocusChanged);
    _tvStreamInfoFocus.removeListener(_onControlFocusChanged);
    _tvRecordFocus.removeListener(_onControlFocusChanged);
    _tvRecordFocus.dispose();
    _overlayFocus.dispose();
    _tvPlayPauseFocus.dispose();
    _tvChannelsFocus.dispose();
    _tvAudioFocus.dispose();
    _tvSubtitleFocus.dispose();
    _tvBitrateFocus.dispose();
    _tvDetailsFocus.dispose();
    _tvStreamInfoFocus.dispose();
    if (!_isStopping || _stopFailed) {
      unawaited(
        _manager.stop(userInitiated: false).catchError((Object e) {
          debugPrint('LiveTvPlayerScreen: stop on dispose failed: $e');
        }),
      );
    }
    unawaited(_restoreSystemUiForExit());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    // Android keeps the video rendering when backgrounded so the OS can capture
    // a live frame for auto-PiP. On resume, re-read the system brightness in
    // case it changed while away.
    if (lifecycleState == AppLifecycleState.resumed &&
        PlatformDetection.isMobile) {
      _syncBrightnessFromSystem();
    }
    if (!_stopsLiveInBackground) return;
    switch (lifecycleState) {
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        _stopLiveForBackgroundUnlessPictureInPicture();
      case AppLifecycleState.resumed:
        _pipBackgroundStopTimer?.cancel();
        _pipBackgroundStopTimer = null;
        if (_inPip) {
          // Back in the app with the window still up (its icon, not the
          // window's Full Screen): the picture comes back to this screen,
          // which is still on top, rather than playing on in the corner
          // over a black player. The close that follows is in the
          // foreground, so it stops nothing.
          unawaited(_pipService.stopPiP());
        }
        if (_stoppedForBackground && !_isStopping) {
          _stoppedForBackground = false;
          unawaited(_playCurrentChannel());
        }
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }

  /// The app left the screen. With the corner window up (or about to be:
  /// native said the picture can go in the corner and the system's start
  /// arrives as will-start within the first second) the channel is kept;
  /// otherwise it is stopped as before. The wait is
  /// [LiveTvPlayerScreenTestHooks.pipStartGrace]; a window that does come up
  /// cancels the stop, and a return to the screen cancels it too.
  void _stopLiveForBackgroundUnlessPictureInPicture() {
    if (_stoppedForBackground || _isStopping) return;
    if (_pipActive) return;
    if (!_pipPossible) {
      _stopLiveForBackground();
      return;
    }
    _pipBackgroundStopTimer?.cancel();
    _pipBackgroundStopTimer =
        Timer(LiveTvPlayerScreenTestHooks.pipStartGrace, () {
      _pipBackgroundStopTimer = null;
      if (!mounted || _pipActive) return;
      final lifecycle = WidgetsBinding.instance.lifecycleState;
      if (lifecycle == AppLifecycleState.resumed ||
          lifecycle == AppLifecycleState.inactive) {
        return;
      }
      mtvProbe('MTV-PIP live: no window after leaving, stopping');
      _stopLiveForBackground();
    });
  }

  bool get _pipActive {
    if (_inPip) return true;
    final getIt = GetIt.instance;
    return getIt.isRegistered<PlaybackArbiter>() &&
        getIt<PlaybackArbiter>().pipActive;
  }

  /// iPhone and iPad: the live stream stops when the app goes to the
  /// background (the owner, TODO 2026-10-06) and the channel is tuned again on the
  /// way back.
  ///
  /// Why. The iOS app declares background audio, so a backgrounded phone kept
  /// playing the channel's sound, and with it held the server's live stream
  /// and an antenna tuner, until it was stopped or killed (a killed app is
  /// reaped by Jellyfin in about ten minutes for an antenna channel, never for
  /// an IPTV one). The stop is the ordinary one: Stopped naming the stream,
  /// or one close, so the tuner goes back at once.
  ///
  /// Not on the Apple TV (PlaybackBackgroundStop does its own last-gasp stop
  /// there) and not on Android (auto Picture in Picture keeps the picture
  /// going in the corner). Not while Picture in Picture or a cast plays this
  /// session on: those are the viewer still watching. `inactive` (Control
  /// Centre, a call banner) is not leaving.
  bool get _stopsLiveInBackground =>
      PlatformDetection.isIOS && !PlatformDetection.isTV;

  /// Set when the background stop went out, so the return re-tunes once.
  bool _stoppedForBackground = false;

  void _stopLiveForBackground() {
    if (_stoppedForBackground || _isStopping) return;
    // The channel was given to a recording: there is nothing playing to
    // stop, and setting the flag would tune it again on the way back,
    // taking the tuner from the recording.
    if (_yieldedTo != null) return;
    // The same for a restart the server refused: nothing is playing behind
    // its card, and the return must not ask for the channel by itself or
    // take the card down (review 2026-11-10).
    if (_refusedRestart != null) return;
    if (_pipActive) return;
    final getIt = GetIt.instance;
    if (getIt.isRegistered<CastService>() &&
        getIt<CastService>().activeKind != null) {
      return;
    }
    _stoppedForBackground = true;
    // A start still under way is overtaken by this stop (_playCurrentChannel).
    _startGeneration++;
    // iOS suspends the app a few seconds after it leaves the screen, and the
    // stop is what ends the sound that kept it running: the Stopped report
    // and the stream's close get a background task's time to reach the
    // server (round 11; lib/playback/ios_background_task.dart).
    unawaited(
      IosBackgroundTask.instance
          .run('moontv.live-stop', () => _manager.stop(userInitiated: false))
          .catchError((Object e) {
        debugPrint('LiveTvPlayerScreen: background stop failed: $e');
      }),
    );
  }

  void _onPiPChanged(bool isInPiP) {
    if (!mounted) return;
    final wasInPip = _inPip;
    setState(() => _inPip = isInPiP);
    if (isInPiP) {
      // The window came up: a stop still waiting for it is off.
      _pipBackgroundStopTimer?.cancel();
      _pipBackgroundStopTimer = null;
      mtvProbe('MTV-PIP live: window up');
      return;
    }
    _applyPlayerDisplayMode();
    _showInfo();
    if (!_stopsLiveInBackground || !wasInPip) return;
    // iPhone and iPad: the window closed. From Full Screen, or inside the
    // app, the channel plays on. Closed while the app is behind another one
    // it is the leaving (Close from the window, or the viewer ending it
    // from elsewhere): the channel is stopped as a plain trip to the Home
    // Screen stops it, with the same background task, and tuned again on
    // the way back. On the away path that stop also tells the away service
    // the viewer left (AwayLivePlayerService). Not after a give-up: the
    // tuner is the recording's.
    final restore = _lastPipRestoreAt;
    final restoring =
        restore != null && DateTime.now().difference(restore) < _pipRestoreWindow;
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    final inBackground = lifecycle == AppLifecycleState.paused ||
        lifecycle == AppLifecycleState.hidden ||
        lifecycle == AppLifecycleState.detached;
    mtvProbe('MTV-PIP live: window closed lifecycle=${lifecycle?.name} '
        'restoring=$restoring');
    if (restoring || !inBackground) return;
    _stopLiveForBackground();
  }

  void _onPiPAction(String action) {
    switch (action) {
      case AppleTvPipWire.restore:
        _lastPipRestoreAt = DateTime.now();
      case 'playPause':
        if (_state.isPlaying) {
          _manager.pause();
        } else {
          _manager.resume();
        }
      case 'play':
        _manager.resume();
      case 'pause':
        _manager.pause();
      case 'dismissed':
        final lifecycle = WidgetsBinding.instance.lifecycleState;
        final isForeground =
            lifecycle == AppLifecycleState.resumed ||
            lifecycle == AppLifecycleState.inactive;
        if (isForeground) return;
        _exitPlayback();
    }
  }

  void _onScreenLock(bool locked) {
    if (locked) {
      _wasPlayingBeforeScreenLock = _state.isPlaying;
      if (_wasPlayingBeforeScreenLock) {
        _manager.pause();
      }
    } else if (_wasPlayingBeforeScreenLock) {
      _wasPlayingBeforeScreenLock = false;
      _manager.resume();
    }
  }

  void _initBrightness() {
    final brightness = ScreenBrightnessPlatform.instance;
    Future.microtask(() async {
      try {
        if (PlatformDetection.isIOS) {
          await brightness.setAutoReset(true);
          final current = await brightness.system;
          // Closed while the reading was out: dispose has already run, so
          // a listener started now would never be cancelled and would keep
          // this whole screen alive.
          if (!mounted) return;
          setState(() => _brightnessValue = current);
          _brightnessListenerSub = brightness.onSystemScreenBrightnessChanged
              .listen((value) {
                if (mounted && (value - _brightnessValue).abs() > 0.01) {
                  setState(() => _brightnessValue = value);
                }
              });
        } else {
          await brightness.setAutoReset(false);
          final current = await brightness.application;
          if (!mounted) return;
          setState(() => _brightnessValue = current);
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

  void _initSystemVolume() {
    final vc = VolumeController.instance;
    vc.showSystemUI = false;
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

  Future<void> _setMobileSystemVolume(
    double value, {
    bool syncFromSystem = false,
  }) async {
    final clamped = value.clamp(0.0, 1.0);
    if (mounted && (clamped - _systemVolume).abs() > 0.01) {
      setState(() => _systemVolume = clamped);
    }
    _pendingMobileSystemVolume = clamped;
    if (_isApplyingMobileSystemVolume) return;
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

  Future<void> _setMedia3VolumeBoostLevel(int level) async {
    final backend = _activeMedia3Backend;
    if (backend == null) return;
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

  void _onVerticalDragStart(DragStartDetails details) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    _verticalDragStartY = details.localPosition.dy;
    // Ignore drags that begin in the top edge strip so a swipe there pulls down
    // the system notification shade instead of changing brightness or volume.
    final topInset = MediaQuery.paddingOf(context).top;
    final topDeadZone = topInset > 48.0 ? topInset : 48.0;
    _verticalDragIgnored = _verticalDragStartY < topDeadZone;
    if (_verticalDragIgnored) return;
    _verticalDragIsVolume = details.localPosition.dx > screenWidth / 2;
    if (_verticalDragIsVolume) {
      final includeBoost = _activeMedia3Backend != null;
      _verticalDragStartValue = includeBoost
          ? _systemVolume + (_media3VolumeBoostLevel / 10.0)
          : _systemVolume;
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
    if (_verticalDragIsVolume) {
      unawaited(_setMobileSystemVolume(_systemVolume, syncFromSystem: true));
    }
  }

  Offset _touchCloseStart = Offset.zero;
  Offset _touchCloseTravel = Offset.zero;

  void _onTouchCloseDragStart(DragStartDetails details) {
    _touchCloseStart = details.globalPosition;
    _touchCloseTravel = Offset.zero;
  }

  void _onTouchCloseDragUpdate(DragUpdateDetails details) {
    _touchCloseTravel = details.globalPosition - _touchCloseStart;
  }

  void _onTouchCloseDragEnd(DragEndDetails details) {
    if (TouchPlayerGestures.closesPlayer(
      travel: _touchCloseTravel,
      velocityDy: details.velocity.pixelsPerSecond.dy,
    )) {
      unawaited(_exitPlayback());
    }
  }

  void _onVerticalDragCancel() {
    if (_verticalDragIgnored) return;
    if (_verticalDragIsVolume) {
      unawaited(_setMobileSystemVolume(_systemVolume, syncFromSystem: true));
    }
  }

  Widget _buildVolumeOverlay() {
    final displayVolume = _systemVolume;
    final usingMedia3Boost = _activeMedia3Backend != null;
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
        duration: const Duration(milliseconds: 200),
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
        duration: const Duration(milliseconds: 200),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: AppRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AdaptiveIcon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 10),
          SizedBox(
            height: barHeight,
            width: 4,
            child: ClipRRect(
              borderRadius: AppRadius.circular(2),
              child: Stack(
                children: [
                  const Positioned.fill(
                    child: ColoredBox(color: Colors.white24),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: fillHeight,
                    child: const ColoredBox(color: Colors.white),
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
              style: const TextStyle(
                color: Colors.white,
                fontSize: AppTypography.fontSizeSm,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  GuideChannel get _currentChannel => widget.channels[_currentIndex];

  void _onFailureChanged() {
    if (!mounted) return;
    setState(() {});
  }

  /// Away, the channel's quality ladder ended under the viewer (the server
  /// ended it) and the server then refused to start it again: a recording
  /// wants the tuner, or this profile may not watch it. Nothing is playing
  /// and no start of the viewer's is there to say why, so the server's own
  /// sentence is said here, as the start path says it (round 19,
  /// away_live.dart); the viewer picks another channel.
  ///
  /// Said on the compact card the Apple TV shows for a tuner given to a
  /// recording (the owner 2026-11-09, review decision 4): the sentence, "Watch"
  /// and the channel when asking again may help ([refusalMayRetry]), and the
  /// Guide. The picture behind it is stopped; nothing re-opens it until the
  /// viewer tunes.
  ///
  /// A refusal for another channel is dropped (review 2026-11-10): the
  /// restart was overtaken by the viewer's tune, and its late answer is not
  /// this channel's news.
  void _onAwayLiveRefused(AwayLiveRefused refusal) {
    if (!mounted || _isStopping || _stoppedForBackground) return;
    final refusedChannel = refusal.channelId;
    if (refusedChannel != null &&
        !_sameChannelId(refusedChannel, _currentChannel.id)) {
      mtvProbe('MTV-AWAY late refusal (${refusal.reason}) for a channel the '
          'viewer has left: not said');
      return;
    }
    mtvProbe('MTV-AWAY ladder refused after its end (${refusal.reason}): '
        'card${refusalMayRetry(refusal) ? ' with Watch' : ''}');
    _showRefusedRestart(refusal);
  }

  /// Jellyfin writes an id with or without dashes; both are one channel.
  static bool _sameChannelId(String a, String b) =>
      a.replaceAll('-', '').toLowerCase() ==
      b.replaceAll('-', '').toLowerCase();

  /// Puts the refused restart's card up with [refusal]'s sentence.
  void _showRefusedRestart(AwayLiveRefused refusal) {
    // Its sensors are this stopped stream's; a quiet reopen of theirs would
    // ask for the channel the server just refused.
    _failure.reset();
    setState(() => _refusedRestart = refusal);
    // The bars stand over the card's buttons; a tap brings them back.
    _hideInfo();
  }

  /// Counts tunes, and the stops for the background: a start whose count
  /// has moved on was overtaken, and its failure is not the viewer's news.
  int _startGeneration = 0;

  /// The one quiet second try a failed start gets has been used.
  bool _startRetried = false;

  /// [quiet] is the reconnect's re-tune: the card and its loop stay, and no
  /// snack bar is shown. Returns whether the channel opened.
  ///
  /// "Failed to play" is said only for a start that really failed (round
  /// 10, the owner's first Siri try on the phone 2026-10-31: "Play CALM on Moon
  /// TV" showed "Failed to play CALM! TV" and CALM! then started). Not said:
  /// for a start that was overtaken (a newer tune, or the app leaving the
  /// screen, which stops the stream on its way out: Siri's own sheet over a
  /// cold start does exactly that, and the return tunes again); and not on
  /// the first failure, which gets one quiet second try after
  /// [LiveTvPlayerScreenTestHooks.retryDelay] (a cold start's first open can meet the way home
  /// still coming up). A tune the server refused for capacity is said at
  /// once: asking again cannot free a tuner.
  ///
  /// A tune asked for from the refused restart's card (its Watch, or the
  /// Guide) that the server refuses again puts the card back with the new
  /// sentence, not a snack bar over a stopped picture (review 2026-11-10);
  /// [fromRefusedCard] carries that through the quiet second try.
  Future<bool> _playCurrentChannel({
    bool quiet = false,
    bool retry = false,
    bool fromRefusedCard = false,
  }) async {
    // The viewer's own tune ends a give-up; a quiet reopen never tunes
    // while the channel is the recording's.
    if (quiet && (_yieldedTo != null || _refusedRestart != null)) {
      return false;
    }
    final refusedCardWasUp =
        fromRefusedCard || (!quiet && _refusedRestart != null);
    if (!quiet && (_yieldedTo != null || _refusedRestart != null)) {
      setState(() {
        _yieldedTo = null;
        _yieldWatchIndex = null;
        _refusedRestart = null;
      });
    }
    final generation = ++_startGeneration;
    if (!retry) _startRetried = false;
    _failure.setSourceKind(failureSourceForChannel(_currentChannel));
    if (!quiet) _failure.reset();
    // A channel change starts a new stream, so whatever caption choice is
    // remembered has to be put back once this one reports its own captions.
    _captionTrackApplied = false;
    // And "Closed Captions + SDH" may act once on the new stream.
    _phoneCaptions.newStream();
    final channel = _currentChannel;
    final item = AggregatedItem(
      id: channel.id,
      serverId: _client.baseUrl,
      rawData: channel.rawData,
    );
    final allowDirect = _prefs.get(UserPreferences.liveTvDirectPlayEnabled);
    try {
      await _manager.playItems(
        [item],
        enableDirectPlay: allowDirect,
        enableDirectStream: allowDirect,
        // Keep transcoding available as a fallback so a failed direct-play of
        // the upstream URL recovers to the server transcode instead of erroring.
        enableTranscoding: true,
      );
    } catch (e) {
      if (generation != _startGeneration ||
          _stoppedForBackground ||
          _isStopping) {
        debugPrint('LiveTvPlayerScreen: overtaken start of ${channel.name} '
            'ended ($e); not reported');
        return false;
      }
      // Away, the server said this channel is not to be played now (a
      // recording needs it, or this profile may not watch it): its own
      // sentence, and no second try (round 19, away_live.dart).
      if (e is AwayLiveRefused) {
        if (mounted && !quiet) {
          if (refusedCardWasUp) {
            mtvProbe('MTV-AWAY refused again from the card (${e.reason}): '
                'card${refusalMayRetry(e) ? ' with Watch' : ''}');
            _showRefusedRestart(e);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(e.message)),
            );
          }
        }
        return false;
      }
      if (mounted && !quiet && !_startRetried &&
          e is! LiveStreamCapacityException) {
        _startRetried = true;
        debugPrint('LiveTvPlayerScreen: start of ${channel.name} failed ($e); '
            'one more try in ${LiveTvPlayerScreenTestHooks.retryDelay.inSeconds} s');
        await Future<void>.delayed(LiveTvPlayerScreenTestHooks.retryDelay);
        if (!mounted ||
            generation != _startGeneration ||
            _stoppedForBackground ||
            _isStopping) {
          return false;
        }
        return _playCurrentChannel(
          retry: true,
          fromRefusedCard: refusedCardWasUp,
        );
      }
      if (mounted && !quiet) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).failedToPlayChannel(channel.name),
            ),
          ),
        );
      }
      return false;
    }
    // The "Not for this profile" card is still up over a new stream (a
    // retune after the background, a roam, the quiet retry): its sound is
    // off from the start, not only once the guide has been asked again.
    if (_ageWithheld) unawaited(_manager.backend?.setVolume(0));
    _fetchCurrentProgram();
    return true;
  }

  Future<void> _switchChannel(int newIndex) async {
    if (_isSwitching) return;
    _isSwitching = true;
    try {
      _closeRecordSheet();
      setState(() {
        _currentIndex = newIndex;
        _currentProgram = null;
        _noGuide = false;
        _programBoundaryTimer?.cancel();
        _programBoundaryTimer = null;
        _programInfo = null;
        _channelPrograms = const [];
        _upNext = const [];
        // A new channel is a new question. Leaving the old channel's detail on
        // screen while the new one loads would be a panel that is briefly
        // wrong, so it closes and can be asked for again.
        _programDetailsVisible = false;
        _infoVisible = true;
        // A new stream: its soundtrack list is a new list.
        _audioChoiceApplied = false;
      });
      _syncDetailPanel();
      // The age limit before the first frame, from what is held already.
      if (AgeScopeGuide.instance.filters) {
        final quick = AgeScopeGuide.instance.pictureAt(
          _currentChannel.id,
          DateTime.now(),
          isCalm: _currentChannel.isCalmChannel,
        );
        _setAgeWithheld(quick.withheld, quick.until);
      }
      await _playCurrentChannel();
      _scheduleHide();
    } finally {
      _isSwitching = false;
    }
  }

  Future<void> _fetchCurrentProgram() async {
    await _fetchCurrentProgramItself();
    // The age limit, with what is now known to be on (and once a minute).
    if (mounted) unawaited(_checkAgeScope());
  }

  // --- the age limit (2026-09-28) -------------------------------------------
  //
  // As the Apple TV host does: a profile with a MaxParentalRating sees a plain
  // card, with the sound off, while a programme above it is on. The stream is
  // left alone, so the channel is back when the programme ends. CALM! never.

  bool _ageWithheld = false;
  DateTime? _ageWithheldUntil;
  Timer? _ageTimer;

  Future<void> _checkAgeScope({bool ask = true}) async {
    final scope = AgeScopeGuide.instance;
    if (!scope.filters) return;
    final channel = _currentChannel;
    final now = DateTime.now();
    if (ask) {
      await scope.ensureCovered(now, now.add(const Duration(hours: 4)));
      if (!mounted || _currentChannel.id != channel.id) return;
    }
    // The picture's clock, the one [_currentProgram] was named with.
    final verdict = scope.pictureAt(
      channel.id,
      _guideClock(),
      programme: _currentProgram,
      isCalm: channel.isCalmChannel,
      channelNumber: channel.number,
    );
    _setAgeWithheld(verdict.withheld, verdict.until);
    DateTime? next = verdict.until ?? _currentProgram?.endDate;
    for (final slot in scope.slotsFor(channel.id)) {
      final start = slot.startUtc.toLocal();
      if (start.isAfter(now) && (next == null || start.isBefore(next))) {
        next = start;
      }
    }
    _ageTimer?.cancel();
    if (next != null && next.isAfter(now)) {
      _ageTimer = Timer(
        next.difference(now) + const Duration(seconds: 1),
        () => unawaited(_checkAgeScope(ask: false)),
      );
    }
  }

  void _setAgeWithheld(bool withheld, DateTime? until) {
    if (!mounted) return;
    final changed = withheld != _ageWithheld;
    if (withheld) unawaited(_manager.backend?.setVolume(0));
    if (!changed && until == _ageWithheldUntil) return;
    setState(() {
      _ageWithheld = withheld;
      _ageWithheldUntil = until;
    });
    if (changed && !withheld) unawaited(_manager.backend?.setVolume(100.0));
  }

  Future<void> _fetchCurrentProgramItself() async {
    final channelId = _currentChannel.id;
    try {
      final now = DateTime.now();
      final response = await _client.liveTvApi.getGuide(
        startDate: now.subtract(const Duration(minutes: 30)),
        endDate: now.add(const Duration(hours: 3)),
        channelIds: [channelId],
        fields: 'Overview',
        enableTotalRecordCount: false,
        userId: _client.userId,
      );
      final items = (response['Items'] as List?) ?? [];
      if (!mounted) return;
      if (items.isEmpty) {
        _noteNoGuide(channelId);
        return;
      }
      // LV-6 (BEST-PRACTICES-AUDIT-2026-09-24, batch B12). The minute refresh
      // and a channel change both start fetches, and neither waits for the
      // other: an answer for the channel the viewer has just left would paint
      // its title, timeline and timer over the new one, and Record in that
      // window would act on the old channel's programme.
      if (channelId != _currentChannel.id) return;

      // The response already covers the next three hours on this channel, so
      // the detail panel's block C is a filter over what is in hand -- it
      // never fetches, and never recomputes per frame (spec §4.3 block C).
      final channelPrograms = <GuideProgram>[];
      for (final item in items) {
        final raw = item as Map<String, dynamic>;
        final start = DateTime.tryParse(
          raw['StartDate']?.toString() ?? '',
        )?.toLocal();
        final end = DateTime.tryParse(raw['EndDate']?.toString() ?? '')
            ?.toLocal();
        if (start == null || end == null) continue;
        channelPrograms.add(_guideProgramFrom(raw, channelId, start, end));
      }
      if (channelPrograms.isEmpty) {
        _noteNoGuide(channelId);
        return;
      }
      channelPrograms.sort((a, b) => a.startDate.compareTo(b.startDate));

      // The age limit: a withheld programme is named "Not for this profile",
      // here and in the channel's list, never by its title (2026-09-28).
      final ageScope = AgeScopeGuide.instance;
      if (ageScope.filters) {
        await ageScope.ensureCovered(now, now.add(const Duration(hours: 4)));
        if (!mounted || channelId != _currentChannel.id) return;
        final scoped = ageScope.apply(
          channelPrograms,
          channelId: channelId,
          isCalm: _currentChannel.isCalmChannel,
          channelNumber: _currentChannel.number,
        );
        channelPrograms
          ..clear()
          ..addAll(scoped);
      }
      _showProgrammeOnNow(channelPrograms, channelId);
    } catch (_) {}
  }

  /// The server's answer for [channelId] held no listings. Said only while
  /// that channel is still the one on and nothing from an earlier answer is
  /// on screen; a later answer with listings takes it away
  /// ([_showProgrammeOnNow]).
  void _noteNoGuide(String channelId) {
    if (!mounted || channelId != _currentChannel.id) return;
    if (_noGuide || _currentProgram != null || _channelPrograms.isNotEmpty) {
      return;
    }
    setState(() => _noGuide = true);
  }

  /// The clock the guide is read with: the picture's own while the viewer is
  /// at the live end ([guideClockFor]), so the title changes with the picture
  /// and not a few seconds ahead of it. A player with no live window reads
  /// the wall clock.
  DateTime _guideClock() {
    final now = DateTime.now();
    final window = _transport?.liveWindow.value;
    return guideClockFor(
      now,
      liveWallClockOf(
        now,
        seekableEnd: window?.seekableEnd,
        position: _phonePlayhead,
      ),
    );
  }

  /// Names the programme on now from [programs] (sorted, already age-scoped)
  /// by the one rule ([programmeOnAt]) and arms [_programBoundaryTimer] for
  /// the instant that answer next changes ([nextProgrammeChange]), as the
  /// Apple TV overlay host does. CALM! runs programmes of two to ten minutes
  /// back to back; waiting for the once-a-minute fetch named one for up to a
  /// minute after it had ended. Nothing on is nothing: the bar shows the
  /// channel, never a programme that has ended.
  void _showProgrammeOnNow(List<GuideProgram> programs, String channelId) {
    if (!mounted || channelId != _currentChannel.id) return;
    final at = _guideClock();
    final current = programmeOnAt(programs, at);
    setState(() {
      _currentProgram = current;
      _noGuide = false;
      _channelPrograms = programs;
      _upNext = upNextOnChannel(programs, at);
      // `TimerId` / `SeriesTimerId` ride along on the guide DTO, so the
      // record glyph and the sheet's rows both come from the fetch that is
      // already happening every minute -- no extra call.
      _programInfo = current == null
          ? null
          : _withSkipReason(LiveProgramInfo.fromGuideProgram(
              current,
              channel: _currentChannel,
            ));
    });
    _programBoundaryTimer?.cancel();
    _programBoundaryTimer = null;
    final change = nextProgrammeChange(programs, at);
    if (change == null) return;
    // As far ahead as the guide clock is behind the wall clock, and a moment
    // more so the re-read lands inside the next programme.
    final wait = change.difference(at) + const Duration(milliseconds: 300);
    _programBoundaryTimer = Timer(wait, () {
      _programBoundaryTimer = null;
      if (!mounted || _screenDisposed) return;
      if (_currentChannel.id != channelId) return;
      _showProgrammeOnNow(_channelPrograms, channelId);
      // What is on decides the age limit too.
      unawaited(_checkAgeScope(ask: false));
    });
  }

  /// [info] with the reason it will not record when its series rule skips
  /// it, read once per rule (series_skip_fill.dart); the line arrives with
  /// a rebuild when the rule's bookings had not been read yet.
  LiveProgramInfo _withSkipReason(LiveProgramInfo info) => fillSeriesSkipReason(
        info,
        client: _client,
        formatTime: _formatTime,
        onReason: (programId, reason) {
          final now = _programInfo;
          if (!mounted || now == null || now.programId != programId) return;
          if (!now.isSkippedBySeries) return;
          setState(() => _programInfo = now.copyWith(skipReason: reason));
        },
      );

  /// One parse for both the current programme and the channel window behind
  /// block C, so the two can never disagree about the same DTO.
  static GuideProgram _guideProgramFrom(
    Map<String, dynamic> raw,
    String channelId,
    DateTime start,
    DateTime end,
  ) {
    return GuideProgram(
      id: raw['Id']?.toString() ?? '',
      channelId: channelId,
      name: raw['Name']?.toString() ?? '',
      startDate: start,
      endDate: end,
      overview: raw['Overview'] as String?,
      episodeTitle: raw['EpisodeTitle'] as String?,
      isMovie: raw['IsMovie'] == true,
      isSeries: raw['IsSeries'] == true,
      isSports: raw['IsSports'] == true,
      isNews: raw['IsNews'] == true,
      isKids: raw['IsKids'] == true,
      isPremiere: raw['IsPremiere'] == true,
      hasTimer: raw['TimerId'] != null,
      rawData: raw,
    );
  }

  void _startProgramRefresh() {
    _programRefreshTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _fetchCurrentProgram(),
    );
  }

  // ---------------------------------------------------------------------
  // Record control and record sheet (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §5)
  //
  // Same rows, same order and same wording as the tvOS overlay: both build
  // them with [buildRecordSheetOptions] and run them through
  // [LiveTvRecordRepository], so neither the labels nor the calls can drift.
  // The sheet is a sibling in the player's own Stack, so opening it neither
  // pushes a route nor rebuilds the video surface -- playback keeps running.
  // ---------------------------------------------------------------------

  Future<void> _openRecordSheet() async {
    final program = _currentProgram;
    final info = _programInfo;
    if (program == null || info == null || _recordSheetOptions != null) return;
    // Nothing to record under the age card (2026-09-28).
    if (_ageWithheld) return;
    // CALM! TV is never recorded (the owner, 2026-10-04).
    if (_currentChannel.isCalmChannel) return;
    _showInfo();
    var canStop = true;
    if (info.hasSeriesTimer) {
      // Deleting a series timer that shares its title with another live one
      // cascades onto that other timer; withhold "Stop" unless it is provably
      // the only rule with this name.
      canStop = await _records.canStopEveryEpisode(program);
      if (!mounted) return;
    }
    // On a game the rows are about the two teams, never about the listing's
    // title, which in this guide is only ever the sport.
    final fixture = info.isSports
        ? readSportsFixture(
            programName: info.name,
            episodeTitle: info.episodeTitle,
            overview: info.overview,
            isSports: true,
            teams: await _unifiedSearch.guideTeams(),
          )
        : null;
    if (!mounted) return;
    final options = buildRecordSheetOptions(
      info,
      nowLocal: DateTime.now(),
      formatTime: _formatTime,
      canStopSeries: canStop,
      standingRulesAvailable: _unifiedSearch.isAvailable,
      teams: fixture?.teams ?? const [],
    );
    if (options.isEmpty || !mounted) return;
    setState(() => _recordSheetOptions = options);
    _syncDetailPanel();
  }

  void _closeRecordSheet() {
    if (_recordSheetOptions == null) return;
    setState(() => _recordSheetOptions = null);
    _syncDetailPanel();
    _scheduleHide();
    // The sheet's rows own focus while it is up and their nodes go away with
    // it; hand focus back explicitly so the player keeps seeing keys.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (PlatformDetection.isTV && _infoVisible && _programInfo != null) {
        _tvRecordFocus.requestFocus();
      } else {
        _overlayFocus.requestFocus();
      }
    });
  }

  Future<void> _onRecordSheetSelect(RecordSheetOption option) async {
    final program = _currentProgram;
    if (program == null || _recordSheetBusy) return;
    // Rows that only move the viewer, or deliberately do nothing. None of them
    // sends a request, so none of them takes the busy lock or reports a result.
    if (option.row == RecordSheetRow.leaveItRecording) {
      // The way back out of a press that was a mistake. It really does nothing
      // at all, which is the point: the row above it is destructive and holds
      // focus.
      _closeRecordSheet();
      return;
    }
    if (option.row == RecordSheetRow.moreOptions) {
      // The one door into the one options screen. Playback continues
      // underneath and Back returns to it, exactly as the manager push does.
      _closeRecordSheet();
      unawaited(openRecordingOptions(context, title: program.name));
      return;
    }
    if (option.row == RecordSheetRow.manageWatchFor) {
      // Actually go there. This used to close the sheet and print a sentence
      // telling the viewer to open the manager themselves, which is a dead end
      // -- the sheet could create rules but never reach the ones you already
      // have. Recordings is a top-level destination now, so this is a normal
      // push; playback continues underneath and Back returns to it.
      _closeRecordSheet();
      unawaited(context.push(Destinations.liveTvRecordings));
      return;
    }

    setState(() => _recordSheetBusy = true);
    RecordActionResult result;
    try {
      result = switch (option.row) {
        RecordSheetRow.recordThisShowing =>
          await _records.recordThisShowing(program, channel: _currentChannel),
        RecordSheetRow.dontRecordThisShowing =>
          await _records.dontRecordThisShowing(program),
        RecordSheetRow.keepRecordingIfLong =>
          await _records.keepRecordingIfItRunsLong(program),
        RecordSheetRow.recordEveryEpisode =>
          await _records.recordEveryEpisode(program, channel: _currentChannel),
        RecordSheetRow.stopEveryEpisode =>
          await _records.stopEveryEpisode(program),
        RecordSheetRow.watchForAnywhere =>
          await _records.watchForAnywhere(program.name),
        RecordSheetRow.watchForTeam => await _records.watchForTeam(
            teamName: option.teamName ?? '',
            league: option.teamLeague,
            category: option.teamCategory,
          ),
        // Handled above and returned from; listed so the switch stays
        // exhaustive and a new row cannot be added without a decision.
        RecordSheetRow.manageWatchFor ||
        RecordSheetRow.moreOptions ||
        RecordSheetRow.leaveItRecording =>
          RecordActionResult.failedRecorderSilent,
      };
    } finally {
      if (mounted) setState(() => _recordSheetBusy = false);
    }
    if (!mounted) return;

    if (result.ok && option.createsStandingRule) {
      // The server has no idempotency: a second press inside the lockout
      // creates a second rule (spec §5.4).
      _recordLockedRows
        ..add(RecordSheetRow.recordEveryEpisode)
        ..add(RecordSheetRow.watchForAnywhere)
        ..add(RecordSheetRow.watchForTeam);
      _recordLockTimer?.cancel();
      _recordLockTimer = Timer(LiveOverlayConstants.doublePressLockout, () {
        if (mounted) setState(_recordLockedRows.clear);
      });
    }

    _closeRecordSheet();
    // The server's own sentence, verbatim, never summarised (spec §5.3); a
    // team row that said a sport names it again (recordSheetResultMessage).
    _showRecordResultMessage(
      recordSheetResultMessage(option, result, AppLocalizations.of(context)),
    );
    if (result.ok) _applyRecordResult(option, result);
  }

  /// Flips the glyph straight away so the press has an answer; the server is
  /// still the truth, so the program is re-read a few seconds later.
  void _applyRecordResult(RecordSheetOption option, RecordActionResult result) {
    final info = _programInfo;
    if (info == null) return;
    setState(() {
      switch (option.row) {
        case RecordSheetRow.recordThisShowing:
          _programInfo =
              info.copyWith(timerId: 'pending', ruleCoverage: result.coverage);
        case RecordSheetRow.dontRecordThisShowing:
          _programInfo = info.copyWith(clearTimer: true);
        case RecordSheetRow.recordEveryEpisode:
          // The rule books this showing too, so it takes the series mark
          // straight away (a booking the app knows of); the re-read below
          // takes it off again if the rule skips this one.
          _programInfo = info.copyWith(
            seriesTimerId: result.seriesRuleId ?? 'pending',
            timerId: info.hasTimer ? null : 'pending',
            ruleCoverage: result.coverage,
          );
        case RecordSheetRow.stopEveryEpisode:
          _programInfo = info.copyWith(clearSeriesTimer: true);
        case RecordSheetRow.watchForAnywhere:
        case RecordSheetRow.watchForTeam:
        case RecordSheetRow.manageWatchFor:
        case RecordSheetRow.moreOptions:
        case RecordSheetRow.leaveItRecording:
        // The timer is still there and still recording; only its end moved,
        // and the glyph already says "recording".
        case RecordSheetRow.keepRecordingIfLong:
          break;
      }
    });
    // Whatever was read about a rule's bookings is stale now.
    SeriesSkipCache.instance.invalidate();
    _recordRefetchTimer?.cancel();
    _recordRefetchTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) unawaited(_fetchCurrentProgram());
    });
  }

  void _showRecordResultMessage(String message) {
    _recordResultTimer?.cancel();
    setState(() => _recordResultMessage = message);
    _showInfo();
    // Heard, and held longer, under VoiceOver (audit G2; see timeBoxedHold).
    announceToScreenReader(context, message);
    _recordResultTimer = Timer(
        timeBoxedHold(context, LiveOverlayConstants.resultMessageHold), () {
      if (!mounted) return;
      setState(() => _recordResultMessage = null);
      _scheduleHide();
    });
  }

  // ---------------------------------------------------------------------
  // Programme detail panel (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.3 blocks A-D)
  //
  // Two ways in, one panel. Pausing opens it, because pausing left nothing to
  // read and the OSD now stays up while paused (see [_scheduleHide]). The info
  // control opens it too, because "what am I watching" is the question that
  // button is actually asked; it used to answer with codecs and container,
  // which is diagnostics, not television. That path also turns on the panel's
  // "what is on now" header.
  //
  // Either way it is the same programme detail the tvOS stage-2 panel shows,
  // laid out for a resizable desktop window instead of the fixed 1920x1080
  // canvas, and every string comes from [LiveProgramInfo] so the two surfaces
  // cannot disagree.
  // ---------------------------------------------------------------------

  /// Either reason to be reading: playback stopped, or the viewer asked. The
  /// record sheet still wins, because it is the thing being acted on.
  bool get _shouldShowDetailPanel =>
      (_isPaused || _programDetailsVisible) &&
      _programInfo != null &&
      _recordSheetOptions == null;

  /// Whether the technical stream inspector has a control in the row.
  ///
  /// Read in exactly two places -- here for [_osdFocusOrder] and again in
  /// [_buildPlaybackControlsRow] -- so the drawn row and the arrow order can
  /// never disagree about whether the control is there.
  ///
  /// It is gated on the diagnostics preference rather than deleted: the panel
  /// is genuinely useful when a stream misbehaves, and this project has
  /// needed it. Settings -> Diagnostics & Logging -> "Enable diagnostic
  /// logging" is a place someone who knows to look will look, and turning it
  /// on puts a real focusable control in the row, reachable by remote,
  /// keyboard and pointer alike. Shift+I opens the same panel from a keyboard
  /// whether or not the preference is on.
  bool get _showsStreamDetailsControl =>
      _prefs.get(UserPreferences.diagnosticLoggingEnabled);

  /// Opens or closes the programme detail panel. The info control, the i key
  /// and a remote's info key all land here, so all three agree.
  void _toggleProgramDetails() {
    if (_programDetailsVisible) {
      _hideProgramDetails();
    } else {
      _showProgramDetails();
    }
  }

  void _showProgramDetails() {
    if (_programInfo == null) {
      // No guide data for this channel yet. A press that does nothing at all
      // reads as a broken button, so bring the OSD up: the channel and the
      // clock are on it, which is as much as is actually known.
      _showInfo();
      return;
    }
    setState(() {
      _programDetailsVisible = true;
      // Recomputed on entry, never per frame (spec §4.6), the same way the
      // pause path does it.
      _upNext = upNextOnChannel(_channelPrograms, _guideClock());
      _infoVisible = true;
    });
    _syncDetailPanel();
    // The panel is pinned open by _isOverlayInteractionActive, so this call
    // re-arms the five second timer without it being able to fire underneath
    // the thing the viewer just opened.
    _scheduleHide();
  }

  void _hideProgramDetails() {
    if (!_programDetailsVisible) return;
    setState(() => _programDetailsVisible = false);
    _syncDetailPanel();
    _scheduleHide();
  }

  void _onPlayingChanged(bool playing) {
    if (!mounted) return;
    final paused = !playing;
    if (paused == _isPaused) return;
    setState(() {
      _isPaused = paused;
      if (paused) {
        // Computed once on entry, never per frame (spec §4.6).
        _upNext = upNextOnChannel(_channelPrograms, _guideClock());
        // Pausing is a request to read something; if the OSD had already
        // hidden itself, bring it back rather than making the viewer hunt for
        // it. Focus is deliberately left where it is.
        _infoVisible = true;
      }
    });
    _syncDetailPanel();
    _scheduleHide();
  }

  void _syncDetailPanel() {
    if (!mounted) return;
    // Spec §4.6: OS "Reduce Motion" replaces the grow/collapse with a short
    // crossfade.
    final reduceMotion = systemReduceMotion(context);
    _detailPanelController.duration = reduceMotion
        ? LiveOverlayConstants.reduceMotionCrossfade
        : LiveOverlayConstants.expandToStage2;
    _detailPanelController.reverseDuration = reduceMotion
        ? LiveOverlayConstants.reduceMotionCrossfade
        : LiveOverlayConstants.collapseToStage1;
    if (_shouldShowDetailPanel) {
      _detailPanelController.forward();
    } else {
      _detailPanelController.reverse();
    }
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = null;
    // H9: no timer while VoiceOver or Switch Control runs; a tap on the
    // picture still hides the controls.
    final hideDelay = TouchPlayerChrome.autoHideDelay(
      accessibleNavigation: TouchPlayerChrome.accessibleNavigationNow(context),
      touch: PlatformDetection.useMobileUi,
    );
    if (hideDelay == null) return;
    _hideTimer = Timer(hideDelay, () {
      if (!mounted) return;
      if (TouchPlayerChrome.accessibleNavigationNow(context)) return;
      if (_isOverlayInteractionActive) {
        _scheduleHide();
        return;
      }
      // Paused means the viewer stopped to read something. Hiding the
      // programme info out from under them is the opposite of helpful, and
      // TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.4 is explicit: the status bar never
      // auto-hides while paused. Defer instead of cancelling so it hides
      // normally once playback resumes.
      if (!_state.isPlaying) {
        _scheduleHide();
        return;
      }
      setState(() => _infoVisible = false);
      if (PlatformDetection.isTV) {
        _overlayFocus.requestFocus();
      }
    });
  }

  /// OSD controls in visual order. Audio/subtitle only participate when their
  /// buttons are shown, so arrow navigation never lands on a hidden control.
  List<FocusNode> get _osdFocusOrder => [
        _tvPlayPauseFocus,
        // Must match _buildPlaybackControlsRow exactly, or arrow navigation
        // stops on a button that is not drawn.
        if (_programInfo != null &&
            !_currentChannel.isCalmChannel &&
            _prefs.get(UserPreferences.liveTvShowRecordControl))
          _tvRecordFocus,
        _tvChannelsFocus,
        if (_streamsOfType('Audio').length > 1) _tvAudioFocus,
        if (_hasSubtitleChoices) _tvSubtitleFocus,
        if (!_qualityChoiceIsPointless) _tvBitrateFocus,
        _tvDetailsFocus,
        if (_showsStreamDetailsControl) _tvStreamInfoFocus,
      ];

  bool get _isOverlayInteractionActive {
    if (_isGuidePickerOpen) return true;
    // The record sheet and the sentence it leaves behind both pin the OSD
    // open; the auto-hide must never pull the controls out from under them.
    if (_recordSheetOptions != null) return true;
    if (_recordResultMessage != null) return true;
    // The five second auto-hide must not pull the programme detail out from
    // under someone who is reading it. Deferred, not cancelled: closing the
    // panel lets the next tick hide the OSD normally.
    if (_programDetailsVisible) return true;
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return true;
    return false;
  }

  void _onControlFocusChanged() {
    if (!mounted || !PlatformDetection.isTV) return;
    final order = _osdFocusOrder;
    final focused = order.indexWhere((node) => node.hasFocus);
    if (focused >= 0) {
      _focusedControlIndex = focused;
      if (!_infoVisible) {
        setState(() => _infoVisible = true);
      }
      _scheduleHide();
    }
  }

  bool get _isBackNavigationSuppressed {
    final until = _suppressBackUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  void _suppressBackNavigation([
    Duration duration = const Duration(milliseconds: 700),
  ]) {
    _suppressBackUntil = DateTime.now().add(duration);
  }

  void _showInfo() {
    setState(() => _infoVisible = true);
    if (PlatformDetection.isTV) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_infoVisible || _isOverlayInteractionActive) return;
        _tvPlayPauseFocus.requestFocus();
      });
    }
    _scheduleHide();
  }

  void _hideInfo() {
    _hideTimer?.cancel();
    if (_infoVisible || _programDetailsVisible) {
      setState(() {
        _infoVisible = false;
        // The panel lives inside the bottom overlay, so it cannot outlive it.
        _programDetailsVisible = false;
      });
      _syncDetailPanel();
    }
    // Move focus off the OSD controls so it doesn't immediately re-pin itself
    // (a focused control keeps the OSD visible via _onControlFocusChanged).
    if (PlatformDetection.isTV) {
      _overlayFocus.requestFocus();
    }
  }

  void _toggleInfo() {
    if (_infoVisible) {
      _hideInfo();
    } else {
      _showInfo();
    }
  }

  /// Jellyfin's remote Stop, Pause and Unpause (round 12,
  /// [RemotePlaybackCommands]): Stop leaves as Back does ([_exitPlayback]),
  /// Pause and Unpause are the viewer's own.
  Future<bool> _onRemoteCommand(RemotePlaybackCommand command) async {
    if (!mounted || _isStopping) return false;
    switch (command) {
      case RemotePlaybackCommand.stop:
        await _exitPlayback();
      case RemotePlaybackCommand.pause:
        if (_state.isPlaying) await _manager.pause();
      case RemotePlaybackCommand.unpause:
        if (!_state.isPlaying) await _manager.resume();
      case RemotePlaybackCommand.playPause:
        _state.isPlaying ? await _manager.pause() : await _manager.resume();
    }
    return true;
  }

  void _togglePlayback() {
    _state.isPlaying ? _manager.pause() : _manager.resume();
    _scheduleHide();
  }

  void _toggleOrientationLock() {
    setState(() => _forcedLandscape = !_forcedLandscape);
    _applyPlayerDisplayMode();
  }

  void _applyPlayerDisplayMode() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    if (_forcedLandscape && !PlatformDetection.isTV) {
      unawaited(PlayerOrientationPolicy.request([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]));
      return;
    }

    unawaited(PlayerOrientationPolicy.request([]));
  }

  Future<void> _applyGuideDisplayMode() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    await PlayerOrientationPolicy.request([]);
  }

  /// The technical stream inspector: video and audio streams, codecs,
  /// container, play method. Diagnostics, not viewing, so it no longer sits on
  /// the info control ([_showsStreamDetailsControl] says where it went).
  void _showStreamDetails() {
    final l10n = AppLocalizations.of(context);
    final streamInfoSections = _buildLiveTvStreamInfoSections();
    unawaited(
      showStreamInfoDialog(
        context: context,
        title: l10n.playbackInformation,
        streamInfoSections: streamInfoSections,
      ),
    );
    _showInfo();
  }

  bool get _hasSubtitleChoices =>
      _streamsOfType('Subtitle').isNotEmpty || _captionTracks.isNotEmpty;

  List<EmbeddedCaptionTrack> get _captionTracks =>
      _manager.backend?.embeddedCaptionTracks ?? const [];

  void _listenForPlayerTrackChanges() {
    _tracksChangedSub?.cancel();
    _tracksChangedSub = _manager.backend?.tracksChangedStream.listen(
      (_) => _onPlayerTracksChanged(),
    );
  }

  /// Rebuilds the controls once the player reports what it found, and puts a
  /// caption choice back after a channel change, which starts a new stream and
  /// drops every track selection with it.
  void _onPlayerTracksChanged() {
    if (!mounted) return;
    if (_phoneControls) {
      _applyRememberedAudioChoice();
      _syncLiveSound();
    }
    final tracks = _captionTracks;
    if (tracks.isEmpty) {
      _captionTrackApplied = false;
    } else if (!_captionTrackApplied &&
        tracks.any((track) => track.id == _captionTrackId)) {
      _captionTrackApplied = true;
      unawaited(_manager.backend?.setEmbeddedCaptionTrack(_captionTrackId!));
    } else {
      _honourCaptionsAlwaysOn(tracks);
    }
    setState(() {});
  }

  /// "Closed Captions + SDH" on the phone: the first captions found inside the
  /// picture go on, once per channel, never over the viewer's own choice
  /// ([PhonePlayerCaptions]).
  void _honourCaptionsAlwaysOn(List<EmbeddedCaptionTrack> tracks) {
    final id = _phoneCaptions.trackToTurnOn(
      tracks: tracks,
      hasSubtitleStreams: subtitleStreamsBlockCaptionsAlwaysOn(
        _streamsOfType('Subtitle'),
      ),
      captionAlreadyChosen: _captionTrackId != null,
      followSystem: _prefs.get(UserPreferences.subtitlesFollowSystemStyle),
      itemId: _currentChannel.id,
    );
    if (id == null) return;
    _captionTrackId = id;
    _captionTrackApplied = true;
    unawaited(_manager.backend?.setEmbeddedCaptionTrack(id));
  }

  /// The system's Subtitles and Captioning settings changed mid-stream: the
  /// engine gets the new look now, not on the next channel.
  void _onSystemCaptionsChanged() {
    if (!mounted || !_phoneCaptions.styleChanged()) return;
    _applySubtitleStyle();
    _honourCaptionsAlwaysOn(_captionTracks);
    setState(() {});
  }

  /// The server's streams of [type] for this channel. Subtitles: only those
  /// offered, the languages chosen in Settings, subtitles of no known
  /// language and the one on now (subtitle_language_filter.dart), so every
  /// list and row count here agrees.
  List<Map<String, dynamic>> _streamsOfType(String type) {
    final streams = (_manager.currentResolution?.mediaStreams ??
            const <Map<String, dynamic>>[])
        .where((s) => s['Type'] == type)
        .toList();
    if (type != 'Subtitle') return streams;
    return visibleSubtitleStreams(
      streams,
      keepIndex: _manager.subtitleStreamIndex,
    );
  }

  String _streamLabel(Map<String, dynamic> stream, String fallback) {
    final display = stream['DisplayTitle'] as String? ?? '';
    if (display.isNotEmpty) return display;
    final title = stream['Title'] as String? ?? '';
    if (title.isNotEmpty) return title;
    final language = stream['Language'] as String? ?? '';
    if (language.isNotEmpty) return language;
    return fallback;
  }

  void _showAudioSelector() {
    if (_phoneControls) {
      unawaited(_showPhoneAudioSheet());
      _showInfo();
      return;
    }
    final l10n = AppLocalizations.of(context);
    final streams = _streamsOfType('Audio');
    if (streams.isEmpty) return;

    final currentIndex = _manager.audioStreamIndex ??
        (streams.firstWhere(
          (s) => s['IsDefault'] == true,
          orElse: () => streams.first,
        )['Index'] as int?);
    final selected =
        streams.indexWhere((s) => s['Index'] == currentIndex);

    final options = <TrackOption>[];
    for (var i = 0; i < streams.length; i++) {
      final details = [
        (streams[i]['Codec'] as String? ?? '').toUpperCase(),
        streams[i]['ChannelLayout'] as String? ?? '',
      ].where((s) => s.isNotEmpty).join(' • ');
      options.add(TrackOption(
        label: _streamLabel(streams[i], '${l10n.audioTrack} ${i + 1}'),
        subtitle: details.isEmpty ? null : details,
      ));
    }

    unawaited(() async {
      final result = await TrackSelectorDialog.show(
        context,
        title: l10n.audioTrack,
        options: options,
        selectedIndex: selected >= 0 ? selected : null,
      );
      _suppressBackNavigation();
      if (result == null || !mounted) return;
      final index = streams[result]['Index'] as int?;
      if (index != null) unawaited(_manager.changeAudioTrack(index));
    }());
    _showInfo();
  }

  void _showSubtitleSelector() {
    if (_phoneControls) {
      unawaited(_showPhoneSubtitleSheet());
      _showInfo();
      return;
    }
    final l10n = AppLocalizations.of(context);
    final streams = _streamsOfType('Subtitle');
    final captions = _captionTracks;

    final current = _manager.subtitleStreamIndex;
    final selectedStream = current == null || current < 0
        ? -1
        : streams.indexWhere((s) => s['Index'] == current);
    final selectedCaption = captions.indexWhere(
      (track) => track.id == _captionTrackId,
    );

    final options = <TrackOption>[TrackOption(label: l10n.off)];
    for (var i = 0; i < streams.length; i++) {
      final codec = (streams[i]['Codec'] as String? ?? '').toUpperCase();
      options.add(TrackOption(
        label: SubtitleLanguages.isUnknown(streams[i])
            ? unknownLanguageSubtitleLabel(streams[i], l10n)
            : _streamLabel(streams[i], '${l10n.subtitleTrack} ${i + 1}'),
        subtitle: codec.isEmpty ? null : codec,
      ));
    }
    for (final track in captions) {
      options.add(TrackOption(
        label: track.label,
        subtitle: track.language ?? l10n.embedded,
      ));
    }

    unawaited(() async {
      final result = await TrackSelectorDialog.show(
        context,
        title: l10n.subtitleTrack,
        options: options,
        selectedIndex: subtitleMenuSelectedRow(
          streamPosition: selectedStream,
          captionPosition: selectedCaption,
          streamCount: streams.length,
        ),
      );
      _suppressBackNavigation();
      if (result == null || !mounted) return;
      _phoneCaptions.viewerChose(_currentChannel.id);

      final target = subtitleMenuRowTarget(
        row: result,
        streamCount: streams.length,
        captionCount: captions.length,
      );
      _captionTrackId = null;
      _captionTrackApplied = false;

      final captionPosition = target.captionPosition;
      if (captionPosition != null) {
        final track = captions[captionPosition];
        _captionTrackId = track.id;
        _captionTrackApplied = true;
        unawaited(_manager.backend?.setEmbeddedCaptionTrack(track.id));
        return;
      }

      final streamPosition = target.streamPosition;
      if (streamPosition == null) {
        unawaited(_manager.disableSubtitles());
        return;
      }
      final index = streams[streamPosition]['Index'] as int?;
      if (index != null) unawaited(_manager.changeSubtitleTrack(index));
    }());
    _showInfo();
  }

  /// A channel read straight from the house (Ship Watch in the device's
  /// palette) is one address at every size: a quality choice could change
  /// nothing, so the list is not offered (review of 7abd3c90d, 2026-12-03;
  /// the TV's menu is hidden the same way in TvQualityMenu.offeredFor).
  bool get _qualityChoiceIsPointless =>
      _manager.currentResolution?.houseLiveStream ?? false;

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
      // iPhone and iPad: the player's own sheet, as Subtitles and Audio open
      // (round 12: one look for every list the player raises).
      if (_phoneControls) _hideTimer?.cancel();
      final result = _phoneControls
          ? await showPhoneTrackSheet(
              context,
              title: l10n.videoQualityTitle,
              options: trackOptions,
              selectedIndex: currentIdx >= 0 ? currentIdx : null,
            )
          : await TrackSelectorDialog.show(
              context,
              title: l10n.videoQualityTitle,
              options: trackOptions,
              selectedIndex: currentIdx >= 0 ? currentIdx : null,
            );
      _suppressBackNavigation();
      if (_phoneControls && mounted) _scheduleHide();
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
    }());
    _showInfo();
  }

  List<Map<String, dynamic>> _buildLiveTvStreamInfoSections() {
    final l10n = AppLocalizations.of(context);
    final resolution = _manager.currentResolution;
    final streamPlayMethod = resolution?.playMethod;
    final playMethod = playbackMethodLabel(
      l10n: l10n,
      playMethod: streamPlayMethod,
      transcodingReasons: resolution?.transcodingReasons ?? const <String>[],
    );
    final backendLabel = _activeMedia3Backend != null
        ? 'Media3 (ExoPlayer)'
        : 'Media Kit (MPV)';
    final channelLabel = _currentChannel.number == null
        ? _currentChannel.name
        : '${_currentChannel.number} ${_currentChannel.name}';
    final duration = _state.duration;
    final durationLabel = duration > Duration.zero
        ? formatPlaybackDuration(duration)
        : l10n.liveControlLive;
    final streams = resolution?.mediaStreams ?? const <Map<String, dynamic>>[];

    Map<String, dynamic>? pickStream(String type, int? preferredIndex) {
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

    final videoStream = streams.where((s) => s['Type'] == 'Video').firstOrNull;
    final audioStream = pickStream('Audio', _manager.audioStreamIndex);
    final subtitleStream = _manager.subtitleStreamIndex == -1
        ? null
        : pickStream('Subtitle', _manager.subtitleStreamIndex);

    Map<String, dynamic> row(String label, String value, {bool highlight = false}) {
      return {'label': label, 'value': value, 'highlight': highlight};
    }

    final sections = <Map<String, dynamic>>[];

    void addSection(String title, List<Map<String, dynamic>> rows) {
      if (rows.isEmpty) return;
      sections.add({'title': title, 'rows': rows});
    }

    final playbackRows = <Map<String, dynamic>>[
      row(l10n.streamInfoChannel, channelLabel, highlight: true),
      if (_currentProgram?.name.isNotEmpty == true)
        row(l10n.streamInfoProgram, _currentProgram!.name),
      row(l10n.playMethod, playMethod, highlight: true),
      if (resolution != null &&
          streamPlayMethod == StreamPlayMethod.transcode &&
          resolution.transcodingReasons.isNotEmpty)
        row(
          l10n.transcodeReasons,
          resolution.transcodingReasons
              .map((r) => r.replaceAllMapped(RegExp(r'(?<=[a-z])(?=[A-Z])'), (_) => ' '))
              .join(', '),
        ),
      row(l10n.player, backendLabel),
      row(
        l10n.container,
        (() {
          final container = (resolution?.container ?? '').trim().toUpperCase();
          return container.isEmpty ? l10n.unknown : container;
        })(),
      ),
      // Away (round 19): whether the player changes size by itself.
      if (resolution != null)
        row(
          l10n.streamInfoQualityChanges,
          resolution.liveLadder
              ? l10n.streamInfoSmoothQualityChanges
              : l10n.streamInfoUsual,
        ),
      row(l10n.streamInfoPlaying, _state.isPlaying ? l10n.yes : l10n.no),
      row(l10n.streamInfoBuffering, _state.isBuffering ? l10n.yes : l10n.no),
      row(l10n.position, formatPlaybackDuration(_state.position)),
      row(l10n.streamInfoDuration, durationLabel),
    ];
    addSection(l10n.playback, playbackRows);

    if (videoStream != null) {
      final fps = videoStream['RealFrameRate'] as num?;
      final width = videoStream['Width'];
      final height = videoStream['Height'];
      final videoRows = <Map<String, dynamic>>[
        row(
          l10n.resolution,
          '${width ?? '?'}x${height ?? '?'}${fps != null ? ' @ ${fps.round()}fps' : ''}',
        ),
        row(l10n.hdr, _getHdrType(videoStream)),
        row(l10n.codec, _formatVideoCodec(videoStream)),
        if (videoStream['BitRate'] != null)
          row(l10n.videoBitrate, _formatBitrate(videoStream['BitRate'] as int?)),
      ];
      addSection(l10n.video, videoRows);
    }

    if (audioStream != null) {
      final audioRows = <Map<String, dynamic>>[
        row(
          l10n.track,
          audioStream['DisplayTitle'] as String? ??
              audioStream['Language'] as String? ??
              l10n.unknown,
        ),
        row(l10n.codec, _formatAudioCodec(audioStream)),
        row(l10n.channels, _formatChannels(audioStream['Channels'] as int?)),
        if (audioStream['BitRate'] != null)
          row(l10n.audioBitrate, _formatBitrate(audioStream['BitRate'] as int?)),
        if (audioStream['SampleRate'] != null)
          row(
            l10n.sampleRate,
            '${((audioStream['SampleRate'] as num) / 1000).toStringAsFixed(1)} kHz',
          ),
      ];
      addSection(l10n.audio, audioRows);
    }

    if (subtitleStream != null) {
      final subtitleRows = <Map<String, dynamic>>[
        row(
          l10n.track,
          subtitleStream['DisplayTitle'] as String? ??
              subtitleStream['Language'] as String? ??
              l10n.unknown,
        ),
        row(
          l10n.format,
          ((subtitleStream['Codec'] as String?) ?? l10n.unknown).toUpperCase(),
        ),
        row(
          l10n.type,
          subtitleStream['IsExternal'] == true ? l10n.external : l10n.embedded,
        ),
      ];
      addSection(l10n.subtitles, subtitleRows);
    }

    return sections;
  }

  String _formatBitrate(int? bitrate) {
    final l10n = AppLocalizations.of(context);
    if (bitrate == null || bitrate <= 0) {
      return l10n.unknown;
    }
    return '${(bitrate / 1000000).toStringAsFixed(1)} Mbps';
  }

  String _formatVideoCodec(Map<String, dynamic> stream) {
    final codec = ((stream['Codec'] as String?) ?? '').trim().toUpperCase();
    final profile = ((stream['Profile'] as String?) ?? '').trim();
    if (codec.isEmpty) {
      return AppLocalizations.of(context).unknown;
    }
    if (profile.isEmpty) {
      return codec;
    }
    return '$codec $profile';
  }

  String _formatAudioCodec(Map<String, dynamic> stream) {
    final codec = ((stream['Codec'] as String?) ?? '').trim().toUpperCase();
    if (codec.isNotEmpty) {
      return codec;
    }
    return AppLocalizations.of(context).unknown;
  }

  String _formatChannels(int? channels) {
    final l10n = AppLocalizations.of(context);
    if (channels == null) return l10n.unknown;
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
      return AppLocalizations.of(context).dolbyVision;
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

  /// §6.2's fallback test: `corner` needs a surface that can be drawn at
  /// reduced size without re-negotiating the stream. Every surface
  /// [_buildVideoChild] builds qualifies -- it is repositioned by
  /// [AnimatedPositioned] and never rebuilt -- so what this really rules out
  /// is having no surface at all, where shrinking nothing into the corner
  /// would be exactly the black box the spec forbids.
  bool get _supportsCornerVideo {
    if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
      // AetherPlayerView is a plain AppKit/UIKit subview: moving and resizing
      // its frame never touches the AVPlayer feeding it.
      return true;
    }
    if (PlatformDetection.isTizen) {
      final backend = _manager.backend;
      return backend is TizenPlayerBackend && backend.controller != null;
    }
    if (_activeMedia3Backend != null) return true;
    if (_activeHtmlVideoBackend != null) return true;
    return (_activeMediaKitBackend ?? _backend) != null;
  }

  /// "While the guide is open" (spec §6.2), read from the Moonbase-synced
  /// preference and resolved once per open so it cannot change under the
  /// overlay mid-session.
  LiveTvGuideVideoMode _resolveGuideVideoMode() {
    final mode = _prefs.get(UserPreferences.liveTvGuideVideoMode);
    if (mode == LiveTvGuideVideoMode.corner && !_supportsCornerVideo) {
      debugPrint(
        'LiveTvPlayerScreen: no resizable video surface for the corner guide '
        'window; falling back to `behind` (spec §6.2).',
      );
      return LiveTvGuideVideoMode.behind;
    }
    return mode;
  }

  // Opens the channel guide as an in-player overlay (not a separate route) so
  // the one existing video surface keeps playing underneath -- shrunk into the
  // corner box in `corner` mode, left full-screen under the translucent guide
  // in `behind` / `behindWithPreview`. Nothing is stopped, paused, muted or
  // ducked (spec §6.3). See [_buildVideoSurface].
  Future<void> _showChannelPicker() async {
    if (_isGuidePickerOpen) return;
    _hideTimer?.cancel();
    _suppressBackNavigation();
    setState(() {
      _activeGuideVideoMode = _resolveGuideVideoMode();
      _guidePreviewUnavailable = false;
      _isGuidePickerOpen = true;
    });
    await _applyGuideDisplayMode();
  }

  /// The guide reports which channel is highlighted; this decides whether it
  /// is worth a tuner. Debounced by
  /// [LiveOverlayConstants.guidePreviewDebounce] so holding a direction
  /// through the guide opens nothing -- only stopping on a channel does
  /// (spec §6.3 safeguard 1).
  void _onGuideFocusedChannelChanged(GuideChannel? channel) {
    _guidePreviewDebounce?.cancel();
    if (channel == null || channel.id == _currentChannel.id) {
      // Nothing to preview: the guide closed, or the highlighted channel is
      // the one already playing full-screen behind the glass (safeguard 4).
      unawaited(_closeGuidePreview());
      return;
    }
    if (channel.id == _guidePreviewChannelId) return;
    _guidePreviewDebounce = Timer(
      LiveOverlayConstants.guidePreviewDebounce,
      () => unawaited(_openGuidePreview(channel)),
    );
  }

  /// Opens one muted preview stream, and only ever one (safeguard 2): the
  /// previous one is torn down, and its server-side live stream closed, before
  /// this one opens, so the mode's ceiling is exactly one extra tuner.
  ///
  /// The preview runs on [AppleTvPreviewPlayer] -- an AVPlayer rendering into
  /// a Flutter texture, wholly independent of the AetherEngine player showing
  /// the tuned channel, which is what makes a second concurrent decode
  /// possible here without disturbing the first. It only ingests HLS, so the
  /// preview asks for a transcode explicitly; if the server hands back
  /// anything else the corner shows the channel card and nothing is retried
  /// (safeguard 5). Platforms without that texture player get the card too,
  /// rather than a second decoder alongside the primary one.
  Future<void> _openGuidePreview(GuideChannel channel) async {
    if (!mounted || !_isGuidePickerOpen) return;
    if (!PlatformDetection.useApplePreviewPlayer) {
      debugPrint(
        'LiveTvPlayerScreen: no Flutter-composited preview player on this '
        'platform; the guide corner shows the channel card instead.',
      );
      if (mounted) setState(() => _guidePreviewUnavailable = true);
      return;
    }
    final generation = ++_guidePreviewGeneration;
    await _closeGuidePreview();
    if (!mounted || generation != _guidePreviewGeneration || !_isGuidePickerOpen) {
      return;
    }

    setState(() {
      _guidePreviewChannelId = channel.id;
      _guidePreviewUnavailable = false;
    });

    String? streamUrl;
    LiveStreamLeaseHandle? handle;
    final lease = GetIt.instance<LiveStreamLease>();
    try {
      final resolver = GetIt.instance<MediaStreamResolver>();
      // The lease is the only thing allowed to open a live stream. It joins
      // the channel if something already holds it, and refuses outright when
      // every tuner is busy rather than asking a server that would stall.
      handle = await lease.acquire(
        channelId: channel.id,
        channelName: channel.name,
        purpose: LiveStreamPurpose.guidePreview,
        open: () => resolver.resolve(
          AggregatedItem(
            id: channel.id,
            serverId: _client.baseUrl,
            rawData: channel.rawData,
          ),
          enableDirectPlay: false,
          enableDirectStream: false,
          enableTranscoding: true,
        ),
      );
      // Don't pre-reject on the URL shape. Asking for a transcode does not
      // guarantee an `.m3u8` back: the resolver's general route can hand back
      // `/Videos/{id}/stream`, which AVPlayer may well play. The old
      // `.contains('.m3u8')` gate rejected those sightunseen, so every preview
      // fell through to the channel card (observed on macOS: "no HLS preview
      // available for Grit TV"). Try to open it and let the failure path below
      // decide -- a player that cannot read the container throws, which lands
      // in exactly the same placeholder, so this can only widen what works.
      final url = handle.resolution.streamUrl;
      streamUrl = url.isEmpty ? null : url;
    } catch (e) {
      // Every tuner busy is not a fault, and neither the guide nor the tuned
      // channel behind it is disturbed by it: the corner just shows the
      // channel card. Said out loud so the reason is recoverable from a log
      // rather than looking like a broken preview.
      debugPrint(
        'LiveTvPlayerScreen: no preview for ${channel.name}. '
        '${LiveStreamCapacityReport.forFailure(error: e, snapshot: lease.snapshot, channelName: channel.name).fullText}',
      );
      await handle?.release();
      handle = null;
      streamUrl = null;
    }
    if (!mounted || generation != _guidePreviewGeneration || !_isGuidePickerOpen) {
      await handle?.release();
      return;
    }
    if (streamUrl == null) {
      await handle?.release();
      if (handle != null) {
        // The stream opened but had no playable URL. Distinct from a busy
        // tuner, and said so.
        debugPrint(
          'LiveTvPlayerScreen: no playable preview stream for ${channel.name}; '
          'showing the channel card instead.',
        );
      }
      setState(() => _guidePreviewUnavailable = true);
      return;
    }

    final player = AppleTvPreviewPlayer();
    _guidePreview = player;
    _guidePreviewLease = handle;
    try {
      // Muted, always: the tuned channel keeps its audio at the same volume
      // (spec §6.3) and a preview must never fight it.
      await player.open(streamUrl, live: true, volume: 0);
      await player.setVolume(0);
      await player.resume();
    } catch (_) {
      if (generation == _guidePreviewGeneration) {
        await _closeGuidePreview();
        if (mounted) setState(() => _guidePreviewUnavailable = true);
      }
      return;
    }
    if (!mounted || generation != _guidePreviewGeneration || !_isGuidePickerOpen) {
      // Only this preview. A newer one that overtook it has already taken
      // and closed this one's player and hold; closing "the preview" here
      // would tear down the newer one, and its channel would show the
      // "unavailable" card though it could have played.
      if (identical(_guidePreview, player)) await _closeGuidePreview();
      return;
    }
    unawaited(_guidePreviewSession?.stop());
    _guidePreviewSession = _guidePreviewSessions.begin(
      channelId: channel.id,
      channelNumber: channel.number,
      resolution: handle!.resolution,
      muted: () => true,
    );
    setState(() {});
  }

  /// Tears the preview down and gives the tuner back. Safe to call twice, and
  /// called on every path that ends a preview: focus moving on, tuning away,
  /// closing the guide, disposing the screen.
  Future<void> _closeGuidePreview() async {
    _guidePreviewDebounce?.cancel();
    final player = _guidePreview;
    final lease = _guidePreviewLease;
    final session = _guidePreviewSession;
    _guidePreviewSession = null;
    _guidePreviewLease = null;
    _guidePreview = null;
    _guidePreviewChannelId = null;
    if (player != null) {
      await player.stop();
      await player.dispose();
    }
    // The session ends while the stream is still held.
    await session?.stop();
    // Idempotent, so the several paths that reach here cannot double close.
    await lease?.release();
    // The throw this guard prevents was not cosmetic: _openGuidePreview AWAITS
    // this method before resolving a stream, so an exception here aborted every
    // preview before it began -- the corner stayed on the channel card no
    // matter what the stream layer did.
    if (!_screenDisposed && mounted) setState(() {});
  }

  /// The muted preview surface for the corner window, or null so the guide
  /// draws its channel card instead (while a preview is resolving, when no
  /// tuner or HLS was available, or in any mode but `behindWithPreview`).
  Widget? _buildGuidePreviewSurface() {
    if (_activeGuideVideoMode != LiveTvGuideVideoMode.behindWithPreview) {
      return null;
    }
    final player = _guidePreview;
    if (player == null || _guidePreviewUnavailable) return null;
    return ValueListenableBuilder<int?>(
      valueListenable: player.textureIdListenable,
      builder: (context, textureId, _) {
        if (textureId == null) return const ColoredBox(color: Colors.black);
        return FittedBox(
          fit: BoxFit.contain,
          clipBehavior: Clip.hardEdge,
          child: SizedBox(
            width: 1920,
            height: 1080,
            child: Texture(textureId: textureId),
          ),
        );
      },
    );
  }

  void _closeGuideOverlay() {
    if (!_isGuidePickerOpen) return;
    _guidePreviewDebounce?.cancel();
    unawaited(_closeGuidePreview());
    setState(() => _isGuidePickerOpen = false);
    _applyPlayerDisplayMode();
    _suppressBackNavigation();
    if (_infoVisible) {
      _scheduleHide();
      if (PlatformDetection.isTV) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_infoVisible) return;
          _tvChannelsFocus.requestFocus();
        });
      }
    }
  }

  Future<void> _onGuideChannelSelected(String channelId) async {
    _closeGuideOverlay();
    if (channelId == _currentChannel.id) {
      // Behind a refused restart's card nothing is playing, and for a
      // recording or a profile that may not watch the card has no Watch:
      // choosing the channel here is the viewer asking for it again
      // (review 2026-11-10). Otherwise it is already playing.
      if (_refusedRestart != null) await _playCurrentChannel();
      return;
    }
    final selectedIndex = widget.channels.indexWhere(
      (channel) => channel.id == channelId,
    );
    if (selectedIndex >= 0) {
      await _switchChannel(selectedIndex);
    }
  }

  Future<void> _exitPlayback() async {
    if (_isStopping) return;
    _isStopping = true;
    // LV-7 (BEST-PRACTICES-AUDIT-2026-09-24, batch B12). Any step below can
    // throw: a backend whose stop rejects, a window manager or system UI call
    // that fails. This route's PopScope says canPop false, so the pop at the
    // end is the only way off it, and every later Back returned at the
    // _isStopping check above: one failure trapped the viewer on the player
    // for good. Whatever fails, the viewer leaves. A stop that did not finish
    // is asked for once more by dispose ([_stopFailed]); _isStopping stays up
    // so a second Back in the meantime cannot pop the page underneath too.
    try {
      // Leaving the player hands the window back the way it was found. Only
      // when the viewer was NOT already fullscreen on the way in: someone who
      // runs the whole app fullscreen keeps it that way.
      if (PlatformDetection.useDesktopUi &&
          _wasDesktopFullscreenOnEntry == false) {
        if (await FullscreenHelper.isFullscreen()) {
          await _setDesktopFullscreen(false);
        }
      }
      await _manager.stop(userInitiated: false);
    } catch (e) {
      _stopFailed = true;
      debugPrint('LiveTvPlayerScreen: leaving although the stop failed: $e');
    }
    try {
      await _restoreSystemUiForExit();
    } catch (e) {
      debugPrint('LiveTvPlayerScreen: system UI not restored on exit: $e');
    }
    if (mounted) Navigator.of(context).pop();
  }

  // The window can go fullscreen without this player ever being asked: F11 and
  // Alt+Enter are handled by the global shortcut in app.dart, and the title
  // bar, the green button on a Mac and the window menu bypass the app
  // entirely. Listening to the window itself catches all of them, so the
  // button's glyph never claims the opposite of what the window is doing.
  // Same wiring as the recordings player.
  @override
  void onWindowEnterFullScreen() {
    unawaited(_syncDesktopFullscreenState());
  }

  @override
  void onWindowLeaveFullScreen() {
    unawaited(_syncDesktopFullscreenState());
  }

  Future<void> _syncDesktopFullscreenState() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final full = await FullscreenHelper.isFullscreen();
      _wasDesktopFullscreenOnEntry ??= full;
      if (!mounted) return;
      setState(() => _isDesktopFullscreen = full);
    } catch (_) {}
  }

  Future<void> _setDesktopFullscreen(bool full) async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      await FullscreenHelper.setFullscreen(full);
      if (!mounted) return;
      setState(() => _isDesktopFullscreen = full);
    } catch (_) {}
  }

  Future<void> _toggleDesktopFullscreen() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final full = await FullscreenHelper.isFullscreen();
      _wasDesktopFullscreenOnEntry ??= full;
      await _setDesktopFullscreen(!full);
      // A keyboard toggle should leave the controls on screen long enough to
      // see what the button now says.
      _showInfo();
    } catch (_) {}
  }

  /// Whether the row draws a fullscreen control at all.
  ///
  /// Desktop only, and the same switch the recordings player reads
  /// ([OsdButton.fullscreen] in the OSD button layout), so one setting governs
  /// both players rather than each keeping its own. [OsdButton.isOffered]
  /// already limits this button to [PlatformDetection.useDesktopUi], which
  /// excludes every TV: a TV app owns the whole screen already, so the control
  /// would do nothing there and is not drawn rather than shipped dead.
  bool get _showsFullscreenControl =>
      PlatformDetection.useDesktopUi &&
      !osdButtonLayout.hidden(_prefs).contains(OsdButton.fullscreen.id);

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

  /// Moves the subtitles above the control bar when it shows and back when
  /// it hides, on the iPhone and iPad (round 11, the AX5 overlap of
  /// 2026-10-05). Measured after each frame, so a bar that grows with the
  /// text size, the paused detail panel, a rotation or a resized window
  /// moves them again; nothing is sent while nothing changed.
  void _syncSubtitleBarClearance({required bool barShown}) {
    if (PlatformDetection.isTV || !PlatformDetection.isMobile) return;
    if (_subtitleBarSyncScheduled) return;
    _subtitleBarSyncScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _subtitleBarSyncScheduled = false;
      if (!mounted) return;
      // The top bar keeps its last height while hidden, so the upright
      // phone's picture does not move when the bars come and go.
      final topBox =
          _topOverlayKey.currentContext?.findRenderObject() as RenderBox?;
      final topHeight = topBox != null && topBox.hasSize
          ? topBox.size.height
          : _topOverlayHeight;
      final topMoved = (topHeight - _topOverlayHeight).abs() >= 0.5;
      _topOverlayHeight = topHeight;
      // The bar's rows, with the bar's own padding round them.
      final rowsBox =
          _bottomRowsKey.currentContext?.findRenderObject() as RenderBox?;
      final padding = MediaQuery.paddingOf(context);
      final rowsHeight = rowsBox != null && rowsBox.hasSize
          ? rowsBox.size.height +
                PlayerChromeConstants.innerGutter +
                padding.bottom +
                PlayerChromeConstants.outerGutter
          : _bottomRowsHeight;
      final rowsMoved = (rowsHeight - _bottomRowsHeight).abs() >= 0.5;
      _bottomRowsHeight = rowsHeight;
      double? want;
      if (barShown) {
        final box =
            _bottomOverlayKey.currentContext?.findRenderObject() as RenderBox?;
        if (box != null && box.hasSize) {
          // Only the part of the bar over the picture: none when the
          // upright phone's picture is the band at the top.
          want = PortraitPlayerPicture.barOverPicture(
            picture: _portraitPicture(),
            windowHeight: MediaQuery.sizeOf(context).height,
            barHeight: box.size.height,
            bottomInset: _portraitShift(),
          );
        }
      }
      final had = _subtitleBarPushed;
      final barMoved = !(want == had ||
          (want != null && had != null && (want - had).abs() < 0.5));
      if (!barMoved && !topMoved && !rowsMoved) return;
      if (barMoved) {
        _subtitleBarPushed = want;
        _applySubtitleStyle();
      }
      // The subtitles this screen draws itself, and the upright picture,
      // read them in build.
      setState(() {});
    });
  }

  void _applySubtitleStyle() {
    final backend = _manager.backend;
    if (backend == null) return;
    final style = SubtitleStyle.forResolution(
      _prefs,
      _manager.currentResolution,
    );
    // Above the control bar while it shows (round 11), measured against the
    // picture the engine draws them in.
    final barHeight = _subtitleBarPushed;
    final verticalOffset = barHeight == null
        ? style.verticalOffset
        : subtitleOffsetForPhoneBar(
            style.verticalOffset,
            barHeight: barHeight,
            screenHeight: _portraitPicture()?.height ??
                MediaQuery.maybeSizeOf(context)?.height ??
                0,
          );
    unawaited(
      backend.configureSubtitleStyle(
        textColor: style.textColor,
        backgroundColor: style.backgroundColor,
        strokeColor: style.strokeColor,
        fontSize: style.fontSize,
        fontWeight: style.fontWeight,
        verticalOffset: verticalOffset,
        edgeStyle: style.edgeStyle,
        fontFamily: style.fontFamily,
      ),
    );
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
    final bottomPadding = math.max(
      basePadding + (offset * MediaQuery.sizeOf(context).height * 0.5),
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

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    // While the in-player guide overlay is open it owns all navigation keys;
    // let them flow to the embedded guide's focus subtree.
    if (_isGuidePickerOpen) {
      return KeyEventResult.ignored;
    }

    // Same for the record sheet: its rows handle up/down/select/back and
    // swallow left/right, so nothing must be re-interpreted here (a bare
    // Enter would otherwise pause the channel behind the sheet).
    if (_recordSheetOptions != null) {
      return KeyEventResult.ignored;
    }

    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowUp:
      case LogicalKeyboardKey.arrowDown:
        if (!_infoVisible) {
          _showInfo();
          return KeyEventResult.handled;
        }
        if (PlatformDetection.isTV) {
          _scheduleHide();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      case LogicalKeyboardKey.select:
      case LogicalKeyboardKey.enter:
        if (!_infoVisible) {
          _showInfo();
          return KeyEventResult.handled;
        }

        if (PlatformDetection.isTV &&
            FocusManager.instance.primaryFocus == _tvChannelsFocus) {
          unawaited(_showChannelPicker());
          return KeyEventResult.handled;
        }

        if (PlatformDetection.isTV &&
            FocusManager.instance.primaryFocus == _tvRecordFocus) {
          unawaited(_openRecordSheet());
          return KeyEventResult.handled;
        }

        _togglePlayback();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowLeft:
        if (!_infoVisible) {
          _showInfo();
          return KeyEventResult.handled;
        }
        if (PlatformDetection.isTV) {
          _moveControlFocus(-1);
          return KeyEventResult.handled;
        }
        _showInfo();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowRight:
        if (!_infoVisible) {
          _showInfo();
          return KeyEventResult.handled;
        }
        if (PlatformDetection.isTV) {
          _moveControlFocus(1);
          return KeyEventResult.handled;
        }
        _showInfo();
        return KeyEventResult.handled;
      // Three ways into the programme detail, one per input: the control in
      // the row for a pointer and for the remote's D-pad, the i key for a
      // keyboard, and the dedicated info key a TV remote sends.
      case LogicalKeyboardKey.info:
        _toggleProgramDetails();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.keyI:
        // Shift+I is the technical panel's keyboard route, and it works
        // whether or not the diagnostics preference has put its control in
        // the row.
        if (HardwareKeyboard.instance.isShiftPressed) {
          _showStreamDetails();
          return KeyEventResult.handled;
        }
        _toggleProgramDetails();
        return KeyEventResult.handled;
      // The same two keys the recordings player uses, so fullscreen works the
      // same way whichever player is on screen. F11 and Alt+Enter reach the
      // window through the app wide shortcut in app.dart and never get this
      // far.
      case LogicalKeyboardKey.keyF:
        if (PlatformDetection.useDesktopUi) {
          unawaited(_toggleDesktopFullscreen());
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      case LogicalKeyboardKey.escape:
        // Whatever was opened last closes first, so Escape never leaves the
        // window rearranged around a panel that is still up.
        if (_programDetailsVisible) {
          _hideProgramDetails();
          return KeyEventResult.handled;
        }
        // Escape leaves fullscreen before it leaves the channel. Without this
        // the window would stay fullscreen with the player gone, which is
        // the trap the recordings player already guards against.
        if (PlatformDetection.useDesktopUi && _isDesktopFullscreen) {
          unawaited(_setDesktopFullscreen(false));
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      default:
        return KeyEventResult.ignored;
    }
  }

  void _moveControlFocus(int delta) {
    final order = _osdFocusOrder;
    _focusedControlIndex =
        (_focusedControlIndex + delta).clamp(0, order.length - 1);
    order[_focusedControlIndex].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    _syncSubtitleBarClearance(barShown: _infoVisible && !_isGuidePickerOpen);
    final gesturesEnabled = PlatformDetection.isMobile &&
        !_isGuidePickerOpen &&
        _recordSheetOptions == null;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_isGuidePickerOpen) {
          _closeGuideOverlay();
          return;
        }
        // Back off the record sheet cancels it with nothing sent (spec §5.2).
        if (_recordSheetOptions != null) {
          _closeRecordSheet();
          return;
        }
        // Back closes the programme detail first: it is the most recently
        // opened thing on screen, and dismissing the whole OSD instead would
        // take two presses to undo.
        if (_programDetailsVisible) {
          _hideProgramDetails();
          return;
        }
        if (_isBackNavigationSuppressed) return;
        // Back dismisses the on-screen controls first; only exit the player once
        // the OSD is already hidden (e.g. after returning from the EPG overlay,
        // where a focused control otherwise keeps the OSD pinned open).
        if (_infoVisible) {
          _hideInfo();
          return;
        }
        _exitPlayback();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Focus(
          focusNode: _overlayFocus,
          autofocus: true,
          onKeyEvent: _handleKeyEvent,
          child: GestureDetector(
            onTap: PlatformDetection.isTV ? null : _toggleInfo,
            // iPhone and iPad: a swipe down closes the channel, as it closes a
            // film (TouchPlayerGestures); the volume and brightness swipes are
            // the Android player's.
            onVerticalDragStart: gesturesEnabled
                ? (TouchPlayerGestures.applies
                      ? _onTouchCloseDragStart
                      : _onVerticalDragStart)
                : null,
            onVerticalDragUpdate: gesturesEnabled
                ? (TouchPlayerGestures.applies
                      ? _onTouchCloseDragUpdate
                      : _onVerticalDragUpdate)
                : null,
            onVerticalDragEnd: gesturesEnabled
                ? (TouchPlayerGestures.applies
                      ? _onTouchCloseDragEnd
                      : _onVerticalDragEnd)
                : null,
            onVerticalDragCancel: gesturesEnabled && !TouchPlayerGestures.applies
                ? _onVerticalDragCancel
                : null,
            behavior: HitTestBehavior.opaque,
            child: MouseRegion(
              cursor: PlatformDetection.useDesktopUi && !_infoVisible
                  ? SystemMouseCursors.none
                  : SystemMouseCursors.basic,
              onHover: (_) {
                if (PlatformDetection.useDesktopUi) {
                  if (_infoVisible) {
                    _scheduleHide();
                  } else {
                    _showInfo();
                  }
                }
              },
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildVideoSurface(),
                  _buildBufferingIndicator(),
                  // Under the guide and the chrome, which still answer.
                  PlaybackFailureOverlay(
                    controller: _failure,
                    forTouch: true,
                    onBack: () => unawaited(_exitPlayback()),
                  ),
                  if (PlatformDetection.isMobile) _buildBrightnessOverlay(),
                  if (PlatformDetection.isMobile) _buildVolumeOverlay(),
                  if (_isGuidePickerOpen) _buildGuideOverlay(),
                  if (_infoVisible && !_isGuidePickerOpen) ...[
                    _buildTopOverlay(),
                    _buildBottomOverlay(),
                  ],
                  // A sibling in the same Stack, never a pushed route: the
                  // video surface above is untouched and keeps playing
                  // (spec §5.2).
                  if (_recordSheetOptions != null && !_isGuidePickerOpen)
                    _buildRecordSheet(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Fullscreen normally, or the corner box (geometry shared with the guide
  // overlay) while the in-player guide is open in `corner` mode. `behind` and
  // `behindWithPreview` keep the picture full-screen and let the translucent
  // guide draw over it (spec §6.2).
  //
  // Whichever it is, the surface is only resized, never recreated: the rect
  // changes but [_buildVideoChild]'s widget stays at the same position in the
  // same [Stack], so the Media3 SurfaceView and the AppKit/UIKit
  // AetherPlayerView keep their decoder and frame-rate matching intact, and
  // the stream is never re-negotiated. That is also why the guide is never
  // handed the video as `liveVideo`: moving the platform view into its subtree
  // would rebuild it.
  Rect _videoRect(Size size) {
    if (_isGuidePickerOpen &&
        _activeGuideVideoMode == LiveTvGuideVideoMode.corner) {
      return LiveTvGuideScreen.miniPlayerVideoRectFor(size);
    }
    // An iPhone held upright: the band at the top, the controls below it
    // (round 11). Resized only, never rebuilt, as for the guide.
    if (!_isGuidePickerOpen) {
      final portrait = _portraitPicture();
      if (portrait != null) return portrait;
    }
    return Rect.fromLTWH(0, 0, size.width, size.height);
  }

  /// The upright phone's picture band, or null when the picture fills the
  /// window ([PortraitPlayerPicture]). Ship Watch drawn upright for this
  /// phone (v1.4) is a 9:16 picture: it fills the window, never a 16:9 band
  /// (which would show it a third of the width).
  Rect? _portraitPicture() =>
      ShipWatchVariant.served == 'phone-portrait' &&
          _drawnRoute(_currentChannel) != null
      ? null
      : PortraitPlayerPicture.rect(
    window: MediaQuery.sizeOf(context),
    padding: MediaQuery.paddingOf(context),
    compactWidth: AdaptiveLayout.isCompactWidth(context),
    topBar: _topOverlayHeight,
    bottomBar: _bottomRowsHeight,
  );

  /// How far the bars stand in from the window's edges so the title, the
  /// upright picture and the controls are one column in its middle (round
  /// 12, [PortraitPlayerPicture.columnShift]); 0 whenever the picture fills
  /// the window or the guide is open.
  double _portraitShift() => _isGuidePickerOpen || _portraitPicture() == null
      ? 0
      : PortraitPlayerPicture.columnShift(
          window: MediaQuery.sizeOf(context),
          topBar: _topOverlayHeight,
          bottomBar: _bottomRowsHeight,
        );

  Widget _buildVideoSurface() {
    return AnimatedPositioned.fromRect(
      rect: _videoRect(MediaQuery.sizeOf(context)),
      duration: _kGuideResizeDuration,
      curve: Curves.easeInOut,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildVideoChild(),
          if (_ageWithheld)
            WithheldProgramCard(
              channelLabel: displayChannelLabel(
                name: _currentChannel.name,
                number: _currentChannel.number,
              ),
              until: _ageWithheldUntil,
              formatTime: _formatTime,
            ),
          if (_yieldedTo case final yielded?)
            TunerYieldedNotice(
              compact: true,
              programme: _yieldNamed ? yielded.programme : null,
              onGuide: () => unawaited(_showChannelPicker()),
              watchLabel: _yieldWatchIndex == null
                  ? null
                  : displayChannelLabel(
                      name: widget.channels[_yieldWatchIndex!].name,
                      number: widget.channels[_yieldWatchIndex!].number,
                    ),
              onWatch: _yieldWatchIndex == null
                  ? null
                  : () => unawaited(_switchChannel(_yieldWatchIndex!)),
            )
          else if (_refusedRestart case final refused?
              when !_isGuidePickerOpen)
            TunerYieldedNotice(
              compact: true,
              programme: null,
              reason: refused.message,
              onGuide: () => unawaited(_showChannelPicker()),
              guideFocusNode: _refusedGuideFocus,
              watchLabel: refusalMayRetry(refused)
                  ? displayChannelLabel(
                      name: _currentChannel.name,
                      number: _currentChannel.number,
                    )
                  : null,
              onWatch: refusalMayRetry(refused)
                  ? () => unawaited(_playCurrentChannel())
                  : null,
              watchFocusNode: _refusedWatchFocus,
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // TiVo's question: a recording needs the tuner this screen is on
  // ---------------------------------------------------------------------

  /// A question from the server (TunerRequests). Asked only when this screen
  /// is still on the channel the server saw it watching, and never when that
  /// channel is the one being recorded (the recording shares its tuner).
  void _onTunerRequest() {
    final req = TunerRequests.latest.value;
    if (req == null || !mounted || _isStopping || _screenDisposed) return;
    if (req.id == _tunerAskId || TunerRequests.isSettled(req.id)) return;
    final watching = _currentChannel.number;
    if (watching == null || watching != req.watchingNumber) {
      mtvProbe('MTV-TUNER question for ${req.watchingNumber} while on '
          '${watching ?? '-'}: not this screen\'s to answer');
      return;
    }
    if (req.channelNumber == watching) {
      TunerRequests.settle(req.id);
      return;
    }
    _tunerAskId = req.id;
    unawaited(_askTunerRequest(req));
  }

  /// The screen is going: an open question goes with it, unanswered (the
  /// server writes that down, and leaving gave the tuner back anyway).
  void _stopTunerQuestions() {
    TunerRequests.latest.removeListener(_onTunerRequest);
    final open = _tunerAskId;
    _tunerAskId = null;
    if (open != null) TunerRequests.closeQuestion(open);
  }

  Future<void> _askTunerRequest(TunerRequest req) async {
    final index = widget.channels.indexWhere(
      (c) => c.number == req.channelNumber,
    );
    final channel = index < 0 ? null : widget.channels[index];
    final label = channel != null
        ? displayChannelLabel(name: channel.name, number: channel.number)
        : displayChannelLabel(name: req.channelName, number: req.channelNumber);
    final arrived = DateTime.now();
    final startsAt = arrived.add(Duration(seconds: req.secondsLeft));
    final named = await _tunerRequestNaming(req, channel);
    if (!mounted || _isStopping || TunerRequests.isSettled(req.id)) {
      if (_tunerAskId == req.id) _tunerAskId = null;
      return;
    }
    if (_currentChannel.number != req.watchingNumber) {
      // Changed channel while the limits were read: the tuner is free.
      TunerRequests.settle(req.id);
      if (_tunerAskId == req.id) _tunerAskId = null;
      return;
    }
    mtvProbe('MTV-TUNER wanted for "${req.programme}" on $label while '
        'watching ${_currentChannel.number}: asking (${req.secondsLeft}s)');
    _hideTimer?.cancel();
    final waited = DateTime.now().difference(arrived).inSeconds;
    final answer = await askToGiveUpTuner(
      context,
      request: waited > 0 ? req.withSecondsLeft(req.secondsLeft - waited) : req,
      channelLabel: label,
      named: named,
      closeSignal: TunerRequests.withdrawn,
      why: TunerRequestWords.whyHere,
    );
    TunerRequests.settle(req.id);
    if (_tunerAskId == req.id) _tunerAskId = null;
    mtvProbe('MTV-TUNER question for "${req.programme}": ${answer.name}');
    if (!mounted || _isStopping) return;
    if (_currentChannel.number != req.watchingNumber) return;
    switch (answer) {
      case TunerAnswer.withdrawn:
        return;
      case TunerAnswer.keepWatching:
        final result = await _records.skipBooking(
          timerId: req.timerId,
          name: named.programme ? req.programme : '',
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.ok ? result.message : TunerRequestWords.skipFailed,
            ),
          ),
        );
      case TunerAnswer.record:
        await _yieldTunerTo(req, startsAt: startsAt, named: named.programme);
    }
    _scheduleHide();
  }

  /// What a profile with an age limit may be told about the recording (the
  /// Apple TV host's rule, appletv_livetv_overlay_host_screen.dart).
  Future<RecordingNaming> _tunerRequestNaming(
    TunerRequest req,
    GuideChannel? channel,
  ) async {
    final scope = AgeScopeGuide.instance;
    if (!scope.applies) return RecordingNaming.both;
    final now = DateTime.now();
    final until = now.add(const Duration(hours: 4));
    Map<String, dynamic>? timer;
    try {
      final read = await Future.wait<Object?>([
        scope.ensureCovered(now, until),
        _client.liveTvApi
            .getTimer(req.timerId)
            .then<Object?>((t) => t, onError: (Object _) => null),
      ]).timeout(const Duration(seconds: 2));
      final t = read[1];
      if (t is Map) timer = t.cast<String, dynamic>();
    } catch (_) {
      timer = null;
    }
    return scope.namingFor(
      timer: timer,
      channelInLineup: channel != null,
      from: now,
      to: until,
    );
  }

  /// Gives this channel's tuner to the recording: the stream is stopped and
  /// released (on the away path that also tells the away service the viewer
  /// left), and the picture says what happened and offers the guide.
  Future<void> _yieldTunerTo(
    TunerRequest req, {
    required DateTime startsAt,
    required bool named,
  }) async {
    _startGeneration++;
    _failure.reset();
    setState(() {
      _yieldedTo = req;
      _yieldNamed = named;
      _yieldWatchIndex = null;
    });
    try {
      await _manager.stopAndReleaseServerResources();
    } catch (_) {
      // The stop's own pending record carries it to the server later.
    }
    // In the corner window (round 21) the question could not be seen and
    // its default has just given the channel up: a window left over a
    // stopped picture would sit black, so it is closed, and the card below
    // says what happened when the app is next on screen.
    if (_stopsLiveInBackground && _inPip) {
      mtvProbe('MTV-PIP live: channel given to a recording, closing the window');
      unawaited(_pipService.stopPiP());
    }
    if (!mounted || _yieldedTo != req) return;
    final watchIndex = named ? await _recordedChannelToWatch(req, startsAt) : null;
    if (!mounted || _yieldedTo != req) return;
    mtvProbe('MTV-TUNER yielded to "${req.programme}" on ${req.channelNumber}: '
        'watch button ${watchIndex == null ? 'not offered' : 'offered'}');
    setState(() => _yieldWatchIndex = watchIndex);
    // The bars stand over the card's buttons; a tap brings them back.
    _hideInfo();
  }

  /// The lineup place of the channel [req] records, when this profile may
  /// watch it (the Apple TV host's rule); null otherwise.
  Future<int?> _recordedChannelToWatch(
    TunerRequest req,
    DateTime startsAt,
  ) async {
    final index =
        widget.channels.indexWhere((c) => c.number == req.channelNumber);
    if (index < 0) return null;
    final channel = widget.channels[index];
    final scope = AgeScopeGuide.instance;
    if (!scope.applies) return index;
    final now = DateTime.now();
    final until = now.add(const Duration(hours: 4));
    await scope.ensureCovered(now, until);
    if (!scope.covers(now, until)) return null;
    final start = startsAt.isAfter(now) ? startsAt : now;
    for (final at in <DateTime>[now, start]) {
      final verdict = scope.pictureAt(
        channel.id,
        at.add(const Duration(seconds: 1)),
        isCalm: channel.isCalmChannel,
        channelNumber: channel.number,
      );
      if (verdict.withheld) return null;
    }
    return index;
  }

  Widget _buildVideoChild() {
    if (PlatformDetection.isTizen) {
      return _buildTizenVideoChild();
    }

    if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
      // OLED protection, as on the television's live host: the house's own
      // still channels walk slowly about and dim when nobody is near.
      return OledPicture(
        drifts: isDrawnStillChannel(_currentChannel),
        rest: restOfChannel(_currentChannel),
        subject: _currentChannel.id,
        child: const AetherVideoView(),
      );
    }

    final prefersMedia3 =
        _prefs.get(UserPreferences.playbackEnginePreference) ==
        PlaybackEnginePreference.media3;
    final prewarmMedia3 = _manager.backend == null && prefersMedia3;
    if (_activeMedia3Backend != null || prewarmMedia3) {
      return const Media3VideoView(fill: Colors.black);
    }

    final htmlBackend = _activeHtmlVideoBackend;
    if (htmlBackend != null) {
      return htmlBackend.buildView(fit: BoxFit.contain);
    }

    final mediaKitBackend = _activeMediaKitBackend ?? _backend;
    if (mediaKitBackend == null) {
      return const ColoredBox(color: Colors.black);
    }
    if (PlatformDetection.useNativeVideoSurface) {
      return NativeVideoView(
        player: mediaKitBackend.player,
        fill: Colors.black,
        videoOutput: 'gpu',
        hardwareDecodingEnabled: _prefs.get(UserPreferences.hardwareDecoding),
      );
    }

    final controller = mediaKitBackend.videoController;
    if (controller == null) {
      return const ColoredBox(color: Colors.black);
    }

    return Video(
      controller: controller,
      controls: NoVideoControls,
      fit: BoxFit.contain,
      fill: Colors.black,
      pauseUponEnteringBackgroundMode: false,
      subtitleViewConfiguration: _buildSubtitleConfig(),
    );
  }

  Widget _buildTizenVideoChild() {
    final backend = _manager.backend;
    if (backend is! TizenPlayerBackend) {
      return const ColoredBox(color: Colors.black);
    }
    final controller = backend.controller;
    if (controller == null || !controller.value.isInitialized) {
      return const ColoredBox(color: Colors.black);
    }
    return ColoredBox(
      color: Colors.black,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: controller.value.size.width,
          height: controller.value.size.height,
          child: VideoPlayer(controller),
        ),
      ),
    );
  }

  Widget _buildGuideOverlay() {
    return Positioned.fill(
      child: LiveTvGuideScreen(
        embedded: true,
        miniPlayerMode: true,
        currentChannel: _currentChannel,
        videoMode: _activeGuideVideoMode,
        previewVideo: _buildGuidePreviewSurface(),
        // Wired up in exactly one mode, so no other mode can cost a tuner.
        onFocusedChannelChanged:
            _activeGuideVideoMode == LiveTvGuideVideoMode.behindWithPreview
                ? _onGuideFocusedChannelChanged
                : null,
        onChannelSelected: _onGuideChannelSelected,
        onClose: _closeGuideOverlay,
      ),
    );
  }

  Widget _buildRecordSheet() {
    final info = _programInfo;
    final options = _recordSheetOptions;
    if (info == null || options == null) return const SizedBox.shrink();
    return LiveRecordSheetPanel(
      program: info,
      options: options,
      busy: _recordSheetBusy,
      lockedRows: _recordLockedRows,
      onSelect: (option) => unawaited(_onRecordSheetSelect(option)),
      onCancel: _closeRecordSheet,
    );
  }

  Widget _buildBufferingIndicator() {
    return AnimatedPositioned.fromRect(
      rect: _videoRect(MediaQuery.sizeOf(context)),
      duration: _kGuideResizeDuration,
      curve: Curves.easeInOut,
      child: StreamBuilder<bool>(
        stream: _state.bufferingStream,
        initialData: _state.isBuffering,
        builder: (context, snap) {
          // The reconnecting card has its own spinner.
          if (snap.data != true || _failure.isFailing) {
            return const SizedBox.shrink();
          }
          return Center(
            child: CircularProgressIndicator(color: AppColorScheme.accent),
          );
        },
      ),
    );
  }

  Widget _buildTopOverlay() {
    final padding = MediaQuery.of(context).padding;
    final channel = _currentChannel;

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
        decoration: const BoxDecoration(
          gradient: PlayerChromeConstants.topScrim,
        ),
        child: Row(
          children: [
            if (!PlatformDetection.useLeanbackUi)
              PlayerChromeIconButton(
                key: const ValueKey('live-player-back'),
                onPressed: _exitPlayback,
                // H7: VoiceOver used to read only "button".
                label: AppLocalizations.of(context).back,
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            const SizedBox(width: AppSpacing.spaceSm),
            // The same block the recordings player draws: where it lives on
            // the small line, what it is on the large one. On live that is
            // the channel above the programme -- the big type belongs to the
            // thing being watched, not to the shelf it sits on
            // (spec §4.2 rows 0 and 2).
            Expanded(
              child: PlayerInfoBlock(
                leading: channel.number == null
                    ? null
                    : Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColorScheme.accent,
                          borderRadius: AppRadius.circular(4),
                        ),
                        child: Text(
                          channel.number!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: AppTypography.fontSizeMd,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                // With no programme in hand there is nothing to put on the
                // large line but the channel, so it moves down rather than
                // leaving the block half empty.
                contextLine: _currentProgram == null ? null : channel.name,
                title: _currentProgram?.name ?? channel.name,
                // A channel with no listings says so under its name, and
                // nothing is made up in place of a programme.
                noteLine: _currentProgram == null && _noGuide
                    ? AppLocalizations.of(context).guideNoGuide
                    : null,
                trailing: _currentProgram?.hasTimer == true
                    ? const Icon(
                        Icons.fiber_manual_record,
                        color: Colors.red,
                        size: 14,
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomOverlay() {
    final padding = MediaQuery.of(context).padding;
    final program = _currentProgram;

    return Positioned(
      key: const ValueKey('live-player-bottom-bar'),
      // Round 12: its resting rows start where the upright picture ends; the
      // paused panel grows from them over the picture, as it always did.
      bottom: _portraitShift(),
      left: 0,
      right: 0,
      // An emergency alert's strip stands on these bars, never over them.
      child: EmergencyAlertStripLift(child: Container(
        key: _bottomOverlayKey,
        padding: EdgeInsets.only(
          bottom: padding.bottom + PlayerChromeConstants.outerGutter,
          left: PlayerChromeConstants.leftGutter(padding),
          right: PlayerChromeConstants.rightGutter(padding),
          top: PlayerChromeConstants.innerGutter,
        ),
        decoration: const BoxDecoration(
          gradient: PlayerChromeConstants.bottomScrim,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Grows *above* the existing rows and pushes nothing off screen:
            // the bottom overlay is already a layer in the player's Stack, so
            // no route is pushed and the video surface is never resized
            // (spec §4.3, §5.2).
            _buildDetailPanel(),
            if (_phoneControls) ...[
              // iPhone and iPad: what grows (the panel, the recorder's
              // words) above the resting rows, which are measured as one
              // ([_bottomRowsKey]) for the upright column.
              if (_recordResultMessage != null) _buildRecordResultMessage(),
              Column(
                key: _bottomRowsKey,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (program?.episodeTitle != null)
                    _buildEpisodeLine(program!.episodeTitle!),
                  _buildTimelineSection(),
                  _buildPhoneControls(),
                ],
              ),
            ] else ...[
              if (program?.episodeTitle != null)
                _buildEpisodeLine(program!.episodeTitle!),
              if (_recordResultMessage != null) _buildRecordResultMessage(),
              _buildTimelineSection(),
              _buildPlaybackControlsRow(),
            ],
          ],
        ),
      )),
    );
  }

  Widget _buildEpisodeLine(String episodeTitle) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.spaceXs),
    child: Text(
      episodeTitle,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: AppTypography.fontSizeSm,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
  );

  /// Spec §4.3 blocks A-D, shown only while playback is paused and folded
  /// away again on resume. Every string comes from [LiveProgramInfo], which is
  /// pure and unit-tested, so the panel cannot disagree with the tvOS overlay
  /// about what a programme says.
  Widget _buildDetailPanel() {
    final info = _programInfo;
    if (info == null ||
        (_detailPanelController.isDismissed && !_shouldShowDetailPanel)) {
      return const SizedBox.shrink();
    }
    // Not the MediaQuery bit: inert on Apple TV, which sets reduceMotion
    // instead. See lib/util/system_motion.dart.
    final reduceMotion = systemReduceMotion(context);
    return AnimatedBuilder(
      animation: _detailPanelController,
      builder: (context, child) {
        final raw = _detailPanelController.value;
        final t = reduceMotion
            ? raw
            : LiveOverlayConstants.stageCurve.transform(raw.clamp(0.0, 1.0));
        if (t <= 0) return const SizedBox.shrink();
        return ClipRect(
          child: Align(
            alignment: Alignment.bottomCenter,
            // Grows from the bottom edge, so the transport row below it never
            // moves (spec §4.6: "translate nothing; grow the container").
            heightFactor: reduceMotion ? 1.0 : t.clamp(0.0, 1.0),
            child: Opacity(opacity: t.clamp(0.0, 1.0), child: child),
          ),
        );
      },
      child: _buildDetailPanelContent(info),
    );
  }

  Widget _buildDetailPanelContent(LiveProgramInfo info) {
    return LiveProgramDetailPanel(
      program: info,
      upNext: _upNext,
      artUrl: _programArtUrl(info),
      formatTime: _formatTime,
      now: DateTime.now(),
      // Only the deliberate press gets the header. Pausing leaves the top
      // overlay and the timeline on screen, which already say the channel and
      // draw the progress.
      showNowHeader: _programDetailsVisible,
      // The picture and sound of what is open, read off the player as the
      // Apple TV's live host does: the panel always had the slot and this
      // screen never filled it, so the phone and tablet said nothing about
      // a channel's quality (found 2026-10-17 doing the library line).
      qualityLine: spokenQualityLine(
        _manager.currentResolution?.mediaStreams ??
            const <Map<String, dynamic>>[],
      ),
    );
  }

  String? _programArtUrl(LiveProgramInfo info) {
    final tag = info.primaryImageTag;
    if (tag == null || tag.isEmpty || info.programId.isEmpty) return null;
    try {
      return _client.imageApi.getPrimaryImageUrl(
        info.programId,
        maxHeight: 240,
        tag: tag,
      );
    } catch (_) {
      return null;
    }
  }

  /// What the recorder said, in place and in its own words -- never a modal,
  /// never summarised (spec §5.3). Held for six seconds.
  Widget _buildRecordResultMessage() {
    final message = _recordResultMessage;
    if (message == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: AppRadius.circular(8),
        ),
        child: Text(
          message,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: AppTypography.fontSizeSm,
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // iPhone and iPad: the Apple TV's playback controls
  // (phone_controls/phone_playback_controls.dart; the owner, 2026-11-01: "find a
  // way to mirror the Apple TV playback controls, there's no way to control
  // audio or subtitles on the iPhone")
  // ---------------------------------------------------------------------

  /// The touch toolbar and its sheets instead of the old row: iPhone and
  /// iPad only (this screen is never built on the Apple TV, and Android and
  /// the desktops keep their row).
  /// The system AirPlay button's sheet (iPhone and iPad; the button sits on
  /// the toolbar as [AirPlayRouteButton]). the owner 2026-11-06: "The iPhone App
  /// needs an AirPlay button during playback so that the picture can be sent
  /// to Apple TVs."
  StreamSubscription<Map<String, dynamic>>? _airPlayEventsSub;
  bool _airPlayHandOffRunning = false;

  void _onAirPlayEvent(Map<String, dynamic> event) {
    if (event['kind'] != 'airPlay') return;
    if (event['state'] == 'routePicked') {
      unawaited(_handOffToPickedAirPlayRoute());
    } else if (event['state'] == 'handOffFailed') {
      // The Apple TV never started (twenty seconds, native watchdog): the
      // channel comes back here, and the viewer is told. Through the
      // phone's relay (round 19) the words say whether the Apple TV ever
      // reached the phone at all (a network that keeps devices apart).
      final relay = GetIt.instance.isRegistered<CastService>()
          ? GetIt.instance<CastService>().providerOf<AirPlayProvider>()?.relaySession
          : null;
      castDiag(
        'MTV-AIRPLAY handOffFailed: playing here instead'
        '${relay == null ? '' : ' (relay requests=${relay.requests} bytes=${relay.bytesServed})'}',
        level: LogLevel.warning,
      );
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      final words = relay != null &&
              relayFailureFor(relayRequests: relay.requests) ==
                  AirPlayRelayFailure.receiverNeverReachedPhone
          ? l10n.airPlayReceiverCannotReachPhone
          : l10n.airPlayDidNotStart;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(words)),
      );
      unawaited(_manager.resume());
    }
  }

  /// The viewer picked an Apple TV. The phone's own picture cannot go over
  /// AirPlay (the engine serves it local HLS, or decodes it in software), so
  /// the channel is resolved again on the server for the receiver (HLS,
  /// H.264; an antenna MPEG-2 channel is transcoded) and handed to the
  /// app's AirPlay player on the picked route, at live; the phone's picture
  /// pauses under it. Away from home, or on a download, the viewer is told
  /// in plain words instead (airplay_hand_off_decision.dart).
  Future<void> _handOffToPickedAirPlayRoute() async {
    if (_airPlayHandOffRunning || !mounted) return;
    if (!GetIt.instance.isRegistered<CastService>()) return;
    final l10n = AppLocalizations.of(context);
    void say(String words) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(words)),
      );
    }

    // Through the phone's own tunnel the phone relays the channel from its
    // Wi-Fi address (round 19), when it has one.
    final reach = serverReachNow();
    final relayPossible = reach == ServerReach.tunnel &&
        await AirPlayRelayHost.addressNow() != null;
    if (!mounted || _airPlayHandOffRunning) return;
    final decision = decideAirPlayHandOff(
      offline: false,
      reach: reach,
      relayPossible: relayPossible,
    );
    switch (decision) {
      case AirPlayHandOff.awayFromHome:
        say(l10n.airPlayAwayFromHome);
        return;
      case AirPlayHandOff.notFromThisPhone:
        say(l10n.airPlayNotFromThisPhone);
        return;
      case AirPlayHandOff.handOff || AirPlayHandOff.relay:
        break;
    }
    _airPlayHandOffRunning = true;
    final channel = _currentChannel;
    castDiag(
      'MTV-AIRPLAY decision=${decision.name} live reach=${reach.name} '
      'playing=${_state.isPlaying}',
      level: LogLevel.info,
    );
    // The engine's own player pauses first, explicitly, playing or paused:
    // the sheet's interruption may have paused it with its resume armed, and
    // only the engine's own pause disarms that (the owner 2026-11-06 20:11 local time).
    try {
      await _manager.pause();
    } catch (_) {}
    try {
      await GetIt.instance<CastService>().playToTarget(
        CastTarget(
          id: AirPlayRouteButton.targetId,
          kind: CastTargetKind.airPlay,
          title: l10n.castAirPlay,
        ),
        item: AggregatedItem(
          id: channel.id,
          serverId: _client.baseUrl,
          rawData: channel.rawData,
        ),
      );
      await pauseLocalPlaybackForCastHandoff();
      if (decision == AirPlayHandOff.relay) {
        final relay = GetIt.instance<CastService>()
            .providerOf<AirPlayProvider>()
            ?.relaySession;
        say(relay?.isSmall ?? false
            ? l10n.airPlayThroughPhoneSmall
            : l10n.airPlayThroughPhone);
      }
    } on ReceiverCannotReachServer {
      // No address the Apple TV can reach: the plain words, and the channel
      // stays here (the explicit pause above is undone).
      say(l10n.airPlayAwayFromHome);
      unawaited(_manager.resume());
    } catch (e) {
      // The failure's own words are for the log, never the screen (rule 13).
      castDiag('live hand-off to the picked AirPlay route failed', error: e);
      say(l10n.castingDidNotWork);
      unawaited(_manager.resume());
    } finally {
      _airPlayHandOffRunning = false;
    }
  }

  bool get _phoneControls =>
      TouchPlayerGestures.applies && !PlatformDetection.isTV;

  EngineSoundtracks? get _soundtracks {
    final backend = _manager.backend;
    return backend is EngineSoundtracks ? backend as EngineSoundtracks : null;
  }

  EngineLiveTransport? get _transport {
    final backend = _manager.backend;
    return backend is EngineLiveTransport
        ? backend as EngineLiveTransport
        : null;
  }

  /// The soundtracks the engine found in the stream playing, in its order.
  List<LiveAudioTrack> get _engineAudioTracks =>
      _soundtracks?.engineAudioTracks ?? const <LiveAudioTrack>[];

  int? get _engineAudioTrackOn => _soundtracks?.engineAudioTrackId;

  /// The Audio control, by the Apple TV live host's rule (a soundtrack
  /// choice or the Sound row), or, from a player that does not report its
  /// own soundtracks, two or more in the server's list.
  bool get _phoneOffersAudio =>
      liveAudioControlOffered(
        tracks: _engineAudioTracks,
        playingTrackId: _engineAudioTrackOn,
        isRecording: false,
      ) ||
      (_engineAudioTracks.isEmpty && _streamsOfType('Audio').length > 1);

  bool get _soundRowOffered => liveSoundRowOffered(
        tracks: _engineAudioTracks,
        playingTrackId: _engineAudioTrackOn,
        isRecording: false,
      );

  /// A soundtrack remembered for this channel is put back once its list has
  /// arrived: by number for a service with no language, as on the Apple TV,
  /// and here by language too, because the phone's player does not open on
  /// a language by itself.
  void _applyRememberedAudioChoice() {
    if (_audioChoiceApplied) return;
    final tracks = _engineAudioTracks;
    if (tracks.isEmpty) return;
    _audioChoiceApplied = true;
    final choice = LiveChannelAudioChoice.fromRawString(
      _prefs.getLiveChannelAudioChoice(_currentChannel.id),
    );
    final track = choice?.resolve(tracks);
    if (track == null || track.id == _engineAudioTrackOn) return;
    unawaited(_soundtracks?.setAudioTrack(track.id) ?? Future<void>.value());
  }

  /// The Sound row's session, as the Apple TV live host runs it: asking the
  /// server while the soundtrack playing has a centre speaker.
  void _syncLiveSound() {
    final channelId = _currentChannel.id;
    if (!_soundRowOffered || channelId.isEmpty) {
      _liveSound?.pause();
      return;
    }
    var session = _liveSound;
    if (session == null || session.channelId != channelId) {
      session?.dispose();
      session = _liveSound = LiveSoundSession(
        channelId: channelId,
        api: _liveSoundApi,
        apply: (mode) => unawaited(
          _soundtracks?.setSpeakerGroupMode(mode.wire) ?? Future<void>.value(),
        ),
        onChanged: (_) {
          if (mounted) setState(() {});
        },
        appLanguage: () {
          final language =
              _prefs.get(UserPreferences.defaultAudioLanguage).trim();
          return language.isEmpty || language == 'auto' ? null : language;
        },
        programmeEndUtc: () => _programInfo?.channelId == channelId
            ? _programInfo?.endLocal.toUtc()
            : null,
        programmeId: () => _programInfo?.channelId == channelId
            ? _programInfo?.programId
            : null,
      );
    } else if (_soundtracks?.engineSound != session.mode.wire) {
      session.reapply();
    }
    session.resume();
  }

  static LiveSoundApi? _liveSoundApi() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    final api = getIt<MediaServerClient>().unifiedSearchApi;
    return api is LiveSoundApi ? api as LiveSoundApi : null;
  }

  /// The Subtitles sheet: the Apple TV's list ([SubtitleMenu]) and the
  /// looks Settings offers.
  Future<void> _showPhoneSubtitleSheet() async {
    final l10n = AppLocalizations.of(context);
    final captions = _captionTracks;
    final menu = SubtitleMenu.build(
      l10n,
      subtitleStreams: _streamsOfType('Subtitle'),
      captions: captions,
      currentStreamIndex: _manager.subtitleStreamIndex,
      captionTrackId: _captionTrackId,
      captionApplied: _captionTrackApplied,
    );
    _hideTimer?.cancel();
    final choice = await showPhoneTrackSheet(
      context,
      title: l10n.subtitleTrack,
      options: menu.options,
      selectedIndex: menu.selectedRow,
      below: [
        PhoneSubtitleStyleSection(onChanged: () {
          _applySubtitleStyle();
          if (mounted) setState(() {});
        }),
      ],
    );
    _suppressBackNavigation();
    _scheduleHide();
    if (choice == null || !mounted) return;
    _applyPhoneSubtitleRow(menu, choice);
  }

  /// Row [choice] of [menu] on screen, as the Apple TV live host applies a
  /// row (`_applySubtitleRow`): whatever is chosen, the other kind goes off,
  /// "Closed Captions + SDH" never puts captions back over it on this
  /// channel, and VoiceOver hears the change.
  void _applyPhoneSubtitleRow(SubtitleMenu menu, int choice) {
    _phoneCaptions.viewerChose(_currentChannel.id);
    final caption = menu.captionAt(choice);
    final streamIndex = menu.streamIndexAt(choice);
    _captionTrackId = null;
    _captionTrackApplied = false;
    announceUnderScreenReader(
      context,
      subtitlesTurnedAnnouncement(on: caption != null || streamIndex != null),
    );
    if (caption != null) {
      setState(() {
        _captionTrackId = caption.id;
        _captionTrackApplied = true;
      });
      unawaited(_manager.backend?.setEmbeddedCaptionTrack(caption.id));
      return;
    }
    setState(() {});
    if (streamIndex == null) {
      unawaited(_manager.disableSubtitles());
      return;
    }
    unawaited(_manager.changeSubtitleTrack(streamIndex));
  }

  /// The Audio sheet: the Apple TV's live list ([LiveAudioMenu]) with the
  /// Sound row, or the server's list from a player that reports none.
  Future<void> _showPhoneAudioSheet() async {
    final l10n = AppLocalizations.of(context);
    final tracks = _engineAudioTracks;
    _hideTimer?.cancel();
    if (tracks.isEmpty) {
      final menu = ServerAudioMenu.build(
        l10n,
        allStreams: _manager.currentResolution?.mediaStreams ??
            const <Map<String, dynamic>>[],
        currentIndex: _manager.audioStreamIndex,
      );
      final choice = await showPhoneTrackSheet(
        context,
        title: l10n.audioTrack,
        options: menu.options,
        selectedIndex: menu.selectedIndex,
      );
      _suppressBackNavigation();
      _scheduleHide();
      final index = choice == null ? null : menu.streamIndexAt(choice);
      if (index != null && mounted) {
        unawaited(_manager.changeAudioTrack(index));
      }
      return;
    }
    final sound = _soundRowOffered ? _liveSound : null;
    final menu = LiveAudioMenu.build(
      l10n,
      tracks: tracks,
      playingTrackId: _engineAudioTrackOn,
      sound: sound,
    );
    if (menu.opensSoundDirectly) {
      if (sound != null) await _showPhoneSoundSheet();
      _scheduleHide();
      return;
    }
    final choice = await showPhoneTrackSheet(
      context,
      title: l10n.audioTrack,
      options: menu.options,
      selectedIndex: menu.selectedIndex,
    );
    _suppressBackNavigation();
    _scheduleHide();
    if (choice == null || !mounted) return;
    if (menu.isSoundRow(choice)) {
      await _showPhoneSoundSheet();
      return;
    }
    final track = menu.trackAt(choice);
    if (track != null) _applyPhoneAudioTrack(track);
  }

  /// Plays [track] and remembers it for this channel in the Apple TV's
  /// store ([UserPreferences.setLiveChannelAudioChoice], per profile): by
  /// language when it has one, by number when it has none, and nothing when
  /// it is the household's own language ([LiveChannelAudioChoice.forTrack]).
  void _applyPhoneAudioTrack(LiveAudioTrack track) {
    final tracks = _engineAudioTracks;
    final l10n = AppLocalizations.of(context);
    final at = tracks.indexOf(track);
    final label = at < 0 ? track.toString() : liveAudioTrackLabels(tracks, l10n)[at];
    final choice = LiveChannelAudioChoice.forTrack(
      track,
      householdLanguage: _prefs.get(UserPreferences.defaultAudioLanguage),
    );
    _audioChoiceApplied = true;
    unawaited(
      _prefs.setLiveChannelAudioChoice(_currentChannel.id, choice?.toRawString()),
    );
    announceUnderScreenReader(context, label);
    if (track.id != _engineAudioTrackOn) {
      unawaited(_soundtracks?.setAudioTrack(track.id) ?? Future<void>.value());
    }
    setState(() {});
  }

  /// The Sound list, the Apple TV's rows and help ([liveSoundOptions]).
  Future<void> _showPhoneSoundSheet() async {
    final session = _liveSound;
    if (!mounted || session == null) return;
    final index = await showPhoneTrackSheet(
      context,
      title: LiveSoundWords.sound,
      options: liveSoundOptions(session.mode),
      selectedIndex: session.choice?.index,
      below: const [LiveSoundHelp()],
    );
    _suppressBackNavigation();
    if (!mounted ||
        index == null ||
        index < 0 ||
        index >= LiveSoundChoice.values.length ||
        !identical(session, _liveSound)) {
      return;
    }
    final row = LiveSoundChoice.values[index];
    announceUnderScreenReader(context, LiveSoundWords.row(row));
    await session.choose(row);
    if (mounted) setState(() {});
  }

  /// The engine's own playhead on the window's axis, which the scanner
  /// reads too; the manager's from a player with no window.
  Duration get _phonePlayhead => _transport != null
      ? _manager.backend!.position
      : _state.position;

  /// Back 10 s, Forward 10 s, Rewind, Fast forward, Live and Start over move
  /// through the engine's live window with the Apple TV's scanner, by the
  /// Apple TV live host's rules ([phoneLiveCapabilities]).
  Future<void> _phoneJump(Duration delta) async {
    await _transport?.scanner.jumpBy(delta);
    _scheduleHide();
  }

  void _phoneScan(ScanDirection direction) {
    unawaited(_transport?.scanner.press(direction) ?? Future<void>.value());
    _scheduleHide();
  }

  Future<void> _phoneLive() async {
    await _transport?.seekToLiveEdge();
    _scheduleHide();
  }

  /// Where Start over goes on the programme on screen: its own start, while
  /// it is still inside the window, by the Apple TV live host's own rule
  /// ([AppleTvLiveTvOverlayHostScreen.startOverTargetFor]).
  Duration? _phoneStartOverTarget(LiveWindowInfo? window, Duration position) {
    final info = _programInfo;
    if (info == null || window == null || !window.isLive) return null;
    return AppleTvLiveTvOverlayHostScreen.startOverTargetFor(
      now: DateTime.now(),
      programmeStart: info.startLocal,
      programmeEnd: info.endLocal,
      seekableStart: window.seekableStart,
      seekableEnd: window.seekableEnd,
      position: position,
    );
  }

  /// Play and Pause; during a scan, back to normal speed (the Apple TV's
  /// rule).
  Future<void> _phonePlayPause() async {
    final scanner = _transport?.scanner;
    final scan = scanner?.state.value;
    if (scan != null && (scan.isScanning || scan.isTravel)) {
      await scanner!.stopHere();
      _scheduleHide();
      return;
    }
    _togglePlayback();
  }

  /// Home, as the Apple TV's Home control does it from a channel: the
  /// channel stops, its stream goes back, and the app is on Home.
  Future<void> _phoneHome() async {
    final router = GoRouter.maybeOf(context);
    if (_isStopping) return;
    _isStopping = true;
    try {
      await _manager.stop(userInitiated: false);
    } catch (e) {
      _stopFailed = true;
    }
    try {
      await _restoreSystemUiForExit();
    } catch (_) {}
    if (!mounted) return;
    if (router != null) {
      router.go(Destinations.home);
    } else {
      Navigator.of(context).pop();
    }
  }

  /// The controls this channel offers now, by the drawer's rules.
  PhoneControlSet _phoneControlSet({
    required LiveWindowInfo? window,
    required Duration position,
    required bool isPlaying,
  }) {
    final l10n = AppLocalizations.of(context);
    final caps = phoneLiveCapabilities(window, position: position);
    final hasBuffer = caps.canJumpToLive;
    final startOver = _phoneStartOverTarget(window, position);
    final subtitlesOffered = hasSelectableSubtitles(
      subtitleStreams: _streamsOfType('Subtitle'),
      embeddedCaptions: _captionTracks,
    );
    final subtitlesOn = SubtitleMenu.subtitleRowOn(
          streams: sortedSubtitleStreams(_streamsOfType('Subtitle')),
          captions: _captionTracks,
          currentStreamIndex: _manager.subtitleStreamIndex,
          captionTrackId: _captionTrackId,
          captionApplied: _captionTrackApplied,
        ) >
        0;
    final info = _programInfo;
    // Nor for a profile the server lets record nothing (Guest, the demo),
    // as on the Apple TV's bar.
    final showsRecord = info != null &&
        !_currentChannel.isCalmChannel &&
        ProfileRights.current().canRecord &&
        _prefs.get(UserPreferences.liveTvShowRecordControl);
    return {
      if (hasBuffer)
        LiveOverlayControl.rewind: PhoneControl(
          onTap: () => _phoneScan(ScanDirection.rewind),
          enabled: caps.canSeekBack,
        ),
      if (hasBuffer)
        LiveOverlayControl.back10: PhoneControl(
          onTap: () =>
              unawaited(_phoneJump(-LiveOverlayConstants.back10Amount)),
          enabled: caps.canSeekBack,
        ),
      LiveOverlayControl.playPause: PhoneControl(
        onTap: () => unawaited(_phonePlayPause()),
      ),
      if (hasBuffer)
        LiveOverlayControl.forward10: PhoneControl(
          onTap: () =>
              unawaited(_phoneJump(LiveOverlayConstants.forward10Amount)),
          enabled: caps.canSeekForward,
        ),
      if (hasBuffer)
        LiveOverlayControl.fastForward: PhoneControl(
          onTap: () => _phoneScan(ScanDirection.forward),
          enabled: caps.canSeekForward,
        ),
      if (caps.canJumpToLive)
        LiveOverlayControl.live: PhoneControl(
          onTap: () => unawaited(_phoneLive()),
          enabled: !caps.isAtLiveEdge,
          readout: phoneBehindLiveReadout(window),
        ),
      if (startOver != null)
        LiveOverlayControl.startOver: PhoneControl(
          onTap: () {
            final target = _phoneStartOverTarget(
              _transport?.liveWindow.value,
              _phonePlayhead,
            );
            if (target == null) return;
            unawaited(() async {
              await _transport?.scanner.stop(resume: false);
              await _manager.backend?.seekTo(target);
              await _manager.resume();
            }());
            _scheduleHide();
          },
        ),
      if (showsRecord)
        LiveOverlayControl.record: PhoneControl(
          onTap: () => unawaited(_openRecordSheet()),
          recordStatus: info.recordingStatusAt(DateTime.now()),
        ),
      LiveOverlayControl.guide: PhoneControl(
        onTap: () => unawaited(_showChannelPicker()),
      ),
      if (subtitlesOffered)
        LiveOverlayControl.subtitles: PhoneControl(
          onTap: _showSubtitleSelector,
          value: subtitlesOn ? l10n.buttonValueOn : l10n.buttonValueOff,
        ),
      if (_phoneOffersAudio)
        LiveOverlayControl.audio: PhoneControl(onTap: _showAudioSelector),
      LiveOverlayControl.home: PhoneControl(
        onTap: () => unawaited(_phoneHome()),
      ),
    };
  }

  /// The transport row, the toolbar (the Apple TV drawer's two lines in the
  /// person's order), then this player's own buttons (the picture's
  /// quality, the landscape lock), which the Apple TV has elsewhere.
  Widget _buildPhoneControls() {
    final l10n = AppLocalizations.of(context);
    final order = PlaybackControlOrder.decode(
      _prefs.get(UserPreferences.playbackControlOrder),
    );
    final transport = _transport;
    return ValueListenableBuilder<LiveWindowInfo?>(
      valueListenable: transport?.liveWindow ?? _noLiveWindow,
      builder: (context, window, _) => StreamBuilder<bool>(
        stream: _state.playingStream,
        initialData: _state.isPlaying,
        builder: (context, snap) {
          final isPlaying = snap.data ?? _state.isPlaying;
          // The engine's own playhead, on the window's axis (the scanner
          // reads the same one).
          final controls = _phoneControlSet(
            window: window,
            position: _phonePlayhead,
            isPlaying: isPlaying,
          );
          return Padding(
            padding: const EdgeInsets.only(top: AppSpacing.spaceSm),
            child: PhonePlayerControls(
              key: const ValueKey('phone-player-controls'),
              controls: controls,
              order: order,
              isPlaying: isPlaying,
              trailing: [
                // The programme's detail with what is on next: the
                // drawer's expanded stage.
                PhoneChromeAction(
                  id: 'details',
                  label: l10n.details,
                  icon: Icons.info_outline_rounded,
                  value: _programDetailsVisible ? l10n.buttonValueOn : null,
                  onTap: _toggleProgramDetails,
                ),
                // Picture in Picture, only while the system says this
                // picture can go in the corner (round 21).
                if (_stopsLiveInBackground)
                  ...?_phonePictureInPictureActions(l10n),
              ],
              // Apple's own AirPlay button, as on the films player (H25:
              // the system's button, never its glyph on ours).
              trailingWidgets: [
                if (AirPlayRouteButton.offeredHere)
                  const AirPlayRouteButton(
                    key: ValueKey('live-airplay-route'),
                  ),
              ],
              more: _phoneMoreActions(l10n),
              onMoreOpenChanged: (open) {
                if (open) {
                  _hideTimer?.cancel();
                } else {
                  _suppressBackNavigation();
                  _scheduleHide();
                }
              },
            ),
          );
        },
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
      inPictureInPicture: _inPip,
      onTap: () {
        _hideTimer?.cancel();
        unawaited(_pipService.togglePictureInPicture());
      },
    );
    return action == null ? null : [action];
  }

  /// This player's own buttons on iPhone and iPad, which the Apple TV has
  /// elsewhere, as labelled rows in the toolbar's More (round 12): the
  /// landscape lock, the picture's quality, and the playback information
  /// where the diagnostics switch shows it. The same actions as the round
  /// buttons that stood under the toolbar.
  List<PhoneChromeAction> _phoneMoreActions(AppLocalizations l10n) {
    final quality = GetIt.instance.isRegistered<AdaptiveQualityService>()
        ? GetIt.instance<AdaptiveQualityService>().choice
        : VideoQuality.automatic;
    return [
      if (PlayerOrientationPolicy.offersLandscapeLock)
        PhoneChromeAction(
          id: 'orientation',
          icon: _forcedLandscape
              ? Icons.screen_lock_landscape_outlined
              : Icons.screen_rotation_outlined,
          label: _forcedLandscape
              ? l10n.playerTooltipUnlockOrientation
              : l10n.playerTooltipLockLandscape,
          onTap: _toggleOrientationLock,
        ),
      if (!_qualityChoiceIsPointless)
        PhoneChromeAction(
          id: 'quality',
          icon: Icons.video_settings_outlined,
          label: l10n.videoQualityTitle,
          value: videoQualityLabel(l10n, quality),
          onTap: _showBitrateSelector,
        ),
      if (_showsStreamDetailsControl)
        PhoneChromeAction(
          id: 'streamDetails',
          icon: Icons.troubleshoot_rounded,
          label: l10n.playbackInformation,
          onTap: _showStreamDetails,
        ),
    ];
  }

  Widget _buildPlaybackControlsRow() {
    final l10n = AppLocalizations.of(context);
    final hasAudioChoices = _streamsOfType('Audio').length > 1;
    final hasSubtitles = _hasSubtitleChoices;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.spaceSm),
      child: _controlRowLayout([
          StreamBuilder<bool>(
            stream: _state.playingStream,
            initialData: _state.isPlaying,
            builder: (context, snap) {
              final isPlaying = snap.data ?? _state.isPlaying;
              return _buildOverlayControlButton(
                focusNode: PlatformDetection.isTV ? _tvPlayPauseFocus : null,
                icon: isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                tooltip: isPlaying ? l10n.pause : l10n.play,
                onPressed: _togglePlayback,
              );
            },
          ),
          // Same preference the Apple TV overlay's control row reads, so the
          // two surfaces can never disagree about the row. Hiding the button
          // never disables recording: the guide's action list and the record
          // sheet reached from elsewhere still schedule one.
          if (_programInfo != null &&
              !_currentChannel.isCalmChannel &&
              _prefs.get(UserPreferences.liveTvShowRecordControl)) ...[
            const SizedBox(width: PlayerChromeConstants.controlGap),
            // Shape + label, never colour alone (spec §5.1): the glyph says
            // which of the three states this program is in and the word
            // "Record" is always beside it.
            _LiveTvRecordControl(
              focusNode: PlatformDetection.isTV ? _tvRecordFocus : null,
              status: _programInfo!.recordingStatusAt(DateTime.now()),
              onPressed: () => unawaited(_openRecordSheet()),
            ),
          ],
          const SizedBox(width: PlayerChromeConstants.controlGap),
          _buildOverlayControlButton(
            focusNode: PlatformDetection.isTV ? _tvChannelsFocus : null,
            icon: Icons.list_rounded,
            tooltip: l10n.channels,
            onPressed: () => unawaited(_showChannelPicker()),
          ),
          if (PlayerOrientationPolicy.offersLandscapeLock) ...[
            const SizedBox(width: PlayerChromeConstants.controlGap),
            _buildOverlayControlButton(
              icon: _forcedLandscape
                  ? Icons.screen_lock_landscape_outlined
                  : Icons.screen_rotation_outlined,
              tooltip: _forcedLandscape
                  ? l10n.playerTooltipUnlockOrientation
                  : l10n.playerTooltipLockLandscape,
              onPressed: _toggleOrientationLock,
            ),
          ],
          if (hasAudioChoices) ...[
            const SizedBox(width: PlayerChromeConstants.controlGap),
            _buildOverlayControlButton(
              focusNode: PlatformDetection.isTV ? _tvAudioFocus : null,
              icon: Icons.audiotrack_rounded,
              tooltip: l10n.audioTrack,
              onPressed: _showAudioSelector,
            ),
          ],
          if (hasSubtitles) ...[
            const SizedBox(width: PlayerChromeConstants.controlGap),
            _buildOverlayControlButton(
              focusNode: PlatformDetection.isTV ? _tvSubtitleFocus : null,
              icon: Icons.subtitles_rounded,
              tooltip: l10n.subtitleTrack,
              onPressed: _showSubtitleSelector,
            ),
          ],
          if (!_qualityChoiceIsPointless) ...[
            const SizedBox(width: PlayerChromeConstants.controlGap),
            _buildOverlayControlButton(
              focusNode: PlatformDetection.isTV ? _tvBitrateFocus : null,
              icon: Icons.video_settings_outlined,
              tooltip: l10n.videoQualityTitle,
              onPressed: _showBitrateSelector,
            ),
          ],
          const SizedBox(width: PlayerChromeConstants.controlGap),
          // The info control answers "what am I watching", not "what are the
          // codecs". It opens the same programme detail the pause path draws.
          _buildOverlayControlButton(
            focusNode: PlatformDetection.isTV ? _tvDetailsFocus : null,
            icon: Icons.info_outline_rounded,
            tooltip: l10n.details,
            onPressed: _toggleProgramDetails,
          ),
          // The technical stream inspector, kept but moved off the viewer's
          // info button. Present only when diagnostic logging is on; see
          // [_showsStreamDetailsControl] for why, and Shift+I reaches the same
          // panel from a keyboard either way.
          if (_showsStreamDetailsControl) ...[
            const SizedBox(width: PlayerChromeConstants.controlGap),
            _buildOverlayControlButton(
              focusNode: PlatformDetection.isTV ? _tvStreamInfoFocus : null,
              icon: Icons.troubleshoot_rounded,
              tooltip: l10n.playbackInformation,
              onPressed: _showStreamDetails,
            ),
          ],
          // Sits after Info, the same seat it takes in the recordings player's
          // row (OsdButton declares fullscreen straight after info). No focus
          // node: the control is desktop only and _osdFocusOrder is walked on
          // a TV only, so the two can never meet and the remote's arrow order
          // is untouched.
          if (_showsFullscreenControl) ...[
            const SizedBox(width: PlayerChromeConstants.controlGap),
            _buildOverlayControlButton(
              icon: _isDesktopFullscreen
                  ? Icons.fullscreen_exit_rounded
                  : Icons.fullscreen_rounded,
              // Same words and the same shortcut hints the recordings player
              // shows. F11 and Alt+Enter are the app wide shortcut in
              // app.dart; F is the player's own, and both land here.
              // TODO(l10n): the shortcut hint is not translated, matching
              // the recordings player.
              tooltip: _isDesktopFullscreen
                  ? '${l10n.playerTooltipExitFullscreen} (Esc)'
                  : '${l10n.playerTooltipEnterFullscreen} (F11)',
              onPressed: () => unawaited(_toggleDesktopFullscreen()),
            ),
          ],
        ]),
    );
  }

  /// The control row: start-aligned with the free space after it, as it has
  /// always been. On iPhone and iPad the row scrolls sideways instead of
  /// overflowing: the player now opens in portrait on a phone (the owner's decision
  /// 8.2) and six round controls plus Record ran 11 pt past an iPhone 17.
  /// Never on TV, which has no AdaptiveLayout.
  Widget _controlRowLayout(List<Widget> controls) {
    if (AdaptiveLayout.governing(context) != null) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(mainAxisSize: MainAxisSize.min, children: controls),
      );
    }
    return Row(children: [...controls, const Spacer()]);
  }

  Widget _buildTimelineSection() {
    return StreamBuilder<Duration>(
      stream: _state.positionStream,
      initialData: _state.position,
      builder: (context, positionSnap) {
        return StreamBuilder<Duration>(
          stream: _state.durationStream,
          initialData: _state.duration,
          builder: (context, durationSnap) {
            final program = _currentProgram;
            double? progress;
            String leftLabel;
            String rightLabel;
            var centerLabel = '';
            var above = const PlaybackTimeSlotLabels.empty();

            if (program != null) {
              final now = DateTime.now();
              progress = program.progressAt(now).clamp(0.0, 1.0);
              leftLabel = _formatTime(program.startDate);
              rightLabel = _formatTime(program.endDate);
            } else {
              final position = positionSnap.data ?? Duration.zero;
              final duration = durationSnap.data ?? Duration.zero;
              if (duration > Duration.zero) {
                progress =
                    (position.inMilliseconds / duration.inMilliseconds).clamp(
                      0.0,
                      1.0,
                    );
                // Recorded content follows all six slots of Progress Bar
                // Time, as the video player does, including an empty label
                // for none (settings audit 2026-11-21: only the bottom right
                // one was read here).
                final slots = playbackTimeSlotLabels(
                  context,
                  _prefs,
                  position: position,
                  duration: duration,
                  playbackSpeed: _state.playbackSpeed,
                );
                above = slots.above;
                leftLabel = slots.below.left;
                centerLabel = slots.below.center;
                rightLabel = slots.below.right;
              } else {
                progress = null;
                leftLabel = _formatTime(DateTime.now());
                // What the engine says: how far behind, or live. A fixed
                // "LIVE" here sat beside a Live control reading "-2:10".
                rightLabel =
                    phoneBehindLiveReadout(_transport?.liveWindow.value) ??
                    AppLocalizations.of(context).liveBadge;
              }
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!above.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: PlayerChromeConstants.progressLabelGap,
                    ),
                    child: PlaybackTimeRow(
                      left: above.left,
                      center: above.center,
                      right: above.right,
                      bold: true,
                    ),
                  ),
                ClipRRect(
                  borderRadius: AppRadius.circular(
                    PlayerChromeConstants.progressCornerRadius,
                  ),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: AppColorScheme.rangeTrack,
                    valueColor: AlwaysStoppedAnimation(
                      AppColorScheme.rangeProgress,
                    ),
                    minHeight: PlayerChromeConstants.progressTrackHeight,
                  ),
                ),
                const SizedBox(height: PlayerChromeConstants.progressLabelGap),
                // The same slot row the recordings player puts under its
                // seekbar, so the two bars are labelled the same way. Live
                // has no use for the centre slot.
                PlaybackTimeRow(
                  left: leftLabel,
                  center: centerLabel,
                  right: rightLabel,
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// Every control in this row is a [PlayerControlButton], the same widget
  /// the recordings/movies player draws its row with, so the two players
  /// cannot look like two apps. [PlayerControlButton.traverseWithArrows]
  /// stays off: Left/Right here are walked by [_osdFocusOrder] from the root
  /// key handler, and a button that consumed them would break that order.
  Widget _buildOverlayControlButton({
    FocusNode? focusNode,
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return PlayerControlButton(
      focusNode: focusNode,
      onPressed: onPressed,
      tooltip: tooltip,
      extent: _controlExtent,
      child: Icon(icon, size: _controlIconSize, color: Colors.white),
    );
  }

  /// Shared with the recordings player: the larger target in landscape (a TV,
  /// or a phone turned sideways), the compact one in portrait so a full row
  /// still fits across a phone.
  bool get _controlsAreWide =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  double get _controlExtent => _controlsAreWide
      ? PlayerChromeConstants.controlExtentWide
      : PlayerChromeConstants.controlExtentCompact;

  double get _controlIconSize => _controlsAreWide
      ? PlayerChromeConstants.controlIconWide
      : PlayerChromeConstants.controlIconCompact;

  String _formatTime(DateTime dt) {
    return formatClockTime(
      dt,
      use24Hour: _prefs.get(UserPreferences.use24HourClock),
    );
  }
}

/// The record control in the live player's control row (spec §5.1).
///
/// The state is carried by the glyph's shape -- filled circle recording,
/// half circle every episode, outline not recording -- and the word "Record"
/// is always beside it, so colour is never the only signal. A plain click,
/// tap or Select opens the record sheet; there is no secondary gesture.
class _LiveTvRecordControl extends StatefulWidget {
  final FocusNode? focusNode;
  final ProgramRecordingStatus status;
  final VoidCallback onPressed;

  const _LiveTvRecordControl({
    required this.status,
    required this.onPressed,
    this.focusNode,
  });

  @override
  State<_LiveTvRecordControl> createState() => _LiveTvRecordControlState();
}

class _LiveTvRecordControlState extends State<_LiveTvRecordControl> {
  late FocusNode _effectiveFocusNode;
  bool _ownsNode = false;
  bool _focused = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _attach(widget.focusNode);
  }

  @override
  void didUpdateWidget(covariant _LiveTvRecordControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == widget.focusNode) return;
    _detach();
    _attach(widget.focusNode);
  }

  void _attach(FocusNode? node) {
    if (node != null) {
      _effectiveFocusNode = node;
      _ownsNode = false;
    } else {
      _effectiveFocusNode = NamedFocusNode(debugLabel: 'LiveTvRecordControl');
      _ownsNode = true;
    }
    _effectiveFocusNode.addListener(_onFocusChanged);
  }

  void _detach() {
    _effectiveFocusNode.removeListener(_onFocusChanged);
    if (_ownsNode) {
      _effectiveFocusNode.dispose();
      _ownsNode = false;
    }
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  void _onFocusChanged() {
    if (!mounted) return;
    final hasFocus = _effectiveFocusNode.hasFocus;
    if (_focused != hasFocus) setState(() => _focused = hasFocus);
  }

  @override
  Widget build(BuildContext context) {
    final wide =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final extent = wide
        ? PlayerChromeConstants.controlExtentWide
        : PlayerChromeConstants.controlExtentCompact;
    final highlighted = _focused || _hovered;
    final focusColor = ThemeRegistry.active.borders.focusBorder.color;
    return Focus(
      focusNode: _effectiveFocusNode,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.select ||
                event.logicalKey == LogicalKeyboardKey.enter)) {
          widget.onPressed();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Tooltip(
        message: AppLocalizations.of(context).liveRecordChipTooltip(widget.status.label),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            if (mounted) setState(() => _hovered = true);
          },
          onExit: (_) {
            if (mounted) setState(() => _hovered = false);
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: PlayerChromeConstants.controlFocusAnimation,
              // Exactly as tall as the round controls beside it, so the row
              // reads as one row.
              height: extent,
              padding: EdgeInsets.symmetric(horizontal: wide ? 18 : 14),
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(extent / 2),
                color: highlighted
                    ? AppColorScheme.accent.withValues(
                        alpha: PlayerChromeConstants.controlFocusedFillAlpha,
                      )
                    : Colors.white.withValues(
                        alpha: PlayerChromeConstants.controlRestingFillAlpha,
                      ),
                border: Border.all(
                  color: _focused
                      ? focusColor
                      : Colors.white.withValues(
                          alpha:
                              PlayerChromeConstants.controlRestingBorderAlpha,
                        ),
                  width: _focused
                      ? PlayerChromeConstants.controlFocusedBorderWidth
                      : PlayerChromeConstants.controlRestingBorderWidth,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // The app's one recording mark, the same as the Apple TV
                  // bar's Record button: the empty ring in white when nothing
                  // is booked.
                  RecordingStatusMark(
                    RecordingMark.of(widget.status),
                    // Sized to the word beside it, as everywhere else.
                    textSize: wide
                        ? AppTypography.fontSizeMd
                        : AppTypography.fontSizeSm,
                    color: widget.status == ProgramRecordingStatus.notRecording
                        ? Colors.white
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context).record,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: wide
                          ? AppTypography.fontSizeMd
                          : AppTypography.fontSizeSm,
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
}

